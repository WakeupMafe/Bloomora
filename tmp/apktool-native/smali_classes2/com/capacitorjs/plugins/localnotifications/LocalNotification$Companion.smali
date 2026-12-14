.class public final Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;
.super Ljava/lang/Object;
.source "LocalNotification.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLocalNotification.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LocalNotification.kt\ncom/capacitorjs/plugins/localnotifications/LocalNotification$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,258:1\n1#2:259\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00052\u0006\u0010\u0007\u001a\u00020\u0008J\u000e\u0010\t\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bJ\u0016\u0010\u000c\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\r2\u0006\u0010\u0007\u001a\u00020\u0008J\u0014\u0010\u000f\u001a\u00020\u000b2\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00060\r\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;",
        "",
        "<init>",
        "()V",
        "buildNotificationList",
        "",
        "Lcom/capacitorjs/plugins/localnotifications/LocalNotification;",
        "call",
        "Lcom/getcapacitor/PluginCall;",
        "buildNotificationFromJSObject",
        "jsonObject",
        "Lcom/getcapacitor/JSObject;",
        "getLocalNotificationPendingList",
        "",
        "",
        "buildLocalNotificationPendingList",
        "notifications",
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

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final buildLocalNotificationPendingList(Ljava/util/List;)Lcom/getcapacitor/JSObject;
    .locals 10
    .param p1, "notifications"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/capacitorjs/plugins/localnotifications/LocalNotification;",
            ">;)",
            "Lcom/getcapacitor/JSObject;"
        }
    .end annotation

    const-string v0, "notifications"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 226
    .local v1, "result":Lcom/getcapacitor/JSObject;
    new-instance v2, Lcom/getcapacitor/JSArray;

    invoke-direct {v2}, Lcom/getcapacitor/JSArray;-><init>()V

    .line 227
    .local v2, "jsArray":Lcom/getcapacitor/JSArray;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    .line 228
    .local v4, "notification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    new-instance v5, Lcom/getcapacitor/JSObject;

    invoke-direct {v5}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 229
    .local v5, "jsNotification":Lcom/getcapacitor/JSObject;
    const-string v6, "id"

    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getId()Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 230
    const-string v6, "title"

    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 231
    const-string v6, "body"

    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getBody()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 232
    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSchedule()Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;

    move-result-object v6

    .line 233
    .local v6, "schedule":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;
    if-eqz v6, :cond_0

    .line 234
    new-instance v7, Lcom/getcapacitor/JSObject;

    invoke-direct {v7}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 235
    .local v7, "jsSchedule":Lcom/getcapacitor/JSObject;
    const-string v8, "at"

    invoke-virtual {v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getAt()Ljava/util/Date;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 236
    const-string v8, "every"

    invoke-virtual {v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getEvery()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 237
    const-string v8, "count"

    invoke-virtual {v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getCount()I

    move-result v9

    invoke-virtual {v7, v8, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 238
    const-string v8, "on"

    invoke-virtual {v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->getOnObj()Lcom/getcapacitor/JSObject;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 239
    const-string v8, "repeats"

    invoke-virtual {v6}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;->isRepeating()Z

    move-result v9

    invoke-virtual {v7, v8, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 240
    const-string v8, "schedule"

    invoke-virtual {v5, v8, v7}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 243
    .end local v7    # "jsSchedule":Lcom/getcapacitor/JSObject;
    :cond_0
    const-string v7, "extra"

    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getExtra()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 245
    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getSound()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 259
    .local v7, "it":Ljava/lang/String;
    const/4 v8, 0x0

    .line 245
    .local v8, "$i$a$-let-LocalNotification$Companion$buildLocalNotificationPendingList$1":I
    const-string v9, "sound"

    invoke-virtual {v5, v9, v7}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 246
    .end local v7    # "it":Ljava/lang/String;
    .end local v8    # "$i$a$-let-LocalNotification$Companion$buildLocalNotificationPendingList$1":I
    :cond_1
    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getBadge()Ljava/lang/Integer;

    move-result-object v7

    if-eqz v7, :cond_2

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 259
    .local v7, "it":I
    const/4 v8, 0x0

    .line 246
    .local v8, "$i$a$-let-LocalNotification$Companion$buildLocalNotificationPendingList$2":I
    const-string v9, "badge"

    invoke-virtual {v5, v9, v7}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 247
    .end local v7    # "it":I
    .end local v8    # "$i$a$-let-LocalNotification$Companion$buildLocalNotificationPendingList$2":I
    :cond_2
    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->getForeground()Ljava/lang/Boolean;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 259
    .local v7, "it":Z
    const/4 v8, 0x0

    .line 247
    .local v8, "$i$a$-let-LocalNotification$Companion$buildLocalNotificationPendingList$3":I
    const-string v9, "foreground"

    invoke-virtual {v5, v9, v7}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 248
    .end local v7    # "it":Z
    .end local v8    # "$i$a$-let-LocalNotification$Companion$buildLocalNotificationPendingList$3":I
    :cond_3
    const-string v7, "isExactNotification"

    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isExactNotification()Z

    move-result v8

    invoke-virtual {v5, v7, v8}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 249
    const-string v7, "isExactMandatory"

    invoke-virtual {v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->isExactMandatory()Z

    move-result v8

    invoke-virtual {v5, v7, v8}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 251
    invoke-virtual {v2, v5}, Lcom/getcapacitor/JSArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .end local v5    # "jsNotification":Lcom/getcapacitor/JSObject;
    .end local v6    # "schedule":Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;
    goto/16 :goto_0

    .line 253
    .end local v4    # "notification":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    :cond_4
    invoke-virtual {v1, v0, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 254
    return-object v1
.end method

.method public final buildNotificationFromJSObject(Lcom/getcapacitor/JSObject;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    .locals 7
    .param p1, "jsonObject"    # Lcom/getcapacitor/JSObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const-string v0, "jsonObject"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    invoke-direct {v0}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;-><init>()V

    .line 155
    .local v0, "n":Lcom/capacitorjs/plugins/localnotifications/LocalNotification;
    invoke-virtual {p1}, Lcom/getcapacitor/JSObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setSource(Ljava/lang/String;)V

    .line 156
    const-string v1, "id"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setId(Ljava/lang/Integer;)V

    .line 157
    const-string v1, "body"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setBody(Ljava/lang/String;)V

    .line 158
    const-string v1, "largeBody"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setLargeBody(Ljava/lang/String;)V

    .line 159
    const-string v1, "summaryText"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setSummaryText(Ljava/lang/String;)V

    .line 160
    const-string v1, "actionTypeId"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setActionTypeId(Ljava/lang/String;)V

    .line 161
    const-string v1, "group"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setGroup(Ljava/lang/String;)V

    .line 162
    const-string v1, "sound"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setSound(Ljava/lang/String;)V

    .line 163
    const-string v1, "title"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setTitle(Ljava/lang/String;)V

    .line 164
    const-string v1, "smallIcon"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setSmallIcon(Ljava/lang/String;)V

    .line 165
    const-string v1, "largeIcon"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setLargeIcon(Ljava/lang/String;)V

    .line 166
    const-string v1, "iconColor"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setIconColor(Ljava/lang/String;)V

    .line 167
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment;->Companion:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment$Companion;

    invoke-virtual {v1, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationAttachment$Companion;->getAttachments(Lcom/getcapacitor/JSObject;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setAttachments(Ljava/util/List;)V

    .line 168
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "groupSummary"

    invoke-virtual {p1, v3, v2}, Lcom/getcapacitor/JSObject;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    invoke-virtual {v0, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setGroupSummary(Z)V

    .line 169
    const-string v3, "channelId"

    invoke-virtual {p1, v3}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setChannelId(Ljava/lang/String;)V

    .line 170
    const-string v3, "schedule"

    invoke-virtual {p1, v3}, Lcom/getcapacitor/JSObject;->getJSObject(Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v3

    .line 171
    .local v3, "schedule":Lcom/getcapacitor/JSObject;
    if-eqz v3, :cond_1

    .line 172
    new-instance v4, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;

    invoke-direct {v4, v3}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;-><init>(Lcom/getcapacitor/JSObject;)V

    invoke-virtual {v0, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setSchedule(Lcom/capacitorjs/plugins/localnotifications/LocalNotificationSchedule;)V

    .line 176
    :cond_1
    const-string v4, "extra"

    invoke-virtual {p1, v4}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {p1, v4}, Lcom/getcapacitor/JSObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {p1, v4}, Lcom/getcapacitor/JSObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v0, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setExtra(Ljava/lang/Object;)V

    .line 177
    const-string v4, "ongoing"

    invoke-virtual {p1, v4, v2}, Lcom/getcapacitor/JSObject;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    goto :goto_2

    :cond_3
    move v4, v1

    :goto_2
    invoke-virtual {v0, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setOngoing(Z)V

    .line 178
    const-string v4, "autoCancel"

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {p1, v4, v6}, Lcom/getcapacitor/JSObject;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    goto :goto_3

    :cond_4
    move v4, v5

    :goto_3
    invoke-virtual {v0, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setAutoCancel(Z)V

    .line 179
    const-string v4, "badge"

    invoke-virtual {p1, v4}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 180
    invoke-virtual {p1, v4}, Lcom/getcapacitor/JSObject;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setBadge(Ljava/lang/Integer;)V

    .line 182
    :cond_5
    const-string v4, "foreground"

    invoke-virtual {p1, v4}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 183
    invoke-virtual {p1, v4, v2}, Lcom/getcapacitor/JSObject;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setForeground(Ljava/lang/Boolean;)V

    .line 185
    :cond_6
    const-string v4, "isExactNotification"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {p1, v4, v6}, Lcom/getcapacitor/JSObject;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    :cond_7
    invoke-virtual {v0, v5}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setExactNotification(Z)V

    .line 186
    const-string v4, "isExactMandatory"

    invoke-virtual {p1, v4, v2}, Lcom/getcapacitor/JSObject;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_8

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    goto :goto_4

    :cond_8
    move v4, v1

    :goto_4
    invoke-virtual {v0, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setExactMandatory(Z)V

    .line 187
    const-string v4, "cancelled"

    invoke-virtual {p1, v4, v2}, Lcom/getcapacitor/JSObject;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :cond_9
    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setCancelled(Z)V

    .line 189
    nop

    .line 190
    :try_start_0
    const-string v1, "inboxList"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/JSObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 191
    .local v1, "inboxList":Lorg/json/JSONArray;
    if-eqz v1, :cond_b

    .line 192
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 193
    .local v2, "list":Ljava/util/ArrayList;
    const/4 v4, 0x0

    .local v4, "i":I
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    :goto_5
    if-ge v4, v5, :cond_a

    .line 194
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 196
    .end local v4    # "i":I
    :cond_a
    move-object v4, v2

    check-cast v4, Ljava/util/List;

    invoke-virtual {v0, v4}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification;->setInboxList(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v1    # "inboxList":Lorg/json/JSONArray;
    .end local v2    # "list":Ljava/util/ArrayList;
    goto :goto_6

    .line 198
    :catch_0
    move-exception v1

    .line 201
    :cond_b
    :goto_6
    return-object v0
.end method

.method public final buildNotificationList(Lcom/getcapacitor/PluginCall;)Ljava/util/List;
    .locals 11
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/getcapacitor/PluginCall;",
            ")",
            "Ljava/util/List<",
            "Lcom/capacitorjs/plugins/localnotifications/LocalNotification;",
            ">;"
        }
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    const-string v0, "notifications"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v0

    .line 115
    .local v0, "notificationArray":Lcom/getcapacitor/JSArray;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 116
    sget-object v2, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_NOTIFICATIONS_ARRAY:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v2, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 117
    return-object v1

    .line 119
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->length()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 120
    .local v2, "resultLocalNotifications":Ljava/util/ArrayList;
    const/4 v3, 0x0

    .line 121
    .local v3, "notificationsJson":Ljava/util/List;
    nop

    .line 122
    :try_start_0
    invoke-virtual {v0}, Lcom/getcapacitor/JSArray;->toList()Ljava/util/List;

    move-result-object v4

    const-string v5, "toList(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    .line 128
    .end local v3    # "notificationsJson":Ljava/util/List;
    .local v4, "notificationsJson":Ljava/util/List;
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    .line 129
    .local v5, "jsonNotification":Lorg/json/JSONObject;
    const/4 v6, 0x0

    .line 130
    .local v6, "notification":Lcom/getcapacitor/JSObject;
    nop

    .line 131
    :try_start_1
    const-string v7, "id"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 132
    .local v7, "identifier":J
    const-wide/32 v9, 0x7fffffff

    cmp-long v9, v7, v9

    if-gtz v9, :cond_2

    const-wide/32 v9, -0x80000000

    cmp-long v9, v7, v9

    if-gez v9, :cond_1

    goto :goto_1

    .line 136
    :cond_1
    invoke-static {v5}, Lcom/getcapacitor/JSObject;->fromJSONObject(Lorg/json/JSONObject;)Lcom/getcapacitor/JSObject;

    move-result-object v9

    const-string v10, "fromJSONObject(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    .line 142
    .end local v6    # "notification":Lcom/getcapacitor/JSObject;
    .end local v7    # "identifier":J
    .local v9, "notification":Lcom/getcapacitor/JSObject;
    nop

    .line 143
    :try_start_2
    invoke-virtual {p0, v9}, Lcom/capacitorjs/plugins/localnotifications/LocalNotification$Companion;->buildNotificationFromJSObject(Lcom/getcapacitor/JSObject;)Lcom/capacitorjs/plugins/localnotifications/LocalNotification;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 144
    :catch_0
    move-exception v3

    .line 145
    .local v3, "e":Ljava/text/ParseException;
    sget-object v6, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_DATE_FORMAT:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    move-object v7, v3

    check-cast v7, Ljava/lang/Exception;

    invoke-virtual {v6, p1, v7}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V

    .line 146
    return-object v1

    .line 133
    .end local v3    # "e":Ljava/text/ParseException;
    .end local v9    # "notification":Lcom/getcapacitor/JSObject;
    .restart local v6    # "notification":Lcom/getcapacitor/JSObject;
    .restart local v7    # "identifier":J
    :cond_2
    :goto_1
    :try_start_3
    sget-object v3, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->IDENTIFIER_NOT_INT:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v3, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1

    .line 134
    return-object v1

    .line 137
    .end local v7    # "identifier":J
    :catch_1
    move-exception v3

    .line 138
    .local v3, "e":Lorg/json/JSONException;
    sget-object v7, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_JSON:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    move-object v8, v3

    check-cast v8, Ljava/lang/Exception;

    invoke-virtual {v7, p1, v8}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V

    .line 139
    return-object v1

    .line 149
    .end local v3    # "e":Lorg/json/JSONException;
    .end local v5    # "jsonNotification":Lorg/json/JSONObject;
    .end local v6    # "notification":Lcom/getcapacitor/JSObject;
    :cond_3
    move-object v1, v2

    check-cast v1, Ljava/util/List;

    return-object v1

    .line 123
    .end local v4    # "notificationsJson":Ljava/util/List;
    .local v3, "notificationsJson":Ljava/util/List;
    :catch_2
    move-exception v4

    .line 124
    .local v4, "e":Lorg/json/JSONException;
    sget-object v5, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_NOTIFICATION_FORMAT:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v5, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 125
    return-object v1
.end method

.method public final getLocalNotificationPendingList(Lcom/getcapacitor/PluginCall;)Ljava/util/List;
    .locals 5
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/getcapacitor/PluginCall;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 205
    const/4 v0, 0x0

    .line 206
    .local v0, "notifications":Ljava/util/List;
    nop

    .line 207
    :try_start_0
    const-string v1, "notifications"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getArray(Ljava/lang/String;)Lcom/getcapacitor/JSArray;

    move-result-object v1

    invoke-virtual {v1}, Lcom/getcapacitor/JSArray;->toList()Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    .line 208
    :catch_0
    move-exception v1

    .line 210
    :goto_0
    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 214
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 215
    .local v1, "notificationsList":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    .line 216
    .local v3, "notificationToCancel":Lorg/json/JSONObject;
    nop

    .line 217
    :try_start_1
    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 218
    :catch_1
    move-exception v4

    .end local v3    # "notificationToCancel":Lorg/json/JSONObject;
    goto :goto_1

    .line 221
    :cond_1
    move-object v2, v1

    check-cast v2, Ljava/util/List;

    return-object v2

    .line 211
    .end local v1    # "notificationsList":Ljava/util/ArrayList;
    :cond_2
    :goto_2
    sget-object v1, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->INVALID_NOTIFICATIONS_ARRAY:Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;

    invoke-virtual {v1, p1}, Lcom/capacitorjs/plugins/localnotifications/LocalNotificationsError;->reject(Lcom/getcapacitor/PluginCall;)V

    .line 212
    const/4 v1, 0x0

    return-object v1
.end method
