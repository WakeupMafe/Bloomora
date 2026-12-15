package co.bloomora.app;

import android.app.ActivityManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.media.AudioAttributes;
import android.media.Ringtone;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.util.Log;
import java.util.List;

/**
 * Foreground service while a countdown (Pomodoro) runs.
 * On aggressive OEMs (Infinix/XOS), swiping the app away often force-stops it and
 * clears AlarmManager. An ongoing FGS keeps the process eligible so the end alarm fires.
 * C33: PARTIAL_WAKE_LOCK + Handler so the phase-end alert fires on time with the screen off.
 */
public class BloomoraTimerService extends Service {
  private static final String TAG = "BloomoraTimer";
  public static final String CHANNEL_ID = "bloomora-timer-ongoing";
  public static final int NOTIF_ID = 770001;

  public static final String ACTION_START = "co.bloomora.app.TIMER_START";
  public static final String ACTION_STOP = "co.bloomora.app.TIMER_STOP";
  public static final String ACTION_PHASE_END = "co.bloomora.app.TIMER_PHASE_END";
  public static final String ACTION_STOP_ALERT = "co.bloomora.app.TIMER_STOP_ALERT";

  public static final String EXTRA_ENDS_AT = "ends_at";
  public static final String EXTRA_TITLE = "title";
  public static final String EXTRA_BODY = "body";
  public static final String EXTRA_END_TITLE = "end_title";
  public static final String EXTRA_END_BODY = "end_body";
  public static final String EXTRA_KIND = "kind";
  public static final String EXTRA_URL = "url";
  public static final String EXTRA_ALARM_ID = "alarm_id";

  private static final long WAKE_MARGIN_MS = 90_000L;
  private static final long ALERT_MAX_MS = 60_000L;

  private final Handler handler = new Handler(Looper.getMainLooper());
  private PowerManager.WakeLock wakeLock;
  private Ringtone ringtone;
  private Vibrator vibrator;

  private long armedEndsAt;
  private int armedAlarmId;
  private String endTitle = "Tiempo terminado";
  private String endBody = "Abre Bloomora para continuar";
  private String url = "/app/pomodoro";
  private String kind = "pomodoro";

  private int firedAlarmId;
  private long firedEndsAt;
  private boolean alerting;

  private final Runnable phaseEndRunnable =
      new Runnable() {
        @Override
        public void run() {
          long now = System.currentTimeMillis();
          if (armedEndsAt > 0L && now + 50L < armedEndsAt) {
            handler.postDelayed(this, armedEndsAt - now);
            return;
          }
          firePhaseEnd(
              armedAlarmId,
              armedEndsAt,
              endTitle,
              endBody,
              url);
        }
      };

  private final Runnable stopAlertRunnable =
      new Runnable() {
        @Override
        public void run() {
          finishAlertAndStop();
        }
      };

  @Override
  public IBinder onBind(Intent intent) {
    return null;
  }

  @Override
  public int onStartCommand(Intent intent, int flags, int startId) {
    if (intent == null) {
      shutdownClean(true);
      return START_NOT_STICKY;
    }
    String action = intent.getAction();
    if (ACTION_STOP.equals(action) || ACTION_STOP_ALERT.equals(action)) {
      Log.i(TAG, "stop action=" + action);
      shutdownClean(true);
      return START_NOT_STICKY;
    }
    if (ACTION_PHASE_END.equals(action)) {
      int alarmId = intent.getIntExtra(EXTRA_ALARM_ID, armedAlarmId);
      String title = intent.getStringExtra(EXTRA_END_TITLE);
      String body = intent.getStringExtra(EXTRA_END_BODY);
      String endUrl = intent.getStringExtra(EXTRA_URL);
      if (title == null || title.trim().isEmpty()) title = endTitle;
      if (body == null) body = endBody;
      if (endUrl == null || endUrl.trim().isEmpty()) endUrl = url;
      long endsAt = armedEndsAt > 0L ? armedEndsAt : intent.getLongExtra(EXTRA_ENDS_AT, 0L);
      ensureOngoingForeground();
      firePhaseEnd(alarmId, endsAt, title, body, endUrl);
      return START_STICKY;
    }

    long endsAt = intent.getLongExtra(EXTRA_ENDS_AT, 0L);
    String title = intent.getStringExtra(EXTRA_TITLE);
    String body = intent.getStringExtra(EXTRA_BODY);
    String nextEndTitle = intent.getStringExtra(EXTRA_END_TITLE);
    String nextEndBody = intent.getStringExtra(EXTRA_END_BODY);
    String nextKind = intent.getStringExtra(EXTRA_KIND);
    String nextUrl = intent.getStringExtra(EXTRA_URL);
    int alarmId = intent.getIntExtra(EXTRA_ALARM_ID, 0);
    if (title == null || title.trim().isEmpty()) title = "Pomodoro en curso";
    if (body == null) body = "Bloomora sigue contando en segundo plano";
    if (nextEndTitle == null || nextEndTitle.trim().isEmpty()) nextEndTitle = "Tiempo terminado";
    if (nextEndBody == null) nextEndBody = "Abre Bloomora para continuar";
    if (nextKind == null) nextKind = "pomodoro";
    if (nextUrl == null) nextUrl = "/app/pomodoro";

    stopAlertMedia();
    handler.removeCallbacks(phaseEndRunnable);
    handler.removeCallbacks(stopAlertRunnable);
    alerting = false;
    firedAlarmId = 0;
    firedEndsAt = 0L;

    armedEndsAt = endsAt;
    armedAlarmId = alarmId;
    endTitle = nextEndTitle;
    endBody = nextEndBody;
    kind = nextKind;
    url = nextUrl;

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

    acquireWakeLock(endsAt);
    schedulePhaseEnd(endsAt);

    Log.i(TAG, "started alarmId=" + alarmId + " endsAt=" + endsAt);
    return START_STICKY;
  }

