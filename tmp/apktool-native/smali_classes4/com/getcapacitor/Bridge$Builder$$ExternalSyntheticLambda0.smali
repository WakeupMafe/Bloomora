.class public final synthetic Lcom/getcapacitor/Bridge$Builder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/getcapacitor/MessageHandler$Interceptor;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/getcapacitor/Bridge$Builder;"
    method = "lambda$create$0"
    proto = "(Lcom/getcapacitor/Bridge;Lcom/getcapacitor/JSObject;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/getcapacitor/Bridge;


# direct methods
.method public synthetic constructor <init>(Lcom/getcapacitor/Bridge;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/getcapacitor/Bridge$Builder$$ExternalSyntheticLambda0;->f$0:Lcom/getcapacitor/Bridge;

    return-void
.end method


# virtual methods
.method public final intercept(Lcom/getcapacitor/JSObject;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/getcapacitor/Bridge$Builder$$ExternalSyntheticLambda0;->f$0:Lcom/getcapacitor/Bridge;

    invoke-static {v0, p1}, Lcom/getcapacitor/Bridge$Builder;->lambda$create$0(Lcom/getcapacitor/Bridge;Lcom/getcapacitor/JSObject;)V

    return-void
.end method
