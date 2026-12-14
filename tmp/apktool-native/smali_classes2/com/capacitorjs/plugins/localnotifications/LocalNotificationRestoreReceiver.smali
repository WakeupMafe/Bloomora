.class public final Lcom/capacitorjs/plugins/localnotifications/LocalNotificationRestoreReceiver;
.super Landroid/content/BroadcastReceiver;
.source "LocalNotificationRestoreReceiver.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotificationRestoreReceiver;",
        "Landroid/content/BroadcastReceiver;",
        "<init>",
        "()V",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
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


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    move-object/from16 v0, p1

    const-string v1, "context"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "intent"

    move-object/from16 v2, p2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    .line 14
    .local v1, "um":Landroid/os/UserManager;
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_1

    .line 16
    :cond_0
    new-instance v3, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    invoke-direct {v3, v0}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;-><init>(Landroid/content/Context;)V

    .line 17
    .local v3, "storage":Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;
    invoke-virtual {v3}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotificationIds()Ljava/util/List;

    move-result-object v4

    .line 19
    .local v4, "ids":Ljava/util/List;
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 20
    .local v5, "notifications":Ljava/util/ArrayList;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .local v6, "updatedNotifications":Ljava/util/ArrayList;
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 22
    .local v8, "id":Ljava/lang/String;
    invoke-virtual {v3, v8}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotification(Ljava/lang/String;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v9

    if-nez v9, :cond_1

    goto :goto_0

    .line 24
    .local v9, "notification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    :cond_1
    invoke-virtual {v9}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSchedule()Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;

    move-result-object v10

    .line 25
    .local v10, "schedule":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;
    if-eqz v10, :cond_5

    .line 26
    invoke-virtual {v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->isPerpetual()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-virtual {v9}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getCancelled()Z

    move-result v11

    if-eqz v11, :cond_2

    .line 32
    invoke-virtual {v3, v8}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->deleteNotification(Ljava/lang/String;)V

    .line 33
    goto :goto_0

    .line 38
    :cond_2
    invoke-virtual {v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->isPerpetual()Z

    move-result v11

    if-nez v11, :cond_4

    invoke-virtual {v9}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isTriggered()Z

    move-result v11

    if-eqz v11, :cond_4

    .line 39
    invoke-virtual {v9}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getCancelled()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-virtual {v3, v8}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->deleteNotification(Ljava/lang/String;)V

    .line 40
    :cond_3
    goto :goto_0

    .line 42
    :cond_4
    invoke-virtual {v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getAt()Ljava/util/Date;

    move-result-object v11

    .line 43
    .local v11, "at":Ljava/util/Date;
    if-eqz v11, :cond_5

    new-instance v12, Ljava/util/Date;

    invoke-direct {v12}, Ljava/util/Date;-><init>()V

    invoke-virtual {v11, v12}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 45
    new-instance v12, Ljava/util/Date;

    invoke-direct {v12}, Ljava/util/Date;-><init>()V

    invoke-virtual {v12}, Ljava/util/Date;->getTime()J

    move-result-wide v12

    const-wide/16 v14, 0x3a98

    add-long/2addr v12, v14

    .line 46
    .local v12, "newDateTime":J
    new-instance v14, Ljava/util/Date;

    invoke-direct {v14, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v10, v14}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->setAt(Ljava/util/Date;)V

    .line 47
    invoke-virtual {v9, v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setSchedule(Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;)V

    .line 48
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    .end local v11    # "at":Ljava/util/Date;
    .end local v12    # "newDateTime":J
    :cond_5
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .end local v9    # "notification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v10    # "schedule":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;
    goto :goto_0

    .line 55
    .end local v8    # "id":Ljava/lang/String;
    :cond_6
    move-object v7, v6

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_7

    .line 56
    move-object v7, v6

    check-cast v7, Ljava/util/List;

    invoke-virtual {v3, v7}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->appendNotifications(Ljava/util/List;)V

    .line 59
    :cond_7
    invoke-static {v0}, Lcom/getcapacitor/CapConfig;->loadDefault(Landroid/content/Context;)Lcom/getcapacitor/CapConfig;

    move-result-object v7

    .line 60
    .local v7, "config":Lcom/getcapacitor/CapConfig;
    new-instance v8, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v9, 0x0

    invoke-direct {v8, v3, v9, v0, v7}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;-><init>(Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Landroid/app/Activity;Landroid/content/Context;Lcom/getcapacitor/CapConfig;)V

    .line 61
    .local v8, "localNotificationManager":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;
    move-object v10, v5

    check-cast v10, Ljava/util/List;

    invoke-virtual {v8, v9, v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->schedule(Lcom/getcapacitor/PluginCall;Ljava/util/List;)Lorg/json/JSONArray;

    .line 62
    return-void

    .line 14
    .end local v3    # "storage":Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;
    .end local v4    # "ids":Ljava/util/List;
    .end local v5    # "notifications":Ljava/util/ArrayList;
    .end local v6    # "updatedNotifications":Ljava/util/ArrayList;
    .end local v7    # "config":Lcom/getcapacitor/CapConfig;
    .end local v8    # "localNotificationManager":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;
    :cond_8
    :goto_1
    return-void
.end method
