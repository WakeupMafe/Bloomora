.class public Lcom/getcapacitor/MessageHandler;
.super Ljava/lang/Object;
.source "MessageHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/getcapacitor/MessageHandler$Interceptor;
    }
.end annotation


# instance fields
.field private bridge:Lcom/getcapacitor/Bridge;

.field private javaScriptReplyProxy:Landroidx/webkit/JavaScriptReplyProxy;

.field private webView:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$NqeaDFIoN0gw3x9NS3830RcfMfI(Lcom/getcapacitor/MessageHandler;Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/getcapacitor/MessageHandler;->lambda$new$0(Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V

    return-void
.end method

.method public constructor <init>(Lcom/getcapacitor/Bridge;Landroid/webkit/WebView;)V
    .locals 3
    .param p1, "bridge"    # Lcom/getcapacitor/Bridge;
    .param p2, "webView"    # Landroid/webkit/WebView;

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/getcapacitor/MessageHandler;->bridge:Lcom/getcapacitor/Bridge;

    .line 27
    iput-object p2, p0, Lcom/getcapacitor/MessageHandler;->webView:Landroid/webkit/WebView;

    .line 29
    const-string v0, "WEB_MESSAGE_LISTENER"

    invoke-static {v0}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "androidBridge"

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/getcapacitor/Bridge;->getConfig()Lcom/getcapacitor/CapConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getcapacitor/CapConfig;->isUsingLegacyBridge()Z

    move-result v0

    if-nez v0, :cond_0

    .line 30
    new-instance v0, Lcom/getcapacitor/MessageHandler$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/getcapacitor/MessageHandler$$ExternalSyntheticLambda0;-><init>(Lcom/getcapacitor/MessageHandler;)V

    .line 39
    .local v0, "capListener":Landroidx/webkit/WebViewCompat$WebMessageListener;
    :try_start_0
    invoke-virtual {p1}, Lcom/getcapacitor/Bridge;->getAllowedOriginRules()Ljava/util/Set;

    move-result-object v2

    invoke-static {p2, v1, v2, v0}, Landroidx/webkit/WebViewCompat;->addWebMessageListener(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;Landroidx/webkit/WebViewCompat$WebMessageListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    goto :goto_0

    .line 40
    :catch_0
    move-exception v2

    .line 41
    .local v2, "ex":Ljava/lang/Exception;
    invoke-virtual {p2, p0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    .end local v0    # "capListener":Landroidx/webkit/WebViewCompat$WebMessageListener;
    .end local v2    # "ex":Ljava/lang/Exception;
    :goto_0
    goto :goto_1

    .line 44
    :cond_0
    invoke-virtual {p2, p0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    :goto_1
    return-void
.end method

.method private callPluginMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/getcapacitor/JSObject;)V
    .locals 6
    .param p1, "callbackId"    # Ljava/lang/String;
    .param p2, "pluginId"    # Ljava/lang/String;
    .param p3, "methodName"    # Ljava/lang/String;
    .param p4, "methodData"    # Lcom/getcapacitor/JSObject;

    .line 119
    new-instance v0, Lcom/getcapacitor/PluginCall;

    move-object v1, p0

    move-object v3, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    .end local p1    # "callbackId":Ljava/lang/String;
    .end local p2    # "pluginId":Ljava/lang/String;
    .end local p3    # "methodName":Ljava/lang/String;
    .end local p4    # "methodData":Lcom/getcapacitor/JSObject;
    .local v2, "pluginId":Ljava/lang/String;
    .local v3, "callbackId":Ljava/lang/String;
    .local v4, "methodName":Ljava/lang/String;
    .local v5, "methodData":Lcom/getcapacitor/JSObject;
    invoke-direct/range {v0 .. v5}, Lcom/getcapacitor/PluginCall;-><init>(Lcom/getcapacitor/MessageHandler;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    .line 120
    .local v0, "call":Lcom/getcapacitor/PluginCall;
    iget-object p1, p0, Lcom/getcapacitor/MessageHandler;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {p1, v2, v4, v0}, Lcom/getcapacitor/Bridge;->callPluginMethod(Ljava/lang/String;Ljava/lang/String;Lcom/getcapacitor/PluginCall;)V

    .line 121
    return-void
.end method

.method static synthetic lambda$legacySendResponseMessage$1(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1
    .param p0, "webView"    # Landroid/webkit/WebView;
    .param p1, "runScript"    # Ljava/lang/String;

    .line 115
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private synthetic lambda$new$0(Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "message"    # Landroidx/webkit/WebMessageCompat;
    .param p3, "sourceOrigin"    # Landroid/net/Uri;
    .param p4, "isMainFrame"    # Z
    .param p5, "replyProxy"    # Landroidx/webkit/JavaScriptReplyProxy;

    .line 31
    if-eqz p4, :cond_0

    .line 32
    invoke-virtual {p2}, Landroidx/webkit/WebMessageCompat;->getData()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/getcapacitor/MessageHandler;->postMessage(Ljava/lang/String;)V

    .line 33
    iput-object p5, p0, Lcom/getcapacitor/MessageHandler;->javaScriptReplyProxy:Landroidx/webkit/JavaScriptReplyProxy;

    goto :goto_0

    .line 35
    :cond_0
    const-string v0, "Plugin execution is allowed in Main Frame only"

    invoke-static {v0}, Lcom/getcapacitor/Logger;->warn(Ljava/lang/String;)V

    .line 37
    :goto_0
    return-void
.end method

.method private legacySendResponseMessage(Lcom/getcapacitor/PluginResult;)V
    .locals 3
    .param p1, "data"    # Lcom/getcapacitor/PluginResult;

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.Capacitor.fromNative("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/getcapacitor/PluginResult;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 114
    .local v0, "runScript":Ljava/lang/String;
    iget-object v1, p0, Lcom/getcapacitor/MessageHandler;->webView:Landroid/webkit/WebView;

    .line 115
    .local v1, "webView":Landroid/webkit/WebView;
    new-instance v2, Lcom/getcapacitor/MessageHandler$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v0}, Lcom/getcapacitor/MessageHandler$$ExternalSyntheticLambda1;-><init>(Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 116
    return-void
.end method


# virtual methods
.method public postMessage(Ljava/lang/String;)V
    .locals 3
    .param p1, "jsonStr"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 57
    :try_start_0
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0, p1}, Lcom/getcapacitor/JSObject;-><init>(Ljava/lang/String;)V

    .line 59
    .local v0, "postData":Lcom/getcapacitor/JSObject;
    const-string v1, "type"

    invoke-virtual {v0, v1}, Lcom/getcapacitor/JSObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 61
    .local v1, "type":Ljava/lang/String;
    if-nez v1, :cond_0

    const-string v2, "message"

    move-object v1, v2

    .line 63
    :cond_0
    iget-object v2, p0, Lcom/getcapacitor/MessageHandler;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v2, v1}, Lcom/getcapacitor/Bridge;->getCallInterceptor(Ljava/lang/String;)Lcom/getcapacitor/MessageHandler$Interceptor;

    move-result-object v2

    .line 64
    .local v2, "interceptor":Lcom/getcapacitor/MessageHandler$Interceptor;
    if-eqz v2, :cond_1

    .line 65
    invoke-interface {v2, v0}, Lcom/getcapacitor/MessageHandler$Interceptor;->intercept(Lcom/getcapacitor/JSObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    .end local v0    # "postData":Lcom/getcapacitor/JSObject;
    .end local v1    # "type":Ljava/lang/String;
    .end local v2    # "interceptor":Lcom/getcapacitor/MessageHandler$Interceptor;
    :cond_1
    goto :goto_0

    .line 67
    :catch_0
    move-exception v0

    .line 68
    .local v0, "ex":Ljava/lang/Exception;
    const-string v1, "Post message error:"

    invoke-static {v1, v0}, Lcom/getcapacitor/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 70
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public sendResponseMessage(Lcom/getcapacitor/PluginCall;Lcom/getcapacitor/PluginResult;Lcom/getcapacitor/PluginResult;)V
    .locals 5
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .param p2, "successResult"    # Lcom/getcapacitor/PluginResult;
    .param p3, "errorResult"    # Lcom/getcapacitor/PluginResult;

    .line 74
    :try_start_0
    new-instance v0, Lcom/getcapacitor/PluginResult;

    invoke-direct {v0}, Lcom/getcapacitor/PluginResult;-><init>()V

    .line 75
    .local v0, "data":Lcom/getcapacitor/PluginResult;
    const-string v1, "save"

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->isKeptAlive()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/PluginResult;->put(Ljava/lang/String;Z)Lcom/getcapacitor/PluginResult;

    .line 76
    const-string v1, "callbackId"

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getCallbackId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/PluginResult;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/PluginResult;

    .line 77
    const-string v1, "pluginId"

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getPluginId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/PluginResult;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/PluginResult;

    .line 78
    const-string v1, "methodName"

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getMethodName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/PluginResult;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/PluginResult;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    .line 81
    .local v3, "pluginResultInError":Z
    :goto_0
    const-string v4, "success"

    if-eqz v3, :cond_1

    .line 82
    :try_start_1
    invoke-virtual {v0, v4, v1}, Lcom/getcapacitor/PluginResult;->put(Ljava/lang/String;Z)Lcom/getcapacitor/PluginResult;

    .line 83
    const-string v1, "error"

    invoke-virtual {v0, v1, p3}, Lcom/getcapacitor/PluginResult;->put(Ljava/lang/String;Lcom/getcapacitor/PluginResult;)Lcom/getcapacitor/PluginResult;

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Sending plugin error: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/getcapacitor/PluginResult;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;)V

    goto :goto_1

    .line 86
    :cond_1
    invoke-virtual {v0, v4, v2}, Lcom/getcapacitor/PluginResult;->put(Ljava/lang/String;Z)Lcom/getcapacitor/PluginResult;

    .line 87
    if-eqz p2, :cond_2

    .line 88
    const-string v1, "data"

    invoke-virtual {v0, v1, p2}, Lcom/getcapacitor/PluginResult;->put(Ljava/lang/String;Lcom/getcapacitor/PluginResult;)Lcom/getcapacitor/PluginResult;

    .line 92
    :cond_2
    :goto_1
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getCallbackId()Ljava/lang/String;

    move-result-object v1

    const-string v4, "-1"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    xor-int/2addr v1, v2

    .line 93
    .local v1, "isValidCallbackId":Z
    nop

    .line 102
    iget-object v2, p0, Lcom/getcapacitor/MessageHandler;->bridge:Lcom/getcapacitor/Bridge;

    .line 93
    if-eqz v1, :cond_5

    .line 94
    :try_start_2
    invoke-virtual {v2}, Lcom/getcapacitor/Bridge;->getConfig()Lcom/getcapacitor/CapConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/getcapacitor/CapConfig;->isUsingLegacyBridge()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 95
    invoke-direct {p0, v0}, Lcom/getcapacitor/MessageHandler;->legacySendResponseMessage(Lcom/getcapacitor/PluginResult;)V

    goto :goto_2

    .line 96
    :cond_3
    const-string v2, "WEB_MESSAGE_LISTENER"

    invoke-static {v2}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/getcapacitor/MessageHandler;->javaScriptReplyProxy:Landroidx/webkit/JavaScriptReplyProxy;

    if-eqz v2, :cond_4

    .line 97
    iget-object v2, p0, Lcom/getcapacitor/MessageHandler;->javaScriptReplyProxy:Landroidx/webkit/JavaScriptReplyProxy;

    invoke-virtual {v0}, Lcom/getcapacitor/PluginResult;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroidx/webkit/JavaScriptReplyProxy;->postMessage(Ljava/lang/String;)V

    goto :goto_2

    .line 99
    :cond_4
    invoke-direct {p0, v0}, Lcom/getcapacitor/MessageHandler;->legacySendResponseMessage(Lcom/getcapacitor/PluginResult;)V

    goto :goto_2

    .line 102
    :cond_5
    invoke-virtual {v2}, Lcom/getcapacitor/Bridge;->getApp()Lcom/getcapacitor/App;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/getcapacitor/App;->fireRestoredResult(Lcom/getcapacitor/PluginResult;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 106
    .end local v0    # "data":Lcom/getcapacitor/PluginResult;
    .end local v1    # "isValidCallbackId":Z
    .end local v3    # "pluginResultInError":Z
    :goto_2
    goto :goto_3

    .line 104
    :catch_0
    move-exception v0

    .line 105
    .local v0, "ex":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendResponseMessage: error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/getcapacitor/Logger;->error(Ljava/lang/String;)V

    .line 107
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_3
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->isKeptAlive()Z

    move-result v0

    if-nez v0, :cond_6

    .line 108
    iget-object v0, p0, Lcom/getcapacitor/MessageHandler;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->release(Lcom/getcapacitor/Bridge;)V

    .line 110
    :cond_6
    return-void
.end method
