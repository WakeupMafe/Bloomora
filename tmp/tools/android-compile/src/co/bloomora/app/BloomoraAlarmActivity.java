package co.bloomora.app;

import android.app.Activity;
import android.app.KeyguardManager;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioAttributes;
import android.media.Ringtone;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * DeskClock-style full-screen alarm UI: shows over lock screen and turns screen on.
 * Visual language matches Bloomora web (pastel lavender / rose).
 */
public class BloomoraAlarmActivity extends Activity {
  public static final String EXTRA_ALARM_ID = "bloomora_alarm_id";
  public static final String EXTRA_TITLE = "bloomora_alarm_title";
  public static final String EXTRA_BODY = "bloomora_alarm_body";
  public static final String EXTRA_URL = "bloomora_alarm_url";
  public static final String EXTRA_KIND = "bloomora_alarm_kind";
  public static final String EXTRA_SNOOZE_COUNT = "bloomora_alarm_snooze_count";
  public static final String EXTRA_RUTINA_ID = "bloomora_alarm_rutina_id";

  // Bloomora brand tokens (globals.css)
  private static final int COLOR_SNOW = 0xFFFAF8FF;
  private static final int COLOR_MIST = 0xFFF3F0FB;
  private static final int COLOR_BLUSH = 0xFFFDEEF4;
  private static final int COLOR_ROSE = 0xFFF4B8D0;
  private static final int COLOR_ROSE_DEEP = 0xFFE89BB8;
  private static final int COLOR_VIOLET = 0xFF7C6BB5;
  private static final int COLOR_DEEP = 0xFF5B4A8C;
  private static final int COLOR_TEXT = 0xFF4A3F6B;
  private static final int COLOR_MUTED = 0xFF8B7FB0;
  private static final int COLOR_WHITE = 0xFFFFFFFF;
  private static final int COLOR_CARD = 0xFFFFFFF8;

  private Ringtone ringtone;
  private Vibrator vibrator;
  private int alarmId = -1;
  private int snoozeCount = 0;
  private int rutinaId = 0;
  private String alarmKind = null;

  @Override
  protected void onCreate(Bundle savedInstanceState) {
    super.onCreate(savedInstanceState);
    setVolumeControlStream(android.media.AudioManager.STREAM_ALARM);
    applyLockScreenFlags();
    tintSystemBars();
    readExtras(getIntent());
    setContentView(buildUi());
    startAlert();
  }

  @Override
  protected void onNewIntent(Intent intent) {
    super.onNewIntent(intent);
    setIntent(intent);
    readExtras(intent);
    setContentView(buildUi());
    startAlert();
  }

  @Override
  protected void onDestroy() {
    stopAlert();
    super.onDestroy();
  }

