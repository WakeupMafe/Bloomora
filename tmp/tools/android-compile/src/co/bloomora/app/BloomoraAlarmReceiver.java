package co.bloomora.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.media.AudioAttributes;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.Build;
import android.os.PowerManager;

/**
 * Fires when AlarmManager triggers. Posts CATEGORY_ALARM + fullScreenIntent
 * (DeskClock pattern) so the system can launch BloomoraAlarmActivity over lock screen.
 */
public class BloomoraAlarmReceiver extends BroadcastReceiver {
  public static final String ACTION_FIRE = "co.bloomora.app.ALARM_FIRE";
  public static final String CHANNEL_ID = "bloomora-native-alarm";

  @Override
  public void onReceive(Context context, Intent intent) {
    if (intent == null) return;
    int id = intent.getIntExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, -1);
    String title = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_TITLE);
    String body = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_BODY);
    String url = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_URL);
    String kind = intent.getStringExtra(BloomoraAlarmActivity.EXTRA_KIND);
    if (title == null || title.trim().isEmpty()) title = "¡Recuerda!";
    if (body == null) body = "";
    if (id <= 0) id = (int) (System.currentTimeMillis() & 0x7fffffff);

    wakeCpu(context);
    ensureChannel(context);
    postAlarmNotification(context, id, title, body, url, kind);
  }

  private static void wakeCpu(Context context) {
    try {
      PowerManager pm = (PowerManager) context.getSystemService(Context.POWER_SERVICE);
      if (pm == null) return;
      @SuppressWarnings("deprecation")
      PowerManager.WakeLock wl =
          pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "bloomora:alarm");
      wl.acquire(15_000L);
    } catch (Exception ignored) {
    }
  }

  static void ensureChannel(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return;
    NotificationManager nm =
        (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) return;
    NotificationChannel existing = nm.getNotificationChannel(CHANNEL_ID);
    if (existing != null) return;

    NotificationChannel channel =
        new NotificationChannel(CHANNEL_ID, "Alarmas Bloomora", NotificationManager.IMPORTANCE_HIGH);
    channel.setDescription("Recordatorios sobre pantalla bloqueada");
    channel.enableVibration(true);
    channel.setLockscreenVisibility(Notification.VISIBILITY_PUBLIC);
    channel.setBypassDnd(true);
    Uri sound = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM);
    AudioAttributes attrs =
        new AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ALARM)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build();
    if (sound != null) {
      channel.setSound(sound, attrs);
    }
    nm.createNotificationChannel(channel);
  }

  private static void postAlarmNotification(
      Context context, int id, String title, String body, String url, String kind) {
    NotificationManager nm =
        (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) return;

    Intent fullScreen = new Intent(context, BloomoraAlarmActivity.class);
    fullScreen.setAction("fullscreen_activity");
    fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, id);
    fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_TITLE, title);
    fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_BODY, body);
    if (url != null) fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_URL, url);
    if (kind != null) fullScreen.putExtra(BloomoraAlarmActivity.EXTRA_KIND, kind);
    fullScreen.addFlags(
        Intent.FLAG_ACTIVITY_NEW_TASK
            | Intent.FLAG_ACTIVITY_CLEAR_TOP
            | Intent.FLAG_ACTIVITY_NO_USER_ACTION);

    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
      flags |= PendingIntent.FLAG_IMMUTABLE;
    }
    PendingIntent fullScreenPi =
        PendingIntent.getActivity(context, id, fullScreen, flags);

    Intent content = new Intent(context, BloomoraAlarmActivity.class);
    content.setAction("content_tap");
    content.putExtra(BloomoraAlarmActivity.EXTRA_ALARM_ID, id);
    content.putExtra(BloomoraAlarmActivity.EXTRA_TITLE, title);
    content.putExtra(BloomoraAlarmActivity.EXTRA_BODY, body);
    if (url != null) content.putExtra(BloomoraAlarmActivity.EXTRA_URL, url);
    content.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
    PendingIntent contentPi = PendingIntent.getActivity(context, id + 1_000_000_000, content, flags);

    int icon = context.getApplicationInfo().icon;
    if (icon == 0) icon = android.R.drawable.ic_lock_idle_alarm;

    Notification.Builder builder;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      builder = new Notification.Builder(context, CHANNEL_ID);
    } else {
      builder = new Notification.Builder(context);
    }

    builder
        .setSmallIcon(icon)
        .setContentTitle(title)
        .setContentText(body)
        .setCategory(Notification.CATEGORY_ALARM)
        .setPriority(Notification.PRIORITY_MAX)
        .setVisibility(Notification.VISIBILITY_PUBLIC)
        .setOngoing(true)
        .setAutoCancel(false)
        .setContentIntent(contentPi)
        .setFullScreenIntent(fullScreenPi, true);

    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
      builder.setColor(0xFF7CFFB2);
    }

    nm.notify(id, builder.build());

    // Also try launching directly when possible (helps some OEM skins).
    try {
      context.startActivity(fullScreen);
    } catch (Exception ignored) {
    }
  }
}
