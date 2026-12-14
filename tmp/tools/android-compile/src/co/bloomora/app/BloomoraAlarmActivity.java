package co.bloomora.app;

import android.app.Activity;
import android.app.KeyguardManager;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.media.AudioAttributes;
import android.media.Ringtone;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * DeskClock-style full-screen alarm UI: shows over lock screen and turns screen on.
 */
public class BloomoraAlarmActivity extends Activity {
  public static final String EXTRA_ALARM_ID = "bloomora_alarm_id";
  public static final String EXTRA_TITLE = "bloomora_alarm_title";
  public static final String EXTRA_BODY = "bloomora_alarm_body";
  public static final String EXTRA_URL = "bloomora_alarm_url";
  public static final String EXTRA_KIND = "bloomora_alarm_kind";

  private Ringtone ringtone;
  private Vibrator vibrator;
  private int alarmId = -1;

  @Override
  protected void onCreate(Bundle savedInstanceState) {
    super.onCreate(savedInstanceState);
    setVolumeControlStream(android.media.AudioManager.STREAM_ALARM);
    applyLockScreenFlags();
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
  }

  private View buildUi() {
    Intent intent = getIntent();
    String title =
        intent != null ? intent.getStringExtra(EXTRA_TITLE) : null;
    String body = intent != null ? intent.getStringExtra(EXTRA_BODY) : null;
    if (title == null || title.trim().isEmpty()) title = "¡Recuerda!";
    if (body == null) body = "";

    LinearLayout root = new LinearLayout(this);
    root.setOrientation(LinearLayout.VERTICAL);
    root.setGravity(Gravity.CENTER_HORIZONTAL);
    root.setBackgroundColor(Color.parseColor("#0F1A14"));
    int pad = dp(28);
    root.setPadding(pad, dp(56), pad, pad);

    TextView brand = new TextView(this);
    brand.setText("Bloomora");
    brand.setTextColor(Color.parseColor("#7CFFB2"));
    brand.setTextSize(18);
    brand.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
    brand.setGravity(Gravity.CENTER_HORIZONTAL);
    root.addView(brand);

    TextView headline = new TextView(this);
    headline.setText("¡Recuerda!");
    headline.setTextColor(Color.WHITE);
    headline.setTextSize(36);
    headline.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
    headline.setGravity(Gravity.CENTER_HORIZONTAL);
    LinearLayout.LayoutParams hl =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    hl.topMargin = dp(24);
    headline.setLayoutParams(hl);
    root.addView(headline);

    TextView titleView = new TextView(this);
    titleView.setText(title);
    titleView.setTextColor(Color.parseColor("#E8FFF2"));
    titleView.setTextSize(22);
    titleView.setGravity(Gravity.CENTER_HORIZONTAL);
    LinearLayout.LayoutParams tl =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    tl.topMargin = dp(20);
    titleView.setLayoutParams(tl);
    root.addView(titleView);

    if (!body.isEmpty() && !body.equals(title)) {
      TextView bodyView = new TextView(this);
      bodyView.setText(body);
      bodyView.setTextColor(Color.parseColor("#A8C4B4"));
      bodyView.setTextSize(16);
      bodyView.setGravity(Gravity.CENTER_HORIZONTAL);
      LinearLayout.LayoutParams bl =
          new LinearLayout.LayoutParams(
              LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
      bl.topMargin = dp(12);
      bodyView.setLayoutParams(bl);
      root.addView(bodyView);
    }

    LinearLayout spacer = new LinearLayout(this);
    LinearLayout.LayoutParams sp =
        new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f);
    spacer.setLayoutParams(sp);
    root.addView(spacer);

    Button stop = new Button(this);
    stop.setText("Detener");
    stop.setAllCaps(false);
    stop.setTextSize(18);
    stop.setTextColor(Color.parseColor("#0F1A14"));
    stop.setBackgroundColor(Color.parseColor("#7CFFB2"));
    stop.setOnClickListener(v -> dismissAlarm(false));
    LinearLayout.LayoutParams stopLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    stopLp.height = dp(52);
    stop.setLayoutParams(stopLp);
    root.addView(stop);

    Button open = new Button(this);
    open.setText("Abrir Bloomora");
    open.setAllCaps(false);
    open.setTextSize(16);
    open.setTextColor(Color.parseColor("#7CFFB2"));
    open.setBackgroundColor(Color.TRANSPARENT);
    open.setOnClickListener(v -> dismissAlarm(true));
    LinearLayout.LayoutParams openLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    openLp.topMargin = dp(12);
    openLp.height = dp(48);
    open.setLayoutParams(openLp);
    root.addView(open);

    ScrollView scroll = new ScrollView(this);
    scroll.setFillViewport(true);
    scroll.setBackgroundColor(Color.parseColor("#0F1A14"));
    scroll.addView(root);
    return scroll;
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

  private void dismissAlarm(boolean openApp) {
    stopAlert();
    if (alarmId > 0) {
      try {
        NotificationManager nm =
            (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm != null) nm.cancel(alarmId);
      } catch (Exception ignored) {
      }
      BloomoraAlarmScheduler.cancel(this, alarmId);
    }

    if (openApp) {
      Intent launch = getPackageManager().getLaunchIntentForPackage(getPackageName());
      if (launch == null) {
        launch = new Intent(Intent.ACTION_MAIN);
        launch.setPackage(getPackageName());
        launch.addCategory(Intent.CATEGORY_LAUNCHER);
      }
      launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
      String url = getIntent() != null ? getIntent().getStringExtra(EXTRA_URL) : null;
      if (url != null && !url.isEmpty()) {
        launch.putExtra("bloomora_open_url", url);
      }
      startActivity(launch);
    }
    finish();
  }

  private int dp(int value) {
    float density = getResources().getDisplayMetrics().density;
    return Math.round(value * density);
  }
}
