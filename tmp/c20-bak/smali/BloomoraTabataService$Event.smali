.class final Lco/bloomora/app/BloomoraTabataService$Event;
.super Ljava/lang/Object;
.source "BloomoraTabataService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lco/bloomora/app/BloomoraTabataService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Event"
.end annotation


# instance fields
.field block:Ljava/lang/String;

.field blockEndsAt:J

.field body:Ljava/lang/String;

.field elapsedAt:J

.field speak:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lco/bloomora/app/BloomoraTabataService$Event-IA;)V
    .registers 2

    invoke-direct {p0}, Lco/bloomora/app/BloomoraTabataService$Event;-><init>()V

    return-void
.end method
