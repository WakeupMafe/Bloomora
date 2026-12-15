package co.bloomora.app;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.util.Log;

/**
 * Schedules exact RTC_WAKEUP alarms via AlarmManager.setAlarmClock (Clock-app priority).
 */
public final class BloomoraAlarmScheduler {
  private static final String TAG = "BloomoraAlarm";

  /** Base id for in-flight snoozes (must match JS rutinaAlarmSnoozeId scheme). */
  public static final int RUTINA_ALARM_SNOOZE_BASE = 8_200_000;

  private BloomoraAlarmScheduler() {}

  public static void schedule(
      Context context, int id, long atMillis, String title, String body, String url, String kind) {
    schedule(context, id, atMillis, title, body, url, kind, 0, 0);
  }

  public static void schedule(
      Context context,
      int id,
      long atMillis,
      String title,
      String body,
      String url,
      String kind,
      int snoozeCount,
      int rutinaId) {
    if (id <= 0 || atMillis <= System.currentTimeMillis()) {
      Log.w(TAG, "skip schedule id=" + id + " at=" + atMillis);
      return;
    }

    BloomoraAlarmReceiver.ensureChannel(context);

    AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
    if (am == null) return;

    PendingIntent firePi =
        firePendingIntent(context, id, title, body, url, kind, snoozeCount, rutinaId);
    PendingIntent showPi =
        showPendingIntent(context, id, title, body, url, kind);

    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
        AlarmManager.AlarmClockInfo info = new AlarmManager.AlarmClockInfo(atMillis, showPi);
        am.setAlarmClock(info, firePi);
        Log.i(
            TAG,
            "setAlarmClock id="
                + id
                + " at="
                + atMillis
                + " kind="
                + kind
                + " snooze="
                + snoozeCount);
        return;
      }
    } catch (Exception e) {
      Log.w(TAG, "setAlarmClock failed, fallback", e);
    }

    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
        am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, atMillis, firePi);
      } else {
        am.setExact(AlarmManager.RTC_WAKEUP, atMillis, firePi);
      }
      Log.i(TAG, "setExact id=" + id + " at=" + atMillis);
    } catch (SecurityException se) {
      Log.e(TAG, "exact alarm denied", se);
      am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, atMillis, firePi);
    }
  }

  /** Reprograma una alarma de rutina +5 min con contador incrementado. */
  public static void snoozeRutinaAlarm(
      Context context,
      int currentId,
      String title,
      String body,
      String url,
      int snoozeCount,
      int rutinaId) {
    if (snoozeCount >= BloomoraAlarmReceiver.MAX_SNOOZES) {
      Log.i(TAG, "snooze denied; max reached");
      return;
    }
    cancel(context, currentId);
    int snoozeId = rutinaId > 0 ? snoozeIdForRutina(rutinaId) : currentId;
    if (snoozeId != currentId) {
      cancel(context, snoozeId);
    }
    long at = System.currentTimeMillis() + 5L * 60L * 1000L;
    schedule(
        context,
        snoozeId,
        at,
        title,
        body,
        url,
        "rutina-alarm",
        snoozeCount + 1,
        rutinaId);
    Log.i(TAG, "snoozed rutinaId=" + rutinaId + " to id=" + snoozeId + " count=" + (snoozeCount + 1));
  }

  public static int snoozeIdForRutina(int rutinaId) {
    int mod = Math.abs(rutinaId) % 299_999;
    return RUTINA_ALARM_SNOOZE_BASE + mod;
  }

  public static void cancel(Context context, int id) {
    AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
    if (am == null) return;
    PendingIntent firePi = firePendingIntent(context, id, "", "", null, null, 0, 0);
    am.cancel(firePi);
    firePi.cancel();
    try {
      android.app.NotificationManager nm =
          (android.app.NotificationManager)
              context.getSystemService(Context.NOTIFICATION_SERVICE);
      if (nm != null) nm.cancel(id);
    } catch (Exception ignored) {
    }
  }

  /** Cancela la alarma actual y cualquier pospuesto de esa rutina. */
  public static void cancelRutinaAlarmAndSnoozes(Context context, int alarmId, int rutinaId) {
    if (alarmId > 0) cancel(context, alarmId);
    if (rutinaId > 0) cancel(context, snoozeIdForRutina(rutinaId));
  }

  public static boolean canScheduleExact(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return true;
    AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
    return am != null && am.canScheduleExactAlarms();
  }

  private static PendingIntent firePendingIntent(
      Context context,
      int id,
      String title,
      String body,
      String url,
      String kind,
      int snoozeCount,
      int rutinaId) {
    Intent intent = new Intent(context, BloomoraAlarmReceiver.class);
    intent.setAction(BloomoraAlarmReceiver.ACTION_FIRE + "." + id);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, id);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_TITLE, title);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_BODY, body);
    if (url != null) intent.putExtra(BloomoraAlarmActivity.EXTRA_URL, url);
    if (kind != null) intent.putExtra(BloomoraAlarmActivity.EXTRA_KIND, kind);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_SNOOZE_COUNT, snoozeCount);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_RUTINA_ID, rutinaId);
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    return PendingIntent.getBroadcast(context, id, intent, flags);
  }

  private static PendingIntent showPendingIntent(
      Context context, int id, String title, String body, String url, String kind) {
    Intent intent = BloomoraAlarmReceiver.openAppIntent(context, url);
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    return PendingIntent.getActivity(context, id + 700_000_000, intent, flags);
  }
}
