.class public Lcom/getcapacitor/plugin/util/HttpRequestHandler;
.super Ljava/lang/Object;
.source "HttpRequestHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;,
        Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;,
        Lcom/getcapacitor/plugin/util/HttpRequestHandler$ProgressEmitter;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildResponse(Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;)Lcom/getcapacitor/JSObject;
    .locals 1
    .param p0, "connection"    # Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 204
    sget-object v0, Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;->DEFAULT:Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;

    invoke-static {p0, v0}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->buildResponse(Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    return-object v0
.end method

.method public static buildResponse(Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;)Lcom/getcapacitor/JSObject;
    .locals 5
    .param p0, "connection"    # Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;
    .param p1, "responseType"    # Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 218
    invoke-virtual {p0}, Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;->getResponseCode()I

    move-result v0

    .line 220
    .local v0, "statusCode":I
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 221
    .local v1, "output":Lcom/getcapacitor/JSObject;
    const-string v2, "status"

    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 222
    const-string v2, "headers"

    invoke-static {p0}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->buildResponseHeaders(Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;)Lcom/getcapacitor/JSObject;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 223
    const-string v2, "url"

    invoke-virtual {p0}, Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;->getURL()Ljava/net/URL;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 224
    const-string v2, "data"

    invoke-static {p0, p1}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->readData(Lcom/getcapacitor/plugin/util/ICapacitorHttpUrlConnection;Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 226
    invoke-virtual {p0}, Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2

    .line 227
    .local v2, "errorStream":Ljava/io/InputStream;
    if-eqz v2, :cond_0

    .line 228
    const-string v3, "error"

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 231
    :cond_0
    return-object v1
.end method

.method public static buildResponseHeaders(Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;)Lcom/getcapacitor/JSObject;
    .locals 5
    .param p0, "connection"    # Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;

    .line 294
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 296
    .local v0, "output":Lcom/getcapacitor/JSObject;
    invoke-virtual {p0}, Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 297
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    const-string v4, ", "

    invoke-static {v4, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    .line 298
    .local v3, "valuesString":Ljava/lang/String;
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 299
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v3    # "valuesString":Ljava/lang/String;
    goto :goto_0

    .line 301
    :cond_0
    return-object v0
.end method

.method private static findSSLPinningClass()Ljava/lang/Class;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 468
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "io.ionic.sslpinning.SSLPinning"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "com.getcapacitor.community.sslpinning.SSLPinning"

    aput-object v4, v1, v2

    :goto_0
    if-ge v3, v0, :cond_0

    aget-object v2, v1, v3

    .line 470
    .local v2, "className":Ljava/lang/String;
    :try_start_0
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 471
    :catch_0
    move-exception v4

    .line 468
    .end local v2    # "className":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 473
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static isDomainExcludedFromSSL(Lcom/getcapacitor/Bridge;Ljava/net/URL;)Ljava/lang/Boolean;
    .locals 6
    .param p0, "bridge"    # Lcom/getcapacitor/Bridge;
    .param p1, "url"    # Ljava/net/URL;

    .line 456
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->findSSLPinningClass()Ljava/lang/Class;

    move-result-object v1

    .line 457
    .local v1, "sslPinningImpl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez v1, :cond_0

    .line 458
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 460
    :cond_0
    const-string v2, "isDomainExcluded"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Lcom/getcapacitor/Bridge;

    aput-object v4, v3, v0

    const-class v4, Ljava/net/URL;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 461
    .local v2, "method":Ljava/lang/reflect/Method;
    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 462
    .end local v1    # "sslPinningImpl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "method":Ljava/lang/reflect/Method;
    :catch_0
    move-exception v1

    .line 463
    .local v1, "ignored":Ljava/lang/Exception;
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public static varargs isOneOf(Ljava/lang/String;[Lcom/getcapacitor/plugin/util/MimeType;)Z
    .locals 5
    .param p0, "contentType"    # Ljava/lang/String;
    .param p1, "mimeTypes"    # [Lcom/getcapacitor/plugin/util/MimeType;

    .line 278
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 279
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 280
    .local v3, "mimeType":Lcom/getcapacitor/plugin/util/MimeType;
    invoke-virtual {v3}, Lcom/getcapacitor/plugin/util/MimeType;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 281
    const/4 v0, 0x1

    return v0

    .line 279
    .end local v3    # "mimeType":Lcom/getcapacitor/plugin/util/MimeType;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 285
    :cond_1
    return v0
.end method

.method public static parseJSON(Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .param p0, "input"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 311
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 313
    .local v0, "json":Lorg/json/JSONObject;
    :try_start_0
    const-string v1, "null"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 314
    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object v1

    .line 315
    :cond_0
    const-string v1, "true"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 316
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    .line 317
    :cond_1
    const-string v1, "false"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 318
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    .line 319
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-gtz v1, :cond_3

    .line 320
    const-string v1, ""

    return-object v1

    .line 321
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v3, "^\".*\"$"

    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 323
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 324
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "^-?\\d+$"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 325
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    .line 326
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "^-?\\d+(\\.\\d+)?$"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 327
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    return-object v1

    .line 330
    :cond_6
    :try_start_1
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1, p0}, Lcom/getcapacitor/JSObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    .line 331
    :catch_0
    move-exception v1

    .line 332
    .local v1, "e":Lorg/json/JSONException;
    :try_start_2
    new-instance v2, Lcom/getcapacitor/JSArray;

    invoke-direct {v2, p0}, Lcom/getcapacitor/JSArray;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    return-object v2

    .line 335
    .end local v1    # "e":Lorg/json/JSONException;
    :catch_1
    move-exception v1

    .line 336
    .restart local v1    # "e":Lorg/json/JSONException;
    return-object p0
.end method

.method public static readData(Lcom/getcapacitor/plugin/util/ICapacitorHttpUrlConnection;Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;)Ljava/lang/Object;
    .locals 5
    .param p0, "connection"    # Lcom/getcapacitor/plugin/util/ICapacitorHttpUrlConnection;
    .param p1, "responseType"    # Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 243
    invoke-interface {p0}, Lcom/getcapacitor/plugin/util/ICapacitorHttpUrlConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    .line 244
    .local v0, "errorStream":Ljava/io/InputStream;
    const-string v1, "Content-Type"

    invoke-interface {p0, v1}, Lcom/getcapacitor/plugin/util/ICapacitorHttpUrlConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 246
    .local v1, "contentType":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 247
    const/4 v2, 0x2

    new-array v2, v2, [Lcom/getcapacitor/plugin/util/MimeType;

    const/4 v3, 0x0

    sget-object v4, Lcom/getcapacitor/plugin/util/MimeType;->APPLICATION_JSON:Lcom/getcapacitor/plugin/util/MimeType;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Lcom/getcapacitor/plugin/util/MimeType;->APPLICATION_VND_API_JSON:Lcom/getcapacitor/plugin/util/MimeType;

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->isOneOf(Ljava/lang/String;[Lcom/getcapacitor/plugin/util/MimeType;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 248
    invoke-static {v0}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->readStreamAsString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->parseJSON(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 250
    :cond_0
    invoke-static {v0}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->readStreamAsString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 252
    :cond_1
    if-eqz v1, :cond_2

    sget-object v2, Lcom/getcapacitor/plugin/util/MimeType;->APPLICATION_JSON:Lcom/getcapacitor/plugin/util/MimeType;

    invoke-virtual {v2}, Lcom/getcapacitor/plugin/util/MimeType;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 254
    invoke-interface {p0}, Lcom/getcapacitor/plugin/util/ICapacitorHttpUrlConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->readStreamAsString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->parseJSON(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 256
    :cond_2
    invoke-interface {p0}, Lcom/getcapacitor/plugin/util/ICapacitorHttpUrlConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 257
    .local v2, "stream":Ljava/io/InputStream;
    invoke-virtual {p1}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;->ordinal()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 266
    :pswitch_0
    invoke-static {v2}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->readStreamAsString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 262
    :pswitch_1
    invoke-static {v2}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->readStreamAsString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->parseJSON(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 260
    :pswitch_2
    invoke-static {v2}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->readStreamAsBase64(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static readStreamAsBase64(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 6
    .param p0, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 347
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 348
    .local v0, "out":Ljava/io/ByteArrayOutputStream;
    const/16 v1, 0x400

    :try_start_0
    new-array v1, v1, [B

    .line 350
    .local v1, "buffer":[B
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    move v3, v2

    .local v3, "readBytes":I
    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v2, v4, :cond_0

    .line 351
    invoke-virtual {v0, v1, v5, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 353
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 354
    .local v2, "result":[B
    array-length v4, v2

    invoke-static {v2, v5, v4, v5}, Landroid/util/Base64;->encodeToString([BIII)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 355
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 354
    return-object v4

    .line 347
    .end local v1    # "buffer":[B
    .end local v2    # "result":[B
    .end local v3    # "readBytes":I
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
.end method

.method public static readStreamAsString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .param p0, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 366
    .local v0, "reader":Ljava/io/BufferedReader;
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 367
    .local v1, "builder":Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 368
    .local v2, "line":Ljava/lang/String;
    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    .line 369
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    .line 371
    if-eqz v2, :cond_0

    .line 372
    const-string v3, "line.separator"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 375
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 376
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 375
    return-object v3

    .line 365
    .end local v1    # "builder":Ljava/lang/StringBuilder;
    .end local v2    # "line":Ljava/lang/String;
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
.end method

.method public static request(Lcom/getcapacitor/PluginCall;Ljava/lang/String;Lcom/getcapacitor/Bridge;)Lcom/getcapacitor/JSObject;
    .locals 18
    .param p0, "call"    # Lcom/getcapacitor/PluginCall;
    .param p1, "httpMethod"    # Ljava/lang/String;
    .param p2, "bridge"    # Lcom/getcapacitor/Bridge;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 390
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "url"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 391
    .local v3, "urlString":Ljava/lang/String;
    new-instance v4, Lcom/getcapacitor/JSObject;

    invoke-direct {v4}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v5, "headers"

    invoke-virtual {v0, v5, v4}, Lcom/getcapacitor/PluginCall;->getObject(Ljava/lang/String;Lcom/getcapacitor/JSObject;)Lcom/getcapacitor/JSObject;

    move-result-object v4

    .line 392
    .local v4, "headers":Lcom/getcapacitor/JSObject;
    new-instance v5, Lcom/getcapacitor/JSObject;

    invoke-direct {v5}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v6, "params"

    invoke-virtual {v0, v6, v5}, Lcom/getcapacitor/PluginCall;->getObject(Ljava/lang/String;Lcom/getcapacitor/JSObject;)Lcom/getcapacitor/JSObject;

    move-result-object v5

    .line 393
    .local v5, "params":Lcom/getcapacitor/JSObject;
    const-string v6, "connectTimeout"

    invoke-virtual {v0, v6}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 394
    .local v6, "connectTimeout":Ljava/lang/Integer;
    const-string v7, "readTimeout"

    invoke-virtual {v0, v7}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    .line 395
    .local v7, "readTimeout":Ljava/lang/Integer;
    const-string v8, "disableRedirects"

    invoke-virtual {v0, v8}, Lcom/getcapacitor/PluginCall;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v8

    .line 396
    .local v8, "disableRedirects":Ljava/lang/Boolean;
    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const-string v11, "shouldEncodeUrlParams"

    invoke-virtual {v0, v11, v10}, Lcom/getcapacitor/PluginCall;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v10

    .line 397
    .local v10, "shouldEncode":Ljava/lang/Boolean;
    const-string v11, "responseType"

    invoke-virtual {v0, v11}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;->parse(Ljava/lang/String;)Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;

    move-result-object v11

    .line 398
    .local v11, "responseType":Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;
    const-string v12, "dataType"

    invoke-virtual {v0, v12}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 400
    .local v12, "dataType":Ljava/lang/String;
    if-eqz v1, :cond_0

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v13}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    goto :goto_0

    :cond_0
    const-string v13, "method"

    const-string v14, "GET"

    invoke-virtual {v0, v13, v14}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    .line 402
    .local v13, "method":Ljava/lang/String;
    :goto_0
    const-string v14, "DELETE"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2

    const-string v14, "PATCH"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2

    const-string v14, "POST"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2

    const-string v14, "PUT"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    move v14, v9

    .line 407
    .local v14, "isHttpMutate":Z
    :goto_2
    const-string v15, "x-cap-user-agent"

    invoke-virtual {v4, v15}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 408
    .local v9, "userAgentValue":Ljava/lang/String;
    const-string v1, "User-Agent"

    if-eqz v9, :cond_3

    .line 409
    invoke-virtual {v4, v1, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 411
    :cond_3
    invoke-virtual {v4, v15}, Lcom/getcapacitor/JSObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 413
    invoke-virtual {v4, v1}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_4

    const-string v15, "user-agent"

    invoke-virtual {v4, v15}, Lcom/getcapacitor/JSObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_4

    .line 414
    invoke-virtual {v2}, Lcom/getcapacitor/Bridge;->getConfig()Lcom/getcapacitor/CapConfig;

    move-result-object v15

    invoke-virtual {v15}, Lcom/getcapacitor/CapConfig;->getOverriddenUserAgentString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v1, v15}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 417
    :cond_4
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 418
    .local v1, "url":Ljava/net/URL;
    new-instance v15, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;

    invoke-direct {v15}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;-><init>()V

    .line 419
    invoke-virtual {v15, v1}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;->setUrl(Ljava/net/URL;)Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;

    move-result-object v15

    .line 420
    invoke-virtual {v15, v13}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;->setMethod(Ljava/lang/String;)Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;

    move-result-object v15

    .line 421
    invoke-virtual {v15, v4}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;->setHeaders(Lcom/getcapacitor/JSObject;)Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;

    move-result-object v15

    .line 422
    move-object/from16 v16, v3

    .end local v3    # "urlString":Ljava/lang/String;
    .local v16, "urlString":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {v15, v5, v3}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;->setUrlParams(Lcom/getcapacitor/JSObject;Z)Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;

    move-result-object v3

    .line 423
    invoke-virtual {v3, v6}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;->setConnectTimeout(Ljava/lang/Integer;)Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;

    move-result-object v3

    .line 424
    invoke-virtual {v3, v7}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;->setReadTimeout(Ljava/lang/Integer;)Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;

    move-result-object v3

    .line 425
    invoke-virtual {v3, v8}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;->setDisableRedirects(Ljava/lang/Boolean;)Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;

    move-result-object v3

    .line 426
    invoke-virtual {v3}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;->openConnection()Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;

    move-result-object v3

    .line 428
    .local v3, "connectionBuilder":Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;
    invoke-virtual {v3}, Lcom/getcapacitor/plugin/util/HttpRequestHandler$HttpURLConnectionBuilder;->build()Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;

    move-result-object v15

    .line 430
    .local v15, "connection":Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;
    if-eqz v2, :cond_5

    invoke-static {v2, v1}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->isDomainExcludedFromSSL(Lcom/getcapacitor/Bridge;Ljava/net/URL;)Ljava/lang/Boolean;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v17

    if-nez v17, :cond_5

    .line 431
    invoke-virtual {v15, v2}, Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;->setSSLSocketFactory(Lcom/getcapacitor/Bridge;)V

    .line 435
    :cond_5
    if-eqz v14, :cond_6

    .line 436
    move-object/from16 v17, v1

    .end local v1    # "url":Ljava/net/URL;
    .local v17, "url":Ljava/net/URL;
    new-instance v1, Lcom/getcapacitor/JSValue;

    const-string v2, "data"

    invoke-direct {v1, v0, v2}, Lcom/getcapacitor/JSValue;-><init>(Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    .line 437
    .local v1, "data":Lcom/getcapacitor/JSValue;
    invoke-virtual {v1}, Lcom/getcapacitor/JSValue;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 438
    const/4 v2, 0x1

    invoke-virtual {v15, v2}, Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;->setDoOutput(Z)V

    .line 439
    invoke-virtual {v15, v0, v1, v12}, Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;->setRequestBody(Lcom/getcapacitor/PluginCall;Lcom/getcapacitor/JSValue;Ljava/lang/String;)V

    goto :goto_3

    .line 435
    .end local v17    # "url":Ljava/net/URL;
    .local v1, "url":Ljava/net/URL;
    :cond_6
    move-object/from16 v17, v1

    .line 443
    .end local v1    # "url":Ljava/net/URL;
    .restart local v17    # "url":Ljava/net/URL;
    :cond_7
    :goto_3
    invoke-virtual {v0}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "activeCapacitorHttpUrlConnection"

    invoke-virtual {v1, v2, v15}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 444
    invoke-virtual {v15}, Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;->connect()V

    .line 446
    invoke-static {v15, v11}, Lcom/getcapacitor/plugin/util/HttpRequestHandler;->buildResponse(Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;Lcom/getcapacitor/plugin/util/HttpRequestHandler$ResponseType;)Lcom/getcapacitor/JSObject;

    move-result-object v1

    .line 448
    .local v1, "response":Lcom/getcapacitor/JSObject;
    invoke-virtual {v15}, Lcom/getcapacitor/plugin/util/CapacitorHttpUrlConnection;->disconnect()V

    .line 449
    invoke-virtual/range {p0 .. p0}, Lcom/getcapacitor/PluginCall;->getData()Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/getcapacitor/JSObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 451
    return-object v1
.end method
