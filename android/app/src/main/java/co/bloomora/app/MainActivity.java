package co.bloomora.app;

import android.os.Bundle;
import androidx.activity.EdgeToEdge;
import com.getcapacitor.BridgeActivity;

public class MainActivity extends BridgeActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        registerPlugin(BloomoraAlarmPlugin.class);
        registerPlugin(BloomoraTtsPlugin.class);
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        BloomoraAppState.markCreated();
    }

    @Override
    public void onResume() {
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
    }

    @Override
    public void onDestroy() {
        BloomoraAppState.markDestroyed();
        super.onDestroy();
    }
}
