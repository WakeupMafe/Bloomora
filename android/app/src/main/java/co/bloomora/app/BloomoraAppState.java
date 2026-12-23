package co.bloomora.app;

/**
 * Flags estáticos de MainActivity: viva (proceso con Activity) vs primer plano.
 * Distingue app cerrada, segundo plano y primer plano al disparar una alarma.
 */
public final class BloomoraAppState {
  private static volatile boolean alive;
  private static volatile boolean foreground;

  private BloomoraAppState() {}

  public static void markCreated() {
    alive = true;
  }

  public static void markResumed() {
    alive = true;
    foreground = true;
  }

  public static void markPaused() {
    foreground = false;
  }

  public static void markStopped() {
    foreground = false;
  }

  public static void markDestroyed() {
    alive = false;
    foreground = false;
  }

  public static boolean isAlive() {
    return alive;
  }

  public static boolean isForeground() {
    return foreground;
  }
}
