.class public final Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;
.super Lcom/getcapacitor/Plugin;
.source "LocalNotificationsPlugin.kt"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "LocalNotifications"
    permissions = {
        .subannotation Lcom/getcapacitor/annotation/Permission;
            alias = "display"
            strings = {
                "android.permission.POST_NOTIFICATIONS"
            }
        .end subannotation
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLocalNotificationsPlugin.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LocalNotificationsPlugin.kt\ncom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,553:1\n1761#2,3:554\n1761#2,3:557\n1761#2,3:560\n774#2:563\n865#2,2:564\n774#2:566\n865#2,2:567\n*S KotlinDebug\n*F\n+ 1 LocalNotificationsPlugin.kt\ncom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin\n*L\n124#1:554,3\n159#1:557,3\n180#1:560,3\n285#1:563\n285#1:564,2\n312#1:566\n312#1:567,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0088\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0015\u0008\u0007\u0018\u0000 S2\u00020\u0001:\u0001SB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016J\u0010\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u0014H\u0014J\u0010\u0010\u0015\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010\u0018\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010\u0019\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0003J\u0010\u0010\u001a\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0003J\u0008\u0010\u001b\u001a\u00020\u001cH\u0002J\u0018\u0010\u001d\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u001e\u001a\u00020\u001cH\u0002J\u0018\u0010\u001f\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010 \u001a\u00020!H\u0003J\u0018\u0010\"\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u001e\u001a\u00020\u001cH\u0002J\u0008\u0010#\u001a\u00020\u001cH\u0002J\u0010\u0010$\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010%\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010&\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010\'\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010(\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010)\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020-H\u0002J\u0010\u0010.\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010/\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J(\u00100\u001a\u00020\u001c2\u0006\u00101\u001a\u0002022\u0008\u00103\u001a\u0004\u0018\u0001042\u000c\u00105\u001a\u0008\u0012\u0004\u0012\u00020706H\u0002J\u0018\u00108\u001a\n\u0012\u0004\u0012\u000207\u0018\u0001092\u0006\u0010:\u001a\u00020;H\u0002J\u001a\u0010<\u001a\u00020\u00112\u0006\u0010=\u001a\u00020;2\u0008\u0010>\u001a\u0004\u0018\u00010?H\u0002J\u0010\u0010@\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010A\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010B\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010C\u001a\u00020\u00112\u0006\u0010D\u001a\u000207H\u0002J\u0010\u0010E\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010F\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010G\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010H\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0017J\u0010\u0010I\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0017J\u0010\u0010J\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010K\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J\u0010\u0010L\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u0017H\u0003J\u0018\u0010M\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010 \u001a\u00020!H\u0003J\u0008\u0010N\u001a\u000204H\u0002J\u0008\u0010O\u001a\u000204H\u0002J\u0017\u0010P\u001a\u00020\u00112\u0008\u0010Q\u001a\u0004\u0018\u00010+H\u0000\u00a2\u0006\u0002\u0008RR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u00020\u0007X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\rX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006T"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;",
        "Lcom/getcapacitor/Plugin;",
        "<init>",
        "()V",
        "manager",
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;",
        "notificationManager",
        "Landroid/app/NotificationManager;",
        "getNotificationManager",
        "()Landroid/app/NotificationManager;",
        "setNotificationManager",
        "(Landroid/app/NotificationManager;)V",
        "notificationStorage",
        "Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;",
        "notificationChannelManager",
        "Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;",
        "load",
        "",
        "handleOnNewIntent",
        "data",
        "Landroid/content/Intent;",
        "schedule",
        "call",
        "Lcom/getcapacitor/PluginCall;",
        "update",
        "scheduleAfterPermission",
        "updateAfterPermission",
        "shouldRequestNotificationPermission",
        "",
        "doSchedule",
        "onlyExisting",
        "exactAlarmScheduleCallback",
        "result",
        "Landroidx/activity/result/ActivityResult;",
        "performScheduleNow",
        "canScheduleExactAlarms",
        "cancel",
        "cancelAll",
        "getPending",
        "registerActionTypes",
        "areEnabled",
        "getDeliveredNotifications",
        "buildDeliveredNotificationJSObject",
        "Lcom/getcapacitor/JSObject;",
        "notif",
        "Landroid/service/notification/StatusBarNotification;",
        "getByIds",
        "getAll",
        "matchesState",
        "n",
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotification;",
        "state",
        "",
        "activeIds",
        "",
        "",
        "parseIds",
        "",
        "idsArray",
        "Lcom/getcapacitor/JSArray;",
        "appendNotifications",
        "target",
        "source",
        "Lorg/json/JSONArray;",
        "removeDeliveredNotifications",
        "removeDeliveredNotificationsById",
        "removeAllDeliveredNotifications",
        "removeFromStorageIfRemovable",
        "id",
        "createChannel",
        "deleteChannel",
        "listChannels",
        "checkPermissions",
        "requestPermissions",
        "changeExactNotificationSetting",
        "checkExactNotificationSetting",
        "permissionsCallback",
        "alarmPermissionsCallback",
        "getNotificationPermissionText",
        "getExactAlarmPermissionText",
        "dispatchReceived",
        "notification",
        "dispatchReceived$capacitor_local_notifications",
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
.field public static final Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$Companion;

.field public static final LOCAL_NOTIFICATIONS:Ljava/lang/String; = "display"

.field private static staticBridge:Lcom/getcapacitor/Bridge;


# instance fields
.field private manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

.field private notificationChannelManager:Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;

.field public notificationManager:Landroid/app/NotificationManager;

.field private notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    .line 29
    return-void
.end method

.method public static final synthetic access$getStaticBridge$cp()Lcom/getcapacitor/Bridge;
    .locals 1

    .line 29
    sget-object v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->staticBridge:Lcom/getcapacitor/Bridge;

    return-object v0
.end method

.method private final alarmPermissionsCallback(Lcom/getcapacitor/PluginCall;Landroidx/activity/result/ActivityResult;)V
    .locals 0
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .param p2, "result"    # Landroidx/activity/result/ActivityResult;
    .annotation runtime Lcom/getcapacitor/annotation/ActivityCallback;
    .end annotation

    .line 512
    invoke-virtual {p0, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->checkExactNotificationSetting(Lcom/getcapacitor/PluginCall;)V

    .line 513
    return-void
.end method

.method private final appendNotifications(Lcom/getcapacitor/JSArray;Lorg/json/JSONArray;)V
    .locals 3
    .param p1, "target"    # Lcom/getcapacitor/JSArray;
    .param p2, "source"    # Lorg/json/JSONArray;

    .line 352
    if-nez p2, :cond_0

    .line 353
    return-void

    .line 355
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_1

    .line 356
    nop

    .line 357
    :try_start_0
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/getcapacitor/JSArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 358
    :catch_0
    move-exception v2

    .line 355
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 361
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method private final buildDeliveredNotificationJSObject(Landroid/service/notification/StatusBarNotification;)Lcom/getcapacitor/JSObject;
    .locals 6
    .param p1, "notif"    # Landroid/service/notification/StatusBarNotification;

    .line 243
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 244
    .local v0, "jsNotif":Lcom/getcapacitor/JSObject;
    const-string v1, "id"

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 245
    const-string v1, "tag"

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 247
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    .line 248
    .local v1, "notification":Landroid/app/Notification;
    if-eqz v1, :cond_2

    .line 249
    iget-object v2, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v3, "android.title"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    const-string v3, "title"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 250
    iget-object v2, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v3, "android.text"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    const-string v3, "body"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 251
    const-string v2, "group"

    invoke-virtual {v1}, Landroid/app/Notification;->getGroup()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 252
    iget v2, v1, Landroid/app/Notification;->flags:I

    and-int/lit16 v2, v2, 0x200

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v3, "groupSummary"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 254
    new-instance v2, Lcom/getcapacitor/JSObject;

    invoke-direct {v2}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 255
    .local v2, "extras":Lcom/getcapacitor/JSObject;
    iget-object v3, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    invoke-virtual {v3}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 257
    .local v4, "key":Ljava/lang/String;
    iget-object v5, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    invoke-virtual {v5, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    goto :goto_1

    .line 259
    .end local v4    # "key":Ljava/lang/String;
    :cond_1
    const-string v3, "data"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 261
    .end local v2    # "extras":Lcom/getcapacitor/JSObject;
    :cond_2
    return-object v0
.end method

.method private final canScheduleExactAlarms()Z
    .locals 3

    .line 191
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    .line 192
    return v2

    .line 194
    :cond_0
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AppCompatActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/app/AlarmManager;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/app/AlarmManager;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 195
    .local v0, "alarmManager":Landroid/app/AlarmManager;
    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :cond_3
    :goto_1
    return v2
.end method

.method private final doSchedule(Lcom/getcapacitor/PluginCall;Z)V
    .locals 8
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .param p2, "onlyExisting"    # Z

    .line 110
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    if-nez v0, :cond_0

    const-string v0, "manager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 111
    sget-object v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->NOTIFICATIONS_DISABLED:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v0, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 112
    return-void

    .line 120
    :cond_1
    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 121
    goto :goto_0

    .line 123
    :cond_2
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;

    invoke-virtual {v1, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;->buildNotificationList(Lcom/getcapacitor/PluginCall;)Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_3

    return-void

    .line 124
    .local v1, "notifications":Ljava/util/List;
    :cond_3
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 554
    .local v3, "$i$f$any":I
    instance-of v4, v2, Ljava/util/Collection;

    if-eqz v4, :cond_4

    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_0

    .line 555
    :cond_4
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .local v6, "it":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    const/4 v7, 0x0

    .line 124
    .local v7, "$i$a$-any-LocalNotificationsPlugin$doSchedule$honorExact$1":I
    invoke-virtual {v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isExactNotification()Z

    move-result v6

    .line 555
    .end local v6    # "it":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v7    # "$i$a$-any-LocalNotificationsPlugin$doSchedule$honorExact$1":I
    if-eqz v6, :cond_5

    const/4 v0, 0x1

    goto :goto_0

    .line 556
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_6
    nop

    .line 120
    .end local v1    # "notifications":Ljava/util/List;
    .end local v2    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$any":I
    :goto_0
    nop

    .line 126
    .local v0, "honorExact":Z
    if-eqz v0, :cond_7

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_7

    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->canScheduleExactAlarms()Z

    move-result v1

    if-nez v1, :cond_7

    .line 127
    nop

    .line 128
    nop

    .line 129
    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 130
    nop

    .line 127
    const-string v2, "exactAlarmScheduleCallback"

    invoke-virtual {p0, p1, v1, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->startActivityForResult(Lcom/getcapacitor/PluginCall;Landroid/content/Intent;Ljava/lang/String;)V

    .line 132
    return-void

    .line 134
    :cond_7
    invoke-direct {p0, p1, p2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->performScheduleNow(Lcom/getcapacitor/PluginCall;Z)V

    .line 135
    return-void
.end method

.method private final exactAlarmScheduleCallback(Lcom/getcapacitor/PluginCall;Landroidx/activity/result/ActivityResult;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .param p2, "result"    # Landroidx/activity/result/ActivityResult;
    .annotation runtime Lcom/getcapacitor/annotation/ActivityCallback;
    .end annotation

    .line 142
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->performScheduleNow(Lcom/getcapacitor/PluginCall;Z)V

    .line 143
    return-void
.end method

.method private final getExactAlarmPermissionText()Ljava/lang/String;
    .locals 3

    .line 519
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const-string v2, "granted"

    if-lt v0, v1, :cond_1

    .line 520
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AppCompatActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.AlarmManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/AlarmManager;

    .line 521
    .local v0, "alarmManager":Landroid/app/AlarmManager;
    invoke-virtual {v0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "denied"

    :goto_0
    return-object v2

    .line 523
    .end local v0    # "alarmManager":Landroid/app/AlarmManager;
    :cond_1
    return-object v2
.end method

.method private final getNotificationPermissionText()Ljava/lang/String;
    .locals 1

    .line 516
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    if-nez v0, :cond_0

    const-string v0, "manager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "granted"

    goto :goto_0

    :cond_1
    const-string v0, "denied"

    :goto_0
    return-object v0
.end method

.method private final matchesState(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/lang/String;Ljava/util/Set;)Z
    .locals 4
    .param p1, "n"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .param p2, "state"    # Ljava/lang/String;
    .param p3, "activeIds"    # Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/capacitorjs/plugins/localnotifications/LocalNotification;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 330
    nop

    .line 331
    const-string v0, "SCHEDULED"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "manager"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-virtual {v1, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->isCurrentlyScheduled(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)Z

    move-result v0

    goto :goto_4

    .line 332
    :cond_1
    const-string v0, "TRIGGERED"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 333
    iget-object v3, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    .line 332
    if-eqz v0, :cond_3

    if-nez v3, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move-object v1, v3

    :goto_1
    invoke-virtual {v1, p1, p3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->isCurrentlyTriggered(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/util/Set;)Z

    move-result v0

    goto :goto_4

    .line 333
    :cond_3
    if-nez v3, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v1

    :cond_4
    invoke-virtual {v3, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->isCurrentlyScheduled(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    if-nez v0, :cond_5

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v1, v0

    :goto_2
    invoke-virtual {v1, p1, p3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->isCurrentlyTriggered(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/util/Set;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_3

    :cond_6
    const/4 v0, 0x0

    goto :goto_4

    :cond_7
    :goto_3
    const/4 v0, 0x1

    .line 330
    :goto_4
    return v0
.end method

.method private final parseIds(Lcom/getcapacitor/JSArray;)Ljava/util/List;
    .locals 4
    .param p1, "idsArray"    # Lcom/getcapacitor/JSArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/getcapacitor/JSArray;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 338
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 339
    .local v0, "ids":Ljava/util/ArrayList;
    nop

    .line 340
    :try_start_0
    invoke-virtual {p1}, Lcom/getcapacitor/JSArray;->toList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 341
    .local v2, "o":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_0

    .line 342
    move-object v3, v2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 348
    .end local v2    # "o":Ljava/lang/Object;
    :cond_1
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    return-object v1

    .line 345
    :catch_0
    move-exception v1

    .line 346
    .local v1, "e":Lorg/json/JSONException;
    const/4 v2, 0x0

    return-object v2
.end method

.method private final performScheduleNow(Lcom/getcapacitor/PluginCall;Z)V
    .locals 12
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .param p2, "onlyExisting"    # Z

    .line 146
    sget-object v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;

    invoke-virtual {v0, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;->buildNotificationList(Lcom/getcapacitor/PluginCall;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 147
    .local v0, "localNotifications":Ljava/util/List;
    :cond_0
    const-string v1, "notificationStorage"

    const/4 v2, 0x0

    if-eqz p2, :cond_2

    .line 148
    iget-object v3, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v3, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_1
    invoke-virtual {v3}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotificationIds()Ljava/util/List;

    move-result-object v3

    .line 149
    .local v3, "savedIds":Ljava/util/List;
    new-instance v4, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 158
    .end local v3    # "savedIds":Ljava/util/List;
    :cond_2
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez p2, :cond_7

    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->canScheduleExactAlarms()Z

    move-result v5

    if-nez v5, :cond_7

    .line 159
    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 557
    .local v6, "$i$f$any":I
    instance-of v7, v5, Ljava/util/Collection;

    if-eqz v7, :cond_3

    move-object v7, v5

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    move v5, v4

    goto :goto_1

    .line 558
    :cond_3
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .local v9, "it":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    const/4 v10, 0x0

    .line 159
    .local v10, "$i$a$-any-LocalNotificationsPlugin$performScheduleNow$2":I
    invoke-virtual {v9}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isExactNotification()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-virtual {v9}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isExactMandatory()Z

    move-result v11

    if-eqz v11, :cond_5

    move v9, v3

    goto :goto_0

    :cond_5
    move v9, v4

    .line 558
    .end local v9    # "it":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v10    # "$i$a$-any-LocalNotificationsPlugin$performScheduleNow$2":I
    :goto_0
    if-eqz v9, :cond_4

    move v5, v3

    goto :goto_1

    .line 559
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_6
    move v5, v4

    .line 159
    .end local v5    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$any":I
    :goto_1
    if-eqz v5, :cond_7

    .line 161
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->EXACT_ALARM_PERMISSION_REQUIRED:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v1, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 162
    return-void

    .line 164
    :cond_7
    iget-object v5, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    if-nez v5, :cond_8

    const-string v5, "manager"

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_8
    invoke-virtual {v5, p1, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->schedule(Lcom/getcapacitor/PluginCall;Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v5

    .line 165
    .local v5, "ids":Lorg/json/JSONArray;
    if-eqz v5, :cond_f

    .line 166
    iget-object v6, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v6, :cond_9

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_9
    move-object v2, v6

    :goto_2
    invoke-virtual {v2, v0}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->appendNotifications(Ljava/util/List;)V

    .line 167
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 168
    .local v1, "result":Lcom/getcapacitor/JSObject;
    new-instance v2, Lcom/getcapacitor/JSArray;

    invoke-direct {v2}, Lcom/getcapacitor/JSArray;-><init>()V

    .line 169
    .local v2, "jsArray":Lcom/getcapacitor/JSArray;
    const/4 v6, 0x0

    .local v6, "i":I
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    :goto_3
    if-ge v6, v7, :cond_a

    .line 170
    nop

    .line 171
    :try_start_0
    new-instance v8, Lcom/getcapacitor/JSObject;

    invoke-direct {v8}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v9, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v10

    invoke-virtual {v8, v9, v10}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/getcapacitor/JSArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 172
    :catch_0
    move-exception v8

    .line 169
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 175
    .end local v6    # "i":I
    :cond_a
    const-string v6, "notifications"

    invoke-virtual {v1, v6, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 180
    if-nez p2, :cond_e

    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->canScheduleExactAlarms()Z

    move-result v6

    if-nez v6, :cond_e

    move-object v6, v0

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 560
    .local v7, "$i$f$any":I
    instance-of v8, v6, Ljava/util/Collection;

    if-eqz v8, :cond_b

    move-object v8, v6

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_b

    move v3, v4

    goto :goto_5

    .line 561
    :cond_b
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .local v10, "it":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    const/4 v11, 0x0

    .line 180
    .local v11, "$i$a$-any-LocalNotificationsPlugin$performScheduleNow$3":I
    invoke-virtual {v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isExactNotification()Z

    move-result v10

    .line 561
    .end local v10    # "it":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v11    # "$i$a$-any-LocalNotificationsPlugin$performScheduleNow$3":I
    if-eqz v10, :cond_c

    goto :goto_5

    .line 562
    .end local v9    # "element$iv":Ljava/lang/Object;
    :cond_d
    move v3, v4

    .line 180
    .end local v6    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$any":I
    :goto_5
    if-eqz v3, :cond_e

    .line 181
    sget-object v3, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->SCHEDULED_INEXACT:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->toJson()Lcom/getcapacitor/JSObject;

    move-result-object v3

    const-string v4, "warning"

    invoke-virtual {v1, v4, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 183
    :cond_e
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 185
    .end local v1    # "result":Lcom/getcapacitor/JSObject;
    .end local v2    # "jsArray":Lcom/getcapacitor/JSArray;
    :cond_f
    return-void
.end method

.method static final performScheduleNow$lambda$1(Ljava/util/List;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)Z
    .locals 2
    .param p0, "$savedIds"    # Ljava/util/List;
    .param p1, "n"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    const-string v0, "n"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 150
    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v0

    .line 151
    .local v0, "id":Ljava/lang/Integer;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    return v1
.end method

.method private final permissionsCallback(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/annotation/PermissionCallback;
    .end annotation

    .line 505
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 506
    .local v0, "permissionsResultJSON":Lcom/getcapacitor/JSObject;
    const-string v1, "display"

    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getNotificationPermissionText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 507
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 508
    return-void
.end method

.method private final removeFromStorageIfRemovable(I)V
    .locals 4
    .param p1, "id"    # I

    .line 440
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    const/4 v1, 0x0

    const-string v2, "notificationStorage"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotification(Ljava/lang/String;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v0

    .line 441
    .local v0, "existing":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    sget-object v3, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;

    invoke-virtual {v3, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;->isSafeToForget(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 442
    iget-object v3, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v3, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->deleteNotification(Ljava/lang/String;)V

    .line 444
    :cond_2
    return-void
.end method

.method private final scheduleAfterPermission(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/annotation/PermissionCallback;
    .end annotation

    .line 88
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->doSchedule(Lcom/getcapacitor/PluginCall;Z)V

    .line 89
    return-void
.end method

.method private final shouldRequestNotificationPermission()Z
    .locals 2

    .line 102
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    const-string v0, "display"

    invoke-virtual {p0, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getPermissionState(Ljava/lang/String;)Lcom/getcapacitor/PermissionState;

    move-result-object v0

    sget-object v1, Lcom/getcapacitor/PermissionState;->GRANTED:Lcom/getcapacitor/PermissionState;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final updateAfterPermission(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/annotation/PermissionCallback;
    .end annotation

    .line 93
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->doSchedule(Lcom/getcapacitor/PluginCall;Z)V

    .line 94
    return-void
.end method


# virtual methods
.method public final areEnabled(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 226
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 227
    .local v0, "data":Lcom/getcapacitor/JSObject;
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    if-nez v1, :cond_0

    const-string v1, "manager"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    invoke-virtual {v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->areNotificationsEnabled()Z

    move-result v1

    const-string v2, "value"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 228
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 229
    return-void
.end method

.method public final cancel(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 200
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    if-nez v0, :cond_0

    const-string v0, "manager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->cancel(Lcom/getcapacitor/PluginCall;)V

    .line 201
    return-void
.end method

.method public final cancelAll(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 205
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    if-nez v0, :cond_0

    const-string v0, "manager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->cancelAll()V

    .line 206
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 207
    return-void
.end method

.method public final changeExactNotificationSetting(Lcom/getcapacitor/PluginCall;)V
    .locals 4
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 485
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 486
    nop

    .line 487
    nop

    .line 488
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 489
    nop

    .line 486
    const-string v1, "alarmPermissionsCallback"

    invoke-virtual {p0, p1, v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->startActivityForResult(Lcom/getcapacitor/PluginCall;Landroid/content/Intent;Ljava/lang/String;)V

    goto :goto_0

    .line 492
    :cond_0
    invoke-virtual {p0, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->checkExactNotificationSetting(Lcom/getcapacitor/PluginCall;)V

    .line 494
    :goto_0
    return-void
.end method

.method public final checkExactNotificationSetting(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 498
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 499
    .local v0, "permissionsResultJSON":Lcom/getcapacitor/JSObject;
    const-string v1, "exact_alarm"

    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getExactAlarmPermissionText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 500
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 501
    return-void
.end method

.method public checkPermissions(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 463
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    .line 464
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 465
    .local v0, "permissionsResultJSON":Lcom/getcapacitor/JSObject;
    const-string v1, "display"

    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getNotificationPermissionText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 466
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .end local v0    # "permissionsResultJSON":Lcom/getcapacitor/JSObject;
    goto :goto_0

    .line 468
    :cond_0
    invoke-super {p0, p1}, Lcom/getcapacitor/Plugin;->checkPermissions(Lcom/getcapacitor/PluginCall;)V

    .line 470
    :goto_0
    return-void
.end method

.method public final createChannel(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 448
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationChannelManager:Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;

    if-nez v0, :cond_0

    const-string v0, "notificationChannelManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;->createChannel(Lcom/getcapacitor/PluginCall;)V

    .line 449
    return-void
.end method

.method public final deleteChannel(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 453
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationChannelManager:Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;

    if-nez v0, :cond_0

    const-string v0, "notificationChannelManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;->deleteChannel(Lcom/getcapacitor/PluginCall;)V

    .line 454
    return-void
.end method

.method public final dispatchReceived$capacitor_local_notifications(Lcom/getcapacitor/JSObject;)V
    .locals 2
    .param p1, "notification"    # Lcom/getcapacitor/JSObject;

    .line 531
    const-string v0, "localNotificationReceived"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    .line 532
    return-void
.end method

.method public final getAll(Lcom/getcapacitor/PluginCall;)V
    .locals 14
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "notifications"

    const-string v1, "call"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 307
    const-string v1, "state"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 308
    .local v1, "state":Ljava/lang/String;
    new-instance v2, Lcom/getcapacitor/JSArray;

    invoke-direct {v2}, Lcom/getcapacitor/JSArray;-><init>()V

    .line 310
    .local v2, "notifications":Lcom/getcapacitor/JSArray;
    nop

    .line 311
    :try_start_0
    iget-object v3, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    const-string v3, "manager"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v4

    :cond_0
    invoke-virtual {v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->currentlyVisibleIds()Ljava/util/Set;

    move-result-object v3

    .line 312
    .local v3, "activeIds":Ljava/util/Set;
    iget-object v5, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v5, :cond_1

    const-string v5, "notificationStorage"

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v4, v5

    :goto_0
    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotifications()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 566
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 567
    .local v8, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .local v11, "it":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    const/4 v12, 0x0

    .line 312
    .local v12, "$i$a$-filter-LocalNotificationsPlugin$getAll$filtered$1":I
    invoke-direct {p0, v11, v1, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->matchesState(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/lang/String;Ljava/util/Set;)Z

    move-result v13

    .line 567
    .end local v11    # "it":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v12    # "$i$a$-filter-LocalNotificationsPlugin$getAll$filtered$1":I
    if-eqz v13, :cond_2

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 568
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    check-cast v6, Ljava/util/List;

    .line 566
    nop

    .line 312
    .end local v4    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filter":I
    nop

    .line 313
    .local v6, "filtered":Ljava/util/List;
    sget-object v4, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;

    invoke-virtual {v4, v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;->buildLocalNotificationPendingList(Ljava/util/List;)Lcom/getcapacitor/JSObject;

    move-result-object v4

    .line 314
    .local v4, "result":Lcom/getcapacitor/JSObject;
    invoke-virtual {v4, v0}, Lcom/getcapacitor/JSObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-direct {p0, v2, v5}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->appendNotifications(Lcom/getcapacitor/JSArray;Lorg/json/JSONArray;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 320
    .end local v3    # "activeIds":Ljava/util/Set;
    .end local v4    # "result":Lcom/getcapacitor/JSObject;
    .end local v6    # "filtered":Ljava/util/List;
    new-instance v3, Lcom/getcapacitor/JSObject;

    invoke-direct {v3}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 321
    .local v3, "result":Lcom/getcapacitor/JSObject;
    invoke-virtual {v3, v0, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 322
    invoke-virtual {p1, v3}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 323
    return-void

    .line 315
    .end local v3    # "result":Lcom/getcapacitor/JSObject;
    :catch_0
    move-exception v0

    .line 316
    .local v0, "e":Lorg/json/JSONException;
    sget-object v3, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_NOTIFICATION_FORMAT:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    move-object v4, v0

    check-cast v4, Ljava/lang/Exception;

    invoke-virtual {v3, p1, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V

    .line 317
    return-void
.end method

.method public final getByIds(Lcom/getcapacitor/PluginCall;)V
    .locals 19
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "notifications"

    const-string v3, "call"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 271
    const-string v3, "ids"

    invoke-virtual {v2, v3}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v3

    .line 272
    .local v3, "idsArray":Lcom/getcapacitor/JSArray;
    if-nez v3, :cond_0

    .line 273
    sget-object v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->MISSING_IDS:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v0, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 274
    return-void

    .line 276
    :cond_0
    invoke-direct {v1, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->parseIds(Lcom/getcapacitor/JSArray;)Ljava/util/List;

    move-result-object v4

    .line 277
    .local v4, "ids":Ljava/util/List;
    if-nez v4, :cond_1

    .line 278
    sget-object v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->MISSING_IDS:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v0, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 279
    return-void

    .line 282
    :cond_1
    new-instance v5, Lcom/getcapacitor/JSArray;

    invoke-direct {v5}, Lcom/getcapacitor/JSArray;-><init>()V

    .line 283
    .local v5, "notifications":Lcom/getcapacitor/JSArray;
    nop

    .line 284
    :try_start_0
    iget-object v6, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v6, :cond_2

    :try_start_1
    const-string v6, "manager"

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v6, 0x0

    goto :goto_0

    .line 291
    :catch_0
    move-exception v0

    move-object/from16 v18, v3

    goto/16 :goto_4

    .line 284
    :cond_2
    :goto_0
    :try_start_2
    invoke-virtual {v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->currentlyVisibleIds()Ljava/util/Set;

    move-result-object v6

    .line 285
    .local v6, "activeIds":Ljava/util/Set;
    iget-object v8, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    if-nez v8, :cond_3

    :try_start_3
    const-string v8, "notificationStorage"

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    const/4 v8, 0x0

    :cond_3
    :try_start_4
    invoke-virtual {v8}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotifications()Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 563
    .local v9, "$i$f$filter":I
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v8

    .local v11, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 564
    .local v12, "$i$f$filterTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .local v15, "n":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    const/16 v16, 0x0

    .line 286
    .local v16, "$i$a$-filter-LocalNotificationsPlugin$getByIds$matched$1":I
    invoke-virtual {v15}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v17

    move-object/from16 v18, v17

    .line 287
    .local v18, "nid":Ljava/lang/Integer;
    if-eqz v18, :cond_5

    move-object/from16 v7, v18

    .end local v18    # "nid":Ljava/lang/Integer;
    .local v7, "nid":Ljava/lang/Integer;
    invoke-interface {v4, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v18
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2

    if-eqz v18, :cond_4

    move-object/from16 v18, v3

    const/4 v3, 0x0

    .end local v3    # "idsArray":Lcom/getcapacitor/JSArray;
    .local v18, "idsArray":Lcom/getcapacitor/JSArray;
    :try_start_5
    invoke-direct {v1, v15, v3, v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->matchesState(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/lang/String;Ljava/util/Set;)Z

    move-result v17

    if-eqz v17, :cond_6

    const/16 v17, 0x1

    goto :goto_3

    .end local v18    # "idsArray":Lcom/getcapacitor/JSArray;
    .restart local v3    # "idsArray":Lcom/getcapacitor/JSArray;
    :cond_4
    move-object/from16 v18, v3

    const/4 v3, 0x0

    .end local v3    # "idsArray":Lcom/getcapacitor/JSArray;
    .restart local v18    # "idsArray":Lcom/getcapacitor/JSArray;
    goto :goto_2

    .end local v7    # "nid":Ljava/lang/Integer;
    .restart local v3    # "idsArray":Lcom/getcapacitor/JSArray;
    .local v18, "nid":Ljava/lang/Integer;
    :cond_5
    move-object/from16 v7, v18

    move-object/from16 v18, v3

    const/4 v3, 0x0

    .end local v3    # "idsArray":Lcom/getcapacitor/JSArray;
    .restart local v7    # "nid":Ljava/lang/Integer;
    .local v18, "idsArray":Lcom/getcapacitor/JSArray;
    :cond_6
    :goto_2
    const/16 v17, 0x0

    .line 564
    .end local v7    # "nid":Ljava/lang/Integer;
    .end local v15    # "n":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v16    # "$i$a$-filter-LocalNotificationsPlugin$getByIds$matched$1":I
    :goto_3
    if-eqz v17, :cond_7

    invoke-interface {v10, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_7
    move-object/from16 v3, v18

    goto :goto_1

    .line 565
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    .end local v18    # "idsArray":Lcom/getcapacitor/JSArray;
    .restart local v3    # "idsArray":Lcom/getcapacitor/JSArray;
    :cond_8
    move-object/from16 v18, v3

    .end local v3    # "idsArray":Lcom/getcapacitor/JSArray;
    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$filterTo":I
    .restart local v18    # "idsArray":Lcom/getcapacitor/JSArray;
    move-object v3, v10

    check-cast v3, Ljava/util/List;

    .line 563
    nop

    .line 285
    .end local v8    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filter":I
    nop

    .line 289
    .local v3, "matched":Ljava/util/List;
    sget-object v7, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;

    invoke-virtual {v7, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;->buildLocalNotificationPendingList(Ljava/util/List;)Lcom/getcapacitor/JSObject;

    move-result-object v7

    .line 290
    .local v7, "matchedResult":Lcom/getcapacitor/JSObject;
    invoke-virtual {v7, v0}, Lcom/getcapacitor/JSObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-direct {v1, v5, v8}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->appendNotifications(Lcom/getcapacitor/JSArray;Lorg/json/JSONArray;)V
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_1

    .line 296
    .end local v3    # "matched":Ljava/util/List;
    .end local v6    # "activeIds":Ljava/util/Set;
    .end local v7    # "matchedResult":Lcom/getcapacitor/JSObject;
    new-instance v3, Lcom/getcapacitor/JSObject;

    invoke-direct {v3}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 297
    .local v3, "result":Lcom/getcapacitor/JSObject;
    invoke-virtual {v3, v0, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 298
    invoke-virtual {v2, v3}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 299
    return-void

    .line 291
    .end local v3    # "result":Lcom/getcapacitor/JSObject;
    :catch_1
    move-exception v0

    goto :goto_4

    .end local v18    # "idsArray":Lcom/getcapacitor/JSArray;
    .local v3, "idsArray":Lcom/getcapacitor/JSArray;
    :catch_2
    move-exception v0

    move-object/from16 v18, v3

    .line 292
    .end local v3    # "idsArray":Lcom/getcapacitor/JSArray;
    .local v0, "e":Lorg/json/JSONException;
    .restart local v18    # "idsArray":Lcom/getcapacitor/JSArray;
    :goto_4
    sget-object v3, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_NOTIFICATION_FORMAT:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    move-object v6, v0

    check-cast v6, Ljava/lang/Exception;

    invoke-virtual {v3, v2, v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V

    .line 293
    return-void
.end method

.method public final getDeliveredNotifications(Lcom/getcapacitor/PluginCall;)V
    .locals 4
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    new-instance v0, Lcom/getcapacitor/JSArray;

    invoke-direct {v0}, Lcom/getcapacitor/JSArray;-><init>()V

    .line 234
    .local v0, "notifications":Lcom/getcapacitor/JSArray;
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getNotificationManager()Landroid/app/NotificationManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/ArrayIteratorKt;->iterator([Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/StatusBarNotification;

    .line 235
    .local v2, "notif":Landroid/service/notification/StatusBarNotification;
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->buildDeliveredNotificationJSObject(Landroid/service/notification/StatusBarNotification;)Lcom/getcapacitor/JSObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/getcapacitor/JSArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 237
    .end local v2    # "notif":Landroid/service/notification/StatusBarNotification;
    :cond_0
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 238
    .local v1, "result":Lcom/getcapacitor/JSObject;
    const-string v2, "notifications"

    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 239
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 240
    return-void
.end method

.method public final getNotificationManager()Landroid/app/NotificationManager;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "notificationManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getPending(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v0, :cond_0

    const-string v0, "notificationStorage"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotifications()Ljava/util/List;

    move-result-object v0

    .line 212
    .local v0, "notifications":Ljava/util/List;
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;

    invoke-virtual {v1, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;->buildLocalNotificationPendingList(Ljava/util/List;)Lcom/getcapacitor/JSObject;

    move-result-object v1

    .line 213
    .local v1, "result":Lcom/getcapacitor/JSObject;
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 214
    return-void
.end method

.method protected handleOnNewIntent(Landroid/content/Intent;)V
    .locals 3
    .param p1, "data"    # Landroid/content/Intent;

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    invoke-super {p0, p1}, Lcom/getcapacitor/Plugin;->handleOnNewIntent(Landroid/content/Intent;)V

    .line 55
    const-string v0, "android.intent.action.MAIN"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 56
    return-void

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const-string v0, "manager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v2, :cond_2

    const-string v2, "notificationStorage"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, p1, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->handleNotificationActionPerformed(Landroid/content/Intent;Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    .line 59
    .local v0, "dataJson":Lcom/getcapacitor/JSObject;
    if-eqz v0, :cond_3

    .line 60
    const-string v1, "localNotificationActionPerformed"

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    .line 62
    :cond_3
    return-void
.end method

.method public final listChannels(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 458
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationChannelManager:Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;

    if-nez v0, :cond_0

    const-string v0, "notificationChannelManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;->listChannels(Lcom/getcapacitor/PluginCall;)V

    .line 459
    return-void
.end method

.method public load()V
    .locals 9

    .line 43
    invoke-super {p0}, Lcom/getcapacitor/Plugin;->load()V

    .line 44
    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    .line 45
    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    const-string v3, "notificationStorage"

    const/4 v4, 0x0

    if-nez v1, :cond_0

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v4

    :cond_0
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v5

    check-cast v5, Landroid/app/Activity;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v7}, Lcom/getcapacitor/Bridge;->getConfig()Lcom/getcapacitor/CapConfig;

    move-result-object v7

    const-string v8, "getConfig(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1, v5, v6, v7}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;-><init>(Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Landroid/app/Activity;Landroid/content/Context;Lcom/getcapacitor/CapConfig;)V

    iput-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    .line 46
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    const-string v1, "manager"

    if-nez v0, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v4

    :cond_1
    invoke-virtual {v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->createNotificationChannel()V

    .line 47
    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v5

    const-string v6, "getActivity(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/content/Context;

    invoke-direct {v0, v5}, Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationChannelManager:Lcom/capacitorjs/plugins/localnotifications/NotificationChannelManager;

    .line 48
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    const-string v5, "notification"

    invoke-virtual {v0, v5}, Landroidx/appcompat/app/AppCompatActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v5, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->setNotificationManager(Landroid/app/NotificationManager;)V

    .line 49
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->bridge:Lcom/getcapacitor/Bridge;

    sput-object v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->staticBridge:Lcom/getcapacitor/Bridge;

    .line 50
    sget-object v0, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->INSTANCE:Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v2, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v4

    :cond_2
    iget-object v3, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->manager:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    if-nez v3, :cond_3

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v4, v3

    :goto_0
    invoke-virtual {v0, v5, v2, v4}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->run(Landroid/content/Context;Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;)V

    .line 51
    return-void
.end method

.method public final registerActionTypes(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 218
    const-string v0, "types"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    .line 219
    .local v0, "types":Lcom/getcapacitor/JSArray;
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/NotificationAction;->Companion:Lcom/capacitorjs/plugins/localnotifications/NotificationAction$Companion;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/capacitorjs/plugins/localnotifications/NotificationAction$Companion;->buildTypes(Lcom/getcapacitor/JSArray;)Ljava/util/Map;

    move-result-object v1

    .line 220
    .local v1, "typesArray":Ljava/util/Map;
    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v2, :cond_0

    const-string v2, "notificationStorage"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_0
    invoke-virtual {v2, v1}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->writeActionGroup(Ljava/util/Map;)V

    .line 221
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 222
    return-void
.end method

.method public final removeAllDeliveredNotifications(Lcom/getcapacitor/PluginCall;)V
    .locals 6
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 418
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getNotificationManager()Landroid/app/NotificationManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/NotificationManager;->cancelAll()V

    .line 424
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    const/4 v1, 0x0

    const-string v2, "notificationStorage"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotificationIds()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 425
    .local v3, "idStr":Ljava/lang/String;
    iget-object v4, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v4, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v1

    :cond_2
    invoke-virtual {v4, v3}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotification(Ljava/lang/String;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v4

    .line 426
    .local v4, "existing":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    sget-object v5, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;

    invoke-virtual {v5, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;->isSafeToForget(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 427
    iget-object v5, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationStorage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    if-nez v5, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v1

    :cond_3
    invoke-virtual {v5, v3}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->deleteNotification(Ljava/lang/String;)V

    .end local v3    # "idStr":Ljava/lang/String;
    .end local v4    # "existing":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    goto :goto_0

    .line 430
    :cond_4
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 431
    return-void
.end method

.method public final removeDeliveredNotifications(Lcom/getcapacitor/PluginCall;)V
    .locals 7
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 365
    const-string v0, "notifications"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    .line 366
    .local v0, "notifications":Lcom/getcapacitor/JSArray;
    if-nez v0, :cond_0

    .line 367
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_REMOVE_LIST:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v1, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 368
    return-void

    .line 371
    :cond_0
    nop

    .line 372
    :try_start_0
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->toList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 373
    .local v2, "o":Ljava/lang/Object;
    instance-of v3, v2, Lorg/json/JSONObject;

    if-eqz v3, :cond_3

    .line 374
    move-object v3, v2

    check-cast v3, Lorg/json/JSONObject;

    invoke-static {v3}, Lcom/getcapacitor/JSObject;->fromJSONObject(Lorg/json/JSONObject;)Lcom/getcapacitor/JSObject;

    move-result-object v3

    .line 375
    .local v3, "notif":Lcom/getcapacitor/JSObject;
    const-string v4, "tag"

    invoke-virtual {v3, v4}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 376
    .local v4, "tag":Ljava/lang/String;
    const-string v5, "id"

    invoke-virtual {v3, v5}, Lcom/getcapacitor/JSObject;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 377
    .local v5, "id":I
    if-nez v4, :cond_2

    .line 378
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getNotificationManager()Landroid/app/NotificationManager;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/app/NotificationManager;->cancel(I)V

    goto :goto_1

    .line 380
    :cond_2
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getNotificationManager()Landroid/app/NotificationManager;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    .line 382
    :goto_1
    invoke-direct {p0, v5}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->removeFromStorageIfRemovable(I)V

    .end local v3    # "notif":Lcom/getcapacitor/JSObject;
    .end local v4    # "tag":Ljava/lang/String;
    .end local v5    # "id":I
    goto :goto_0

    .line 384
    :cond_3
    sget-object v3, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_REMOVE_LIST:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v3, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v2    # "o":Ljava/lang/Object;
    goto :goto_0

    .line 387
    :catch_0
    move-exception v1

    .line 388
    .local v1, "e":Lorg/json/JSONException;
    sget-object v2, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_REMOVE_LIST:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    move-object v3, v1

    check-cast v3, Ljava/lang/Exception;

    invoke-virtual {v2, p1, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V

    .line 391
    .end local v1    # "e":Lorg/json/JSONException;
    :cond_4
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 392
    return-void
.end method

.method public final removeDeliveredNotificationsById(Lcom/getcapacitor/PluginCall;)V
    .locals 5
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 399
    const-string v0, "ids"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    .line 400
    .local v0, "idsArray":Lcom/getcapacitor/JSArray;
    if-nez v0, :cond_0

    .line 401
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->MISSING_IDS:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v1, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 402
    return-void

    .line 404
    :cond_0
    invoke-direct {p0, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->parseIds(Lcom/getcapacitor/JSArray;)Ljava/util/List;

    move-result-object v1

    .line 405
    .local v1, "ids":Ljava/util/List;
    if-nez v1, :cond_1

    .line 406
    sget-object v2, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->MISSING_IDS:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v2, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 407
    return-void

    .line 409
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 410
    .local v3, "id":I
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getNotificationManager()Landroid/app/NotificationManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/NotificationManager;->cancel(I)V

    .line 411
    invoke-direct {p0, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->removeFromStorageIfRemovable(I)V

    .end local v3    # "id":I
    goto :goto_0

    .line 413
    :cond_2
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 414
    return-void
.end method

.method public requestPermissions(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 474
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const-string v2, "display"

    if-lt v0, v1, :cond_1

    invoke-virtual {p0, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getPermissionState(Ljava/lang/String;)Lcom/getcapacitor/PermissionState;

    move-result-object v0

    sget-object v1, Lcom/getcapacitor/PermissionState;->GRANTED:Lcom/getcapacitor/PermissionState;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 479
    :cond_0
    const-string v0, "permissionsCallback"

    invoke-virtual {p0, v2, p1, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->requestPermissionForAlias(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    goto :goto_1

    .line 475
    :cond_1
    :goto_0
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 476
    .local v0, "permissionsResultJSON":Lcom/getcapacitor/JSObject;
    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->getNotificationPermissionText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 477
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 481
    .end local v0    # "permissionsResultJSON":Lcom/getcapacitor/JSObject;
    :goto_1
    return-void
.end method

.method public final schedule(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->shouldRequestNotificationPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    const-string v0, "display"

    const-string v1, "scheduleAfterPermission"

    invoke-virtual {p0, v0, p1, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->requestPermissionForAlias(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    goto :goto_0

    .line 69
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->doSchedule(Lcom/getcapacitor/PluginCall;Z)V

    .line 71
    :goto_0
    return-void
.end method

.method public final setNotificationManager(Landroid/app/NotificationManager;)V
    .locals 1
    .param p1, "<set-?>"    # Landroid/app/NotificationManager;

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    iput-object p1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->notificationManager:Landroid/app/NotificationManager;

    return-void
.end method

.method public final update(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->shouldRequestNotificationPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 80
    const-string v0, "display"

    const-string v1, "updateAfterPermission"

    invoke-virtual {p0, v0, p1, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->requestPermissionForAlias(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    goto :goto_0

    .line 82
    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->doSchedule(Lcom/getcapacitor/PluginCall;Z)V

    .line 84
    :goto_0
    return-void
.end method
