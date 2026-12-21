.class Lco/bloomora/app/BloomoraTimerService$1;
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

    .line 72
    iput-object p1, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 75
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 76
    iget-object v2, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v2}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$fgetarmedEndsAt(Lco/bloomora/app/BloomoraTimerService;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_2e

    const-wide/16 v2, 0x32

    add-long/2addr v2, v0

    iget-object v4, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v4}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$fgetarmedEndsAt(Lco/bloomora/app/BloomoraTimerService;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gez v2, :cond_2e

    .line 77
    iget-object v2, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v2}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$fgethandler(Lco/bloomora/app/BloomoraTimerService;)Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v3}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$fgetarmedEndsAt(Lco/bloomora/app/BloomoraTimerService;)J

    move-result-wide v3

    sub-long/2addr v3, v0

    invoke-virtual {v2, p0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 80
    :cond_2e
    iget-object v5, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v5}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$fgetarmedAlarmId(Lco/bloomora/app/BloomoraTimerService;)I

    move-result v6

    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v0}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$fgetarmedEndsAt(Lco/bloomora/app/BloomoraTimerService;)J

    move-result-wide v7

    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v0}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$fgetendTitle(Lco/bloomora/app/BloomoraTimerService;)Ljava/lang/String;

    move-result-object v9

    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v0}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$fgetendBody(Lco/bloomora/app/BloomoraTimerService;)Ljava/lang/String;

    move-result-object v10

    iget-object v0, p0, Lco/bloomora/app/BloomoraTimerService$1;->this$0:Lco/bloomora/app/BloomoraTimerService;

    invoke-static {v0}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$fgeturl(Lco/bloomora/app/BloomoraTimerService;)Ljava/lang/String;

    move-result-object v11

    invoke-static/range {v5 .. v11}, Lco/bloomora/app/BloomoraTimerService;->-$$Nest$mfirePhaseEnd(Lco/bloomora/app/BloomoraTimerService;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
