package co.bloomora.app;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.util.Log;

import org.json.JSONObject;

import java.util.HashSet;
import java.util.Set;

/**
 * Schedules exact RTC_WAKEUP alarms via AlarmManager.setAlarmClock (Clock-app priority).
 * Persists scheduled alarms so a boot / package-replaced receiver can restore them.
 */
public final class BloomoraAlarmScheduler {
  private static final String TAG = "BloomoraAlarm";

  /** SharedPreferences store for reboot / update restore (C28). */
  public static final String PREFS = "bloomora_alarm_persist";
  private static final String KEY_IDS = "ids";
  private static final String KEY_ALARM_PREFIX = "a.";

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
        persist(context, id, atMillis, title, body, url, kind, snoozeCount, rutinaId);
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
      persist(context, id, atMillis, title, body, url, kind, snoozeCount, rutinaId);
      Log.i(TAG, "setExact id=" + id + " at=" + atMillis);
    } catch (SecurityException se) {
      Log.e(TAG, "exact alarm denied", se);
      am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, atMillis, firePi);
      persist(context, id, atMillis, title, body, url, kind, snoozeCount, rutinaId);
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
    forget(context, id);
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

  /** Quita una alarma del store (al cancelar o cuando suena). */
  public static void forget(Context context, int id) {
    if (id <= 0) return;
    try {
      SharedPreferences prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
      Set<String> ids = new HashSet<>(prefs.getStringSet(KEY_IDS, new HashSet<String>()));
      ids.remove(String.valueOf(id));
      prefs.edit().putStringSet(KEY_IDS, ids).remove(KEY_ALARM_PREFIX + id).apply();
    } catch (Exception e) {
      Log.w(TAG, "forget failed id=" + id, e);
    }
  }

  /** Tras reinicio o actualización: reprograma futuras y descarta vencidas. */
  public static void restorePersisted(Context context) {
    SharedPreferences prefs;
    Set<String> ids;
    try {
      prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
      ids = new HashSet<>(prefs.getStringSet(KEY_IDS, new HashSet<String>()));
    } catch (Exception e) {
      Log.w(TAG, "restore: prefs failed", e);
      return;
    }
    if (ids.isEmpty()) {
      Log.i(TAG, "restore: nothing stored");
      return;
    }
    long now = System.currentTimeMillis();
    int restored = 0;
    for (String idStr : ids) {
      int id;
      try {
        id = Integer.parseInt(idStr);
      } catch (Exception e) {
        continue;
      }
      String raw = prefs.getString(KEY_ALARM_PREFIX + id, null);
      if (raw == null || raw.isEmpty()) {
        forget(context, id);
        continue;
      }
      try {
        JSONObject o = new JSONObject(raw);
        long at = o.optLong("at", 0L);
        if (at <= now) {
          forget(context, id);
          continue;
        }
        String title = o.optString("title", "¡Recuerda!");
        String body = o.optString("body", "");
        String url = o.optString("url", "");
        String kind = o.optString("kind", "");
        int snoozeCount = o.optInt("snoozeCount", 0);
        int rutinaId = o.optInt("rutinaId", 0);
        schedule(context, id, at, title, body, url, kind, snoozeCount, rutinaId);
        restored++;
      } catch (Exception e) {
        Log.w(TAG, "restore skip id=" + id, e);
        forget(context, id);
      }
    }
    Log.i(TAG, "restore done count=" + restored);
  }

  private static void persist(
      Context context,
      int id,
      long atMillis,
      String title,
      String body,
      String url,
      String kind,
      int snoozeCount,
      int rutinaId) {
    try {
      JSONObject o = new JSONObject();
      o.put("at", atMillis);
      o.put("title", title == null ? "" : title);
      o.put("body", body == null ? "" : body);
      o.put("url", url == null ? "" : url);
      o.put("kind", kind == null ? "" : kind);
      o.put("snoozeCount", snoozeCount);
      o.put("rutinaId", rutinaId);
      SharedPreferences prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
      Set<String> ids = new HashSet<>(prefs.getStringSet(KEY_IDS, new HashSet<String>()));
      ids.add(String.valueOf(id));
      prefs.edit().putStringSet(KEY_IDS, ids).putString(KEY_ALARM_PREFIX + id, o.toString()).apply();
    } catch (Exception e) {
      Log.w(TAG, "persist failed id=" + id, e);
    }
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
