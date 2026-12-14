.class public abstract Landroidx/tracing/Tracer;
.super Ljava/lang/Object;
.source "Tracer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/tracing/Tracer$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTracer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Tracer.kt\nandroidx/tracing/Tracer\n+ 2 CoroutineScope.kt\nkotlinx/coroutines/CoroutineScopeKt\n+ 3 Tracer.kt\nandroidx/tracing/Tracer$trace$1\n+ 4 Tracer.kt\nandroidx/tracing/Tracer$traceCoroutine$2\n+ 5 Tracer.kt\nandroidx/tracing/Tracer$instant$1\n*L\n1#1,451:1\n188#1,5:452\n187#1,10:457\n232#1,5:467\n231#1,10:472\n260#1,17:483\n188#1,5:500\n187#1,8:505\n195#1,2:514\n268#1:516\n282#1,10:517\n260#1,17:527\n188#1,5:544\n187#1,10:549\n268#1:559\n282#1,10:560\n260#1,17:570\n188#1,5:587\n187#1,10:592\n268#1:602\n282#1,10:603\n317#1,17:613\n232#1,5:630\n231#1,8:635\n239#1,2:644\n325#1:646\n339#1,8:647\n347#1,3:656\n360#1:659\n351#1,5:660\n317#1,17:665\n232#1,5:682\n231#1,10:687\n325#1:697\n339#1,11:698\n360#1:709\n351#1,5:710\n317#1,17:715\n232#1,5:732\n231#1,10:737\n325#1:747\n339#1,11:748\n360#1:759\n351#1,5:760\n375#1,8:765\n383#1,2:774\n375#1,10:776\n326#2:482\n326#2:655\n265#3:513\n322#4:643\n379#5:773\n*S KotlinDebug\n*F\n+ 1 Tracer.kt\nandroidx/tracing/Tracer\n*L\n272#1:452,5\n272#1:457,10\n329#1:467,5\n329#1:472,10\n-1#1:483,17\n-1#1:500,5\n-1#1:505,8\n-1#1:514,2\n-1#1:516\n-1#1:517,10\n-1#1:527,17\n-1#1:544,5\n-1#1:549,10\n-1#1:559\n-1#1:560,10\n-1#1:570,17\n-1#1:587,5\n-1#1:592,10\n-1#1:602\n-1#1:603,10\n-1#1:613,17\n-1#1:630,5\n-1#1:635,8\n-1#1:644,2\n-1#1:646\n-1#1:647,8\n-1#1:656,3\n-1#1:659\n-1#1:660,5\n-1#1:665,17\n-1#1:682,5\n-1#1:687,10\n-1#1:697\n-1#1:698,11\n-1#1:709\n-1#1:710,5\n-1#1:715,17\n-1#1:732,5\n-1#1:737,10\n-1#1:747\n-1#1:748,11\n-1#1:759\n-1#1:760,5\n-1#1:765,8\n-1#1:774,2\n-1#1:776,10\n346#1:482\n-1#1:655\n-1#1:513\n-1#1:643\n-1#1:773\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008&\u0018\u0000 -2\u00020\u0001:\u0001-B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0004\u001a\u00020\u00052\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007H\'J\u0008\u0010\t\u001a\u00020\u0005H\'J\u000e\u0010\n\u001a\u00020\u0005H\u00a7@\u00a2\u0006\u0002\u0010\u000bJ*\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0012\u001a\u00020\u0013H\'J0\u0010\u0014\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0012\u001a\u00020\u0013H\u00a7@\u00a2\u0006\u0002\u0010\u0015J\u0010\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u000e\u001a\u00020\u000fH&J\u0018\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000fH&J\"\u0010\u0019\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0005H\'JL\u0010\u001a\u001a\u00060\u001bj\u0002`\u001c2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00132\u0019\u0008\u0004\u0010\u001d\u001a\u0013\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001e\u00a2\u0006\u0002\u0008!H\u0086\u0008JM\u0010\"\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00132\u0019\u0008\u0004\u0010\u001d\u001a\u0013\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001e\u00a2\u0006\u0002\u0008!H\u0086H\u00a2\u0006\u0002\u0010#Je\u0010$\u001a\u0002H%\"\u0004\u0008\u0000\u0010%2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00132\u0019\u0008\u0006\u0010\u001d\u001a\u0013\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001e\u00a2\u0006\u0002\u0008!2\u000e\u0008\u0004\u0010&\u001a\u0008\u0012\u0004\u0012\u0002H%0\'H\u0087\u0008\u00a2\u0006\u0002\u0010(Ju\u0010)\u001a\u0002H%\"\u0004\u0008\u0000\u0010%2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00132\u0019\u0008\u0006\u0010\u001d\u001a\u0013\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001e\u00a2\u0006\u0002\u0008!2\u001e\u0008\u0004\u0010&\u001a\u0018\u0008\u0001\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H%0*\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u001eH\u0087H\u00a2\u0006\u0002\u0010+J@\u0010,\u001a\u00020 2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0019\u0008\u0006\u0010\u001d\u001a\u0013\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001e\u00a2\u0006\u0002\u0008!H\u0087\u0008\u00a8\u0006."
    }
    d2 = {
        "Landroidx/tracing/Tracer;",
        "",
        "<init>",
        "()V",
        "tokenForManualPropagation",
        "Landroidx/tracing/PropagationToken;",
        "flowIds",
        "",
        "",
        "tokenFromThreadContext",
        "tokenFromCoroutineContext",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "beginSectionWithMetadata",
        "Landroidx/tracing/EventMetadataCloseable;",
        "category",
        "",
        "name",
        "token",
        "isRoot",
        "",
        "beginCoroutineSectionWithMetadata",
        "(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "isCategoryEnabled",
        "counter",
        "Landroidx/tracing/Counter;",
        "writeInstant",
        "beginSection",
        "Ljava/lang/AutoCloseable;",
        "Lkotlin/AutoCloseable;",
        "metadataBlock",
        "Lkotlin/Function1;",
        "Landroidx/tracing/EventMetadata;",
        "",
        "Lkotlin/ExtensionFunctionType;",
        "beginCoroutineSection",
        "(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "trace",
        "T",
        "block",
        "Lkotlin/Function0;",
        "(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;",
        "traceCoroutine",
        "Lkotlin/coroutines/Continuation;",
        "(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "instant",
        "Companion",
        "tracing"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Landroidx/tracing/Tracer$Companion;

.field private static final stubTracer:Landroidx/tracing/PerfettoTracer;

.field private static tracer:Landroidx/tracing/Tracer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroidx/tracing/Tracer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/tracing/Tracer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/tracing/Tracer;->Companion:Landroidx/tracing/Tracer$Companion;

    .line 388
    new-instance v0, Landroidx/tracing/PerfettoTracer;

    sget-object v1, Landroidx/tracing/EmptyTraceContext;->INSTANCE:Landroidx/tracing/EmptyTraceContext;

    check-cast v1, Landroidx/tracing/TraceContext;

    new-instance v2, Landroidx/tracing/Tracer$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Landroidx/tracing/Tracer$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {v0, v1, v2}, Landroidx/tracing/PerfettoTracer;-><init>(Landroidx/tracing/TraceContext;Lkotlin/jvm/functions/Function1;)V

    sput-object v0, Landroidx/tracing/Tracer;->stubTracer:Landroidx/tracing/PerfettoTracer;

    .line 391
    sget-object v0, Landroidx/tracing/Tracer;->stubTracer:Landroidx/tracing/PerfettoTracer;

    check-cast v0, Landroidx/tracing/Tracer;

    sput-object v0, Landroidx/tracing/Tracer;->tracer:Landroidx/tracing/Tracer;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getStubTracer$cp()Landroidx/tracing/PerfettoTracer;
    .locals 1

    .line 28
    sget-object v0, Landroidx/tracing/Tracer;->stubTracer:Landroidx/tracing/PerfettoTracer;

    return-object v0
.end method

.method public static final synthetic access$getTracer$cp()Landroidx/tracing/Tracer;
    .locals 1

    .line 28
    sget-object v0, Landroidx/tracing/Tracer;->tracer:Landroidx/tracing/Tracer;

    return-object v0
.end method

.method public static final synthetic access$setTracer$cp(Landroidx/tracing/Tracer;)V
    .locals 0
    .param p0, "<set-?>"    # Landroidx/tracing/Tracer;

    .line 28
    sput-object p0, Landroidx/tracing/Tracer;->tracer:Landroidx/tracing/Tracer;

    return-void
.end method

.method private final beginCoroutineSection$$forInline(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "metadataBlock"    # Lkotlin/jvm/functions/Function1;
    .param p6, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/tracing/EventMetadata;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/tracing/EventMetadataCloseable;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 232
    .local v0, "$i$f$beginCoroutineSection":I
    nop

    .line 233
    nop

    .line 234
    nop

    .line 235
    nop

    .line 236
    nop

    .line 232
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p6

    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "isRoot":Z
    .end local p6    # "$completion":Lkotlin/coroutines/Continuation;
    .local v2, "category":Ljava/lang/String;
    .local v3, "name":Ljava/lang/String;
    .local v4, "token":Landroidx/tracing/PropagationToken;
    .local v5, "isRoot":Z
    .local v6, "$completion":Lkotlin/coroutines/Continuation;
    invoke-virtual/range {v1 .. v6}, Landroidx/tracing/Tracer;->beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/tracing/EventMetadataCloseable;

    .line 231
    nop

    .line 238
    .local p1, "result":Landroidx/tracing/EventMetadataCloseable;
    iget-object p2, p1, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p5, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    iget-object p2, p1, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {p2}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 240
    return-object p1
.end method

.method public static synthetic beginCoroutineSection$default(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p0, "$this"    # Landroidx/tracing/Tracer;
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "metadataBlock"    # Lkotlin/jvm/functions/Function1;
    .param p6, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 224
    if-nez p8, :cond_1

    and-int/lit8 p7, p7, 0x8

    if-eqz p7, :cond_0

    .line 228
    const/4 p4, 0x0

    move v4, p4

    goto :goto_0

    .line 224
    :cond_0
    move v4, p4

    .end local p4    # "isRoot":Z
    .local v4, "isRoot":Z
    :goto_0
    const/4 p4, 0x0

    .line 232
    .local p4, "$i$f$beginCoroutineSection":I
    nop

    .line 233
    nop

    .line 234
    nop

    .line 235
    nop

    .line 236
    nop

    .line 232
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p6

    .end local p0    # "$this":Landroidx/tracing/Tracer;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p6    # "$completion":Lkotlin/coroutines/Continuation;
    .local v0, "$this":Landroidx/tracing/Tracer;
    .local v1, "category":Ljava/lang/String;
    .local v2, "name":Ljava/lang/String;
    .local v3, "token":Landroidx/tracing/PropagationToken;
    .local v5, "$completion":Lkotlin/coroutines/Continuation;
    invoke-virtual/range {v0 .. v5}, Landroidx/tracing/Tracer;->beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/tracing/EventMetadataCloseable;

    .line 231
    nop

    .line 238
    .local p0, "result":Landroidx/tracing/EventMetadataCloseable;
    iget-object p1, p0, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p5, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    iget-object p1, p0, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {p1}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 240
    return-object p0

    .line 224
    .end local v0    # "$this":Landroidx/tracing/Tracer;
    .end local v1    # "category":Ljava/lang/String;
    .end local v2    # "name":Ljava/lang/String;
    .end local v3    # "token":Landroidx/tracing/PropagationToken;
    .end local v4    # "isRoot":Z
    .end local v5    # "$completion":Lkotlin/coroutines/Continuation;
    .local p0, "$this":Landroidx/tracing/Tracer;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .local p4, "isRoot":Z
    .restart local p6    # "$completion":Lkotlin/coroutines/Continuation;
    :cond_1
    move-object v0, p0

    move-object v1, p1

    .end local p0    # "$this":Landroidx/tracing/Tracer;
    .end local p1    # "category":Ljava/lang/String;
    .restart local v0    # "$this":Landroidx/tracing/Tracer;
    .restart local v1    # "category":Ljava/lang/String;
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: beginCoroutineSection"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic beginSection$default(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/AutoCloseable;
    .locals 1
    .param p0, "$this"    # Landroidx/tracing/Tracer;
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "metadataBlock"    # Lkotlin/jvm/functions/Function1;

    .line 180
    if-nez p7, :cond_1

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    .line 184
    const/4 p4, 0x0

    .line 180
    :cond_0
    const/4 p6, 0x0

    .line 188
    .local p6, "$i$f$beginSection":I
    nop

    .line 189
    nop

    .line 190
    nop

    .line 191
    nop

    .line 192
    nop

    .line 188
    invoke-virtual {p0, p1, p2, p3, p4}, Landroidx/tracing/Tracer;->beginSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Z)Landroidx/tracing/EventMetadataCloseable;

    move-result-object p7

    .line 187
    nop

    .line 194
    .local p7, "result":Landroidx/tracing/EventMetadataCloseable;
    iget-object v0, p7, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p5, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    iget-object v0, p7, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v0}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 196
    iget-object v0, p7, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    return-object v0

    .line 180
    .end local p6    # "$i$f$beginSection":I
    .end local p7    # "result":Landroidx/tracing/EventMetadataCloseable;
    :cond_1
    new-instance p6, Ljava/lang/UnsupportedOperationException;

    const-string p7, "Super calls with default arguments not supported in this target, function: beginSection"

    invoke-direct {p6, p7}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p6
.end method

.method public static final getGlobal()Landroidx/tracing/Tracer;
    .locals 1

    sget-object v0, Landroidx/tracing/Tracer;->Companion:Landroidx/tracing/Tracer$Companion;

    invoke-virtual {v0}, Landroidx/tracing/Tracer$Companion;->getGlobal()Landroidx/tracing/Tracer;

    move-result-object v0

    .line 420
    return-object v0
.end method

.method public static final getStubTracer()Landroidx/tracing/Tracer;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Landroidx/tracing/Tracer;->Companion:Landroidx/tracing/Tracer$Companion;

    invoke-virtual {v0}, Landroidx/tracing/Tracer$Companion;->getStubTracer()Landroidx/tracing/Tracer;

    move-result-object v0

    .line 400
    return-object v0
.end method

.method public static synthetic instant$default(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 1
    .param p0, "$this"    # Landroidx/tracing/Tracer;
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "metadataBlock"    # Lkotlin/jvm/functions/Function1;

    .line 375
    if-nez p6, :cond_2

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    .line 378
    const/4 p3, 0x0

    .line 375
    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    .line 379
    sget-object p5, Landroidx/tracing/Tracer$instant$1;->INSTANCE:Landroidx/tracing/Tracer$instant$1;

    move-object p4, p5

    check-cast p4, Lkotlin/jvm/functions/Function1;

    .line 375
    :cond_1
    const/4 p5, 0x0

    .line 381
    .local p5, "$i$f$instant":I
    invoke-virtual {p0, p1, p2, p3}, Landroidx/tracing/Tracer;->writeInstant(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;)Landroidx/tracing/EventMetadataCloseable;

    move-result-object p6

    .line 382
    .local p6, "result":Landroidx/tracing/EventMetadataCloseable;
    iget-object v0, p6, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    iget-object v0, p6, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v0}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 384
    return-void

    .line 375
    .end local p5    # "$i$f$instant":I
    .end local p6    # "result":Landroidx/tracing/EventMetadataCloseable;
    :cond_2
    new-instance p5, Ljava/lang/UnsupportedOperationException;

    const-string p6, "Super calls with default arguments not supported in this target, function: instant"

    invoke-direct {p5, p6}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p5
.end method

.method public static final setGlobalTracer(Landroidx/tracing/Tracer;)V
    .locals 1
    .param p0, "tracer"    # Landroidx/tracing/Tracer;
    .annotation runtime Landroidx/tracing/DelicateTracingApi;
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Landroidx/tracing/Tracer;->Companion:Landroidx/tracing/Tracer$Companion;

    invoke-virtual {v0, p0}, Landroidx/tracing/Tracer$Companion;->setGlobalTracer(Landroidx/tracing/Tracer;)V

    .line 438
    return-void
.end method

.method static final stubTracer$lambda$0(Ljava/lang/String;)Z
    .locals 1
    .param p0, "it"    # Ljava/lang/String;

    .line 388
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic tokenForManualPropagation$default(Landroidx/tracing/Tracer;Ljava/util/List;ILjava/lang/Object;)Landroidx/tracing/PropagationToken;
    .locals 0

    .line 37
    if-nez p3, :cond_1

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 38
    invoke-static {}, Landroidx/tracing/CommonKt;->monotonicId()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 37
    :cond_0
    invoke-virtual {p0, p1}, Landroidx/tracing/Tracer;->tokenForManualPropagation(Ljava/util/List;)Landroidx/tracing/PropagationToken;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: tokenForManualPropagation"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic trace$default(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "$this"    # Landroidx/tracing/Tracer;
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "metadataBlock"    # Lkotlin/jvm/functions/Function1;
    .param p6, "block"    # Lkotlin/jvm/functions/Function0;

    .line 260
    if-nez p8, :cond_4

    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_0

    .line 263
    const/4 p3, 0x0

    .line 260
    :cond_0
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_1

    .line 264
    const/4 p4, 0x0

    .line 260
    :cond_1
    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_2

    .line 265
    sget-object p7, Landroidx/tracing/Tracer$trace$1;->INSTANCE:Landroidx/tracing/Tracer$trace$1;

    move-object p5, p7

    check-cast p5, Lkotlin/jvm/functions/Function1;

    .line 260
    :cond_2
    const/4 p7, 0x0

    .line 269
    .local p7, "$i$f$trace":I
    invoke-virtual {p0, p1}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result p8

    if-nez p8, :cond_3

    .line 270
    sget-object p8, Landroidx/tracing/EmptyCloseable;->INSTANCE:Landroidx/tracing/EmptyCloseable;

    check-cast p8, Ljava/lang/AutoCloseable;

    goto :goto_0

    .line 272
    :cond_3
    nop

    .line 273
    nop

    .line 274
    nop

    .line 275
    nop

    .line 276
    nop

    .line 272
    move-object p8, p3

    .local p8, "token$iv":Landroidx/tracing/PropagationToken;
    move v0, p4

    .local v0, "isRoot$iv":Z
    move-object v1, p0

    .local v1, "this_$iv":Landroidx/tracing/Tracer;
    move-object v2, p2

    .local v2, "name$iv":Ljava/lang/String;
    move-object v3, p1

    .local v3, "category$iv":Ljava/lang/String;
    const/4 v4, 0x0

    .line 458
    .local v4, "$i$f$beginSection":I
    nop

    .line 459
    nop

    .line 460
    nop

    .line 461
    nop

    .line 462
    nop

    .line 458
    invoke-virtual {v1, v3, v2, p8, v0}, Landroidx/tracing/Tracer;->beginSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Z)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v5

    .line 457
    nop

    .line 464
    .local v5, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v6, v5, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p5, v6}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    iget-object v6, v5, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v6}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 466
    iget-object v6, v5, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    move-object p8, v6

    .line 269
    .end local v0    # "isRoot$iv":Z
    .end local v1    # "this_$iv":Landroidx/tracing/Tracer;
    .end local v2    # "name$iv":Ljava/lang/String;
    .end local v3    # "category$iv":Ljava/lang/String;
    .end local v4    # "$i$f$beginSection":I
    .end local v5    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .end local p8    # "token$iv":Landroidx/tracing/PropagationToken;
    :goto_0
    nop

    .line 268
    nop

    .line 282
    .local p8, "closeable":Ljava/lang/AutoCloseable;
    nop

    .line 283
    :try_start_0
    invoke-interface {p6}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    invoke-static {p8}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 283
    return-object v0

    .line 284
    :catchall_0
    move-exception v0

    .line 285
    .local v0, "throwable":Ljava/lang/Throwable;
    nop

    .line 286
    nop

    .line 287
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".exception"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 288
    nop

    .line 285
    invoke-static {p0, p1, v1, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v1, Lkotlin/KotlinNothingValueException;

    invoke-direct {v1}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local p0    # "$this":Landroidx/tracing/Tracer;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "isRoot":Z
    .end local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .end local p6    # "block":Lkotlin/jvm/functions/Function0;
    .end local p7    # "$i$f$trace":I
    .end local p8    # "closeable":Ljava/lang/AutoCloseable;
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 291
    .end local v0    # "throwable":Ljava/lang/Throwable;
    .restart local p0    # "$this":Landroidx/tracing/Tracer;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "isRoot":Z
    .restart local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .restart local p6    # "block":Lkotlin/jvm/functions/Function0;
    .restart local p7    # "$i$f$trace":I
    .restart local p8    # "closeable":Ljava/lang/AutoCloseable;
    :catchall_1
    move-exception v0

    invoke-static {p8}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0

    .line 260
    .end local p7    # "$i$f$trace":I
    .end local p8    # "closeable":Ljava/lang/AutoCloseable;
    :cond_4
    new-instance p7, Ljava/lang/UnsupportedOperationException;

    const-string p8, "Super calls with default arguments not supported in this target, function: trace"

    invoke-direct {p7, p8}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p7
.end method

.method private final traceCoroutine$$forInline(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "metadataBlock"    # Lkotlin/jvm/functions/Function1;
    .param p6, "block"    # Lkotlin/jvm/functions/Function1;
    .param p7, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/tracing/EventMetadata;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v1, 0x0

    .line 326
    .local v1, "$i$f$traceCoroutine":I
    invoke-virtual/range {p0 .. p1}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 327
    invoke-static {}, Landroidx/tracing/EventMetadataCloseableKt;->getEmptyEventMetadataCloseable()Landroidx/tracing/EventMetadataCloseable;

    move-result-object v0

    goto :goto_0

    .line 329
    :cond_0
    nop

    .line 330
    nop

    .line 331
    nop

    .line 332
    nop

    .line 333
    nop

    .line 329
    move v6, p4

    .local v6, "isRoot$iv":Z
    move-object v4, p2

    .local v4, "name$iv":Ljava/lang/String;
    move-object v5, p3

    .local v5, "token$iv":Landroidx/tracing/PropagationToken;
    move-object v3, p1

    .local v3, "category$iv":Ljava/lang/String;
    move-object v2, p0

    .local v2, "this_$iv":Landroidx/tracing/Tracer;
    const/4 v0, 0x0

    .line 473
    .local v0, "$i$f$beginCoroutineSection":I
    nop

    .line 474
    nop

    .line 475
    nop

    .line 476
    nop

    .line 477
    nop

    .line 473
    move-object/from16 v7, p7

    invoke-virtual/range {v2 .. v7}, Landroidx/tracing/Tracer;->beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/tracing/EventMetadataCloseable;

    .line 472
    nop

    .line 479
    .local v8, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v7, v8, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p5, v7}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    iget-object v7, v8, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v7}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 481
    nop

    .end local v0    # "$i$f$beginCoroutineSection":I
    .end local v2    # "this_$iv":Landroidx/tracing/Tracer;
    .end local v3    # "category$iv":Ljava/lang/String;
    .end local v4    # "name$iv":Ljava/lang/String;
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "isRoot$iv":Z
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    move-object v0, v8

    check-cast v0, Landroidx/tracing/EventMetadataCloseable;

    .line 326
    :goto_0
    nop

    .line 325
    move-object v2, v0

    .line 339
    .local v2, "result":Landroidx/tracing/EventMetadataCloseable;
    nop

    .line 344
    :try_start_0
    iget-object v0, v2, Landroidx/tracing/EventMetadataCloseable;->propagationToken:Landroidx/tracing/PropagationToken;

    invoke-interface {v0}, Landroidx/tracing/PropagationToken;->contextElementOrNull()Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v0

    .line 345
    .local v0, "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    if-nez v0, :cond_1

    .line 349
    invoke-interface/range {p6 .. p7}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 360
    .end local v0    # "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    iget-object v4, v2, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v4}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 345
    .restart local v0    # "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    return-object v3

    .line 346
    .end local v0    # "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    :cond_1
    nop

    .line 482
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {v0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    .end local v1    # "$i$f$traceCoroutine":I
    .end local v2    # "result":Landroidx/tracing/EventMetadataCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "isRoot":Z
    .end local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .end local p6    # "block":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$completion":Lkotlin/coroutines/Continuation;
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 351
    .restart local v1    # "$i$f$traceCoroutine":I
    .restart local v2    # "result":Landroidx/tracing/EventMetadataCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "isRoot":Z
    .restart local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .restart local p6    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_0
    move-exception v0

    .line 352
    .local v0, "throwable":Ljava/lang/Throwable;
    nop

    .line 353
    nop

    .line 354
    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".exception"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 355
    nop

    .line 352
    invoke-static {p0, p1, v3, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v3, Lkotlin/KotlinNothingValueException;

    invoke-direct {v3}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v1    # "$i$f$traceCoroutine":I
    .end local v2    # "result":Landroidx/tracing/EventMetadataCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "isRoot":Z
    .end local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .end local p6    # "block":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$completion":Lkotlin/coroutines/Continuation;
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 360
    .end local v0    # "throwable":Ljava/lang/Throwable;
    .restart local v1    # "$i$f$traceCoroutine":I
    .restart local v2    # "result":Landroidx/tracing/EventMetadataCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "isRoot":Z
    .restart local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .restart local p6    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_1
    move-exception v0

    iget-object v3, v2, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v3}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0
.end method

.method public static synthetic traceCoroutine$default(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 11
    .param p0, "$this"    # Landroidx/tracing/Tracer;
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "metadataBlock"    # Lkotlin/jvm/functions/Function1;
    .param p6, "block"    # Lkotlin/jvm/functions/Function1;
    .param p7, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 317
    if-nez p9, :cond_5

    and-int/lit8 v0, p8, 0x4

    if-eqz v0, :cond_0

    .line 320
    const/4 p3, 0x0

    .line 317
    :cond_0
    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_1

    .line 321
    const/4 v0, 0x0

    move v1, v0

    .end local p4    # "isRoot":Z
    .local v0, "isRoot":Z
    goto :goto_0

    .line 317
    .end local v0    # "isRoot":Z
    .restart local p4    # "isRoot":Z
    :cond_1
    move v1, p4

    .end local p4    # "isRoot":Z
    .local v1, "isRoot":Z
    :goto_0
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_2

    .line 322
    sget-object v0, Landroidx/tracing/Tracer$traceCoroutine$2;->INSTANCE:Landroidx/tracing/Tracer$traceCoroutine$2;

    check-cast v0, Lkotlin/jvm/functions/Function1;

    move-object v2, v0

    .end local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .local v0, "metadataBlock":Lkotlin/jvm/functions/Function1;
    goto :goto_1

    .line 317
    .end local v0    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    :cond_2
    move-object/from16 v2, p5

    .end local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .local v2, "metadataBlock":Lkotlin/jvm/functions/Function1;
    :goto_1
    const/4 v3, 0x0

    .line 326
    .local v3, "$i$f$traceCoroutine":I
    invoke-virtual/range {p0 .. p1}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 327
    invoke-static {}, Landroidx/tracing/EventMetadataCloseableKt;->getEmptyEventMetadataCloseable()Landroidx/tracing/EventMetadataCloseable;

    move-result-object v0

    goto :goto_2

    .line 329
    :cond_3
    nop

    .line 330
    nop

    .line 331
    nop

    .line 332
    nop

    .line 333
    nop

    .line 329
    move v8, v1

    .local v8, "isRoot$iv":Z
    move-object v6, p2

    .local v6, "name$iv":Ljava/lang/String;
    move-object v7, p3

    .local v7, "token$iv":Landroidx/tracing/PropagationToken;
    move-object v5, p1

    .local v5, "category$iv":Ljava/lang/String;
    move-object v4, p0

    .local v4, "this_$iv":Landroidx/tracing/Tracer;
    const/4 v0, 0x0

    .line 473
    .local v0, "$i$f$beginCoroutineSection":I
    nop

    .line 474
    nop

    .line 475
    nop

    .line 476
    nop

    .line 477
    nop

    .line 473
    move-object/from16 v9, p7

    invoke-virtual/range {v4 .. v9}, Landroidx/tracing/Tracer;->beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/tracing/EventMetadataCloseable;

    .line 472
    nop

    .line 479
    .local v10, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v9, v10, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {v2, v9}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    iget-object v9, v10, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v9}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 481
    move-object v0, v10

    .line 326
    .end local v0    # "$i$f$beginCoroutineSection":I
    .end local v4    # "this_$iv":Landroidx/tracing/Tracer;
    .end local v5    # "category$iv":Ljava/lang/String;
    .end local v6    # "name$iv":Ljava/lang/String;
    .end local v7    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v8    # "isRoot$iv":Z
    .end local v10    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    :goto_2
    nop

    .line 325
    move-object v4, v0

    .line 339
    .local v4, "result":Landroidx/tracing/EventMetadataCloseable;
    nop

    .line 344
    :try_start_0
    iget-object v0, v4, Landroidx/tracing/EventMetadataCloseable;->propagationToken:Landroidx/tracing/PropagationToken;

    invoke-interface {v0}, Landroidx/tracing/PropagationToken;->contextElementOrNull()Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v0

    .line 345
    .local v0, "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    if-nez v0, :cond_4

    .line 349
    invoke-interface/range {p6 .. p7}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 360
    .end local v0    # "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    iget-object v6, v4, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v6}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 345
    .restart local v0    # "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    return-object v5

    .line 346
    .end local v0    # "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    :cond_4
    nop

    .line 482
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {v0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    .end local v1    # "isRoot":Z
    .end local v2    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .end local v3    # "$i$f$traceCoroutine":I
    .end local v4    # "result":Landroidx/tracing/EventMetadataCloseable;
    .end local p0    # "$this":Landroidx/tracing/Tracer;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p6    # "block":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$completion":Lkotlin/coroutines/Continuation;
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 351
    .restart local v1    # "isRoot":Z
    .restart local v2    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .restart local v3    # "$i$f$traceCoroutine":I
    .restart local v4    # "result":Landroidx/tracing/EventMetadataCloseable;
    .restart local p0    # "$this":Landroidx/tracing/Tracer;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p6    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_0
    move-exception v0

    .line 352
    .local v0, "throwable":Ljava/lang/Throwable;
    nop

    .line 353
    nop

    .line 354
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".exception"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 355
    nop

    .line 352
    invoke-static {p0, p1, v5, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v5, Lkotlin/KotlinNothingValueException;

    invoke-direct {v5}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v1    # "isRoot":Z
    .end local v2    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .end local v3    # "$i$f$traceCoroutine":I
    .end local v4    # "result":Landroidx/tracing/EventMetadataCloseable;
    .end local p0    # "$this":Landroidx/tracing/Tracer;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p6    # "block":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$completion":Lkotlin/coroutines/Continuation;
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 360
    .end local v0    # "throwable":Ljava/lang/Throwable;
    .restart local v1    # "isRoot":Z
    .restart local v2    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .restart local v3    # "$i$f$traceCoroutine":I
    .restart local v4    # "result":Landroidx/tracing/EventMetadataCloseable;
    .restart local p0    # "$this":Landroidx/tracing/Tracer;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p6    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_1
    move-exception v0

    iget-object v5, v4, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v5}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0

    .line 317
    .end local v1    # "isRoot":Z
    .end local v2    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .end local v3    # "$i$f$traceCoroutine":I
    .end local v4    # "result":Landroidx/tracing/EventMetadataCloseable;
    .restart local p4    # "isRoot":Z
    .restart local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    :cond_5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: traceCoroutine"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final beginCoroutineSection(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .param p6, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/tracing/EventMetadata;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/tracing/EventMetadataCloseable;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p6, Landroidx/tracing/Tracer$beginCoroutineSection$1;

    if-eqz v0, :cond_0

    move-object v0, p6

    check-cast v0, Landroidx/tracing/Tracer$beginCoroutineSection$1;

    iget v1, v0, Landroidx/tracing/Tracer$beginCoroutineSection$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget v1, v0, Landroidx/tracing/Tracer$beginCoroutineSection$1;->label:I

    sub-int/2addr v1, v2

    iput v1, v0, Landroidx/tracing/Tracer$beginCoroutineSection$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/tracing/Tracer$beginCoroutineSection$1;

    invoke-direct {v0, p0, p6}, Landroidx/tracing/Tracer$beginCoroutineSection$1;-><init>(Landroidx/tracing/Tracer;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    .local v6, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, v6, Landroidx/tracing/Tracer$beginCoroutineSection$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 224
    iget v1, v6, Landroidx/tracing/Tracer$beginCoroutineSection$1;->label:I

    packed-switch v1, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local v6    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local v6    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    const/4 p1, 0x0

    .local p1, "$i$f$beginCoroutineSection":I
    iget-object p2, v6, Landroidx/tracing/Tracer$beginCoroutineSection$1;->L$0:Ljava/lang/Object;

    check-cast p2, Lkotlin/jvm/functions/Function1;

    .local p2, "metadataBlock":Lkotlin/jvm/functions/Function1;
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p3, v0

    goto :goto_2

    .end local p1    # "$i$f$beginCoroutineSection":I
    .end local p2    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .local v1, "this":Landroidx/tracing/Tracer;
    move-object v3, p2

    .local v3, "name":Ljava/lang/String;
    .local p4, "isRoot":Z
    move-object v2, p1

    .local v2, "category":Ljava/lang/String;
    move-object v4, p3

    .local v4, "token":Landroidx/tracing/PropagationToken;
    move-object p2, p5

    .restart local p2    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    const/4 p1, 0x0

    .line 232
    .restart local p1    # "$i$f$beginCoroutineSection":I
    nop

    .line 233
    .end local v1    # "this":Landroidx/tracing/Tracer;
    nop

    .line 234
    .end local v2    # "category":Ljava/lang/String;
    nop

    .line 235
    .end local v3    # "name":Ljava/lang/String;
    nop

    .line 236
    .end local v4    # "token":Landroidx/tracing/PropagationToken;
    const/4 p3, 0x1

    if-eqz p4, :cond_1

    move v5, p3

    goto :goto_1

    .end local p4    # "isRoot":Z
    :cond_1
    const/4 p4, 0x0

    move v5, p4

    .line 232
    :goto_1
    iput-object p2, v6, Landroidx/tracing/Tracer$beginCoroutineSection$1;->L$0:Ljava/lang/Object;

    iput p3, v6, Landroidx/tracing/Tracer$beginCoroutineSection$1;->label:I

    .restart local v1    # "this":Landroidx/tracing/Tracer;
    .restart local v2    # "category":Ljava/lang/String;
    .restart local v3    # "name":Ljava/lang/String;
    .restart local v4    # "token":Landroidx/tracing/PropagationToken;
    invoke-virtual/range {v1 .. v6}, Landroidx/tracing/Tracer;->beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    .end local v1    # "this":Landroidx/tracing/Tracer;
    .end local v2    # "category":Ljava/lang/String;
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "token":Landroidx/tracing/PropagationToken;
    if-ne p3, v7, :cond_2

    .line 224
    return-object v7

    :cond_2
    :goto_2
    check-cast p3, Landroidx/tracing/EventMetadataCloseable;

    .line 231
    nop

    .line 238
    .local p3, "result":Landroidx/tracing/EventMetadataCloseable;
    iget-object p4, p3, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p2, p4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    iget-object p4, p3, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {p4}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 240
    return-object p3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public abstract beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation runtime Landroidx/tracing/DelicateTracingApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/tracing/EventMetadataCloseable;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public final beginSection(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;)Ljava/lang/AutoCloseable;
    .locals 3
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "metadataBlock"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/tracing/EventMetadata;",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/AutoCloseable;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 188
    .local v0, "$i$f$beginSection":I
    nop

    .line 189
    nop

    .line 190
    nop

    .line 191
    nop

    .line 192
    nop

    .line 188
    invoke-virtual {p0, p1, p2, p3, p4}, Landroidx/tracing/Tracer;->beginSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Z)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v1

    .line 187
    nop

    .line 194
    .local v1, "result":Landroidx/tracing/EventMetadataCloseable;
    iget-object v2, v1, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p5, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    iget-object v2, v1, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v2}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 196
    iget-object v2, v1, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    return-object v2
.end method

.method public abstract beginSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Z)Landroidx/tracing/EventMetadataCloseable;
    .annotation runtime Landroidx/tracing/DelicateTracingApi;
    .end annotation
