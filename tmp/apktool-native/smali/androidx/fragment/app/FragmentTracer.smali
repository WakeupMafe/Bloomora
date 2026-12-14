.class public final Landroidx/fragment/app/FragmentTracer;
.super Ljava/lang/Object;
.source "FragmentTracer.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFragmentTracer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FragmentTracer.kt\nandroidx/fragment/app/FragmentTracer\n+ 2 Tracer.kt\nandroidx/tracing/Tracer\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,56:1\n260#2,17:57\n188#2,5:74\n187#2,8:79\n195#2,2:88\n282#2,10:90\n1#3:87\n*S KotlinDebug\n*F\n+ 1 FragmentTracer.kt\nandroidx/fragment/app/FragmentTracer\n*L\n35#1:57,17\n35#1:74,5\n35#1:79,8\n35#1:88,2\n35#1:90,10\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\u0008\u0001\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0016\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0002"
    }
    d2 = {
        "Landroidx/fragment/app/FragmentTracer;",
        "",
        "fragment",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "(Landroidx/fragment/app/Fragment;)V",
        "trace",
        "",
        "name",
        "",
        "block",
        "Ljava/lang/Runnable;"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final fragment:Landroidx/fragment/app/Fragment;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/Fragment;)V
    .locals 1
    .param p1, "fragment"    # Landroidx/fragment/app/Fragment;

    const-string v0, "fragment"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Landroidx/fragment/app/FragmentTracer;->fragment:Landroidx/fragment/app/Fragment;

    return-void
.end method

.method public static final synthetic access$getFragment$p(Landroidx/fragment/app/FragmentTracer;)Landroidx/fragment/app/Fragment;
    .locals 1
    .param p0, "$this"    # Landroidx/fragment/app/FragmentTracer;

    .line 23
    iget-object v0, p0, Landroidx/fragment/app/FragmentTracer;->fragment:Landroidx/fragment/app/Fragment;

    return-object v0
.end method


