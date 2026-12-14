.class public final Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher;
.super Landroid/content/BroadcastReceiver;
.source "TimedNotificationPublisher.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u0000 \u000e2\u00020\u0001:\u0001\u000eB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J \u0010\n\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u000c\u001a\u00020\rH\u0002\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher;",
        "Landroid/content/BroadcastReceiver;",
        "<init>",
        "()V",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
        "rescheduleNotificationIfNeeded",
        "",
        "id",
        "",
        "Companion",
        "capacitor-local-notifications"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final CRON_KEY:Ljava/lang/String; = "NotificationPublisher.cron"

.field public static final Companion:Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher$Companion;

.field public static final NOTIFICATION_KEY:Ljava/lang/String; = "NotificationPublisher.notification"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher;->Companion:Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private final rescheduleNotificationIfNeeded(Landroid/content/Context;Landroid/content/Intent;I)Z
    .locals 18
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "id"    # I

    .line 51
    move-object/from16 v0, p1

    move/from16 v1, p3

    const-string v2, "NotificationPublisher.cron"

    move-object/from16 v3, p2

    invoke-virtual {v3, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    if-nez v2, :cond_0

    return v4

    .line 53
    .local v2, "dateString":Ljava/lang/String;
    :cond_0
    sget-object v5, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->Companion:Lcom/capacitorjs/plugins/localnotifications/DateMatch$Companion;

    invoke-virtual {v5, v2}, Lcom/capacitorjs/plugins/localnotifications/DateMatch$Companion;->fromMatchString(Ljava/lang/String;)Lcom/capacitorjs/plugins/localnotifications/DateMatch;

    move-result-object v5

    .line 54
    .local v5, "date":Lcom/capacitorjs/plugins/localnotifications/DateMatch;
    const-string v6, "alarm"

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "null cannot be cast to non-null type android.app.AlarmManager"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Landroid/app/AlarmManager;

    .line 56
    .local v6, "alarmManager":Landroid/app/AlarmManager;
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v7}, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->nextTrigger(Ljava/util/Date;)J

    move-result-wide v7

    .line 57
    .local v7, "trigger":J
    invoke-virtual {v3}, Landroid/content/Intent;->clone()Ljava/lang/Object;

    move-result-object v9

    const-string v10, "null cannot be cast to non-null type android.content.Intent"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Landroid/content/Intent;

    .line 58
    .local v9, "clone":Landroid/content/Intent;
    const/high16 v10, 0x10000000

    .line 59
    .local v10, "flags":I
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x1f

    if-lt v11, v12, :cond_1

    .line 60
    const/high16 v11, 0x2000000

    or-int/2addr v10, v11

    .line 62
    :cond_1
    invoke-static {v0, v1, v9, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v11

    .line 63
    .local v11, "pendingIntent":Landroid/app/PendingIntent;
    new-instance v13, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    invoke-direct {v13, v0}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotificationAsJSObject(Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v13

    .line 64
    .local v13, "storedNotification":Lcom/getcapacitor/JSObject;
    const/4 v14, 0x1

    if-eqz v13, :cond_2

    const-string v15, "isExactNotification"

    move/from16 v16, v4

    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v13, v15, v4}, Lcom/getcapacitor/JSObject;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    goto :goto_0

    :cond_2
    move/from16 v16, v4

    :cond_3
    move v4, v14

    .line 65
    .local v4, "wantsExact":Z
    :goto_0
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v15, v12, :cond_5

    invoke-virtual {v6}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v12

    if-eqz v12, :cond_4

    goto :goto_1

    :cond_4
    move/from16 v12, v16

    goto :goto_2

    :cond_5
    :goto_1
    move v12, v14

    .line 66
    .local v12, "canExact":Z
    :goto_2
    if-eqz v4, :cond_6

    if-eqz v12, :cond_6

    .line 67
    invoke-virtual {v6, v14, v7, v8, v11}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    goto :goto_3

    .line 69
    :cond_6
    if-eqz v4, :cond_7

    .line 70
    const-string v15, "Capacitor/LocalNotification"

    const-string v14, "Exact alarms not allowed in user settings.  Notification scheduled with non-exact alarm."

    invoke-static {v15, v14}, Lcom/getcapacitor/Logger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    :cond_7
    const/4 v14, 0x1

    invoke-virtual {v6, v14, v7, v8, v11}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 74
    :goto_3
    new-instance v15, Ljava/text/SimpleDateFormat;

    const-string v14, "yyyy/MM/dd HH:mm:ss"

    invoke-direct {v15, v14}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 75
    .local v15, "sdf":Ljava/text/SimpleDateFormat;
    const/4 v14, 0x1

    new-array v0, v14, [Ljava/lang/String;

    const-string v14, "LN"

    aput-object v14, v0, v16

    invoke-static {v0}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v14, Ljava/util/Date;

    invoke-direct {v14, v7, v8}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v15, v14}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v16, v2

    .end local v2    # "dateString":Ljava/lang/String;
    .local v16, "dateString":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notification "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " will next fire at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    const/16 v17, 0x1

    return v17
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    const-string v0, "notification"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/NotificationManager;

    .line 24
    .local v0, "notificationManager":Landroid/app/NotificationManager;
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const-string v3, "NotificationPublisher.notification"

    if-lt v1, v2, :cond_0

    .line 25
    const-class v1, Landroid/app/Notification;

    invoke-virtual {p2, v3, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Notification;

    goto :goto_0

    .line 28
    :cond_0
    invoke-virtual {p2, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/app/Notification;

    .line 24
    :goto_0
    nop

    .line 30
    .local v1, "notification":Landroid/app/Notification;
    if-nez v1, :cond_1

    return-void

    .line 32
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Landroid/app/Notification;->when:J

    .line 34
    const-string v2, "LocalNotificationId"

    const/high16 v3, -0x80000000

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 35
    .local v2, "id":I
    if-ne v2, v3, :cond_2

    .line 36
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "LN"

    aput-object v5, v3, v4

    invoke-static {v3}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "No valid id supplied"

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/getcapacitor/Logger;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 38
    :cond_2
    new-instance v3, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    invoke-direct {v3, p1}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;-><init>(Landroid/content/Context;)V

    .line 39
    .local v3, "storage":Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotificationAsJSObject(Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v4

    .line 40
    .local v4, "notificationJson":Lcom/getcapacitor/JSObject;
    sget-object v5, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$Companion;

    invoke-virtual {v5, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$Companion;->fireReceived(Lcom/getcapacitor/JSObject;)V

    .line 41
    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 42
    invoke-direct {p0, p1, p2, v2}, Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher;->rescheduleNotificationIfNeeded(Landroid/content/Context;Landroid/content/Intent;I)Z

    .line 48
    return-void
.end method
