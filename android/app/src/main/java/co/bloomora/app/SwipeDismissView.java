package co.bloomora.app;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.util.AttributeSet;
import androidx.core.content.res.ResourcesCompat;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.DecelerateInterpolator;

/**
 * Horizontal "Desliza para descartar" control matching Kiki:
 * 54dp thumb, 5dp inset, fade label while dragging, complete at ~85%,
 * otherwise spring back to the start.
 */
public class SwipeDismissView extends View {
  public interface OnDismissListener {
    void onDismiss();
  }

  private static final int COLOR_TRACK = 0xFF1C1829;
  private static final int COLOR_TRACK_STROKE = 0xFF343049;
  private static final int COLOR_LABEL = 0xFFF1EEFA;
  private static final int COLOR_THUMB_FROM = 0xFFA99BF5;
  private static final int COLOR_THUMB_TO = 0xFF7FD6C8;
  private static final float COMPLETE_AT = 0.85f;

  private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
  private final Paint strokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
  private final Paint thumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
  private final Paint labelPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
  private final Paint chevronPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
  private final RectF trackRect = new RectF();
  private final RectF thumbRect = new RectF();

  private final float thumbSize;
  private final float thumbInset;
  private float progress;
  private float downX;
  private float startProgress;
  private boolean dragging;
  private OnDismissListener listener;
  private ValueAnimator resetAnimator;

  public SwipeDismissView(Context context) {
    this(context, null);
  }

  public SwipeDismissView(Context context, AttributeSet attrs) {
    super(context, attrs);
    thumbSize = dp(54);
    thumbInset = dp(5);
    trackPaint.setColor(COLOR_TRACK);
    strokePaint.setStyle(Paint.Style.STROKE);
    strokePaint.setStrokeWidth(dp(1));
    strokePaint.setColor(COLOR_TRACK_STROKE);
    labelPaint.setColor(COLOR_LABEL);
    labelPaint.setTextAlign(Paint.Align.CENTER);
    labelPaint.setTextSize(dp(15));
    Typeface poppins =
        ResourcesCompat.getFont(context, R.font.poppins_semibold);
    if (poppins != null) {
      labelPaint.setTypeface(poppins);
    } else {
      labelPaint.setFakeBoldText(true);
    }
    chevronPaint.setColor(0xFF14111F);
    chevronPaint.setStyle(Paint.Style.STROKE);
    chevronPaint.setStrokeWidth(dp(2.4f));
    chevronPaint.setStrokeCap(Paint.Cap.ROUND);
    chevronPaint.setStrokeJoin(Paint.Join.ROUND);
    setClickable(true);
    setContentDescription("Desliza hacia la derecha para descartar la alarma");
  }

  public void setOnDismissListener(OnDismissListener listener) {
    this.listener = listener;
  }

  @Override
  protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
    int width = MeasureSpec.getSize(widthMeasureSpec);
    int height = Math.round(thumbSize + thumbInset * 2);
    setMeasuredDimension(width, height);
  }

  @Override
  protected void onDraw(Canvas canvas) {
    float radius = getHeight() / 2f;
    trackRect.set(0, 0, getWidth(), getHeight());
    canvas.drawRoundRect(trackRect, radius, radius, trackPaint);
    canvas.drawRoundRect(trackRect, radius, radius, strokePaint);

    float maxOffset = Math.max(1f, getWidth() - thumbSize - thumbInset * 2);
    float thumbLeft = thumbInset + progress * maxOffset;
    thumbRect.set(thumbLeft, thumbInset, thumbLeft + thumbSize, thumbInset + thumbSize);
    thumbPaint.setShader(
        new LinearGradient(
            thumbRect.left,
            thumbRect.top,
            thumbRect.right,
            thumbRect.bottom,
            COLOR_THUMB_FROM,
            COLOR_THUMB_TO,
            Shader.TileMode.CLAMP));
    canvas.drawRoundRect(thumbRect, thumbSize / 2f, thumbSize / 2f, thumbPaint);

    float cx = thumbRect.centerX();
    float cy = thumbRect.centerY();
    float arm = dp(7);
    canvas.drawLine(cx - arm * 0.35f, cy - arm, cx + arm * 0.55f, cy, chevronPaint);
    canvas.drawLine(cx + arm * 0.55f, cy, cx - arm * 0.35f, cy + arm, chevronPaint);

    labelPaint.setAlpha(Math.round(255 * (0.95f - progress * 0.75f)));
    Paint.FontMetrics fm = labelPaint.getFontMetrics();
    float textY = getHeight() / 2f - (fm.ascent + fm.descent) / 2f;
    canvas.drawText("Desliza para descartar", getWidth() / 2f + thumbSize * 0.18f, textY, labelPaint);
  }

  @Override
  public boolean onTouchEvent(MotionEvent event) {
    float maxOffset = Math.max(1f, getWidth() - thumbSize - thumbInset * 2);
    switch (event.getActionMasked()) {
      case MotionEvent.ACTION_DOWN:
        cancelReset();
        dragging = true;
        downX = event.getX();
        startProgress = progress;
        getParent().requestDisallowInterceptTouchEvent(true);
        return true;
      case MotionEvent.ACTION_MOVE:
        if (!dragging) {
          return true;
        }
        progress = clamp(startProgress + (event.getX() - downX) / maxOffset);
        invalidate();
        return true;
      case MotionEvent.ACTION_UP:
      case MotionEvent.ACTION_CANCEL:
        dragging = false;
        if (progress >= COMPLETE_AT) {
          progress = 1f;
          invalidate();
          if (listener != null) {
            listener.onDismiss();
          }
        } else {
          animateBack();
        }
        return true;
      default:
        return super.onTouchEvent(event);
    }
  }

  private void animateBack() {
    cancelReset();
    resetAnimator = ValueAnimator.ofFloat(progress, 0f);
    resetAnimator.setDuration(220);
    resetAnimator.setInterpolator(new DecelerateInterpolator());
    resetAnimator.addUpdateListener(
        animation -> {
          progress = (float) animation.getAnimatedValue();
          invalidate();
        });
    resetAnimator.start();
  }

  private void cancelReset() {
    if (resetAnimator != null) {
      resetAnimator.cancel();
      resetAnimator = null;
    }
  }

  private static float clamp(float value) {
    return Math.max(0f, Math.min(1f, value));
  }

  private float dp(float value) {
    return value * getResources().getDisplayMetrics().density;
  }
}
