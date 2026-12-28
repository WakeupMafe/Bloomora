package co.bloomora.app;

import android.annotation.SuppressLint;
import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.widget.RemoteViews;
import androidx.core.content.res.ResourcesCompat;
import androidx.core.graphics.PathParser;
import java.time.LocalDate;
import java.time.YearMonth;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * b18 · Dibuja el widget de una meta en un Bitmap y lo publica en un RemoteViews.
 *
 * <p>Las medidas van en «unidades» (dp del diseño base: 160×160 y 330×160). La vista previa de
 * GoalWidgetModal.tsx usa las mismas: si cambian aquí, deben cambiar allá.
 */
final class BloomoraWidgetRenderer {
  private static final float BASE_COMPACT_W = 160f;
  private static final float BASE_MEDIUM_W = 330f;
  private static final float BASE_H = 160f;
  private static final String[] WEEKDAYS = {"L", "M", "M", "J", "V", "S", "D"};

  private BloomoraWidgetRenderer() {}

  /** Redibuja los widgets anclados de una meta, o todos si goalId es null. */
  static void refresh(Context context, String goalId) {
    AppWidgetManager manager = AppWidgetManager.getInstance(context);
    if (manager == null) return;
    refreshProvider(
        context,
        manager,
        BloomoraGoalWidgetCompactProvider.class,
        BloomoraWidgetStore.SIZE_COMPACT,
        goalId);
    refreshProvider(
        context,
        manager,
        BloomoraGoalWidgetMediumProvider.class,
        BloomoraWidgetStore.SIZE_MEDIUM,
        goalId);
  }

  private static void refreshProvider(
      Context context, AppWidgetManager manager, Class<?> provider, String size, String goalId) {
    for (int id : manager.getAppWidgetIds(new ComponentName(context, provider))) {
      if (goalId != null) {
        BloomoraWidgetStore.Config config = BloomoraWidgetStore.readConfig(context, id);
        if (config == null || !goalId.equals(config.goalId)) continue;
      }
      update(context, manager, id, size);
    }
  }