.end method

.method public abstract counter(Ljava/lang/String;Ljava/lang/String;)Landroidx/tracing/Counter;
.end method

.method public final instant(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    const/4 v0, 0x0

    .local v0, "$i$f$instant":I
    move-object v1, p2

    .local v1, "name$iv":Ljava/lang/String;
    move-object v2, p0

    .local v2, "$this$iv":Landroidx/tracing/Tracer;
    move-object v3, p1

    .line 776
    .local v3, "category$iv":Ljava/lang/String;
    nop

    .line 779
    const/4 v4, 0x0

    .line 776
    .local v4, "token$iv":Landroidx/tracing/PropagationToken;
    nop

    .line 780
    nop

    .line 776
    const/4 v5, 0x0

    .line 782
    .local v5, "$i$f$instant":I
    invoke-virtual {v2, v3, v1, v4}, Landroidx/tracing/Tracer;->writeInstant(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v6

    .line 783
    .local v6, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v7, v6, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    .local v7, "<this>":Landroidx/tracing/EventMetadata;
    const/4 v8, 0x0

    .line 773
    .local v8, "$i$a$-instant-Tracer$instant$1":I
    nop

    .line 783
    .end local v7    # "<this>":Landroidx/tracing/EventMetadata;
    .end local v8    # "$i$a$-instant-Tracer$instant$1":I
    nop

    .line 784
    iget-object v7, v6, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v7}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 785
    nop

    .end local v1    # "name$iv":Ljava/lang/String;
    .end local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v3    # "category$iv":Ljava/lang/String;
    .end local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v5    # "$i$f$instant":I
    .end local v6    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    return-void
.end method

.method public final instant(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;)V
    .locals 9
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;

    const/4 v0, 0x0

    .local v0, "$i$f$instant":I
    move-object v1, p3

    .local v1, "token$iv":Landroidx/tracing/PropagationToken;
    move-object v2, p1

    .local v2, "category$iv":Ljava/lang/String;
    move-object v3, p2

    .local v3, "name$iv":Ljava/lang/String;
    move-object v4, p0

    .line 765
    .local v4, "$this$iv":Landroidx/tracing/Tracer;
    nop

    .line 769
    nop

    .line 765
    const/4 v5, 0x0

    .line 771
    .local v5, "$i$f$instant":I
    invoke-virtual {v4, v2, v3, v1}, Landroidx/tracing/Tracer;->writeInstant(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v6

    .line 772
    .local v6, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v7, v6, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    .local v7, "<this>":Landroidx/tracing/EventMetadata;
    const/4 v8, 0x0

    .line 773
    .local v8, "$i$a$-instant-Tracer$instant$1":I
    nop

    .line 772
    .end local v7    # "<this>":Landroidx/tracing/EventMetadata;
    .end local v8    # "$i$a$-instant-Tracer$instant$1":I
    nop

    .line 774
    iget-object v7, v6, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v7}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 775
    nop

    .end local v1    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v2    # "category$iv":Ljava/lang/String;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v5    # "$i$f$instant":I
    .end local v6    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    return-void
.end method

.method public final instant(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Lkotlin/jvm/functions/Function1;)V
    .locals 3
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "metadataBlock"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/tracing/EventMetadata;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 381
    .local v0, "$i$f$instant":I
    invoke-virtual {p0, p1, p2, p3}, Landroidx/tracing/Tracer;->writeInstant(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v1

    .line 382
    .local v1, "result":Landroidx/tracing/EventMetadataCloseable;
    iget-object v2, v1, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p4, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    iget-object v2, v1, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v2}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 384
    return-void
.end method

.method public abstract isCategoryEnabled(Ljava/lang/String;)Z
.end method

.method public abstract tokenForManualPropagation(Ljava/util/List;)Landroidx/tracing/PropagationToken;
    .annotation runtime Landroidx/tracing/ExperimentalContextPropagation;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)",
            "Landroidx/tracing/PropagationToken;"
        }
    .end annotation
