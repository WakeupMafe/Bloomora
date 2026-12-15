.class public final synthetic Lco/bloomora/app/BloomoraTtsPlugin$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# instance fields
.field public final synthetic f$0:Lco/bloomora/app/BloomoraTtsPlugin;


# direct methods
.method public synthetic constructor <init>(Lco/bloomora/app/BloomoraTtsPlugin;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lco/bloomora/app/BloomoraTtsPlugin$$ExternalSyntheticLambda0;->f$0:Lco/bloomora/app/BloomoraTtsPlugin;

    return-void
.end method


# virtual methods
.method public final onInit(I)V
    .registers 3

    iget-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin$$ExternalSyntheticLambda0;->f$0:Lco/bloomora/app/BloomoraTtsPlugin;

    invoke-virtual {v0, p1}, Lco/bloomora/app/BloomoraTtsPlugin;->lambda$initEngine$0$co-bloomora-app-BloomoraTtsPlugin(I)V

    return-void
.end method
