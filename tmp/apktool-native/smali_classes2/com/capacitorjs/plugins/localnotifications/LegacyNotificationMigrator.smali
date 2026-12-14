.class public final Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;
.super Ljava/lang/Object;
.source "LegacyNotificationMigrator.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLegacyNotificationMigrator.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LegacyNotificationMigrator.kt\ncom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,190:1\n1#2:191\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ \u0010\u000f\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u0012\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J \u0010\u0014\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u0018\u0010\u0015\u001a\u00020\u00162\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0017\u001a\u00020\u0018H\u0002J \u0010\u0019\u001a\u00020\u00082\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u001a\u001a\u00020\u0011H\u0002J\u0012\u0010\u001b\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u001c\u001a\u00020\u0005H\u0002J\u0010\u0010\u001d\u001a\u00020\u00012\u0006\u0010\u001c\u001a\u00020\u0001H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;",
        "",
        "<init>",
        "()V",
        "KATZER_PREF_ID",
        "",
        "KATZER_PREF_PID",
        "run",
        "",
        "context",
        "Landroid/content/Context;",
        "storage",
        "Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;",
        "manager",
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;",
        "migrateFromKatzer",
        "translateFromKatzer",
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotification;",
        "json",
        "Lorg/json/JSONObject;",
        "reconcileOwnStorage",
        "hasLiveAlarm",
        "",
        "id",
        "",
        "scheduleQuietly",
        "notification",
        "parseJsonOrNull",
        "raw",
        "restoreKatzerData",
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
.field public static final INSTANCE:Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;

.field private static final KATZER_PREF_ID:Ljava/lang/String; = "NOTIFICATION_ID"

