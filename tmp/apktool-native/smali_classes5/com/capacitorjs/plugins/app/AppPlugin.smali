.class public Lcom/capacitorjs/plugins/app/AppPlugin;
.super Lcom/getcapacitor/Plugin;
.source "AppPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "App"
.end annotation


# static fields
.field private static final EVENT_BACK_BUTTON:Ljava/lang/String; = "backButton"

.field private static final EVENT_BACK_GESTURE:Ljava/lang/String; = "edgeGesture"

.field private static final EVENT_PAUSE:Ljava/lang/String; = "pause"

.field private static final EVENT_RESTORED_RESULT:Ljava/lang/String; = "appRestoredResult"

.field private static final EVENT_RESUME:Ljava/lang/String; = "resume"

.field private static final EVENT_STATE_CHANGE:Ljava/lang/String; = "appStateChange"

.field private static final EVENT_URL_OPEN:Ljava/lang/String; = "appUrlOpen"


# instance fields
.field private activeEdge:Ljava/lang/String;

.field private backButtonHandlerEnabled:Z

.field private canUseEdgeGesture:Z

.field private edgeGestureHandlerEnabled:Z

.field private hasPausedEver:Z

.field private lastEdgeProgress:Ljava/lang/Float;

.field private lastEdgeTouchX:Ljava/lang/Float;

.field private lastEdgeTouchY:Ljava/lang/Float;

.field private onBackAnimationCallback:Landroid/window/OnBackAnimationCallback;

.field private onBackPressedCallback:Landroidx/activity/OnBackPressedCallback;


