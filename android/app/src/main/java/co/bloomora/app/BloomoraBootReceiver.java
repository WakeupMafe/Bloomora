package co.bloomora.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/** Restores future alarms after reboot or quick boot. */
public class BloomoraBootReceiver extends BroadcastReceiver {
  @Override
  public void onReceive(Context context, Intent intent) {
    if (context == null || intent == null) {
      return;
    }
    String action = intent.getAction();
    if (action == null) {
      return;
    }
    boolean restore =
        Intent.ACTION_BOOT_COMPLETED.equals(action)
            || Intent.ACTION_LOCKED_BOOT_COMPLETED.equals(action)
            || "android.intent.action.QUICKBOOT_POWERON".equals(action)
            || "com.htc.intent.action.QUICKBOOT_POWERON".equals(action);
    if (!restore) {
      return;
    }
    try {
      BloomoraAlarmScheduler.restoreFuture(context.getApplicationContext());
    } catch (Exception ignored) {
    }
  }
}
