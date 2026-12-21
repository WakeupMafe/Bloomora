.class Lco/bloomora/app/BloomoraAlarmScheduler$1;
.super Ljava/lang/Object;
.source "BloomoraAlarmScheduler.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lco/bloomora/app/BloomoraAlarmScheduler;->trimToGlobalCap(Landroid/content/Context;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "[J>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 295
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 295
    check-cast p1, [J

    check-cast p2, [J

    invoke-virtual {p0, p1, p2}, Lco/bloomora/app/BloomoraAlarmScheduler$1;->compare([J[J)I

    move-result p1

    return p1
.end method

.method public compare([J[J)I
    .registers 6

    const/4 v0, 0x0

    .line 298
    aget-wide v1, p1, v0

    aget-wide p1, p2, v0

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method
