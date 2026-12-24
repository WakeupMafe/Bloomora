package co.bloomora.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.content.res.AssetFileDescriptor;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.os.Build;
import android.os.IBinder;
import android.os.PowerManager;
import android.os.VibrationAttributes;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;

/**
 * Kiki-style ringing engine: foreground service + USAGE_ALARM MediaPlayer +
 * looping vibration + full-screen intent to BloomoraAlarmActivity.
 */
public class BloomoraAlarmService extends Service {
  public static final String ACTION_RING = "com.bloomora.mobile.ACTION_RING";
  public static final String ACTION_STOP = "com.bloomora.mobile.ACTION_STOP";
  public static final String ACTION_SNOOZE = "com.bloomora.mobile.ACTION_SNOOZE";
  public static final String ACTION_FINISH_UI = "com.bloomora.mobile.ACTION_FINISH_UI";

  public static final String EXTRA_ID = "bloomora_alarm_id";
  public static final String EXTRA_NOTIFICATION_ID = EXTRA_ID;
  public static final String EXTRA_TITLE = "bloomora_alarm_title";
  public static final String EXTRA_BODY = "bloomora_alarm_body";
  public static final String EXTRA_NOTIFICATION_BUNDLE = "notificationBundle";

  public static final String CHANNEL_ID = "bloomora_ringing_alarms";
  private static final int NOTIFICATION_ID = 71001;
  private static final long SNOOZE_MS = 5 * 60 * 1000L;
  private static final long PARTIAL_WAKE_MS = 15 * 60 * 1000L;
  private static final long SCREEN_WAKE_MS = 8_000L;
  private static final long[] VIBRATION_PATTERN = new long[] {0, 700, 350, 700};

  private MediaPlayer player;
  private Vibrator vibrator;
  private PowerManager.WakeLock partialWakeLock;
  private PowerManager.WakeLock screenWakeLock;
  private String currentId;
  private String currentTitle;
  private String currentBody;

  @Override
  public int onStartCommand(Intent intent, int flags, int startId) {
    String action = intent != null ? intent.getAction() : ACTION_RING;
    if (ACTION_STOP.equals(action)) {
      startAsForeground(intent);
      stopRinging();
      return START_NOT_STICKY;
    }
    if (ACTION_SNOOZE.equals(action)) {
      startAsForeground(intent);
      snooze(intent);
      return START_NOT_STICKY;
    }
    startRinging(intent);
    return START_STICKY;
  }

  @Override
  public IBinder onBind(Intent intent) {
    return null;
  }

  @Override
  public void onDestroy() {
    releasePlayback();
    releaseWakeLocks();
    super.onDestroy();
  }

  private void startRinging(Intent intent) {
    currentId = extraOr(intent, EXTRA_ID, currentId != null ? currentId : "bloomora-alarm");
    currentTitle = extraOr(intent, EXTRA_TITLE, "Alarma Bloomora");
    currentBody = extraOr(intent, EXTRA_BODY, "Recordatorio de Bloomora");
    ensureChannel();
    acquireWakeLocks();
    Notification notification = buildNotification(currentId, currentTitle, currentBody);
    startInForeground(notification);
    startPlayback();
    launchAlarmUi(currentId, currentTitle, currentBody);
  }

  private void startAsForeground(Intent intent) {
    if (currentId == null) {
      currentId = extraOr(intent, EXTRA_ID, "bloomora-alarm");
      currentTitle = extraOr(intent, EXTRA_TITLE, "Alarma Bloomora");
      currentBody = extraOr(intent, EXTRA_BODY, "Recordatorio de Bloomora");
    }
    ensureChannel();
    startInForeground(buildNotification(currentId, currentTitle, currentBody));
  }

  private void snooze(Intent intent) {
    String id = extraOr(intent, EXTRA_ID, currentId);
    String title = extraOr(intent, EXTRA_TITLE, currentTitle);
    String body = extraOr(intent, EXTRA_BODY, currentBody);
    if (id == null || id.trim().isEmpty()) {
      id = "bloomora-alarm-snooze";
    }
    if (title == null || title.trim().isEmpty()) {
      title = "Alarma Bloomora";
    }
    if (body == null) {
      body = "Recordatorio de Bloomora";
    }
    BloomoraAlarmScheduler.schedule(this, id, title, body, System.currentTimeMillis() + SNOOZE_MS);
    stopRinging();
  }

