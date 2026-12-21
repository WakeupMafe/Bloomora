.class public Lco/bloomora/app/BloomoraTabataService;
.super Landroid/app/Service;
.source "BloomoraTabataService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lco/bloomora/app/BloomoraTabataService$Event;
    }
.end annotation


# static fields
.field public static final ACTION_MUTE:Ljava/lang/String; = "co.bloomora.app.TABATA_MUTE"

.field public static final ACTION_START:Ljava/lang/String; = "co.bloomora.app.TABATA_START"

.field public static final ACTION_STOP:Ljava/lang/String; = "co.bloomora.app.TABATA_STOP"

.field public static final ACTION_USER_STOP:Ljava/lang/String; = "co.bloomora.app.TABATA_USER_STOP"

.field public static final CHANNEL_ALERTS:Ljava/lang/String; = "bloomora-tabata-alerts-v1"

.field public static final CHANNEL_ONGOING:Ljava/lang/String; = "bloomora-tabata-ongoing"

.field public static final EXTRA_EVENTS:Ljava/lang/String; = "events"

.field public static final EXTRA_MUTED:Ljava/lang/String; = "muted"

.field public static final EXTRA_NAME:Ljava/lang/String; = "name"

.field public static final KEY_STOPPED_AT:Ljava/lang/String; = "stopped_at"

.field private static final LATE_LIMIT_MS:J = 0x4e20L

.field public static final NOTIF_ALERT:I = 0xbc3ba

.field public static final NOTIF_ONGOING:I = 0xbc3b9

.field public static final PREFS:Ljava/lang/String; = "bloomora_tabata"

.field private static final TAG:Ljava/lang/String; = "BloomoraTabata"


# instance fields
.field private currentBlock:Ljava/lang/String;

.field private currentBlockEndsAt:J

.field private final events:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lco/bloomora/app/BloomoraTabataService$Event;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroid/os/Handler;

.field private muted:Z

.field private name:Ljava/lang/String;

.field private nextIndex:I

.field private pendingSpeak:Ljava/lang/String;

.field private final tick:Ljava/lang/Runnable;

.field private tts:Landroid/speech/tts/TextToSpeech;

.field private ttsReady:Z

.field private wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public static synthetic $r8$lambda$aMP3J03kvNkZdQzF597k7ODSz5E(Lco/bloomora/app/BloomoraTabataService;)V
    .registers 1

    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->shutdown()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfireDue(Lco/bloomora/app/BloomoraTabataService;)V
    .registers 1

    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->fireDue()V

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 27
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->handler:Landroid/os/Handler;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lco/bloomora/app/BloomoraTabataService;->nextIndex:I

    .line 56
    iput-boolean v0, p0, Lco/bloomora/app/BloomoraTabataService;->muted:Z

    const-string v1, "Tabata"

    .line 57
    iput-object v1, p0, Lco/bloomora/app/BloomoraTabataService;->name:Ljava/lang/String;

    const-string v1, ""

    .line 58
    iput-object v1, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlock:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 59
    iput-wide v1, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlockEndsAt:J

    .line 61
    iput-boolean v0, p0, Lco/bloomora/app/BloomoraTabataService;->ttsReady:Z

    .line 65
    new-instance v0, Lco/bloomora/app/BloomoraTabataService$1;

    invoke-direct {v0, p0}, Lco/bloomora/app/BloomoraTabataService$1;-><init>(Lco/bloomora/app/BloomoraTabataService;)V

    iput-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method private acquireWakeLock()V
    .registers 6

    .line 313
    :try_start_0
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x1

    if-nez v0, :cond_1c

    const-string v0, "power"

    .line 314
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraTabataService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-nez v0, :cond_10

    return-void

    :cond_10
    const-string v2, "Bloomora:tabata"

    .line 316
    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v2, 0x0

    .line 317
    invoke-virtual {v0, v2}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 319
    :cond_1c
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lco/bloomora/app/BloomoraTabataService$Event;

    iget-wide v0, v0, Lco/bloomora/app/BloomoraTabataService$Event;->elapsedAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    add-long/2addr v0, v2

    .line 320
    iget-object v4, p0, Lco/bloomora/app/BloomoraTabataService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v4, v0, v1}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3d} :catch_3e

    goto :goto_46

    :catch_3e
    move-exception v0

    const-string v1, "BloomoraTabata"

    const-string v2, "wakelock failed"

    .line 322
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_46
    return-void
