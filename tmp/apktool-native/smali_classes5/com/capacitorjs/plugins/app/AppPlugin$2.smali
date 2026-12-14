.class Lcom/capacitorjs/plugins/app/AppPlugin$2;
.super Ljava/lang/Object;
.source "AppPlugin.java"

# interfaces
.implements Landroid/window/OnBackAnimationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/capacitorjs/plugins/app/AppPlugin;->setupBackGestureHandlers()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/capacitorjs/plugins/app/AppPlugin;


# direct methods
.method constructor <init>(Lcom/capacitorjs/plugins/app/AppPlugin;)V
    .locals 0
    .param p1, "this$0"    # Lcom/capacitorjs/plugins/app/AppPlugin;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 242
    iput-object p1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackCancelled()V
    .locals 4

    .line 302
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const-string v1, "edgeGesture"

    invoke-static {v0, v1}, Lcom/capacitorjs/plugins/app/AppPlugin;->access$1200(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 303
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 304
    .local v0, "data":Lcom/getcapacitor/JSObject;
    const-string v2, "phase"

    const-string v3, "cancel"

    invoke-virtual {v0, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 305
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fgetlastEdgeProgress(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/Float;

    move-result-object v2

    const-string v3, "progress"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 306
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fgetlastEdgeTouchX(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/Float;

    move-result-object v2

    const-string v3, "touchX"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 307
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fgetlastEdgeTouchY(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/Float;

    move-result-object v2

    const-string v3, "touchY"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 308
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fgetactiveEdge(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "swipeEdge"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 310
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const/4 v3, 0x1

    invoke-static {v2, v1, v0, v3}, Lcom/capacitorjs/plugins/app/AppPlugin;->access$1300(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    .line 312
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeProgress(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 313
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeTouchX(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 314
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeTouchY(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 315
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputactiveEdge(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)V

    .line 317
    .end local v0    # "data":Lcom/getcapacitor/JSObject;
    :cond_0
    return-void
.end method

.method public onBackInvoked()V
    .locals 4

    .line 245
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const-string v1, "edgeGesture"

    invoke-static {v0, v1}, Lcom/capacitorjs/plugins/app/AppPlugin;->access$600(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 247
    .local v0, "data":Lcom/getcapacitor/JSObject;
    const-string v2, "phase"

    const-string v3, "commit"

    invoke-virtual {v0, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 248
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fgetlastEdgeProgress(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/Float;

    move-result-object v2

    const-string v3, "progress"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 249
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fgetlastEdgeTouchX(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/Float;

    move-result-object v2

    const-string v3, "touchX"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 250
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fgetlastEdgeTouchY(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/Float;

    move-result-object v2

    const-string v3, "touchY"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 251
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fgetactiveEdge(Lcom/capacitorjs/plugins/app/AppPlugin;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "swipeEdge"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 253
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const/4 v3, 0x1

    invoke-static {v2, v1, v0, v3}, Lcom/capacitorjs/plugins/app/AppPlugin;->access$700(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    .line 255
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeProgress(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 256
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeTouchX(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 257
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeTouchY(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 258
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputactiveEdge(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)V

    .line 260
    .end local v0    # "data":Lcom/getcapacitor/JSObject;
    :cond_0
    return-void
.end method

.method public onBackProgressed(Landroid/window/BackEvent;)V
    .locals 6
    .param p1, "backEvent"    # Landroid/window/BackEvent;

    .line 283
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const-string v1, "edgeGesture"

    invoke-static {v0, v1}, Lcom/capacitorjs/plugins/app/AppPlugin;->access$1000(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 284
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 285
    .local v0, "data":Lcom/getcapacitor/JSObject;
    const-string v2, "phase"

    const-string v3, "progress"

    invoke-virtual {v0, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 286
    invoke-virtual {p1}, Landroid/window/BackEvent;->getProgress()F

    move-result v2

    float-to-double v4, v2

    invoke-virtual {v0, v3, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    .line 287
    invoke-virtual {p1}, Landroid/window/BackEvent;->getTouchX()F

    move-result v2

    float-to-double v2, v2

    const-string v4, "touchX"

    invoke-virtual {v0, v4, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    .line 288
    invoke-virtual {p1}, Landroid/window/BackEvent;->getTouchY()F

    move-result v2

    float-to-double v2, v2

    const-string v4, "touchY"

    invoke-virtual {v0, v4, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    .line 289
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getSwipeEdge()I

    move-result v3

    invoke-static {v2, v3}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$mgetSwipeEdge(Lcom/capacitorjs/plugins/app/AppPlugin;I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "swipeEdge"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 291
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const/4 v3, 0x1

    invoke-static {v2, v1, v0, v3}, Lcom/capacitorjs/plugins/app/AppPlugin;->access$1100(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    .line 293
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getProgress()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeProgress(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 294
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getTouchX()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeTouchX(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 295
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getTouchY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeTouchY(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 296
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getSwipeEdge()I

    move-result v3

    invoke-static {v2, v3}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$mgetSwipeEdge(Lcom/capacitorjs/plugins/app/AppPlugin;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputactiveEdge(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)V

    .line 298
    .end local v0    # "data":Lcom/getcapacitor/JSObject;
    :cond_0
    return-void
.end method

.method public onBackStarted(Landroid/window/BackEvent;)V
    .locals 5
    .param p1, "backEvent"    # Landroid/window/BackEvent;

    .line 264
    iget-object v0, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const-string v1, "edgeGesture"

    invoke-static {v0, v1}, Lcom/capacitorjs/plugins/app/AppPlugin;->access$800(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 265
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 266
    .local v0, "data":Lcom/getcapacitor/JSObject;
    const-string v2, "phase"

    const-string v3, "start"

    invoke-virtual {v0, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 267
    invoke-virtual {p1}, Landroid/window/BackEvent;->getProgress()F

    move-result v2

    float-to-double v2, v2

    const-string v4, "progress"

    invoke-virtual {v0, v4, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    .line 268
    invoke-virtual {p1}, Landroid/window/BackEvent;->getTouchX()F

    move-result v2

    float-to-double v2, v2

    const-string v4, "touchX"

    invoke-virtual {v0, v4, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    .line 269
    invoke-virtual {p1}, Landroid/window/BackEvent;->getTouchY()F

    move-result v2

    float-to-double v2, v2

    const-string v4, "touchY"

    invoke-virtual {v0, v4, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    .line 270
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getSwipeEdge()I

    move-result v3

    invoke-static {v2, v3}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$mgetSwipeEdge(Lcom/capacitorjs/plugins/app/AppPlugin;I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "swipeEdge"

    invoke-virtual {v0, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 272
    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    const/4 v3, 0x1

    invoke-static {v2, v1, v0, v3}, Lcom/capacitorjs/plugins/app/AppPlugin;->access$900(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    .line 274
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getProgress()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeProgress(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 275
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getTouchX()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeTouchX(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 276
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getTouchY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputlastEdgeTouchY(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/Float;)V

    .line 277
    iget-object v1, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    iget-object v2, p0, Lcom/capacitorjs/plugins/app/AppPlugin$2;->this$0:Lcom/capacitorjs/plugins/app/AppPlugin;

    invoke-virtual {p1}, Landroid/window/BackEvent;->getSwipeEdge()I

    move-result v3

    invoke-static {v2, v3}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$mgetSwipeEdge(Lcom/capacitorjs/plugins/app/AppPlugin;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/capacitorjs/plugins/app/AppPlugin;->-$$Nest$fputactiveEdge(Lcom/capacitorjs/plugins/app/AppPlugin;Ljava/lang/String;)V

    .line 279
    .end local v0    # "data":Lcom/getcapacitor/JSObject;
    :cond_0
    return-void
.end method
