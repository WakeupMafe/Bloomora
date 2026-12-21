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

    .line 445
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_2b

    .line 447
    :cond_f
    :try_start_f
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_17} :catch_18

    return p0

    .line 451
    :catch_18
    :try_start_18
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->getDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1c} :catch_1e

    double-to-int p0, p0

    return p0

    .line 455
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

    .line 462
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_27

    .line 464
    :cond_f
    :try_start_f
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->getDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_15

    double-to-long p0, p0

    return-wide p0

    .line 468
    :catch_15
    :try_start_15
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->getLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_19} :catch_1a

    return-wide p0

    .line 472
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

    .line 479
    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0, p1}, Lcom/getcapacitor/JSObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_16

    .line 481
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

    .line 398
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    if-eqz v0, :cond_4a

    .line 399
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->length()I

    move-result v1

    if-nez v1, :cond_f

    goto :goto_4a

    .line 403
    :cond_f
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "name"

    const-string v3, "Tabata"

    .line 404
    invoke-static {v1, v2, v3}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_28

    const-string v5, "muted"

    .line 405
    invoke-virtual {v1, v5, v4}, Lcom/getcapacitor/JSObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_28

    move v4, v3

    .line 407
    :cond_28
    :try_start_28
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v2, v4}, Lco/bloomora/app/BloomoraTabataService;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 408
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v1, "armed"

    .line 409
    invoke-virtual {v0, v1, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 410
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_40} :catch_41

    goto :goto_49

    :catch_41
    move-exception v0

    .line 412
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_49
    return-void

    :cond_4a
    :goto_4a
    const-string v0, "events required"

    .line 400
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public armTimer(Lcom/getcapacitor/PluginCall;)V
    .registers 20
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    move-object/from16 v1, p1

    .line 345
    invoke-virtual/range {p1 .. p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v0

    const/4 v2, -0x1

    const-string v3, "id"

    .line 346
    invoke-static {v0, v3, v2}, Lco/bloomora/app/BloomoraAlarmPlugin;->readInt(Lcom/getcapacitor/JSObject;Ljava/lang/String;I)I

    move-result v2

    const-wide/16 v4, -0x1

    const-string v14, "at"

    .line 347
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

    .line 352
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v4, "body"

    const-string v5, "Bloomora sigue contando en segundo plano"

    .line 353
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v4, "endTitle"

    const-string v5, "Tiempo terminado"

    .line 354
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v4, "endBody"

    const-string v5, "Abre Bloomora para continuar"

    .line 355
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v4, "kind"

    const-string v5, "pomodoro"

    .line 356
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v4, "url"

    const-string v5, "/app/pomodoro"

    .line 357
    invoke-static {v0, v4, v5}, Lco/bloomora/app/BloomoraAlarmPlugin;->readString(Lcom/getcapacitor/JSObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 360
    :try_start_4e
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v4

    move v5, v2

    move-wide v6, v12

    move-wide/from16 v16, v12

    move-object v12, v15

    move-object v13, v0

    .line 359
    invoke-static/range {v4 .. v13}, Lco/bloomora/app/BloomoraTimerService;->start(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v4, "armed"

    const/4 v5, 0x1

    .line 362
    invoke-virtual {v0, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 363
    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-wide/from16 v2, v16

    .line 364
    invoke-virtual {v0, v14, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    .line 365
    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_71} :catch_72

    goto :goto_7a

    :catch_72
    move-exception v0

    .line 367
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_7a
    return-void

    :cond_7b
    :goto_7b
    if-eqz v0, :cond_82

    .line 349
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

    .line 153
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 154
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lco/bloomora/app/BloomoraAlarmScheduler;->canScheduleExact(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "value"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 155
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public cancel(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "ids"

    .line 130
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    if-eqz v0, :cond_21

    const/4 v1, 0x0

    .line 132
    :goto_9
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 134
    :try_start_f
    invoke-virtual {v0, v1}, Lcom/getcapacitor/JSArray;->getInt(I)I

    move-result v2

    .line 135
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1a} :catch_1a

    :catch_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 139
    :cond_1d
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void

    :cond_21
    const-string v0, "id"

    .line 142
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_2f

    const-string v0, "id or ids required"

    .line 144
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 147
    :cond_2f
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v1, v0}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V

    .line 148
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method

.method public cancelAllExcept(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 95
    :try_start_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const-string v1, "ids"

    .line 96
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v1

    if-eqz v1, :cond_22

    const/4 v2, 0x0

    .line 98
    :goto_e
    invoke-virtual {v1}, Lcom/getcapacitor/JSArray;->length()I

    move-result v3
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_49

    if-ge v2, v3, :cond_22

    .line 100
    :try_start_14
    invoke-virtual {v1, v2}, Lcom/getcapacitor/JSArray;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_1f} :catch_1f

    :catch_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_22
    :try_start_22
    const-string v1, "id"

    .line 105
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 106
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_33

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_33
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancelAllExcept(Landroid/content/Context;Ljava/util/Set;)I

    move-result v0

    .line 108
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v2, "cancelled"

    .line 109
    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 110
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_48} :catch_49

    goto :goto_5a

    :catch_49
    move-exception v0

    .line 112
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_55

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_57

    :cond_55
    const-string v0, "cancelAllExcept failed"

    :goto_57
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_5a
    return-void
.end method

.method public consumeTabataStop(Lcom/getcapacitor/PluginCall;)V
    .registers 8
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 434
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "bloomora_tabata"

    const/4 v2, 0x0

    .line 435
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "stopped_at"

    const-wide/16 v2, 0x0

    .line 437
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v2, v4, v2

    if-lez v2, :cond_22

    .line 438
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 439
    :cond_22
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v1, "stoppedAt"

    .line 440
    invoke-virtual {v0, v1, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    .line 441
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public disarmTabata(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 418
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lco/bloomora/app/BloomoraTabataService;->stop(Landroid/content/Context;)V

    .line 419
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method

.method public disarmTimer(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 374
    :try_start_0
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v1, "id"

    const/4 v2, -0x1

    .line 375
    invoke-static {v0, v1, v2}, Lco/bloomora/app/BloomoraAlarmPlugin;->readInt(Lcom/getcapacitor/JSObject;Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_14

    .line 377
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V

    :cond_14
    const-string v0, "ids"

    .line 379
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    if-eqz v0, :cond_31

    const/4 v1, 0x0

    .line 381
    :goto_1d
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->length()I

    move-result v2
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_3c

    if-ge v1, v2, :cond_31

    .line 383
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

    .line 388
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lco/bloomora/app/BloomoraTimerService;->stop(Landroid/content/Context;)V

    .line 389
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_3b} :catch_3c

    goto :goto_44

    :catch_3c
    move-exception v0

    .line 391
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

    .line 252
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 253
    new-instance v2, Lcom/getcapacitor/JSObject;

    invoke-direct {v2}, Lcom/getcapacitor/JSObject;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 257
    :try_start_d
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    if-lt v5, v6, :cond_1d

    const-string v5, "android.permission.POST_NOTIFICATIONS"

    .line 259
    invoke-virtual {v1, v5}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_30

    :cond_1b
    move v5, v4

    goto :goto_31

    .line 264
    :cond_1d
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationManager;

    if-eqz v5, :cond_1b

    .line 265
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x18

    if-lt v6, v7, :cond_1b

    .line 266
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

    .line 272
    invoke-virtual {v2, v6, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    const-string v5, "exactAlarms"

    .line 273
    invoke-static {v1}, Lco/bloomora/app/BloomoraAlarmScheduler;->canScheduleExact(Landroid/content/Context;)Z

    move-result v6

    invoke-virtual {v2, v5, v6}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 277
    :try_start_3f
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x22

    if-lt v5, v6, :cond_53

    .line 280
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_55

    .line 281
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

    .line 286
    invoke-virtual {v2, v5, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 291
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

    .line 296
    invoke-virtual {v2, v5, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    :try_start_66
    const-string v0, "power"

    .line 302
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-eqz v0, :cond_7b

    .line 303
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

    .line 308
    invoke-virtual {v2, v0, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 310
    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public getScheduledCount(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 120
    :try_start_0
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v1, "value"

    .line 121
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lco/bloomora/app/BloomoraAlarmScheduler;->getScheduledCount(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 122
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    goto :goto_27

    :catch_16
    move-exception v0

    .line 124
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_24

    :cond_22
    const-string v0, "getScheduledCount failed"

    :goto_24
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_27
    return-void
.end method

.method public isIgnoringBatteryOptimizations(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const/4 v0, 0x0

    .line 199
    :try_start_1
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "power"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    if-eqz v1, :cond_1e

    .line 200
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

    .line 205
    :catch_1e
    :cond_1e
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v2, "value"

    .line 206
    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 207
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public load()V
    .registers 4

    .line 21
    :try_start_0
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 23
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lco/bloomora/app/BloomoraAlarmScheduler;->trimToGlobalCap(Landroid/content/Context;)I
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_16

    :catch_e
    move-exception v0

    const-string v1, "BloomoraAlarm"

    const-string v2, "load trim failed"

    .line 26
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_16
    :goto_16
    return-void
.end method

.method public openAppSettings(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "package:"

    .line 237
    :try_start_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 240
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

    .line 241
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 242
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 243
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_33} :catch_34

    goto :goto_3c

    :catch_34
    move-exception v0

    .line 245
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

    .line 161
    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_36

    .line 162
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 165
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

    .line 166
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 167
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 169
    :cond_36
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_39} :catch_3a

    goto :goto_42

    :catch_3a
    move-exception v0

    .line 171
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

    .line 178
    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_36

    .line 179
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_USE_FULL_SCREEN_INTENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 182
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

    .line 183
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 184
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 186
    :cond_36
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_39} :catch_3a

    goto :goto_42

    :catch_3a
    move-exception v0

    .line 188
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

    .line 317
    :try_start_4
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 320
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

    .line 321
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 322
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 323
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_33} :catch_34

    goto :goto_6c

    .line 326
    :catch_34
    :try_start_34
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 329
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

    .line 330
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 331
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 332
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_63} :catch_64

    goto :goto_6c

    :catch_64
    move-exception v0

    .line 334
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

    .line 213
    :try_start_4
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 216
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

    .line 217
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 218
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 219
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_33} :catch_34

    goto :goto_51

    .line 222
    :catch_34
    :try_start_34
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 225
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 226
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 227
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_48} :catch_49

    goto :goto_51

    :catch_49
    move-exception v0

    .line 229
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

    move-object/from16 v1, p1

    :try_start_2
    const-string v0, "alarms"

    .line 33
    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_8} :catch_ce

    const-string v2, "rutinaId"

    const-string v3, "snoozeCount"

    const-string v4, "kind"

    const-string v5, "url"

    const-string v6, "body"

    const-string v7, "\u00a1Recuerda!"

    const-string v8, "scheduled"

    const-string v9, "title"

    const-string v10, "at"

    const-string v11, "id"

    const-string v12, ""

    const/4 v13, 0x0

    if-nez v0, :cond_70

    .line 36
    :try_start_21
    invoke-virtual {v1, v11}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 37
    invoke-virtual {v1, v10}, Lcom/getcapacitor/PluginCall;->getDouble(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v10

    .line 38
    invoke-virtual {v1, v9, v7}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 39
    invoke-virtual {v1, v6, v12}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 40
    invoke-virtual {v1, v5, v12}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 41
    invoke-virtual {v1, v4, v12}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 42
    invoke-virtual/range {p1 .. p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v4

    invoke-static {v4, v3, v13}, Lco/bloomora/app/BloomoraAlarmPlugin;->readInt(Lcom/getcapacitor/JSObject;Ljava/lang/String;I)I

    move-result v22

    .line 43
    invoke-virtual/range {p1 .. p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v3

    invoke-static {v3, v2, v13}, Lco/bloomora/app/BloomoraAlarmPlugin;->readInt(Lcom/getcapacitor/JSObject;Ljava/lang/String;I)I

    move-result v23

    if-eqz v0, :cond_6a

    if-nez v10, :cond_4e

    goto :goto_6a

    .line 49
    :cond_4e
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v14

    .line 50
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 51
    invoke-virtual {v10}, Ljava/lang/Double;->longValue()J

    move-result-wide v16

    .line 48
    invoke-static/range {v14 .. v23}, Lco/bloomora/app/BloomoraAlarmScheduler;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 58
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const/4 v2, 0x1

    .line 59
    invoke-virtual {v0, v8, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 60
    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void

    :cond_6a
    :goto_6a
    const-string v0, "id and at required"

    .line 45
    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    :cond_70
    move v14, v13

    move v15, v14

    .line 65
    :goto_72
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->length()I

    move-result v13
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_76} :catch_ce

    if-ge v14, v13, :cond_bc

    .line 67
    :try_start_78
    invoke-virtual {v0, v14}, Lcom/getcapacitor/JSArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 68
    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_80} :catch_ae

    move-object/from16 v27, v0

    .line 69
    :try_start_82
    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-long v0, v0

    .line 70
    invoke-virtual {v13, v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 71
    invoke-virtual {v13, v6, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    .line 72
    invoke-virtual {v13, v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 73
    invoke-virtual {v13, v4, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_97} :catch_b0

    move-object/from16 v28, v4

    const/4 v4, 0x0

    .line 74
    :try_start_9a
    invoke-virtual {v13, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v25

    .line 75
    invoke-virtual {v13, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v26

    .line 77
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v17

    move-wide/from16 v19, v0

    .line 76
    invoke-static/range {v17 .. v26}, Lco/bloomora/app/BloomoraAlarmScheduler;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_9a .. :try_end_ab} :catch_b3

    add-int/lit8 v15, v15, 0x1

    goto :goto_b3

    :catch_ae
    move-object/from16 v27, v0

    :catch_b0
    move-object/from16 v28, v4

    const/4 v4, 0x0

    :catch_b3
    :goto_b3
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    move-object/from16 v0, v27

    move-object/from16 v4, v28

    goto :goto_72

    .line 83
    :cond_bc
    :try_start_bc
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 84
    invoke-virtual {v0, v8, v15}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_bc .. :try_end_c4} :catch_ca

    move-object/from16 v1, p1

    .line 85
    :try_start_c6
    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_c9
    .catch Ljava/lang/Exception; {:try_start_c6 .. :try_end_c9} :catch_ce

    goto :goto_df

    :catch_ca
    move-exception v0

    move-object/from16 v1, p1

    goto :goto_cf

    :catch_ce
    move-exception v0

    .line 87
    :goto_cf
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_da

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_dc

    :cond_da
    const-string v0, "schedule failed"

    :goto_dc
    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_df
    return-void
.end method

.method public setTabataMuted(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 424
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    const-string v2, "muted"

    .line 425
    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v1, 0x1

    .line 426
    :cond_10
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lco/bloomora/app/BloomoraTabataService;->setMuted(Landroid/content/Context;Z)V

    .line 427
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method
