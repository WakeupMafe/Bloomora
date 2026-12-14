.class public final synthetic Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/getcapacitor/plugin/SystemBars;"
    method = "lambda$initSystemBars$0"
    proto = "(Ljava/lang/String;Z)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/getcapacitor/plugin/SystemBars;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/getcapacitor/plugin/SystemBars;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda4;->f$0:Lcom/getcapacitor/plugin/SystemBars;

    iput-object p2, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda4;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda4;->f$0:Lcom/getcapacitor/plugin/SystemBars;

    iget-object v1, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/getcapacitor/plugin/SystemBars$$ExternalSyntheticLambda4;->f$2:Z

    invoke-static {v0, v1, v2}, Lcom/getcapacitor/plugin/SystemBars;->$r8$lambda$EvylPBzZjLdoAOeHbCFhbstdvp8(Lcom/getcapacitor/plugin/SystemBars;Ljava/lang/String;Z)V

    return-void
.end method
