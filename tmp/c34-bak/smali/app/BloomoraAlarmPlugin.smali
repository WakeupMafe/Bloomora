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

.method private static readInt(Lcom/getcapacitor/JSObject;Ljava/lang/String;I)I
    .registers 4

    if-eqz p0, :cond_2b

    .line 391
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_2b

    .line 393
    :cond_f
    :try_start_f
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_17} :catch_18

    return p0

    .line 397
    :catch_18
    :try_start_18
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->getDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1c} :catch_1e

    double-to-int p0, p0

    return p0

    .line 401
    :catch_1e
    :try_start_1e
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_2a} :catch_2b

    return p0

    :catch_2b
    :cond_2b
    :goto_2b
    return p2
.end method

.method private static readLong(Lcom/getcapacitor/JSObject;Ljava/lang/String;J)J
    .registers 5

    if-eqz p0, :cond_27

    .line 408
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_27

    .line 410
    :cond_f
    :try_start_f
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->getDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_15

    double-to-long p0, p0

    return-wide p0

    .line 414
    :catch_15
    :try_start_15
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->getLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_19} :catch_1a

    return-wide p0

    .line 418
    :catch_1a
    :try_start_1a
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_26} :catch_27

    return-wide p0

    :catch_27
    :cond_27
    :goto_27
    return-wide p2
.end method

.method private static readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p0, :cond_16

    .line 425
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_16

    .line 427
    :cond_f
    :try_start_f
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_16

    if-eqz p0, :cond_16

    move-object p2, p0

    :catch_16
    :cond_16
    :goto_16
    return-object p2
.end method


