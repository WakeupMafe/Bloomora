package co.bloomora.app;

import android.app.Activity;
import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import androidx.core.content.res.ResourcesCompat;
import androidx.core.view.WindowCompat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * Full-screen lock-screen alarm UI copied from Kiki's ringing screen,
 * using Bloomora's dark lavender palette.
 */
public class BloomoraAlarmActivity extends Activity {
  private static final int COLOR_BG = 0xFF14111F;
  private static final int COLOR_CARD = 0xFF1C1829;
  private static final int COLOR_TEXT = 0xFFFFFFFF;
  private static final int COLOR_MUTED = 0xFFB3ADC9;
  private static final int COLOR_LINE = 0xFF343049;

  private final Handler clockHandler = new Handler(Looper.getMainLooper());
  private TextView clockView;
  private String notificationId;
  private String title;
  private String body;
  private Bundle notificationBundle;
  private Typeface poppinsRegular;
  private Typeface poppinsMedium;
  private Typeface poppinsSemiBold;
  private Typeface poppinsBold;
  private boolean finishReceiverRegistered;

  private final BroadcastReceiver finishReceiver =
      new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
          finishAndRemoveTask();
        }
      };

  private final Runnable clockTick =
      new Runnable() {
        @Override
        public void run() {
          if (clockView != null) {
            clockView.setText(currentClockLabel());
          }
          clockHandler.postDelayed(this, 1000);
        }
      };

  @Override
  protected void onCreate(Bundle savedInstanceState) {
    super.onCreate(savedInstanceState);
    applyLockScreenWindow();
    registerFinishReceiver();
    loadPoppins();
    readExtras(getIntent());
    setContentView(buildUi());
    clockHandler.post(clockTick);
  }

  @Override
  protected void onNewIntent(Intent intent) {
    super.onNewIntent(intent);
    setIntent(intent);
    readExtras(intent);
    setContentView(buildUi());
  }

  @Override
  protected void onDestroy() {
    clockHandler.removeCallbacks(clockTick);
    unregisterFinishReceiver();
    super.onDestroy();
  }

  @Override
  public void onBackPressed() {
    // Keep the ringing screen until the user swipes or snoozes.
  }

  private void applyLockScreenWindow() {
    WindowCompat.setDecorFitsSystemWindows(getWindow(), false);
    getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
      setShowWhenLocked(true);
      setTurnScreenOn(true);
      KeyguardManager keyguard = (KeyguardManager) getSystemService(Context.KEYGUARD_SERVICE);
      if (keyguard != null) {
        keyguard.requestDismissKeyguard(this, null);
      }
    } else {
      getWindow()
          .addFlags(
              WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED
                  | WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
                  | WindowManager.LayoutParams.FLAG_DISMISS_KEYGUARD);
    }
    getWindow().setStatusBarColor(Color.TRANSPARENT);
    getWindow().setNavigationBarColor(Color.TRANSPARENT);
    getWindow().getDecorView().setBackgroundColor(COLOR_BG);
  }

  private void readExtras(Intent intent) {
    notificationId = null;
    title = "Alarma Bloomora";
    body = "";
    notificationBundle = null;
    if (intent == null) {
      return;
    }
    notificationBundle = intent.getBundleExtra(BloomoraAlarmService.EXTRA_NOTIFICATION_BUNDLE);
    if (notificationBundle == null) {
      notificationBundle = intent.getBundleExtra("notification");
    }
    notificationId = intent.getStringExtra(BloomoraAlarmService.EXTRA_ID);
    if (notificationId == null) {
      notificationId = intent.getStringExtra(BloomoraAlarmService.EXTRA_NOTIFICATION_ID);
    }
    String extraTitle = intent.getStringExtra(BloomoraAlarmService.EXTRA_TITLE);
    String extraBody = intent.getStringExtra(BloomoraAlarmService.EXTRA_BODY);
    if (notificationBundle != null) {
      if (notificationId == null) {
        notificationId = notificationBundle.getString("id");
      }
      if (extraTitle == null) {
        extraTitle = notificationBundle.getString("title");
      }
      if (extraBody == null) {
        extraBody = notificationBundle.getString("body");
      }
    }
    if (extraTitle != null && !extraTitle.trim().isEmpty()) {
      title = extraTitle;
    }
    if (extraBody != null) {
      body = extraBody;
    }
  }

  private View buildUi() {
    LinearLayout root = new LinearLayout(this);
    root.setOrientation(LinearLayout.VERTICAL);
    root.setBackgroundColor(COLOR_BG);
    root.setPadding(dp(24), dp(36), dp(24), dp(28));

    LinearLayout hero = new LinearLayout(this);
    hero.setOrientation(LinearLayout.VERTICAL);
    hero.setGravity(Gravity.CENTER);
    LinearLayout.LayoutParams heroLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f);
    hero.setLayoutParams(heroLp);

    ImageView logo = new ImageView(this);
    int logoRes = getResources().getIdentifier("bloomora_logo", "drawable", getPackageName());
    if (logoRes == 0) {
      logoRes = getApplicationInfo().icon;
    }
    logo.setImageResource(logoRes);
    logo.setAdjustViewBounds(true);
    LinearLayout.LayoutParams logoLp = new LinearLayout.LayoutParams(dp(84), dp(84));
    logoLp.bottomMargin = dp(22);
    logo.setLayoutParams(logoLp);
    hero.addView(logo);

    clockView = new TextView(this);
    clockView.setText(currentClockLabel());
    clockView.setTextColor(COLOR_TEXT);
    clockView.setTextSize(64);
    clockView.setTypeface(poppinsOrFallback(poppinsBold, Typeface.BOLD));
    clockView.setGravity(Gravity.CENTER);
    hero.addView(clockView);

    TextView titleView = new TextView(this);
    titleView.setText(title);
    titleView.setTextColor(COLOR_TEXT);
    titleView.setTextSize(28);
    titleView.setTypeface(poppinsOrFallback(poppinsBold, Typeface.BOLD));
    titleView.setGravity(Gravity.CENTER);
    LinearLayout.LayoutParams titleLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    titleLp.topMargin = dp(18);
    titleView.setLayoutParams(titleLp);
    hero.addView(titleView);

    if (body != null && !body.trim().isEmpty()) {
      TextView detailView = new TextView(this);
      detailView.setText(body);
      detailView.setTextColor(COLOR_MUTED);
      detailView.setTextSize(17);
      detailView.setTypeface(poppinsOrFallback(poppinsMedium, Typeface.NORMAL));
      detailView.setGravity(Gravity.CENTER);
      LinearLayout.LayoutParams detailLp =
          new LinearLayout.LayoutParams(
              LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
      detailLp.topMargin = dp(10);
      detailView.setLayoutParams(detailLp);
      hero.addView(detailView);
    }

    root.addView(hero);

    LinearLayout bottom = new LinearLayout(this);
    bottom.setOrientation(LinearLayout.VERTICAL);
    bottom.setGravity(Gravity.CENTER_HORIZONTAL);

    SwipeDismissView swipe = new SwipeDismissView(this);
    swipe.setOnDismissListener(() -> sendAction(BloomoraAlarmService.ACTION_STOP));
    LinearLayout.LayoutParams swipeLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
    swipe.setLayoutParams(swipeLp);
    bottom.addView(swipe);

    Button snooze = new Button(this);
    snooze.setText("Posponer 5 min");
    snooze.setAllCaps(false);
    snooze.setTextSize(18);
    snooze.setTypeface(poppinsOrFallback(poppinsBold, Typeface.BOLD));
    snooze.setTextColor(COLOR_TEXT);
    snooze.setBackground(snoozeBackground());
    snooze.setStateListAnimator(null);
    snooze.setOnClickListener(v -> sendAction(BloomoraAlarmService.ACTION_SNOOZE));
    LinearLayout.LayoutParams snoozeLp =
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(58));
    snoozeLp.topMargin = dp(14);
    snooze.setLayoutParams(snoozeLp);
    bottom.addView(snooze);

    root.addView(bottom);
    return root;
  }

  private GradientDrawable snoozeBackground() {
    GradientDrawable bg = new GradientDrawable();
    bg.setColor(COLOR_CARD);
    bg.setCornerRadius(dp(999));
    bg.setStroke(dp(1), COLOR_LINE);
    return bg;
  }

  private void sendAction(String action) {
    Intent intent = new Intent(this, BloomoraAlarmService.class);
    intent.setAction(action);
    if (notificationId != null) {
      intent.putExtra(BloomoraAlarmService.EXTRA_NOTIFICATION_ID, notificationId);
    }
    intent.putExtra(BloomoraAlarmService.EXTRA_TITLE, title);
    intent.putExtra(BloomoraAlarmService.EXTRA_BODY, body);
    if (notificationBundle != null) {
      intent.putExtra(BloomoraAlarmService.EXTRA_NOTIFICATION_BUNDLE, notificationBundle);
    }
    try {
      ContextCompat.startForegroundService(this, intent);
    } catch (Exception ignored) {
      startService(intent);
    }
    finish();
  }

  private void registerFinishReceiver() {
    if (finishReceiverRegistered) {
      return;
    }
    IntentFilter filter = new IntentFilter(BloomoraAlarmService.ACTION_FINISH_UI);
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
      registerReceiver(finishReceiver, filter, Context.RECEIVER_NOT_EXPORTED);
    } else {
      registerReceiver(finishReceiver, filter);
    }
    finishReceiverRegistered = true;
  }

  private void unregisterFinishReceiver() {
    if (!finishReceiverRegistered) {
      return;
    }
    try {
      unregisterReceiver(finishReceiver);
    } catch (Exception ignored) {
    }
    finishReceiverRegistered = false;
  }

  private String currentClockLabel() {
    try {
      return new SimpleDateFormat("HH:mm", Locale.getDefault()).format(new Date());
    } catch (Exception e) {
      return "";
    }
  }

  private int dp(int value) {
    return Math.round(value * getResources().getDisplayMetrics().density);
  }

  private void loadPoppins() {
    poppinsRegular = ResourcesCompat.getFont(this, R.font.poppins_regular);
    poppinsMedium = ResourcesCompat.getFont(this, R.font.poppins_medium);
    poppinsSemiBold = ResourcesCompat.getFont(this, R.font.poppins_semibold);
    poppinsBold = ResourcesCompat.getFont(this, R.font.poppins_bold);
  }

  private Typeface poppinsOrFallback(Typeface poppins, int fallbackStyle) {
    if (poppins != null) {
      return poppins;
    }
    return Typeface.create("sans-serif", fallbackStyle);
  }
}
