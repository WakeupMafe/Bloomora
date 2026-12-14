.class public final synthetic Landroidx/webkit/internal/ProfileStoreImpl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Landroidx/webkit/internal/ProfileStoreImpl;"
    method = "lambda$getOrCreateProfile$0"
    proto = "(Ljava/lang/String;Ljava/lang/String;)Landroidx/webkit/Profile;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Landroidx/webkit/internal/ProfileStoreImpl;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroidx/webkit/internal/ProfileStoreImpl;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/webkit/internal/ProfileStoreImpl$$ExternalSyntheticLambda2;->f$0:Landroidx/webkit/internal/ProfileStoreImpl;

    iput-object p2, p0, Landroidx/webkit/internal/ProfileStoreImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/webkit/internal/ProfileStoreImpl$$ExternalSyntheticLambda2;->f$0:Landroidx/webkit/internal/ProfileStoreImpl;

    iget-object v1, p0, Landroidx/webkit/internal/ProfileStoreImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroidx/webkit/internal/ProfileStoreImpl;->lambda$getOrCreateProfile$0$androidx-webkit-internal-ProfileStoreImpl(Ljava/lang/String;Ljava/lang/String;)Landroidx/webkit/Profile;

    move-result-object p1

    return-object p1
.end method
