package co.bloomora.app;

import android.app.ActivityManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import androidx.activity.EdgeToEdge;
import com.getcapacitor.BridgeActivity;
import java.util.List;

public class MainActivity extends BridgeActivity {
    private static final long BACKGROUND_PROCESS_KILL_DELAY_MS = 18_000L;
    private static final long IMMINENT_ALARM_WINDOW_MS = 10_000L;

    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final Runnable killBackgroundProcessRunnable = this::maybeKillBackgroundProcess;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        registerPlugin(BloomoraAlarmPlugin.class);
        registerPlugin(BloomoraTtsPlugin.class);
        registerPlugin(BloomoraWidgetPlugin.class);
        registerPlugin(BloomoraHealthPlugin.class);
        registerPlugin(BloomoraMediaPlugin.class);
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        BloomoraAppState.markCreated();
    }

    @Override
    public void onResume() {
        cancelBackgroundProcessKill();
        super.onResume();
        BloomoraAppState.markResumed();
    }

    @Override
    public void onPause() {
        BloomoraAppState.markPaused();
        super.onPause();
    }

    @Override
    public void onStop() {
        BloomoraAppState.markStopped();
        super.onStop();
        if (isChangingConfigurations()) {
            return;
        }
        cancelBackgroundProcessKill();
        mainHandler.postDelayed(killBackgroundProcessRunnable, BACKGROUND_PROCESS_KILL_DELAY_MS);
    }

    @Override
    public void onDestroy() {
        cancelBackgroundProcessKill();
        BloomoraAppState.markDestroyed();
        super.onDestroy();
    }

    private void cancelBackgroundProcessKill() {
        mainHandler.removeCallbacks(killBackgroundProcessRunnable);
    }

    private void maybeKillBackgroundProcess() {
        if (BloomoraAppState.isForeground()) {
            return;
        }
        if (isBloomoraAlarmServiceRunning()) {
            return;
        }
        if (!hasFutureAlarmWithoutImminentTrigger()) {
            return;
        }
        android.os.Process.killProcess(android.os.Process.myPid());
    }

    private boolean hasFutureAlarmWithoutImminentTrigger() {
        long now = System.currentTimeMillis();
        boolean hasFutureAlarm = false;
        try {
            List<BloomoraAlarmStore.Alarm> alarms =
                BloomoraAlarmStore.list(getApplicationContext());
            if (alarms == null) {
                return false;
            }
            for (BloomoraAlarmStore.Alarm alarm : alarms) {
                if (alarm == null) {
                    continue;
                }
                if (alarm.triggerAtMillis > now) {
                    long untilTrigger = alarm.triggerAtMillis - now;
                    if (untilTrigger <= IMMINENT_ALARM_WINDOW_MS) {
                        return false;
                    }
                    hasFutureAlarm = true;
                }
            }
        } catch (Exception ignored) {
            return false;
        }
        return hasFutureAlarm;
    }

    @SuppressWarnings("deprecation")
    private boolean isBloomoraAlarmServiceRunning() {
        try {
            ActivityManager am = (ActivityManager) getSystemService(ACTIVITY_SERVICE);
            if (am == null) {
                return false;
            }
            String serviceName = BloomoraAlarmService.class.getName();
            List<ActivityManager.RunningServiceInfo> running = am.getRunningServices(Integer.MAX_VALUE);
            if (running == null) {
                return false;
            }
            for (ActivityManager.RunningServiceInfo info : running) {
                if (info != null
                    && info.service != null
                    && serviceName.equals(info.service.getClassName())) {
                    return true;
                }
            }
        } catch (Exception ignored) {
        }
        return false;
    }
}
