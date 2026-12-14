.class public final Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment$Companion;
.super Ljava/lang/Object;
.source "LocalNotificationAttachment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0007\u001a\u00020\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment$Companion;",
        "",
        "<init>",
        "()V",
        "getAttachments",
        "",
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;",
        "notification",
        "Lcom/getcapacitor/JSObject;",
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

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAttachments(Lcom/getcapacitor/JSObject;)Ljava/util/List;
    .locals 9
    .param p1, "notification"    # Lcom/getcapacitor/JSObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/getcapacitor/JSObject;",
            ")",
            "Ljava/util/List<",
            "Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;",
            ">;"
        }
    .end annotation

    const-string v0, "notification"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 17
    .local v0, "attachmentsList":Ljava/util/ArrayList;
    const/4 v1, 0x0

    .line 18
    .local v1, "attachments":Lorg/json/JSONArray;
    nop

    .line 19
    :try_start_0
    const-string v2, "attachments"

    invoke-virtual {p1, v2}, Lcom/getcapacitor/JSObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    goto :goto_0

    .line 20
    :catch_0
    move-exception v2

    .line 22
    :goto_0
    if-eqz v1, :cond_4

    .line 23
    const/4 v2, 0x0

    .local v2, "i":I
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    :goto_1
    if-ge v2, v3, :cond_4

    .line 24
    new-instance v4, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;

    invoke-direct {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;-><init>()V

    .line 25
    .local v4, "newAttachment":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;
    const/4 v5, 0x0

    .line 26
    .local v5, "jsonObject":Lorg/json/JSONObject;
    nop

    .line 27
    :try_start_1
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v5, v6

    goto :goto_2

    .line 28
    :catch_1
    move-exception v6

    .line 30
    :goto_2
    if-eqz v5, :cond_3

    .line 31
    const/4 v6, 0x0

    .line 32
    .local v6, "jsObject":Lcom/getcapacitor/JSObject;
    nop

    .line 33
    :try_start_2
    invoke-static {v5}, Lcom/getcapacitor/JSObject;->fromJSONObject(Lorg/json/JSONObject;)Lcom/getcapacitor/JSObject;

    move-result-object v7
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    move-object v6, v7

    goto :goto_3

    .line 34
    :catch_2
    move-exception v7

    .line 36
    :goto_3
    const/4 v7, 0x0

    if-eqz v6, :cond_0

    const-string v8, "id"

    invoke-virtual {v6, v8}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_0
    move-object v8, v7

    :goto_4
    invoke-virtual {v4, v8}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;->setId(Ljava/lang/String;)V

    .line 37
    if-eqz v6, :cond_1

    const-string v8, "url"

    invoke-virtual {v6, v8}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_5

    :cond_1
    move-object v8, v7

    :goto_5
    invoke-virtual {v4, v8}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;->setUrl(Ljava/lang/String;)V

    .line 38
    nop

    .line 39
    if-eqz v6, :cond_2

    :try_start_3
    const-string v7, "options"

    invoke-virtual {v6, v7}, Lcom/getcapacitor/JSObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    goto :goto_6

    .line 40
    :catch_3
    move-exception v7

    goto :goto_7

    .line 39
    :cond_2
    :goto_6
    invoke-virtual {v4, v7}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;->setOptions(Lorg/json/JSONObject;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    .line 42
    :goto_7
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    .end local v4    # "newAttachment":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;
    .end local v5    # "jsonObject":Lorg/json/JSONObject;
    .end local v6    # "jsObject":Lcom/getcapacitor/JSObject;
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 46
    .end local v2    # "i":I
    :cond_4
    move-object v2, v0

    check-cast v2, Ljava/util/List;

    return-object v2
.end method
