package com.getcapacitor;

import org.json.JSONObject;

/** Compile-time stub — runtime uses Capacitor from the APK. */
public class JSObject extends JSONObject {
  public JSObject() {}

  public JSObject put(String key, boolean value) {
    try {
      super.put(key, value);
    } catch (Exception ignored) {
    }
    return this;
  }

  public JSObject put(String key, int value) {
    try {
      super.put(key, value);
    } catch (Exception ignored) {
    }
    return this;
  }

  public JSObject put(String key, long value) {
    try {
      super.put(key, value);
    } catch (Exception ignored) {
    }
    return this;
  }

  public JSObject put(String key, String value) {
    try {
      super.put(key, value);
    } catch (Exception ignored) {
    }
    return this;
  }

  public JSObject put(String key, Object value) {
    try {
      super.put(key, value);
    } catch (Exception ignored) {
    }
    return this;
  }

  public Integer getInteger(String key) {
    try {
      return getInt(key);
    } catch (Exception e) {
      return null;
    }
  }

  public String getString(String key) {
    try {
      return optString(key, null);
    } catch (Exception e) {
      return null;
    }
  }
}
