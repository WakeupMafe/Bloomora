package co.bloomora.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.media.AudioAttributes;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.speech.tts.TextToSpeech;
import android.util.Log;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/** C18: Tabata en segundo plano. Avisos, voz y notificación fija nativos, al segundo exacto. */
public class BloomoraTabataService extends Service {
  private static final String TAG = "BloomoraTabata";
  public static final String CHANNEL_ONGOING = "bloomora-tabata-ongoing";
  public static final String CHANNEL_ALERTS = "bloomora-tabata-alerts-v1";
  public static final int NOTIF_ONGOING = 771001;
  public static final int NOTIF_ALERT = 771002;
  public static final String ACTION_START = "co.bloomora.app.TABATA_START";
  public static final String ACTION_STOP = "co.bloomora.app.TABATA_STOP";
  public static final String ACTION_USER_STOP = "co.bloomora.app.TABATA_USER_STOP";
  public static final String ACTION_MUTE = "co.bloomora.app.TABATA_MUTE";
  public static final String EXTRA_EVENTS = "events";
  public static final String EXTRA_NAME = "name";
  public static final String EXTRA_MUTED = "muted";
  public static final String PREFS = "bloomora_tabata";
  public static final String KEY_STOPPED_AT = "stopped_at";
  private static final long LATE_LIMIT_MS = 20000L;

  private static final class Event {
    long elapsedAt;
    String title;
    String body;
    String speak;
    String block;
    long blockEndsAt;
  }

  private final Handler handler = new Handler(Looper.getMainLooper());
  private final ArrayList<Event> events = new ArrayList<>();
  private int nextIndex = 0;
  private boolean muted = false;
  private String name = "Tabata";
  private String currentBlock = "";
  private long currentBlockEndsAt = 0L;
  private TextToSpeech tts;
  private boolean ttsReady = false;
  private String pendingSpeak;
  private PowerManager.WakeLock wakeLock;

  private final Runnable tick =
      new Runnable() {
        @Override
        public void run() {
          fireDue();
        }
      };

  @Override
  public IBinder onBind(Intent intent) {
    return null;
  }

  @Override
  public void onCreate() {
    super.onCreate();
    tts = new TextToSpeech(this, status -> onTtsInit(status));
  }

