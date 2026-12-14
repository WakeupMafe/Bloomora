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

  @PluginMethod
  public void schedule(PluginCall call) {
    JSArray alarms = call.getArray("alarms");
    if (alarms == null) {
      // Single-alarm form
      Integer id = call.getInt("id");
      Double at = call.getDouble("at");
      String title = call.getString("title", "¡Recuerda!");
      String body = call.getString("body", "");
      String url = call.getString("url", "");
      String kind = call.getString("kind", "");
      if (id == null || at == null) {
        call.reject("id and at required");
        return;
      }
      BloomoraAlarmScheduler.schedule(
          getContext(), id, at.longValue(), title, body, url, kind);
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
        BloomoraAlarmScheduler.schedule(getContext(), id, at, title, body, url, kind);
        count++;
      } catch (Exception e) {
        // skip bad item
      }
    }
    JSObject ret = new JSObject();
    ret.put("scheduled", count);
    call.resolve(ret);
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
}