# virtual methods
.method public armTabata(Lcom/getcapacitor/PluginCall;)V
    .registers 8
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "events"

    .line 344
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    if-eqz v0, :cond_4a

    .line 345
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->length()I

    move-result v1

    if-nez v1, :cond_f

    goto :goto_4a

    .line 349
    :cond_f
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "name"

    const-string v3, "Tabata"

    .line 350
    invoke-static {v1, v2, v3}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_28

    const-string v5, "muted"

    .line 351
    invoke-virtual {v1, v5, v4}, Lcom/getcapacitor/JSObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_28

    move v4, v3

    .line 353
    :cond_28
    :try_start_28
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v2, v4}, Lco/bloomora/app/BloomoraTabataService;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 354
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v1, "armed"

    .line 355
    invoke-virtual {v0, v1, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 356
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_40} :catch_41

    goto :goto_49

    :catch_41
    move-exception v0

    .line 358
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_49
    return-void

    :cond_4a
    :goto_4a
    const-string v0, "events required"

    .line 346
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public armTimer(Lcom/getcapacitor/PluginCall;)V
    .registers 20
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    move-object/from16 v1, p1

    .line 291
    invoke-virtual/range {p1 .. p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v0

    const/4 v2, -0x1

    const-string v3, "id"

    .line 292
    invoke-static {v0, v3, v2}, Lco/bloomora/app/BloomoraAlarmPlugin;->readInt(Lcom/getcapacitor/JSObject;Ljava/lang/String;I)I

    move-result v2

    const-wide/16 v4, -0x1

    const-string v14, "at"

    .line 293
    invoke-static {v0, v14, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readLong(Lcom/getcapacitor/JSObject;Ljava/lang/String;J)J

    move-result-wide v12

    if-lez v2, :cond_7b

    const-wide/16 v4, 0x0

    cmp-long v4, v12, v4

    if-gtz v4, :cond_1e

    goto :goto_7b

    :cond_1e
    const-string v4, "title"

    const-string v5, "Pomodoro en curso"

    .line 298
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v4, "body"

    const-string v5, "Bloomora sigue contando en segundo plano"

    .line 299
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v4, "endTitle"

    const-string v5, "Tiempo terminado"

    .line 300
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v4, "endBody"

    const-string v5, "Abre Bloomora para continuar"

    .line 301
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v4, "kind"

    const-string v5, "pomodoro"

    .line 302
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v4, "url"

    const-string v5, "/app/pomodoro"

    .line 303
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 306
    :try_start_4e
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v4

    move v5, v2

    move-wide v6, v12

    move-wide/from16 v16, v12

    move-object v12, v15

    move-object v13, v0

    .line 305
    invoke-static/range {v4 .. v13}, Lco/bloomora/app/BloomoraTimerService;->start(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v4, "armed"

    const/4 v5, 0x1

    .line 308
    invoke-virtual {v0, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 309
    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-wide/from16 v2, v16

    .line 310
    invoke-virtual {v0, v14, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    .line 311
    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_71} :catch_72

    goto :goto_7a

    :catch_72
    move-exception v0

    .line 313
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_7a
    return-void

    :cond_7b
    :goto_7b
    if-eqz v0, :cond_82

    .line 295
    invoke-virtual {v0}, Lcom/getcapacitor/JSObject;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_84

    :cond_82
    const-string v0, "null"

    :goto_84
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "id and at required; got "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public canScheduleExact(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 99
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 100
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lco/bloomora/app/BloomoraAlarmScheduler;->canScheduleExact(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "value"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 101
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public cancel(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "ids"

    .line 76
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    if-eqz v0, :cond_21

    const/4 v1, 0x0

    .line 78
    :goto_9
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 80
    :try_start_f
    invoke-virtual {v0, v1}, Lcom/getcapacitor/JSArray;->getInt(I)I

    move-result v2

    .line 81
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1a} :catch_1a

    :catch_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 85
    :cond_1d
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void

    :cond_21
    const-string v0, "id"

    .line 88
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_2f

    const-string v0, "id or ids required"

    .line 90
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 93
    :cond_2f
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v1, v0}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V

    .line 94
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method

.method public consumeTabataStop(Lcom/getcapacitor/PluginCall;)V
    .registers 8
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 380
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "bloomora_tabata"

    const/4 v2, 0x0

    .line 381
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "stopped_at"

    const-wide/16 v2, 0x0

    .line 383
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v2, v4, v2

    if-lez v2, :cond_22

    .line 384
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 385
    :cond_22
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v1, "stoppedAt"

    .line 386
    invoke-virtual {v0, v1, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    .line 387
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public disarmTabata(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 364
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lco/bloomora/app/BloomoraTabataService;->stop(Landroid/content/Context;)V

    .line 365
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method

.method public disarmTimer(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 320
    :try_start_0
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v1, "id"

    const/4 v2, -0x1

    .line 321
    invoke-static {v0, v1, v2}, Lco/bloomora/app/BloomoraAlarmPlugin;->readInt(Lcom/getcapacitor/JSObject;Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_14

    .line 323
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V

    :cond_14
    const-string v0, "ids"

    .line 325
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    if-eqz v0, :cond_31

    const/4 v1, 0x0

    .line 327
    :goto_1d
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->length()I

    move-result v2
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_3c

    if-ge v1, v2, :cond_31

    .line 329
    :try_start_23
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v1}, Lcom/getcapacitor/JSArray;->getInt(I)I

    move-result v3

    invoke-static {v2, v3}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2e} :catch_2e

    :catch_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 334
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lco/bloomora/app/BloomoraTimerService;->stop(Landroid/content/Context;)V

    .line 335
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_3b} :catch_3c

    goto :goto_44

    :catch_3c
    move-exception v0

    .line 337
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_44
    return-void
.end method

.method public getPermissionStatus(Lcom/getcapacitor/PluginCall;)V
    .registers 10
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "notification"

    .line 198
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 199
    new-instance v2, Lcom/getcapacitor/JSObject;

    invoke-direct {v2}, Lcom/getcapacitor/JSObject;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 203
    :try_start_d
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    if-lt v5, v6, :cond_1d

    const-string v5, "android.permission.POST_NOTIFICATIONS"

    .line 205
    invoke-virtual {v1, v5}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_30

    :cond_1b
    move v5, v4

    goto :goto_31

    .line 210
    :cond_1d
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationManager;

    if-eqz v5, :cond_1b

    .line 211
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x18

    if-lt v6, v7, :cond_1b

    .line 212
    invoke-virtual {v5}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v5
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_2f} :catch_30

    goto :goto_31

    :catch_30
    :cond_30
    move v5, v3

    :goto_31
    const-string v6, "notifications"

    .line 218
    invoke-virtual {v2, v6, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    const-string v5, "exactAlarms"

    .line 219
    invoke-static {v1}, Lco/bloomora/app/BloomoraAlarmScheduler;->canScheduleExact(Landroid/content/Context;)Z

    move-result v6

    invoke-virtual {v2, v5, v6}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 223
    :try_start_3f
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x22

    if-lt v5, v6, :cond_53

    .line 226
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_55

    .line 227
    invoke-virtual {v0}, Landroid/app/NotificationManager;->canUseFullScreenIntent()Z

    move-result v0
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_51} :catch_55

    if-eqz v0, :cond_55

    :cond_53
    move v0, v4

    goto :goto_56

    :catch_55
    :cond_55
    move v0, v3

    :goto_56
    const-string v5, "fullScreenIntent"

    .line 232
    invoke-virtual {v2, v5, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 237
    :try_start_5b
    invoke-static {v1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5f} :catch_60

    goto :goto_61

    :catch_60
    move v0, v3

    :goto_61
    const-string v5, "overlay"

    .line 242
    invoke-virtual {v2, v5, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    :try_start_66
    const-string v0, "power"

    .line 248
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-eqz v0, :cond_7b

    .line 249
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_78} :catch_7b

    if-eqz v0, :cond_7b

    move v3, v4

    :catch_7b
    :cond_7b
    const-string v0, "battery"

    .line 254
    invoke-virtual {v2, v0, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 256
    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public isIgnoringBatteryOptimizations(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const/4 v0, 0x0

    .line 145
    :try_start_1
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "power"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    if-eqz v1, :cond_1e

    .line 146
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v1
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1b} :catch_1e

    if-eqz v1, :cond_1e

    const/4 v0, 0x1

    .line 151
    :catch_1e
    :cond_1e
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v2, "value"

    .line 152
    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 153
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public openAppSettings(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "package:"

    .line 183
    :try_start_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 187
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 188
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 189
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_33} :catch_34

    goto :goto_3c

    :catch_34
    move-exception v0

    .line 191
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_3c
    return-void
.end method

.method public openExactAlarmSettings(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "package:"

    .line 107
    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_36

    .line 108
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 112
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 113
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 115
    :cond_36
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_39} :catch_3a

    goto :goto_42

    :catch_3a
    move-exception v0

    .line 117
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_42
    return-void
.end method

.method public openFullScreenIntentSettings(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "package:"

    .line 124
    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_36

    .line 125
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_USE_FULL_SCREEN_INTENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 128
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 129
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 130
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 132
    :cond_36
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_39} :catch_3a

    goto :goto_42

    :catch_3a
    move-exception v0

    .line 134
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_42
    return-void
.end method

.method public openOverlaySettings(Lcom/getcapacitor/PluginCall;)V
    .registers 7
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "package:"

    const/high16 v1, 0x10000000

    .line 263
    :try_start_4
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 266
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 267
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 268
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 269
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_33} :catch_34

    goto :goto_6c

    .line 272
    :catch_34
    :try_start_34
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 275
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 276
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 277
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 278
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_63} :catch_64

    goto :goto_6c

    :catch_64
    move-exception v0

    .line 280
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_6c
    return-void
.end method

.method public requestIgnoreBatteryOptimizations(Lcom/getcapacitor/PluginCall;)V
    .registers 7
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "package:"

    const/high16 v1, 0x10000000

    .line 159
    :try_start_4
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 162
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 163
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 164
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 165
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_33} :catch_34

    goto :goto_51

    .line 168
    :catch_34
    :try_start_34
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 171
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 172
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 173
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_48} :catch_49

    goto :goto_51

    :catch_49
    move-exception v0

    .line 175
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_51
    return-void
.end method

.method public schedule(Lcom/getcapacitor/PluginCall;)V
    .registers 31
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    move-object/from16 v0, p1

    const-string v1, "alarms"

    .line 19
    invoke-virtual {v0, v1}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v1

    const-string v2, "scheduled"

    const-string v3, "rutinaId"

    const-string v4, "snoozeCount"

    const-string v5, "kind"

    const-string v6, "url"

    const-string v7, "body"

    const-string v8, "\u00c2\u00a1Recuerda!"

    const-string v9, "title"

    const-string v10, "at"

    const-string v11, "id"

    const-string v12, ""

    const/4 v13, 0x0

    if-nez v1, :cond_70

    .line 22
    invoke-virtual {v0, v11}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 23
    invoke-virtual {v0, v10}, Lcom/getcapacitor/PluginCall;->getDouble(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v10

    .line 24
    invoke-virtual {v0, v9, v8}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 25
    invoke-virtual {v0, v7, v12}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 26
    invoke-virtual {v0, v6, v12}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 27
    invoke-virtual {v0, v5, v12}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 28
    invoke-virtual/range {p1 .. p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v5

    invoke-static {v5, v4, v13}, Lco/bloomora/app/BloomoraAlarmPlugin;->readInt(Lcom/getcapacitor/JSObject;Ljava/lang/String;I)I

    move-result v22

    .line 29
    invoke-virtual/range {p1 .. p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v4

    invoke-static {v4, v3, v13}, Lco/bloomora/app/BloomoraAlarmPlugin;->readInt(Lcom/getcapacitor/JSObject;Ljava/lang/String;I)I

    move-result v23

    if-eqz v1, :cond_6a

    if-nez v10, :cond_4e

    goto :goto_6a

    .line 35
    :cond_4e
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v14

    .line 36
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 37
    invoke-virtual {v10}, Ljava/lang/Double;->longValue()J

    move-result-wide v16

    .line 34
    invoke-static/range {v14 .. v23}, Lco/bloomora/app/BloomoraAlarmScheduler;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 44
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    const/4 v3, 0x1

    .line 45
    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 46
    invoke-virtual {v0, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void

    :cond_6a
    :goto_6a
    const-string v1, "id and at required"

    .line 31
    invoke-virtual {v0, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    :cond_70
    move v14, v13

    move v15, v14

    .line 51
    :goto_72
    invoke-virtual {v1}, Lcom/getcapacitor/JSArray;->length()I

    move-result v13

    if-ge v14, v13, :cond_bc

    .line 53
    :try_start_78
    invoke-virtual {v1, v14}, Lcom/getcapacitor/JSArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 54
    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_80} :catch_ae

    move-object/from16 v27, v1

    .line 55
    :try_start_82
    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-long v0, v0

    .line 56
    invoke-virtual {v13, v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 57
    invoke-virtual {v13, v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    .line 58
    invoke-virtual {v13, v6, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 59
    invoke-virtual {v13, v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_97} :catch_b0

    move-object/from16 v28, v5

    const/4 v5, 0x0

    .line 60
    :try_start_9a
    invoke-virtual {v13, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v25

    .line 61
    invoke-virtual {v13, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v26

    .line 63
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v17

    move-wide/from16 v19, v0

    .line 62
    invoke-static/range {v17 .. v26}, Lco/bloomora/app/BloomoraAlarmScheduler;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_9a .. :try_end_ab} :catch_b3

    add-int/lit8 v15, v15, 0x1

    goto :goto_b3

    :catch_ae
    move-object/from16 v27, v1

    :catch_b0
    move-object/from16 v28, v5

    const/4 v5, 0x0

    :catch_b3
    :goto_b3
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, v27

    move-object/from16 v5, v28

    goto :goto_72

    .line 69
    :cond_bc
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 70
    invoke-virtual {v0, v2, v15}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-object/from16 v1, p1

    .line 71
    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public setTabataMuted(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 370
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    const-string v2, "muted"

    .line 371
    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v1, 0x1

    .line 372
    :cond_10
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lco/bloomora/app/BloomoraTabataService;->setMuted(Landroid/content/Context;Z)V

    .line 373
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method