  private void ensureOngoingForeground() {
    try {
      ensureChannel(this);
      Notification ongoing = buildOngoing("Pomodoro en curso", "Bloomora sigue contando en segundo plano", url);
      if (Build.VERSION.SDK_INT >= 34) {
        startForeground(
            NOTIF_ID, ongoing, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE);
      } else {
        startForeground(NOTIF_ID, ongoing);
      }
    } catch (Exception e) {
      Log.e(TAG, "ensureOngoingForeground failed", e);
    }
  }

  private void schedulePhaseEnd(long endsAt) {
    handler.removeCallbacks(phaseEndRunnable);
    if (endsAt <= 0L) return;
    long delay = endsAt - System.currentTimeMillis();
    if (delay < 0L) delay = 0L;
    handler.postDelayed(phaseEndRunnable, delay);
  }

  /**
   * Single phase-end routine: notification + looping alarm + vibration.
   * Deduped by alarm id + endsAt so Handler and AlarmManager only sound once.
   */
  private void firePhaseEnd(
      int alarmId, long endsAt, String title, String body, String endUrl) {
    if (alarmId <= 0) alarmId = armedAlarmId;
    if (endsAt <= 0L) endsAt = armedEndsAt;
    if (alreadyFired(alarmId, endsAt)) {
      Log.i(TAG, "phase-end already fired id=" + alarmId + " endsAt=" + endsAt);
      return;
    }
    firedAlarmId = alarmId;
    firedEndsAt = endsAt > 0L ? endsAt : System.currentTimeMillis();
    handler.removeCallbacks(phaseEndRunnable);

    if (alarmId > 0) {
      try {
        BloomoraAlarmScheduler.cancel(this, alarmId);
      } catch (Exception ignored) {
      }
      try {
        BloomoraAlarmScheduler.forget(this, alarmId);
      } catch (Exception ignored) {
      }
    }

    if (isAppInForeground(this)) {
      Log.i(TAG, "app foreground — skip native alert (web alarm)");
      shutdownClean(true);
      return;
    }

    alerting = true;
    BloomoraAlarmReceiver.ensureChannel(this);
    BloomoraAlarmReceiver.postTimerEndNotification(
        this,
        (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE),
        alarmId > 0 ? alarmId : NOTIF_ID,
        title,
        body,
        endUrl,
        true);

    startAlertMedia();
    handler.removeCallbacks(stopAlertRunnable);
    handler.postDelayed(stopAlertRunnable, ALERT_MAX_MS);
    acquireWakeLock(System.currentTimeMillis() + ALERT_MAX_MS);
    Log.i(TAG, "phase-end alert started id=" + alarmId);
  }

  private boolean alreadyFired(int alarmId, long endsAt) {
    if (firedAlarmId == 0) return false;
    if (alarmId > 0 && firedAlarmId == alarmId) {
      if (endsAt > 0L && firedEndsAt > 0L) {
        return endsAt == firedEndsAt || Math.abs(endsAt - firedEndsAt) < 2000L;
      }
      return alerting || firedEndsAt > 0L;
    }
    return false;
  }

