package co.bloomora.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.PowerManager;
import androidx.core.content.ContextCompat;

/** AlarmManager callback: keep the CPU awake and deliver according to kind + app state. */
public class BloomoraAlarmReceiver extends BroadcastReceiver {
  private static final long WAKE_MS = 10_000L;

  @Override
  public void onReceive(Context context, Intent intent) {
    if (context == null || intent == null) {
      return;
    }
    String id = intent.getStringExtra(BloomoraAlarmService.EXTRA_ID);
    String title = intent.getStringExtra(BloomoraAlarmService.EXTRA_TITLE);
    String body = intent.getStringExtra(BloomoraAlarmService.EXTRA_BODY);
    String kind =
        BloomoraAlarmDelivery.resolveKind(
            id, intent.getStringExtra(BloomoraAlarmService.EXTRA_KIND));
    if (id == null || id.trim().isEmpty()) {
      return;
    }
    if (title == null || title.trim().isEmpty()) {
      title = "Alarma Bloomora";
    }
    if (body == null) {
      body = "";
    }

    BloomoraAlarmDelivery.Mode mode = BloomoraAlarmDelivery.decide(context, kind);
    BloomoraAlarmStore.remove(context, id);

    if (mode == BloomoraAlarmDelivery.Mode.DISCARD) {
      return;
    }

    acquireWakeLock(context);

    if (mode == BloomoraAlarmDelivery.Mode.PUSH) {
      BloomoraAlarmDelivery.showPush(context, id, title, body, kind);
      return;
    }

    Intent service = new Intent(context, BloomoraAlarmService.class);
    service.setAction(BloomoraAlarmService.ACTION_RING);
    service.putExtra(BloomoraAlarmService.EXTRA_ID, id);
    service.putExtra(BloomoraAlarmService.EXTRA_TITLE, title);
    service.putExtra(BloomoraAlarmService.EXTRA_BODY, body);
    service.putExtra(BloomoraAlarmService.EXTRA_KIND, kind);
    try {
      ContextCompat.startForegroundService(context, service);
    } catch (Exception ignored) {
    }
  }

  private static void acquireWakeLock(Context context) {
    try {
      PowerManager pm = (PowerManager) context.getSystemService(Context.POWER_SERVICE);
      if (pm == null) {
        return;
      }
      PowerManager.WakeLock wakeLock =
          pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "bloomora:alarm-receiver");
      wakeLock.setReferenceCounted(false);
      wakeLock.acquire(WAKE_MS);
    } catch (Exception ignored) {
    }
  }
}
