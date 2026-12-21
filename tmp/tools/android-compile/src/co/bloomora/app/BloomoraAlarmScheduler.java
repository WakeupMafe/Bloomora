package co.bloomora.app;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.util.Log;

import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Schedules exact RTC_WAKEUP alarms via AlarmManager.setAlarmClock (Clock-app priority).
 * Persists scheduled alarms so a boot / package-replaced receiver can restore them.
 * C34: global cap (~300), catch IllegalStateException, trim orphans on restore/load.
 */
public final class BloomoraAlarmScheduler {
  private static final String TAG = "BloomoraAlarm";

  /** SharedPreferences store for reboot / update restore (C28). */
  public static final String PREFS = "bloomora_alarm_persist";
  private static final String KEY_IDS = "ids";
  private static final String KEY_ALARM_PREFIX = "a.";

  /** Soft global cap for persisted (non-exempt) alarms. Under Android's hard 500. */
  public static final int MAX_PERSISTED_ALARMS = 300;

  /** Must match JS POMODORO_ALARM_ID (ID_BASE.pomodoro + ID_SPAN). */
  public static final int POMODORO_ALARM_ID = 2_999_999;

  /** Base id for in-flight snoozes (must match JS rutinaAlarmSnoozeId scheme). */
  public static final int RUTINA_ALARM_SNOOZE_BASE = 8_200_000;
  private static final int RUTINA_ALARM_SNOOZE_SPAN = 300_000;

  private BloomoraAlarmScheduler() {}

  /** Pomodoro end + rutina snoozes: never count against the cap / never auto-cancelled. */
  public static boolean isExemptId(int id) {
    if (id == POMODORO_ALARM_ID) return true;
    return id >= RUTINA_ALARM_SNOOZE_BASE && id < RUTINA_ALARM_SNOOZE_BASE + RUTINA_ALARM_SNOOZE_SPAN;
  }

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

