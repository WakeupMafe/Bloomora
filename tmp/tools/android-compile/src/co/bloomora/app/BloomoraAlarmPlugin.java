package co.bloomora.app;

import com.getcapacitor.JSArray;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import org.json.JSONObject;

/**
 * JS bridge: schedule/cancel DeskClock-style AlarmManager alarms.
 */
@CapacitorPlugin(name = "BloomoraAlarm")
public class BloomoraAlarmPlugin extends Plugin {

  /** C34 · Al cargar el plugin, recorta el store persistente al tope global. */
  @Override
  public void load() {
    try {
      android.content.Context ctx = getContext();
      if (ctx != null) {
        BloomoraAlarmScheduler.trimToGlobalCap(ctx.getApplicationContext());
      }
    } catch (Exception e) {
      android.util.Log.w("BloomoraAlarm", "load trim failed", e);
    }
  }

  @PluginMethod
  public void schedule(PluginCall call) {
    try {
      JSArray alarms = call.getArray("alarms");
      if (alarms == null) {
        // Single-alarm form
        Integer id = call.getInt("id");
        Double at = call.getDouble("at");
        String title = call.getString("title", "¡Recuerda!");
        String body = call.getString("body", "");
        String url = call.getString("url", "");
        String kind = call.getString("kind", "");
        int snoozeCount = readInt(call.getData(), "snoozeCount", 0);
        int rutinaId = readInt(call.getData(), "rutinaId", 0);
        if (id == null || at == null) {
          call.reject("id and at required");
          return;
        }
        BloomoraAlarmScheduler.schedule(
            getContext(),
            id,
            at.longValue(),
            title,
            body,
            url,
            kind,
            snoozeCount,
            rutinaId);
        JSObject ret = new JSObject();
        ret.put("scheduled", 1);
        call.resolve(ret);
        return;
      }

      int count = 0;
      for (int i = 0; i < alarms.length(); i++) {
        try {
          JSONObject item = alarms.getJSONObject(i);
          int id = item.getInt("id");
          long at = (long) item.getDouble("at");
          String title = item.optString("title", "¡Recuerda!");
          String body = item.optString("body", "");
          String url = item.optString("url", "");
          String kind = item.optString("kind", "");
          int snoozeCount = item.optInt("snoozeCount", 0);
          int rutinaId = item.optInt("rutinaId", 0);
          BloomoraAlarmScheduler.schedule(
              getContext(), id, at, title, body, url, kind, snoozeCount, rutinaId);
          count++;
        } catch (Exception e) {
          // skip bad item — never crash the WebView
        }
      }
      JSObject ret = new JSObject();
      ret.put("scheduled", count);
      call.resolve(ret);
    } catch (Exception e) {
      call.reject(e.getMessage() != null ? e.getMessage() : "schedule failed");
    }
  }

  /** C34 · Cancela alarmas persistidas excepto ids indicados (+ siempre Pomodoro y snoozes). */
  @PluginMethod
  public void cancelAllExcept(PluginCall call) {
    try {
      java.util.HashSet<Integer> keep = new java.util.HashSet<>();
      JSArray ids = call.getArray("ids");
      if (ids != null) {
        for (int i = 0; i < ids.length(); i++) {
          try {
            keep.add(ids.getInt(i));
          } catch (Exception ignored) {
          }
        }
      }
      Integer single = call.getInt("id");
      if (single != null && single > 0) keep.add(single);
      int cancelled = BloomoraAlarmScheduler.cancelAllExcept(getContext(), keep);
      JSObject ret = new JSObject();
      ret.put("cancelled", cancelled);
      call.resolve(ret);
    } catch (Exception e) {
      call.reject(e.getMessage() != null ? e.getMessage() : "cancelAllExcept failed");
    }
  }

  /** C34 · Cuántas alarmas hay en el store persistente. */
  @PluginMethod
  public void getScheduledCount(PluginCall call) {
    try {
      JSObject ret = new JSObject();
      ret.put("value", BloomoraAlarmScheduler.getScheduledCount(getContext()));
      call.resolve(ret);
    } catch (Exception e) {
      call.reject(e.getMessage() != null ? e.getMessage() : "getScheduledCount failed");
    }
  }

  @PluginMethod
  public void cancel(PluginCall call) {
    JSArray ids = call.getArray("ids");
    if (ids != null) {
      for (int i = 0; i < ids.length(); i++) {
        try {
          int id = ids.getInt(i);
          BloomoraAlarmScheduler.cancel(getContext(), id);
        } catch (Exception ignored) {
        }
      }
      call.resolve();
      return;
    }
    Integer id = call.getInt("id");
    if (id == null) {
      call.reject("id or ids required");
      return;
    }
    BloomoraAlarmScheduler.cancel(getContext(), id);
    call.resolve();
  }

  @PluginMethod
  public void canScheduleExact(PluginCall call) {
    JSObject ret = new JSObject();
    ret.put("value", BloomoraAlarmScheduler.canScheduleExact(getContext()));
    call.resolve(ret);
  }