.end method

.method public abstract tokenFromCoroutineContext(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation runtime Landroidx/tracing/DelicateTracingApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/tracing/PropagationToken;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract tokenFromThreadContext()Landroidx/tracing/PropagationToken;
    .annotation runtime Landroidx/tracing/DelicateTracingApi;
    .end annotation
.end method

.method public final trace(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;
    .locals 16
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "block"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Lkotlin/jvm/functions/Function0<",
            "+TT;>;)TT;"
        }
    .end annotation

    const/4 v1, 0x0

    .local v1, "$i$f$trace":I
    move-object/from16 v0, p3

    .local v0, "token$iv":Landroidx/tracing/PropagationToken;
    move-object/from16 v2, p0

    .local v2, "$this$iv":Landroidx/tracing/Tracer;
    move-object/from16 v3, p2

    .local v3, "name$iv":Ljava/lang/String;
    move-object v4, v0

    .end local v0    # "token$iv":Landroidx/tracing/PropagationToken;
    .local v4, "token$iv":Landroidx/tracing/PropagationToken;
    move-object/from16 v5, p1

    .line 527
    .local v5, "category$iv":Ljava/lang/String;
    nop

    .line 531
    const/4 v6, 0x0

    .line 527
    .local v6, "isRoot$iv":Z
    nop

    .line 532
    nop

    .line 527
    const/4 v7, 0x0

    .line 536
    .local v7, "$i$f$trace":I
    invoke-virtual {v2, v5}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 537
    sget-object v0, Landroidx/tracing/EmptyCloseable;->INSTANCE:Landroidx/tracing/EmptyCloseable;

    check-cast v0, Ljava/lang/AutoCloseable;

    goto :goto_0

    .line 539
    :cond_0
    nop

    .line 540
    nop

    .line 541
    nop

    .line 542
    nop

    .line 543
    nop

    .line 539
    move-object v0, v4

    .local v0, "token$iv$iv":Landroidx/tracing/PropagationToken;
    move-object v8, v3

    .local v8, "name$iv$iv":Ljava/lang/String;
    move-object v9, v2

    .local v9, "this_$iv$iv":Landroidx/tracing/Tracer;
    move-object v10, v5

    .local v10, "category$iv$iv":Ljava/lang/String;
    move v11, v6

    .local v11, "isRoot$iv$iv":Z
    const/4 v12, 0x0

    .line 544
    .local v12, "$i$f$beginSection":I
    nop

    .line 545
    nop

    .line 546
    nop

    .line 547
    nop

    .line 548
    nop

    .line 544
    invoke-virtual {v9, v10, v8, v0, v11}, Landroidx/tracing/Tracer;->beginSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Z)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v13

    .line 549
    nop

    .line 556
    .local v13, "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v14, v13, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    .local v14, "<this>":Landroidx/tracing/EventMetadata;
    const/4 v15, 0x0

    .line 513
    .local v15, "$i$a$-trace-Tracer$trace$1":I
    nop

    .line 556
    .end local v14    # "<this>":Landroidx/tracing/EventMetadata;
    .end local v15    # "$i$a$-trace-Tracer$trace$1":I
    nop

    .line 557
    iget-object v14, v13, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v14}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 558
    iget-object v14, v13, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    move-object v0, v14

    .line 536
    .end local v0    # "token$iv$iv":Landroidx/tracing/PropagationToken;
    .end local v8    # "name$iv$iv":Ljava/lang/String;
    .end local v9    # "this_$iv$iv":Landroidx/tracing/Tracer;
    .end local v10    # "category$iv$iv":Ljava/lang/String;
    .end local v11    # "isRoot$iv$iv":Z
    .end local v12    # "$i$f$beginSection":I
    .end local v13    # "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    :goto_0
    nop

    .line 559
    move-object v8, v0

    .line 560
    .local v8, "closeable$iv":Ljava/lang/AutoCloseable;
    nop

    .line 561
    :try_start_0
    invoke-interface/range {p4 .. p4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 569
    invoke-static {v8}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 561
    nop

    .line 569
    .end local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v5    # "category$iv":Ljava/lang/String;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$trace":I
    .end local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    return-object v0

    .line 562
    .restart local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v5    # "category$iv":Ljava/lang/String;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$trace":I
    .restart local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    :catchall_0
    move-exception v0

    .line 563
    .local v0, "throwable$iv":Ljava/lang/Throwable;
    nop

    .line 564
    nop

    .line 565
    :try_start_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".exception"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 566
    nop

    .line 563
    invoke-static {v2, v5, v9, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v9, Lkotlin/KotlinNothingValueException;

    invoke-direct {v9}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v1    # "$i$f$trace":I
    .end local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v5    # "category$iv":Ljava/lang/String;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$trace":I
    .end local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "block":Lkotlin/jvm/functions/Function0;
    throw v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 569
    .end local v0    # "throwable$iv":Ljava/lang/Throwable;
    .restart local v1    # "$i$f$trace":I
    .restart local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v5    # "category$iv":Ljava/lang/String;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$trace":I
    .restart local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "block":Lkotlin/jvm/functions/Function0;
    :catchall_1
    move-exception v0

    invoke-static {v8}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0
.end method

.method public final trace(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function0;)Ljava/lang/Object;
    .locals 16
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "block"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Z",
            "Lkotlin/jvm/functions/Function0<",
            "+TT;>;)TT;"
        }
    .end annotation

    const/4 v1, 0x0

    .local v1, "$i$f$trace":I
    move/from16 v0, p4

    .local v0, "isRoot$iv":Z
    move-object/from16 v2, p1

    .local v2, "category$iv":Ljava/lang/String;
    move-object/from16 v3, p2

    .local v3, "name$iv":Ljava/lang/String;
    move v4, v0

    .end local v0    # "isRoot$iv":Z
    .local v4, "isRoot$iv":Z
    move-object/from16 v5, p3

    .local v5, "token$iv":Landroidx/tracing/PropagationToken;
    move-object/from16 v6, p0

    .line 483
    .local v6, "$this$iv":Landroidx/tracing/Tracer;
    nop

    .line 488
    nop

    .line 483
    const/4 v7, 0x0

    .line 492
    .local v7, "$i$f$trace":I
    invoke-virtual {v6, v2}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 493
    sget-object v0, Landroidx/tracing/EmptyCloseable;->INSTANCE:Landroidx/tracing/EmptyCloseable;

    check-cast v0, Ljava/lang/AutoCloseable;

    goto :goto_0

    .line 495
    :cond_0
    nop

    .line 496
    nop

    .line 497
    nop

    .line 498
    nop

    .line 499
    nop

    .line 495
    move-object v0, v3

    .local v0, "name$iv$iv":Ljava/lang/String;
    move-object v8, v2

    .local v8, "category$iv$iv":Ljava/lang/String;
    move-object v9, v6

    .local v9, "this_$iv$iv":Landroidx/tracing/Tracer;
    move-object v10, v5

    .local v10, "token$iv$iv":Landroidx/tracing/PropagationToken;
    move v11, v4

    .local v11, "isRoot$iv$iv":Z
    const/4 v12, 0x0

    .line 500
    .local v12, "$i$f$beginSection":I
    nop

    .line 501
    nop

    .line 502
    nop

    .line 503
    nop

    .line 504
    nop

    .line 500
    invoke-virtual {v9, v8, v0, v10, v11}, Landroidx/tracing/Tracer;->beginSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Z)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v13

    .line 505
    nop

    .line 512
    .local v13, "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v14, v13, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    .local v14, "<this>":Landroidx/tracing/EventMetadata;
    const/4 v15, 0x0

    .line 513
    .local v15, "$i$a$-trace-Tracer$trace$1":I
    nop

    .line 512
    .end local v14    # "<this>":Landroidx/tracing/EventMetadata;
    .end local v15    # "$i$a$-trace-Tracer$trace$1":I
    nop

    .line 514
    iget-object v14, v13, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v14}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 515
    iget-object v14, v13, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    move-object v0, v14

    .line 492
    .end local v0    # "name$iv$iv":Ljava/lang/String;
    .end local v8    # "category$iv$iv":Ljava/lang/String;
    .end local v9    # "this_$iv$iv":Landroidx/tracing/Tracer;
    .end local v10    # "token$iv$iv":Landroidx/tracing/PropagationToken;
    .end local v11    # "isRoot$iv$iv":Z
    .end local v12    # "$i$f$beginSection":I
    .end local v13    # "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    :goto_0
    nop

    .line 516
    move-object v8, v0

    .line 517
    .local v8, "closeable$iv":Ljava/lang/AutoCloseable;
    nop

    .line 518
    :try_start_0
    invoke-interface/range {p5 .. p5}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 526
    invoke-static {v8}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 518
    nop

    .line 526
    .end local v2    # "category$iv":Ljava/lang/String;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "isRoot$iv":Z
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v7    # "$i$f$trace":I
    .end local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    return-object v0

    .line 519
    .restart local v2    # "category$iv":Ljava/lang/String;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "isRoot$iv":Z
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v7    # "$i$f$trace":I
    .restart local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    :catchall_0
    move-exception v0

    .line 520
    .local v0, "throwable$iv":Ljava/lang/Throwable;
    nop

    .line 521
    nop

    .line 522
    :try_start_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".exception"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 523
    nop

    .line 520
    invoke-static {v6, v2, v9, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v9, Lkotlin/KotlinNothingValueException;

    invoke-direct {v9}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v1    # "$i$f$trace":I
    .end local v2    # "category$iv":Ljava/lang/String;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "isRoot$iv":Z
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v7    # "$i$f$trace":I
    .end local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "isRoot":Z
    .end local p5    # "block":Lkotlin/jvm/functions/Function0;
    throw v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 526
    .end local v0    # "throwable$iv":Ljava/lang/Throwable;
    .restart local v1    # "$i$f$trace":I
    .restart local v2    # "category$iv":Ljava/lang/String;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "isRoot$iv":Z
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v7    # "$i$f$trace":I
    .restart local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "isRoot":Z
    .restart local p5    # "block":Lkotlin/jvm/functions/Function0;
    :catchall_1
    move-exception v0

    invoke-static {v8}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0
.end method

.method public final trace(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;
    .locals 9
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "metadataBlock"    # Lkotlin/jvm/functions/Function1;
    .param p6, "block"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/tracing/EventMetadata;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "+TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 269
    .local v0, "$i$f$trace":I
    invoke-virtual {p0, p1}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 270
    sget-object v1, Landroidx/tracing/EmptyCloseable;->INSTANCE:Landroidx/tracing/EmptyCloseable;

    check-cast v1, Ljava/lang/AutoCloseable;

    goto :goto_0

    .line 272
    :cond_0
    nop

    .line 273
    nop

    .line 274
    nop

    .line 275
    nop

    .line 276
    nop

    .line 272
    move-object v1, p3

    .local v1, "token$iv":Landroidx/tracing/PropagationToken;
    move v2, p4

    .local v2, "isRoot$iv":Z
    move-object v3, p0

    .local v3, "this_$iv":Landroidx/tracing/Tracer;
    move-object v4, p2

    .local v4, "name$iv":Ljava/lang/String;
    move-object v5, p1

    .local v5, "category$iv":Ljava/lang/String;
    const/4 v6, 0x0

    .line 452
    .local v6, "$i$f$beginSection":I
    nop

    .line 453
    nop

    .line 454
    nop

    .line 455
    nop

    .line 456
    nop

    .line 452
    invoke-virtual {v3, v5, v4, v1, v2}, Landroidx/tracing/Tracer;->beginSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Z)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v7

    .line 457
    nop

    .line 464
    .local v7, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v8, v7, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {p5, v8}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    iget-object v8, v7, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v8}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 466
    iget-object v8, v7, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    move-object v1, v8

    .line 269
    .end local v1    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v2    # "isRoot$iv":Z
    .end local v3    # "this_$iv":Landroidx/tracing/Tracer;
    .end local v4    # "name$iv":Ljava/lang/String;
    .end local v5    # "category$iv":Ljava/lang/String;
    .end local v6    # "$i$f$beginSection":I
    .end local v7    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    :goto_0
    nop

    .line 268
    nop

    .line 282
    .local v1, "closeable":Ljava/lang/AutoCloseable;
    nop

    .line 283
    :try_start_0
    invoke-interface {p6}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    invoke-static {v1}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 283
    return-object v2

    .line 284
    :catchall_0
    move-exception v2

    .line 285
    .local v2, "throwable":Ljava/lang/Throwable;
    nop

    .line 286
    nop

    .line 287
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".exception"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 288
    nop

    .line 285
    invoke-static {p0, p1, v3, v2}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v3, Lkotlin/KotlinNothingValueException;

    invoke-direct {v3}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v0    # "$i$f$trace":I
    .end local v1    # "closeable":Ljava/lang/AutoCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "isRoot":Z
    .end local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .end local p6    # "block":Lkotlin/jvm/functions/Function0;
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 291
    .end local v2    # "throwable":Ljava/lang/Throwable;
    .restart local v0    # "$i$f$trace":I
    .restart local v1    # "closeable":Ljava/lang/AutoCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "isRoot":Z
    .restart local p5    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .restart local p6    # "block":Lkotlin/jvm/functions/Function0;
    :catchall_1
    move-exception v2

    invoke-static {v1}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v2
