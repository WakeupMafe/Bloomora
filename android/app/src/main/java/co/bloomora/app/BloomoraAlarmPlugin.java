package co.bloomora.app;

import android.app.NotificationManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.PowerManager;
import android.provider.Settings;
import com.getcapacitor.JSArray;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.json.JSONObject;

/**
 * Capacitor adapter: maps the web BloomoraAlarm contract onto the Kiki native
 * engine (string ids, AlarmManager, full-screen ringing UI).
 */
@CapacitorPlugin(name = "BloomoraAlarm")
public class BloomoraAlarmPlugin extends Plugin {

  private static final String SNOOZE_ID = "bloomora-alarm-snooze";
  private static final String UNAVAILABLE = "no disponible";

  @PluginMethod
  public void schedule(PluginCall call) {
    try {
      JSArray alarms = call.getArray("alarms");
      int count = 0;
      if (alarms == null) {
        if (scheduleOne(call.getData())) {
          count = 1;
        }
      } else {
        for (int i = 0; i < alarms.length(); i++) {
          try {
            JSONObject item = alarms.getJSONObject(i);
            if (scheduleOne(item)) {
              count++;
            }
          } catch (Exception ignored) {
            // skip invalid item
          }
        }
      }
      JSObject ret = new JSObject();
      ret.put("scheduled", count);
      call.resolve(ret);
    } catch (Exception e) {
      call.reject(e.getMessage() != null ? e.getMessage() : "schedule failed");
    }
  }

  @PluginMethod
  public void cancel(PluginCall call) {
    try {
      JSArray ids = call.getArray("ids");
      if (ids != null) {
        for (int i = 0; i < ids.length(); i++) {
          try {
            String id = idToString(ids.get(i));
            if (id != null) {
              BloomoraAlarmScheduler.cancel(getContext(), id);
            }
          } catch (Exception ignored) {
          }
        }
        call.resolve();
        return;
      }
      String single = idToString(call.getData() != null ? call.getData().opt("id") : null);
      if (single != null) {
        BloomoraAlarmScheduler.cancel(getContext(), single);
      }
      call.resolve();
    } catch (Exception e) {
      call.reject(e.getMessage() != null ? e.getMessage() : "cancel failed");
    }
  }

  @PluginMethod
  public void cancelAllExcept(PluginCall call) {
    try {
      Set<String> keep = new HashSet<>();
      keep.add(SNOOZE_ID);
      JSArray ids = call.getArray("ids");
      if (ids != null) {
        for (int i = 0; i < ids.length(); i++) {
          try {
            String id = idToString(ids.get(i));
            if (id != null) {
              keep.add(id);
            }
          } catch (Exception ignored) {
          }
        }
      }
      String single = idToString(call.getData() != null ? call.getData().opt("id") : null);
      if (single != null) {
        keep.add(single);
      }

      int cancelled = 0;
      List<BloomoraAlarmStore.Alarm> stored = BloomoraAlarmStore.list(getContext());
      for (BloomoraAlarmStore.Alarm alarm : stored) {
        if (alarm == null || alarm.id == null) {
          continue;
        }
        if (keep.contains(alarm.id)) {
          continue;
        }
        if (BloomoraAlarmDelivery.isSnoozeId(alarm.id)) {
          continue;
        }
        BloomoraAlarmScheduler.cancel(getContext(), alarm.id);
        cancelled++;
      }
      JSObject ret = new JSObject();
      ret.put("cancelled", cancelled);
      call.resolve(ret);
    } catch (Exception e) {
      call.reject(e.getMessage() != null ? e.getMessage() : "cancelAllExcept failed");
    }
  }

  @PluginMethod
  public void getScheduledCount(PluginCall call) {
    JSObject ret = new JSObject();
    ret.put("value", BloomoraAlarmStore.list(getContext()).size());
    call.resolve(ret);
  }

  @PluginMethod
  public void canScheduleExact(PluginCall call) {
    JSObject ret = new JSObject();
    ret.put("value", BloomoraAlarmScheduler.canScheduleExactAlarms(getContext()));
    call.resolve(ret);
  }

