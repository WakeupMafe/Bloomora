.class public final synthetic Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/getcapacitor/plugin/SystemBars;"
    method = "lambda$injectSafeAreaCSS$5"
    proto = "(FFFF)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/getcapacitor/plugin/SystemBars;

.field public final synthetic f$1:F

.field public final synthetic f$2:F

.field public final synthetic f$3:F

.field public final synthetic f$4:F


# direct methods
.method public synthetic constructor <init>(Lcom/getcapacitor/plugin/SystemBars;FFFF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$0:Lcom/getcapacitor/plugin/SystemBars;

    iput p2, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$1:F

    iput p3, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$2:F

    iput p4, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$3:F

    iput p5, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$4:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$0:Lcom/getcapacitor/plugin/SystemBars;

    iget v1, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$1:F

    iget v2, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$2:F

    iget v3, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$3:F

    iget v4, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda2;->f$4:F

    invoke-static {v0, v1, v2, v3, v4}, Lcom/getcapacitor/plugin/SystemBars;->$r8$lambda$TNHKhinwCcf5MkP4ahZdrUqtU1k(Lcom/getcapacitor/plugin/SystemBars;FFFF)V

    return-void
.end method
