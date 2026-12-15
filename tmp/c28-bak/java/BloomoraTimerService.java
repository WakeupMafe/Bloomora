package co.bloomora.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.os.Build;
import android.os.IBinder;
import android.util.Log;

/**
 * Foreground service while a countdown (Pomodoro) runs.
 * On aggressive OEMs (Infinix/XOS), swiping the app away often force-stops it and
 * clears AlarmManager. An ongoing FGS keeps the process eligible so the end alarm fires.
 */
public class BloomoraTimerService extends Service {
  private static final String TAG = "BloomoraTimer";
  public static final String CHANNEL_ID = "bloomora-timer-ongoing";
  public static final int NOTIF_ID = 770001;

  public static final String ACTION_START = "co.bloomora.app.TIMER_START";
  public static final String ACTION_STOP = "co.bloomora.app.TIMER_STOP";

  public static final String EXTRA_ENDS_AT = "ends_at";
  public static final String EXTRA_TITLE = "title";
  public static final String EXTRA_BODY = "body";
  public static final String EXTRA_END_TITLE = "end_title";
  public static final String EXTRA_END_BODY = "end_body";
  public static final String EXTRA_KIND = "kind";
  public static final String EXTRA_URL = "url";
  public static final String EXTRA_ALARM_ID = "alarm_id";

  @Override
  public IBinder onBind(Intent intent) {
    return null;
  }

  @Override
  public int onStartCommand(Intent intent, int flags, int startId) {
    if (intent == null) {
      stopSelf();
      return START_NOT_STICKY;
    }
    String action = intent.getAction();
    if (ACTION_STOP.equals(action)) {
      Log.i(TAG, "stop");
      stopForeground(true);
      stopSelf();
      return START_NOT_STICKY;
    }

    long endsAt = intent.getLongExtra(EXTRA_ENDS_AT, 0L);
    String title = intent.getStringExtra(EXTRA_TITLE);
    String body = intent.getStringExtra(EXTRA_BODY);
    String endTitle = intent.getStringExtra(EXTRA_END_TITLE);
    String endBody = intent.getStringExtra(EXTRA_END_BODY);
    String kind = intent.getStringExtra(EXTRA_KIND);
    String url = intent.getStringExtra(EXTRA_URL);
    int alarmId = intent.getIntExtra(EXTRA_ALARM_ID, 0);
    if (title == null || title.trim().isEmpty()) title = "Pomodoro en curso";
    if (body == null) body = "Bloomora sigue contando en segundo plano";
    if (endTitle == null || endTitle.trim().isEmpty()) endTitle = "Tiempo terminado";
    if (endBody == null) endBody = "Abre Bloomora para continuar";
    if (kind == null) kind = "pomodoro";
    if (url == null) url = "/app/pomodoro";

    ensureChannel(this);
    Notification ongoing = buildOngoing(title, body, url);
    try {
      if (Build.VERSION.SDK_INT >= 34) {
        startForeground(
            NOTIF_ID, ongoing, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE);
      } else {
        startForeground(NOTIF_ID, ongoing);
      }
    } catch (Exception e) {
      Log.e(TAG, "startForeground failed", e);
      try {
        startForeground(NOTIF_ID, ongoing);
      } catch (Exception ignored) {
        stopSelf();
        return START_NOT_STICKY;
      }
    }

    if (alarmId > 0 && endsAt > System.currentTimeMillis()) {
      BloomoraAlarmScheduler.schedule(
          this, alarmId, endsAt, endTitle, endBody, url, kind);
    }

    Log.i(TAG, "started alarmId=" + alarmId + " endsAt=" + endsAt);
    return START_STICKY;
  }

  private Notification buildOngoing(String title, String body, String url) {
    Intent open = BloomoraAlarmReceiver.openAppIntent(this, url);
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    PendingIntent content = PendingIntent.getActivity(this, NOTIF_ID, open, flags);

    Notification.Builder builder;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      builder = new Notification.Builder(this, CHANNEL_ID);
    } else {
      builder = new Notification.Builder(this);
    }
    int icon = getApplicationInfo().icon;
    if (icon == 0) icon = android.R.drawable.ic_lock_idle_alarm;
    builder
        .setSmallIcon(icon)
        .setContentTitle(title)
        .setContentText(body)
        .setOngoing(true)
        .setOnlyAlertOnce(true)
        .setCategory(Notification.CATEGORY_PROGRESS)
        .setPriority(Notification.PRIORITY_LOW)
        .setContentIntent(content);
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
      builder.setColor(0xFFC2417A);
    }
    return builder.build();
  }

  static void ensureChannel(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return;
    NotificationManager nm =
        (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) return;
    if (nm.getNotificationChannel(CHANNEL_ID) != null) return;
    NotificationChannel channel =
        new NotificationChannel(
            CHANNEL_ID, "Temporizador Bloomora", NotificationManager.IMPORTANCE_LOW);
    channel.setDescription("Aviso persistente mientras corre Pomodoro");
    channel.setShowBadge(false);
    nm.createNotificationChannel(channel);
  }

  public static void start(
      Context context,
      int alarmId,
      long endsAt,
      String runningTitle,
      String runningBody,
      String endTitle,
      String endBody,
      String kind,
      String url) {
    Intent i = new Intent(context, BloomoraTimerService.class);
    i.setAction(ACTION_START);
    i.putExtra(EXTRA_ALARM_ID, alarmId);
    i.putExtra(EXTRA_ENDS_AT, endsAt);
    i.putExtra(EXTRA_TITLE, runningTitle);
    i.putExtra(EXTRA_BODY, runningBody);
    i.putExtra(EXTRA_END_TITLE, endTitle);
    i.putExtra(EXTRA_END_BODY, endBody);
    i.putExtra(EXTRA_KIND, kind);
    i.putExtra(EXTRA_URL, url);
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      context.startForegroundService(i);
    } else {
      context.startService(i);
    }
  }

  public static void stop(Context context) {
    Intent i = new Intent(context, BloomoraTimerService.class);
    i.setAction(ACTION_STOP);
    try {
      context.startService(i);
    } catch (Exception e) {
      try {
        context.stopService(new Intent(context, BloomoraTimerService.class));
      } catch (Exception ignored) {
      }
    }
  }
}
