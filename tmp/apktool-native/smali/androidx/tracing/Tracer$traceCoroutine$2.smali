.class public final Landroidx/tracing/Tracer$traceCoroutine$2;
.super Ljava/lang/Object;
.source "Tracer.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/tracing/Tracer;->traceCoroutine$default(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/tracing/EventMetadata;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTracer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Tracer.kt\nandroidx/tracing/Tracer$traceCoroutine$2\n*L\n1#1,451:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0xb0
.end annotation


# static fields
.field public static final INSTANCE:Landroidx/tracing/Tracer$traceCoroutine$2;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/tracing/Tracer$traceCoroutine$2;

    invoke-direct {v0}, Landroidx/tracing/Tracer$traceCoroutine$2;-><init>()V

    sput-object v0, Landroidx/tracing/Tracer$traceCoroutine$2;->INSTANCE:Landroidx/tracing/Tracer$traceCoroutine$2;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 322
    move-object v0, p1

    check-cast v0, Landroidx/tracing/EventMetadata;

    invoke-virtual {p0, v0}, Landroidx/tracing/Tracer$traceCoroutine$2;->invoke(Landroidx/tracing/EventMetadata;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/tracing/EventMetadata;)V
    .locals 0
    .param p1, "<this>"    # Landroidx/tracing/EventMetadata;

    .line 322
    return-void
.end method