# virtual methods
.method public final trace(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 22
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "block"    # Ljava/lang/Runnable;

    const-string v0, "name"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "block"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    sget-object v0, Landroidx/tracing/Tracer;->Companion:Landroidx/tracing/Tracer$Companion;

    invoke-virtual {v0}, Landroidx/tracing/Tracer$Companion;->getGlobal()Landroidx/tracing/Tracer;

    move-result-object v0

    .line 36
    nop

    .line 37
    nop

    .line 35
    const-string v3, "androidx.fragment"

    .local v3, "category$iv":Ljava/lang/String;
    move-object v4, v0

    .local v4, "$this$iv":Landroidx/tracing/Tracer;
    move-object/from16 v5, p1

    .line 57
    .local v5, "name$iv":Ljava/lang/String;
    nop

    .line 60
    const/4 v6, 0x0

    .line 57
    .local v6, "token$iv":Landroidx/tracing/PropagationToken;
    nop

    .line 61
    const/4 v7, 0x0

    .line 57
    .local v7, "isRoot$iv":Z
    const/4 v8, 0x0

    .line 66
    .local v8, "$i$f$trace":I
    invoke-virtual {v4, v3}, Landroidx/tracing/Tracer;->isCategoryEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 67
    sget-object v0, Landroidx/tracing/EmptyCloseable;->INSTANCE:Landroidx/tracing/EmptyCloseable;

    check-cast v0, Ljava/lang/AutoCloseable;

    move-object/from16 v19, v6

    goto/16 :goto_1

    .line 69
    :cond_0
    nop

    .line 70
    nop

    .line 71
    nop

    .line 72
    nop

    .line 73
    nop

    .line 69
    move-object v0, v6

    .local v0, "token$iv$iv":Landroidx/tracing/PropagationToken;
    move v9, v7

    .local v9, "isRoot$iv$iv":Z
    move-object v10, v4

    .local v10, "this_$iv$iv":Landroidx/tracing/Tracer;
    move-object v11, v5

    .local v11, "name$iv$iv":Ljava/lang/String;
    move-object v12, v3

    .local v12, "category$iv$iv":Ljava/lang/String;
    const/4 v13, 0x0

    .line 74
    .local v13, "$i$f$beginSection":I
    nop

    .line 75
    nop

    .line 76
    nop

    .line 77
    nop

    .line 78
    nop

    .line 74
    invoke-virtual {v10, v12, v11, v0, v9}, Landroidx/tracing/Tracer;->beginSectionWithMetadata(Ljava/lang/String;Ljava/lang/String;Landroidx/tracing/PropagationToken;Z)Landroidx/tracing/EventMetadataCloseable;

    move-result-object v14

    .line 79
    nop

    .line 86
    .local v14, "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    iget-object v15, v14, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    .local v15, "$this$trace_u24lambda_u240":Landroidx/tracing/EventMetadata;
    const/16 v16, 0x0

    .line 39
    .local v16, "$i$a$-trace$default-FragmentTracer$trace$1":I
    move-object/from16 v17, v0

    .end local v0    # "token$iv$iv":Landroidx/tracing/PropagationToken;
    .local v17, "token$iv$iv":Landroidx/tracing/PropagationToken;
    invoke-static/range {p0 .. p0}, Landroidx/fragment/app/FragmentTracer;->access$getFragment$p(Landroidx/fragment/app/FragmentTracer;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    .local v0, "$this$trace_u24lambda_u240_u240":Landroidx/fragment/app/Fragment;
    const/16 v18, 0x0

    .line 40
    .local v18, "$i$a$-with-FragmentTracer$trace$1$1":I
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getSimpleName(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v6

    .end local v6    # "token$iv":Landroidx/tracing/PropagationToken;
    .local v19, "token$iv":Landroidx/tracing/PropagationToken;
    const-string v6, "class"

    invoke-virtual {v15, v6, v1}, Landroidx/tracing/EventMetadata;->addMetadataEntry(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->mWho:Ljava/lang/String;

    const-string v6, "mWho"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "uuid"

    invoke-virtual {v15, v6, v1}, Landroidx/tracing/EventMetadata;->addMetadataEntry(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->mTag:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 87
    .local v1, "it":Ljava/lang/String;
    const/4 v6, 0x0

    .line 43
    .local v6, "$i$a$-let-FragmentTracer$trace$1$1$1":I
    move/from16 v20, v6

    .end local v6    # "$i$a$-let-FragmentTracer$trace$1$1$1":I
    .local v20, "$i$a$-let-FragmentTracer$trace$1$1$1":I
    const-string v6, "tag"

    invoke-virtual {v15, v6, v1}, Landroidx/tracing/EventMetadata;->addMetadataEntry(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .end local v1    # "it":Ljava/lang/String;
    .end local v20    # "$i$a$-let-FragmentTracer$trace$1$1$1":I
    :cond_1
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 87
    .local v1, "it":Landroidx/fragment/app/FragmentActivity;
    const/4 v6, 0x0

    .line 44
    .local v6, "$i$a$-let-FragmentTracer$trace$1$1$2":I
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v20

    move-object/from16 v21, v1

    .end local v1    # "it":Landroidx/fragment/app/FragmentActivity;
    .local v21, "it":Landroidx/fragment/app/FragmentActivity;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "activity"

    invoke-virtual {v15, v2, v1}, Landroidx/tracing/EventMetadata;->addMetadataEntry(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    .end local v6    # "$i$a$-let-FragmentTracer$trace$1$1$2":I
    .end local v21    # "it":Landroidx/fragment/app/FragmentActivity;
    :cond_2
    iget v1, v0, Landroidx/fragment/app/Fragment;->mFragmentId:I

    .line 47
    .local v1, "id":I
    if-eqz v1, :cond_3

    .line 48
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v0

    .end local v0    # "$this$trace_u24lambda_u240_u240":Landroidx/fragment/app/Fragment;
    .local v20, "$this$trace_u24lambda_u240_u240":Landroidx/fragment/app/Fragment;
    const-string v0, "0x"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "id"

    invoke-virtual {v15, v2, v0}, Landroidx/tracing/EventMetadata;->addMetadataEntry(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 47
    .end local v20    # "$this$trace_u24lambda_u240_u240":Landroidx/fragment/app/Fragment;
    .restart local v0    # "$this$trace_u24lambda_u240_u240":Landroidx/fragment/app/Fragment;
    :cond_3
    move-object/from16 v20, v0

    .line 50
    .end local v0    # "$this$trace_u24lambda_u240_u240":Landroidx/fragment/app/Fragment;
    .restart local v20    # "$this$trace_u24lambda_u240_u240":Landroidx/fragment/app/Fragment;
    :goto_0
    nop

    .line 39
    .end local v1    # "id":I
    .end local v18    # "$i$a$-with-FragmentTracer$trace$1$1":I
    .end local v20    # "$this$trace_u24lambda_u240_u240":Landroidx/fragment/app/Fragment;
    nop

    .line 51
    nop

    .line 86
    .end local v15    # "$this$trace_u24lambda_u240":Landroidx/tracing/EventMetadata;
    .end local v16    # "$i$a$-trace$default-FragmentTracer$trace$1":I
    nop

    .line 88
    iget-object v0, v14, Landroidx/tracing/EventMetadataCloseable;->metadata:Landroidx/tracing/EventMetadata;

    invoke-virtual {v0}, Landroidx/tracing/EventMetadata;->dispatchToTraceSink()V

    .line 89
    iget-object v0, v14, Landroidx/tracing/EventMetadataCloseable;->closeable:Ljava/lang/AutoCloseable;

    .line 66
    .end local v9    # "isRoot$iv$iv":Z
    .end local v10    # "this_$iv$iv":Landroidx/tracing/Tracer;
    .end local v11    # "name$iv$iv":Ljava/lang/String;
    .end local v12    # "category$iv$iv":Ljava/lang/String;
    .end local v13    # "$i$f$beginSection":I
    .end local v14    # "result$iv$iv":Landroidx/tracing/EventMetadataCloseable;
    .end local v17    # "token$iv$iv":Landroidx/tracing/PropagationToken;
    :goto_1
    nop

    .line 65
    move-object v1, v0

    .line 90
    .local v1, "closeable$iv":Ljava/lang/AutoCloseable;
    nop

    .line 91
    const/4 v0, 0x0

    .line 52
    .local v0, "$i$a$-trace$default-FragmentTracer$trace$2":I
    :try_start_0
    invoke-interface/range {p2 .. p2}, Ljava/lang/Runnable;->run()V

    .end local v0    # "$i$a$-trace$default-FragmentTracer$trace$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    nop

    .line 99
    invoke-static {v1}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    .line 91
    nop

    .line 54
    .end local v1    # "closeable$iv":Ljava/lang/AutoCloseable;
    .end local v3    # "category$iv":Ljava/lang/String;
    .end local v4    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v5    # "name$iv":Ljava/lang/String;
    .end local v7    # "isRoot$iv":Z
    .end local v8    # "$i$f$trace":I
    .end local v19    # "token$iv":Landroidx/tracing/PropagationToken;
    return-void

    .line 92
    .restart local v1    # "closeable$iv":Ljava/lang/AutoCloseable;
    .restart local v3    # "category$iv":Ljava/lang/String;
    .restart local v4    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v5    # "name$iv":Ljava/lang/String;
    .restart local v7    # "isRoot$iv":Z
    .restart local v8    # "$i$f$trace":I
    .restart local v19    # "token$iv":Landroidx/tracing/PropagationToken;
    :catchall_0
    move-exception v0

    .line 93
    .local v0, "throwable$iv":Ljava/lang/Throwable;
    nop

    .line 94
    nop

    .line 95
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ".exception"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 96
    nop

    .line 93
    invoke-static {v4, v3, v2, v0}, Landroidx/tracing/Throwables;->recordExceptionAndThrow(Landroidx/tracing/Tracer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/Void;

    new-instance v2, Lkotlin/KotlinNothingValueException;

    invoke-direct {v2}, Lkotlin/KotlinNothingValueException;-><init>()V

    .end local v1    # "closeable$iv":Ljava/lang/AutoCloseable;
    .end local v3    # "category$iv":Ljava/lang/String;
    .end local v4    # "$this$iv":Landroidx/tracing/Tracer;
    .end local v5    # "name$iv":Ljava/lang/String;
    .end local v7    # "isRoot$iv":Z
    .end local v8    # "$i$f$trace":I
    .end local v19    # "token$iv":Landroidx/tracing/PropagationToken;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "block":Ljava/lang/Runnable;
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 99
    .end local v0    # "throwable$iv":Ljava/lang/Throwable;
    .restart local v1    # "closeable$iv":Ljava/lang/AutoCloseable;
    .restart local v3    # "category$iv":Ljava/lang/String;
    .restart local v4    # "$this$iv":Landroidx/tracing/Tracer;
    .restart local v5    # "name$iv":Ljava/lang/String;
    .restart local v7    # "isRoot$iv":Z
    .restart local v8    # "$i$f$trace":I
    .restart local v19    # "token$iv":Landroidx/tracing/PropagationToken;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "block":Ljava/lang/Runnable;
    :catchall_1
    move-exception v0

    invoke-static {v1}, Landroidx/activity/OnBackPressedCallback$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V

    throw v0
.end method
