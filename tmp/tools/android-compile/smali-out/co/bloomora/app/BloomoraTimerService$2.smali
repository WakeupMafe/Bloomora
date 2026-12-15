.class Lco/bloomora/app/BloomoraTimerService$2;
.super Ljava/lang/Object;
.source "BloomoraTimerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lco/bloomora/app/BloomoraTimerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lco/bloomora/app/BloomoraTimerService;


# direct methods
.method constructor <init>(Lco/bloomora/app/BloomoraTimerService;)V
    .registers 2

    .line 90
    iput-object p1, p0, Lco/bloomora/app/BloomoraTimerService$2;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 93
    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService$2;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v0}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$mfinishAlertAndStop(Lco/bloomora/app/BloomoraTimerService;)V

    return-void
.end method
