.class public Lco/bloomora/app/MainActivity;
.super Lcom/getcapacitor/BridgeActivity;
.source "MainActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcom/getcapacitor/BridgeActivity;-><init>()V

    return-void
.end method

.method private configureWebViewMedia()V
    .locals 3

    .line 21
    invoke-virtual {p0}, Lco/bloomora/app/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 22
    :cond_0
    invoke-virtual {p0}, Lco/bloomora/app/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    .line 23
    .local v0, "webView":Landroid/webkit/WebView;
    if-nez v0, :cond_1

    return-void

    .line 24
    :cond_1
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 25
    .local v1, "settings":Landroid/webkit/WebSettings;
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 26
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 27
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 13
    const-class v0, Lco/bloomora/app/BloomoraMediaPlugin;

    invoke-virtual {p0, v0}, Lco/bloomora/app/MainActivity;->registerPlugin(Ljava/lang/Class;)V

    const-class v0, Lco/bloomora/app/BloomoraAlarmPlugin;

    invoke-virtual {p0, v0}, Lco/bloomora/app/MainActivity;->registerPlugin(Ljava/lang/Class;)V

    const-class v0, Lco/bloomora/app/BloomoraTtsPlugin;

    invoke-virtual {p0, v0}, Lco/bloomora/app/MainActivity;->registerPlugin(Ljava/lang/Class;)V

    .line 14
    invoke-super {p0, p1}, Lcom/getcapacitor/BridgeActivity;->onCreate(Landroid/os/Bundle;)V

    .line 15
    invoke-static {p0}, Landroidx/activity/EdgeToEdge;->enable(Landroidx/activity/ComponentActivity;)V

    .line 16
    invoke-direct {p0}, Lco/bloomora/app/MainActivity;->configureWebViewMedia()V

    .line 17
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 31
    invoke-super {p0}, Lcom/getcapacitor/BridgeActivity;->onPause()V

    .line 33
    invoke-virtual {p0}, Lco/bloomora/app/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lco/bloomora/app/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 34
    invoke-virtual {p0}, Lco/bloomora/app/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->resumeTimers()V

    .line 36
    :cond_0
    return-void
.end method
