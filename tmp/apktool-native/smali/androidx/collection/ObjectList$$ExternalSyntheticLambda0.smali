.class public final synthetic Landroidx/collection/ObjectList$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Landroidx/collection/ObjectList;"
    method = "toString$lambda$0"
    proto = "(Landroidx/collection/ObjectList;Ljava/lang/Object;)Ljava/lang/CharSequence;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Landroidx/collection/ObjectList;


# direct methods
.method public synthetic constructor <init>(Landroidx/collection/ObjectList;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/collection/ObjectList$$ExternalSyntheticLambda0;->f$0:Landroidx/collection/ObjectList;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/collection/ObjectList$$ExternalSyntheticLambda0;->f$0:Landroidx/collection/ObjectList;

    invoke-static {v0, p1}, Landroidx/collection/ObjectList;->toString$lambda$0(Landroidx/collection/ObjectList;Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method