  @PluginMethod
  public void openExactAlarmSettings(PluginCall call) {
    try {
      if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.S) {
        android.content.Intent intent =
            new android.content.Intent(
                android.provider.Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM);
        intent.setData(android.net.Uri.parse("package:" + getContext().getPackageName()));
        intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
        getContext().startActivity(intent);
      }
      call.resolve();
    } catch (Exception e) {
      call.reject(e.getMessage());
    }
  }

  @PluginMethod
  public void openFullScreenIntentSettings(PluginCall call) {
    try {
      if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
        android.content.Intent intent =
            new android.content.Intent(
                android.provider.Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT);
        intent.setData(android.net.Uri.parse("package:" + getContext().getPackageName()));
        intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
        getContext().startActivity(intent);
      }
      call.resolve();
    } catch (Exception e) {
      call.reject(e.getMessage());
    }
  }

  @PluginMethod
  public void isIgnoringBatteryOptimizations(PluginCall call) {
    boolean value = true;
    try {
      if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.M) {
        android.os.PowerManager pm =
            (android.os.PowerManager)
                getContext().getSystemService(android.content.Context.POWER_SERVICE);
        value = pm != null && pm.isIgnoringBatteryOptimizations(getContext().getPackageName());
      }
    } catch (Exception ignored) {
      value = false;
    }
    JSObject ret = new JSObject();
    ret.put("value", value);
    call.resolve(ret);
  }

  @PluginMethod
  public void requestIgnoreBatteryOptimizations(PluginCall call) {
    try {
      android.content.Intent intent =
          new android.content.Intent(
              android.provider.Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS);
      intent.setData(android.net.Uri.parse("package:" + getContext().getPackageName()));
      intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
      getContext().startActivity(intent);
      call.resolve();
    } catch (Exception e) {
      try {
        android.content.Intent fallback =
            new android.content.Intent(
                android.provider.Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS);
        fallback.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
        getContext().startActivity(fallback);
        call.resolve();
      } catch (Exception e2) {
        call.reject(e2.getMessage());
      }
    }
  }

  @PluginMethod
  public void openAppSettings(PluginCall call) {
    try {
      android.content.Intent intent =
          new android.content.Intent(
              android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS);
      intent.setData(android.net.Uri.parse("package:" + getContext().getPackageName()));
      intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
      getContext().startActivity(intent);
      call.resolve();
    } catch (Exception e) {
      call.reject(e.getMessage());
    }
  }

  /** C28 · Estado de permisos para alarmas a pantalla completa con la app cerrada. */
  @PluginMethod
  public void getPermissionStatus(PluginCall call) {
    android.content.Context ctx = getContext();
    JSObject ret = new JSObject();

    boolean notifications = true;
    try {
      if (android.os.Build.VERSION.SDK_INT >= 33) {
        notifications =
            ctx.checkSelfPermission(android.Manifest.permission.POST_NOTIFICATIONS)
                == android.content.pm.PackageManager.PERMISSION_GRANTED;
      } else {
        android.app.NotificationManager nm =
            (android.app.NotificationManager)
                ctx.getSystemService(android.content.Context.NOTIFICATION_SERVICE);
        if (nm != null && android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.N) {
          notifications = nm.areNotificationsEnabled();
        }
      }
    } catch (Exception ignored) {
      notifications = false;
    }
    ret.put("notifications", notifications);
    ret.put("exactAlarms", BloomoraAlarmScheduler.canScheduleExact(ctx));

    boolean fullScreenIntent = true;
    try {
      if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
        android.app.NotificationManager nm =
            (android.app.NotificationManager)
                ctx.getSystemService(android.content.Context.NOTIFICATION_SERVICE);
        fullScreenIntent = nm != null && nm.canUseFullScreenIntent();
      }
    } catch (Exception ignored) {
      fullScreenIntent = false;
    }
    ret.put("fullScreenIntent", fullScreenIntent);

    boolean overlay = true;
    try {
      if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.M) {
        overlay = android.provider.Settings.canDrawOverlays(ctx);
      }
    } catch (Exception ignored) {
      overlay = false;
    }
    ret.put("overlay", overlay);

    boolean battery = true;
    try {
      if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.M) {
        android.os.PowerManager pm =
            (android.os.PowerManager) ctx.getSystemService(android.content.Context.POWER_SERVICE);
        battery = pm != null && pm.isIgnoringBatteryOptimizations(ctx.getPackageName());
      }
    } catch (Exception ignored) {
      battery = false;
    }
    ret.put("battery", battery);

    call.resolve(ret);
  }

  /** C28 · Abre Ajustes de "Mostrar sobre otras apps" para este package. */
  @PluginMethod
  public void openOverlaySettings(PluginCall call) {
    try {
      android.content.Intent intent =
          new android.content.Intent(
              android.provider.Settings.ACTION_MANAGE_OVERLAY_PERMISSION);
      intent.setData(android.net.Uri.parse("package:" + getContext().getPackageName()));
      intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
      getContext().startActivity(intent);
      call.resolve();
    } catch (Exception e) {
      try {
        android.content.Intent fallback =
            new android.content.Intent(
                android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS);
        fallback.setData(android.net.Uri.parse("package:" + getContext().getPackageName()));
        fallback.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
        getContext().startActivity(fallback);
        call.resolve();
      } catch (Exception e2) {
        call.reject(e2.getMessage());
      }
    }
  }

  /**
   * Starts a foreground timer service + end alarm. Survives swipe-away on aggressive OEMs.
   * Options: id, at, title, body, endTitle, endBody, kind, url
   */
  @PluginMethod
  public void armTimer(PluginCall call) {
    JSObject data = call.getData();
    int id = readInt(data, "id", -1);
    long at = readLong(data, "at", -1L);
    if (id <= 0 || at <= 0L) {
      call.reject("id and at required; got " + (data != null ? data.toString() : "null"));
      return;
    }
    String title = readString(data, "title", "Pomodoro en curso");
    String body = readString(data, "body", "Bloomora sigue contando en segundo plano");
    String endTitle = readString(data, "endTitle", "Tiempo terminado");
    String endBody = readString(data, "endBody", "Abre Bloomora para continuar");
    String kind = readString(data, "kind", "pomodoro");
    String url = readString(data, "url", "/app/pomodoro");
    try {
      BloomoraTimerService.start(
          getContext(), id, at, title, body, endTitle, endBody, kind, url);
      JSObject ret = new JSObject();
      ret.put("armed", true);
      ret.put("id", id);
      ret.put("at", at);
      call.resolve(ret);
    } catch (Exception e) {
      call.reject(e.getMessage());
    }
  }

  @PluginMethod
  public void disarmTimer(PluginCall call) {
    try {
      JSObject data = call.getData();
      int id = readInt(data, "id", -1);
      if (id > 0) {
        BloomoraAlarmScheduler.cancel(getContext(), id);
      }
      JSArray ids = call.getArray("ids");
      if (ids != null) {
        for (int i = 0; i < ids.length(); i++) {
          try {
            BloomoraAlarmScheduler.cancel(getContext(), ids.getInt(i));
          } catch (Exception ignored) {
          }
        }
      }
      BloomoraTimerService.stop(getContext());
      call.resolve();
    } catch (Exception e) {
      call.reject(e.getMessage());
    }
  }

  /** C18: Tabata en segundo plano (avisos + voz + notificación fija nativos). */
  @PluginMethod
  public void armTabata(PluginCall call) {
    JSArray events = call.getArray("events");
    if (events == null || events.length() == 0) {
      call.reject("events required");
      return;
    }
    JSObject data = call.getData();
    String name = readString(data, "name", "Tabata");
    boolean muted = data != null && data.optBoolean("muted", false);
    try {
      BloomoraTabataService.start(getContext(), events.toString(), name, muted);
      JSObject ret = new JSObject();
      ret.put("armed", true);
      call.resolve(ret);
    } catch (Exception e) {
      call.reject(e.getMessage());
    }
  }

  @PluginMethod
  public void disarmTabata(PluginCall call) {
    BloomoraTabataService.stop(getContext());
    call.resolve();
  }

  @PluginMethod
  public void setTabataMuted(PluginCall call) {
    JSObject data = call.getData();
    boolean muted = data != null && data.optBoolean("muted", false);
    BloomoraTabataService.setMuted(getContext(), muted);
    call.resolve();
  }

  /** Devuelve (y borra) la hora en que el usuario tocó "Terminar" en la notificación. */
  @PluginMethod
  public void consumeTabataStop(PluginCall call) {
    android.content.SharedPreferences prefs =
        getContext()
            .getSharedPreferences(
                BloomoraTabataService.PREFS, android.content.Context.MODE_PRIVATE);
    long stoppedAt = prefs.getLong(BloomoraTabataService.KEY_STOPPED_AT, 0L);
    if (stoppedAt > 0L) prefs.edit().remove(BloomoraTabataService.KEY_STOPPED_AT).apply();
    JSObject ret = new JSObject();
    ret.put("stoppedAt", stoppedAt);
    call.resolve(ret);
  }

  private static int readInt(JSObject data, String key, int fallback) {
    if (data == null || !data.has(key) || data.isNull(key)) return fallback;
    try {
      return data.getInteger(key);
    } catch (Exception ignored) {
    }
    try {
      return (int) data.getDouble(key);
    } catch (Exception ignored) {
    }
    try {
      return Integer.parseInt(String.valueOf(data.get(key)));
    } catch (Exception ignored) {
      return fallback;
    }
  }

  private static long readLong(JSObject data, String key, long fallback) {
    if (data == null || !data.has(key) || data.isNull(key)) return fallback;
    try {
      return (long) data.getDouble(key);
    } catch (Exception ignored) {
    }
    try {
      return data.getLong(key);
    } catch (Exception ignored) {
    }
    try {
      return Long.parseLong(String.valueOf(data.get(key)));
    } catch (Exception ignored) {
      return fallback;
    }
  }

  private static String readString(JSObject data, String key, String fallback) {
    if (data == null || !data.has(key) || data.isNull(key)) return fallback;
    try {
      String v = data.getString(key);
      return v != null ? v : fallback;
    } catch (Exception ignored) {
      return fallback;
    }
  }
}
