.class public final Lcom/capacitorjs/plugins/localnotifications/NotificationAction$Companion;
.super Ljava/lang/Object;
.source "NotificationAction.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/capacitorjs/plugins/localnotifications/NotificationAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\"\u0010\u0004\u001a\u0016\u0012\u0004\u0012\u00020\u0006\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u0018\u00010\u00052\u0006\u0010\t\u001a\u00020\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/NotificationAction$Companion;",
        "",
        "<init>",
        "()V",
        "buildTypes",
        "",
        "",
        "",
        "Lcom/capacitorjs/plugins/localnotifications/NotificationAction;",
        "types",
        "Lcom/getcapacitor/JSArray;",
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
.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/NotificationAction$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final buildTypes(Lcom/getcapacitor/JSArray;)Ljava/util/Map;
    .locals 18
    .param p1, "types"    # Lcom/getcapacitor/JSArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/getcapacitor/JSArray;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Lcom/capacitorjs/plugins/localnotifications/NotificationAction;",
            ">;"
        }
    .end annotation

    const-string v0, "id"

    const-string v1, "types"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 34
    .local v1, "actionTypeMap":Ljava/util/HashMap;
    nop

    .line 35
    :try_start_0
    invoke-virtual {v2}, Lcom/getcapacitor/JSArray;->toList()Ljava/util/List;

    move-result-object v4

    .line 36
    .local v4, "objects":Ljava/util/List;
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 37
    .local v6, "obj":Lorg/json/JSONObject;
    invoke-static {v6}, Lcom/getcapacitor/JSObject;->fromJSONObject(Lorg/json/JSONObject;)Lcom/getcapacitor/JSObject;

    move-result-object v7

    .line 38
    .local v7, "jsObject":Lcom/getcapacitor/JSObject;
    invoke-virtual {v7, v0}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 39
    .local v8, "actionGroupId":Ljava/lang/String;
    :cond_0
    const-string v9, "actions"

    invoke-virtual {v7, v9}, Lcom/getcapacitor/JSObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 40
    .local v9, "actions":Lorg/json/JSONArray;
    if-eqz v9, :cond_2

    .line 41
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v10

    new-array v11, v10, [Lcom/capacitorjs/plugins/localnotifications/NotificationAction;

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v10, :cond_1

    .line 42
    invoke-virtual {v9, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    invoke-static {v13}, Lcom/getcapacitor/JSObject;->fromJSONObject(Lorg/json/JSONObject;)Lcom/getcapacitor/JSObject;

    move-result-object v13

    .line 43
    .local v13, "action":Lcom/getcapacitor/JSObject;
    new-instance v14, Lcom/capacitorjs/plugins/localnotifications/NotificationAction;

    invoke-virtual {v13, v0}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v16, 0x0

    :try_start_1
    const-string v3, "title"

    invoke-virtual {v13, v3}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v0

    const-string v0, "input"

    invoke-virtual {v13, v0}, Lcom/getcapacitor/JSObject;->getBool(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {v14, v15, v3, v0}, Lcom/capacitorjs/plugins/localnotifications/NotificationAction;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .end local v13    # "action":Lcom/getcapacitor/JSObject;
    aput-object v14, v11, v12

    .line 41
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, v17

    goto :goto_1

    :cond_1
    move-object/from16 v17, v0

    const/16 v16, 0x0

    .line 45
    .local v11, "typesArray":[Lcom/capacitorjs/plugins/localnotifications/NotificationAction;
    move-object v0, v1

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v8, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v0, v17

    goto :goto_0

    .line 48
    .end local v4    # "objects":Ljava/util/List;
    .end local v6    # "obj":Lorg/json/JSONObject;
    .end local v7    # "jsObject":Lcom/getcapacitor/JSObject;
    .end local v8    # "actionGroupId":Ljava/lang/String;
    .end local v9    # "actions":Lorg/json/JSONArray;
    .end local v11    # "typesArray":[Lcom/capacitorjs/plugins/localnotifications/NotificationAction;
    :catch_0
    move-exception v0

    goto :goto_2

    .line 40
    .restart local v4    # "objects":Ljava/util/List;
    .restart local v6    # "obj":Lorg/json/JSONObject;
    .restart local v7    # "jsObject":Lcom/getcapacitor/JSObject;
    .restart local v8    # "actionGroupId":Ljava/lang/String;
    .restart local v9    # "actions":Lorg/json/JSONArray;
    :cond_2
    move-object/from16 v17, v0

    const/16 v16, 0x0

    goto :goto_0

    .line 48
    .end local v4    # "objects":Ljava/util/List;
    .end local v6    # "obj":Lorg/json/JSONObject;
    .end local v7    # "jsObject":Lcom/getcapacitor/JSObject;
    .end local v8    # "actionGroupId":Ljava/lang/String;
    .end local v9    # "actions":Lorg/json/JSONArray;
    :catch_1
    move-exception v0

    const/16 v16, 0x0

    .line 49
    .local v0, "e":Ljava/lang/Exception;
    :goto_2
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "LN"

    aput-object v4, v3, v16

    invoke-static {v3}, Lcom/getcapacitor/Logger;->tags([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Error when building action types"

    move-object v5, v0

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v3, v4, v5}, Lcom/getcapacitor/Logger;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 51
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_3
    move-object v0, v1

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method
