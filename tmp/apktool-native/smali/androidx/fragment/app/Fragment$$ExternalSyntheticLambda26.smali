.class public final synthetic Landroidx/fragment/app/Fragment$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Landroidx/fragment/app/Fragment;"
    method = "lambda$performCreateView$6"
    proto = "(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Landroidx/fragment/app/Fragment;

.field public final synthetic f$1:Landroid/view/LayoutInflater;

.field public final synthetic f$2:Landroid/view/ViewGroup;

.field public final synthetic f$3:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/Fragment;Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/Fragment$$ExternalSyntheticLambda26;->f$0:Landroidx/fragment/app/Fragment;

    iput-object p2, p0, Landroidx/fragment/app/Fragment$$ExternalSyntheticLambda26;->f$1:Landroid/view/LayoutInflater;

    iput-object p3, p0, Landroidx/fragment/app/Fragment$$ExternalSyntheticLambda26;->f$2:Landroid/view/ViewGroup;

    iput-object p4, p0, Landroidx/fragment/app/Fragment$$ExternalSyntheticLambda26;->f$3:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Landroidx/fragment/app/Fragment$$ExternalSyntheticLambda26;->f$0:Landroidx/fragment/app/Fragment;

    iget-object v1, p0, Landroidx/fragment/app/Fragment$$ExternalSyntheticLambda26;->f$1:Landroid/view/LayoutInflater;

    iget-object v2, p0, Landroidx/fragment/app/Fragment$$ExternalSyntheticLambda26;->f$2:Landroid/view/ViewGroup;

    iget-object v3, p0, Landroidx/fragment/app/Fragment$$ExternalSyntheticLambda26;->f$3:Landroid/os/Bundle;

    invoke-virtual {v0, v1, v2, v3}, Landroidx/fragment/app/Fragment;->lambda$performCreateView$6$androidx-fragment-app-Fragment(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    return-void
.end method