  @PluginMethod
  public void isIgnoringBatteryOptimizations(PluginCall call) {
    JSObject ret = new JSObject();
    ret.put("value", ignoringBatteryOptimizations(getContext()));
    call.resolve(ret);
  }

  @PluginMethod
  public void getPermissionStatus(PluginCall call) {
    Context ctx = getContext();
    JSObject ret = new JSObject();

    boolean notifications = true;
    try {
      if (Build.VERSION.SDK_INT >= 33) {
        notifications =
            ctx.checkSelfPermission(android.Manifest.permission.POST_NOTIFICATIONS)
                == PackageManager.PERMISSION_GRANTED;
      } else {
        NotificationManager nm =
            (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
          notifications = nm.areNotificationsEnabled();
        }
      }
    } catch (Exception ignored) {
      notifications = false;
    }
    ret.put("notifications", notifications);
    ret.put("exactAlarms", BloomoraAlarmScheduler.canScheduleExactAlarms(ctx));

    boolean fullScreenIntent = true;
    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
        NotificationManager nm =
            (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
        fullScreenIntent = nm != null && nm.canUseFullScreenIntent();
      }
    } catch (Exception ignored) {
      fullScreenIntent = false;
    }
    ret.put("fullScreenIntent", fullScreenIntent);

    boolean overlay = true;
    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
        overlay = Settings.canDrawOverlays(ctx);
      }
    } catch (Exception ignored) {
      overlay = false;
    }
    ret.put("overlay", overlay);

    ret.put("battery", ignoringBatteryOptimizations(ctx));
    call.resolve(ret);
  }

  @PluginMethod
  public void openExactAlarmSettings(PluginCall call) {
    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
        Intent intent = new Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM);
        intent.setData(Uri.parse("package:" + getContext().getPackageName()));
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        getContext().startActivity(intent);
      } else {
        openAppDetails();
      }
      call.resolve();
    } catch (Exception e) {
      try {
        openAppDetails();
        call.resolve();
      } catch (Exception e2) {
        call.reject(e2.getMessage());
      }
    }
  }

  @PluginMethod
  public void openFullScreenIntentSettings(PluginCall call) {
    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
        Intent intent = new Intent(Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT);
        intent.setData(Uri.parse("package:" + getContext().getPackageName()));
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        getContext().startActivity(intent);
      } else {
        openAppDetails();
      }
      call.resolve();
    } catch (Exception e) {
      try {
        openAppDetails();
        call.resolve();
      } catch (Exception e2) {
        call.reject(e2.getMessage());
      }
    }
  }

  @PluginMethod
  public void openOverlaySettings(PluginCall call) {
    try {
      Intent intent = new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION);
      intent.setData(Uri.parse("package:" + getContext().getPackageName()));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      getContext().startActivity(intent);
      call.resolve();
    } catch (Exception e) {
      try {
        openAppDetails();
        call.resolve();
      } catch (Exception e2) {
        call.reject(e2.getMessage());
      }
    }
  }

  @PluginMethod
  public void requestIgnoreBatteryOptimizations(PluginCall call) {
    openBatteryOptimizationSettings(call);
  }

  @PluginMethod
  public void openBatteryOptimizationSettings(PluginCall call) {
    try {
      Intent intent = new Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS);
      intent.setData(Uri.parse("package:" + getContext().getPackageName()));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      getContext().startActivity(intent);
      call.resolve();
    } catch (Exception e) {
      try {
        Intent fallback = new Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS);
        fallback.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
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
      openAppDetails();
      call.resolve();
    } catch (Exception e) {
      call.reject(e.getMessage());
    }
  }

  @PluginMethod
  public void openAutoStartSettings(PluginCall call) {
    PackageManager pm = getContext().getPackageManager();

    // 1) Infinix / Tecno / Itel (Transsion Phone Master)
    try {
      Intent intent = new Intent("com.cyin.himgr.applicationmanager.view.activities.AUTO_START_ACTIVITY");
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.transsion.phonemaster", "com.cyin.himgr.autostart.AutoStartActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }
    try {
      Intent intent = new Intent(Intent.ACTION_VIEW);
      intent.setData(Uri.parse("phonemaster://com.transsion.phonemaster/AutoStart"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }

    // 2) Xiaomi / Redmi / POCO
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.miui.securitycenter",
              "com.miui.permcenter.autostart.AutoStartManagementActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }

    // 3) Oppo / Realme / OnePlus
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.coloros.safecenter",
              "com.coloros.safecenter.permission.startup.StartupAppListActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.coloros.safecenter",
              "com.coloros.safecenter.startupapp.StartupAppListActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.oplus.battery", "com.oplus.startupapp.view.StartupAppListActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }

    // 4) Vivo
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.iqoo.secure", "com.iqoo.secure.ui.phoneoptimize.BgStartUpManager"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.iqoo.secure", "com.iqoo.secure.ui.phoneoptimize.AddWhiteListActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.vivo.permissionmanager",
              "com.vivo.permissionmanager.activity.BgStartUpManagerActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }

    // 5) Huawei / Honor
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.huawei.systemmanager",
              "com.huawei.systemmanager.startupmgr.ui.StartupNormalAppListActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.huawei.systemmanager",
              "com.huawei.systemmanager.optimize.process.ProtectActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }
    try {
      Intent intent = new Intent();
      intent.setComponent(
          new ComponentName(
              "com.huawei.systemmanager",
              "com.huawei.systemmanager.appcontrol.activity.StartupAppControlActivity"));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      if (intent.resolveActivity(pm) != null) {
        getContext().startActivity(intent);
        call.resolve();
        return;
      }
    } catch (Exception ignored) {
    }

    // 6) Fallback seguro
    try {
      openAppDetails();
    } catch (Exception ignored) {
    }
    call.resolve();
  }

  @PluginMethod
  public void armTimer(PluginCall call) {
    call.reject(UNAVAILABLE);
  }

  @PluginMethod
  public void disarmTimer(PluginCall call) {
    call.reject(UNAVAILABLE);
  }

  @PluginMethod
  public void armTabata(PluginCall call) {
    call.reject(UNAVAILABLE);
  }

  @PluginMethod
  public void disarmTabata(PluginCall call) {
    call.reject(UNAVAILABLE);
  }

  @PluginMethod
  public void setTabataMuted(PluginCall call) {
    call.reject(UNAVAILABLE);
  }

  @PluginMethod
  public void consumeTabataStop(PluginCall call) {
    call.reject(UNAVAILABLE);
  }

  private boolean scheduleOne(JSONObject item) {
    if (item == null) {
      return false;
    }
    String id = idToString(item.opt("id"));
    long at = readAtMillis(item.opt("at"));
    if (id == null || at <= 0L) {
      return false;
    }
    String title = item.optString("title", "¡Recuerda!");
    String body = item.optString("body", "");
    String kind = BloomoraAlarmDelivery.resolveKind(id, item.optString("kind", ""));
    BloomoraAlarmScheduler.schedule(getContext(), id, title, body, at, kind);
    return true;
  }

  private static String idToString(Object raw) {
    if (raw == null || raw == JSONObject.NULL) {
      return null;
    }
    if (raw instanceof Number) {
      return String.valueOf(((Number) raw).longValue());
    }
    String text = String.valueOf(raw).trim();
    if (text.isEmpty() || "null".equals(text)) {
      return null;
    }
    try {
      return String.valueOf(new java.math.BigDecimal(text).longValue());
    } catch (Exception ignored) {
      return text;
    }
  }

  private static long readAtMillis(Object raw) {
    if (raw == null || raw == JSONObject.NULL) {
      return -1L;
    }
    if (raw instanceof Number) {
      return ((Number) raw).longValue();
    }
    try {
      return (long) Double.parseDouble(String.valueOf(raw).trim());
    } catch (Exception ignored) {
      return -1L;
    }
  }

  private static boolean ignoringBatteryOptimizations(Context ctx) {
    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
        PowerManager pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
        return pm != null && pm.isIgnoringBatteryOptimizations(ctx.getPackageName());
      }
    } catch (Exception ignored) {
      return false;
    }
    return true;
  }

  private void openAppDetails() {
    Intent intent = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS);
    intent.setData(Uri.parse("package:" + getContext().getPackageName()));
    intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    getContext().startActivity(intent);
  }
}