.end method

.method private appIcon()I
    .registers 2

    .line 234
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraTabataService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->icon:I

    if-eqz v0, :cond_9

    goto :goto_c

    :cond_9
    const v0, 0x108002e

    :goto_c
    return v0
.end method

.method private buildOngoing()Landroid/app/Notification;
    .registers 8

    .line 269
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlock:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "Tabata en curso"

    goto :goto_1b

    :cond_b
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlock:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Tabata en curso \u00c2\u00b7 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1b
    const-string v1, "bloomora-tabata-ongoing"

    .line 270
    invoke-direct {p0, v1}, Lco/bloomora/app/BloomoraTabataService;->builder(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 271
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->appIcon()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 272
    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v2, p0, Lco/bloomora/app/BloomoraTabataService;->name:Ljava/lang/String;

    .line 273
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 274
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 275
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v3, "progress"

    .line 276
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v3, -0x1

    .line 277
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const v3, -0x3dbe86

    .line 278
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 279
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->openPi()Landroid/app/PendingIntent;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v3, "Terminar"

    .line 280
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->stopPi()Landroid/app/PendingIntent;

    move-result-object v4

    const v5, 0x1080038

    invoke-virtual {v0, v5, v3, v4}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 281
    iget-wide v3, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlockEndsAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-lez v0, :cond_82

    .line 282
    iget-wide v3, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlockEndsAt:J

    invoke-virtual {v1, v3, v4}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    .line 283
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v0, v3, :cond_82

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setChronometerCountDown(Z)Landroid/app/Notification$Builder;

    .line 285
    :cond_82
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method private builder(Ljava/lang/String;)Landroid/app/Notification$Builder;
    .registers 4

    .line 239
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_c

    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, p1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object v0

    .line 240
    :cond_c
    new-instance p1, Landroid/app/Notification$Builder;

    invoke-direct {p1, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    return-object p1
.end method

.method private cancelAlert()V
    .registers 3

    const-string v0, "notification"

    .line 264
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraTabataService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_10

    const v1, 0xbc3ba

    .line 265
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    :cond_10
    return-void
.end method

.method static ensureChannels(Landroid/content/Context;)V
    .registers 5

    .line 362
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_7

    return-void

    :cond_7
    const-string v0, "notification"

    .line 364
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-nez p0, :cond_12

    return-void

    :cond_12
    const-string v0, "bloomora-tabata-ongoing"

    .line 366
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-nez v1, :cond_29

    .line 367
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Tabata en curso"

    const/4 v3, 0x2

    invoke-direct {v1, v0, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v0, 0x0

    .line 369
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 370
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_29
    const-string v0, "bloomora-tabata-alerts-v1"

    .line 372
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-nez v1, :cond_48

    .line 373
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Avisos de Tabata"

    const/4 v3, 0x4

    invoke-direct {v1, v0, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v0, 0x1

    .line 375
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    new-array v0, v3, [J

    .line 376
    fill-array-data v0, :array_4a

    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setVibrationPattern([J)V

    .line 377
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_48
    return-void

    nop

    :array_4a
    .array-data 8
        0x0
        0xfa
        0x78
        0xfa
    .end array-data
.end method

.method private fireDue()V
    .registers 9

    .line 190
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 192
    :cond_5
    :goto_5
    iget v3, p0, Lco/bloomora/app/BloomoraTabataService;->nextIndex:I

    iget-object v4, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_69

    iget-object v3, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    iget v4, p0, Lco/bloomora/app/BloomoraTabataService;->nextIndex:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lco/bloomora/app/BloomoraTabataService$Event;

    iget-wide v3, v3, Lco/bloomora/app/BloomoraTabataService$Event;->elapsedAt:J

    const-wide/16 v5, 0x96

    add-long/2addr v5, v0

    cmp-long v3, v3, v5

    if-gtz v3, :cond_69

    .line 193
    iget-object v3, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    iget v4, p0, Lco/bloomora/app/BloomoraTabataService;->nextIndex:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lco/bloomora/app/BloomoraTabataService;->nextIndex:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lco/bloomora/app/BloomoraTabataService$Event;

    .line 194
    iget-object v4, v3, Lco/bloomora/app/BloomoraTabataService$Event;->block:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_41

    .line 195
    iget-object v2, v3, Lco/bloomora/app/BloomoraTabataService$Event;->block:Ljava/lang/String;

    iput-object v2, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlock:Ljava/lang/String;

    .line 196
    iget-wide v4, v3, Lco/bloomora/app/BloomoraTabataService$Event;->blockEndsAt:J

    iput-wide v4, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlockEndsAt:J

    const/4 v2, 0x1

    .line 199
    :cond_41
    iget-wide v4, v3, Lco/bloomora/app/BloomoraTabataService$Event;->elapsedAt:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x4e20

    cmp-long v4, v4, v6

    if-lez v4, :cond_4c

    goto :goto_5

    .line 200
    :cond_4c
    iget-object v4, v3, Lco/bloomora/app/BloomoraTabataService$Event;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5b

    iget-object v4, v3, Lco/bloomora/app/BloomoraTabataService$Event;->title:Ljava/lang/String;

    iget-object v5, v3, Lco/bloomora/app/BloomoraTabataService$Event;->body:Ljava/lang/String;

    invoke-direct {p0, v4, v5}, Lco/bloomora/app/BloomoraTabataService;->postAlert(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    :cond_5b
    iget-object v4, v3, Lco/bloomora/app/BloomoraTabataService$Event;->speak:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v3, v3, Lco/bloomora/app/BloomoraTabataService$Event;->speak:Ljava/lang/String;

    invoke-direct {p0, v3}, Lco/bloomora/app/BloomoraTabataService;->speak(Ljava/lang/String;)V

    goto :goto_5

    :cond_69
    if-eqz v2, :cond_6e

    .line 203
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->updateOngoing()V

    .line 204
    :cond_6e
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->scheduleNext()V

    return-void
.end method

.method static synthetic lambda$parseEvents$1(Lco/bloomora/app/BloomoraTabataService$Event;Lco/bloomora/app/BloomoraTabataService$Event;)I
    .registers 4

    .line 176
    iget-wide v0, p0, Lco/bloomora/app/BloomoraTabataService$Event;->elapsedAt:J

    iget-wide p0, p1, Lco/bloomora/app/BloomoraTabataService$Event;->elapsedAt:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private onTtsInit(I)V
    .registers 7

    if-nez p1, :cond_6d

    .line 85
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez p1, :cond_7

    goto :goto_6d

    .line 86
    :cond_7
    new-instance v0, Ljava/util/Locale;

    const-string v1, "US"

    const-string v2, "es"

    invoke-direct {v0, v2, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result p1

    const/4 v0, -0x2

    const/4 v1, -0x1

    if-eq p1, v1, :cond_1a

    if-ne p1, v0, :cond_27

    .line 88
    :cond_1a
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    new-instance v3, Ljava/util/Locale;

    const-string v4, "ES"

    invoke-direct {v3, v2, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result p1

    :cond_27
    if-eq p1, v1, :cond_2b

    if-ne p1, v0, :cond_36

    .line 91
    :cond_2b
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    new-instance v3, Ljava/util/Locale;

    invoke-direct {v3, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result p1

    :cond_36
    const/4 v2, 0x1

    if-eq p1, v1, :cond_3d

    if-eq p1, v0, :cond_3d

    move p1, v2

    goto :goto_3e

    :cond_3d
    const/4 p1, 0x0

    .line 93
    :goto_3e
    iput-boolean p1, p0, Lco/bloomora/app/BloomoraTabataService;->ttsReady:Z

    if-nez p1, :cond_43

    return-void

    .line 95
    :cond_43
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    const v0, 0x3f866666    # 1.05f

    invoke-virtual {p1, v0}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 96
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v1, 0xc

    .line 98
    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 99
    invoke-virtual {v0, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    .line 96
    invoke-virtual {p1, v0}, Landroid/speech/tts/TextToSpeech;->setAudioAttributes(Landroid/media/AudioAttributes;)I

    .line 101
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->pendingSpeak:Ljava/lang/String;

    if-eqz p1, :cond_6d

    const/4 v0, 0x0

    .line 103
    iput-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->pendingSpeak:Ljava/lang/String;

    .line 104
    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraTabataService;->speak(Ljava/lang/String;)V

    :cond_6d
    :goto_6d
    return-void
.end method

.method private openPi()Landroid/app/PendingIntent;
    .registers 4

    const-string v0, "/app"

    .line 223
    invoke-static {p0, v0}, Lco/bloomora/app/BloomoraAlarmReceiver;->openAppIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const v1, 0xbc3b9

    .line 224
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->piFlags()I

    move-result v2

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method private parseEvents(Ljava/lang/String;)V
    .registers 16

    const-string v0, ""

    .line 152
    iget-object v1, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    .line 153
    iput v1, p0, Lco/bloomora/app/BloomoraTabataService;->nextIndex:I

    if-nez p1, :cond_d

    return-void

    .line 155
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 156
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 158
    :try_start_15
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 159
    :goto_1a
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge v1, p1, :cond_7c

    .line 160
    invoke-virtual {v6, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_27

    goto :goto_71

    :cond_27
    const-string v7, "at"

    const-wide/16 v8, 0x0

    .line 162
    invoke-virtual {p1, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    double-to-long v10, v10

    const-wide/16 v12, 0x3e8

    sub-long v12, v2, v12

    cmp-long v7, v10, v12

    if-gtz v7, :cond_39

    goto :goto_71

    .line 164
    :cond_39
    new-instance v7, Lco/bloomora/app/BloomoraTabataService$Event;

    const/4 v12, 0x0

    invoke-direct {v7, v12}, Lco/bloomora/app/BloomoraTabataService$Event;-><init>(Lco/bloomora/app/BloomoraTabataService$Event-IA;)V

    sub-long/2addr v10, v2

    add-long/2addr v10, v4

    .line 165
    iput-wide v10, v7, Lco/bloomora/app/BloomoraTabataService$Event;->elapsedAt:J

    const-string v10, "title"

    .line 166
    invoke-virtual {p1, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v7, Lco/bloomora/app/BloomoraTabataService$Event;->title:Ljava/lang/String;

    const-string v10, "body"

    .line 167
    invoke-virtual {p1, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v7, Lco/bloomora/app/BloomoraTabataService$Event;->body:Ljava/lang/String;

    const-string v10, "speak"

    .line 168
    invoke-virtual {p1, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v7, Lco/bloomora/app/BloomoraTabataService$Event;->speak:Ljava/lang/String;

    const-string v10, "block"

    .line 169
    invoke-virtual {p1, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v7, Lco/bloomora/app/BloomoraTabataService$Event;->block:Ljava/lang/String;

    const-string v10, "blockEndsAt"

    .line 170
    invoke-virtual {p1, v10, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    double-to-long v8, v8

    iput-wide v8, v7, Lco/bloomora/app/BloomoraTabataService$Event;->blockEndsAt:J

    .line 171
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_71} :catch_74

    :goto_71
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :catch_74
    move-exception p1

    const-string v0, "BloomoraTabata"

    const-string v1, "bad events"

    .line 174
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    :cond_7c
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    new-instance v0, Lco/bloomora/app/BloomoraTabataService$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lco/bloomora/app/BloomoraTabataService$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private piFlags()I
    .registers 2

    const/high16 v0, 0xc000000

    return v0
.end method

.method private postAlert(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    const-string v0, "notification"

    .line 244
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraTabataService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_b

    return-void

    :cond_b
    const-string v1, "bloomora-tabata-alerts-v1"

    .line 246
    invoke-direct {p0, v1}, Lco/bloomora/app/BloomoraTabataService;->builder(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 247
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->appIcon()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 248
    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 249
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x1

    .line 250
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const-string v2, "reminder"

    .line 251
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 252
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, -0x1

    .line 253
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    move-result-object p1

    const p2, -0x3dbe86

    .line 254
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 255
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->openPi()Landroid/app/PendingIntent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 257
    :try_start_43
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    const p2, 0xbc3ba

    invoke-virtual {v0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_4d} :catch_4e

    goto :goto_56

    :catch_4e
    move-exception p1

    const-string p2, "BloomoraTabata"

    const-string v0, "notify failed"

    .line 259
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_56
    return-void
.end method

.method private releaseWakeLock()V
    .registers 2

    .line 328
    :try_start_0
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_f

    :catch_f
    :cond_f
    return-void
.end method

.method private scheduleNext()V
    .registers 7

    .line 180
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 181
    iget v0, p0, Lco/bloomora/app/BloomoraTabataService;->nextIndex:I

    iget-object v1, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1d

    .line 182
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->handler:Landroid/os/Handler;

    new-instance v1, Lco/bloomora/app/BloomoraTabataService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lco/bloomora/app/BloomoraTabataService$$ExternalSyntheticLambda0;-><init>(Lco/bloomora/app/BloomoraTabataService;)V

    const-wide/16 v2, 0x1770

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 185
    :cond_1d
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    iget v1, p0, Lco/bloomora/app/BloomoraTabataService;->nextIndex:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lco/bloomora/app/BloomoraTabataService$Event;

    iget-wide v0, v0, Lco/bloomora/app/BloomoraTabataService$Event;->elapsedAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 186
    iget-object v2, p0, Lco/bloomora/app/BloomoraTabataService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lco/bloomora/app/BloomoraTabataService;->tick:Ljava/lang/Runnable;

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static setMuted(Landroid/content/Context;Z)V
    .registers 4

    .line 408
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lco/bloomora/app/BloomoraTabataService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "co.bloomora.app.TABATA_MUTE"

    .line 409
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "muted"

    .line 410
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 412
    :try_start_11
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_14} :catch_14

    :catch_14
    return-void
.end method

.method private shutdown()V
    .registers 3

    .line 334
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 335
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 336
    iput v0, p0, Lco/bloomora/app/BloomoraTabataService;->nextIndex:I

    .line 337
    iput-object v1, p0, Lco/bloomora/app/BloomoraTabataService;->pendingSpeak:Ljava/lang/String;

    const-string v0, ""

    .line 338
    iput-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlock:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 339
    iput-wide v0, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlockEndsAt:J

    .line 340
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 341
    :cond_1f
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->releaseWakeLock()V

    const/4 v0, 0x1

    .line 343
    :try_start_23
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraTabataService;->stopForeground(Z)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_26} :catch_26

    .line 346
    :catch_26
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraTabataService;->stopSelf()V

    return-void
.end method

.method private speak(Ljava/lang/String;)V
    .registers 7

    .line 208
    iget-boolean v0, p0, Lco/bloomora/app/BloomoraTabataService;->muted:Z

    if-nez v0, :cond_27

    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_9

    goto :goto_27

    .line 209
    :cond_9
    iget-boolean v1, p0, Lco/bloomora/app/BloomoraTabataService;->ttsReady:Z

    if-nez v1, :cond_10

    .line 210
    iput-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->pendingSpeak:Ljava/lang/String;

    return-void

    .line 213
    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "tabata-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v2, v3, v1}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    :cond_27
    :goto_27
    return-void
.end method

.method public static start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    .line 382
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lco/bloomora/app/BloomoraTabataService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "co.bloomora.app.TABATA_START"

    .line 383
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "events"

    .line 384
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "name"

    .line 385
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "muted"

    .line 386
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 387
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_25

    .line 388
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_28

    .line 390
    :cond_25
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :goto_28
    return-void
.end method

.method private startAsForeground()V
    .registers 5

    .line 299
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->buildOngoing()Landroid/app/Notification;

    move-result-object v0

    .line 301
    :try_start_4
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    const v3, 0xbc3b9

    if-lt v1, v2, :cond_13

    const/high16 v1, 0x40000000    # 2.0f

    .line 302
    invoke-virtual {p0, v3, v0, v1}, Lco/bloomora/app/BloomoraTabataService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_1f

    .line 304
    :cond_13
    invoke-virtual {p0, v3, v0}, Lco/bloomora/app/BloomoraTabataService;->startForeground(ILandroid/app/Notification;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_16} :catch_17

    goto :goto_1f

    :catch_17
    move-exception v0

    const-string v1, "BloomoraTabata"

    const-string v2, "startForeground failed"

    .line 307
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1f
    return-void
.end method

.method public static stop(Landroid/content/Context;)V
    .registers 4

    .line 395
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lco/bloomora/app/BloomoraTabataService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "co.bloomora.app.TABATA_STOP"

    .line 396
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 398
    :try_start_c
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_18

    .line 401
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

.method private stopPi()Landroid/app/PendingIntent;
    .registers 4

    .line 228
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lco/bloomora/app/BloomoraTabataService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "co.bloomora.app.TABATA_USER_STOP"

    .line 229
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0xbc3ba

    .line 230
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->piFlags()I

    move-result v2

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method private updateOngoing()V
    .registers 4

    const-string v0, "notification"

    .line 289
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraTabataService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_b

    return-void

    .line 292
    :cond_b
    :try_start_b
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->buildOngoing()Landroid/app/Notification;

    move-result-object v1

    const v2, 0xbc3b9

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_15} :catch_16

    goto :goto_1e

    :catch_16
    move-exception v0

    const-string v1, "BloomoraTabata"

    const-string v2, "ongoing update failed"

    .line 294
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1e
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$co-bloomora-app-BloomoraTabataService(I)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraTabataService;->onTtsInit(I)V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .registers 3

    .line 80
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 81
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    new-instance v1, Lco/bloomora/app/BloomoraTabataService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lco/bloomora/app/BloomoraTabataService$$ExternalSyntheticLambda2;-><init>(Lco/bloomora/app/BloomoraTabataService;)V

    invoke-direct {v0, p0, v1}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    return-void
.end method

.method public onDestroy()V
    .registers 3

    .line 351
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 352
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->releaseWakeLock()V

    .line 353
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_17

    .line 354
    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 355
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    .line 356
    iput-object v1, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    .line 358
    :cond_17
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 9

    const/4 p2, 0x0

    if-eqz p1, :cond_8

    .line 110
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p3

    goto :goto_9

    :cond_8
    move-object p3, p2

    :goto_9
    const/4 v0, 0x2

    if-eqz p1, :cond_d5

    const-string v1, "co.bloomora.app.TABATA_STOP"

    .line 111
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto/16 :goto_d5

    :cond_16
    const-string v1, "co.bloomora.app.TABATA_USER_STOP"

    .line 116
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "stopped_at"

    const-string v3, "bloomora_tabata"

    const/4 v4, 0x0

    if-eqz v1, :cond_3d

    .line 117
    invoke-virtual {p0, v3, v4}, Lco/bloomora/app/BloomoraTabataService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 118
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 119
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-interface {p1, v2, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 120
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 121
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->cancelAlert()V

    .line 122
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->shutdown()V

    return v0

    :cond_3d
    const-string v1, "co.bloomora.app.TABATA_MUTE"

    .line 125
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const-string v1, "muted"

    if-eqz p3, :cond_62

    .line 126
    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lco/bloomora/app/BloomoraTabataService;->muted:Z

    if-eqz p1, :cond_56

    .line 127
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz p1, :cond_56

    invoke-virtual {p1}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 128
    :cond_56
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_61

    invoke-virtual {p0}, Lco/bloomora/app/BloomoraTabataService;->stopSelf()V

    :cond_61
    return v0

    .line 131
    :cond_62
    invoke-virtual {p0, v3, v4}, Lco/bloomora/app/BloomoraTabataService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p3, "name"

    .line 132
    invoke-virtual {p1, p3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_83

    .line 133
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_85

    :cond_83
    const-string p3, "Tabata"

    :cond_85
    iput-object p3, p0, Lco/bloomora/app/BloomoraTabataService;->name:Ljava/lang/String;

    .line 134
    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p3

    iput-boolean p3, p0, Lco/bloomora/app/BloomoraTabataService;->muted:Z

    const-string p3, ""

    .line 135
    iput-object p3, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlock:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 136
    iput-wide v1, p0, Lco/bloomora/app/BloomoraTabataService;->currentBlockEndsAt:J

    .line 137
    invoke-static {p0}, Lco/bloomora/app/BloomoraTabataService;->ensureChannels(Landroid/content/Context;)V

    .line 138
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->startAsForeground()V

    .line 139
    iget-object p3, p0, Lco/bloomora/app/BloomoraTabataService;->handler:Landroid/os/Handler;

    invoke-virtual {p3, p2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const-string p2, "events"

    .line 140
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraTabataService;->parseEvents(Ljava/lang/String;)V

    .line 141
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_b5

    .line 142
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->shutdown()V

    return v0

    .line 145
    :cond_b5
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->acquireWakeLock()V

    .line 146
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->scheduleNext()V

    .line 147
    iget-object p1, p0, Lco/bloomora/app/BloomoraTabataService;->events:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "armed events="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BloomoraTabata"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 112
    :cond_d5
    :goto_d5
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->cancelAlert()V

    .line 113
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService;->shutdown()V

    return v0
.end method
