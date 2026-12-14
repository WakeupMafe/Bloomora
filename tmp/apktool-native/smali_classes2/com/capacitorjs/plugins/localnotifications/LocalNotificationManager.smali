.class public final Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;
.super Ljava/lang/Object;
.source "LocalNotificationManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLocalNotificationManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LocalNotificationManager.kt\ncom/capacitorjs/plugins/localnotifications/LocalNotificationManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,528:1\n1#2:529\n11228#3:530\n11563#3,3:531\n*S KotlinDebug\n*F\n+ 1 LocalNotificationManager.kt\ncom/capacitorjs/plugins/localnotifications/LocalNotificationManager\n*L\n439#1:530\n439#1:531,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a8\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\"\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 E2\u00020\u0001:\u0001EB)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u0018\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0003J\u0006\u0010\u0013\u001a\u00020\u0014J\u0012\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0017\u001a\u00020\u0018H\u0002J \u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001c2\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u001eJ\"\u0010\u001f\u001a\u00020\u00142\u0006\u0010 \u001a\u00020!2\u0006\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0002J\u0018\u0010\"\u001a\u00020\u00142\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010#\u001a\u00020$H\u0002J\u001a\u0010%\u001a\u00020\u00112\u0006\u0010\u0017\u001a\u00020\u00182\u0008\u0010&\u001a\u0004\u0018\u00010\u0016H\u0002J\u0018\u0010\'\u001a\u00020\u00142\u0006\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020\u0018H\u0002J(\u0010+\u001a\u00020\u00142\u0006\u0010,\u001a\u00020-2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010.\u001a\u00020/2\u0006\u00100\u001a\u000201H\u0002J\u0010\u00102\u001a\u0002032\u0006\u0010,\u001a\u00020-H\u0002J\u000e\u00104\u001a\u00020\u00142\u0006\u0010\u001b\u001a\u00020\u001cJ\u0006\u00105\u001a\u00020\u0014J\u0010\u00106\u001a\u00020\u00142\u0006\u00107\u001a\u000208H\u0002J\u0010\u00109\u001a\u00020\u00142\u0006\u00107\u001a\u000208H\u0002J\u000c\u0010:\u001a\u0008\u0012\u0004\u0012\u0002080;J\u000e\u0010<\u001a\u0002032\u0006\u0010=\u001a\u00020\u0018J\u001c\u0010>\u001a\u0002032\u0006\u0010=\u001a\u00020\u00182\u000c\u0010?\u001a\u0008\u0012\u0004\u0012\u0002080;J\u0006\u0010@\u001a\u000203J\u0010\u0010A\u001a\u0004\u0018\u00010B2\u0006\u0010\u0006\u001a\u00020\u0007J\u0010\u0010C\u001a\u0002082\u0006\u0010\u0006\u001a\u00020\u0007H\u0002J\u0010\u0010D\u001a\u0002082\u0006\u0010\u0006\u001a\u00020\u0007H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006F"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;",
        "",
        "storage",
        "Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;",
        "activity",
        "Landroid/app/Activity;",
        "context",
        "Landroid/content/Context;",
        "capConfig",
        "Lcom/getcapacitor/CapConfig;",
        "<init>",
        "(Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Landroid/app/Activity;Landroid/content/Context;Lcom/getcapacitor/CapConfig;)V",
        "config",
        "Lcom/getcapacitor/PluginConfig;",
        "handleNotificationActionPerformed",
        "Lcom/getcapacitor/JSObject;",
        "data",
        "Landroid/content/Intent;",
        "notificationStorage",
        "createNotificationChannel",
        "",
        "soundChannelId",
        "",
        "localNotification",
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotification;",
        "schedule",
        "Lorg/json/JSONArray;",
        "call",
        "Lcom/getcapacitor/PluginCall;",
        "localNotifications",
        "",
        "buildNotification",
        "notificationManager",
        "Landroidx/core/app/NotificationManagerCompat;",
        "createActionIntents",
        "mBuilder",
        "Landroidx/core/app/NotificationCompat$Builder;",
        "buildIntent",
        "action",
        "triggerScheduledNotification",
        "notification",
        "Landroid/app/Notification;",
        "request",
        "setExactIfPossible",
        "alarmManager",
        "Landroid/app/AlarmManager;",
        "trigger",
        "",
        "pendingIntent",
        "Landroid/app/PendingIntent;",
        "canScheduleExactAlarms",
        "",
        "cancel",
        "cancelAll",
        "cancelTimerForNotification",
        "notificationId",
        "",
        "dismissVisibleNotification",
        "currentlyVisibleIds",
        "",
        "isCurrentlyScheduled",
        "n",
        "isCurrentlyTriggered",
        "activeIds",
        "areNotificationsEnabled",
        "getDefaultSoundUrl",
        "Landroid/net/Uri;",
        "getDefaultSound",
        "getDefaultSmallIcon",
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
.field public static final ACTION_INTENT_KEY:Ljava/lang/String; = "LocalNotificationUserAction"

.field public static final Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;

.field public static final DEFAULT_NOTIFICATION_CHANNEL_ID:Ljava/lang/String; = "default"

.field private static final DEFAULT_PRESS_ACTION:Ljava/lang/String; = "tap"

.field public static final NOTIFICATION_INTENT_KEY:Ljava/lang/String; = "LocalNotificationId"

.field public static final NOTIFICATION_OBJ_INTENT_KEY:Ljava/lang/String; = "LocalNotficationObject"

.field public static final REMOTE_INPUT_KEY:Ljava/lang/String; = "LocalNotificationRemoteInput"

.field private static defaultSmallIconID:I

.field private static defaultSoundID:I


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final config:Lcom/getcapacitor/PluginConfig;

.field private final context:Landroid/content/Context;

.field private final storage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Landroid/app/Activity;Landroid/content/Context;Lcom/getcapacitor/CapConfig;)V
    .locals 2
    .param p1, "storage"    # Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "capConfig"    # Lcom/getcapacitor/CapConfig;

    const-string v0, "storage"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "capConfig"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->storage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    .line 36
    iput-object p2, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->activity:Landroid/app/Activity;

    .line 37
    iput-object p3, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    .line 41
    const-string v0, "LocalNotifications"

    invoke-virtual {p4, v0}, Lcom/getcapacitor/CapConfig;->getPluginConfiguration(Ljava/lang/String;)Lcom/getcapacitor/PluginConfig;

    move-result-object v0

    const-string v1, "getPluginConfiguration(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->config:Lcom/getcapacitor/PluginConfig;

    .line 34
    return-void
