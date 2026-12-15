.class public Lco/bloomora/app/BloomoraTimerService;
.super Landroid/app/Service;
.source "BloomoraTimerService.java"


# static fields
.field public static final ACTION_PHASE_END:Ljava/lang/String; = "co.bloomora.app.TIMER_PHASE_END"

.field public static final ACTION_START:Ljava/lang/String; = "co.bloomora.app.TIMER_START"

.field public static final ACTION_STOP:Ljava/lang/String; = "co.bloomora.app.TIMER_STOP"

.field public static final ACTION_STOP_ALERT:Ljava/lang/String; = "co.bloomora.app.TIMER_STOP_ALERT"

.field private static final ALERT_MAX_MS:J = 0xea60L

.field public static final CHANNEL_ID:Ljava/lang/String; = "bloomora-timer-ongoing"

.field public static final EXTRA_ALARM_ID:Ljava/lang/String; = "alarm_id"

.field public static final EXTRA_BODY:Ljava/lang/String; = "body"

.field public static final EXTRA_ENDS_AT:Ljava/lang/String; = "ends_at"

.field public static final EXTRA_END_BODY:Ljava/lang/String; = "end_body"

.field public static final EXTRA_END_TITLE:Ljava/lang/String; = "end_title"

.field public static final EXTRA_KIND:Ljava/lang/String; = "kind"

.field public static final EXTRA_TITLE:Ljava/lang/String; = "title"

.field public static final EXTRA_URL:Ljava/lang/String; = "url"

.field public static final NOTIF_ID:I = 0xbbfd1

.field private static final TAG:Ljava/lang/String; = "BloomoraTimer"

.field private static final WAKE_MARGIN_MS:J = 0x15f90L


# instance fields
.field private alerting:Z

.field private armedAlarmId:I

.field private armedEndsAt:J

.field private endBody:Ljava/lang/String;

.field private endTitle:Ljava/lang/String;

.field private firedAlarmId:I

.field private firedEndsAt:J

.field private final handler:Landroid/os/Handler;

.field private kind:Ljava/lang/String;

.field private final phaseEndRunnable:Ljava/lang/Runnable;

.field private ringtone:Landroid/media/Ringtone;

.field private final stopAlertRunnable:Ljava/lang/Runnable;

.field private url:Ljava/lang/String;

