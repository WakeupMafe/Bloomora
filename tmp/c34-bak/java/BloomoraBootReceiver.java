package co.bloomora.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

/**
 * C28 · Tras reinicio o actualización de la APK, reprograma alarmas guardadas
 * en SharedPreferences (sin esperar a que abra el JS).
 */
public class BloomoraBootReceiver extends BroadcastReceiver {
  private static final String TAG = "BloomoraBoot";

  @Override
  public void onReceive(Context context, Intent intent) {
    if (intent == null) return;
    String action = intent.getAction();
    if (action == null) return;

    boolean restore =
        Intent.ACTION_BOOT_COMPLETED.equals(action)
            || Intent.ACTION_LOCKED_BOOT_COMPLETED.equals(action)
            || Intent.ACTION_MY_PACKAGE_REPLACED.equals(action)
            || "android.intent.action.QUICKBOOT_POWERON".equals(action)
            || "com.htc.intent.action.QUICKBOOT_POWERON".equals(action);

    if (!restore) return;

    Log.i(TAG, "restore alarms after " + action);
    try {
      BloomoraAlarmScheduler.restorePersisted(context.getApplicationContext());
    } catch (Exception e) {
      Log.e(TAG, "restore failed", e);
    }
  }
}
