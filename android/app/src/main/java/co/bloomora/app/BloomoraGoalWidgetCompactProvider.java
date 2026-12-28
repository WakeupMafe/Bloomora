package co.bloomora.app;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;

/** b18 · Widget de meta 2×2. El mediano hereda este ciclo de vida y solo cambia el tamaño. */
public class BloomoraGoalWidgetCompactProvider extends AppWidgetProvider {
  static final String ACTION_PINNED = "co.bloomora.app.action.GOAL_WIDGET_PINNED";
  static final String EXTRA_CONFIG = "bloomora_widget_config";

  protected String size() {
    return BloomoraWidgetStore.SIZE_COMPACT;
  }

  @Override
  public void onReceive(Context context, Intent intent) {
    if (ACTION_PINNED.equals(intent.getAction())) {
      onPinned(context, intent);
      return;
    }
    super.onReceive(context, intent);
  }

  /** El launcher confirmó el pin: Android agrega aquí el appWidgetId recién creado. */
  private void onPinned(Context context, Intent intent) {
    int appWidgetId =
        intent.getIntExtra(
            AppWidgetManager.EXTRA_APPWIDGET_ID, AppWidgetManager.INVALID_APPWIDGET_ID);
    BloomoraWidgetStore.Config config =
        BloomoraWidgetStore.Config.fromJson(intent.getStringExtra(EXTRA_CONFIG));
    if (appWidgetId == AppWidgetManager.INVALID_APPWIDGET_ID || config == null) return;
    BloomoraWidgetStore.writeConfig(context, appWidgetId, config);
    BloomoraWidgetStore.clearPending(context, size());
    BloomoraWidgetRenderer.update(
        context, AppWidgetManager.getInstance(context), appWidgetId, size());
  }

  @Override
  public void onUpdate(Context context, AppWidgetManager manager, int[] appWidgetIds) {
    for (int id : appWidgetIds) {
      BloomoraWidgetStore.adoptPending(context, id, size());
      BloomoraWidgetRenderer.update(context, manager, id, size());
    }
  }

  @Override
  public void onAppWidgetOptionsChanged(
      Context context, AppWidgetManager manager, int appWidgetId, Bundle newOptions) {
    BloomoraWidgetRenderer.update(context, manager, appWidgetId, size());
  }

  @Override
  public void onDeleted(Context context, int[] appWidgetIds) {
    BloomoraWidgetStore.removeConfigs(context, appWidgetIds);
  }
}
