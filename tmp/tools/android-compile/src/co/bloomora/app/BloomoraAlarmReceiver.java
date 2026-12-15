package co.bloomora.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.media.AudioAttributes;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.Build;
import android.os.PowerManager;
import android.provider.Settings;

/**
 * Fires when AlarmManager triggers. Posts CATEGORY_ALARM + fullScreenIntent
 * (DeskClock pattern) so the system can launch BloomoraAlarmActivity over lock screen.
 */
public class BloomoraAlarmReceiver extends BroadcastReceiver {
  public static final String ACTION_FIRE = "co.bloomora.app.ALARM_FIRE";
  public static final String ACTION_SNOOZE = "co.bloomora.app.ALARM_SNOOZE";
  public static final String ACTION_STOP = "co.bloomora.app.ALARM_STOP";
  public static final String CHANNEL_ID = "bloomora-native-alarm";
  public static final String AGENDA_CHANNEL_ID = "bloomora-agenda-v1";
  public static final int MAX_SNOOZES = 3;

  @Override
  public void onReceive(Context context, Intent intent) {
    if (intent == null) return;
    String action = intent.getAction();
    if (action != null) {
      if (action.equals(ACTION_SNOOZE) || action.startsWith(ACTION_SNOOZE + ".")) {
        handleSnoozeAction(context, intent);
        return;
      }
      if (action.equals(ACTION_STOP) || action.startsWith(ACTION_STOP + ".")) {
        handleStopAction(context, intent);
        return;
      }
    }

    int id = intent.getIntExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, -1);
    String title = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_TITLE);
    String body = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_BODY);
    String url = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_URL);
    String kind = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_KIND);
    int snoozeCount = intent.getIntExtra(BloomoraAlarmActivity.EXTRA_SNOOZE_COUNT, 0);
    int rutinaId = intent.getIntExtra(BloomoraAlarmActivity.EXTRA_RUTINA_ID, 0);
    if (title == null || title.trim().isEmpty()) title = "¡Recuerda!";
    if (body == null) body = "";
    if (id <= 0) id = (int) (System.currentTimeMillis() & 0x7fffffff);

    wakeCpu(context);
    ensureChannel(context);
    // C33 · Pomodoro: el servicio hace el aviso completo (sonido/vibración); no cortar aquí.
    if ("pomodoro".equals(kind)) {
      BloomoraTimerService.requestPhaseEnd(context, id, title, body, url);
      BloomoraAlarmScheduler.forget(context, id);
      return;
    }
    postAlarmNotification(context, id, title, body, url, kind, snoozeCount, rutinaId);
    // Ya sonó: quitar del store de reinicio (C28).
    BloomoraAlarmScheduler.forget(context, id);
    // End the ongoing Pomodoro foreground service once the alarm fires.
    if (kind == null || "tabata".equals(kind) || "test".equals(kind)) {
      try {
        BloomoraTimerService.stop(context);
      } catch (Exception ignored) {
      }
    }
  }

  private static void handleSnoozeAction(Context context, Intent intent) {
    int id = intent.getIntExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, -1);
    String title = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_TITLE);
    String body = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_BODY);
    String url = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_URL);
    int snoozeCount = intent.getIntExtra(BloomoraAlarmActivity.EXTRA_SNOOZE_COUNT, 0);
    int rutinaId = intent.getIntExtra(BloomoraAlarmActivity.EXTRA_RUTINA_ID, 0);
    if (title == null) title = "¡Recuerda!";
    if (body == null) body = "";
    BloomoraAlarmScheduler.snoozeRutinaAlarm(
        context, id, title, body, url, snoozeCount, rutinaId);
  }

  private static void handleStopAction(Context context, Intent intent) {
    int id = intent.getIntExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, -1);
    int rutinaId = intent.getIntExtra(BloomoraAlarmActivity.EXTRA_RUTINA_ID, 0);
    BloomoraAlarmScheduler.cancelRutinaAlarmAndSnoozes(context, id, rutinaId);
  }

  private static void wakeCpu(Context context) {
    try {
      PowerManager pm = (PowerManager) context.getSystemService(Context.POWER_SERVICE);
      if (pm == null) return;
      @SuppressWarnings("deprecation")
      PowerManager.WakeLock wl =
          pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "bloomora:alarm");
      wl.acquire(15_000L);
    } catch (Exception ignored) {
    }
  }

  static void ensureChannel(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return;
    NotificationManager nm =
        (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) return;
    NotificationChannel existing = nm.getNotificationChannel(CHANNEL_ID);
    if (existing != null) return;

    NotificationChannel channel =
        new NotificationChannel(CHANNEL_ID, "Alarmas Bloomora", NotificationManager.IMPORTANCE_HIGH);
    channel.setDescription("Recordatorios sobre pantalla bloqueada");
    channel.enableVibration(true);
    channel.setLockscreenVisibility(Notification.VISIBILITY_PUBLIC);
    channel.setBypassDnd(true);
    Uri sound = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM);
    AudioAttributes attrs =
        new AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ALARM)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build();
    if (sound != null) {
      channel.setSound(sound, attrs);
    }
    nm.createNotificationChannel(channel);
  }

  private static void postAlarmNotification(
      Context context,
      int id,
      String title,
      String body,
      String url,
      String kind,
      int snoozeCount,
      int rutinaId) {
    NotificationManager nm =
        (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) return;

    if ("pomodoro".equals(kind) || "tabata".equals(kind)) {
      postTimerEndNotification(context, nm, id, title, body, url, false);
      return;
    }

    if ("agenda".equals(kind)) {
      postAgendaNotification(context, nm, id, title, body, url);
      return;
    }

    Intent fullScreen = new Intent(context, BloomoraAlarmActivity.class);
    fullScreen.setAction("fullscreen_activity");
    fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, id);
    fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_TITLE, title);
    fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_BODY, body);
    if (url != null) fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_URL, url);
    if (kind != null) fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_KIND, kind);
    fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_SNOOZE_COUNT, snoozeCount);
    fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_RUTINA_ID, rutinaId);
    fullScreen.addFlags(
        Intent.FLAG_ACTIVITY_NEW_TASK
            | Intent.FLAG_ACTIVITY_CLEAR_TOP
            | Intent.FLAG_ACTIVITY_NO_USER_ACTION);

    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    PendingIntent fullScreenPi =
        PendingIntent.getActivity(context, id, fullScreen, flags);

    Intent content = new Intent(context, BloomoraAlarmActivity.class);
    content.setAction("content_tap");
    content.putExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, id);
    content.putExtra(BloomoraAlarmActivity.EXTRA_TITLE, title);
    content.putExtra(BloomoraAlarmActivity.EXTRA_BODY, body);
    if (url != null) content.putExtra(BloomoraAlarmActivity.EXTRA_URL, url);
    if (kind != null) content.putExtra(BloomoraAlarmActivity.EXTRA_KIND, kind);
    content.putExtra(BloomoraAlarmActivity.EXTRA_SNOOZE_COUNT, snoozeCount);
    content.putExtra(BloomoraAlarmActivity.EXTRA_RUTINA_ID, rutinaId);
    content.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
    PendingIntent contentPi = PendingIntent.getActivity(context, id + 1_000_000_000, content, flags);

    int icon = context.getApplicationInfo().icon;
    if (icon == 0) icon = android.R.drawable.ic_lock_idle_alarm;

    Notification.Builder builder;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      builder = new Notification.Builder(context, CHANNEL_ID);
    } else {
      builder = new Notification.Builder(context);
    }

    builder
        .setSmallIcon(icon)
        .setContentTitle(title)
        .setContentText(body)
        .setCategory(Notification.CATEGORY_ALARM)
        .setPriority(Notification.PRIORITY_MAX)
        .setVisibility(Notification.VISIBILITY_PUBLIC)
        .setOngoing(true)
        .setAutoCancel(false)
        .setContentIntent(contentPi)
        .setFullScreenIntent(fullScreenPi, true);

    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
      builder.setColor(0xFF7CFFB2);
    }

    // Pre-O: el canal no aplica; forzar tono de alarma para que nunca quede muda.
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
      Uri alarmSound = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM);
      if (alarmSound != null) builder.setSound(alarmSound);
      builder.setDefaults(Notification.DEFAULT_VIBRATE);
    }

    // Detener siempre (rutinas, metas, prueba). Posponer solo C21 rutina-alarm.
    Intent stopIntent = new Intent(context, BloomoraAlarmReceiver.class);
    stopIntent.setAction(ACTION_STOP + "." + id);
    stopIntent.putExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, id);
    stopIntent.putExtra(BloomoraAlarmActivity.EXTRA_RUTINA_ID, rutinaId);
    if (kind != null) stopIntent.putExtra(BloomoraAlarmActivity.EXTRA_KIND, kind);
    PendingIntent stopPi =
        PendingIntent.getBroadcast(context, id + 3_000_000, stopIntent, flags);
    builder.addAction(0, "Detener", stopPi);

    if ("rutina-alarm".equals(kind) && snoozeCount < MAX_SNOOZES) {
      int remaining = MAX_SNOOZES - snoozeCount;
      Intent snoozeIntent = new Intent(context, BloomoraAlarmReceiver.class);
      snoozeIntent.setAction(ACTION_SNOOZE + "." + id);
      snoozeIntent.putExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, id);
      snoozeIntent.putExtra(BloomoraAlarmActivity.EXTRA_TITLE, title);
      snoozeIntent.putExtra(BloomoraAlarmActivity.EXTRA_BODY, body);
      if (url != null) snoozeIntent.putExtra(BloomoraAlarmActivity.EXTRA_URL, url);
      snoozeIntent.putExtra(BloomoraAlarmActivity.EXTRA_KIND, kind);
      snoozeIntent.putExtra(BloomoraAlarmActivity.EXTRA_SNOOZE_COUNT, snoozeCount);
      snoozeIntent.putExtra(BloomoraAlarmActivity.EXTRA_RUTINA_ID, rutinaId);
      PendingIntent snoozePi =
          PendingIntent.getBroadcast(context, id + 4_000_000, snoozeIntent, flags);
      builder.addAction(0, "Posponer 5 min (quedan " + remaining + ")", snoozePi);
    }

    nm.notify(id, builder.build());

    // startActivity solo con superposición (o SDK < Q). Si no, queda el aviso con sonido.
    boolean canOverlay =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.Q || Settings.canDrawOverlays(context);
    if (canOverlay) {
      try {
        context.startActivity(fullScreen);
      } catch (Exception ignored) {
      }
    }
  }

  /**
   * Intent explícito a MainActivity con deep link bloomora://open/<ruta>.
   * @capacitor/app lo entrega a JS como "appUrlOpen" (también en arranque en frío).
   */
  static Intent openAppIntent(Context context, String url) {
    String path = url == null ? "" : url.trim();
    if (path.isEmpty()) path = "/app";
    if (!path.startsWith("/")) path = "/" + path;
    Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse("bloomora://open" + path));
    intent.setClassName(context, "co.bloomora.app.MainActivity");
    intent.addFlags(
        Intent.FLAG_ACTIVITY_NEW_TASK
            | Intent.FLAG_ACTIVITY_CLEAR_TOP
            | Intent.FLAG_ACTIVITY_SINGLE_TOP);
    return intent;
  }

  /** Fin de Pomodoro/Tabata: notificación heads-up con sonido, sin pantalla completa. */
  static void postTimerEndNotification(
      Context context,
      NotificationManager nm,
      int id,
      String title,
      String body,
      String url,
      boolean withStopAction) {
    if (nm == null) return;
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    String target = (url == null || url.trim().isEmpty()) ? "/app/pomodoro" : url;
    PendingIntent contentPi =
        PendingIntent.getActivity(
            context, id + 1_200_000_000, openAppIntent(context, target), flags);

    int icon = context.getApplicationInfo().icon;
    if (icon == 0) icon = android.R.drawable.ic_lock_idle_alarm;

    Notification.Builder builder;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      builder = new Notification.Builder(context, CHANNEL_ID);
    } else {
      builder = new Notification.Builder(context);
    }
    builder
        .setSmallIcon(icon)
        .setContentTitle(title)
        .setContentText(body)
        .setStyle(new Notification.BigTextStyle().bigText(body))
        .setCategory(Notification.CATEGORY_ALARM)
        .setPriority(Notification.PRIORITY_MAX)
        .setVisibility(Notification.VISIBILITY_PUBLIC)
        .setAutoCancel(true)
        .setOngoing(false)
        .setShowWhen(true)
        .setWhen(System.currentTimeMillis())
        .setContentIntent(contentPi);
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
      builder.setColor(0xFFC2417A);
    }
    // C33 · Detener apaga sonido/vibración del aviso de fin de fase Pomodoro.
    if (withStopAction) {
      Intent stopIntent = new Intent(context, BloomoraTimerService.class);
      stopIntent.setAction(BloomoraTimerService.ACTION_STOP_ALERT);
      PendingIntent stopPi =
          PendingIntent.getService(context, id + 2_200_000, stopIntent, flags);
      builder.addAction(0, "Detener", stopPi);
      builder.setOngoing(true);
      builder.setAutoCancel(false);
    }
    nm.notify(id, builder.build());
  }

  /** C20 · Canal propio de agenda: importancia alta, sonido de notificación y vibración. */
  static void ensureAgendaChannel(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return;
    NotificationManager nm =
        (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null || nm.getNotificationChannel(AGENDA_CHANNEL_ID) != null) return;
    NotificationChannel channel =
        new NotificationChannel(
            AGENDA_CHANNEL_ID, "Agenda del día", NotificationManager.IMPORTANCE_HIGH);
    channel.setDescription("Avisos de inicio y fin de tus bloques de agenda");
    channel.enableVibration(true);
    channel.setVibrationPattern(new long[] {0L, 350L, 200L, 350L});
    channel.enableLights(true);
    channel.setLightColor(0xFFC2417A);
    channel.setLockscreenVisibility(Notification.VISIBILITY_PUBLIC);
    channel.setShowBadge(true);
    Uri sound = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION);
    AudioAttributes attrs =
        new AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_NOTIFICATION_EVENT)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build();
    if (sound != null) channel.setSound(sound, attrs);
    nm.createNotificationChannel(channel);
  }

  /** C20 · Aviso de agenda: heads-up normal con sonido, sin pantalla completa ni modal de alarma. */
  private static void postAgendaNotification(
      Context context, NotificationManager nm, int id, String title, String body, String url) {
    ensureAgendaChannel(context);
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    String target = (url == null || url.trim().isEmpty()) ? "/app" : url;
    PendingIntent contentPi =
        PendingIntent.getActivity(
            context, id + 1_300_000_000, openAppIntent(context, target), flags);

    int icon =
        context.getResources().getIdentifier("ic_stat_bloomora", "drawable", context.getPackageName());
    if (icon == 0) icon = context.getApplicationInfo().icon;

    Notification.Builder builder;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      builder = new Notification.Builder(context, AGENDA_CHANNEL_ID);
    } else {
      builder = new Notification.Builder(context);
    }
    builder
        .setSmallIcon(icon)
        .setColor(0xFFC2417A)
        .setContentTitle(title)
        .setContentText(body)
        .setStyle(new Notification.BigTextStyle().bigText(body))
        .setCategory(Notification.CATEGORY_REMINDER)
        .setPriority(Notification.PRIORITY_HIGH)
        .setDefaults(Notification.DEFAULT_ALL)
        .setVisibility(Notification.VISIBILITY_PUBLIC)
        .setAutoCancel(true)
        .setOngoing(false)
        .setShowWhen(true)
        .setWhen(System.currentTimeMillis())
        .setContentIntent(contentPi);
    nm.notify(id, builder.build());
  }
}
