package co.bloomora.app;

import android.speech.tts.TextToSpeech;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import java.util.Locale;

/** Voz nativa de Android para pronunciar flashcards (C17). */
@CapacitorPlugin(name = "BloomoraTts")
public class BloomoraTtsPlugin extends Plugin {
  private TextToSpeech tts;
  private boolean ready = false;
  private boolean failed = false;
  private PluginCall pendingCall;
  private String pendingText;
  private String pendingLang;
  private float pendingRate;

  @Override
  public void load() {
    initEngine();
  }

  private synchronized void initEngine() {
    if (tts != null) return;
    failed = false;
    tts = new TextToSpeech(getContext(), status -> onEngineInit(status));
  }

  private synchronized void onEngineInit(int status) {
    ready = status == TextToSpeech.SUCCESS;
    failed = !ready;
    PluginCall call = pendingCall;
    pendingCall = null;
    if (call == null) return;
    if (!ready) {
      call.reject("TTS init failed");
      return;
    }
    doSpeak(call, pendingText, pendingLang, pendingRate);
  }

  private void doSpeak(PluginCall call, String text, String lang, float rate) {
    int res = tts.setLanguage(Locale.forLanguageTag(lang));
    if (res == TextToSpeech.LANG_MISSING_DATA || res == TextToSpeech.LANG_NOT_SUPPORTED) {
      res = tts.setLanguage(Locale.US);
    }
    if (res == TextToSpeech.LANG_MISSING_DATA || res == TextToSpeech.LANG_NOT_SUPPORTED) {
      call.reject("LANG_NOT_SUPPORTED");
      return;
    }
    tts.setSpeechRate(rate);
    int r = tts.speak(text, TextToSpeech.QUEUE_FLUSH, null, "bloomora-" + System.currentTimeMillis());
    if (r == TextToSpeech.SUCCESS) call.resolve();
    else call.reject("TTS speak error");
  }

  @PluginMethod
  public void speak(PluginCall call) {
    String text = call.getString("text", "");
    if (text == null || text.trim().isEmpty()) {
      call.reject("text required");
      return;
    }
    String lang = call.getString("lang", "en-US");
    Double rateD = call.getDouble("rate", 0.95);
    float rate = rateD == null ? 0.95f : rateD.floatValue();
    synchronized (this) {
      if (tts == null) initEngine();
      if (failed) {
        call.reject("TTS init failed");
        return;
      }
      if (!ready) {
        if (pendingCall != null) pendingCall.reject("superseded");
        pendingCall = call;
        pendingText = text;
        pendingLang = lang;
        pendingRate = rate;
        return;
      }
    }
    doSpeak(call, text, lang, rate);
  }

  @PluginMethod
  public void stop(PluginCall call) {
    if (tts != null) tts.stop();
    synchronized (this) {
      if (pendingCall != null) {
        pendingCall.reject("stopped");
        pendingCall = null;
      }
    }
    call.resolve();
  }

  @Override
  protected void handleOnDestroy() {
    if (tts != null) {
      tts.stop();
      tts.shutdown();
      tts = null;
    }
    ready = false;
  }
}
