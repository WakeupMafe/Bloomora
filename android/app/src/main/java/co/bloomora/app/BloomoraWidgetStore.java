package co.bloomora.app;

import android.content.Context;
import android.content.SharedPreferences;
import org.json.JSONException;
import org.json.JSONObject;

/**
 * b18 · Datos de los widgets de metas. Vive en sus propias SharedPreferences (nunca en las de
 * alarmas) para que los widgets se dibujen sin WebView y con la app cerrada.
 *
 * <p>Se escribe con commit(): MainActivity puede matar el proceso en segundo plano.
 */
final class BloomoraWidgetStore {
  static final String SIZE_COMPACT = "compact";
  static final String SIZE_MEDIUM = "medium";
  static final String THEME_FOLLOW = "follow";
  static final String THEME_LIGHT = "light";
  static final String THEME_DARK = "dark";
  static final String VIEW_STREAK = "streak";
  static final String VIEW_PERCENT = "percent";

  private static final String PREFS = "bloomora_goal_widgets";
  private static final String KEY_CONFIG = "config_";
  private static final String KEY_SNAPSHOT = "snapshot_";
  private static final String KEY_PENDING = "pending_";
  private static final String KEY_THEME = "theme";
  /** Tiempo para agregar el widget a mano y que tome la configuración elegida en la app. */
  private static final long PENDING_TTL_MS = 30L * 60L * 1000L;

  private BloomoraWidgetStore() {}

  /** Configuración de una instancia anclada (o pendiente de anclar). */
  static final class Config {
    final String goalId;
    final String size;
    final String themeMode;
    final String viewMode;

    Config(String goalId, String size, String themeMode, String viewMode) {
      this.goalId = goalId;
      this.size = SIZE_MEDIUM.equals(size) ? SIZE_MEDIUM : SIZE_COMPACT;
      this.themeMode =
          THEME_LIGHT.equals(themeMode) || THEME_DARK.equals(themeMode) ? themeMode : THEME_FOLLOW;
      this.viewMode = VIEW_PERCENT.equals(viewMode) ? VIEW_PERCENT : VIEW_STREAK;
    }

    JSONObject toJson() {
      JSONObject json = new JSONObject();
      try {
        json.put("goalId", goalId);
        json.put("size", size);
        json.put("themeMode", themeMode);
        json.put("viewMode", viewMode);
      } catch (JSONException ignored) {
      }
      return json;
    }

    static Config fromJson(String raw) {
      return fromJson(parse(raw));
    }

    private static Config fromJson(JSONObject json) {
      if (json == null) return null;
      String goalId = json.optString("goalId", "");
      if (goalId.isEmpty()) return null;
      return new Config(
          goalId, json.optString("size"), json.optString("themeMode"), json.optString("viewMode"));
    }
  }

  static Config readConfig(Context context, int appWidgetId) {
    return Config.fromJson(prefs(context).getString(KEY_CONFIG + appWidgetId, null));
  }

  static void writeConfig(Context context, int appWidgetId, Config config) {
    prefs(context)
        .edit()
        .putString(KEY_CONFIG + appWidgetId, config.toJson().toString())
        .commit();
  }

  static void removeConfigs(Context context, int[] appWidgetIds) {
    SharedPreferences.Editor editor = prefs(context).edit();
    for (int id : appWidgetIds) editor.remove(KEY_CONFIG + id);
    editor.commit();
  }

  static void writePending(Context context, Config config) {
    JSONObject json = config.toJson();
    try {
      json.put("createdAt", System.currentTimeMillis());
    } catch (JSONException ignored) {
    }
    prefs(context).edit().putString(KEY_PENDING + config.size, json.toString()).commit();
  }

  static void clearPending(Context context, String size) {
    prefs(context).edit().remove(KEY_PENDING + size).commit();
  }

  /**
   * Un widget recién agregado sin configuración toma la última elegida en la app para ese tamaño.
   * Cubre los launchers sin pin automático, donde se agrega desde el menú de widgets.
   */
  static void adoptPending(Context context, int appWidgetId, String size) {
    if (readConfig(context, appWidgetId) != null) return;
    JSONObject json = parse(prefs(context).getString(KEY_PENDING + size, null));
    Config config = Config.fromJson(json);
    if (config == null) return;
    long age = System.currentTimeMillis() - json.optLong("createdAt", 0L);
    if (age >= 0L && age <= PENDING_TTL_MS) writeConfig(context, appWidgetId, config);
    clearPending(context, size);
  }

  static JSONObject readSnapshot(Context context, String goalId) {
    return parse(prefs(context).getString(KEY_SNAPSHOT + goalId, null));
  }

  static void writeSnapshot(Context context, String goalId, JSONObject snapshot) {
    prefs(context).edit().putString(KEY_SNAPSHOT + goalId, snapshot.toString()).commit();
  }

  static JSONObject readTheme(Context context) {
    return parse(prefs(context).getString(KEY_THEME, null));
  }

  /** Devuelve true si el tema cambió respecto al guardado. */
  static boolean writeTheme(Context context, JSONObject theme) {
    String next = theme.toString();
    SharedPreferences prefs = prefs(context);
    if (next.equals(prefs.getString(KEY_THEME, null))) return false;
    prefs.edit().putString(KEY_THEME, next).commit();
    return true;
  }

  private static SharedPreferences prefs(Context context) {
    return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
  }

  private static JSONObject parse(String raw) {
    if (raw == null || raw.isEmpty()) return null;
    try {
      return new JSONObject(raw);
    } catch (JSONException ignored) {
      return null;
    }
  }
}
