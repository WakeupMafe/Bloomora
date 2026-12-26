package co.bloomora.app;

import android.app.KeyguardManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.media.AudioAttributes;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.Build;
import android.os.PowerManager;

/**
 * Decide cómo entregar un aviso según kind y el estado real de app/pantalla.
 * También publica el push normal (sin alarma a pantalla completa).
 */
public final class BloomoraAlarmDelivery {
  public static final String KIND_TABATA = "tabata";
  public static final String KIND_POMODORO = "pomodoro";
  public static final String KIND_AGENDA = "agenda";
  public static final String KIND_LEGACY = "legacy";

  public static final String SNOOZE_PREFIX = "bloomora-snooze:";
  public static final String CHANNEL_PUSH = "bloomora_timer_push_v2";
  public static final String CHANNEL_ALARM_SILENT = "bloomora_ringing_alarms_silent";
  private static final long[] PUSH_VIBRATION_PATTERN =
      new long[] {0, 450, 200, 450, 200, 450};

  public enum AppState {
    FOREGROUND,
    BACKGROUND_UNLOCKED,
    LOCKED_OR_CLOSED
  }

  public enum Mode {
    DISCARD,
    PUSH,
    ALARM
  }

  private BloomoraAlarmDelivery() {}

  public static String resolveKind(String id, String kind) {
    if (kind != null) {
      String trimmed = kind.trim();
      if (!trimmed.isEmpty() && !"null".equals(trimmed)) {
        return trimmed;
      }
    }
    return inferKindFromId(id);
  }

  public static String inferKindFromId(String id) {
    if (id == null || id.trim().isEmpty()) {
      return KIND_LEGACY;
    }
    String raw = id.trim();
    if (raw.startsWith(SNOOZE_PREFIX)) {
      raw = raw.substring(SNOOZE_PREFIX.length());
    }
    try {
      long n = Long.parseLong(raw);
      if (n >= 1_000_000L && n < 2_000_000L) {
        return KIND_TABATA;
      }
      if (n >= 2_000_000L && n < 3_000_000L) {
        return KIND_POMODORO;
      }
      if (n >= 3_000_000L && n < 4_000_000L) {
        return KIND_AGENDA;
      }
      if (n >= 4_000_000L && n < 5_000_000L) {
        return "goals-sad";
      }
      if (n >= 5_000_000L && n < 6_000_000L) {
        return "goals-alarm";
      }
      if (n >= 6_000_000L && n < 7_000_000L) {
        return "rutinas";
      }
      if (n >= 8_100_000L && n < 8_200_000L) {
        return "rutina-alarm";
      }
      if (n >= 8_200_000L && n < 8_500_000L) {
        return "rutina-alarm";
      }
      if (n >= 9_000_000L && n < 10_000_000L) {
        return "test";
      }
    } catch (Exception ignored) {
    }
    return KIND_LEGACY;
  }

  public static boolean isSnoozeId(String id) {
    return id != null && id.startsWith(SNOOZE_PREFIX);
  }

  public static String snoozeIdFor(String id) {
    if (id == null || id.trim().isEmpty()) {
      return SNOOZE_PREFIX + "bloomora-alarm";
    }
    String trimmed = id.trim();
    if (trimmed.startsWith(SNOOZE_PREFIX)) {
      return trimmed;
    }
    return SNOOZE_PREFIX + trimmed;
  }

  public static boolean usesKindMatrix(String kind) {
    return KIND_TABATA.equals(kind) || KIND_POMODORO.equals(kind) || KIND_AGENDA.equals(kind);
  }

  public static AppState currentState(Context context) {
    boolean interactive = true;
    boolean keyguardLocked = false;
    try {
      PowerManager pm = (PowerManager) context.getSystemService(Context.POWER_SERVICE);
      if (pm != null) {
        interactive = pm.isInteractive();
      }
    } catch (Exception ignored) {
    }
    try {
      KeyguardManager kg = (KeyguardManager) context.getSystemService(Context.KEYGUARD_SERVICE);
      if (kg != null) {
        keyguardLocked = kg.isKeyguardLocked();
      }
    } catch (Exception ignored) {
    }
    boolean screenLocked = keyguardLocked || !interactive;
    boolean alive = BloomoraAppState.isAlive();
    boolean foreground = BloomoraAppState.isForeground();
    if (foreground && !screenLocked) {
      return AppState.FOREGROUND;
    }
    if (screenLocked || !alive) {
      return AppState.LOCKED_OR_CLOSED;
    }
    return AppState.BACKGROUND_UNLOCKED;
  }

  public static Mode decide(Context context, String kind) {
    String resolved = resolveKind(null, kind);
    if (!usesKindMatrix(resolved)) {
      return Mode.ALARM;
    }
    AppState state = currentState(context);
    if (state == AppState.FOREGROUND) {
      return Mode.DISCARD;
    }
    if (KIND_TABATA.equals(resolved) || KIND_AGENDA.equals(resolved)) {
      return Mode.PUSH;
    }
    if (state == AppState.BACKGROUND_UNLOCKED) {
      return Mode.PUSH;
    }
    return Mode.ALARM;
  }

