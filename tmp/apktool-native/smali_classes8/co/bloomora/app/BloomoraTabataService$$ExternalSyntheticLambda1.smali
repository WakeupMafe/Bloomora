.class public final synthetic Lco/bloomora/app/BloomoraTabataService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lco/bloomora/app/BloomoraTabataService$Event;

    check-cast p2, Lco/bloomora/app/BloomoraTabataService$Event;

    invoke-static {p1, p2}, Lco/bloomora/app/BloomoraTabataService;->lambda$parseEvents$1(Lco/bloomora/app/BloomoraTabataService$Event;Lco/bloomora/app/BloomoraTabataService$Event;)I

    move-result p1

    return p1
.end method
