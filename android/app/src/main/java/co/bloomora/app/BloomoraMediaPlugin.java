package co.bloomora.app;

import android.Manifest;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.PackageManager;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Base64;
import androidx.annotation.RequiresApi;
import androidx.core.content.ContextCompat;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;

/** Guarda imágenes PNG en la galería del celular, en Pictures/Bloomora (b24). */
@CapacitorPlugin(name = "BloomoraMedia")
public class BloomoraMediaPlugin extends Plugin {
  private static final String ALBUM = "Bloomora";
  private static final String MIME_PNG = "image/png";

  @PluginMethod
  public void saveImageToGallery(PluginCall call) {
    String base64 = call.getString("base64", "");
    if (base64 == null || base64.trim().isEmpty()) {
      call.reject("No se recibió la imagen");
      return;
    }

    byte[] bytes;
    try {
      bytes = decodePng(base64);
    } catch (IllegalArgumentException e) {
      call.reject("La imagen recibida no es válida", e);
      return;
    }
    if (bytes.length == 0) {
      call.reject("La imagen recibida está vacía");
      return;
    }

    String filename = safeFilename(call.getString("filename", ""));
    try {
      Uri uri =
          Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q
              ? saveWithMediaStore(bytes, filename)
              : saveLegacy(bytes, filename);
      JSObject result = new JSObject();
      result.put("saved", true);
      result.put("uri", uri.toString());
      call.resolve(result);
    } catch (Exception e) {
      call.reject("No se pudo guardar la imagen en la galería: " + e.getMessage(), e);
    }
  }

  /** Acepta un data URL o base64 puro. */
  private static byte[] decodePng(String value) {
    String raw = value.trim();
    if (raw.startsWith("data:")) {
      raw = raw.substring(raw.indexOf(',') + 1);
    }
    return Base64.decode(raw, Base64.DEFAULT);
  }

  private static String safeFilename(String value) {
    String name = value == null ? "" : value.trim().replaceAll("[\\\\/:*?\"<>|\\p{Cntrl}]", "-");
    if (name.isEmpty()) name = "lista-bloomora";
    return name.toLowerCase().endsWith(".png") ? name : name + ".png";
  }

  /** Android 10+: no requiere permisos de almacenamiento. */
  @RequiresApi(Build.VERSION_CODES.Q)
  private Uri saveWithMediaStore(byte[] bytes, String filename) throws IOException {
    ContentResolver resolver = getContext().getContentResolver();
    ContentValues values = new ContentValues();
    values.put(MediaStore.Images.Media.DISPLAY_NAME, filename);
    values.put(MediaStore.Images.Media.MIME_TYPE, MIME_PNG);
    values.put(
        MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/" + ALBUM);
    values.put(MediaStore.Images.Media.IS_PENDING, 1);

    Uri uri = resolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values);
    if (uri == null) throw new IOException("la galería no aceptó el archivo");

    try {
      try (OutputStream out = resolver.openOutputStream(uri)) {
        if (out == null) throw new IOException("no se pudo abrir el archivo");
        out.write(bytes);
      }
      ContentValues done = new ContentValues();
      done.put(MediaStore.Images.Media.IS_PENDING, 0);
      resolver.update(uri, done, null, null);
      return uri;
    } catch (IOException | RuntimeException e) {
      // Evita dejar una entrada pendiente a medio escribir.
      try {
        resolver.delete(uri, null, null);
      } catch (RuntimeException ignored) {
      }
      throw e;
    }
  }

  /** Android 9 o menor: escribe el archivo y avisa a la galería. */
  @SuppressWarnings("deprecation")
  private Uri saveLegacy(byte[] bytes, String filename) throws IOException {
    Context context = getContext();
    if (ContextCompat.checkSelfPermission(context, Manifest.permission.WRITE_EXTERNAL_STORAGE)
        != PackageManager.PERMISSION_GRANTED) {
      throw new IOException("falta el permiso de almacenamiento");
    }

    File dir =
        new File(
            Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES), ALBUM);
    if (!dir.isDirectory() && !dir.mkdirs()) {
      throw new IOException("no se pudo crear la carpeta Pictures/" + ALBUM);
    }

    File file = uniqueFile(dir, filename);
    try (OutputStream out = new FileOutputStream(file)) {
      out.write(bytes);
    }
    MediaScannerConnection.scanFile(
        context, new String[] {file.getAbsolutePath()}, new String[] {MIME_PNG}, null);
    return Uri.fromFile(file);
  }

  /** No sobrescribe exportaciones anteriores de la misma lista. */
  private static File uniqueFile(File dir, String filename) {
    File file = new File(dir, filename);
    String stem = filename.substring(0, filename.length() - ".png".length());
    for (int i = 1; file.exists(); i++) {
      file = new File(dir, stem + " (" + i + ").png");
    }
    return file;
  }
}
