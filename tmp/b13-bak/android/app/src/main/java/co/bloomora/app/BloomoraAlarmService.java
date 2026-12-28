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
import java.util.ArrayDeque;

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
  public static final String EXTRA_KIND = "bloomora_alarm_kind";
  public static final String EXTRA_NOTIFICATION_BUNDLE = "notificationBundle";

  public static final String CHANNEL_ID = "bloomora_ringing_alarms";
  private static final int NOTIFICATION_ID = 71001;
  private static final long SNOOZE_MS = 5 * 60 * 1000L;
  private static final long PARTIAL_WAKE_MS = 15 * 60 * 1000L;
  private static final long SCREEN_WAKE_MS = 8_000L;
  private static final long[] VIBRATION_PATTERN = new long[] {0, 700, 350, 700};

  private static final class PendingAlarm {
    final String id;
    final String title;
    final String body;
    final String kind;

    PendingAlarm(String id, String title, String body, String kind) {
      this.id = id;
      this.title = title;
      this.body = body;
      this.kind = kind;
    }
  }

  private final ArrayDeque<PendingAlarm> alarmQueue = new ArrayDeque<>();
  private MediaPlayer player;
  private Vibrator vibrator;
  private PowerManager.WakeLock partialWakeLock;
  private PowerManager.WakeLock screenWakeLock;
  private String currentId;
  private String currentTitle;
  private String currentBody;
  private String currentKind;
  private boolean ringing;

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
    String id = extraOr(intent, EXTRA_ID, currentId != null ? currentId : "bloomora-alarm");
    String title = extraOr(intent, EXTRA_TITLE, "Alarma Bloomora");
    String body = extraOr(intent, EXTRA_BODY, "Recordatorio de Bloomora");
    String kind =
        BloomoraAlarmDelivery.resolveKind(id, extraOr(intent, EXTRA_KIND, currentKind));

    if (ringing && currentId != null && !currentId.equals(id)) {
      boolean alreadyQueued = false;
      for (PendingAlarm queued : alarmQueue) {
        if (queued != null && id.equals(queued.id)) {
          alreadyQueued = true;
          break;
        }
      }
      if (!alreadyQueued) {
        alarmQueue.addLast(new PendingAlarm(id, title, body, kind));
      }
      // startForegroundService exige startForeground aunque ya estemos sonando.
      startAsForeground(intent);
      return;
    }

    BloomoraAlarmDelivery.Mode mode = BloomoraAlarmDelivery.decide(this, kind);
    if (mode == BloomoraAlarmDelivery.Mode.DISCARD) {
      startSilentForeground(id, title, body);
      stopRinging();
      return;
    }
    if (mode == BloomoraAlarmDelivery.Mode.PUSH) {
      startSilentForeground(id, title, body);
      BloomoraAlarmDelivery.showPush(this, id, title, body, kind);
      stopRinging();
      return;
    }

    currentId = id;
    currentTitle = title;
    currentBody = body;
    currentKind = kind;
    ringing = true;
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
      currentKind =
          BloomoraAlarmDelivery.resolveKind(
              currentId, extraOr(intent, EXTRA_KIND, currentKind));
    }
    ensureChannel();
    startInForeground(buildNotification(currentId, currentTitle, currentBody));
  }

  private void startSilentForeground(String id, String title, String body) {
    ensureChannel();
    startInForeground(buildNotification(id, title, body));
  }

  private void snooze(Intent intent) {
    String id = extraOr(intent, EXTRA_ID, currentId);
    String title = extraOr(intent, EXTRA_TITLE, currentTitle);
    String body = extraOr(intent, EXTRA_BODY, currentBody);
    String kind =
        BloomoraAlarmDelivery.resolveKind(id, extraOr(intent, EXTRA_KIND, currentKind));
    if (id == null || id.trim().isEmpty()) {
      id = "bloomora-alarm-snooze";
    }
    if (title == null || title.trim().isEmpty()) {
      title = "Alarma Bloomora";
    }
    if (body == null) {
      body = "Recordatorio de Bloomora";
    }
    String snoozeId = BloomoraAlarmDelivery.snoozeIdFor(id);
    BloomoraAlarmScheduler.schedule(
        this, snoozeId, title, body, System.currentTimeMillis() + SNOOZE_MS, kind);
    stopRinging();
  }

  private void stopRinging() {
    releasePlayback();
    releaseWakeLocks();
    finishAlarmUi();
    ringing = false;
    currentId = null;
    currentTitle = null;
    currentBody = null;
    currentKind = null;
    if (showNextQueued()) {
      return;
    }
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

  private boolean showNextQueued() {
    while (!alarmQueue.isEmpty()) {
      PendingAlarm next = alarmQueue.removeFirst();
      if (next == null || next.id == null || next.id.trim().isEmpty()) {
        continue;
      }
      BloomoraAlarmDelivery.Mode mode = BloomoraAlarmDelivery.decide(this, next.kind);
      if (mode == BloomoraAlarmDelivery.Mode.DISCARD) {
        continue;
      }
      if (mode == BloomoraAlarmDelivery.Mode.PUSH) {
        BloomoraAlarmDelivery.showPush(this, next.id, next.title, next.body, next.kind);
        continue;
      }
      Intent intent = new Intent(this, BloomoraAlarmService.class);
      intent.setAction(ACTION_RING);
      intent.putExtra(EXTRA_ID, next.id);
      intent.putExtra(EXTRA_TITLE, next.title);
      intent.putExtra(EXTRA_BODY, next.body);
      intent.putExtra(EXTRA_KIND, next.kind);
      startRinging(intent);
      return ringing;
    }
    return false;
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
    Intent stop = new Intent(this, BloomoraAlarmService.class);
    stop.setAction(ACTION_STOP);
    stop.putExtra(EXTRA_ID, id);
    stop.putExtra(EXTRA_TITLE, title);
    stop.putExtra(EXTRA_BODY, body);
    if (currentKind != null) {
      stop.putExtra(EXTRA_KIND, currentKind);
    }
    PendingIntent stopPi = servicePendingIntent(71003, stop);

    Intent snooze = new Intent(this, BloomoraAlarmService.class);
    snooze.setAction(ACTION_SNOOZE);
    snooze.putExtra(EXTRA_ID, id);
    snooze.putExtra(EXTRA_TITLE, title);
    snooze.putExtra(EXTRA_BODY, body);
    if (currentKind != null) {
      snooze.putExtra(EXTRA_KIND, currentKind);
    }
    PendingIntent snoozePi = servicePendingIntent(71004, snooze);

    Intent openUi = alarmActivityIntent(id, title, body);
    PendingIntent contentPi =
        PendingIntent.getActivity(this, 71002, openUi, BloomoraAlarmScheduler.pendingFlags());

    int icon = getResources().getIdentifier("bloomora_logo", "drawable", getPackageName());
    if (icon == 0) {
      icon = getApplicationInfo().icon;
    }

    String channelId =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
            ? BloomoraAlarmDelivery.CHANNEL_ALARM_SILENT
            : CHANNEL_ID;
    Notification.Builder builder =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
            ? new Notification.Builder(this, channelId)
            : new Notification.Builder(this);
    builder
        .setSmallIcon(icon)
        .setContentTitle(title)
        .setContentText(body)
        .setCategory(Notification.CATEGORY_ALARM)
        .setPriority(Notification.PRIORITY_LOW)
        .setOngoing(true)
        .setAutoCancel(false)
        .setVisibility(Notification.VISIBILITY_PUBLIC)
        .setContentIntent(contentPi)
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
    if (currentKind != null) {
      activity.putExtra(EXTRA_KIND, currentKind);
    }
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
    BloomoraAlarmDelivery.ensureSilentAlarmChannel(this);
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