  private void onTtsInit(int status) {
    if (status != TextToSpeech.SUCCESS || tts == null) return;
    int r = tts.setLanguage(new Locale("es", "US"));
    if (r == TextToSpeech.LANG_MISSING_DATA || r == TextToSpeech.LANG_NOT_SUPPORTED) {
      r = tts.setLanguage(new Locale("es", "ES"));
    }
    if (r == TextToSpeech.LANG_MISSING_DATA || r == TextToSpeech.LANG_NOT_SUPPORTED) {
      r = tts.setLanguage(new Locale("es"));
    }
    ttsReady = r != TextToSpeech.LANG_MISSING_DATA && r != TextToSpeech.LANG_NOT_SUPPORTED;
    if (!ttsReady) return;
    tts.setSpeechRate(1.05f);
    tts.setAudioAttributes(
        new AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ASSISTANCE_NAVIGATION_GUIDANCE)
            .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
            .build());
    if (pendingSpeak != null) {
      String text = pendingSpeak;
      pendingSpeak = null;
      speak(text);
    }
  }

  @Override
  public int onStartCommand(Intent intent, int flags, int startId) {
    String action = intent != null ? intent.getAction() : null;
    if (intent == null || ACTION_STOP.equals(action)) {
      cancelAlert();
      shutdown();
      return START_NOT_STICKY;
    }
    if (ACTION_USER_STOP.equals(action)) {
      getSharedPreferences(PREFS, MODE_PRIVATE)
          .edit()
          .putLong(KEY_STOPPED_AT, System.currentTimeMillis())
          .apply();
      cancelAlert();
      shutdown();
      return START_NOT_STICKY;
    }
    if (ACTION_MUTE.equals(action)) {
      muted = intent.getBooleanExtra(EXTRA_MUTED, false);
      if (muted && tts != null) tts.stop();
      if (events.isEmpty()) stopSelf();
      return START_NOT_STICKY;
    }
    getSharedPreferences(PREFS, MODE_PRIVATE).edit().remove(KEY_STOPPED_AT).apply();
    String n = intent.getStringExtra(EXTRA_NAME);
    name = n == null || n.trim().isEmpty() ? "Tabata" : n;
    muted = intent.getBooleanExtra(EXTRA_MUTED, false);
    currentBlock = "";
    currentBlockEndsAt = 0L;
    ensureChannels(this);
    startAsForeground();
    handler.removeCallbacksAndMessages(null);
    parseEvents(intent.getStringExtra(EXTRA_EVENTS));
    if (events.isEmpty()) {
      shutdown();
      return START_NOT_STICKY;
    }
    acquireWakeLock();
    scheduleNext();
    Log.i(TAG, "armed events=" + events.size());
    return START_NOT_STICKY;
  }

  private void parseEvents(String json) {
    events.clear();
    nextIndex = 0;
    if (json == null) return;
    long nowWall = System.currentTimeMillis();
    long nowEl = SystemClock.elapsedRealtime();
    try {
      JSONArray arr = new JSONArray(json);
      for (int i = 0; i < arr.length(); i++) {
        JSONObject o = arr.optJSONObject(i);
        if (o == null) continue;
        long at = (long) o.optDouble("at", 0);
        if (at <= nowWall - 1000L) continue;
        Event e = new Event();
        e.elapsedAt = nowEl + (at - nowWall);
        e.title = o.optString("title", "");
        e.body = o.optString("body", "");
        e.speak = o.optString("speak", "");
        e.block = o.optString("block", "");
        e.blockEndsAt = (long) o.optDouble("blockEndsAt", 0);
        events.add(e);
      }
    } catch (Exception ex) {
      Log.e(TAG, "bad events", ex);
    }
    Collections.sort(events, (a, b) -> Long.compare(a.elapsedAt, b.elapsedAt));
  }

  private void scheduleNext() {
    handler.removeCallbacksAndMessages(null);
    if (nextIndex >= events.size()) {
      handler.postDelayed(this::shutdown, 6000L);
      return;
    }
    long delay = events.get(nextIndex).elapsedAt - SystemClock.elapsedRealtime();
    handler.postDelayed(tick, Math.max(0L, delay));
  }

  private void fireDue() {
    long now = SystemClock.elapsedRealtime();
    boolean blockChanged = false;
    while (nextIndex < events.size() && events.get(nextIndex).elapsedAt <= now + 150L) {
      Event e = events.get(nextIndex++);
      if (!e.block.isEmpty()) {
        currentBlock = e.block;
        currentBlockEndsAt = e.blockEndsAt;
        blockChanged = true;
      }
      if (now - e.elapsedAt > LATE_LIMIT_MS) continue;
      if (!e.title.isEmpty()) postAlert(e.title, e.body);
      if (!e.speak.isEmpty()) speak(e.speak);
    }
    if (blockChanged) updateOngoing();
    scheduleNext();
  }

  private void speak(String text) {
    if (muted || tts == null) return;
    if (!ttsReady) {
      pendingSpeak = text;
      return;
    }
    tts.speak(text, TextToSpeech.QUEUE_FLUSH, null, "tabata-" + SystemClock.elapsedRealtime());
  }

  private int piFlags() {
    int flags = PendingIntent.FLAG_UPDATE_CURRENT;
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) flags |= PendingIntent.FLAG_IMMUTABLE;
    return flags;
  }

  private PendingIntent openPi() {
    Intent open = BloomoraAlarmReceiver.openAppIntent(this, "/app");
    return PendingIntent.getActivity(this, NOTIF_ONGOING, open, piFlags());
  }

  private PendingIntent stopPi() {
    Intent i = new Intent(this, BloomoraTabataService.class);
    i.setAction(ACTION_USER_STOP);
    return PendingIntent.getService(this, NOTIF_ONGOING + 1, i, piFlags());
  }

  private int appIcon() {
    int icon = getApplicationInfo().icon;
    return icon != 0 ? icon : android.R.drawable.ic_lock_idle_alarm;
  }

  private Notification.Builder builder(String channel) {
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) return new Notification.Builder(this, channel);
    return new Notification.Builder(this);
  }

  private void postAlert(String title, String body) {
    NotificationManager nm = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) return;
    Notification.Builder b = builder(CHANNEL_ALERTS);
    b.setSmallIcon(appIcon())
        .setContentTitle(title)
        .setContentText(body)
        .setAutoCancel(true)
        .setCategory(Notification.CATEGORY_REMINDER)
        .setPriority(Notification.PRIORITY_HIGH)
        .setDefaults(Notification.DEFAULT_ALL)
        .setColor(0xFFC2417A)
        .setContentIntent(openPi());
    try {
      nm.notify(NOTIF_ALERT, b.build());
    } catch (Exception ex) {
      Log.e(TAG, "notify failed", ex);
    }
  }

  private void cancelAlert() {
    NotificationManager nm = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm != null) nm.cancel(NOTIF_ALERT);
  }

  private Notification buildOngoing() {
    String title = currentBlock.isEmpty() ? "Tabata en curso" : "Tabata en curso · " + currentBlock;
    Notification.Builder b = builder(CHANNEL_ONGOING);
    b.setSmallIcon(appIcon())
        .setContentTitle(title)
        .setContentText(name)
        .setOngoing(true)
        .setOnlyAlertOnce(true)
        .setCategory(Notification.CATEGORY_PROGRESS)
        .setPriority(Notification.PRIORITY_LOW)
        .setColor(0xFFC2417A)
        .setContentIntent(openPi())
        .addAction(android.R.drawable.ic_menu_close_clear_cancel, "Terminar", stopPi());
    if (currentBlockEndsAt > System.currentTimeMillis()) {
      b.setWhen(currentBlockEndsAt).setShowWhen(true).setUsesChronometer(true);
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) b.setChronometerCountDown(true);
    }
    return b.build();
  }

  private void updateOngoing() {
    NotificationManager nm = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) return;
    try {
      nm.notify(NOTIF_ONGOING, buildOngoing());
    } catch (Exception ex) {
      Log.e(TAG, "ongoing update failed", ex);
    }
  }

  private void startAsForeground() {
    Notification ongoing = buildOngoing();
    try {
      if (Build.VERSION.SDK_INT >= 34) {
        startForeground(NOTIF_ONGOING, ongoing, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE);
      } else {
        startForeground(NOTIF_ONGOING, ongoing);
      }
    } catch (Exception e) {
      Log.e(TAG, "startForeground failed", e);
    }
  }

  private void acquireWakeLock() {
    try {
      if (wakeLock == null) {
        PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
        if (pm == null) return;
        wakeLock = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "Bloomora:tabata");
        wakeLock.setReferenceCounted(false);
      }
      long total = events.get(events.size() - 1).elapsedAt - SystemClock.elapsedRealtime() + 60000L;
      wakeLock.acquire(Math.max(60000L, total));
    } catch (Exception e) {
      Log.e(TAG, "wakelock failed", e);
    }
  }

  private void releaseWakeLock() {
    try {
      if (wakeLock != null && wakeLock.isHeld()) wakeLock.release();
    } catch (Exception ignored) {
    }
  }

  private void shutdown() {
    handler.removeCallbacksAndMessages(null);
    events.clear();
    nextIndex = 0;
    pendingSpeak = null;
    currentBlock = "";
    currentBlockEndsAt = 0L;
    if (tts != null) tts.stop();
    releaseWakeLock();
    try {
      stopForeground(true);
    } catch (Exception ignored) {
    }
    stopSelf();
  }

  @Override
  public void onDestroy() {
    handler.removeCallbacksAndMessages(null);
    releaseWakeLock();
    if (tts != null) {
      tts.stop();
      tts.shutdown();
      tts = null;
    }
    super.onDestroy();
  }

  static void ensureChannels(Context context) {
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return;
    NotificationManager nm =
        (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
    if (nm == null) return;
    if (nm.getNotificationChannel(CHANNEL_ONGOING) == null) {
      NotificationChannel ch =
          new NotificationChannel(CHANNEL_ONGOING, "Tabata en curso", NotificationManager.IMPORTANCE_LOW);
      ch.setShowBadge(false);
      nm.createNotificationChannel(ch);
    }
    if (nm.getNotificationChannel(CHANNEL_ALERTS) == null) {
      NotificationChannel ch =
          new NotificationChannel(CHANNEL_ALERTS, "Avisos de Tabata", NotificationManager.IMPORTANCE_HIGH);
      ch.enableVibration(true);
      ch.setVibrationPattern(new long[] {0, 250, 120, 250});
      nm.createNotificationChannel(ch);
    }
  }

  public static void start(Context context, String eventsJson, String name, boolean muted) {
    Intent i = new Intent(context, BloomoraTabataService.class);
    i.setAction(ACTION_START);
    i.putExtra(EXTRA_EVENTS, eventsJson);
    i.putExtra(EXTRA_NAME, name);
    i.putExtra(EXTRA_MUTED, muted);
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      context.startForegroundService(i);
    } else {
      context.startService(i);
    }
  }

  public static void stop(Context context) {
    Intent i = new Intent(context, BloomoraTabataService.class);
    i.setAction(ACTION_STOP);
    try {
      context.startService(i);
    } catch (Exception e) {
      try {
        context.stopService(new Intent(context, BloomoraTabataService.class));
      } catch (Exception ignored) {
      }
    }
  }

  public static void setMuted(Context context, boolean muted) {
    Intent i = new Intent(context, BloomoraTabataService.class);
    i.setAction(ACTION_MUTE);
    i.putExtra(EXTRA_MUTED, muted);
    try {
      context.startService(i);
    } catch (Exception ignored) {
    }
  }
}