# direct methods
.method public static synthetic $r8$lambda$41o1nOk-UCZVlfIsKGFvib9vbmw(Lcom/capacitorjs/plugins/app/AppPlugin;Lcom/getcapacitor/PluginResult;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/app/AppPlugin;->lambda$load$1(Lcom/getcapacitor/PluginResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ww9YqzOCEd_IhnO6BZ9HmlXy1-g(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/app/AppPlugin;->lambda$load$0(Ljava/lang/Boolean;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetactiveEdge(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->activeEdge:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastEdgeProgress(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/Float;
    .locals 0

    iget-object p0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->lastEdgeProgress:Ljava/lang/Float;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastEdgeTouchX(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/Float;
    .locals 0

    iget-object p0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->lastEdgeTouchX:Ljava/lang/Float;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastEdgeTouchY(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/Float;
    .locals 0

    iget-object p0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->lastEdgeTouchY:Ljava/lang/Float;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputactiveEdge(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->activeEdge:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastEdgeProgress(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V
    .locals 0

    iput-object p1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->lastEdgeProgress:Ljava/lang/Float;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastEdgeTouchX(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V
    .locals 0

    iput-object p1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->lastEdgeTouchX:Ljava/lang/Float;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastEdgeTouchY(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V
    .locals 0

    iput-object p1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->lastEdgeTouchY:Ljava/lang/Float;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetSwipeEdge(Lcom/capacitorjs/plugins/app/AppPlugin;I)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/app/AppPlugin;->getSwipeEdge(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 3

    .line 30
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    .line 39
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->hasPausedEver:Z

    .line 40
    iput-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->backButtonHandlerEnabled:Z

    .line 41
    iput-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->edgeGestureHandlerEnabled:Z

    .line 42
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->canUseEdgeGesture:Z

    .line 47
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->activeEdge:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->lastEdgeProgress:Ljava/lang/Float;

    .line 49
    iput-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->lastEdgeTouchX:Ljava/lang/Float;

    .line 50
    iput-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->lastEdgeTouchY:Ljava/lang/Float;

    return-void
.end method

.method static synthetic access$000(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;

    .line 30
    invoke-virtual {p0, p1}, Lcom/capacitorjs/plugins/app/AppPlugin;->hasListeners(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lcom/capacitorjs/plugins/app/AppPlugin;)Lcom/getcapacitor/Bridge;
    .locals 1
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;

    .line 30
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;

    .line 30
    invoke-virtual {p0, p1}, Lcom/capacitorjs/plugins/app/AppPlugin;->hasListeners(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1100(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Lcom/getcapacitor/JSObject;
    .param p3, "x3"    # Z

    .line 30
    invoke-virtual {p0, p1, p2, p3}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    return-void
.end method

.method static synthetic access$1200(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;

    .line 30
    invoke-virtual {p0, p1}, Lcom/capacitorjs/plugins/app/AppPlugin;->hasListeners(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1300(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Lcom/getcapacitor/JSObject;
    .param p3, "x3"    # Z

    .line 30
    invoke-virtual {p0, p1, p2, p3}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/capacitorjs/plugins/app/AppPlugin;)Lcom/getcapacitor/Bridge;
    .locals 1
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;

    .line 30
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    return-object v0
.end method

.method static synthetic access$300(Lcom/capacitorjs/plugins/app/AppPlugin;)Lcom/getcapacitor/Bridge;
    .locals 1
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;

    .line 30
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    return-object v0
.end method

.method static synthetic access$400(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Lcom/getcapacitor/JSObject;
    .param p3, "x3"    # Z

    .line 30
    invoke-virtual {p0, p1, p2, p3}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    return-void
.end method

.method static synthetic access$500(Lcom/capacitorjs/plugins/app/AppPlugin;)Lcom/getcapacitor/Bridge;
    .locals 1
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;

    .line 30
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    return-object v0
.end method

.method static synthetic access$600(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;

    .line 30
    invoke-virtual {p0, p1}, Lcom/capacitorjs/plugins/app/AppPlugin;->hasListeners(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$700(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Lcom/getcapacitor/JSObject;
    .param p3, "x3"    # Z

    .line 30
    invoke-virtual {p0, p1, p2, p3}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    return-void
.end method

.method static synthetic access$800(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;

    .line 30
    invoke-virtual {p0, p1}, Lcom/capacitorjs/plugins/app/AppPlugin;->hasListeners(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$900(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Lcom/getcapacitor/JSObject;
    .param p3, "x3"    # Z

    .line 30
    invoke-virtual {p0, p1, p2, p3}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    return-void
.end method

.method private applyBackButtonHandlerState()V
    .locals 2

    .line 185
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

    if-eqz v0, :cond_1

    .line 186
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

    iget-boolean v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->backButtonHandlerEnabled:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->edgeGestureHandlerEnabled:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroidx/activity/OnBackPressedCallback;->setEnabled(Z)V

    .line 188
    :cond_1
    return-void
.end method

.method private getSwipeEdge(I)Ljava/lang/String;
    .locals 1
    .param p1, "edge"    # I

    .line 338
    packed-switch p1, :pswitch_data_0

    .line 341
    const-string v0, "none"

    goto :goto_0

    .line 340
    :pswitch_0
    const-string v0, "right"

    goto :goto_0

    .line 339
    :pswitch_1
    const-string v0, "left"

    .line 338
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private synthetic lambda$load$0(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "isActive"    # Ljava/lang/Boolean;

    .line 57
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getLogTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Firing change: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 59
    .local v0, "data":Lcom/getcapacitor/JSObject;
    const-string v1, "isActive"

    invoke-virtual {v0, v1, p1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 60
    const-string v1, "appStateChange"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    .line 61
    return-void
.end method

.method private synthetic lambda$load$1(Lcom/getcapacitor/PluginResult;)V
    .locals 3
    .param p1, "result"    # Lcom/getcapacitor/PluginResult;

    .line 64
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getLogTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Firing restored result"

    invoke-static {v0, v1}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p1}, Lcom/getcapacitor/PluginResult;->getWrappedResult()Lcom/getcapacitor/JSObject;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "appRestoredResult"

    invoke-virtual {p0, v2, v0, v1}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    .line 66
    return-void
.end method

.method private setupBackGestureHandlers()V
    .locals 3

    .line 237
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_1

    .line 238
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackAnimationCallback:Landroid/window/OnBackAnimationCallback;

    if-eqz v0, :cond_0

    .line 239
    return-void

    .line 242
    :cond_0
    new-instance v0, Lcom/capacitorjs/plugins/app/AppPlugin$2;

    invoke-direct {v0, p0}, Lcom/capacitorjs/plugins/app/AppPlugin$2;-><init>(Lcom/capacitorjs/plugins/app/AppPlugin;)V

    iput-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackAnimationCallback:Landroid/window/OnBackAnimationCallback;

    .line 320
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    .line 321
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackAnimationCallback:Landroid/window/OnBackAnimationCallback;

    .line 322
    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 324
    :cond_1
    return-void
.end method

.method private teardownBackGestureHandlers()V
    .locals 2

    .line 327
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_1

    .line 328
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackAnimationCallback:Landroid/window/OnBackAnimationCallback;

    if-nez v0, :cond_0

    .line 329
    return-void

    .line 332
    :cond_0
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackAnimationCallback:Landroid/window/OnBackAnimationCallback;

    invoke-interface {v0, v1}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V

    .line 333
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackAnimationCallback:Landroid/window/OnBackAnimationCallback;

    .line 335
    :cond_1
    return-void
.end method

.method private unsetAppListeners()V
    .locals 2

    .line 232
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getApp()Lcom/getcapacitor/App;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/getcapacitor/App;->setStatusChangeListener(Lcom/getcapacitor/App$AppStatusChangeListener;)V

    .line 233
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getApp()Lcom/getcapacitor/App;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/getcapacitor/App;->setAppRestoredListener(Lcom/getcapacitor/App$AppRestoredListener;)V

    .line 234
    return-void
.end method


# virtual methods
.method public exitApp(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 95
    invoke-direct {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->unsetAppListeners()V

    .line 96
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 97
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->finish()V

    .line 98
    return-void
.end method

.method public getAppLanguage(Lcom/getcapacitor/PluginCall;)V
    .locals 5
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 145
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 146
    .local v0, "ret":Lcom/getcapacitor/JSObject;
    invoke-static {}, Landroidx/appcompat/app/AppCompatDelegate;->getApplicationLocales()Landroidx/core/os/LocaleListCompat;

    move-result-object v1

    .line 147
    .local v1, "appLocales":Landroidx/core/os/LocaleListCompat;
    invoke-virtual {v1}, Landroidx/core/os/LocaleListCompat;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/core/os/LocaleListCompat;->get(I)Ljava/util/Locale;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 148
    .local v2, "appLocale":Ljava/util/Locale;
    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    :goto_1
    const-string v4, "value"

    invoke-virtual {v0, v4, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 149
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 150
    return-void
.end method

.method public getInfo(Lcom/getcapacitor/PluginCall;)V
    .locals 8
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 102
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 104
    .local v0, "data":Lcom/getcapacitor/JSObject;
    :try_start_0
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/getcapacitor/util/InternalUtils;->getPackageInfo(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 105
    .local v1, "pinfo":Landroid/content/pm/PackageInfo;
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 106
    .local v2, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    iget v3, v2, Landroid/content/pm/ApplicationInfo;->labelRes:I

    .line 107
    .local v3, "stringId":I
    if-nez v3, :cond_0

    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 108
    .local v4, "appName":Ljava/lang/String;
    :goto_0
    const-string v5, "name"

    invoke-virtual {v0, v5, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 109
    const-string v5, "id"

    iget-object v6, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v5, v6}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 110
    const-string v5, "build"

    invoke-static {v1}, Landroidx/core/content/pm/PackageInfoCompat;->getLongVersionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v6

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 111
    const-string v5, "version"

    iget-object v6, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v5, v6}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 112
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    .end local v1    # "pinfo":Landroid/content/pm/PackageInfo;
    .end local v2    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "stringId":I
    .end local v4    # "appName":Ljava/lang/String;
    goto :goto_1

    .line 113
    :catch_0
    move-exception v1

    .line 114
    .local v1, "ex":Ljava/lang/Exception;
    const-string v2, "Unable to get App Info"

    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 116
    .end local v1    # "ex":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method public getLaunchUrl(Lcom/getcapacitor/PluginCall;)V
    .locals 4
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 120
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getIntentUri()Landroid/net/Uri;

    move-result-object v0

    .line 121
    .local v0, "launchUri":Landroid/net/Uri;
    if-eqz v0, :cond_0

    .line 122
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 123
    .local v1, "d":Lcom/getcapacitor/JSObject;
    const-string v2, "url"

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 124
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 125
    .end local v1    # "d":Lcom/getcapacitor/JSObject;
    goto :goto_0

    .line 126
    :cond_0
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 128
    :goto_0
    return-void
.end method

.method public getState(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 132
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 133
    .local v0, "data":Lcom/getcapacitor/JSObject;
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v1}, Lcom/getcapacitor/Bridge;->getApp()Lcom/getcapacitor/App;

    move-result-object v1

    invoke-virtual {v1}, Lcom/getcapacitor/App;->isActive()Z

    move-result v1

    const-string v2, "isActive"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 134
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 135
    return-void
.end method

.method protected handleOnDestroy()V
    .locals 0

    .line 227
    invoke-direct {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->unsetAppListeners()V

    .line 228
    invoke-direct {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->teardownBackGestureHandlers()V

    .line 229
    return-void
.end method

.method protected handleOnNewIntent(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 196
    invoke-super {p0, p1}, Lcom/getcapacitor/Plugin;->handleOnNewIntent(Landroid/content/Intent;)V

    .line 198
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 199
    .local v0, "action":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 201
    .local v1, "url":Landroid/net/Uri;
    const-string v2, "android.intent.action.VIEW"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 205
    :cond_0
    new-instance v2, Lcom/getcapacitor/JSObject;

    invoke-direct {v2}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 206
    .local v2, "ret":Lcom/getcapacitor/JSObject;
    const-string v3, "url"

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 207
    const-string v3, "appUrlOpen"

    const/4 v4, 0x1

    invoke-virtual {p0, v3, v2, v4}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    .line 208
    return-void

    .line 202
    .end local v2    # "ret":Lcom/getcapacitor/JSObject;
    :cond_1
    :goto_0
    return-void
.end method

.method protected handleOnPause()V
    .locals 2

    .line 212
    invoke-super {p0}, Lcom/getcapacitor/Plugin;->handleOnPause()V

    .line 213
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->hasPausedEver:Z

    .line 214
    const-string v0, "pause"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    .line 215
    return-void
.end method

.method protected handleOnResume()V
    .locals 2

    .line 219
    invoke-super {p0}, Lcom/getcapacitor/Plugin;->handleOnResume()V

    .line 220
    iget-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->hasPausedEver:Z

    if-eqz v0, :cond_0

    .line 221
    const-string v0, "resume"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/capacitorjs/plugins/app/AppPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    .line 223
    :cond_0
    return-void
.end method

.method public load()V
    .locals 4

    .line 53
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v0

    const-string v1, "disableBackButtonHandler"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/PluginConfig;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->backButtonHandlerEnabled:Z

    .line 54
    iget-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->canUseEdgeGesture:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v0

    const-string v3, "enableEdgeGestureHandler"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/PluginConfig;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iput-boolean v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->edgeGestureHandlerEnabled:Z

    .line 56
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getApp()Lcom/getcapacitor/App;

    move-result-object v0

    new-instance v1, Lcom/capacitorjs/plugins/app/AppPlugin$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/capacitorjs/plugins/app/AppPlugin$$ExternalSyntheticLambda0;-><init>(Lcom/capacitorjs/plugins/app/AppPlugin;)V

    invoke-virtual {v0, v1}, Lcom/getcapacitor/App;->setStatusChangeListener(Lcom/getcapacitor/App$AppStatusChangeListener;)V

    .line 63
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getApp()Lcom/getcapacitor/App;

    move-result-object v0

    new-instance v1, Lcom/capacitorjs/plugins/app/AppPlugin$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/capacitorjs/plugins/app/AppPlugin$$ExternalSyntheticLambda1;-><init>(Lcom/capacitorjs/plugins/app/AppPlugin;)V

    invoke-virtual {v0, v1}, Lcom/getcapacitor/App;->setAppRestoredListener(Lcom/getcapacitor/App$AppRestoredListener;)V

    .line 68
    new-instance v0, Lcom/capacitorjs/plugins/app/AppPlugin$1;

    invoke-direct {v0, p0, v2}, Lcom/capacitorjs/plugins/app/AppPlugin$1;-><init>(Lcom/capacitorjs/plugins/app/AppPlugin;Z)V

    iput-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

    .line 84
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

    invoke-virtual {v0, v1, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 86
    iget-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->edgeGestureHandlerEnabled:Z

    if-eqz v0, :cond_1

    .line 87
    invoke-direct {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->setupBackGestureHandlers()V

    .line 90
    :cond_1
    invoke-direct {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->applyBackButtonHandlerState()V

    .line 91
    return-void
.end method

.method public minimizeApp(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 139
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AppCompatActivity;->moveTaskToBack(Z)Z

    .line 140
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 141
    return-void
.end method

.method public toggleBackButtonHandler(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->onBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

    if-nez v0, :cond_0

    .line 155
    const-string v0, "onBackPressedCallback is not set"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 156
    return-void

    .line 159
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "enabled"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->backButtonHandlerEnabled:Z

    .line 161
    invoke-direct {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->applyBackButtonHandlerState()V

    .line 162
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 163
    return-void
.end method

.method public toggleEdgeGestureHandler(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 167
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    if-nez v0, :cond_0

    .line 168
    const-string v0, "activity is null"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 169
    return-void

    .line 172
    :cond_0
    iget-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->canUseEdgeGesture:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v0, "enabled"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/getcapacitor/PluginCall;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    iput-boolean v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->edgeGestureHandlerEnabled:Z

    .line 173
    invoke-direct {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->applyBackButtonHandlerState()V

    .line 175
    iget-boolean v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin;->edgeGestureHandlerEnabled:Z

    if-eqz v0, :cond_2

    .line 176
    invoke-direct {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->setupBackGestureHandlers()V

    goto :goto_0

    .line 178
    :cond_2
    invoke-direct {p0}, Lcom/capacitorjs/plugins/app/AppPlugin;->teardownBackGestureHandlers()V

    .line 181
    :goto_0
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 182
    return-void
.end method