  public static int notificationIdFor(String alarmId) {
    if (alarmId == null || alarmId.trim().isEmpty()) {
      return 71011;
    }
    try {
      long n = Long.parseLong(alarmId.trim());
      int id = (int) (n & 0x7fffffff);
      return id == 0 ? 1 : id;
    } catch (Exception ignored) {
      int hashed = alarmId.hashCode() & 0x7fffffff;
      return hashed == 0 ? 1 : hashed;
    }
  }

  public static void ensurePushChannel(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
      return;
    }
    NotificationManager nm =
        (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) {
      return;
    }
    NotificationChannel existing = nm.getNotificationChannel(CHANNEL_PUSH);
    if (existing != null
        && existing.getImportance() >= NotificationManager.IMPORTANCE_HIGH
        && existing.getSound() != null
        && existing.shouldVibrate()) {
      return;
    }
    if (existing != null) {
      nm.deleteNotificationChannel(CHANNEL_PUSH);
    }
    NotificationChannel channel =
        new NotificationChannel(
            CHANNEL_PUSH, "Avisos de Bloomora", NotificationManager.IMPORTANCE_HIGH);
    channel.setDescription("Temporizadores y recordatorios en segundo plano");
    channel.enableVibration(true);
    channel.setVibrationPattern(PUSH_VIBRATION_PATTERN);
    channel.setLockscreenVisibility(Notification.VISIBILITY_PUBLIC);
    Uri sound = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION);
    AudioAttributes attrs =
        new AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_NOTIFICATION)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build();
    channel.setSound(sound, attrs);
    nm.createNotificationChannel(channel);
  }

  public static void ensureSilentAlarmChannel(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
      return;
    }
    NotificationManager nm =
        (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) {
      return;
    }
    NotificationChannel existing = nm.getNotificationChannel(CHANNEL_ALARM_SILENT);
    if (existing != null
        && existing.getSound() == null
        && !existing.shouldVibrate()
        && existing.getImportance() <= NotificationManager.IMPORTANCE_LOW) {
      return;
    }
    if (existing != null) {
      nm.deleteNotificationChannel(CHANNEL_ALARM_SILENT);
    }
    NotificationChannel channel =
        new NotificationChannel(
            CHANNEL_ALARM_SILENT,
            "Alarma Bloomora en curso",
            NotificationManager.IMPORTANCE_LOW);
    channel.setDescription("Servicio de alarma a pantalla completa");
    channel.setSound(null, null);
    channel.enableVibration(false);
    channel.setLockscreenVisibility(Notification.VISIBILITY_PUBLIC);
    nm.createNotificationChannel(channel);
  }

  public static void showPush(
      Context context, String id, String title, String body, String kind) {
    if (context == null) {
      return;
    }
    Context app = context.getApplicationContext();
    ensurePushChannel(app);
    NotificationManager nm =
        (NotificationManager) app.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) {
      return;
    }
    String safeTitle = title == null || title.trim().isEmpty() ? "Bloomora" : title;
    String safeBody = body == null ? "" : body;
    int notifId = notificationIdFor(id);

    Intent open = new Intent(app, MainActivity.class);
    open.addFlags(
        Intent.FLAG_ACTIVITY_NEW_TASK
            | Intent.FLAG_ACTIVITY_SINGLE_TOP
            | Intent.FLAG_ACTIVITY_CLEAR_TOP);
    if (kind != null) {
      open.putExtra(BloomoraAlarmService.EXTRA_KIND, kind);
    }
    PendingIntent contentPi =
        PendingIntent.getActivity(app, notifId, open, BloomoraAlarmScheduler.pendingFlags());

    int icon = app.getResources().getIdentifier("bloomora_logo", "drawable", app.getPackageName());
    if (icon == 0) {
      icon = app.getApplicationInfo().icon;
    }

    Notification.Builder builder =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
            ? new Notification.Builder(app, CHANNEL_PUSH)
            : new Notification.Builder(app);
    builder
        .setSmallIcon(icon)
        .setContentTitle(safeTitle)
        .setContentText(safeBody)
        .setCategory(Notification.CATEGORY_REMINDER)
        .setPriority(Notification.PRIORITY_HIGH)
        .setOngoing(false)
        .setAutoCancel(true)
        .setVisibility(Notification.VISIBILITY_PUBLIC)
        .setVibrate(PUSH_VIBRATION_PATTERN)
        .setContentIntent(contentPi);
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
      builder.setDefaults(Notification.DEFAULT_SOUND | Notification.DEFAULT_VIBRATE);
    }
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
      builder.setColor(0xFF7C6BB5);
    }
    try {
      nm.notify(notifId, builder.build());
    } catch (Exception ignored) {
    }
  }
}
