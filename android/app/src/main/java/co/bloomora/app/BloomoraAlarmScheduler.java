package co.bloomora.app;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import java.util.List;

/** Schedules exact clock-priority alarms that fire BloomoraAlarmReceiver. */
public final class BloomoraAlarmScheduler {
  public static final String ACTION_FIRE = "com.bloomora.mobile.ALARM_FIRE";

  private BloomoraAlarmScheduler() {}

  public static void schedule(
      Context context, String id, String title, String body, long triggerAtMillis) {
    schedule(context, id, title, body, triggerAtMillis, null);
  }

  public static void schedule(
      Context context, String id, String title, String body, long triggerAtMillis, String kind) {
    if (context == null || id == null || id.trim().isEmpty()) {
      return;
    }
    if (triggerAtMillis <= System.currentTimeMillis()) {
      cancel(context, id);
      return;
    }
    Context app = context.getApplicationContext();
    AlarmManager alarms = (AlarmManager) app.getSystemService(Context.ALARM_SERVICE);
    if (alarms == null) {
      return;
    }
    String safeTitle = title == null || title.trim().isEmpty() ? "Alarma Bloomora" : title;
    String safeBody = body == null ? "" : body;
    String safeKind = BloomoraAlarmDelivery.resolveKind(id, kind);
    PendingIntent firePi = firePendingIntent(app, id, safeTitle, safeBody, safeKind);
    PendingIntent showPi = showPendingIntent(app, id, safeTitle, safeBody, safeKind);
    try {
      alarms.setAlarmClock(new AlarmManager.AlarmClockInfo(triggerAtMillis, showPi), firePi);
      BloomoraAlarmStore.save(app, id, safeTitle, safeBody, triggerAtMillis, safeKind);
    } catch (Exception ignored) {
    }
  }

  public static void cancel(Context context, String id) {
    if (context == null || id == null || id.trim().isEmpty()) {
      return;
    }
    Context app = context.getApplicationContext();
    AlarmManager alarms = (AlarmManager) app.getSystemService(Context.ALARM_SERVICE);
    if (alarms != null) {
      try {
        PendingIntent firePi = firePendingIntent(app, id, "", "", "");
        alarms.cancel(firePi);
        firePi.cancel();
      } catch (Exception ignored) {
      }
    }
    BloomoraAlarmStore.remove(app, id);
  }

  public static void cancelAll(Context context) {
    if (context == null) {
      return;
    }
    Context app = context.getApplicationContext();
    List<BloomoraAlarmStore.Alarm> stored = BloomoraAlarmStore.list(app);
    for (BloomoraAlarmStore.Alarm alarm : stored) {
      cancel(app, alarm.id);
    }
    BloomoraAlarmStore.clear(app);
  }

  public static void restoreFuture(Context context) {
    if (context == null) {
      return;
    }
    Context app = context.getApplicationContext();
    long now = System.currentTimeMillis();
    for (BloomoraAlarmStore.Alarm alarm : BloomoraAlarmStore.list(app)) {
      if (alarm.triggerAtMillis <= now) {
        BloomoraAlarmStore.remove(app, alarm.id);
        continue;
      }
      schedule(app, alarm.id, alarm.title, alarm.body, alarm.triggerAtMillis, alarm.kind);
    }
  }

  public static boolean canScheduleExactAlarms(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
      return true;
    }
    AlarmManager alarms = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
    return alarms != null && alarms.canScheduleExactAlarms();
  }

  static int requestCode(String id) {
    return id.hashCode() & 0x7fffffff;
  }

  private static PendingIntent firePendingIntent(
      Context context, String id, String title, String body, String kind) {
    Intent intent = new Intent(context, BloomoraAlarmReceiver.class);
    intent.setAction(ACTION_FIRE + "." + id);
    intent.putExtra(BloomoraAlarmService.EXTRA_ID, id);
    intent.putExtra(BloomoraAlarmService.EXTRA_TITLE, title);
    intent.putExtra(BloomoraAlarmService.EXTRA_BODY, body);
    intent.putExtra(BloomoraAlarmService.EXTRA_KIND, kind == null ? "" : kind);
    return PendingIntent.getBroadcast(context, requestCode(id), intent, pendingFlags());
  }

  private static PendingIntent showPendingIntent(
      Context context, String id, String title, String body, String kind) {
    String safeKind = BloomoraAlarmDelivery.resolveKind(id, kind);
    boolean openApp = BloomoraAlarmDelivery.KIND_TABATA.equals(safeKind);
    Intent intent =
        openApp
            ? new Intent(context, MainActivity.class)
            : new Intent(context, BloomoraAlarmActivity.class);
    intent.putExtra(BloomoraAlarmService.EXTRA_ID, id);
    intent.putExtra(BloomoraAlarmService.EXTRA_TITLE, title);
    intent.putExtra(BloomoraAlarmService.EXTRA_BODY, body);
    intent.putExtra(BloomoraAlarmService.EXTRA_KIND, safeKind);
    intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
    return PendingIntent.getActivity(context, requestCode(id) + 17, intent, pendingFlags());
  }

  static int pendingFlags() {
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    return flags;
  }
}
