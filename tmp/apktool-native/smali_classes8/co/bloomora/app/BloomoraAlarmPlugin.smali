.class public Lco/bloomora/app/BloomoraAlarmPlugin;
.super Lcom/getcapacitor/Plugin;
.source "BloomoraAlarmPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "BloomoraAlarm"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method


# virtual methods
.method public canScheduleExact(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 86
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 87
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lco/bloomora/app/BloomoraAlarmScheduler;->canScheduleExact(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "value"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 88
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 89
    return-void
.end method

.method public cancel(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 63
    const-string v0, "ids"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    .line 64
    if-eqz v0, :cond_23

    .line 65
    const/4 v1, 0x0

    :goto_9
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 67
    :try_start_f
    invoke-virtual {v0, v1}, Lcom/getcapacitor/JSArray;->getInt(I)I

    move-result v2

    .line 68
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1a} :catch_1b

    .line 70
    goto :goto_1c

    .line 69
    :catch_1b
    move-exception v2

    .line 65
    :goto_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 72
    :cond_1f
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 73
    return-void

    .line 75
    :cond_23
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 76
    if-nez v0, :cond_31

    .line 77
    const-string v0, "id or ids required"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 78
    return-void

    .line 80
    :cond_31
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v1, v0}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V

    .line 81
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 82
    return-void
.end method

.method public openExactAlarmSettings(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 94
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_3b

    .line 95
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 98
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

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

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 99
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 100
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 102
    :cond_3b
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3e} :catch_3f

    .line 105
    goto :goto_47

    .line 103
    :catch_3f
    move-exception v0

    .line 104
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 106
    :goto_47
    return-void
.end method

.method public openFullScreenIntentSettings(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 111
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_3b

    .line 112
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_USE_FULL_SCREEN_INTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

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

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 116
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 117
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 119
    :cond_3b
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3e} :catch_3f

    .line 122
    goto :goto_47

    .line 120
    :catch_3f
    move-exception v0

    .line 121
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 123
    :goto_47
    return-void
.end method

.method public schedule(Lcom/getcapacitor/PluginCall;)V
    .registers 25
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 19
    move-object/from16 v1, p1

    const-string v0, "alarms"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v2

    .line 20
    const-string v3, "scheduled"

    const-string v4, "kind"

    const-string v5, "url"

    const-string v6, "body"

    const-string v7, "\u00a1Recuerda!"

    const-string v8, "title"

    const-string v9, "at"

    const-string v10, "id"

    const-string v11, ""

    if-nez v2, :cond_5c

    .line 22
    invoke-virtual {v1, v10}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 23
    invoke-virtual {v1, v9}, Lcom/getcapacitor/PluginCall;->getDouble(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    .line 24
    invoke-virtual {v1, v8, v7}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 25
    invoke-virtual {v1, v6, v11}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 26
    invoke-virtual {v1, v5, v11}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 27
    invoke-virtual {v1, v4, v11}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 28
    if-eqz v0, :cond_56

    if-nez v2, :cond_39

    goto :goto_56

    .line 32
    :cond_39
    nop

    .line 33
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v2}, Ljava/lang/Double;->longValue()J

    move-result-wide v14

    .line 32
    invoke-static/range {v12 .. v19}, Lco/bloomora/app/BloomoraAlarmScheduler;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 35
    const/4 v2, 0x1

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 36
    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 37
    return-void

    .line 29
    :cond_56
    :goto_56
    const-string v0, "id and at required"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 30
    return-void

    .line 40
    :cond_5c
    nop

    .line 41
    const/4 v0, 0x0

    move v12, v0

    move v13, v12

    :goto_60
    invoke-virtual {v2}, Lcom/getcapacitor/JSArray;->length()I

    move-result v0

    if-ge v12, v0, :cond_9d

    .line 43
    :try_start_66
    invoke-virtual {v2, v12}, Lcom/getcapacitor/JSArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 44
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_6e} :catch_93

    .line 45
    move-object/from16 v22, v2

    :try_start_70
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-long v1, v1

    .line 46
    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 47
    invoke-virtual {v0, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 48
    invoke-virtual {v0, v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 49
    invoke-virtual {v0, v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 50
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v14

    move-wide/from16 v16, v1

    invoke-static/range {v14 .. v21}, Lco/bloomora/app/BloomoraAlarmScheduler;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_8e} :catch_91

    .line 51
    add-int/lit8 v13, v13, 0x1

    .line 54
    goto :goto_96

    .line 52
    :catch_91
    move-exception v0

    goto :goto_96

    :catch_93
    move-exception v0

    move-object/from16 v22, v2

    .line 41
    :goto_96
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v22

    goto :goto_60

    .line 56
    :cond_9d
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 57
    invoke-virtual {v0, v3, v13}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 58
    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 59
    return-void
.end method