  private void startAlertMedia() {
    stopAlertMedia();
    try {
      Uri uri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM);
      if (uri == null) {
        uri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION);
      }
      ringtone = RingtoneManager.getRingtone(getApplicationContext(), uri);
      if (ringtone != null) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
          ringtone.setLooping(true);
        }
        AudioAttributes attrs =
            new AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_ALARM)
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .build();
        ringtone.setAudioAttributes(attrs);
        ringtone.play();
      }
    } catch (Exception e) {
      Log.e(TAG, "ringtone failed", e);
    }

    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
        VibratorManager vm = (VibratorManager) getSystemService(Context.VIBRATOR_MANAGER_SERVICE);
        vibrator = vm != null ? vm.getDefaultVibrator() : null;
      } else {
        vibrator = (Vibrator) getSystemService(Context.VIBRATOR_SERVICE);
      }
      if (vibrator != null && vibrator.hasVibrator()) {
        long[] pattern = new long[] {0, 500, 400, 500, 400, 500};
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
          AudioAttributes vibAttrs =
              new AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_ALARM).build();
          vibrator.vibrate(VibrationEffect.createWaveform(pattern, 0), vibAttrs);
        } else {
          vibrator.vibrate(pattern, 0);
        }
      }
    } catch (Exception e) {
      Log.e(TAG, "vibrate failed", e);
    }
  }

  private void stopAlertMedia() {
    try {
      if (ringtone != null) {
        if (ringtone.isPlaying()) ringtone.stop();
        ringtone = null;
      }
    } catch (Exception ignored) {
    }
    try {
      if (vibrator != null) {
        vibrator.cancel();
        vibrator = null;
      }
    } catch (Exception ignored) {
    }
  }

  private void finishAlertAndStop() {
    int id = firedAlarmId > 0 ? firedAlarmId : armedAlarmId;
    stopAlertMedia();
    alerting = false;
    handler.removeCallbacks(stopAlertRunnable);
    if (id > 0) {
      try {
        NotificationManager nm =
            (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm != null) nm.cancel(id);
      } catch (Exception ignored) {
      }
    }
    shutdownClean(true);
  }

  private void shutdownClean(boolean removeOngoing) {
    handler.removeCallbacks(phaseEndRunnable);
    handler.removeCallbacks(stopAlertRunnable);
    stopAlertMedia();
    alerting = false;
    if (firedAlarmId > 0 || armedAlarmId > 0) {
      int id = firedAlarmId > 0 ? firedAlarmId : armedAlarmId;
      try {
        NotificationManager nm =
            (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm != null) nm.cancel(id);
      } catch (Exception ignored) {
      }
    }
    releaseWakeLock();
    try {
      stopForeground(removeOngoing);
    } catch (Exception ignored) {
    }
    stopSelf();
  }

  private void acquireWakeLock(long untilWallClockMs) {
    try {
      if (wakeLock == null) {
        PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
        if (pm == null) return;
        wakeLock = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "Bloomora:timer");
        wakeLock.setReferenceCounted(false);
      }
      long timeout = untilWallClockMs - System.currentTimeMillis() + WAKE_MARGIN_MS;
      wakeLock.acquire(Math.max(60_000L, timeout));
    } catch (Exception e) {
      Log.e(TAG, "wakelock failed", e);
    }
  }

  private void releaseWakeLock() {
    try {
      if (wakeLock != null && wakeLock.isHeld()) wakeLock.release();
    } catch (Exception ignored) {
    }
  }

  static boolean isAppInForeground(Context context) {
    try {
      ActivityManager am = (ActivityManager) context.getSystemService(Context.ACTIVITY_SERVICE);
      if (am == null) return false;
      List<ActivityManager.RunningAppProcessInfo> procs = am.getRunningAppProcesses();
      if (procs == null) return false;
      String pkg = context.getPackageName();
      for (ActivityManager.RunningAppProcessInfo p : procs) {
        if (pkg.equals(p.processName)
            && p.importance == ActivityManager.RunningAppProcessInfo.IMPORTANCE_FOREGROUND) {
          return true;
        }
      }
    } catch (Exception ignored) {
    }
    return false;
  }

  @Override
  public void onDestroy() {
    handler.removeCallbacks(phaseEndRunnable);
    handler.removeCallbacks(stopAlertRunnable);
    stopAlertMedia();
    releaseWakeLock();
    super.onDestroy();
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

  /** AlarmManager backup: ask the running service to run the full phase-end alert. */
  public static void requestPhaseEnd(
      Context context, int alarmId, String title, String body, String url) {
    Intent i = new Intent(context, BloomoraTimerService.class);
    i.setAction(ACTION_PHASE_END);
    i.putExtra(EXTRA_ALARM_ID, alarmId);
    i.putExtra(EXTRA_END_TITLE, title);
    i.putExtra(EXTRA_END_BODY, body);
    i.putExtra(EXTRA_URL, url);
    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
        context.startForegroundService(i);
      } else {
        context.startService(i);
      }
    } catch (Exception e) {
      try {
        context.startService(i);
      } catch (Exception ignored) {
      }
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