  static void update(Context context, AppWidgetManager manager, int appWidgetId, String size) {
    boolean medium = BloomoraWidgetStore.SIZE_MEDIUM.equals(size);
    BloomoraWidgetStore.Config config = BloomoraWidgetStore.readConfig(context, appWidgetId);
    JSONObject snapshot =
        config == null ? null : BloomoraWidgetStore.readSnapshot(context, config.goalId);

    // En vertical el launcher usa ancho mínimo × alto máximo.
    Bundle options = manager.getAppWidgetOptions(appWidgetId);
    float widthDp = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0);
    float heightDp = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT, 0);
    if (widthDp <= 0f) widthDp = medium ? BASE_MEDIUM_W : BASE_COMPACT_W;
    if (heightDp <= 0f) heightDp = BASE_H;

    Bitmap bitmap = new Scene(context, config, snapshot, medium, widthDp, heightDp).draw();
    RemoteViews views = new RemoteViews(context.getPackageName(), R.layout.widget_bloomora_goal);
    views.setImageViewBitmap(R.id.widget_goal_image, bitmap);
    if (snapshot != null) {
      views.setContentDescription(
          R.id.widget_goal_image, "Meta " + snapshot.optString("title", "Bloomora"));
    }
    views.setOnClickPendingIntent(
        R.id.widget_goal_image,
        openGoalIntent(context, appWidgetId, snapshot == null ? null : config.goalId));
    manager.updateAppWidget(appWidgetId, views);
  }

  /** Deep link bloomora://open/<ruta>: la app lo recibe como appUrlOpen, también en frío. */
  private static PendingIntent openGoalIntent(Context context, int appWidgetId, String goalId) {
    String path = goalId == null ? "/app/goals/overview" : "/app/goals/" + goalId + "/tracker";
    Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse("bloomora://open" + path));
    intent.setClass(context, MainActivity.class);
    intent.addFlags(
        Intent.FLAG_ACTIVITY_NEW_TASK
            | Intent.FLAG_ACTIVITY_CLEAR_TOP
            | Intent.FLAG_ACTIVITY_SINGLE_TOP);
    return PendingIntent.getActivity(
        context,
        appWidgetId,
        intent,
        PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
  }

  /** Colores de superficie, texto y celdas de un motivo. Por defecto, el tema Rosa. */
  private static final class Tone {
    final int surface;
    final int border;
    final int text;
    final int muted;
    final int accent;
    final int cell;
    final int cellBorder;
    final int futureBorder;
    final int futureText;

    Tone(JSONObject json) {
      surface = color(json, "surface", "#FFFFFF");
      border = color(json, "border", "#EBE9F1");
      text = color(json, "text", "#4A3F6B");
      muted = color(json, "muted", "#8B7FB0");
      accent = color(json, "accent", "#7C6BB5");
      cell = color(json, "cell", "#FFFFFF");
      cellBorder = color(json, "cellBorder", "#EBE9F1");
      futureBorder = color(json, "futureBorder", "#C9C3DB");
      futureText = color(json, "futureText", "#8B7FB0");
    }
  }

  private static int color(JSONObject json, String key, String fallback) {
    try {
      return Color.parseColor(json == null ? fallback : json.optString(key, fallback));
    } catch (IllegalArgumentException ignored) {
      return Color.parseColor(fallback);
    }
  }

  /** Un dibujo completo: medidas, colores, fuentes y datos ya ajustados a la fecha del celular. */
  private static final class Scene {
    private final JSONObject snapshot;
    private final boolean medium;
    private final boolean percentView;
    private final Bitmap bitmap;
    private final Canvas canvas;
    /** Píxeles por unidad. */
    private final float k;
    private final float w;
    private final float h;

    private final Tone tone;
    private final int trackerFill;
    private final int trackerBorder;
    private final int trackerText;

    private final Typeface medium500;
    private final Typeface semibold;
    private final Typeface bold;
    private final Typeface condensed = Typeface.create("sans-serif-condensed", Typeface.NORMAL);
    private final Typeface condensedBold = Typeface.create("sans-serif-condensed", Typeface.BOLD);

    private final Paint shape = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint type =
        new TextPaint(Paint.ANTI_ALIAS_FLAG | Paint.SUBPIXEL_TEXT_FLAG);

    private YearMonth month = YearMonth.now();
    private int today = LocalDate.now().getDayOfMonth();
    private boolean[] done = new boolean[32];
    private final int[] percent = new int[32];
    private int doneCount = 0;
    private int streak = 0;
    private String todaySummary = "";

    Scene(
        Context context,
        BloomoraWidgetStore.Config config,
        JSONObject snapshot,
        boolean medium,
        float widthDp,
        float heightDp) {
      this.snapshot = snapshot;
      this.medium = medium;
      this.percentView =
          config != null && BloomoraWidgetStore.VIEW_PERCENT.equals(config.viewMode);

      DisplayMetrics metrics = context.getResources().getDisplayMetrics();
      // RemoteViews limita la memoria del bitmap a 1.5 pantallas; se deja en una como máximo.
      float maxPixels = (float) metrics.widthPixels * metrics.heightPixels;
      float pxPerDp =
          Math.min(metrics.density, (float) Math.sqrt(maxPixels / (widthDp * heightDp)));
      int widthPx = Math.max(1, Math.round(widthDp * pxPerDp));
      int heightPx = Math.max(1, Math.round(heightDp * pxPerDp));
      bitmap = Bitmap.createBitmap(widthPx, heightPx, Bitmap.Config.ARGB_8888);
      canvas = new Canvas(bitmap);

      float baseW = medium ? BASE_MEDIUM_W : BASE_COMPACT_W;
      float zoom = Math.min(widthDp / baseW, heightDp / BASE_H);
      k = pxPerDp * Math.max(0.85f, Math.min(1.6f, zoom));
      w = widthPx / k;
      h = heightPx / k;

      JSONObject theme = BloomoraWidgetStore.readTheme(context);
      String mode = config == null ? BloomoraWidgetStore.THEME_FOLLOW : config.themeMode;
      boolean follow = BloomoraWidgetStore.THEME_FOLLOW.equals(mode);
      boolean dark =
          BloomoraWidgetStore.THEME_DARK.equals(
              follow && theme != null ? theme.optString("mode") : mode);
      tone = new Tone(theme == null ? null : theme.optJSONObject(follow ? "active" : mode));
      JSONObject tracker = snapshot == null ? null : snapshot.optJSONObject("tracker");
      JSONObject trackerTone =
          tracker == null ? null : tracker.optJSONObject(dark ? "dark" : "light");
      trackerFill = color(trackerTone, "fill", "#D9CEF5");
      trackerBorder = color(trackerTone, "border", "#BBB1D3");
      trackerText = color(trackerTone, "text", "#5B4A8C");

      medium500 = loadFont(context, R.font.poppins_medium, Typeface.DEFAULT);
      semibold = loadFont(context, R.font.poppins_semibold, Typeface.DEFAULT_BOLD);
      bold = loadFont(context, R.font.poppins_bold, Typeface.DEFAULT_BOLD);

      if (snapshot != null) readSnapshot();
    }

    /**
     * El snapshot puede ser de ayer o del mes pasado si la app no se ha abierto: hoy, los días
     * futuros, el mes y la racha se recalculan con la fecha del celular.
     */
    private void readSnapshot() {
      LocalDate now = LocalDate.now();
      YearMonth current = YearMonth.from(now);
      YearMonth saved = current;
      try {
        saved = YearMonth.of(snapshot.optInt("year"), snapshot.optInt("month"));
      } catch (RuntimeException ignored) {
      }
      int savedToday = snapshot.optInt("today", now.getDayOfMonth());
      boolean monthChanged = current.isAfter(saved);
      month = monthChanged ? current : saved;
      today = current.isBefore(saved) ? savedToday : now.getDayOfMonth();

      JSONArray days = snapshot.optJSONArray("days");
      if (!monthChanged && days != null) {
        for (int i = 0; i < days.length(); i++) {
          JSONObject day = days.optJSONObject(i);
          int number = day == null ? 0 : day.optInt("day");
          if (number < 1 || number > month.lengthOfMonth() || !day.optBoolean("done")) continue;
          done[number] = true;
          percent[number] = day.optInt("percent", 100);
          doneCount++;
        }
      }

      streak = snapshot.optInt("streak");
      String validThrough = snapshot.optString("streakValidThrough", "");
      // Fechas YYYY-MM-DD: el orden de texto es el orden del calendario.
      if (!validThrough.isEmpty() && now.toString().compareTo(validThrough) > 0) streak = 0;

      boolean sameDay = !monthChanged && today == savedToday;
      todaySummary = sameDay ? snapshot.optString("todaySummary", "") : "Pendiente hoy";
    }

    Bitmap draw() {
      drawCard();
      if (snapshot == null) drawEmpty();
      else if (medium) drawMedium();
      else drawCompact();
      return bitmap;
    }

    private void drawCard() {
      RectF card = rect(0.5f, 0.5f, w - 1f, h - 1f);
      shape.setStyle(Paint.Style.FILL);
      shape.setColor(tone.surface);
      canvas.drawRoundRect(card, u(22f), u(22f), shape);
      stroke(tone.border, 1f, false);
      canvas.drawRoundRect(card, u(22f), u(22f), shape);
    }

    private void drawEmpty() {
      float pad = 16f;
      font(semibold, 11f, tone.muted);
      StaticLayout layout =
          paragraph(
              "Abre una meta en Bloomora y elige Crear gadget en inicio.",
              w - pad * 2f,
              5,
              Layout.Alignment.ALIGN_CENTER);
      canvas.save();
      canvas.translate(u(pad), (u(h) - layout.getHeight()) / 2f);
      layout.draw(canvas);
      canvas.restore();
    }

    private void drawCompact() {
      float pad = 11f;
      float header = 18f;
      float middle = pad + header / 2f;

      font(bold, 11.5f, tone.text);
      String streakText = String.valueOf(streak);
      float streakW = type.measureText(streakText) / k;
      type.setTextAlign(Paint.Align.RIGHT);
      canvas.drawText(streakText, u(w - pad), centeredBaseline(middle), type);
      float flameX = w - pad - streakW - 13f;
      drawIcon("flame", flameX, middle - 5.5f, 11f, tone.accent);

      drawIcon(snapshot.optString("icon"), pad, middle - 7f, 14f, tone.accent);
      font(semibold, 11f, tone.text);
      float titleX = pad + 18f;
      drawLine(snapshot.optString("title"), titleX, centeredBaseline(middle), flameX - titleX - 5f);

      float top = pad + header + 6f;
      int rows = rowCount();
      float gap = 2.5f;
      float areaW = w - pad * 2f;
      float areaH = h - top - pad;
      float cell = Math.min((areaW - gap * 6f) / 7f, (areaH - gap * (rows - 1)) / rows);
      float gridW = cell * 7f + gap * 6f;
      float gridH = cell * rows + gap * (rows - 1);
      drawGrid(pad + (areaW - gridW) / 2f, top + (areaH - gridH) / 2f, cell, gap);
    }

    private void drawMedium() {
      float pad = 13f;
      float labels = 11f;
      float gap = 3f;
      int rows = rowCount();
      float areaH = h - pad * 2f - labels;
      float cell =
          Math.min((w * 0.54f - gap * 6f) / 7f, (areaH - gap * (rows - 1)) / rows);
      float gridW = cell * 7f + gap * 6f;
      float gridH = cell * rows + gap * (rows - 1);
      float gridX = w - pad - gridW;
      float gridY = pad + labels + (areaH - gridH) / 2f;

      font(semibold, 7f, tone.muted);
      type.setTextAlign(Paint.Align.CENTER);
      for (int i = 0; i < 7; i++) {
        float cx = gridX + i * (cell + gap) + cell / 2f;
        canvas.drawText(WEEKDAYS[i], u(cx), centeredBaseline(gridY - labels / 2f - 1f), type);
      }
      drawGrid(gridX, gridY, cell, gap);

      float columnW = gridX - pad - 14f;
      drawIcon(snapshot.optString("icon"), pad, pad + 1f, 16f, tone.accent);
      font(semibold, 12.5f, tone.text);
      StaticLayout title =
          paragraph(
              snapshot.optString("title"),
              columnW - 21f,
              h >= 140f ? 2 : 1,
              Layout.Alignment.ALIGN_NORMAL);
      canvas.save();
      canvas.translate(u(pad + 21f), u(pad));
      title.draw(canvas);
      canvas.restore();

      float bottom = h - pad;
      font(bold, 27f, tone.text);
      type.setTextAlign(Paint.Align.LEFT);
      String streakText = String.valueOf(streak);
      canvas.drawText(streakText, u(pad), u(bottom - 37f), type);
      float captionX = pad + type.measureText(streakText) / k + 5f;
      font(medium500, 10f, tone.muted);
      drawLine("de racha", captionX, u(bottom - 37f), pad + columnW - captionX);

      font(semibold, 10f, tone.text);
      drawLine(
          doneCount + " de " + month.lengthOfMonth() + " días", pad, u(bottom - 18f), columnW);
      font(medium500, 9.5f, tone.muted);
      drawLine(todaySummary, pad, u(bottom - 3f), columnW);
    }

    private int leading() {
      return month.atDay(1).getDayOfWeek().getValue() - 1;
    }

    private int rowCount() {
      return (leading() + month.lengthOfMonth() + 6) / 7;
    }

    private void drawGrid(float x, float y, float cell, float gap) {
      int leading = leading();
      for (int day = 1; day <= month.lengthOfMonth(); day++) {
        int slot = leading + day - 1;
        float cx = x + (slot % 7) * (cell + gap);
        float cy = y + (slot / 7) * (cell + gap);
        drawCell(cx, cy, cell, day);
      }
    }

    /** Todas las celdas ocupan el mismo cuadrado: borde, aro y relleno van siempre por dentro. */
    private void drawCell(float x, float y, float cell, int day) {
      boolean isDone = done[day];
      boolean isToday = day == today;
      boolean future = day > today && !isDone;
      boolean filled = isDone && !percentView;
      float radius = cell * 0.26f;

      shape.setPathEffect(null);
      if (filled) {
        float inset = isToday ? 2.4f : 0f;
        shape.setStyle(Paint.Style.FILL);
        shape.setColor(trackerFill);
        float inner = u(Math.max(1f, radius - inset));
        canvas.drawRoundRect(
            rect(x + inset, y + inset, cell - inset * 2f, cell - inset * 2f), inner, inner, shape);
      } else if (!percentView && !future) {
        shape.setStyle(Paint.Style.FILL);
        shape.setColor(tone.cell);
        canvas.drawRoundRect(rect(x, y, cell, cell), u(radius), u(radius), shape);
      }

      float line = isToday ? 1.5f : 0.8f;
      int lineColor =
          isToday
              ? tone.accent
              : filled ? trackerBorder : future ? tone.futureBorder : tone.cellBorder;
      stroke(lineColor, line, future);
      canvas.drawRoundRect(
          rect(x + line / 2f, y + line / 2f, cell - line, cell - line),
          u(radius - line / 2f),
          u(radius - line / 2f),
          shape);
      shape.setPathEffect(null);

      float maxText = cell * 0.76f;
      if (isDone && percentView) {
        int value = percent[day];
        font(value >= 100 ? condensedBold : condensed, percentSize(cell, maxText), tone.text);
        drawCentered(value + "%", x + cell / 2f, y + cell / 2f, maxText);
        return;
      }
      int textColor =
          filled
              ? trackerText
              : future ? tone.futureText : percentView && !isToday ? tone.muted : tone.text;
      font(isToday ? semibold : medium500, cell * 0.4f, textColor);
      drawCentered(String.valueOf(day), x + cell / 2f, y + cell / 2f, maxText);
    }

    /** Mismo tamaño para todos los porcentajes: el mayor con el que «100%» cabe con margen. */
    private float percentSize(float cell, float maxText) {
      type.setTypeface(condensedBold);
      type.setTextSize(u(10f));
      float widthAtTen = type.measureText("100%") / k;
      return Math.min(cell * 0.42f, 10f * maxText / widthAtTen);
    }

    private void drawCentered(String text, float cx, float cy, float maxWidth) {
      float width = type.measureText(text);
      if (width > u(maxWidth)) type.setTextSize(type.getTextSize() * u(maxWidth) / width);
      type.setTextAlign(Paint.Align.CENTER);
      canvas.drawText(text, u(cx), centeredBaseline(cy), type);
    }

    private void drawLine(String text, float x, float baselinePx, float maxWidth) {
      if (maxWidth <= 0f) return;
      type.setTextAlign(Paint.Align.LEFT);
      CharSequence fitted =
          TextUtils.ellipsize(text, type, u(maxWidth), TextUtils.TruncateAt.END);
      canvas.drawText(fitted, 0, fitted.length(), u(x), baselinePx, type);
    }

    private StaticLayout paragraph(
        String text, float maxWidth, int maxLines, Layout.Alignment alignment) {
      type.setTextAlign(Paint.Align.LEFT);
      int width = Math.max(1, Math.round(u(maxWidth)));
      return StaticLayout.Builder.obtain(text, 0, text.length(), type, width)
          .setAlignment(alignment)
          .setIncludePad(false)
          .setMaxLines(maxLines)
          .setEllipsize(TextUtils.TruncateAt.END)
          .build();
    }

    /** Línea base (px) que centra la altura de las cifras en cy. */
    private float centeredBaseline(float cy) {
      Rect bounds = new Rect();
      type.getTextBounds("0", 0, 1, bounds);
      return u(cy) - (bounds.top + bounds.bottom) / 2f;
    }

    private void drawIcon(String name, float x, float y, float size, int color) {
      Path path = iconPath(name);
      if (path == null) return;
      canvas.save();
      canvas.translate(u(x), u(y));
      canvas.scale(u(size) / 24f, u(size) / 24f);
      shape.setPathEffect(null);
      shape.setStyle(Paint.Style.STROKE);
      shape.setStrokeWidth(1.8f);
      shape.setStrokeCap(Paint.Cap.ROUND);
      shape.setStrokeJoin(Paint.Join.ROUND);
      shape.setColor(color);
      canvas.drawPath(path, shape);
      canvas.restore();
    }

    private void font(Typeface face, float size, int color) {
      type.setTypeface(face);
      type.setTextSize(u(size));
      type.setColor(color);
    }

    private void stroke(int color, float width, boolean dashed) {
      shape.setStyle(Paint.Style.STROKE);
      shape.setStrokeWidth(u(width));
      shape.setStrokeCap(Paint.Cap.BUTT);
      shape.setColor(color);
      shape.setPathEffect(
          dashed ? new DashPathEffect(new float[] {u(1.8f), u(1.6f)}, 0f) : null);
    }

    private RectF rect(float x, float y, float width, float height) {
      return new RectF(u(x), u(y), u(x + width), u(y + height));
    }

    private float u(float units) {
      return units * k;
    }
  }

  private static Typeface loadFont(Context context, int resource, Typeface fallback) {
    try {
      Typeface face = ResourcesCompat.getFont(context, resource);
      return face == null ? fallback : face;
    } catch (RuntimeException ignored) {
      return fallback;
    }
  }

  @SuppressLint("RestrictedApi")
  private static Path iconPath(String name) {
    try {
      return PathParser.createPathFromPathData(iconData(name));
    } catch (RuntimeException ignored) {
      return null;
    }
  }

  /** Mismos trazos (24×24) que GoalLineIcon.tsx. */
  private static String iconData(String name) {
    switch (name) {
      case "check":
        return "M20 6 9 17l-5-5";
      case "distance":
        return "M12 21s-6-5.3-6-10a6 6 0 0 1 12 0c0 4.7-6 10-6 10ZM12 13a2 2 0 1 0 0-4 2 2 0 0 0 0 4Z";
      case "clock":
        return "M12 21a9 9 0 1 0 0-18 9 9 0 0 0 0 18ZM12 7v5l3 2";
      case "steps":
        return "M8 3c1.7 0 2.5 2 2.5 4.5S9.7 12 8 12 5.5 10 5.5 7.5 6.3 3 8 3ZM6 15h4v2a2 2 0 0 1-4 0v-2ZM16 8c1.7 0 2.5 2 2.5 4.5S17.7 17 16 17s-2.5-2-2.5-4.5S14.3 8 16 8ZM14 20h4";
      case "repeat":
        return "M17 2l3 3-3 3M4 11V9a4 4 0 0 1 4-4h12M7 22l-3-3 3-3M20 13v2a4 4 0 0 1-4 4H4";
      case "flame":
        return "M12 22a6 6 0 0 0 6-6c0-4-3-6-4-10-2 2-3 4-3 6-1-1-2-2-2-4-2 2-3 5-3 8a6 6 0 0 0 6 6Z";
      case "macros":
        return "M12 3a9 9 0 1 0 9 9h-9V3ZM15 3.5A9 9 0 0 1 20.5 9H15V3.5Z";
      case "book":
        return "M4 5a2 2 0 0 1 2-2h13v16H6a2 2 0 0 0-2 2V5ZM4 19a2 2 0 0 1 2-2h13";
      case "cards":
        return "M7 7h11a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V9a2 2 0 0 1 2-2ZM8 4h10";
      case "drop":
        return "M12 3s6 6.5 6 11a6 6 0 0 1-12 0c0-4.5 6-11 6-11Z";
      case "moon":
        return "M20 14.5A8 8 0 0 1 9.5 4a8 8 0 1 0 10.5 10.5Z";
      case "coin":
        return "M12 21a9 9 0 1 0 0-18 9 9 0 0 0 0 18ZM15 9.5c-.5-1-1.6-1.5-3-1.5-1.7 0-3 .9-3 2s1.3 1.7 3 2 3 .9 3 2-1.3 2-3 2c-1.4 0-2.5-.5-3-1.5M12 6.5V8M12 16v1.5";
      case "hash":
        return "M5 9h14M5 15h14M10 4 8 20M16 4l-2 16";
      case "run":
        return "M14 5a2 2 0 1 0 0-4 2 2 0 0 0 0 4ZM7 22l3-6 3 2v4M6 12l3-4 4 1 3 4h3M10 16l-1-5";
      case "leaf":
        return "M5 21c0-9 5-15 15-16-1 10-7 15-15 16ZM5 21l8-8";
      case "heart":
        return "M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10Z";
      case "bolt":
        return "M13 2 4 14h7l-1 8 9-12h-7l1-8Z";
      default:
        return "M12 3v4M12 17v4M3 12h4M17 12h4M6 6l2.5 2.5M15.5 15.5 18 18M18 6l-2.5 2.5M8.5 15.5 6 18";
    }
  }
}
