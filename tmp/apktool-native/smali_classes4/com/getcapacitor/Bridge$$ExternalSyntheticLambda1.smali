.class public final synthetic Lcom/getcapacitor/Bridge$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/getcapacitor/Bridge;"
    method = "lambda$eval$1"
    proto = "(Ljava/lang/String;Landroid/webkit/ValueCallback;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/getcapacitor/Bridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/webkit/ValueCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/getcapacitor/Bridge;Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/getcapacitor/Bridge$$ExternalSyntheticLambda1;->f$0:Lcom/getcapacitor/Bridge;

    iput-object p2, p0, Lcom/getcapacitor/Bridge$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/getcapacitor/Bridge$$ExternalSyntheticLambda1;->f$2:Landroid/webkit/ValueCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/getcapacitor/Bridge$$ExternalSyntheticLambda1;->f$0:Lcom/getcapacitor/Bridge;

    iget-object v1, p0, Lcom/getcapacitor/Bridge$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/getcapacitor/Bridge$$ExternalSyntheticLambda1;->f$2:Landroid/webkit/ValueCallback;

    invoke-static {v0, v1, v2}, Lcom/getcapacitor/Bridge;->$r8$lambda$c8L_lcj5D7mie6Lox_r5YdIsoIQ(Lcom/getcapacitor/Bridge;Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