.end method

.method public final trace(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;
    .locals 16
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "block"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "+TT;>;)TT;"
        }
    .end annotation

    const/4 v1, 0x0

    .local v1, "$i$f$trace":I
    move-object/from16 v0, p2

    .local v0, "name$iv":Ljava/lang/String;
    move-object/from16 v2, p1

    .local v2, "category$iv":Ljava/lang/String;
    move-object v3, v0

    .end local v0    # "name$iv":Ljava/lang/String;
    .local v3, "name$iv":Ljava/lang/String;
    move-object/from16 v4, p0

    .line 570
    .local v4, "$this$iv":Landroidx/tracing/Tracer;
    nop

    .line 573
    const/4 v5, 0x0

    .line 570
    .local v5, "token$iv":Landroidx/tracing/PropagationToken;
    nop

    .line 574
    const/4 v6, 0x0

    .line 570
    .local v6, "isRoot$iv":Z
    nop

    .line 575
    nop

    .line 570
    const/4 v7, 0x0

    .line 579
    .local v7, "$i$f$trace":I
    invoke-virtual {v4, v2}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 580
    sget-object v0, Landroidx/tracing/EmptyCloseable;->INSTANCE:Landroidx/tracing/EmptyCloseable;

    check-cast v0, Ljava/lang/AutoCloseable;

    goto :goto_0

    .line 582
    :cond_0
    nop

    .line 583
    nop

    .line 584
    nop

    .line 585
    nop

    .line 586
    nop

    .line 582
    move v0, v6

    .local v0, "isRoot$iv$iv":Z
    move-object v8, v5

    .local v8, "token$iv$iv":Landroidx/tracing/PropagationToken;
    move-object v9, v2

    .local v9, "category$iv$iv":Ljava/lang/String;
    move-object v10, v3

    .local v10, "name$iv$iv":Ljava/lang/String;
    move-object v11, v4

    .local v11, "this_$iv$iv":Landroidx/tracing/Tracer;
    const/4 v12, 0x0

    .line 587
    .local v12, "$i$f$beginSection":I
    nop

    .line 588
    nop

    .line 589
    nop

    .line 590
    nop

    .line 591
    nop

    .line 587
    invoke-virtual {v11, v9, v10, v8, v0}, Landroidx/tracing/Tracer;->beginSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Z)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v13

    .line 592
    nop

    .line 599
    .local v13, "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v14, v13, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    .local v14, "<this>":Landroidx/tracing/EventMetadata;
    const/4 v15, 0x0

    .line 513
    .local v15, "$i$a$-trace-Tracer$trace$1":I
    nop

    .line 599
    .end local v14    # "<this>":Landroidx/tracing/EventMetadata;
    .end local v15    # "$i$a$-trace-Tracer$trace$1":I
    nop

    .line 600
    iget-object v14, v13, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v14}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 601
    iget-object v14, v13, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    move-object v0, v14

    .line 579
    .end local v0    # "isRoot$iv$iv":Z
    .end local v8    # "token$iv$iv":Landroidx/tracing/PropagationToken;
    .end local v9    # "category$iv$iv":Ljava/lang/String;
    .end local v10    # "name$iv$iv":Ljava/lang/String;
    .end local v11    # "this_$iv$iv":Landroidx/tracing/Tracer;
    .end local v12    # "$i$f$beginSection":I
    .end local v13    # "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    :goto_0
    nop

    .line 602
    move-object v8, v0

    .line 603
    .local v8, "closeable$iv":Ljava/lang/AutoCloseable;
    nop

    .line 604
    :try_start_0
    invoke-interface/range {p3 .. p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 612
    invoke-static {v8}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 604
    nop

    .line 612
    .end local v2    # "category$iv":Ljava/lang/String;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$trace":I
    .end local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    return-object v0

    .line 605
    .restart local v2    # "category$iv":Ljava/lang/String;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$trace":I
    .restart local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    :catchall_0
    move-exception v0

    .line 606
    .local v0, "throwable$iv":Ljava/lang/Throwable;
    nop

    .line 607
    nop

    .line 608
    :try_start_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".exception"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 609
    nop

    .line 606
    invoke-static {v4, v2, v9, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v9, Lkotlin/KotlinNothingValueException;

    invoke-direct {v9}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v1    # "$i$f$trace":I
    .end local v2    # "category$iv":Ljava/lang/String;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$trace":I
    .end local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "block":Lkotlin/jvm/functions/Function0;
    throw v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 612
    .end local v0    # "throwable$iv":Ljava/lang/Throwable;
    .restart local v1    # "$i$f$trace":I
    .restart local v2    # "category$iv":Ljava/lang/String;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$trace":I
    .restart local v8    # "closeable$iv":Ljava/lang/AutoCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "block":Lkotlin/jvm/functions/Function0;
    :catchall_1
    move-exception v0

    invoke-static {v8}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0
.end method

.method public final traceCoroutine(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 16
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "block"    # Lkotlin/jvm/functions/Function1;
    .param p5, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v1, 0x0

    .local v1, "$i$f$traceCoroutine":I
    move-object/from16 v0, p3

    .local v0, "token$iv":Landroidx/tracing/PropagationToken;
    move-object/from16 v2, p1

    .local v2, "category$iv":Ljava/lang/String;
    move-object/from16 v3, p2

    .local v3, "name$iv":Ljava/lang/String;
    move-object v4, v0

    .end local v0    # "token$iv":Landroidx/tracing/PropagationToken;
    .local v4, "token$iv":Landroidx/tracing/PropagationToken;
    move-object/from16 v5, p0

    .line 665
    .local v5, "$this$iv":Landroidx/tracing/Tracer;
    nop

    .line 669
    const/4 v6, 0x0

    .line 665
    .local v6, "isRoot$iv":Z
    nop

    .line 670
    nop

    .line 665
    const/4 v7, 0x0

    .line 674
    .local v7, "$i$f$traceCoroutine":I
    invoke-virtual {v5, v2}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 675
    invoke-static {}, Landroidx/tracing/EventMetadataCloseableKt;->getEmptyEventMetadataCloseable()Landroidx/tracing/EventMetadataCloseable;

    move-result-object v0

    goto :goto_0

    .line 677
    :cond_0
    nop

    .line 678
    nop

    .line 679
    nop

    .line 680
    nop

    .line 681
    nop

    .line 677
    move-object v10, v3

    .local v10, "name$iv$iv":Ljava/lang/String;
    move-object v9, v2

    .local v9, "category$iv$iv":Ljava/lang/String;
    move-object v8, v5

    .local v8, "this_$iv$iv":Landroidx/tracing/Tracer;
    move-object v11, v4

    .local v11, "token$iv$iv":Landroidx/tracing/PropagationToken;
    move v12, v6

    .local v12, "isRoot$iv$iv":Z
    const/4 v0, 0x0

    .line 682
    .local v0, "$i$f$beginCoroutineSection":I
    nop

    .line 683
    nop

    .line 684
    nop

    .line 685
    nop

    .line 686
    nop

    .line 682
    move-object/from16 v13, p5

    invoke-virtual/range {v8 .. v13}, Landroidx/tracing/Tracer;->beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/tracing/EventMetadataCloseable;

    .line 687
    nop

    .line 694
    .local v14, "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v13, v14, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    .local v13, "<this>":Landroidx/tracing/EventMetadata;
    const/4 v15, 0x0

    .line 643
    .local v15, "$i$a$-traceCoroutine-Tracer$traceCoroutine$2":I
    nop

    .line 694
    .end local v13    # "<this>":Landroidx/tracing/EventMetadata;
    .end local v15    # "$i$a$-traceCoroutine-Tracer$traceCoroutine$2":I
    nop

    .line 695
    iget-object v13, v14, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v13}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 696
    move-object v0, v14

    .line 674
    .end local v0    # "$i$f$beginCoroutineSection":I
    .end local v8    # "this_$iv$iv":Landroidx/tracing/Tracer;
    .end local v9    # "category$iv$iv":Ljava/lang/String;
    .end local v10    # "name$iv$iv":Ljava/lang/String;
    .end local v11    # "token$iv$iv":Landroidx/tracing/PropagationToken;
    .end local v12    # "isRoot$iv$iv":Z
    .end local v14    # "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    :goto_0
    nop

    .line 697
    move-object v8, v0

    .line 698
    .local v8, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    nop

    .line 703
    :try_start_0
    iget-object v0, v8, Landroidx/tracing/EventMetadataCloseable;->propagationToken:Landroidx/tracing/PropagationToken;

    invoke-interface {v0}, Landroidx/tracing/PropagationToken;->contextElementOrNull()Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v0

    .line 704
    .local v0, "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    if-nez v0, :cond_1

    .line 708
    invoke-interface/range {p4 .. p5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 709
    .end local v0    # "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    iget-object v10, v8, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v10}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 704
    .restart local v0    # "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    nop

    .line 709
    .end local v0    # "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    .end local v2    # "category$iv":Ljava/lang/String;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v5    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$traceCoroutine":I
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    return-object v9

    .line 705
    .restart local v2    # "category$iv":Ljava/lang/String;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v5    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$traceCoroutine":I
    .restart local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    :cond_1
    nop

    .line 655
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {v0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    .end local v1    # "$i$f$traceCoroutine":I
    .end local v2    # "category$iv":Ljava/lang/String;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v5    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$traceCoroutine":I
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "block":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$completion":Lkotlin/coroutines/Continuation;
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 710
    .restart local v1    # "$i$f$traceCoroutine":I
    .restart local v2    # "category$iv":Ljava/lang/String;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v5    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$traceCoroutine":I
    .restart local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_0
    move-exception v0

    .line 711
    .local v0, "throwable$iv":Ljava/lang/Throwable;
    nop

    .line 712
    nop

    .line 713
    :try_start_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".exception"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 714
    nop

    .line 711
    invoke-static {v5, v2, v9, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v9, Lkotlin/KotlinNothingValueException;

    invoke-direct {v9}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v1    # "$i$f$traceCoroutine":I
    .end local v2    # "category$iv":Ljava/lang/String;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v5    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$traceCoroutine":I
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "block":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$completion":Lkotlin/coroutines/Continuation;
    throw v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 709
    .end local v0    # "throwable$iv":Ljava/lang/Throwable;
    .restart local v1    # "$i$f$traceCoroutine":I
    .restart local v2    # "category$iv":Ljava/lang/String;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v5    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$traceCoroutine":I
    .restart local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_1
    move-exception v0

    iget-object v9, v8, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v9}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0
.end method

.method public final traceCoroutine(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 16
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroidx/tracing/PropagationToken;
    .param p4, "isRoot"    # Z
    .param p5, "block"    # Lkotlin/jvm/functions/Function1;
    .param p6, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v1, 0x0

    .local v1, "$i$f$traceCoroutine":I
    move/from16 v2, p4

    .local v2, "isRoot$iv":Z
    move-object/from16 v3, p0

    .local v3, "$this$iv":Landroidx/tracing/Tracer;
    move-object/from16 v4, p1

    .local v4, "category$iv":Ljava/lang/String;
    move-object/from16 v5, p3

    .local v5, "token$iv":Landroidx/tracing/PropagationToken;
    move-object/from16 v6, p2

    .line 613
    .local v6, "name$iv":Ljava/lang/String;
    nop

    .line 618
    nop

    .line 613
    const/4 v7, 0x0

    .line 622
    .local v7, "$i$f$traceCoroutine":I
    invoke-virtual {v3, v4}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 623
    invoke-static {}, Landroidx/tracing/EventMetadataCloseableKt;->getEmptyEventMetadataCloseable()Landroidx/tracing/EventMetadataCloseable;

    move-result-object v0

    goto :goto_0

    .line 625
    :cond_0
    nop

    .line 626
    nop

    .line 627
    nop

    .line 628
    nop

    .line 629
    nop

    .line 625
    move-object v9, v4

    .local v9, "category$iv$iv":Ljava/lang/String;
    move-object v8, v3

    .local v8, "this_$iv$iv":Landroidx/tracing/Tracer;
    move-object v10, v6

    .local v10, "name$iv$iv":Ljava/lang/String;
    move-object v11, v5

    .local v11, "token$iv$iv":Landroidx/tracing/PropagationToken;
    move v12, v2

    .local v12, "isRoot$iv$iv":Z
    const/4 v0, 0x0

    .line 630
    .local v0, "$i$f$beginCoroutineSection":I
    nop

    .line 631
    nop

    .line 632
    nop

    .line 633
    nop

    .line 634
    nop

    .line 630
    move-object/from16 v13, p6

    invoke-virtual/range {v8 .. v13}, Landroidx/tracing/Tracer;->beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/tracing/EventMetadataCloseable;

    .line 635
    nop

    .line 642
    .local v14, "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v13, v14, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    .local v13, "<this>":Landroidx/tracing/EventMetadata;
    const/4 v15, 0x0

    .line 643
    .local v15, "$i$a$-traceCoroutine-Tracer$traceCoroutine$2":I
    nop

    .line 642
    .end local v13    # "<this>":Landroidx/tracing/EventMetadata;
    .end local v15    # "$i$a$-traceCoroutine-Tracer$traceCoroutine$2":I
    nop

    .line 644
    iget-object v13, v14, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v13}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 645
    move-object v0, v14

    .line 622
    .end local v0    # "$i$f$beginCoroutineSection":I
    .end local v8    # "this_$iv$iv":Landroidx/tracing/Tracer;
    .end local v9    # "category$iv$iv":Ljava/lang/String;
    .end local v10    # "name$iv$iv":Ljava/lang/String;
    .end local v11    # "token$iv$iv":Landroidx/tracing/PropagationToken;
    .end local v12    # "isRoot$iv$iv":Z
    .end local v14    # "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    :goto_0
    nop

    .line 646
    move-object v8, v0

    .line 647
    .local v8, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    nop

    .line 652
    :try_start_0
    iget-object v0, v8, Landroidx/tracing/EventMetadataCloseable;->propagationToken:Landroidx/tracing/PropagationToken;

    invoke-interface {v0}, Landroidx/tracing/PropagationToken;->contextElementOrNull()Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v0

    .line 653
    .local v0, "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    if-nez v0, :cond_1

    .line 658
    invoke-interface/range {p5 .. p6}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 659
    .end local v0    # "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    iget-object v10, v8, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v10}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 653
    .restart local v0    # "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    nop

    .line 659
    .end local v0    # "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    .end local v2    # "isRoot$iv":Z
    .end local v3    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v4    # "category$iv":Ljava/lang/String;
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "name$iv":Ljava/lang/String;
    .end local v7    # "$i$f$traceCoroutine":I
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    return-object v9

    .line 654
    .restart local v2    # "isRoot$iv":Z
    .restart local v3    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v4    # "category$iv":Ljava/lang/String;
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "name$iv":Ljava/lang/String;
    .restart local v7    # "$i$f$traceCoroutine":I
    .restart local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    :cond_1
    nop

    .line 655
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {v0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    .end local v1    # "$i$f$traceCoroutine":I
    .end local v2    # "isRoot$iv":Z
    .end local v3    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v4    # "category$iv":Ljava/lang/String;
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "name$iv":Ljava/lang/String;
    .end local v7    # "$i$f$traceCoroutine":I
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "isRoot":Z
    .end local p5    # "block":Lkotlin/jvm/functions/Function1;
    .end local p6    # "$completion":Lkotlin/coroutines/Continuation;
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 660
    .restart local v1    # "$i$f$traceCoroutine":I
    .restart local v2    # "isRoot$iv":Z
    .restart local v3    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v4    # "category$iv":Ljava/lang/String;
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "name$iv":Ljava/lang/String;
    .restart local v7    # "$i$f$traceCoroutine":I
    .restart local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "isRoot":Z
    .restart local p5    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p6    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_0
    move-exception v0

    .line 661
    .local v0, "throwable$iv":Ljava/lang/Throwable;
    nop

    .line 662
    nop

    .line 663
    :try_start_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".exception"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 664
    nop

    .line 661
    invoke-static {v3, v4, v9, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v9, Lkotlin/KotlinNothingValueException;

    invoke-direct {v9}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v1    # "$i$f$traceCoroutine":I
    .end local v2    # "isRoot$iv":Z
    .end local v3    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v4    # "category$iv":Ljava/lang/String;
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "name$iv":Ljava/lang/String;
    .end local v7    # "$i$f$traceCoroutine":I
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroidx/tracing/PropagationToken;
    .end local p4    # "isRoot":Z
    .end local p5    # "block":Lkotlin/jvm/functions/Function1;
    .end local p6    # "$completion":Lkotlin/coroutines/Continuation;
    throw v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 659
    .end local v0    # "throwable$iv":Ljava/lang/Throwable;
    .restart local v1    # "$i$f$traceCoroutine":I
    .restart local v2    # "isRoot$iv":Z
    .restart local v3    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v4    # "category$iv":Ljava/lang/String;
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "name$iv":Ljava/lang/String;
    .restart local v7    # "$i$f$traceCoroutine":I
    .restart local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroidx/tracing/PropagationToken;
    .restart local p4    # "isRoot":Z
    .restart local p5    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p6    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_1
    move-exception v0

    iget-object v9, v8, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v9}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0
.end method

.method public final traceCoroutine(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17
    .param p7, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroidx/tracing/PropagationToken;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/tracing/EventMetadata;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p7

    instance-of v0, v1, Landroidx/tracing/Tracer$traceCoroutine$1;

    if-eqz v0, :cond_0

    move-object v0, v1

    check-cast v0, Landroidx/tracing/Tracer$traceCoroutine$1;

    iget v2, v0, Landroidx/tracing/Tracer$traceCoroutine$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v2, v0, Landroidx/tracing/Tracer$traceCoroutine$1;->label:I

    sub-int/2addr v2, v3

    iput v2, v0, Landroidx/tracing/Tracer$traceCoroutine$1;->label:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/tracing/Tracer$traceCoroutine$1;

    move-object/from16 v2, p0

    invoke-direct {v0, v2, v1}, Landroidx/tracing/Tracer$traceCoroutine$1;-><init>(Landroidx/tracing/Tracer;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v3, v0

    .local v3, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v4, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->result:Ljava/lang/Object;

    .local v4, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 317
    iget v5, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->label:I

    packed-switch v5, :pswitch_data_0

    .end local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v4    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v4    # "$result":Ljava/lang/Object;
    :pswitch_0
    move-object/from16 v5, p0

    .local v5, "this":Landroidx/tracing/Tracer;
    const/4 v6, 0x0

    .local v6, "$i$f$traceCoroutine":I
    iget-object v0, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$2:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Landroidx/tracing/EventMetadataCloseable;

    .local v7, "result":Landroidx/tracing/EventMetadataCloseable;
    iget-object v0, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$1:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    .local v8, "name":Ljava/lang/String;
    iget-object v0, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$0:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    .local v9, "category":Ljava/lang/String;
    :try_start_0
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v12, v6

    move-object v6, v4

    goto/16 :goto_5

    .end local v5    # "this":Landroidx/tracing/Tracer;
    .end local v6    # "$i$f$traceCoroutine":I
    .end local v7    # "result":Landroidx/tracing/EventMetadataCloseable;
    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "category":Ljava/lang/String;
    :pswitch_1
    move-object/from16 v5, p0

    .restart local v5    # "this":Landroidx/tracing/Tracer;
    const/4 v6, 0x0

    .restart local v6    # "$i$f$traceCoroutine":I
    iget-object v0, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$2:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Landroidx/tracing/EventMetadataCloseable;

    .restart local v7    # "result":Landroidx/tracing/EventMetadataCloseable;
    iget-object v0, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$1:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    .restart local v8    # "name":Ljava/lang/String;
    iget-object v0, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$0:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    .restart local v9    # "category":Ljava/lang/String;
    :try_start_1
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v12, v6

    move-object v6, v4

    goto/16 :goto_4

    .line 351
    :catchall_0
    move-exception v0

    goto/16 :goto_6

    .line 317
    .end local v5    # "this":Landroidx/tracing/Tracer;
    .end local v6    # "$i$f$traceCoroutine":I
    .end local v7    # "result":Landroidx/tracing/EventMetadataCloseable;
    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "category":Ljava/lang/String;
    :pswitch_2
    move-object/from16 v5, p0

    .restart local v5    # "this":Landroidx/tracing/Tracer;
    const/4 v6, 0x0

    .restart local v6    # "$i$f$traceCoroutine":I
    const/4 v7, 0x0

    .local v7, "$i$f$beginCoroutineSection":I
    iget-object v8, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$3:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/functions/Function1;

    .local v8, "block":Lkotlin/jvm/functions/Function1;
    iget-object v9, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$2:Ljava/lang/Object;

    check-cast v9, Lkotlin/jvm/functions/Function1;

    .local v9, "metadataBlock":Lkotlin/jvm/functions/Function1;
    iget-object v10, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    .local v10, "name":Ljava/lang/String;
    iget-object v11, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$0:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    .local v11, "category":Ljava/lang/String;
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, v4

    goto :goto_2

    .end local v5    # "this":Landroidx/tracing/Tracer;
    .end local v6    # "$i$f$traceCoroutine":I
    .end local v7    # "$i$f$beginCoroutineSection":I
    .end local v8    # "block":Lkotlin/jvm/functions/Function1;
    .end local v9    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    .end local v10    # "name":Ljava/lang/String;
    .end local v11    # "category":Ljava/lang/String;
    :pswitch_3
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v5, p0

    .restart local v5    # "this":Landroidx/tracing/Tracer;
    move-object/from16 v10, p2

    .restart local v10    # "name":Ljava/lang/String;
    move-object/from16 v8, p6

    .restart local v8    # "block":Lkotlin/jvm/functions/Function1;
    move/from16 v6, p4

    .local v6, "isRoot":Z
    move-object/from16 v11, p1

    .restart local v11    # "category":Ljava/lang/String;
    move-object/from16 v7, p3

    .local v7, "token":Landroidx/tracing/PropagationToken;
    move-object/from16 v9, p5

    .restart local v9    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    const/4 v12, 0x0

    .line 326
    .local v12, "$i$f$traceCoroutine":I
    invoke-virtual {v5, v11}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_1

    .line 327
    .end local v6    # "isRoot":Z
    .end local v7    # "token":Landroidx/tracing/PropagationToken;
    .end local v9    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    invoke-static {}, Landroidx/tracing/EventMetadataCloseableKt;->getEmptyEventMetadataCloseable()Landroidx/tracing/EventMetadataCloseable;

    move-result-object v6

    move-object v9, v11

    goto :goto_3

    .line 329
    .restart local v6    # "isRoot":Z
    .restart local v7    # "token":Landroidx/tracing/PropagationToken;
    .restart local v9    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    :cond_1
    move-object v13, v5

    .line 330
    .local v13, "this_$iv":Landroidx/tracing/Tracer;
    move-object v14, v11

    .line 331
    .local v14, "category$iv":Ljava/lang/String;
    move-object v15, v10

    .line 332
    .local v15, "name$iv":Ljava/lang/String;
    nop

    .line 333
    .local v7, "token$iv":Landroidx/tracing/PropagationToken;
    nop

    .line 329
    .local v6, "isRoot$iv":Z
    const/16 v16, 0x0

    .line 467
    .local v16, "$i$f$beginCoroutineSection":I
    nop

    .line 468
    .end local v13    # "this_$iv":Landroidx/tracing/Tracer;
    nop

    .line 469
    .end local v14    # "category$iv":Ljava/lang/String;
    nop

    .line 470
    .end local v15    # "name$iv":Ljava/lang/String;
    nop

    .line 471
    .end local v7    # "token$iv":Landroidx/tracing/PropagationToken;
    const/4 v1, 0x1

    if-eqz v6, :cond_2

    move v6, v1

    goto :goto_1

    .end local v6    # "isRoot$iv":Z
    :cond_2
    const/4 v6, 0x0

    .line 467
    :goto_1
    iput-object v11, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$0:Ljava/lang/Object;

    iput-object v10, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$1:Ljava/lang/Object;

    iput-object v9, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$2:Ljava/lang/Object;

    iput-object v8, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$3:Ljava/lang/Object;

    iput v1, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->label:I

    move-object/from16 p6, v3

    move/from16 p5, v6

    move-object/from16 p4, v7

    move-object/from16 p1, v13

    move-object/from16 p2, v14

    move-object/from16 p3, v15

    .end local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .local p1, "this_$iv":Landroidx/tracing/Tracer;
    .local p2, "category$iv":Ljava/lang/String;
    .local p3, "name$iv":Ljava/lang/String;
    .local p4, "token$iv":Landroidx/tracing/PropagationToken;
    .local p6, "$continuation":Lkotlin/coroutines/Continuation;
    invoke-virtual/range {p1 .. p6}, Landroidx/tracing/Tracer;->beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local p1    # "this_$iv":Landroidx/tracing/Tracer;
    .end local p2    # "category$iv":Ljava/lang/String;
    .end local p3    # "name$iv":Ljava/lang/String;
    .end local p4    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local p6    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    if-ne v1, v0, :cond_3

    .line 317
    .end local v5    # "this":Landroidx/tracing/Tracer;
    return-object v0

    .line 467
    .restart local v5    # "this":Landroidx/tracing/Tracer;
    :cond_3
    move v6, v12

    move/from16 v7, v16

    .line 317
    .end local v12    # "$i$f$traceCoroutine":I
    .end local v16    # "$i$f$beginCoroutineSection":I
    .local v6, "$i$f$traceCoroutine":I
    .local v7, "$i$f$beginCoroutineSection":I
    :goto_2
    check-cast v1, Landroidx/tracing/EventMetadataCloseable;

    .line 472
    nop

    .line 479
    .local v1, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v12, v1, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-interface {v9, v12}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    .end local v9    # "metadataBlock":Lkotlin/jvm/functions/Function1;
    iget-object v9, v1, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v9}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 481
    move v12, v6

    move-object v6, v1

    move-object v9, v11

    .line 326
    .end local v1    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .end local v6    # "$i$f$traceCoroutine":I
    .end local v7    # "$i$f$beginCoroutineSection":I
    .end local v11    # "category":Ljava/lang/String;
    .local v9, "category":Ljava/lang/String;
    .restart local v12    # "$i$f$traceCoroutine":I
    :goto_3
    nop

    .line 325
    move-object v7, v6

    .line 339
    .local v7, "result":Landroidx/tracing/EventMetadataCloseable;
    nop

    .line 344
    :try_start_2
    iget-object v1, v7, Landroidx/tracing/EventMetadataCloseable;->propagationToken:Landroidx/tracing/PropagationToken;

    invoke-interface {v1}, Landroidx/tracing/PropagationToken;->contextElementOrNull()Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v1

    .line 345
    .local v1, "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    const/4 v6, 0x0

    if-eqz v1, :cond_5

    .line 346
    const/4 v11, 0x0

    .line 482
    .local v11, "$i$f$currentCoroutineContext":I
    invoke-interface {v3}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v13

    .line 346
    .end local v11    # "$i$f$currentCoroutineContext":I
    nop

    .line 347
    .local v13, "context":Lkotlin/coroutines/CoroutineContext;
    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v13, v11}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v11

    new-instance v14, Landroidx/tracing/Tracer$traceCoroutine$3;

    invoke-direct {v14, v8, v6}, Landroidx/tracing/Tracer$traceCoroutine$3;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v14, Lkotlin/jvm/functions/Function2;

    iput-object v9, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$0:Ljava/lang/Object;

    iput-object v10, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$1:Ljava/lang/Object;

    iput-object v7, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$2:Ljava/lang/Object;

    iput-object v6, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$3:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->label:I

    invoke-static {v11, v14, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    .end local v1    # "contextElement":Lkotlin/coroutines/CoroutineContext$Element;
    .end local v8    # "block":Lkotlin/jvm/functions/Function1;
    .end local v13    # "context":Lkotlin/coroutines/CoroutineContext;
    if-ne v6, v0, :cond_4

    .line 317
    .end local v5    # "this":Landroidx/tracing/Tracer;
    return-object v0

    .line 347
    .restart local v5    # "this":Landroidx/tracing/Tracer;
    :cond_4
    move-object v8, v10

    .end local v10    # "name":Ljava/lang/String;
    .local v8, "name":Ljava/lang/String;
    :goto_4
    goto :goto_5

    .line 349
    .local v8, "block":Lkotlin/jvm/functions/Function1;
    .restart local v10    # "name":Ljava/lang/String;
    :cond_5
    iput-object v9, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$0:Ljava/lang/Object;

    iput-object v10, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$1:Ljava/lang/Object;

    iput-object v7, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$2:Ljava/lang/Object;

    iput-object v6, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->L$3:Ljava/lang/Object;

    const/4 v1, 0x3

    iput v1, v3, Landroidx/tracing/Tracer$traceCoroutine$1;->label:I

    invoke-interface {v8, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v8    # "block":Lkotlin/jvm/functions/Function1;
    if-ne v6, v0, :cond_6

    .line 317
    .end local v5    # "this":Landroidx/tracing/Tracer;
    return-object v0

    .line 349
    .restart local v5    # "this":Landroidx/tracing/Tracer;
    :cond_6
    move-object v8, v10

    .end local v10    # "name":Ljava/lang/String;
    .local v8, "name":Ljava/lang/String;
    :goto_5
    nop

    .line 360
    .end local v5    # "this":Landroidx/tracing/Tracer;
    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "category":Ljava/lang/String;
    iget-object v0, v7, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v0}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 345
    .end local v7    # "result":Landroidx/tracing/EventMetadataCloseable;
    return-object v6

    .line 351
    .restart local v5    # "this":Landroidx/tracing/Tracer;
    .restart local v7    # "result":Landroidx/tracing/EventMetadataCloseable;
    .restart local v9    # "category":Ljava/lang/String;
    .restart local v10    # "name":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v8, v10

    move v6, v12

    .line 352
    .end local v10    # "name":Ljava/lang/String;
    .end local v12    # "$i$f$traceCoroutine":I
    .local v0, "throwable":Ljava/lang/Throwable;
    .restart local v6    # "$i$f$traceCoroutine":I
    .restart local v8    # "name":Ljava/lang/String;
    :goto_6
    nop

    .line 353
    .end local v5    # "this":Landroidx/tracing/Tracer;
    nop

    .line 354
    .end local v9    # "category":Ljava/lang/String;
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, ".exception"

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 355
    .end local v8    # "name":Ljava/lang/String;
    nop

    .line 352
    invoke-static {v5, v9, v1, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v1, Lkotlin/KotlinNothingValueException;

    invoke-direct {v1}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v4    # "$result":Ljava/lang/Object;
    .end local v6    # "$i$f$traceCoroutine":I
    .end local v7    # "result":Landroidx/tracing/EventMetadataCloseable;
    .end local p7    # "$completion":Lkotlin/coroutines/Continuation;
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 360
    .end local v0    # "throwable":Ljava/lang/Throwable;
    .restart local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v4    # "$result":Ljava/lang/Object;
    .restart local v6    # "$i$f$traceCoroutine":I
    .restart local v7    # "result":Landroidx/tracing/EventMetadataCloseable;
    .restart local p7    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_2
    move-exception v0

    iget-object v1, v7, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v1}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final traceCoroutine(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 16
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "block"    # Lkotlin/jvm/functions/Function1;
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v1, 0x0

    .local v1, "$i$f$traceCoroutine":I
    move-object/from16 v0, p2

    .local v0, "name$iv":Ljava/lang/String;
    move-object/from16 v2, p0

    .local v2, "$this$iv":Landroidx/tracing/Tracer;
    move-object v3, v0

    .end local v0    # "name$iv":Ljava/lang/String;
    .local v3, "name$iv":Ljava/lang/String;
    move-object/from16 v4, p1

    .line 715
    .local v4, "category$iv":Ljava/lang/String;
    nop

    .line 718
    const/4 v5, 0x0

    .line 715
    .local v5, "token$iv":Landroidx/tracing/PropagationToken;
    nop

    .line 719
    const/4 v6, 0x0

    .line 715
    .local v6, "isRoot$iv":Z
    nop

    .line 720
    nop

    .line 715
    const/4 v7, 0x0

    .line 724
    .local v7, "$i$f$traceCoroutine":I
    invoke-virtual {v2, v4}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 725
    invoke-static {}, Landroidx/tracing/EventMetadataCloseableKt;->getEmptyEventMetadataCloseable()Landroidx/tracing/EventMetadataCloseable;

    move-result-object v0

    goto :goto_0

    .line 727
    :cond_0
    nop

    .line 728
    nop

    .line 729
    nop

    .line 730
    nop

    .line 731
    nop

    .line 727
    move-object v11, v5

    .local v11, "token$iv$iv":Landroidx/tracing/PropagationToken;
    move-object v10, v3

    .local v10, "name$iv$iv":Ljava/lang/String;
    move-object v8, v2

    .local v8, "this_$iv$iv":Landroidx/tracing/Tracer;
    move-object v9, v4

    .local v9, "category$iv$iv":Ljava/lang/String;
    move v12, v6

    .local v12, "isRoot$iv$iv":Z
    const/4 v0, 0x0

    .line 732
    .local v0, "$i$f$beginCoroutineSection":I
    nop

    .line 733
    nop

    .line 734
    nop

    .line 735
    nop

    .line 736
    nop

    .line 732
    move-object/from16 v13, p4

    invoke-virtual/range {v8 .. v13}, Landroidx/tracing/Tracer;->beginCoroutineSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/tracing/EventMetadataCloseable;

    .line 737
    nop

    .line 744
    .local v14, "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v13, v14, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    .local v13, "<this>":Landroidx/tracing/EventMetadata;
    const/4 v15, 0x0

    .line 643
    .local v15, "$i$a$-traceCoroutine-Tracer$traceCoroutine$2":I
    nop

    .line 744
    .end local v13    # "<this>":Landroidx/tracing/EventMetadata;
    .end local v15    # "$i$a$-traceCoroutine-Tracer$traceCoroutine$2":I
    nop

    .line 745
    iget-object v13, v14, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v13}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 746
    move-object v0, v14

    .line 724
    .end local v0    # "$i$f$beginCoroutineSection":I
    .end local v8    # "this_$iv$iv":Landroidx/tracing/Tracer;
    .end local v9    # "category$iv$iv":Ljava/lang/String;
    .end local v10    # "name$iv$iv":Ljava/lang/String;
    .end local v11    # "token$iv$iv":Landroidx/tracing/PropagationToken;
    .end local v12    # "isRoot$iv$iv":Z
    .end local v14    # "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    :goto_0
    nop

    .line 747
    move-object v8, v0

    .line 748
    .local v8, "result$iv":Landroidx/tracing/EventMetadataCloseable;
    nop

    .line 753
    :try_start_0
    iget-object v0, v8, Landroidx/tracing/EventMetadataCloseable;->propagationToken:Landroidx/tracing/PropagationToken;

    invoke-interface {v0}, Landroidx/tracing/PropagationToken;->contextElementOrNull()Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v0

    .line 754
    .local v0, "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    if-nez v0, :cond_1

    .line 758
    invoke-interface/range {p3 .. p4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 759
    .end local v0    # "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    iget-object v10, v8, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v10}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 754
    .restart local v0    # "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    nop

    .line 759
    .end local v0    # "contextElement$iv":Lkotlin/coroutines/CoroutineContext$Element;
    .end local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "category$iv":Ljava/lang/String;
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$traceCoroutine":I
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    return-object v9

    .line 755
    .restart local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "category$iv":Ljava/lang/String;
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$traceCoroutine":I
    .restart local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    :cond_1
    nop

    .line 655
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {v0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    .end local v1    # "$i$f$traceCoroutine":I
    .end local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "category$iv":Ljava/lang/String;
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$traceCoroutine":I
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "block":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$completion":Lkotlin/coroutines/Continuation;
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 760
    .restart local v1    # "$i$f$traceCoroutine":I
    .restart local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "category$iv":Ljava/lang/String;
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$traceCoroutine":I
    .restart local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_0
    move-exception v0

    .line 761
    .local v0, "throwable$iv":Ljava/lang/Throwable;
    nop

    .line 762
    nop

    .line 763
    :try_start_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".exception"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 764
    nop

    .line 761
    invoke-static {v2, v4, v9, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v9, Lkotlin/KotlinNothingValueException;

    invoke-direct {v9}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v1    # "$i$f$traceCoroutine":I
    .end local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v3    # "name$iv":Ljava/lang/String;
    .end local v4    # "category$iv":Ljava/lang/String;
    .end local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local v6    # "isRoot$iv":Z
    .end local v7    # "$i$f$traceCoroutine":I
    .end local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .end local p1    # "category":Ljava/lang/String;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "block":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$completion":Lkotlin/coroutines/Continuation;
    throw v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 759
    .end local v0    # "throwable$iv":Ljava/lang/Throwable;
    .restart local v1    # "$i$f$traceCoroutine":I
    .restart local v2    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v3    # "name$iv":Ljava/lang/String;
    .restart local v4    # "category$iv":Ljava/lang/String;
    .restart local v5    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local v6    # "isRoot$iv":Z
    .restart local v7    # "$i$f$traceCoroutine":I
    .restart local v8    # "result$iv":Landroidx/tracing/EventMetadataCloseable;
    .restart local p1    # "category":Ljava/lang/String;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "block":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_1
    move-exception v0

    iget-object v9, v8, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    invoke-static {v9}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0
.end method

.method public abstract writeInstant(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;)Landroidx/tracing/EventMetadataCloseable;
    .annotation runtime Landroidx/tracing/DelicateTracingApi;
    .end annotation
.end method
