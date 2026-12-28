package co.bloomora.app;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;

/** b18 · Puente web → widgets de metas de la pantalla de inicio. */
@CapacitorPlugin(name = "BloomoraWidget")
public class BloomoraWidgetPlugin extends Plugin {

  /** Guarda snapshot y/o tema. Si el tema cambió redibuja todos; si no, solo los de esa meta. */
  @PluginMethod
  public void syncGoalWidgetSnapshot(PluginCall call) {
    try {
      Context context = getContext().getApplicationContext();
      boolean themeChanged = saveTheme(context, call);
      String goalId = saveSnapshot(context, call);
      if (themeChanged) BloomoraWidgetRenderer.refresh(context, null);
      else if (goalId != null) BloomoraWidgetRenderer.refresh(context, goalId);
      call.resolve();
    } catch (Exception e) {
      call.reject("No se pudo sincronizar el widget", e);
    }
  }

  /**
   * Pide al launcher anclar el widget. {@code supported: true} significa que Android mostró su
   * aviso de confirmación, no que la persona ya lo aceptó.
   */
  @PluginMethod
  public void requestPinGoalWidget(PluginCall call) {
    try {
      Context context = getContext().getApplicationContext();
      boolean themeChanged = saveTheme(context, call);
      String goalId = saveSnapshot(context, call);
      if (goalId == null) {
        call.reject("goalId y snapshot son obligatorios");
        return;
      }
      BloomoraWidgetRenderer.refresh(context, themeChanged ? null : goalId);

      BloomoraWidgetStore.Config config =
          new BloomoraWidgetStore.Config(
              goalId,
              call.getString("size"),
              call.getString("themeMode"),
              call.getString("viewMode"));
      BloomoraWidgetStore.writePending(context, config);

      AppWidgetManager manager = AppWidgetManager.getInstance(context);
      boolean supported = manager != null && manager.isRequestPinAppWidgetSupported();
      if (supported) {
        Class<?> provider =
            BloomoraWidgetStore.SIZE_MEDIUM.equals(config.size)
                ? BloomoraGoalWidgetMediumProvider.class
                : BloomoraGoalWidgetCompactProvider.class;
        supported =
            manager.requestPinAppWidget(
                new ComponentName(context, provider),
                null,
                pinnedCallback(context, provider, config));
      }
      JSObject result = new JSObject();
      result.put("supported", supported);
      call.resolve(result);
    } catch (Exception e) {
      call.reject("No se pudo agregar el widget", e);
    }
  }

  /** Mutable a propósito: Android le agrega el appWidgetId. El destino es explícito. */
  private static PendingIntent pinnedCallback(
      Context context, Class<?> provider, BloomoraWidgetStore.Config config) {
    Intent intent = new Intent(context, provider);
    intent.setAction(BloomoraGoalWidgetCompactProvider.ACTION_PINNED);
    intent.putExtra(
        BloomoraGoalWidgetCompactProvider.EXTRA_CONFIG, config.toJson().toString());
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) flags |= PendingIntent.FLAG_MUTABLE;
    int requestCode = (int) (System.currentTimeMillis() & 0x0FFFFFFF);
    return PendingIntent.getBroadcast(context, requestCode, intent, flags);
  }

  private static boolean saveTheme(Context context, PluginCall call) {
    JSObject theme = call.getObject("theme");
    return theme != null && BloomoraWidgetStore.writeTheme(context, theme);
  }

  /** Devuelve el id de la meta guardada, o null si la llamada no trae snapshot. */
  private static String saveSnapshot(Context context, PluginCall call) {
    String goalId = call.getString("goalId");
    JSObject snapshot = call.getObject("snapshot");
    if (goalId == null || goalId.isEmpty() || snapshot == null) return null;
    BloomoraWidgetStore.writeSnapshot(context, goalId, snapshot);
    return goalId;
  }
}
