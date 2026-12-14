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

  private BloomoraAlarmScheduler() {}

  public static void schedule(
      Context context, int id, long atMillis, String title, String body, String url, String kind) {
    if (id <= 0 || atMillis <= System.currentTimeMillis()) {
      Log.w(TAG, "skip schedule id=" + id + " at=" + atMillis);
      return;
    }

    BloomoraAlarmReceiver.ensureChannel(context);

    AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
    if (am == null) return;

    PendingIntent firePi = firePendingIntent(context, id, title, body, url, kind);
    PendingIntent showPi = showPendingIntent(context, id, title, body, url, kind);

    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
        AlarmManager.AlarmClockInfo info = new AlarmManager.AlarmClockInfo(atMillis, showPi);
        am.setAlarmClock(info, firePi);
        Log.i(TAG, "setAlarmClock id=" + id + " at=" + atMillis);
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

  public static void cancel(Context context, int id) {
    AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
    if (am == null) return;
    PendingIntent firePi = firePendingIntent(context, id, "", "", null, null);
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

  public static boolean canScheduleExact(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return true;
    AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
    return am != null && am.canScheduleExactAlarms();
  }

  private static PendingIntent firePendingIntent(
      Context context, int id, String title, String body, String url, String kind) {
    Intent intent = new Intent(context, BloomoraAlarmReceiver.class);
    intent.setAction(BloomoraAlarmReceiver.ACTION_FIRE + "." + id);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, id);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_TITLE, title);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_BODY, body);
    if (url != null) intent.putExtra(BloomoraAlarmActivity.EXTRA_URL, url);
    if (kind != null) intent.putExtra(BloomoraAlarmActivity.EXTRA_KIND, kind);
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    return PendingIntent.getBroadcast(context, id, intent, flags);
  }

  private static PendingIntent showPendingIntent(
      Context context, int id, String title, String body, String url, String kind) {
    Intent intent = new Intent(context, BloomoraAlarmActivity.class);
    intent.setAction("show_next_alarm");
    intent.putExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, id);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_TITLE, title);
    intent.putExtra(BloomoraAlarmActivity.EXTRA_BODY, body);
    if (url != null) intent.putExtra(BloomoraAlarmActivity.EXTRA_URL, url);
    if (kind != null) intent.putExtra(BloomoraAlarmActivity.EXTRA_KIND, kind);
    intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    return PendingIntent.getActivity(context, id + 700_000_000, intent, flags);
  }
}