  private void tintSystemBars() {
    try {
      getWindow().setStatusBarColor(COLOR_SNOW);
      getWindow().setNavigationBarColor(COLOR_BLUSH);
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
        View decor = getWindow().getDecorView();
        int flags = decor.getSystemUiVisibility();
        flags |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
        decor.setSystemUiVisibility(flags);
      }
    } catch (Exception ignored) {
    }
  }

  private void applyLockScreenFlags() {
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
      setShowWhenLocked(true);
      setTurnScreenOn(true);
      KeyguardManager km = (KeyguardManager) getSystemService(Context.KEYGUARD_SERVICE);
      if (km != null) {
        km.requestDismissKeyguard(this, null);
      }
    }
    getWindow()
        .addFlags(
            WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                | WindowManager.LayoutParams.FLAG_ALLOW_LOCK_WHILE_SCREEN_ON);
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O_MR1) {
      getWindow()
          .addFlags(
              WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED
                  | WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
                  | WindowManager.LayoutParams.FLAG_DISMISS_KEYGUARD);
    }
  }

  private void readExtras(Intent intent) {
    if (intent == null) return;
    alarmId = intent.getIntExtra(EXTRA_ALARM_ID, -1);
    snoozeCount = intent.getIntExtra(EXTRA_SNOOZE_COUNT, 0);
    rutinaId = intent.getIntExtra(EXTRA_RUTINA_ID, 0);
    alarmKind = intent.getStringExtra(EXTRA_KIND);
  }

  private boolean isRutinaAlarm() {
    return "rutina-alarm".equals(alarmKind);
  }

  private View buildUi() {
    Intent intent = getIntent();
    String title = intent != null ? intent.getStringExtra(EXTRA_TITLE) : null;
    String body = intent != null ? intent.getStringExtra(EXTRA_BODY) : null;
    if (title == null || title.trim().isEmpty()) title = "¡Recuerda!";
    if (body == null) body = "";

    String kind = alarmKind;
    boolean isTimer = "pomodoro".equals(kind) || "tabata".equals(kind);
    String headline = isTimer ? title : "¡Recuerda!";
    String detail = body;
    // Avoid duplicating "¡Recuerda!" when the notification title is the same.
    if (!isTimer && !TextUtils.isEmpty(title) && !title.trim().equalsIgnoreCase("¡Recuerda!")) {
      if (TextUtils.isEmpty(detail)) {
        detail = title;
      } else if (!detail.contains(title)) {
        detail = title + "\n" + detail;
      }
    }

    FrameLayout shell = new FrameLayout(this);
    shell.setBackground(softBackground());

    LinearLayout root = new LinearLayout(this);
    root.setOrientation(LinearLayout.VERTICAL);
    root.setGravity(Gravity.CENTER_HORIZONTAL);
    int pad = dp(28);
    root.setPadding(pad, dp(48), pad, pad);

    TextView brand = new TextView(this);
    brand.setText("Bloomora");
    brand.setTextColor(COLOR_VIOLET);
    brand.setTextSize(20);
    brand.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
    brand.setGravity(Gravity.CENTER_HORIZONTAL);
    brand.setLetterSpacing(0.04f);
    root.addView(brand);

    TextView clock = new TextView(this);
    clock.setText(currentClockLabel());
    clock.setTextColor(COLOR_DEEP);
    clock.setTextSize(42);
    clock.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
    clock.setGravity(Gravity.CENTER_HORIZONTAL);
    LinearLayout.LayoutParams clockLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    clockLp.topMargin = dp(28);
    clock.setLayoutParams(clockLp);
    root.addView(clock);

    LinearLayout card = new LinearLayout(this);
    card.setOrientation(LinearLayout.VERTICAL);
    card.setGravity(Gravity.CENTER_HORIZONTAL);
    card.setBackground(cardBackground());
    int cardPad = dp(22);
    card.setPadding(cardPad, cardPad, cardPad, cardPad);
    LinearLayout.LayoutParams cardLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    cardLp.topMargin = dp(28);
    card.setLayoutParams(cardLp);

    TextView headlineView = new TextView(this);
    headlineView.setText(headline);
    headlineView.setTextColor(COLOR_DEEP);
    headlineView.setTextSize(28);
    headlineView.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
    headlineView.setGravity(Gravity.CENTER_HORIZONTAL);
    card.addView(headlineView);

    if (!TextUtils.isEmpty(detail)) {
      TextView detailView = new TextView(this);
      detailView.setText(detail);
      detailView.setTextColor(COLOR_TEXT);
      detailView.setTextSize(17);
      detailView.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
      detailView.setGravity(Gravity.CENTER_HORIZONTAL);
      detailView.setLineSpacing(dp(4), 1f);
      LinearLayout.LayoutParams dl =
          new LinearLayout.LayoutParams(
              LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
      dl.topMargin = dp(12);
      detailView.setLayoutParams(dl);
      card.addView(detailView);
    }

    TextView hint = new TextView(this);
    hint.setText(
        isTimer
            ? "Bloomora · Pomodoro"
            : isRutinaAlarm()
                ? "Alarma de rutina"
                : "Tu recordatorio Bloomora");
    hint.setTextColor(COLOR_MUTED);
    hint.setTextSize(13);
    hint.setGravity(Gravity.CENTER_HORIZONTAL);
    LinearLayout.LayoutParams hintLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    hintLp.topMargin = dp(14);
    hint.setLayoutParams(hintLp);
    card.addView(hint);

    root.addView(card);

    View spacer = new View(this);
    LinearLayout.LayoutParams sp =
        new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f);
    spacer.setLayoutParams(sp);
    root.addView(spacer);

    if (isRutinaAlarm() && snoozeCount < BloomoraAlarmReceiver.MAX_SNOOZES) {
      int remaining = BloomoraAlarmReceiver.MAX_SNOOZES - snoozeCount;
      Button snooze = new Button(this);
      snooze.setText("Posponer 5 min (quedan " + remaining + ")");
      snooze.setAllCaps(false);
      snooze.setTextSize(16);
      snooze.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
      snooze.setTextColor(COLOR_VIOLET);
      snooze.setBackground(outlinePill());
      snooze.setOnClickListener(v -> snoozeAlarm());
      LinearLayout.LayoutParams snoozeLp =
          new LinearLayout.LayoutParams(
              LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
      snoozeLp.height = dp(50);
      snooze.setLayoutParams(snoozeLp);
      snooze.setStateListAnimator(null);
      root.addView(snooze);
    }

    Button stop = new Button(this);
    stop.setText("Detener");
    stop.setAllCaps(false);
    stop.setTextSize(17);
    stop.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
    stop.setTextColor(COLOR_WHITE);
    stop.setBackground(pillButton(COLOR_ROSE_DEEP, COLOR_ROSE));
    stop.setOnClickListener(v -> dismissAlarm(false));
    LinearLayout.LayoutParams stopLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    stopLp.topMargin = dp(12);
    stopLp.height = dp(54);
    stop.setLayoutParams(stopLp);
    stop.setStateListAnimator(null);
    root.addView(stop);

    Button open = new Button(this);
    open.setText("Abrir Bloomora");
    open.setAllCaps(false);
    open.setTextSize(16);
    open.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
    open.setTextColor(COLOR_VIOLET);
    open.setBackground(outlinePill());
    open.setOnClickListener(v -> dismissAlarm(true));
    LinearLayout.LayoutParams openLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    openLp.topMargin = dp(12);
    openLp.height = dp(50);
    open.setLayoutParams(openLp);
    open.setStateListAnimator(null);
    root.addView(open);

    ScrollView scroll = new ScrollView(this);
    scroll.setFillViewport(true);
    scroll.setBackgroundColor(Color.TRANSPARENT);
    scroll.addView(
        root,
        new ViewGroup.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
    shell.addView(
        scroll,
        new FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
    return shell;
  }

  private GradientDrawable softBackground() {
    GradientDrawable bg =
        new GradientDrawable(
            GradientDrawable.Orientation.TL_BR,
            new int[] {COLOR_SNOW, COLOR_BLUSH, COLOR_MIST});
    bg.setGradientType(GradientDrawable.LINEAR_GRADIENT);
    return bg;
  }

  private GradientDrawable cardBackground() {
    GradientDrawable card = new GradientDrawable();
    card.setColor(COLOR_CARD);
    card.setCornerRadius(dp(28));
    card.setStroke(dp(1), 0x1F5B4A8C);
    return card;
  }

  private GradientDrawable pillButton(int from, int to) {
    GradientDrawable btn =
        new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[] {from, to});
    btn.setCornerRadius(dp(999));
    return btn;
  }

  private GradientDrawable outlinePill() {
    GradientDrawable btn = new GradientDrawable();
    btn.setColor(COLOR_WHITE);
    btn.setCornerRadius(dp(999));
    btn.setStroke(dp(2), 0x66B8A8E8);
    return btn;
  }

  private String currentClockLabel() {
    try {
      SimpleDateFormat fmt = new SimpleDateFormat("h:mm a", Locale.getDefault());
      return fmt.format(new Date()).toUpperCase(Locale.getDefault());
    } catch (Exception e) {
      return "";
    }
  }

  private void startAlert() {
    stopAlert();
    try {
      Uri uri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM);
      if (uri == null) {
        uri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION);
      }
      ringtone = RingtoneManager.getRingtone(getApplicationContext(), uri);
      if (ringtone != null) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
          ringtone.setLooping(true);
        }
        AudioAttributes attrs =
            new AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_ALARM)
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .build();
        ringtone.setAudioAttributes(attrs);
        ringtone.play();
      }
    } catch (Exception ignored) {
    }

    try {
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
        VibratorManager vm = (VibratorManager) getSystemService(Context.VIBRATOR_MANAGER_SERVICE);
        vibrator = vm != null ? vm.getDefaultVibrator() : null;
      } else {
        vibrator = (Vibrator) getSystemService(Context.VIBRATOR_SERVICE);
      }
      if (vibrator != null && vibrator.hasVibrator()) {
        long[] pattern = new long[] {0, 500, 400, 500, 400, 500};
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
          vibrator.vibrate(VibrationEffect.createWaveform(pattern, 0));
        } else {
          vibrator.vibrate(pattern, 0);
        }
      }
    } catch (Exception ignored) {
    }
  }

  private void stopAlert() {
    try {
      if (ringtone != null) {
        if (ringtone.isPlaying()) ringtone.stop();
        ringtone = null;
      }
    } catch (Exception ignored) {
    }
    try {
      if (vibrator != null) {
        vibrator.cancel();
        vibrator = null;
      }
    } catch (Exception ignored) {
    }
  }

  private void snoozeAlarm() {
    stopAlert();
    Intent intent = getIntent();
    String title = intent != null ? intent.getStringExtra(EXTRA_TITLE) : "¡Recuerda!";
    String body = intent != null ? intent.getStringExtra(EXTRA_BODY) : "";
    String url = intent != null ? intent.getStringExtra(EXTRA_URL) : "/app/routines";
    if (title == null) title = "¡Recuerda!";
    if (body == null) body = "";
    BloomoraAlarmScheduler.snoozeRutinaAlarm(
        this, alarmId, title, body, url, snoozeCount, rutinaId);
    try {
      NotificationManager nm =
          (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
      if (nm != null && alarmId > 0) nm.cancel(alarmId);
    } catch (Exception ignored) {
    }
    finish();
  }

  private void dismissAlarm(boolean openApp) {
    stopAlert();
    if (isRutinaAlarm()) {
      BloomoraAlarmScheduler.cancelRutinaAlarmAndSnoozes(this, alarmId, rutinaId);
    } else if (alarmId > 0) {
      try {
        NotificationManager nm =
            (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm != null) nm.cancel(alarmId);
      } catch (Exception ignored) {
      }
      BloomoraAlarmScheduler.cancel(this, alarmId);
    }

    if (openApp) {
      String url = getIntent() != null ? getIntent().getStringExtra(EXTRA_URL) : null;
      startActivity(BloomoraAlarmReceiver.openAppIntent(this, url));
    }
    finish();
  }

  private int dp(int value) {
    float density = getResources().getDisplayMetrics().density;
    return Math.round(value * density);
  }
}
