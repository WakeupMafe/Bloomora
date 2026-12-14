.class public final synthetic Lcom/capacitorjs/plugins/app/AppPlugin$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/getcapacitor/App$AppRestoredListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/capacitorjs/plugins/app/AppPlugin;"
    method = "lambda$load$1"
    proto = "(Lcom/getcapacitor/PluginResult;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/capacitorjs/plugins/app/AppPlugin;


# direct methods
.method public synthetic constructor <init>(Lcom/capacitorjs/plugins/app/AppPlugin;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$$ExternalSyntheticLambda1;->f$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    return-void
.end method


# virtual methods
.method public final onAppRestored(Lcom/getcapacitor/PluginResult;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin$$ExternalSyntheticLambda1;->f$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v0, p1}, Lcom/capacitorjs/plugins/app/AppPlugin;->$r8$lambda$41o1nOk-UCZVlfIsKGFvib9vbmw(Lcom/capacitorjs/plugins/app/AppPlugin;Lcom/getcapacitor/PluginResult;)V

    return-void
.end method