.field private static final KATZER_PREF_PID:Ljava/lang/String; = "NOTIFICATION_PID"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;

    invoke-direct {v0}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;-><init>()V

    sput-object v0, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->INSTANCE:Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final hasLiveAlarm(Landroid/content/Context;I)Z
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "id"    # I

    .line 150
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/capacitorjs/plugins/localnotifications/TimedNotificationPublisher;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 151
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x20000000

    .line 152
    .local v1, "flags":I
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_0

    .line 153
    const/high16 v2, 0x2000000

    or-int/2addr v1, v2

    .line 155
    :cond_0
    invoke-static {p1, p2, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method private final migrateFromKatzer(Landroid/content/Context;Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "storage"    # Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;
    .param p3, "manager"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    .line 51
    const-string v0, "NOTIFICATION_ID"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 52
    .local v2, "prefs":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    .line 53
    .local v3, "all":Ljava/util/Map;
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 55
    :cond_0
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .local v5, "key":Ljava/lang/String;
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    .line 56
    .local v6, "value":Ljava/lang/Object;
    instance-of v0, v6, Ljava/lang/String;

    const/4 v7, 0x0

    if-eqz v0, :cond_1

    move-object v0, v6

    check-cast v0, Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v0, v7

    :goto_1
    if-eqz v0, :cond_4

    .line 191
    .local v0, "it":Ljava/lang/String;
    const/4 v8, 0x0

    .line 56
    .local v8, "$i$a$-let-LegacyNotificationMigrator$migrateFromKatzer$json$1":I
    sget-object v9, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->INSTANCE:Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;

    invoke-direct {v9, v0}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->parseJsonOrNull(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .end local v0    # "it":Ljava/lang/String;
    .end local v8    # "$i$a$-let-LegacyNotificationMigrator$migrateFromKatzer$json$1":I
    if-nez v0, :cond_2

    move-object/from16 v10, p3

    goto :goto_0

    :cond_2
    move-object v8, v0

    .line 57
    .local v8, "json":Lorg/json/JSONObject;
    nop

    .line 58
    :try_start_0
    invoke-direct {p0, v8}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->translateFromKatzer(Lorg/json/JSONObject;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 59
    :catch_0
    move-exception v0

    .line 60
    .local v0, "e":Ljava/lang/Exception;
    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/String;

    const-string v10, "LN"

    aput-object v10, v9, v1

    invoke-static {v9}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Skipping unreadable legacy notification "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ": "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/getcapacitor/Logger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    nop

    .line 57
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    nop

    .line 63
    .local v7, "notification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    if-eqz v7, :cond_3

    .line 64
    move-object/from16 v10, p3

    invoke-direct {p0, p2, v10, v7}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->scheduleQuietly(Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)V

    .end local v5    # "key":Ljava/lang/String;
    .end local v6    # "value":Ljava/lang/Object;
    .end local v7    # "notification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v8    # "json":Lorg/json/JSONObject;
    goto :goto_0

    .line 63
    .restart local v5    # "key":Ljava/lang/String;
    .restart local v6    # "value":Ljava/lang/Object;
    .restart local v7    # "notification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .restart local v8    # "json":Lorg/json/JSONObject;
    :cond_3
    move-object/from16 v10, p3

    goto :goto_0

    .line 56
    .end local v7    # "notification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v8    # "json":Lorg/json/JSONObject;
    :cond_4
    move-object/from16 v10, p3

    goto :goto_0

    .line 70
    .end local v5    # "key":Ljava/lang/String;
    .end local v6    # "value":Ljava/lang/Object;
    :cond_5
    move-object/from16 v10, p3

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    const-string v0, "NOTIFICATION_PID"

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 72
    return-void
.end method

.method private final parseJsonOrNull(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2
    .param p1, "raw"    # Ljava/lang/String;

    .line 167
    nop

    .line 168
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 169
    :catch_0
    move-exception v0

    .line 170
    .local v0, "e":Lorg/json/JSONException;
    const/4 v1, 0x0

    move-object v0, v1

    .line 171
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_0
    return-object v0
.end method

.method private final reconcileOwnStorage(Landroid/content/Context;Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "storage"    # Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;
    .param p3, "manager"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    .line 136
    invoke-virtual {p2}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotificationIds()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 137
    .local v1, "idStr":Ljava/lang/String;
    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 138
    .local v2, "id":I
    invoke-virtual {p2, v1}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->getSavedNotification(Ljava/lang/String;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 139
    .local v3, "n":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    :cond_1
    invoke-virtual {v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSchedule()Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 140
    .local v4, "schedule":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;
    :cond_2
    invoke-virtual {v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getCancelled()Z

    move-result v5

    if-nez v5, :cond_0

    .line 143
    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->isPerpetual()Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isTriggered()Z

    move-result v5

    if-nez v5, :cond_0

    .line 144
    :cond_3
    invoke-direct {p0, p1, v2}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->hasLiveAlarm(Landroid/content/Context;I)Z

    move-result v5

    if-nez v5, :cond_0

    .line 145
    invoke-direct {p0, p2, p3, v3}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->scheduleQuietly(Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)V

    .end local v1    # "idStr":Ljava/lang/String;
    .end local v2    # "id":I
    .end local v3    # "n":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .end local v4    # "schedule":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;
    goto :goto_0

    .line 147
    :cond_4
    return-void
.end method

.method private final restoreKatzerData(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "raw"    # Ljava/lang/Object;

    .line 182
    instance-of v0, p1, Ljava/lang/String;

    if-nez v0, :cond_0

    return-object p1

    .line 183
    :cond_0
    nop

    .line 184
    :try_start_0
    new-instance v0, Lorg/json/JSONTokener;

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 185
    :catch_0
    move-exception v0

    .line 186
    .local v0, "e":Lorg/json/JSONException;
    move-object v0, p1

    .line 183
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_0
    nop

    .line 186
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 183
    return-object v0
.end method

.method private final scheduleQuietly(Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;Lcom/capacitorjs/plugins/localnotifications/LocalNotification;)V
    .locals 5
    .param p1, "storage"    # Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;
    .param p2, "manager"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;
    .param p3, "notification"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .line 159
    const/4 v0, 0x0

    invoke-static {p3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;->schedule(Lcom/getcapacitor/PluginCall;Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v0

    .line 160
    .local v0, "ids":Lorg/json/JSONArray;
    if-eqz v0, :cond_0

    .line 161
    invoke-static {p3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;->appendNotifications(Ljava/util/List;)V

    goto :goto_0

    .line 163
    :cond_0
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "LN"

    aput-object v3, v1, v2

    invoke-static {v1}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to (re)schedule migrated notification "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/getcapacitor/Logger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    :goto_0
    return-void
.end method

.method private final translateFromKatzer(Lorg/json/JSONObject;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .locals 17
    .param p1, "json"    # Lorg/json/JSONObject;

    .line 83
    move-object/from16 v0, p1

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_12

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object/from16 v5, p0

    goto/16 :goto_b

    .line 84
    :cond_0
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    .line 86
    .local v2, "id":I
    const-string v4, "trigger"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 87
    .local v4, "trigger":Lorg/json/JSONObject;
    nop

    .line 89
    nop

    .line 87
    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v7, "every"

    if-eqz v4, :cond_4

    move-object v8, v4

    .local v8, "it":Lorg/json/JSONObject;
    const/4 v9, 0x0

    .line 88
    .local v9, "$i$a$-let-LegacyNotificationMigrator$translateFromKatzer$every$1":I
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_1

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_0

    :cond_1
    move-object v10, v3

    .line 87
    .end local v8    # "it":Lorg/json/JSONObject;
    .end local v9    # "$i$a$-let-LegacyNotificationMigrator$translateFromKatzer$every$1":I
    :goto_0
    nop

    .line 89
    if-eqz v10, :cond_4

    .line 87
    nop

    .line 89
    move-object v8, v10

    .line 191
    .local v8, "it":Ljava/lang/String;
    const/4 v9, 0x0

    .line 89
    .local v9, "$i$a$-takeIf-LegacyNotificationMigrator$translateFromKatzer$every$2":I
    move-object v11, v8

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_2

    move v11, v5

    goto :goto_1

    :cond_2
    move v11, v6

    .end local v8    # "it":Ljava/lang/String;
    .end local v9    # "$i$a$-takeIf-LegacyNotificationMigrator$translateFromKatzer$every$2":I
    :goto_1
    if-eqz v11, :cond_3

    goto :goto_2

    :cond_3
    move-object v10, v3

    goto :goto_2

    .line 87
    :cond_4
    move-object v10, v3

    :goto_2
    nop

    .line 90
    .local v10, "every":Ljava/lang/String;
    nop

    .line 92
    nop

    .line 90
    const-string v8, "at"

    if-eqz v4, :cond_8

    move-object v9, v4

    .local v9, "it":Lorg/json/JSONObject;
    const/4 v11, 0x0

    .line 91
    .local v11, "$i$a$-let-LegacyNotificationMigrator$translateFromKatzer$atMillis$1":I
    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v12

    const-wide/16 v13, 0x0

    if-eqz v12, :cond_5

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_5

    invoke-virtual {v9, v8, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    goto :goto_3

    :cond_5
    move-object v12, v3

    .line 90
    .end local v9    # "it":Lorg/json/JSONObject;
    .end local v11    # "$i$a$-let-LegacyNotificationMigrator$translateFromKatzer$atMillis$1":I
    :goto_3
    nop

    .line 92
    if-eqz v12, :cond_8

    .line 90
    nop

    .line 92
    move-object v9, v12

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v15

    .line 191
    .local v15, "it":J
    const/4 v9, 0x0

    .line 92
    .local v9, "$i$a$-takeIf-LegacyNotificationMigrator$translateFromKatzer$atMillis$2":I
    cmp-long v11, v15, v13

    if-lez v11, :cond_6

    move v9, v5

    goto :goto_4

    :cond_6
    move v9, v6

    .end local v9    # "$i$a$-takeIf-LegacyNotificationMigrator$translateFromKatzer$atMillis$2":I
    .end local v15    # "it":J
    :goto_4
    if-eqz v9, :cond_7

    goto :goto_5

    :cond_7
    move-object v12, v3

    goto :goto_5

    .line 90
    :cond_8
    move-object v12, v3

    :goto_5
    nop

    .line 94
    .local v12, "atMillis":Ljava/lang/Long;
    new-instance v9, Lcom/getcapacitor/JSObject;

    invoke-direct {v9}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 95
    .local v9, "schedule":Lcom/getcapacitor/JSObject;
    nop

    .line 96
    if-eqz v10, :cond_9

    invoke-virtual {v9, v7, v10}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    goto :goto_6

    .line 97
    :cond_9
    if-eqz v12, :cond_11

    .line 98
    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    cmp-long v7, v13, v15

    if-gtz v7, :cond_a

    .line 99
    return-object v3

    .line 101
    :cond_a
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v7, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    invoke-direct {v3, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 102
    .local v3, "sdf":Ljava/text/SimpleDateFormat;
    const-string v7, "UTC"

    invoke-static {v7}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 103
    new-instance v7, Ljava/util/Date;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-direct {v7, v13, v14}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v8, v7}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 108
    .end local v3    # "sdf":Ljava/text/SimpleDateFormat;
    :goto_6
    new-instance v3, Lcom/getcapacitor/JSObject;

    invoke-direct {v3}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 109
    .local v3, "built":Lcom/getcapacitor/JSObject;
    invoke-virtual {v3, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 110
    const-string v1, "title"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_7

    :cond_b
    const-string v7, " "

    :goto_7
    invoke-virtual {v3, v1, v7}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 111
    const-string v1, "text"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_c

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    :cond_c
    const-string v1, ""

    :goto_8
    const-string v7, "body"

    invoke-virtual {v3, v7, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 116
    const-string v1, "sound"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 117
    .local v7, "soundValue":Ljava/lang/Object;
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_e

    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_d

    goto :goto_9

    :cond_d
    move v5, v6

    :goto_9
    if-eqz v5, :cond_e

    .line 118
    move-object v5, v7

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v1, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 121
    :cond_e
    const-string v1, "badge"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_f

    .line 122
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 123
    .local v5, "badge":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_f

    move-object v6, v5

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    invoke-virtual {v3, v1, v6}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 126
    .end local v5    # "badge":Ljava/lang/Object;
    :cond_f
    const-string v1, "data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_10

    .line 127
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v5, "get(...)"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v5, p0

    invoke-direct {v5, v1}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->restoreKatzerData(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v6, "extra"

    invoke-virtual {v3, v6, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    goto :goto_a

    .line 126
    :cond_10
    move-object/from16 v5, p0

    .line 130
    :goto_a
    const-string v1, "schedule"

    invoke-virtual {v3, v1, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 132
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;

    invoke-virtual {v1, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;->buildNotificationFromJSObject(Lcom/getcapacitor/JSObject;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v1

    return-object v1

    .line 105
    .end local v3    # "built":Lcom/getcapacitor/JSObject;
    .end local v7    # "soundValue":Ljava/lang/Object;
    :cond_11
    move-object/from16 v5, p0

    return-object v3

    .line 83
    .end local v2    # "id":I
    .end local v4    # "trigger":Lorg/json/JSONObject;
    .end local v9    # "schedule":Lcom/getcapacitor/JSObject;
    .end local v10    # "every":Ljava/lang/String;
    .end local v12    # "atMillis":Ljava/lang/Long;
    :cond_12
    move-object/from16 v5, p0

    :goto_b
    return-object v3
.end method


# virtual methods
.method public final run(Landroid/content/Context;Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "storage"    # Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;
    .param p3, "manager"    # Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;

    const-string v0, "LN"

    const-string v1, "context"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "storage"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "manager"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    nop

    .line 39
    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->migrateFromKatzer(Landroid/content/Context;Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 40
    :catch_0
    move-exception v3

    .line 41
    .local v3, "e":Ljava/lang/Exception;
    new-array v4, v2, [Ljava/lang/String;

    aput-object v0, v4, v1

    invoke-static {v4}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Legacy katzer migration failed, continuing without it: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/getcapacitor/Logger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_0
    nop

    .line 44
    :try_start_1
    invoke-direct {p0, p1, p2, p3}, Lcom/capacitorjs/plugins/localnotifications/LegacyNotificationMigrator;->reconcileOwnStorage(Landroid/content/Context;Lcom/capacitorjs/plugins/localnotifications/NotificationStorage;Lcom/capacitorjs/plugins/localnotifications/LocalNotificationManager;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 45
    :catch_1
    move-exception v3

    .line 46
    .restart local v3    # "e":Ljava/lang/Exception;
    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-static {v2}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Sibling-plugin reconciliation failed, continuing without it: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/getcapacitor/Logger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method