.field private vibrator:Landroid/os/Vibrator;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static bridge synthetic -$$Nest$fgetarmedAlarmId(Lco/bloomora/app/BloomoraTimerService;)I
    .registers 1

    iget p0, p0, Lco/bloomora/app/BloomoraTimerService;->armedAlarmId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetarmedEndsAt(Lco/bloomora/app/BloomoraTimerService;)J
    .registers 3

    iget-wide v0, p0, Lco/bloomora/app/BloomoraTimerService;->armedEndsAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetendBody(Lco/bloomora/app/BloomoraTimerService;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lco/bloomora/app/BloomoraTimerService;->endBody:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetendTitle(Lco/bloomora/app/BloomoraTimerService;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lco/bloomora/app/BloomoraTimerService;->endTitle:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lco/bloomora/app/BloomoraTimerService;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeturl(Lco/bloomora/app/BloomoraTimerService;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lco/bloomora/app/BloomoraTimerService;->url:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfinishAlertAndStop(Lco/bloomora/app/BloomoraTimerService;)V
    .registers 1

    invoke-direct {p0}, Lco/bloomora/app/BloomoraTimerService;->finishAlertAndStop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfirePhaseEnd(Lco/bloomora/app/BloomoraTimerService;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Lco/bloomora/app/BloomoraTimerService;->firePhaseEnd(IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 33
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    const-string v0, "Tiempo terminado"

    .line 62
    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->endTitle:Ljava/lang/String;

    const-string v0, "Abre Bloomora para continuar"

    .line 63
    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->endBody:Ljava/lang/String;

    const-string v0, "/app/pomodoro"

    .line 64
    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->url:Ljava/lang/String;

    const-string v0, "pomodoro"

    .line 65
    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->kind:Ljava/lang/String;

    .line 71
    new-instance v0, Lco/bloomora/app/BloomoraTimerService$1;

    invoke-direct {v0, p0}, Lco/bloomora/app/BloomoraTimerService$1;-><init>(Lco/bloomora/app/BloomoraTimerService;)V

    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->phaseEndRunnable:Ljava/lang/Runnable;

    .line 89
    new-instance v0, Lco/bloomora/app/BloomoraTimerService$2;

    invoke-direct {v0, p0}, Lco/bloomora/app/BloomoraTimerService$2;-><init>(Lco/bloomora/app/BloomoraTimerService;)V

    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->stopAlertRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private acquireWakeLock(J)V
    .registers 6

    .line 376
    :try_start_0
    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_1c

    const-string v0, "power"

    .line 377
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraTimerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-nez v0, :cond_f

    return-void

    :cond_f
    const-string v1, "Bloomora:timer"

    const/4 v2, 0x1

    .line 379
    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    .line 380
    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 382
    :cond_1c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr p1, v0

    const-wide/32 v0, 0x15f90

    add-long/2addr p1, v0

    .line 383
    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0xea60

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_31} :catch_32

    goto :goto_3a

    :catch_32
    move-exception p1

    const-string p2, "BloomoraTimer"

    const-string v0, "wakelock failed"

    .line 385
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3a
    return-void
.end method

.method private alreadyFired(IJ)Z
    .registers 10

    .line 263
    iget v0, p0, Lco/bloomora/app/BloomoraTimerService;->firedAlarmId:I

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    if-lez p1, :cond_33

    if-ne v0, p1, :cond_33

    const-wide/16 v2, 0x0

    cmp-long p1, p2, v2

    const/4 v0, 0x1

    if-lez p1, :cond_28

    .line 265
    iget-wide v4, p0, Lco/bloomora/app/BloomoraTimerService;->firedEndsAt:J

    cmp-long p1, v4, v2

    if-lez p1, :cond_28

    cmp-long p1, p2, v4

    if-eqz p1, :cond_26

    sub-long/2addr p2, v4

    .line 266
    invoke-static {p2, p3}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    const-wide/16 v2, 0x7d0

    cmp-long p1, p1, v2

    if-gez p1, :cond_27

    :cond_26
    move v1, v0

    :cond_27
    return v1

    .line 268
    :cond_28
    iget-boolean p1, p0, Lco/bloomora/app/BloomoraTimerService;->alerting:Z

    if-nez p1, :cond_32

    iget-wide p1, p0, Lco/bloomora/app/BloomoraTimerService;->firedEndsAt:J

    cmp-long p1, p1, v2

    if-lez p1, :cond_33

    :cond_32
    move v1, v0

    :cond_33
    return v1
.end method

.method private buildOngoing(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;
    .registers 6

    .line 424
    invoke-static {p0, p3}, Lco/bloomora/app/BloomoraAlarmReceiver;->openAppIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    const v0, 0xbbfd1

    const/high16 v1, 0xc000000

    .line 429
    invoke-static {p0, v0, p3, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p3

    .line 432
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1b

    .line 433
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "bloomora-timer-ongoing"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_20

    .line 435
    :cond_1b
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 437
    :goto_20
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraTimerService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->icon:I

    if-nez v1, :cond_2b

    const v1, 0x108002e

    .line 440
    :cond_2b
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 441
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 442
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x1

    .line 443
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 444
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const-string p2, "progress"

    .line 445
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, -0x1

    .line 446
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 447
    invoke-virtual {p1, p3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    const p1, -0x3dbe86

    .line 449
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 451
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method static ensureChannel(Landroid/content/Context;)V
    .registers 5

    .line 455
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_7

    return-void

    :cond_7
    const-string v0, "notification"

    .line 457
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-nez p0, :cond_12

    return-void

    :cond_12
    const-string v0, "bloomora-timer-ongoing"

    .line 459
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-eqz v1, :cond_1b

    return-void

    .line 460
    :cond_1b
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Temporizador Bloomora"

    const/4 v3, 0x2

    invoke-direct {v1, v0, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v0, "Aviso persistente mientras corre Pomodoro"

    .line 463
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 464
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 465
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method private ensureOngoingForeground()V
    .registers 5

    .line 190
    :try_start_0
    invoke-static {p0}, Lco/bloomora/app/BloomoraTimerService;->ensureChannel(Landroid/content/Context;)V

    const-string v0, "Pomodoro en curso"

    const-string v1, "Bloomora sigue contando en segundo plano"

    .line 191
    iget-object v2, p0, Lco/bloomora/app/BloomoraTimerService;->url:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2}, Lco/bloomora/app/BloomoraTimerService;->buildOngoing(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v0

    .line 192
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    const v3, 0xbbfd1

    if-lt v1, v2, :cond_1c

    const/high16 v1, 0x40000000    # 2.0f

    .line 193
    invoke-virtual {p0, v3, v0, v1}, Lco/bloomora/app/BloomoraTimerService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_28

    .line 196
    :cond_1c
    invoke-virtual {p0, v3, v0}, Lco/bloomora/app/BloomoraTimerService;->startForeground(ILandroid/app/Notification;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1f} :catch_20

    goto :goto_28

    :catch_20
    move-exception v0

    const-string v1, "BloomoraTimer"

    const-string v2, "ensureOngoingForeground failed"

    .line 199
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_28
    return-void
.end method

.method private finishAlertAndStop()V
    .registers 4

    .line 337
    iget v0, p0, Lco/bloomora/app/BloomoraTimerService;->firedAlarmId:I

    if-lez v0, :cond_5

    goto :goto_7

    :cond_5
    iget v0, p0, Lco/bloomora/app/BloomoraTimerService;->armedAlarmId:I

    .line 338
    :goto_7
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTimerService;->stopAlertMedia()V

    const/4 v1, 0x0

    .line 339
    iput-boolean v1, p0, Lco/bloomora/app/BloomoraTimerService;->alerting:Z

    .line 340
    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lco/bloomora/app/BloomoraTimerService;->stopAlertRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-lez v0, :cond_23

    :try_start_16
    const-string v1, "notification"

    .line 344
    invoke-virtual {p0, v1}, Lco/bloomora/app/BloomoraTimerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :cond_23

    .line 345
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_23} :catch_23

    :catch_23
    :cond_23
    const/4 v0, 0x1

    .line 349
    invoke-direct {p0, v0}, Lco/bloomora/app/BloomoraTimerService;->shutdownClean(Z)V

    return-void
.end method

.method private firePhaseEnd(IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 17

    move-object v7, p0

    if-gtz p1, :cond_7

    .line 217
    iget v0, v7, Lco/bloomora/app/BloomoraTimerService;->armedAlarmId:I

    move v8, v0

    goto :goto_8

    :cond_7
    move v8, p1

    :goto_8
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gtz v2, :cond_11

    .line 218
    iget-wide v2, v7, Lco/bloomora/app/BloomoraTimerService;->armedEndsAt:J

    goto :goto_12

    :cond_11
    move-wide v2, p2

    .line 219
    :goto_12
    invoke-direct {p0, v8, v2, v3}, Lco/bloomora/app/BloomoraTimerService;->alreadyFired(IJ)Z

    move-result v4

    const-string v9, "BloomoraTimer"

    if-eqz v4, :cond_34

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "phase-end already fired id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " endsAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 223
    :cond_34
    iput v8, v7, Lco/bloomora/app/BloomoraTimerService;->firedAlarmId:I

    cmp-long v0, v2, v0

    if-lez v0, :cond_3b

    goto :goto_3f

    .line 224
    :cond_3b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    :goto_3f
    iput-wide v2, v7, Lco/bloomora/app/BloomoraTimerService;->firedEndsAt:J

    .line 225
    iget-object v0, v7, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v1, v7, Lco/bloomora/app/BloomoraTimerService;->phaseEndRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-lez v8, :cond_50

    .line 229
    :try_start_4a
    invoke-static {p0, v8}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_4d} :catch_4d

    .line 233
    :catch_4d
    :try_start_4d
    invoke-static {p0, v8}, Lco/bloomora/app/BloomoraAlarmScheduler;->forget(Landroid/content/Context;I)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_50} :catch_50

    .line 238
    :catch_50
    :cond_50
    invoke-static {p0}, Lco/bloomora/app/BloomoraTimerService;->isAppInForeground(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_60

    const-string v0, "app foreground \u00e2\u20ac\u201d skip native alert (web alarm)"

    .line 239
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    invoke-direct {p0, v1}, Lco/bloomora/app/BloomoraTimerService;->shutdownClean(Z)V

    return-void

    .line 244
    :cond_60
    iput-boolean v1, v7, Lco/bloomora/app/BloomoraTimerService;->alerting:Z

    .line 245
    invoke-static {p0}, Lco/bloomora/app/BloomoraAlarmReceiver;->ensureChannel(Landroid/content/Context;)V

    const-string v0, "notification"

    .line 248
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraTimerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/app/NotificationManager;

    if-lez v8, :cond_72

    move v2, v8

    goto :goto_76

    :cond_72
    const v0, 0xbbfd1

    move v2, v0

    :goto_76
    const/4 v6, 0x1

    move-object v0, p0

    move-object v3, p4

    move-object v4, p5

    move-object/from16 v5, p6

    .line 246
    invoke-static/range {v0 .. v6}, Lco/bloomora/app/BloomoraAlarmReceiver;->postTimerEndNotification(Landroid/content/Context;Landroid/app/NotificationManager;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 255
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTimerService;->startAlertMedia()V

    .line 256
    iget-object v0, v7, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v1, v7, Lco/bloomora/app/BloomoraTimerService;->stopAlertRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 257
    iget-object v0, v7, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v1, v7, Lco/bloomora/app/BloomoraTimerService;->stopAlertRunnable:Ljava/lang/Runnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 258
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, v2

    invoke-direct {p0, v0, v1}, Lco/bloomora/app/BloomoraTimerService;->acquireWakeLock(J)V

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "phase-end alert started id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static isAppInForeground(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "activity"

    .line 398
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    if-nez v1, :cond_c

    return v0

    .line 400
    :cond_c
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_13

    return v0

    .line 402
    :cond_13
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 403
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 404
    iget-object v3, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    iget v2, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_31} :catch_37

    const/16 v3, 0x64

    if-ne v2, v3, :cond_1b

    const/4 p0, 0x1

    return p0

    :catch_37
    :cond_37
    return v0
.end method

.method private releaseWakeLock()V
    .registers 2

    .line 391
    :try_start_0
    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_f

    :catch_f
    :cond_f
    return-void
.end method

.method public static requestPhaseEnd(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 498
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lco/bloomora/app/BloomoraTimerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "co.bloomora.app.TIMER_PHASE_END"

    .line 499
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "alarm_id"

    .line 500
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "end_title"

    .line 501
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "end_body"

    .line 502
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "url"

    .line 503
    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 505
    :try_start_20
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_2a

    .line 506
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_31

    .line 508
    :cond_2a
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_2d} :catch_2e

    goto :goto_31

    .line 512
    :catch_2e
    :try_start_2e
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_31

    :catch_31
    :goto_31
    return-void
.end method

.method private schedulePhaseEnd(J)V
    .registers 7

    .line 204
    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->phaseEndRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_e

    return-void

    .line 206
    :cond_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr p1, v2

    cmp-long v2, p1, v0

    if-gez v2, :cond_18

    goto :goto_19

    :cond_18
    move-wide v0, p1

    .line 208
    :goto_19
    iget-object p1, p0, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lco/bloomora/app/BloomoraTimerService;->phaseEndRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private shutdownClean(Z)V
    .registers 4

    .line 353
    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->phaseEndRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 354
    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->stopAlertRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 355
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTimerService;->stopAlertMedia()V

    const/4 v0, 0x0

    .line 356
    iput-boolean v0, p0, Lco/bloomora/app/BloomoraTimerService;->alerting:Z

    .line 357
    iget v0, p0, Lco/bloomora/app/BloomoraTimerService;->firedAlarmId:I

    if-gtz v0, :cond_1c

    iget v1, p0, Lco/bloomora/app/BloomoraTimerService;->armedAlarmId:I

    if-lez v1, :cond_2e

    :cond_1c
    if-lez v0, :cond_1f

    goto :goto_21

    .line 358
    :cond_1f
    iget v0, p0, Lco/bloomora/app/BloomoraTimerService;->armedAlarmId:I

    :goto_21
    :try_start_21
    const-string v1, "notification"

    .line 361
    invoke-virtual {p0, v1}, Lco/bloomora/app/BloomoraTimerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :cond_2e

    .line 362
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_2e} :catch_2e

    .line 366
    :catch_2e
    :cond_2e
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTimerService;->releaseWakeLock()V

    .line 368
    :try_start_31
    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraTimerService;->stopForeground(Z)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_34} :catch_34

    .line 371
    :catch_34
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraTimerService;->stopSelf()V

    return-void
.end method

.method public static start(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 478
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lco/bloomora/app/BloomoraTimerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "co.bloomora.app.TIMER_START"

    .line 479
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "alarm_id"

    .line 480
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "ends_at"

    .line 481
    invoke-virtual {v0, p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string p1, "title"

    .line 482
    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "body"

    .line 483
    invoke-virtual {v0, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "end_title"

    .line 484
    invoke-virtual {v0, p1, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "end_body"

    .line 485
    invoke-virtual {v0, p1, p7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "kind"

    .line 486
    invoke-virtual {v0, p1, p8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "url"

    .line 487
    invoke-virtual {v0, p1, p9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 488
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_3e

    .line 489
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_41

    .line 491
    :cond_3e
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :goto_41
    return-void
.end method

.method private startAlertMedia()V
    .registers 7

    const-string v0, "BloomoraTimer"

    .line 274
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTimerService;->stopAlertMedia()V

    const/4 v1, 0x4

    .line 276
    :try_start_6
    invoke-static {v1}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_11

    const/4 v2, 0x2

    .line 278
    invoke-static {v2}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v2

    .line 280
    :cond_11
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraTimerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object v2

    iput-object v2, p0, Lco/bloomora/app/BloomoraTimerService;->ringtone:Landroid/media/Ringtone;

    if-eqz v2, :cond_4b

    .line 282
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_29

    .line 283
    iget-object v2, p0, Lco/bloomora/app/BloomoraTimerService;->ringtone:Landroid/media/Ringtone;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/media/Ringtone;->setLooping(Z)V

    .line 285
    :cond_29
    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 287
    invoke-virtual {v2, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    .line 288
    invoke-virtual {v2, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    .line 289
    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    .line 290
    iget-object v3, p0, Lco/bloomora/app/BloomoraTimerService;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v3, v2}, Landroid/media/Ringtone;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 291
    iget-object v2, p0, Lco/bloomora/app/BloomoraTimerService;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v2}, Landroid/media/Ringtone;->play()V
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_44} :catch_45

    goto :goto_4b

    :catch_45
    move-exception v2

    const-string v3, "ringtone failed"

    .line 294
    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 298
    :cond_4b
    :goto_4b
    :try_start_4b
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_64

    const-string v2, "vibrator_manager"

    .line 299
    invoke-virtual {p0, v2}, Lco/bloomora/app/BloomoraTimerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/VibratorManager;

    if-eqz v2, :cond_60

    .line 300
    invoke-virtual {v2}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object v2

    goto :goto_61

    :cond_60
    const/4 v2, 0x0

    :goto_61
    iput-object v2, p0, Lco/bloomora/app/BloomoraTimerService;->vibrator:Landroid/os/Vibrator;

    goto :goto_6e

    :cond_64
    const-string v2, "vibrator"

    .line 302
    invoke-virtual {p0, v2}, Lco/bloomora/app/BloomoraTimerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Vibrator;

    iput-object v2, p0, Lco/bloomora/app/BloomoraTimerService;->vibrator:Landroid/os/Vibrator;

    .line 304
    :goto_6e
    iget-object v2, p0, Lco/bloomora/app/BloomoraTimerService;->vibrator:Landroid/os/Vibrator;

    if-eqz v2, :cond_a8

    invoke-virtual {v2}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result v2

    if-eqz v2, :cond_a8

    const/4 v2, 0x6

    new-array v2, v2, [J

    .line 305
    fill-array-data v2, :array_aa

    .line 306
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    const/4 v5, 0x0

    if-lt v3, v4, :cond_9c

    .line 307
    new-instance v3, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v3}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 308
    invoke-virtual {v3, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 309
    iget-object v3, p0, Lco/bloomora/app/BloomoraTimerService;->vibrator:Landroid/os/Vibrator;

    invoke-static {v2, v5}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object v2

    invoke-virtual {v3, v2, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/media/AudioAttributes;)V

    goto :goto_a8

    .line 311
    :cond_9c
    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->vibrator:Landroid/os/Vibrator;

    invoke-virtual {v1, v2, v5}, Landroid/os/Vibrator;->vibrate([JI)V
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_a1} :catch_a2

    goto :goto_a8

    :catch_a2
    move-exception v1

    const-string v2, "vibrate failed"

    .line 315
    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a8
    :goto_a8
    return-void

    nop

    :array_aa
    .array-data 8
        0x0
        0x1f4
        0x190
        0x1f4
        0x190
        0x1f4
    .end array-data
.end method

.method public static stop(Landroid/content/Context;)V
    .registers 4

    .line 519
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lco/bloomora/app/BloomoraTimerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "co.bloomora.app.TIMER_STOP"

    .line 520
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 522
    :try_start_c
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_18

    .line 525
    :catch_10
    :try_start_10
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_18} :catch_18

    :catch_18
    :goto_18
    return-void
.end method

.method private stopAlertMedia()V
    .registers 3

    const/4 v0, 0x0

    .line 321
    :try_start_1
    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->ringtone:Landroid/media/Ringtone;

    if-eqz v1, :cond_12

    .line 322
    invoke-virtual {v1}, Landroid/media/Ringtone;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v1}, Landroid/media/Ringtone;->stop()V

    .line 323
    :cond_10
    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->ringtone:Landroid/media/Ringtone;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_12} :catch_12

    .line 328
    :catch_12
    :cond_12
    :try_start_12
    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->vibrator:Landroid/os/Vibrator;

    if-eqz v1, :cond_1b

    .line 329
    invoke-virtual {v1}, Landroid/os/Vibrator;->cancel()V

    .line 330
    iput-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->vibrator:Landroid/os/Vibrator;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_1b} :catch_1b

    :catch_1b
    :cond_1b
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .registers 3

    .line 416
    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->phaseEndRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 417
    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lco/bloomora/app/BloomoraTimerService;->stopAlertRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 418
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTimerService;->stopAlertMedia()V

    .line 419
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTimerService;->releaseWakeLock()V

    .line 420
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 20

    move-object/from16 v9, p0

    move-object/from16 v0, p1

    const/4 v1, 0x2

    const/4 v10, 0x1

    if-nez v0, :cond_c

    .line 105
    invoke-direct {v9, v10}, Lco/bloomora/app/BloomoraTimerService;->shutdownClean(Z)V

    return v1

    .line 108
    :cond_c
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "co.bloomora.app.TIMER_STOP"

    .line 109
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v11, "BloomoraTimer"

    if-nez v3, :cond_165

    const-string v3, "co.bloomora.app.TIMER_STOP_ALERT"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    goto/16 :goto_165

    :cond_24
    const-string v3, "co.bloomora.app.TIMER_PHASE_END"

    .line 114
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "alarm_id"

    const-string v4, "url"

    const-string v5, "end_body"

    const-string v6, "end_title"

    const-string v7, "ends_at"

    const-wide/16 v12, 0x0

    if-eqz v2, :cond_88

    .line 115
    iget v1, v9, Lco/bloomora/app/BloomoraTimerService;->armedAlarmId:I

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 116
    invoke-virtual {v0, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 117
    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 118
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_56

    .line 119
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_58

    :cond_56
    iget-object v1, v9, Lco/bloomora/app/BloomoraTimerService;->endTitle:Ljava/lang/String;

    :cond_58
    move-object v5, v1

    if-nez v3, :cond_5f

    .line 120
    iget-object v1, v9, Lco/bloomora/app/BloomoraTimerService;->endBody:Ljava/lang/String;

    move-object v6, v1

    goto :goto_60

    :cond_5f
    move-object v6, v3

    :goto_60
    if-eqz v4, :cond_6f

    .line 121
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6d

    goto :goto_6f

    :cond_6d
    move-object v8, v4

    goto :goto_72

    :cond_6f
    :goto_6f
    iget-object v1, v9, Lco/bloomora/app/BloomoraTimerService;->url:Ljava/lang/String;

    move-object v8, v1

    .line 122
    :goto_72
    iget-wide v3, v9, Lco/bloomora/app/BloomoraTimerService;->armedEndsAt:J

    cmp-long v1, v3, v12

    if-lez v1, :cond_79

    goto :goto_7e

    :cond_79
    invoke-virtual {v0, v7, v12, v13}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    move-wide v3, v0

    .line 123
    :goto_7e
    invoke-direct/range {p0 .. p0}, Lco/bloomora/app/BloomoraTimerService;->ensureOngoingForeground()V

    move-object/from16 v1, p0

    move-object v7, v8

    .line 124
    invoke-direct/range {v1 .. v7}, Lco/bloomora/app/BloomoraTimerService;->firePhaseEnd(IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v10

    .line 128
    :cond_88
    invoke-virtual {v0, v7, v12, v13}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v14

    const-string v2, "title"

    .line 129
    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v7, "body"

    .line 130
    invoke-virtual {v0, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 131
    invoke-virtual {v0, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 132
    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "kind"

    .line 133
    invoke-virtual {v0, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 134
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v1, 0x0

    .line 135
    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    if-eqz v2, :cond_bb

    .line 136
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_bd

    :cond_bb
    const-string v2, "Pomodoro en curso"

    :cond_bd
    if-nez v7, :cond_c1

    const-string v7, "Bloomora sigue contando en segundo plano"

    :cond_c1
    if-eqz v6, :cond_cd

    .line 138
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_cf

    :cond_cd
    const-string v6, "Tiempo terminado"

    :cond_cf
    if-nez v5, :cond_d3

    const-string v5, "Abre Bloomora para continuar"

    :cond_d3
    if-nez v8, :cond_d7

    const-string v8, "pomodoro"

    :cond_d7
    if-nez v4, :cond_db

    const-string v4, "/app/pomodoro"

    .line 143
    :cond_db
    invoke-direct/range {p0 .. p0}, Lco/bloomora/app/BloomoraTimerService;->stopAlertMedia()V

    .line 144
    iget-object v0, v9, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v10, v9, Lco/bloomora/app/BloomoraTimerService;->phaseEndRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v10}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 145
    iget-object v0, v9, Lco/bloomora/app/BloomoraTimerService;->handler:Landroid/os/Handler;

    iget-object v10, v9, Lco/bloomora/app/BloomoraTimerService;->stopAlertRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v10}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 146
    iput-boolean v1, v9, Lco/bloomora/app/BloomoraTimerService;->alerting:Z

    .line 147
    iput v1, v9, Lco/bloomora/app/BloomoraTimerService;->firedAlarmId:I

    .line 148
    iput-wide v12, v9, Lco/bloomora/app/BloomoraTimerService;->firedEndsAt:J

    .line 150
    iput-wide v14, v9, Lco/bloomora/app/BloomoraTimerService;->armedEndsAt:J

    .line 151
    iput v3, v9, Lco/bloomora/app/BloomoraTimerService;->armedAlarmId:I

    .line 152
    iput-object v6, v9, Lco/bloomora/app/BloomoraTimerService;->endTitle:Ljava/lang/String;

    .line 153
    iput-object v5, v9, Lco/bloomora/app/BloomoraTimerService;->endBody:Ljava/lang/String;

    .line 154
    iput-object v8, v9, Lco/bloomora/app/BloomoraTimerService;->kind:Ljava/lang/String;

    .line 155
    iput-object v4, v9, Lco/bloomora/app/BloomoraTimerService;->url:Ljava/lang/String;

    .line 157
    invoke-static/range {p0 .. p0}, Lco/bloomora/app/BloomoraTimerService;->ensureChannel(Landroid/content/Context;)V

    .line 158
    iget-object v0, v9, Lco/bloomora/app/BloomoraTimerService;->url:Ljava/lang/String;

    invoke-direct {v9, v2, v7, v0}, Lco/bloomora/app/BloomoraTimerService;->buildOngoing(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v1

    const v2, 0xbbfd1

    .line 160
    :try_start_10a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x22

    if-lt v0, v4, :cond_116

    const/high16 v0, 0x40000000    # 2.0f

    .line 161
    invoke-virtual {v9, v2, v1, v0}, Lco/bloomora/app/BloomoraTimerService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_123

    .line 164
    :cond_116
    invoke-virtual {v9, v2, v1}, Lco/bloomora/app/BloomoraTimerService;->startForeground(ILandroid/app/Notification;)V
    :try_end_119
    .catch Ljava/lang/Exception; {:try_start_10a .. :try_end_119} :catch_11a

    goto :goto_123

    :catch_11a
    move-exception v0

    const-string v4, "startForeground failed"

    .line 167
    invoke-static {v11, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 169
    :try_start_120
    invoke-virtual {v9, v2, v1}, Lco/bloomora/app/BloomoraTimerService;->startForeground(ILandroid/app/Notification;)V
    :try_end_123
    .catch Ljava/lang/Exception; {:try_start_120 .. :try_end_123} :catch_160

    :goto_123
    if-lez v3, :cond_13e

    .line 176
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long v0, v14, v0

    if-lez v0, :cond_13e

    .line 177
    iget-object v5, v9, Lco/bloomora/app/BloomoraTimerService;->endTitle:Ljava/lang/String;

    iget-object v6, v9, Lco/bloomora/app/BloomoraTimerService;->endBody:Ljava/lang/String;

    iget-object v7, v9, Lco/bloomora/app/BloomoraTimerService;->url:Ljava/lang/String;

    iget-object v8, v9, Lco/bloomora/app/BloomoraTimerService;->kind:Ljava/lang/String;

    move-object/from16 v1, p0

    move v2, v3

    move v10, v3

    move-wide v3, v14

    invoke-static/range {v1 .. v8}, Lco/bloomora/app/BloomoraAlarmScheduler;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_13f

    :cond_13e
    move v10, v3

    .line 181
    :goto_13f
    invoke-direct {v9, v14, v15}, Lco/bloomora/app/BloomoraTimerService;->acquireWakeLock(J)V

    .line 182
    invoke-direct {v9, v14, v15}, Lco/bloomora/app/BloomoraTimerService;->schedulePhaseEnd(J)V

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "started alarmId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " endsAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    return v1

    .line 171
    :catch_160
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraTimerService;->stopSelf()V

    const/4 v3, 0x2

    return v3

    :cond_165
    :goto_165
    move v3, v1

    move v1, v10

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "stop action="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    invoke-direct {v9, v1}, Lco/bloomora/app/BloomoraTimerService;->shutdownClean(Z)V

    return v3
.end method