  private void stopRinging() {
    releasePlayback();
    releaseWakeLocks();
    finishAlarmUi();
    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
        stopForeground(STOP_FOREGROUND_REMOVE);
      } else {
        stopForeground(true);
      }
    } catch (Exception ignored) {
    }
    NotificationManager nm = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm != null) {
      nm.cancel(NOTIFICATION_ID);
    }
    stopSelf();
  }

  private void startInForeground(Notification notification) {
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
      startForeground(
          NOTIFICATION_ID, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK);
    } else {
      startForeground(NOTIFICATION_ID, notification);
    }
  }

  private Notification buildNotification(String id, String title, String body) {
    Intent fullScreen = alarmActivityIntent(id, title, body);
    PendingIntent fullScreenPi =
        PendingIntent.getActivity(this, 71002, fullScreen, BloomoraAlarmScheduler.pendingFlags());

    Intent stop = new Intent(this, BloomoraAlarmService.class);
    stop.setAction(ACTION_STOP);
    stop.putExtra(EXTRA_ID, id);
    stop.putExtra(EXTRA_TITLE, title);
    stop.putExtra(EXTRA_BODY, body);
    PendingIntent stopPi = servicePendingIntent(71003, stop);

    Intent snooze = new Intent(this, BloomoraAlarmService.class);
    snooze.setAction(ACTION_SNOOZE);
    snooze.putExtra(EXTRA_ID, id);
    snooze.putExtra(EXTRA_TITLE, title);
    snooze.putExtra(EXTRA_BODY, body);
    PendingIntent snoozePi = servicePendingIntent(71004, snooze);

    int icon = getResources().getIdentifier("bloomora_logo", "drawable", getPackageName());
    if (icon == 0) {
      icon = getApplicationInfo().icon;
    }

    Notification.Builder builder =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
            ? new Notification.Builder(this, CHANNEL_ID)
            : new Notification.Builder(this);
    builder
        .setSmallIcon(icon)
        .setContentTitle(title)
        .setContentText(body)
        .setCategory(Notification.CATEGORY_ALARM)
        .setPriority(Notification.PRIORITY_MAX)
        .setOngoing(true)
        .setAutoCancel(false)
        .setVisibility(Notification.VISIBILITY_PUBLIC)
        .setContentIntent(fullScreenPi)
        .setFullScreenIntent(fullScreenPi, true)
        .addAction(0, "Detener", stopPi)
        .addAction(0, "Posponer 5 min", snoozePi);
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
      builder.setColor(0xFF7C6BB5);
    }
    return builder.build();
  }

  private PendingIntent servicePendingIntent(int requestCode, Intent intent) {
    int flags = BloomoraAlarmScheduler.pendingFlags();
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      return PendingIntent.getForegroundService(this, requestCode, intent, flags);
    }
    return PendingIntent.getService(this, requestCode, intent, flags);
  }

  private Intent alarmActivityIntent(String id, String title, String body) {
    Intent activity = new Intent(this, BloomoraAlarmActivity.class);
    activity.putExtra(EXTRA_ID, id);
    activity.putExtra(EXTRA_TITLE, title);
    activity.putExtra(EXTRA_BODY, body);
    activity.addFlags(
        Intent.FLAG_ACTIVITY_NEW_TASK
            | Intent.FLAG_ACTIVITY_CLEAR_TOP
            | Intent.FLAG_ACTIVITY_NO_USER_ACTION
            | Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS);
    return activity;
  }

  private void launchAlarmUi(String id, String title, String body) {
    try {
      startActivity(alarmActivityIntent(id, title, body));
    } catch (Exception ignored) {
    }
  }

  private void finishAlarmUi() {
    try {
      Intent finish = new Intent(ACTION_FINISH_UI);
      finish.setPackage(getPackageName());
      sendBroadcast(finish);
    } catch (Exception ignored) {
    }
  }

  private void ensureChannel() {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
      return;
    }
    NotificationManager nm = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) {
      return;
    }
    NotificationChannel existing = nm.getNotificationChannel(CHANNEL_ID);
    if (existing != null
        && existing.getSound() == null
        && !existing.shouldVibrate()
        && existing.getImportance() >= NotificationManager.IMPORTANCE_HIGH) {
      return;
    }
    if (existing != null) {
      nm.deleteNotificationChannel(CHANNEL_ID);
    }
    NotificationChannel channel =
        new NotificationChannel(
            CHANNEL_ID, "Alarmas Bloomora", NotificationManager.IMPORTANCE_HIGH);
    channel.setDescription("Alarma sonando en primer plano");
    channel.setSound(null, null);
    channel.enableVibration(false);
    channel.setLockscreenVisibility(Notification.VISIBILITY_PUBLIC);
    channel.setBypassDnd(true);
    nm.createNotificationChannel(channel);
  }

  private void acquireWakeLocks() {
    releaseWakeLocks();
    try {
      PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
      if (pm == null) {
        return;
      }
      partialWakeLock =
          pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "bloomora:alarm-service");
      partialWakeLock.setReferenceCounted(false);
      partialWakeLock.acquire(PARTIAL_WAKE_MS);

      @SuppressWarnings("deprecation")
      PowerManager.WakeLock screen =
          pm.newWakeLock(
              PowerManager.FULL_WAKE_LOCK
                  | PowerManager.ACQUIRE_CAUSES_WAKEUP
                  | PowerManager.ON_AFTER_RELEASE,
              "bloomora:alarm-screen");
      screenWakeLock = screen;
      screenWakeLock.setReferenceCounted(false);
      screenWakeLock.acquire(SCREEN_WAKE_MS);
    } catch (Exception ignored) {
    }
  }

  private void releaseWakeLocks() {
    releaseWakeLock(partialWakeLock);
    partialWakeLock = null;
    releaseWakeLock(screenWakeLock);
    screenWakeLock = null;
  }

  private static void releaseWakeLock(PowerManager.WakeLock wakeLock) {
    try {
      if (wakeLock != null && wakeLock.isHeld()) {
        wakeLock.release();
      }
    } catch (Exception ignored) {
    }
  }

  private void startPlayback() {
    releasePlayback();
    try {
      player = new MediaPlayer();
      player.setAudioAttributes(
          new AudioAttributes.Builder()
              .setUsage(AudioAttributes.USAGE_ALARM)
              .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
              .build());
      AssetFileDescriptor afd = getResources().openRawResourceFd(R.raw.soundalarmcute);
      if (afd != null) {
        player.setDataSource(afd.getFileDescriptor(), afd.getStartOffset(), afd.getLength());
        afd.close();
      }
      player.setLooping(true);
      player.prepare();
      player.start();
    } catch (Exception ignored) {
      try {
        if (player != null) {
          player.release();
        }
      } catch (Exception ignoredRelease) {
      }
      player = null;
    }
    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
        VibratorManager vm = (VibratorManager) getSystemService(Context.VIBRATOR_MANAGER_SERVICE);
        vibrator = vm != null ? vm.getDefaultVibrator() : null;
      } else {
        vibrator = (Vibrator) getSystemService(Context.VIBRATOR_SERVICE);
      }
      if (vibrator != null && vibrator.hasVibrator()) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
          vibrator.vibrate(
              VibrationEffect.createWaveform(VIBRATION_PATTERN, 0),
              VibrationAttributes.createForUsage(VibrationAttributes.USAGE_ALARM));
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
          vibrator.vibrate(
              VibrationEffect.createWaveform(VIBRATION_PATTERN, 0),
              new AudioAttributes.Builder()
                  .setUsage(AudioAttributes.USAGE_ALARM)
                  .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                  .build());
        } else {
          vibrator.vibrate(VIBRATION_PATTERN, 0);
        }
      }
    } catch (Exception ignored) {
    }
  }

  private void releasePlayback() {
    try {
      if (player != null) {
        if (player.isPlaying()) {
          player.stop();
        }
        player.release();
      }
    } catch (Exception ignored) {
    }
    player = null;
    try {
      if (vibrator != null) {
        vibrator.cancel();
      }
    } catch (Exception ignored) {
    }
    vibrator = null;
  }

  private static String extraOr(Intent intent, String key, String fallback) {
    if (intent == null) {
      return fallback;
    }
    String value = intent.getStringExtra(key);
    if (value == null || value.trim().isEmpty()) {
      if (EXTRA_ID.equals(key)) {
        String legacy = intent.getStringExtra(EXTRA_NOTIFICATION_ID);
        if (legacy != null && !legacy.trim().isEmpty()) {
          return legacy;
        }
      }
      return fallback;
    }
    return value;
  }
}
