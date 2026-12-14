.class public final synthetic Lcom/getcapacitor/BridgeWebChromeClient$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/getcapacitor/BridgeWebChromeClient;"
    method = "lambda$new$0"
    proto = "(Ljava/util/Map;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/getcapacitor/BridgeWebChromeClient;


# direct methods
.method public synthetic constructor <init>(Lcom/getcapacitor/BridgeWebChromeClient;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/getcapacitor/BridgeWebChromeClient$$ExternalSyntheticLambda14;->f$0:Lcom/getcapacitor/BridgeWebChromeClient;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/getcapacitor/BridgeWebChromeClient$$ExternalSyntheticLambda14;->f$0:Lcom/getcapacitor/BridgeWebChromeClient;

    check-cast p1, Ljava/util/Map;

    invoke-static {v0, p1}, Lcom/getcapacitor/BridgeWebChromeClient;->$r8$lambda$1rYvFa--8-RTTjKwt3c-0WeZc10(Lcom/getcapacitor/BridgeWebChromeClient;Ljava/util/Map;)V

    return-void
.end method
