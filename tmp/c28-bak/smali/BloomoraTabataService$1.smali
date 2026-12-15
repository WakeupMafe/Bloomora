.class Lco/bloomora/app/BloomoraTabataService$1;
.super Ljava/lang/Object;
.source "BloomoraTabataService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lco/bloomora/app/BloomoraTabataService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lco/bloomora/app/BloomoraTabataService;


# direct methods
.method constructor <init>(Lco/bloomora/app/BloomoraTabataService;)V
    .registers 2

    .line 66
    iput-object p1, p0, Lco/bloomora/app/BloomoraTabataService$1;->this$0:Lco/bloomora/app/BloomoraTabataService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 69
    iget-object v0, p0, Lco/bloomora/app/BloomoraTabataService$1;->this$0:Lco/bloomora/app/BloomoraTabataService;

    invoke-static {v0}, Lco/bloomora/app/BloomoraTabataService;->-$$Nest$mfireDue(Lco/bloomora/app/BloomoraTabataService;)V

    return-void
.end method