    if (!isExemptId(id) && !alreadyPersisted(context, id) && countNonExempt(context) >= MAX_PERSISTED_ALARMS) {
      Log.w(TAG, "cap " + MAX_PERSISTED_ALARMS + " reached; skip id=" + id + " kind=" + kind);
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
      Log.w(TAG, "setAlarmClock failed, fallback id=" + id, e);
    }

    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
        am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, atMillis, firePi);
      } else {
        am.setExact(AlarmManager.RTC_WAKEUP, atMillis, firePi);
      }
      persist(context, id, atMillis, title, body, url, kind, snoozeCount, rutinaId);
      Log.i(TAG, "setExact id=" + id + " at=" + atMillis);
    } catch (Exception e) {
      Log.e(TAG, "AlarmManager rejected id=" + id + "; not persisted", e);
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
    try {
      PendingIntent firePi = firePendingIntent(context, id, "", "", null, null, 0, 0);
      am.cancel(firePi);
      firePi.cancel();
    } catch (Exception e) {
      Log.w(TAG, "cancel AlarmManager failed id=" + id, e);
    }
    forget(context, id);
    try {
      android.app.NotificationManager nm =
          (android.app.NotificationManager)
              context.getSystemService(Context.NOTIFICATION_SERVICE);
      if (nm != null) nm.cancel(id);
    } catch (Exception ignored) {
    }
  }

  /**
   * Cancels every persisted alarm except {@code keepIds} and always-exempt ids
   * (Pomodoro + rutina snoozes).
   */
  public static int cancelAllExcept(Context context, Set<Integer> keepIds) {
    Set<Integer> keep = keepIds != null ? keepIds : Collections.<Integer>emptySet();
    SharedPreferences prefs;
    Set<String> ids;
    try {
      prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
      ids = new HashSet<>(prefs.getStringSet(KEY_IDS, new HashSet<String>()));
    } catch (Exception e) {
      Log.w(TAG, "cancelAllExcept: prefs failed", e);
      return 0;
    }
    int cancelled = 0;
    for (String idStr : new HashSet<>(ids)) {
      int id;
      try {
        id = Integer.parseInt(idStr);
      } catch (Exception e) {
        continue;
      }
      if (isExemptId(id) || keep.contains(id)) continue;
      try {
        cancel(context, id);
        cancelled++;
      } catch (Exception e) {
        Log.w(TAG, "cancelAllExcept skip id=" + id, e);
      }
    }
    Log.i(TAG, "cancelAllExcept cancelled=" + cancelled + " keep=" + keep.size());
    return cancelled;
  }

  /** Number of alarms currently in the persist store (including exempt). */
  public static int getScheduledCount(Context context) {
    try {
      SharedPreferences prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
      Set<String> ids = prefs.getStringSet(KEY_IDS, new HashSet<String>());
      return ids != null ? ids.size() : 0;
    } catch (Exception e) {
      return 0;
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

  /**
   * Drop non-exempt alarms beyond {@link #MAX_PERSISTED_ALARMS}, keeping the soonest.
   * Used on plugin load and before restore so a full phone frees slots without waiting for JS.
   */
  public static int trimToGlobalCap(Context context) {
    SharedPreferences prefs;
    Set<String> idStrs;
    try {
      prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
      idStrs = new HashSet<>(prefs.getStringSet(KEY_IDS, new HashSet<String>()));
    } catch (Exception e) {
      Log.w(TAG, "trim: prefs failed", e);
      return 0;
    }
    long now = System.currentTimeMillis();
    List<long[]> nonExempt = new ArrayList<>(); // [at, id]
    for (String idStr : idStrs) {
      int id;
      try {
        id = Integer.parseInt(idStr);
      } catch (Exception e) {
        continue;
      }
      if (isExemptId(id)) continue;
      String raw = prefs.getString(KEY_ALARM_PREFIX + id, null);
      long at = 0L;
      if (raw != null) {
        try {
          at = new JSONObject(raw).optLong("at", 0L);
        } catch (Exception ignored) {
        }
      }
      if (at <= now) {
        try {
          cancel(context, id);
        } catch (Exception ignored) {
        }
        continue;
      }
      nonExempt.add(new long[] {at, id});
    }
    if (nonExempt.size() <= MAX_PERSISTED_ALARMS) {
      Log.i(TAG, "trim: ok count=" + nonExempt.size());
      return 0;
    }
    Collections.sort(
        nonExempt,
        new Comparator<long[]>() {
          @Override
          public int compare(long[] a, long[] b) {
            return Long.compare(a[0], b[0]);
          }
        });
    int dropped = 0;
    for (int i = MAX_PERSISTED_ALARMS; i < nonExempt.size(); i++) {
      int id = (int) nonExempt.get(i)[1];
      try {
        cancel(context, id);
        dropped++;
      } catch (Exception e) {
        Log.w(TAG, "trim cancel failed id=" + id, e);
      }
    }
    Log.i(TAG, "trim dropped=" + dropped + " kept=" + MAX_PERSISTED_ALARMS);
    return dropped;
  }

  /** Tras reinicio o actualización: reprograma futuras y descarta vencidas / exceso. */
  public static void restorePersisted(Context context) {
    trimToGlobalCap(context);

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
        try {
          schedule(context, id, at, title, body, url, kind, snoozeCount, rutinaId);
          restored++;
        } catch (Exception e) {
          Log.w(TAG, "restore schedule failed id=" + id, e);
        }
      } catch (Exception e) {
        Log.w(TAG, "restore skip id=" + id, e);
        forget(context, id);
      }
    }
    Log.i(TAG, "restore done count=" + restored);
  }

  private static boolean alreadyPersisted(Context context, int id) {
    try {
      SharedPreferences prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
      Set<String> ids = prefs.getStringSet(KEY_IDS, new HashSet<String>());
      return ids != null && ids.contains(String.valueOf(id));
    } catch (Exception e) {
      return false;
    }
  }

  private static int countNonExempt(Context context) {
    try {
      SharedPreferences prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
      Set<String> ids = prefs.getStringSet(KEY_IDS, new HashSet<String>());
      if (ids == null || ids.isEmpty()) return 0;
      int n = 0;
      for (String idStr : ids) {
        try {
          if (!isExemptId(Integer.parseInt(idStr))) n++;
        } catch (Exception ignored) {
        }
      }
      return n;
    } catch (Exception e) {
      return 0;
    }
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
