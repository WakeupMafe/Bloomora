package com.getcapacitor;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/** Compile-time stub — runtime uses Capacitor from the APK. */
public class JSArray extends JSONArray {
  public JSArray() {}

  @Override
  public JSONObject getJSONObject(int index) throws JSONException {
    return super.getJSONObject(index);
  }

  @Override
  public Object get(int index) throws JSONException {
    return super.get(index);
  }

  @Override
  public int getInt(int index) throws JSONException {
    return super.getInt(index);
  }
}