.end method

.method private final buildIntent(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/lang/String;)Landroid/content/Intent;
    .locals 3
    .param p1, "localNotification"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .param p2, "action"    # Ljava/lang/String;

    .line 285
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 286
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 288
    :cond_0
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_1

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 285
    :cond_1
    :goto_0
    nop

    .line 290
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 291
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 292
    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 293
    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v1

    check-cast v1, Ljava/io/Serializable;

    const-string v2, "LocalNotificationId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 294
    const-string v1, "LocalNotificationUserAction"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 295
    const-string v1, "LocalNotficationObject"

    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSource()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 296
    return-object v0
.end method

.method private final buildNotification(Landroidx/core/app/NotificationManagerCompat;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Lcom/getcapacitor/PluginCall;)V
    .locals 16
    .param p1, "notificationManager"    # Landroidx/core/app/NotificationManagerCompat;
    .param p2, "localNotification"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .param p3, "call"    # Lcom/getcapacitor/PluginCall;

    .line 150
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getChannelId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-direct {v1, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->soundChannelId(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "default"

    :cond_0
    move-object v3, v0

    .line 151
    .local v3, "channelId":Ljava/lang/String;
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getForeground()Ljava/lang/Boolean;

    move-result-object v0

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    .line 152
    .local v5, "foreground":Z
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v6, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-direct {v0, v6, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 153
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getTitle()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v0, v6}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 154
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getBody()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v0, v6}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 155
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getAutoCancel()Z

    move-result v6

    invoke-virtual {v0, v6}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 156
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getOngoing()Z

    move-result v6

    invoke-virtual {v0, v6}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 157
    invoke-virtual {v0, v5}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 158
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getGroupSummary()Z

    move-result v6

    invoke-virtual {v0, v6}, Landroidx/core/app/NotificationCompat$Builder;->setGroupSummary(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v6, "setGroupSummary(...)"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    move-object v6, v0

    .line 160
    .local v6, "mBuilder":Landroidx/core/app/NotificationCompat$Builder;
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getBadge()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 529
    .local v0, "it":I
    const/4 v7, 0x0

    .line 160
    .local v7, "$i$a$-let-LocalNotificationManager$buildNotification$1":I
    invoke-virtual {v6, v0}, Landroidx/core/app/NotificationCompat$Builder;->setNumber(I)Landroidx/core/app/NotificationCompat$Builder;

    .line 162
    .end local v0    # "it":I
    .end local v7    # "$i$a$-let-LocalNotificationManager$buildNotification$1":I
    :cond_1
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getLargeBody()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 163
    nop

    .line 164
    new-instance v0, Landroidx/core/app/NotificationCompat$BigTextStyle;

    invoke-direct {v0}, Landroidx/core/app/NotificationCompat$BigTextStyle;-><init>()V

    .line 165
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getLargeBody()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v0, v7}, Landroidx/core/app/NotificationCompat$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$BigTextStyle;

    move-result-object v0

    .line 166
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSummaryText()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v0, v7}, Landroidx/core/app/NotificationCompat$BigTextStyle;->setSummaryText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$BigTextStyle;

    move-result-object v0

    check-cast v0, Landroidx/core/app/NotificationCompat$Style;

    .line 163
    invoke-virtual {v6, v0}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    .line 170
    :cond_2
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getInboxList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    .local v0, "lines":Ljava/util/List;
    const/4 v7, 0x0

    .line 171
    .local v7, "$i$a$-let-LocalNotificationManager$buildNotification$2":I
    new-instance v8, Landroidx/core/app/NotificationCompat$InboxStyle;

    invoke-direct {v8}, Landroidx/core/app/NotificationCompat$InboxStyle;-><init>()V

    .line 172
    .local v8, "inboxStyle":Landroidx/core/app/NotificationCompat$InboxStyle;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .local v10, "line":Ljava/lang/String;
    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v8, v11}, Landroidx/core/app/NotificationCompat$InboxStyle;->addLine(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$InboxStyle;

    goto :goto_0

    .line 173
    .end local v10    # "line":Ljava/lang/String;
    :cond_3
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getTitle()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v8, v9}, Landroidx/core/app/NotificationCompat$InboxStyle;->setBigContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$InboxStyle;

    .line 174
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSummaryText()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v8, v9}, Landroidx/core/app/NotificationCompat$InboxStyle;->setSummaryText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$InboxStyle;

    .line 175
    move-object v9, v8

    check-cast v9, Landroidx/core/app/NotificationCompat$Style;

    invoke-virtual {v6, v9}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    .line 170
    .end local v0    # "lines":Ljava/util/List;
    .end local v7    # "$i$a$-let-LocalNotificationManager$buildNotification$2":I
    .end local v8    # "inboxStyle":Landroidx/core/app/NotificationCompat$InboxStyle;
    nop

    .line 178
    :cond_4
    sget-object v0, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->INSTANCE:Lcom/capacitorjs/plugins/localnotifications/SoundResolver;

    iget-object v7, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSound()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->resolveUri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_5

    iget-object v0, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->getDefaultSoundUrl(Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v0

    :cond_5
    move-object v7, v0

    .line 179
    .local v7, "soundUri":Landroid/net/Uri;
    if-eqz v7, :cond_6

    .line 180
    iget-object v0, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-string v8, "com.android.systemui"

    invoke-virtual {v0, v8, v7, v4}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    .line 181
    invoke-virtual {v6, v7}, Landroidx/core/app/NotificationCompat$Builder;->setSound(Landroid/net/Uri;)Landroidx/core/app/NotificationCompat$Builder;

    .line 182
    const/4 v0, 0x6

    invoke-virtual {v6, v0}, Landroidx/core/app/NotificationCompat$Builder;->setDefaults(I)Landroidx/core/app/NotificationCompat$Builder;

    goto :goto_1

    .line 184
    :cond_6
    const/4 v0, -0x1

    invoke-virtual {v6, v0}, Landroidx/core/app/NotificationCompat$Builder;->setDefaults(I)Landroidx/core/app/NotificationCompat$Builder;

    .line 187
    :goto_1
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getGroup()Ljava/lang/String;

    move-result-object v8

    .line 188
    .local v8, "group":Ljava/lang/String;
    if-eqz v8, :cond_7

    .line 189
    invoke-virtual {v6, v8}, Landroidx/core/app/NotificationCompat$Builder;->setGroup(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    .line 190
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getGroupSummary()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 191
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSummaryText()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v6, v0}, Landroidx/core/app/NotificationCompat$Builder;->setSubText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 195
    :cond_7
    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    .line 196
    const/4 v0, 0x0

    invoke-virtual {v6, v0}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    .line 198
    iget-object v9, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    iget-object v10, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-direct {v1, v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->getDefaultSmallIcon(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v2, v9, v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->resolveSmallIcon(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v6, v9}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    .line 199
    iget-object v9, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-virtual {v2, v9}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->resolveLargeIcon(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    .line 201
    iget-object v9, v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->config:Lcom/getcapacitor/PluginConfig;

    const-string v10, "iconColor"

    invoke-virtual {v9, v10}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->resolveIconColor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 202
    .local v9, "iconColor":Ljava/lang/String;
    if-eqz v9, :cond_9

    .line 203
    nop

    .line 204
    :try_start_0
    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v6, v10}, Landroidx/core/app/NotificationCompat$Builder;->setColor(I)Landroidx/core/app/NotificationCompat$Builder;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 205
    :catch_0
    move-exception v0

    .line 206
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    if-eqz p3, :cond_8

    move-object/from16 v4, p3

    .line 529
    .local v4, "it":Lcom/getcapacitor/PluginCall;
    const/4 v10, 0x0

    .line 206
    .local v10, "$i$a$-let-LocalNotificationManager$buildNotification$3":I
    sget-object v11, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_COLOR:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v11, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 207
    .end local v4    # "it":Lcom/getcapacitor/PluginCall;
    .end local v10    # "$i$a$-let-LocalNotificationManager$buildNotification$3":I
    :cond_8
    return-void

    .line 211
    .end local v0    # "ex":Ljava/lang/IllegalArgumentException;
    :cond_9
    :goto_2
    invoke-direct {v1, v2, v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->createActionIntents(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Landroidx/core/app/NotificationCompat$Builder;)V

    .line 212
    invoke-virtual {v6}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v10

    const-string v11, "build(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    .local v10, "buildNotification":Landroid/app/Notification;
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSchedule()Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;

    move-result-object v11

    .line 222
    .local v11, "schedule":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;
    if-eqz v11, :cond_a

    invoke-virtual {v11}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getAt()Ljava/util/Date;

    move-result-object v12

    goto :goto_3

    :cond_a
    const/4 v12, 0x0

    :goto_3
    if-eqz v12, :cond_b

    invoke-virtual {v11}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->isRepeating()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-virtual {v11}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getAt()Ljava/util/Date;

    move-result-object v12

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v12}, Ljava/util/Date;->getTime()J

    move-result-wide v12

    new-instance v14, Ljava/util/Date;

    invoke-direct {v14}, Ljava/util/Date;-><init>()V

    invoke-virtual {v14}, Ljava/util/Date;->getTime()J

    move-result-wide v14

    cmp-long v12, v12, v14

    if-gez v12, :cond_b

    goto :goto_4

    :cond_b
    move v4, v0

    .line 223
    .local v4, "isStaleRepeatingAt":Z
    :goto_4
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isScheduled()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isTriggered()Z

    move-result v0

    if-nez v0, :cond_c

    if-nez v4, :cond_c

    .line 224
    invoke-direct {v1, v10, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->triggerScheduledNotification(Landroid/app/Notification;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)V

    move-object/from16 v13, p1

    goto :goto_6

    .line 226
    :cond_c
    nop

    .line 227
    :try_start_1
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSource()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_d

    const-string v12, "{}"

    :cond_d
    invoke-direct {v0, v12}, Lcom/getcapacitor/JSObject;-><init>(Ljava/lang/String;)V

    .line 228
    .local v0, "notificationJson":Lcom/getcapacitor/JSObject;
    sget-object v12, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$Companion;

    invoke-virtual {v12, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsPlugin$Companion;->fireReceived(Lcom/getcapacitor/JSObject;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    .end local v0    # "notificationJson":Lcom/getcapacitor/JSObject;
    goto :goto_5

    .line 229
    :catch_1
    move-exception v0

    .line 231
    :goto_5
    invoke-virtual {v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_e

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 529
    .local v0, "it":I
    const/4 v12, 0x0

    .line 231
    .local v12, "$i$a$-let-LocalNotificationManager$buildNotification$4":I
    move-object/from16 v13, p1

    invoke-virtual {v13, v0, v10}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V

    .end local v0    # "it":I
    .end local v12    # "$i$a$-let-LocalNotificationManager$buildNotification$4":I
    goto :goto_6

    :cond_e
    move-object/from16 v13, p1

    .line 233
    :goto_6
    return-void
.end method

.method private final canScheduleExactAlarms(Landroid/app/AlarmManager;)Z
    .locals 2
    .param p1, "alarmManager"    # Landroid/app/AlarmManager;

    .line 375
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private final cancelTimerForNotification(I)V
    .locals 5
    .param p1, "notificationId"    # I

    .line 419
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-class v2, Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 420
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x20000000

    .line 421
    .local v1, "flags":I
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_0

    .line 422
    const/high16 v2, 0x2000000

    or-int/2addr v1, v2

    .line 424
    :cond_0
    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-static {v2, p1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 425
    .local v2, "pi":Landroid/app/PendingIntent;
    if-eqz v2, :cond_1

    .line 426
    iget-object v3, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-string v4, "alarm"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.app.AlarmManager"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/app/AlarmManager;

    .line 427
    .local v3, "alarmManager":Landroid/app/AlarmManager;
    invoke-virtual {v3, v2}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 428
    invoke-virtual {v2}, Landroid/app/PendingIntent;->cancel()V

    .line 430
    .end local v3    # "alarmManager":Landroid/app/AlarmManager;
    :cond_1
    return-void
.end method

.method private final createActionIntents(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Landroidx/core/app/NotificationCompat$Builder;)V
    .locals 18
    .param p1, "localNotification"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .param p2, "mBuilder"    # Landroidx/core/app/NotificationCompat$Builder;

    .line 236
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual {v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 238
    .local v3, "id":I
    const-string v4, "tap"

    invoke-direct {v0, v1, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->buildIntent(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 239
    .local v4, "intent":Landroid/content/Intent;
    const/high16 v5, 0x10000000

    .line 240
    .local v5, "flags":I
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1f

    if-lt v6, v7, :cond_0

    .line 241
    const/high16 v6, 0x2000000

    or-int/2addr v5, v6

    .line 243
    :cond_0
    iget-object v6, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-static {v6, v3, v4, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v6

    .line 244
    .local v6, "pendingIntent":Landroid/app/PendingIntent;
    invoke-virtual {v2, v6}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    .line 2441
    # DeskClock-style FSI → dedicated BloomoraAlarmActivity (not MainActivity)
    new-instance v7, Landroid/content/Intent;

    iget-object v8, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-class v9, Lco/bloomora/app/BloomoraAlarmActivity;

    invoke-direct {v7, v8, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v8, "fullscreen_activity"

    invoke-virtual {v7, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v8, 0x10000000

    invoke-virtual {v7, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v8, "bloomora_alarm_id"

    invoke-virtual {v7, v8, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getTitle()Ljava/lang/String;

    move-result-object v8

    const-string v9, "bloomora_alarm_title"

    invoke-virtual {v7, v9, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getBody()Ljava/lang/String;

    move-result-object v8

    const-string v9, "bloomora_alarm_body"

    invoke-virtual {v7, v9, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v8, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const v9, 0x3b9aca00

    add-int/2addr v9, v3

    invoke-static {v8, v9, v7, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    const/4 v8, 0x1

    invoke-virtual {v2, v7, v8}, Landroidx/core/app/NotificationCompat$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroidx/core/app/NotificationCompat$Builder;

    .line 2442
    const-string v7, "alarm"

    invoke-virtual {v2, v7}, Landroidx/core/app/NotificationCompat$Builder;->setCategory(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    .line 247
    invoke-virtual {v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getActionTypeId()Ljava/lang/String;

    move-result-object v8

    .line 248
    .local v8, "actionTypeId":Ljava/lang/String;
    if-eqz v8, :cond_3

    .line 249
    iget-object v9, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->storage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    invoke-virtual {v9, v8}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getActionGroup(Ljava/lang/String;)[Lcom/capacitorjs/plugins/localnotifications/NotificationAction;

    move-result-object v9

    .line 250
    .local v9, "actionGroup":[Lcom/capacitorjs/plugins/localnotifications/NotificationAction;
    array-length v10, v9

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v10, :cond_3

    aget-object v13, v9, v12

    .line 251
    .local v13, "notificationAction":Lcom/capacitorjs/plugins/localnotifications/NotificationAction;
    invoke-virtual {v13}, Lcom/capacitorjs/plugins/localnotifications/NotificationAction;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v0, v1, v14}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->buildIntent(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v14

    .line 253
    .local v14, "actionIntent":Landroid/content/Intent;
    iget-object v15, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    .line 254
    invoke-virtual {v13}, Lcom/capacitorjs/plugins/localnotifications/NotificationAction;->getId()Ljava/lang/String;

    move-result-object v16

    if-eqz v16, :cond_1

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->hashCode()I

    move-result v16

    goto :goto_1

    :cond_1
    const/16 v16, 0x0

    :goto_1
    add-int v11, v3, v16

    .line 255
    nop

    .line 256
    nop

    .line 252
    invoke-static {v15, v11, v14, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v11

    .line 258
    .local v11, "actionPendingIntent":Landroid/app/PendingIntent;
    new-instance v15, Landroidx/core/app/NotificationCompat$Action$Builder;

    .line 259
    sget v7, Lcom/capacitorjs/plugins/localnotifications/R$drawable;->ic_transparent:I

    .line 260
    invoke-virtual {v13}, Lcom/capacitorjs/plugins/localnotifications/NotificationAction;->getTitle()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v1, v17

    check-cast v1, Ljava/lang/CharSequence;

    .line 261
    nop

    .line 258
    invoke-direct {v15, v7, v1, v11}, Landroidx/core/app/NotificationCompat$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 263
    .local v15, "actionBuilder":Landroidx/core/app/NotificationCompat$Action$Builder;
    invoke-virtual {v13}, Lcom/capacitorjs/plugins/localnotifications/NotificationAction;->isInput()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 264
    new-instance v1, Landroidx/core/app/RemoteInput$Builder;

    const-string v7, "LocalNotificationRemoteInput"

    invoke-direct {v1, v7}, Landroidx/core/app/RemoteInput$Builder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Lcom/capacitorjs/plugins/localnotifications/NotificationAction;->getTitle()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v1, v7}, Landroidx/core/app/RemoteInput$Builder;->setLabel(Ljava/lang/CharSequence;)Landroidx/core/app/RemoteInput$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/core/app/RemoteInput$Builder;->build()Landroidx/core/app/RemoteInput;

    move-result-object v1

    const-string v7, "build(...)"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 265
    .local v1, "remoteInput":Landroidx/core/app/RemoteInput;
    invoke-virtual {v15, v1}, Landroidx/core/app/NotificationCompat$Action$Builder;->addRemoteInput(Landroidx/core/app/RemoteInput;)Landroidx/core/app/NotificationCompat$Action$Builder;

    .line 267
    .end local v1    # "remoteInput":Landroidx/core/app/RemoteInput;
    :cond_2
    invoke-virtual {v15}, Landroidx/core/app/NotificationCompat$Action$Builder;->build()Landroidx/core/app/NotificationCompat$Action;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/core/app/NotificationCompat$Builder;->addAction(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;

    .line 250
    .end local v11    # "actionPendingIntent":Landroid/app/PendingIntent;
    .end local v13    # "notificationAction":Lcom/capacitorjs/plugins/localnotifications/NotificationAction;
    .end local v14    # "actionIntent":Landroid/content/Intent;
    .end local v15    # "actionBuilder":Landroidx/core/app/NotificationCompat$Action$Builder;
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    const/16 v7, 0x1f

    goto :goto_0

    .line 272
    .end local v9    # "actionGroup":[Lcom/capacitorjs/plugins/localnotifications/NotificationAction;
    :cond_3
    new-instance v1, Landroid/content/Intent;

    iget-object v7, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-class v9, Lcom/capacitorjs/plugins/localnotifications/NotificationDismissReceiver;

    invoke-direct {v1, v7, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 273
    .local v1, "dismissIntent":Landroid/content/Intent;
    const v7, 0x10008000

    invoke-virtual {v1, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 274
    const-string v7, "LocalNotificationId"

    invoke-virtual {v1, v7, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 275
    const-string v7, "LocalNotificationUserAction"

    const-string v9, "dismiss"

    invoke-virtual {v1, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 276
    const/4 v7, 0x0

    .line 277
    .local v7, "deleteFlags":I
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1f

    if-lt v9, v10, :cond_4

    .line 278
    const/high16 v7, 0x2000000

    .line 280
    :cond_4
    iget-object v9, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-static {v9, v3, v1, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    .line 281
    .local v9, "deleteIntent":Landroid/app/PendingIntent;
    invoke-virtual {v2, v9}, Landroidx/core/app/NotificationCompat$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    .line 282
    return-void

    .line 236
    .end local v1    # "dismissIntent":Landroid/content/Intent;
    .end local v3    # "id":I
    .end local v4    # "intent":Landroid/content/Intent;
    .end local v5    # "flags":I
    .end local v6    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v7    # "deleteFlags":I
    .end local v8    # "actionTypeId":Ljava/lang/String;
    .end local v9    # "deleteIntent":Landroid/app/PendingIntent;
    :cond_5
    return-void
.end method

.method private final dismissVisibleNotification(I)V
    .locals 1
    .param p1, "notificationId"    # I

    .line 433
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-static {v0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/core/app/NotificationManagerCompat;->cancel(I)V

    .line 434
    return-void
.end method

.method private final getDefaultSmallIcon(Landroid/content/Context;)I
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 488
    sget v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->defaultSmallIconID:I

    if-eqz v0, :cond_0

    sget v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->defaultSmallIconID:I

    return v0

    .line 489
    :cond_0
    const/4 v0, 0x0

    .line 490
    .local v0, "resId":I
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->config:Lcom/getcapacitor/PluginConfig;

    const-string v2, "smallIcon"

    invoke-virtual {v1, v2}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/getcapacitor/plugin/util/AssetUtil;->getResourceBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 491
    .local v1, "smallIconConfigResourceName":Ljava/lang/String;
    if-eqz v1, :cond_1

    .line 492
    const-string v2, "drawable"

    invoke-static {p1, v1, v2}, Lcom/getcapacitor/plugin/util/AssetUtil;->getResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 494
    :cond_1
    if-nez v0, :cond_2

    .line 495
    const v0, 0x108009b

    .line 497
    :cond_2
    sput v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->defaultSmallIconID:I

    .line 498
    return v0
.end method

.method private final getDefaultSound(Landroid/content/Context;)I
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 477
    sget v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->defaultSoundID:I

    if-eqz v0, :cond_0

    sget v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->defaultSoundID:I

    return v0

    .line 478
    :cond_0
    const/4 v0, 0x0

    .line 479
    .local v0, "resId":I
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->config:Lcom/getcapacitor/PluginConfig;

    const-string v2, "sound"

    invoke-virtual {v1, v2}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/getcapacitor/plugin/util/AssetUtil;->getResourceBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 480
    .local v1, "soundConfigResourceName":Ljava/lang/String;
    if-eqz v1, :cond_1

    .line 481
    const-string v2, "raw"

    invoke-static {p1, v1, v2}, Lcom/getcapacitor/plugin/util/AssetUtil;->getResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 483
    :cond_1
    sput v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->defaultSoundID:I

    .line 484
    return v0
.end method

.method private final setExactIfPossible(Landroid/app/AlarmManager;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;JLandroid/app/PendingIntent;)V
    .locals 6
    .param p1, "alarmManager"    # Landroid/app/AlarmManager;
    .param p2, "localNotification"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .param p3, "trigger"    # J
    .param p5, "pendingIntent"    # Landroid/app/PendingIntent;

    .line 353
    invoke-virtual {p2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSchedule()Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 354
    .local v0, "schedule":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;
    :cond_0
    invoke-virtual {p2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isExactNotification()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->canScheduleExactAlarms(Landroid/app/AlarmManager;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    .line 355
    .local v1, "useExact":Z
    :goto_0
    invoke-virtual {p2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isExactNotification()Z

    move-result v4

    if-eqz v4, :cond_2

    if-nez v1, :cond_2

    .line 356
    const-string v4, "Capacitor/LocalNotification"

    const-string v5, "Exact alarms not allowed in user settings.  Notification scheduled with non-exact alarm."

    invoke-static {v4, v5}, Lcom/getcapacitor/Logger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    :cond_2
    if-eqz v1, :cond_4

    .line 359
    invoke-virtual {v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->allowWhileIdle()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 360
    invoke-virtual {p1, v3, p3, p4, p5}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_1

    .line 362
    :cond_3
    invoke-virtual {p1, v2, p3, p4, p5}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    goto :goto_1

    .line 365
    :cond_4
    invoke-virtual {v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->allowWhileIdle()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 366
    invoke-virtual {p1, v3, p3, p4, p5}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_1

    .line 368
    :cond_5
    invoke-virtual {p1, v2, p3, p4, p5}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 371
    :goto_1
    return-void
.end method

.method private final soundChannelId(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)Ljava/lang/String;
    .locals 7
    .param p1, "localNotification"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .line 107
    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSound()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 108
    .local v0, "sound":Ljava/lang/String;
    :cond_0
    sget-object v2, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->INSTANCE:Lcom/capacitorjs/plugins/localnotifications/SoundResolver;

    iget-object v3, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-virtual {v2, v3, v0}, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->resolveUri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v1

    .line 109
    .local v2, "soundUri":Landroid/net/Uri;
    :cond_1
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->INSTANCE:Lcom/capacitorjs/plugins/localnotifications/SoundResolver;

    invoke-virtual {v1, v0}, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sound_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 110
    .local v1, "channelId":Ljava/lang/String;
    iget-object v3, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-class v4, Landroid/app/NotificationManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationManager;

    .line 111
    .local v3, "notificationManager":Landroid/app/NotificationManager;
    invoke-virtual {v3, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v4

    if-nez v4, :cond_2

    .line 112
    new-instance v4, Landroid/app/NotificationChannel;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Notifications ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x3

    invoke-direct {v4, v1, v5, v6}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 113
    .local v4, "channel":Landroid/app/NotificationChannel;
    new-instance v5, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v5}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 114
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v5

    .line 115
    const/4 v6, 0x5

    invoke-virtual {v5, v6}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v5

    .line 116
    invoke-virtual {v5}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v5

    .line 113
    nop

    .line 117
    .local v5, "audioAttributes":Landroid/media/AudioAttributes;
    invoke-virtual {v4, v2, v5}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 118
    invoke-virtual {v3, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 120
    .end local v4    # "channel":Landroid/app/NotificationChannel;
    .end local v5    # "audioAttributes":Landroid/media/AudioAttributes;
    :cond_2
    return-object v1
.end method

.method private final triggerScheduledNotification(Landroid/app/Notification;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)V
    .locals 16
    .param p1, "notification"    # Landroid/app/Notification;
    .param p2, "request"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .line 300
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-string v2, "alarm"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.app.AlarmManager"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/app/AlarmManager;

    .line 301
    .local v1, "alarmManager":Landroid/app/AlarmManager;
    invoke-virtual/range {p2 .. p2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSchedule()Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    move-object v10, v2

    .line 302
    .local v10, "schedule":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;
    invoke-virtual/range {p2 .. p2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move v11, v2

    .line 303
    .local v11, "requestId":I
    new-instance v2, Landroid/content/Intent;

    iget-object v3, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-class v4, Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    move-object v12, v2

    .line 304
    .local v12, "notificationIntent":Landroid/content/Intent;
    const-string v2, "LocalNotificationId"

    invoke-virtual {v12, v2, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 305
    const-string v2, "NotificationPublisher.notification"

    move-object/from16 v3, p1

    check-cast v3, Landroid/os/Parcelable;

    invoke-virtual {v12, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 306
    const/high16 v2, 0x10000000

    .line 307
    .local v2, "flags":I
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1f

    if-lt v3, v4, :cond_1

    .line 308
    const/high16 v3, 0x2000000

    or-int/2addr v2, v3

    move v13, v2

    goto :goto_0

    .line 307
    :cond_1
    move v13, v2

    .line 310
    .end local v2    # "flags":I
    .local v13, "flags":I
    :goto_0
    iget-object v2, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-static {v2, v11, v12, v13}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    .line 312
    .local v9, "pendingIntent":Landroid/app/PendingIntent;
    invoke-virtual {v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getAt()Ljava/util/Date;

    move-result-object v14

    .line 313
    .local v14, "at":Ljava/util/Date;
    if-eqz v14, :cond_3

    .line 317
    invoke-virtual {v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->isRepeating()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 318
    invoke-virtual {v14}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long v7, v2, v4

    .line 319
    .local v7, "interval":J
    const/4 v4, 0x1

    invoke-virtual {v14}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    move-object v3, v1

    .end local v1    # "alarmManager":Landroid/app/AlarmManager;
    .local v3, "alarmManager":Landroid/app/AlarmManager;
    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->setRepeating(IJJLandroid/app/PendingIntent;)V

    .end local v3    # "alarmManager":Landroid/app/AlarmManager;
    .end local v7    # "interval":J
    .restart local v1    # "alarmManager":Landroid/app/AlarmManager;
    goto :goto_1

    .line 321
    :cond_2
    invoke-virtual {v14}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v2, p2

    move-object v5, v9

    .end local v9    # "pendingIntent":Landroid/app/PendingIntent;
    .local v5, "pendingIntent":Landroid/app/PendingIntent;
    invoke-direct/range {v0 .. v5}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->setExactIfPossible(Landroid/app/AlarmManager;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;JLandroid/app/PendingIntent;)V

    .line 323
    .end local v5    # "pendingIntent":Landroid/app/PendingIntent;
    .restart local v9    # "pendingIntent":Landroid/app/PendingIntent;
    :goto_1
    return-void

    .line 326
    :cond_3
    invoke-virtual {v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getEvery()Ljava/lang/String;

    move-result-object v15

    .line 327
    .local v15, "every":Ljava/lang/String;
    if-eqz v15, :cond_5

    .line 328
    invoke-virtual {v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getEveryInterval()Ljava/lang/Long;

    move-result-object v2

    .line 329
    .local v2, "everyInterval":Ljava/lang/Long;
    if-eqz v2, :cond_4

    .line 330
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    add-long/2addr v5, v3

    .line 331
    .local v5, "startTime":J
    const/4 v4, 0x1

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    move-object v3, v1

    .end local v1    # "alarmManager":Landroid/app/AlarmManager;
    .restart local v3    # "alarmManager":Landroid/app/AlarmManager;
    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->setRepeating(IJJLandroid/app/PendingIntent;)V

    .line 333
    .end local v3    # "alarmManager":Landroid/app/AlarmManager;
    .end local v5    # "startTime":J
    .restart local v1    # "alarmManager":Landroid/app/AlarmManager;
    :cond_4
    return-void

    .line 336
    .end local v2    # "everyInterval":Ljava/lang/Long;
    :cond_5
    invoke-virtual {v10}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getOn()Lcom/capacitorjs/plugins/localnotifications/DateMatch;

    move-result-object v6

    .line 337
    .local v6, "on":Lcom/capacitorjs/plugins/localnotifications/DateMatch;
    if-eqz v6, :cond_6

    .line 338
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v6, v2}, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->nextTrigger(Ljava/util/Date;)J

    move-result-wide v3

    .line 339
    .local v3, "trigger":J
    const-string v2, "NotificationPublisher.cron"

    invoke-virtual {v6}, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->toMatchString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 340
    iget-object v2, v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-static {v2, v11, v12, v13}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 341
    .end local v9    # "pendingIntent":Landroid/app/PendingIntent;
    .local v5, "pendingIntent":Landroid/app/PendingIntent;
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->setExactIfPossible(Landroid/app/AlarmManager;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;JLandroid/app/PendingIntent;)V

    .line 342
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy/MM/dd HH:mm:ss"

    invoke-direct {v0, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 343
    .local v0, "sdf":Ljava/text/SimpleDateFormat;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "LN"

    aput-object v8, v2, v7

    invoke-static {v2}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "notification "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " will next fire at "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    move-object v9, v5

    .line 345
    .end local v0    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v3    # "trigger":J
    .end local v5    # "pendingIntent":Landroid/app/PendingIntent;
    .restart local v9    # "pendingIntent":Landroid/app/PendingIntent;
    :cond_6
    return-void

    .line 302
    .end local v6    # "on":Lcom/capacitorjs/plugins/localnotifications/DateMatch;
    .end local v9    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v11    # "requestId":I
    .end local v12    # "notificationIntent":Landroid/content/Intent;
    .end local v13    # "flags":I
    .end local v14    # "at":Ljava/util/Date;
    .end local v15    # "every":Ljava/lang/String;
    :cond_7
    return-void
.end method


# virtual methods
.method public final areNotificationsEnabled()Z
    .locals 1

    .line 465
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-static {v0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/core/app/NotificationManagerCompat;->areNotificationsEnabled()Z

    move-result v0

    return v0
.end method

.method public final cancel(Lcom/getcapacitor/PluginCall;)V
    .locals 9
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 378
    sget-object v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;

    invoke-virtual {v0, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;->getLocalNotificationPendingList(Lcom/getcapacitor/PluginCall;)Ljava/util/List;

    move-result-object v0

    .line 379
    .local v0, "notificationsToCancel":Ljava/util/List;
    if-eqz v0, :cond_2

    .line 380
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->currentlyVisibleIds()Ljava/util/Set;

    move-result-object v1

    .line 381
    .local v1, "activeIds":Ljava/util/Set;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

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

    .line 382
    .local v3, "id":I
    invoke-direct {p0, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->cancelTimerForNotification(I)V

    .line 387
    iget-object v4, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->storage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotification(Ljava/lang/String;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v4

    .line 388
    .local v4, "existing":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    const/4 v5, 0x1

    if-eqz v4, :cond_0

    invoke-virtual {p0, v4, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->isCurrentlyTriggered(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/util/Set;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v5

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    .line 389
    .local v6, "isDelivered":Z
    :goto_1
    nop

    .line 392
    iget-object v7, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->storage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    .line 389
    if-eqz v6, :cond_1

    .line 390
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8, v5}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->setCancelled(Ljava/lang/String;Z)V

    goto :goto_0

    .line 392
    :cond_1
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->deleteNotification(Ljava/lang/String;)V

    .end local v3    # "id":I
    .end local v4    # "existing":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v6    # "isDelivered":Z
    goto :goto_0

    .line 396
    .end local v1    # "activeIds":Ljava/util/Set;
    :cond_2
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 397
    return-void
.end method

.method public final cancelAll()V
    .locals 8

    .line 403
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->currentlyVisibleIds()Ljava/util/Set;

    move-result-object v0

    .line 404
    .local v0, "activeIds":Ljava/util/Set;
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->storage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    invoke-virtual {v1}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotificationIds()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 405
    .local v2, "idStr":Ljava/lang/String;
    invoke-static {v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 406
    .local v3, "id":I
    invoke-direct {p0, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->cancelTimerForNotification(I)V

    .line 408
    iget-object v4, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->storage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    invoke-virtual {v4, v2}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotification(Ljava/lang/String;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v4

    .line 409
    .local v4, "existing":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    const/4 v5, 0x1

    if-eqz v4, :cond_1

    invoke-virtual {p0, v4, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->isCurrentlyTriggered(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/util/Set;)Z

    move-result v6

    if-eqz v6, :cond_1

    move v6, v5

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    .line 410
    .local v6, "isDelivered":Z
    :goto_1
    nop

    .line 413
    iget-object v7, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->storage:Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    .line 410
    if-eqz v6, :cond_2

    .line 411
    invoke-virtual {v7, v2, v5}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->setCancelled(Ljava/lang/String;Z)V

    goto :goto_0

    .line 413
    :cond_2
    invoke-virtual {v7, v2}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->deleteNotification(Ljava/lang/String;)V

    .end local v2    # "idStr":Ljava/lang/String;
    .end local v3    # "id":I
    .end local v4    # "existing":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v6    # "isDelivered":Z
    goto :goto_0

    .line 416
    :cond_3
    return-void
.end method

.method public final createNotificationChannel()V
    .locals 8

    .line 82
    const-string v0, "Default"

    check-cast v0, Ljava/lang/CharSequence;

    .line 83
    .local v0, "name":Ljava/lang/CharSequence;
    const-string v1, "Default"

    .line 84
    .local v1, "description":Ljava/lang/String;
    const/4 v2, 0x3

    .line 85
    .local v2, "importance":I
    new-instance v3, Landroid/app/NotificationChannel;

    const-string v4, "default"

    invoke-direct {v3, v4, v0, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 86
    .local v3, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v3, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 87
    new-instance v4, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v4}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 88
    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v4

    .line 89
    invoke-virtual {v4, v5}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v4

    .line 90
    invoke-virtual {v4}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v4

    .line 87
    nop

    .line 91
    .local v4, "audioAttributes":Landroid/media/AudioAttributes;
    iget-object v5, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-virtual {p0, v5}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->getDefaultSoundUrl(Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v5

    .line 92
    .local v5, "soundUri":Landroid/net/Uri;
    if-eqz v5, :cond_0

    .line 93
    invoke-virtual {v3, v5, v4}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 95
    :cond_0
    iget-object v6, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-class v7, Landroid/app/NotificationManager;

    invoke-virtual {v6, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/NotificationManager;

    .line 96
    .local v6, "notificationManager":Landroid/app/NotificationManager;
    invoke-virtual {v6, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 97
    return-void
.end method

.method public final currentlyVisibleIds()Ljava/util/Set;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 439
    .local v0, "notificationManager":Landroid/app/NotificationManager;
    invoke-virtual {v0}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    const-string v2, "getActiveNotifications(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, [Ljava/lang/Object;

    .local v1, "$this$map$iv":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 530
    .local v2, "$i$f$map":I
    new-instance v3, Ljava/util/ArrayList;

    array-length v4, v1

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$mapTo$iv$iv":[Ljava/lang/Object;
    const/4 v5, 0x0

    .line 531
    .local v5, "$i$f$mapTo":I
    array-length v6, v4

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_0

    aget-object v8, v4, v7

    .line 532
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Landroid/service/notification/StatusBarNotification;

    .local v9, "it":Landroid/service/notification/StatusBarNotification;
    const/4 v10, 0x0

    .line 439
    .local v10, "$i$a$-map-LocalNotificationManager$currentlyVisibleIds$1":I
    invoke-virtual {v9}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v9

    .end local v9    # "it":Landroid/service/notification/StatusBarNotification;
    .end local v10    # "$i$a$-map-LocalNotificationManager$currentlyVisibleIds$1":I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 532
    invoke-interface {v3, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 531
    .end local v8    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 533
    :cond_0
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":[Ljava/lang/Object;
    .end local v5    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 530
    nop

    .end local v1    # "$this$map$iv":[Ljava/lang/Object;
    .end local v2    # "$i$f$map":I
    check-cast v3, Ljava/lang/Iterable;

    .line 439
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    return-object v1
.end method

.method public final getDefaultSoundUrl(Landroid/content/Context;)Landroid/net/Uri;
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 468
    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->getDefaultSound(Landroid/content/Context;)I

    move-result v0

    .line 469
    .local v0, "soundId":I
    if-eqz v0, :cond_0

    .line 470
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "android.resource://"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_0

    .line 472
    :cond_0
    const/4 v1, 0x0

    .line 469
    :goto_0
    return-object v1
.end method

.method public final handleNotificationActionPerformed(Landroid/content/Intent;Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;)Lcom/getcapacitor/JSObject;
    .locals 8
    .param p1, "data"    # Landroid/content/Intent;
    .param p2, "notificationStorage"    # Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "notificationStorage"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "LN"

    aput-object v3, v1, v2

    invoke-static {v1}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "LocalNotification received: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    const-string v1, "LocalNotificationId"

    const/high16 v4, -0x80000000

    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 49
    .local v1, "notificationId":I
    const/4 v5, 0x0

    if-ne v1, v4, :cond_0

    .line 50
    new-array v0, v0, [Ljava/lang/String;

    aput-object v3, v0, v2

    invoke-static {v0}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Activity started without notification attached"

    invoke-static {v0, v2}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    return-object v5

    .line 53
    :cond_0
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotification(Ljava/lang/String;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v0

    .line 54
    .local v0, "existing":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    sget-object v2, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;

    invoke-virtual {v2, v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager$Companion;->isSafeToForget(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 55
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->deleteNotification(Ljava/lang/String;)V

    .line 57
    :cond_1
    new-instance v2, Lcom/getcapacitor/JSObject;

    invoke-direct {v2}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 59
    .local v2, "dataJson":Lcom/getcapacitor/JSObject;
    invoke-static {p1}, Landroidx/core/app/RemoteInput;->getResultsFromIntent(Landroid/content/Intent;)Landroid/os/Bundle;

    move-result-object v3

    .line 60
    .local v3, "results":Landroid/os/Bundle;
    if-eqz v3, :cond_3

    .line 61
    const-string v4, "LocalNotificationRemoteInput"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 62
    .local v4, "input":Ljava/lang/CharSequence;
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_2
    const-string v6, "inputValue"

    invoke-virtual {v2, v6, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 64
    .end local v4    # "input":Ljava/lang/CharSequence;
    :cond_3
    const-string v4, "LocalNotificationUserAction"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 66
    .local v4, "menuAction":Ljava/lang/String;
    invoke-direct {p0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->dismissVisibleNotification(I)V

    .line 68
    const-string v5, "actionId"

    invoke-virtual {v2, v5, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 69
    const/4 v5, 0x0

    .line 70
    .local v5, "request":Lorg/json/JSONObject;
    nop

    .line 71
    :try_start_0
    const-string v6, "LocalNotficationObject"

    invoke-virtual {p1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 72
    .local v6, "notificationJsonString":Ljava/lang/String;
    if-eqz v6, :cond_4

    .line 73
    new-instance v7, Lcom/getcapacitor/JSObject;

    invoke-direct {v7, v6}, Lcom/getcapacitor/JSObject;-><init>(Ljava/lang/String;)V

    check-cast v7, Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v5, v7

    .end local v6    # "notificationJsonString":Ljava/lang/String;
    goto :goto_0

    .line 75
    :catch_0
    move-exception v6

    .line 77
    :cond_4
    :goto_0
    const-string v6, "notification"

    invoke-virtual {v2, v6, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 78
    return-object v2
.end method

.method public final isCurrentlyScheduled(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)Z
    .locals 3
    .param p1, "n"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    const-string v0, "n"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 449
    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSchedule()Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->isPerpetual()Z

    move-result v0

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getCancelled()Z

    move-result v0

    xor-int/2addr v0, v2

    return v0

    .line 450
    :cond_1
    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isTriggered()Z

    move-result v0

    xor-int/2addr v0, v2

    return v0
.end method

.method public final isCurrentlyTriggered(Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Ljava/util/Set;)Z
    .locals 4
    .param p1, "n"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .param p2, "activeIds"    # Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/capacitorjs/plugins/localnotifications/LocalNotification;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "n"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "activeIds"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 460
    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v0

    .line 461
    .local v0, "nid":Ljava/lang/Integer;
    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isTriggered()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_2

    invoke-virtual {p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSchedule()Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->isPerpetual()Z

    move-result v1

    if-ne v1, v2, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :cond_2
    :goto_1
    return v2
.end method

.method public final schedule(Lcom/getcapacitor/PluginCall;Ljava/util/List;)Lorg/json/JSONArray;
    .locals 8
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .param p2, "localNotifications"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/getcapacitor/PluginCall;",
            "Ljava/util/List<",
            "Lcom/capacitorjs/plugins/localnotifications/LocalNotification;",
            ">;)",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    const-string v0, "localNotifications"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 124
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 125
    .local v0, "ids":Lorg/json/JSONArray;
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->context:Landroid/content/Context;

    invoke-static {v1}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v1

    const-string v2, "from(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 127
    .local v1, "notificationManager":Landroidx/core/app/NotificationManagerCompat;
    invoke-virtual {v1}, Landroidx/core/app/NotificationManagerCompat;->areNotificationsEnabled()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 128
    if-eqz p1, :cond_0

    move-object v2, p1

    .line 529
    .local v2, "it":Lcom/getcapacitor/PluginCall;
    const/4 v4, 0x0

    .line 128
    .local v4, "$i$a$-let-LocalNotificationManager$schedule$1":I
    sget-object v5, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->NOTIFICATIONS_DISABLED:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v5, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 129
    .end local v2    # "it":Lcom/getcapacitor/PluginCall;
    .end local v4    # "$i$a$-let-LocalNotificationManager$schedule$1":I
    :cond_0
    return-object v3

    .line 131
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .line 132
    .local v4, "localNotification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v5

    .line 133
    .local v5, "id":Ljava/lang/Integer;
    if-nez v5, :cond_3

    .line 134
    if-eqz p1, :cond_2

    move-object v2, p1

    .line 529
    .restart local v2    # "it":Lcom/getcapacitor/PluginCall;
    const/4 v6, 0x0

    .line 134
    .local v6, "$i$a$-let-LocalNotificationManager$schedule$2":I
    sget-object v7, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->MISSING_IDENTIFIER:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v7, v2}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 135
    .end local v2    # "it":Lcom/getcapacitor/PluginCall;
    .end local v6    # "$i$a$-let-LocalNotificationManager$schedule$2":I
    :cond_2
    return-object v3

    .line 137
    :cond_3
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->dismissVisibleNotification(I)V

    .line 138
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->cancelTimerForNotification(I)V

    .line 139
    invoke-direct {p0, v1, v4, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->buildNotification(Landroidx/core/app/NotificationManagerCompat;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;Lcom/getcapacitor/PluginCall;)V

    .line 140
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .end local v5    # "id":Ljava/lang/Integer;
    goto :goto_0

    .line 142
    .end local v4    # "localNotification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    :cond_4
    return-object v0
.end method
