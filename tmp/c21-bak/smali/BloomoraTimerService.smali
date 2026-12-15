.class public Lco/bloomora/app/BloomoraTimerService;
.super Landroid/app/Service;
.source "BloomoraTimerService.java"


# static fields
.field public static final ACTION_START:Ljava/lang/String; = "co.bloomora.app.TIMER_START"

.field public static final ACTION_STOP:Ljava/lang/String; = "co.bloomora.app.TIMER_STOP"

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


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private buildOngoing(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;
    .registers 6

    .line 100
    invoke-static {p0, p3}, Lco/bloomora/app/BloomoraAlarmReceiver;->openAppIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    const v0, 0xbbfd1

    const/high16 v1, 0xc000000

    .line 105
    invoke-static {p0, v0, p3, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p3

    .line 108
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1b

    .line 109
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "bloomora-timer-ongoing"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_20

    .line 111
    :cond_1b
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 113
    :goto_20
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraTimerService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->icon:I

    if-nez v1, :cond_2b

    const v1, 0x108002e

    .line 116
    :cond_2b
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 117
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 118
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x1

    .line 119
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 120
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const-string p2, "progress"

    .line 121
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, -0x1

    .line 122
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 123
    invoke-virtual {p1, p3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    const p1, -0x3dbe86

    .line 125
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 127
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method static ensureChannel(Landroid/content/Context;)V
    .registers 5

    .line 131
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_7

    return-void

    :cond_7
    const-string v0, "notification"

    .line 133
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-nez p0, :cond_12

    return-void

    :cond_12
    const-string v0, "bloomora-timer-ongoing"

    .line 135
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-eqz v1, :cond_1b

    return-void

    .line 136
    :cond_1b
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Temporizador Bloomora"

    const/4 v3, 0x2

    invoke-direct {v1, v0, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v0, "Aviso persistente mientras corre Pomodoro"

    .line 139
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 140
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 141
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method public static start(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 154
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lco/bloomora/app/BloomoraTimerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "co.bloomora.app.TIMER_START"

    .line 155
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "alarm_id"

    .line 156
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "ends_at"

    .line 157
    invoke-virtual {v0, p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string p1, "title"

    .line 158
    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "body"

    .line 159
    invoke-virtual {v0, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "end_title"

    .line 160
    invoke-virtual {v0, p1, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "end_body"

    .line 161
    invoke-virtual {v0, p1, p7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "kind"

    .line 162
    invoke-virtual {v0, p1, p8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "url"

    .line 163
    invoke-virtual {v0, p1, p9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 164
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_3e

    .line 165
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_41

    .line 167
    :cond_3e
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :goto_41
    return-void
.end method

.method public static stop(Landroid/content/Context;)V
    .registers 4

    .line 172
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lco/bloomora/app/BloomoraTimerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "co.bloomora.app.TIMER_STOP"

    .line 173
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 175
    :try_start_c
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_18

    .line 178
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


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 21

    move-object/from16 v9, p0

    move-object/from16 v0, p1

    const/4 v1, 0x2

    if-nez v0, :cond_b

    .line 45
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraTimerService;->stopSelf()V

    return v1

    .line 48
    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "co.bloomora.app.TIMER_STOP"

    .line 49
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v10, 0x1

    const-string v11, "BloomoraTimer"

    if-eqz v2, :cond_26

    const-string v0, "stop"

    .line 50
    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    invoke-virtual {v9, v10}, Lco/bloomora/app/BloomoraTimerService;->stopForeground(Z)V

    .line 52
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraTimerService;->stopSelf()V

    return v1

    :cond_26
    const-string v2, "ends_at"

    const-wide/16 v3, 0x0

    .line 56
    invoke-virtual {v0, v2, v3, v4}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v12

    const-string v2, "title"

    .line 57
    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "body"

    .line 58
    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "end_title"

    .line 59
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "end_body"

    .line 60
    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "kind"

    .line 61
    invoke-virtual {v0, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "url"

    .line 62
    invoke-virtual {v0, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "alarm_id"

    const/4 v14, 0x0

    .line 63
    invoke-virtual {v0, v8, v14}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v14

    if-eqz v2, :cond_65

    .line 64
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_67

    :cond_65
    const-string v2, "Pomodoro en curso"

    :cond_67
    if-nez v3, :cond_6b

    const-string v3, "Bloomora sigue contando en segundo plano"

    :cond_6b
    if-eqz v4, :cond_7a

    .line 66
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_78

    goto :goto_7a

    :cond_78
    move-object v8, v4

    goto :goto_7d

    :cond_7a
    :goto_7a
    const-string v0, "Tiempo terminado"

    move-object v8, v0

    :goto_7d
    if-nez v5, :cond_83

    const-string v0, "Abre Bloomora para continuar"

    move-object v15, v0

    goto :goto_84

    :cond_83
    move-object v15, v5

    :goto_84
    if-nez v6, :cond_8b

    const-string v0, "pomodoro"

    move-object/from16 v16, v0

    goto :goto_8d

    :cond_8b
    move-object/from16 v16, v6

    :goto_8d
    if-nez v7, :cond_92

    const-string v0, "/app/pomodoro"

    move-object v7, v0

    .line 71
    :cond_92
    invoke-static/range {p0 .. p0}, Lco/bloomora/app/BloomoraTimerService;->ensureChannel(Landroid/content/Context;)V

    .line 72
    invoke-direct {v9, v2, v3, v7}, Lco/bloomora/app/BloomoraTimerService;->buildOngoing(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v2

    const v3, 0xbbfd1

    .line 74
    :try_start_9c
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x22

    if-lt v0, v4, :cond_a8

    const/high16 v0, 0x40000000    # 2.0f

    .line 75
    invoke-virtual {v9, v3, v2, v0}, Lco/bloomora/app/BloomoraTimerService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_b5

    .line 78
    :cond_a8
    invoke-virtual {v9, v3, v2}, Lco/bloomora/app/BloomoraTimerService;->startForeground(ILandroid/app/Notification;)V
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_ab} :catch_ac

    goto :goto_b5

    :catch_ac
    move-exception v0

    const-string v4, "startForeground failed"

    .line 81
    invoke-static {v11, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 83
    :try_start_b2
    invoke-virtual {v9, v3, v2}, Lco/bloomora/app/BloomoraTimerService;->startForeground(ILandroid/app/Notification;)V
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_b5} :catch_e4

    :goto_b5
    if-lez v14, :cond_ca

    .line 90
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long v0, v12, v0

    if-lez v0, :cond_ca

    move-object/from16 v1, p0

    move v2, v14

    move-wide v3, v12

    move-object v5, v8

    move-object v6, v15

    move-object/from16 v8, v16

    .line 91
    invoke-static/range {v1 .. v8}, Lco/bloomora/app/BloomoraAlarmScheduler;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    :cond_ca
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "started alarmId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " endsAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v10

    .line 85
    :catch_e4
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraTimerService;->stopSelf()V

    return v1
.end method
