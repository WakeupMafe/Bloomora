package co.bloomora.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.json.JSONObject;

/**
 * Persists scheduled alarms so they survive process death and reboot.
 * Uses device-protected storage so LOCKED_BOOT_COMPLETED can restore them.
 */
public final class BloomoraAlarmStore {
  public static final class Alarm {
    public final String id;
    public final String title;
    public final String body;
    public final long triggerAtMillis;
    public final String kind;

    public Alarm(String id, String title, String body, long triggerAtMillis) {
      this(id, title, body, triggerAtMillis, BloomoraAlarmDelivery.KIND_LEGACY);
    }

    public Alarm(String id, String title, String body, long triggerAtMillis, String kind) {
      this.id = id;
      this.title = title;
      this.body = body;
      this.triggerAtMillis = triggerAtMillis;
      this.kind = BloomoraAlarmDelivery.resolveKind(id, kind);
    }
  }

  private static final String PREFS = "bloomora_native_alarms";
  private static final String KEY_IDS = "ids";
  private static final String KEY_PREFIX = "a.";

  private BloomoraAlarmStore() {}

  public static synchronized void save(
      Context context, String id, String title, String body, long triggerAtMillis) {
    save(context, id, title, body, triggerAtMillis, null);
  }

  public static synchronized void save(
      Context context, String id, String title, String body, long triggerAtMillis, String kind) {
    if (id == null || id.trim().isEmpty()) {
      return;
    }
    try {
      JSONObject json = new JSONObject();
      json.put("id", id);
      json.put("title", title == null ? "" : title);
      json.put("body", body == null ? "" : body);
      json.put("triggerAtMillis", triggerAtMillis);
      json.put("kind", BloomoraAlarmDelivery.resolveKind(id, kind));
      SharedPreferences prefs = prefs(context);
      Set<String> ids = new HashSet<>(prefs.getStringSet(KEY_IDS, new HashSet<String>()));
      ids.add(id);
      prefs.edit().putStringSet(KEY_IDS, ids).putString(KEY_PREFIX + id, json.toString()).commit();
    } catch (Exception ignored) {
    }
  }

  public static synchronized void remove(Context context, String id) {
    if (id == null || id.trim().isEmpty()) {
      return;
    }
    try {
      SharedPreferences prefs = prefs(context);
      Set<String> ids = new HashSet<>(prefs.getStringSet(KEY_IDS, new HashSet<String>()));
      ids.remove(id);
      prefs.edit().putStringSet(KEY_IDS, ids).remove(KEY_PREFIX + id).commit();
    } catch (Exception ignored) {
    }
  }

  public static synchronized void clear(Context context) {
    try {
      prefs(context).edit().clear().commit();
    } catch (Exception ignored) {
    }
  }

  public static synchronized Alarm get(Context context, String id) {
    if (id == null) {
      return null;
    }
    try {
      String raw = prefs(context).getString(KEY_PREFIX + id, null);
      return parse(raw);
    } catch (Exception ignored) {
      return null;
    }
  }

  public static synchronized List<Alarm> list(Context context) {
    List<Alarm> alarms = new ArrayList<>();
    try {
      SharedPreferences prefs = prefs(context);
      Set<String> ids = prefs.getStringSet(KEY_IDS, new HashSet<String>());
      if (ids == null) {
        return alarms;
      }
      for (String id : new HashSet<>(ids)) {
        Alarm alarm = parse(prefs.getString(KEY_PREFIX + id, null));
        if (alarm != null) {
          alarms.add(alarm);
        }
      }
    } catch (Exception ignored) {
    }
    return alarms;
  }

  private static Alarm parse(String raw) {
    if (raw == null || raw.isEmpty()) {
      return null;
    }
    try {
      JSONObject json = new JSONObject(raw);
      String id = json.optString("id", "");
      if (id.isEmpty()) {
        return null;
      }
      String kind = json.optString("kind", "");
      return new Alarm(
          id,
          json.optString("title", "Alarma Bloomora"),
          json.optString("body", ""),
          json.optLong("triggerAtMillis", 0L),
          kind);
    } catch (Exception ignored) {
      return null;
    }
  }

  private static SharedPreferences prefs(Context context) {
    Context storage = context.getApplicationContext();
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
      storage = storage.createDeviceProtectedStorageContext();
    }
    return storage.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
  }
}
