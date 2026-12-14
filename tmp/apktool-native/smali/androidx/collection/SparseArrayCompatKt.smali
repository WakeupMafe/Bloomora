.class public final Landroidx/collection/SparseArrayCompatKt;
.super Ljava/lang/Object;
.source "SparseArrayCompat.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSparseArrayCompat.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SparseArrayCompat.kt\nandroidx/collection/SparseArrayCompatKt\n+ 2 CollectionPlatformUtils.jvm.kt\nandroidx/collection/CollectionPlatformUtils\n*L\n1#1,506:1\n221#1,6:507\n221#1,6:513\n331#1,30:519\n331#1,30:549\n430#1,9:581\n24#2:579\n24#2:580\n*S KotlinDebug\n*F\n+ 1 SparseArrayCompat.kt\nandroidx/collection/SparseArrayCompatKt\n*L\n233#1:507,6\n239#1:513,6\n365#1:519,30\n373#1:549,30\n448#1:581,9\n395#1:579\n406#1:580\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u001d\n\u0002\u0010\u000e\n\u0000\u001a:\u0010\u0002\u001a\u0002H\u0003\"\u0004\u0008\u0000\u0010\u0004\"\n\u0008\u0001\u0010\u0003*\u0004\u0018\u0001H\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u0002H\u0003H\u0082\u0008\u00a2\u0006\u0002\u0010\t\u001a\'\u0010\n\u001a\u0004\u0018\u0001H\u0004\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0000\u00a2\u0006\u0002\u0010\u000b\u001a-\u0010\n\u001a\u0002H\u0004\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u0002H\u0004H\u0000\u00a2\u0006\u0002\u0010\t\u001a \u0010\u000c\u001a\u00020\r\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0000\u001a+\u0010\u000c\u001a\u00020\u000e\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u0080\u0008\u001a!\u0010\u0010\u001a\u00020\r\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0011\u001a\u00020\u0007H\u0080\u0008\u001a)\u0010\u0012\u001a\u00020\r\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0011\u001a\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u0007H\u0080\u0008\u001a0\u0010\u0014\u001a\u0004\u0018\u0001H\u0004\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u0002H\u0004H\u0080\u0008\u00a2\u0006\u0002\u0010\t\u001a6\u0010\u0014\u001a\u00020\u000e\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u0002H\u00042\u0006\u0010\u0016\u001a\u0002H\u0004H\u0080\u0008\u00a2\u0006\u0002\u0010\u0017\u001a\u0018\u0010\u0018\u001a\u00020\r\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u0005H\u0002\u001a.\u0010\u0019\u001a\u00020\r\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u0002H\u0004H\u0080\u0008\u00a2\u0006\u0002\u0010\u001a\u001a)\u0010\u001b\u001a\u00020\r\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u000e\u0010\u001c\u001a\n\u0012\u0006\u0008\u0001\u0012\u0002H\u00040\u0005H\u0080\u0008\u001a0\u0010\u001d\u001a\u0004\u0018\u0001H\u0004\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u0002H\u0004H\u0080\u0008\u00a2\u0006\u0002\u0010\t\u001a\u0019\u0010\u001e\u001a\u00020\u0007\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u0005H\u0080\u0008\u001a\u0019\u0010\u001f\u001a\u00020\u000e\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u0005H\u0080\u0008\u001a!\u0010 \u001a\u00020\u0007\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0011\u001a\u00020\u0007H\u0080\u0008\u001a&\u0010!\u001a\u0002H\u0004\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0011\u001a\u00020\u0007H\u0080\u0008\u00a2\u0006\u0002\u0010\u000b\u001a.\u0010\"\u001a\u00020\r\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0011\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u0002H\u0004H\u0080\u0008\u00a2\u0006\u0002\u0010\u001a\u001a!\u0010#\u001a\u00020\u0007\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0080\u0008\u001a&\u0010$\u001a\u00020\u0007\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u000f\u001a\u0002H\u0004H\u0080\u0008\u00a2\u0006\u0002\u0010%\u001a!\u0010&\u001a\u00020\u000e\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0080\u0008\u001a&\u0010\'\u001a\u00020\u000e\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u000f\u001a\u0002H\u0004H\u0080\u0008\u00a2\u0006\u0002\u0010(\u001a\u0019\u0010)\u001a\u00020\r\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u0005H\u0080\u0008\u001a.\u0010*\u001a\u00020\r\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u0002H\u0004H\u0080\u0008\u00a2\u0006\u0002\u0010\u001a\u001a\u0019\u0010+\u001a\u00020,\"\u0004\u0008\u0000\u0010\u0004*\u0008\u0012\u0004\u0012\u0002H\u00040\u0005H\u0080\u0008\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006-"
    }
    d2 = {
        "DELETED",
        "",
        "internalGet",
        "T",
        "E",
        "Landroidx/collection/SparseArrayCompat;",
        "key",
        "",
        "defaultValue",
        "(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)Ljava/lang/Object;",
        "commonGet",
        "(Landroidx/collection/SparseArrayCompat;I)Ljava/lang/Object;",
        "commonRemove",
        "",
        "",
        "value",
        "commonRemoveAt",
        "index",
        "commonRemoveAtRange",
        "size",
        "commonReplace",
        "oldValue",
        "newValue",
        "(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;Ljava/lang/Object;)Z",
        "gc",
        "commonPut",
        "(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)V",
        "commonPutAll",
        "other",
        "commonPutIfAbsent",
        "commonSize",
        "commonIsEmpty",
        "commonKeyAt",
        "commonValueAt",
        "commonSetValueAt",
        "commonIndexOfKey",
        "commonIndexOfValue",
        "(Landroidx/collection/SparseArrayCompat;Ljava/lang/Object;)I",
        "commonContainsKey",
        "commonContainsValue",
        "(Landroidx/collection/SparseArrayCompat;Ljava/lang/Object;)Z",
        "commonClear",
        "commonAppend",
        "commonToString",
        "",
        "collection"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final DELETED:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/collection/SparseArrayCompatKt;->DELETED:Ljava/lang/Object;

    return-void
.end method

.method public static final synthetic access$gc(Landroidx/collection/SparseArrayCompat;)V
    .locals 0
    .param p0, "$receiver"    # Landroidx/collection/SparseArrayCompat;

    .line 1
    invoke-static {p0}, Landroidx/collection/SparseArrayCompatKt;->gc(Landroidx/collection/SparseArrayCompat;)V

    return-void
.end method

.method public static final synthetic access$getDELETED$p()Ljava/lang/Object;
    .locals 1

    .line 1
    sget-object v0, Landroidx/collection/SparseArrayCompatKt;->DELETED:Ljava/lang/Object;

    return-object v0
.end method

.method public static final commonAppend(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)V
    .locals 5
    .param p0, "$this$commonAppend"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;ITE;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 464
    .local v0, "$i$f$commonAppend":I
    iget v1, p0, Landroidx/collection/SparseArrayCompat;->size:I

    if-eqz v1, :cond_0

    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    if-gt p1, v1, :cond_0

    .line 465
    invoke-virtual {p0, p1, p2}, Landroidx/collection/SparseArrayCompat;->put(ILjava/lang/Object;)V

    .line 466
    return-void

    .line 468
    :cond_0
    iget-boolean v1, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v1, :cond_1

    iget v1, p0, Landroidx/collection/SparseArrayCompat;->size:I

    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    array-length v2, v2

    if-lt v1, v2, :cond_1

    .line 469
    invoke-static {p0}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 471
    :cond_1
    iget v1, p0, Landroidx/collection/SparseArrayCompat;->size:I

    .line 472
    .local v1, "pos":I
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    array-length v2, v2

    if-lt v1, v2, :cond_2

    .line 473
    add-int/lit8 v2, v1, 0x1

    invoke-static {v2}, Landroidx/collection/internal/ContainerHelpersKt;->idealIntArraySize(I)I

    move-result v2

    .line 474
    .local v2, "n":I
    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    invoke-static {v3, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    const-string v4, "copyOf(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    .line 475
    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    invoke-static {v3, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    .line 477
    .end local v2    # "n":I
    :cond_2
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    aput p1, v2, v1

    .line 478
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object p2, v2, v1

    .line 479
    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    .line 480
    return-void
.end method

.method public static final commonClear(Landroidx/collection/SparseArrayCompat;)V
    .locals 5
    .param p0, "$this$commonClear"    # Landroidx/collection/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 453
    .local v0, "$i$f$commonClear":I
    iget v1, p0, Landroidx/collection/SparseArrayCompat;->size:I

    .line 454
    .local v1, "n":I
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    .line 455
    .local v2, "values":[Ljava/lang/Object;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_0

    .line 456
    const/4 v4, 0x0

    aput-object v4, v2, v3

    .line 455
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 458
    .end local v3    # "i":I
    :cond_0
    const/4 v3, 0x0

    iput v3, p0, Landroidx/collection/SparseArrayCompat;->size:I

    .line 459
    iput-boolean v3, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    .line 460
    return-void
.end method

.method public static final commonContainsKey(Landroidx/collection/SparseArrayCompat;I)Z
    .locals 2
    .param p0, "$this$commonContainsKey"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;I)Z"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 443
    .local v0, "$i$f$commonContainsKey":I
    invoke-virtual {p0, p1}, Landroidx/collection/SparseArrayCompat;->indexOfKey(I)I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static final commonContainsValue(Landroidx/collection/SparseArrayCompat;Ljava/lang/Object;)Z
    .locals 7
    .param p0, "$this$commonContainsValue"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;TE;)Z"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 448
    .local v0, "$i$f$commonContainsValue":I
    move-object v1, p1

    .local v1, "value$iv":Ljava/lang/Object;
    move-object v2, p0

    .local v2, "$this$commonIndexOfValue$iv":Landroidx/collection/SparseArrayCompat;
    const/4 v3, 0x0

    .line 581
    .local v3, "$i$f$commonIndexOfValue":I
    iget-boolean v4, v2, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v4, :cond_0

    .line 582
    invoke-static {v2}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 584
    :cond_0
    const/4 v4, 0x0

    .local v4, "i$iv":I
    iget v5, v2, Landroidx/collection/SparseArrayCompat;->size:I

    :goto_0
    if-ge v4, v5, :cond_2

    .line 585
    iget-object v6, v2, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v6, v6, v4

    if-ne v6, v1, :cond_1

    .line 586
    goto :goto_1

    .line 584
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 589
    .end local v4    # "i$iv":I
    :cond_2
    const/4 v4, -0x1

    .line 448
    .end local v1    # "value$iv":Ljava/lang/Object;
    .end local v2    # "$this$commonIndexOfValue$iv":Landroidx/collection/SparseArrayCompat;
    .end local v3    # "$i$f$commonIndexOfValue":I
    :goto_1
    if-ltz v4, :cond_3

    const/4 v1, 0x1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    return v1
.end method

.method public static final commonGet(Landroidx/collection/SparseArrayCompat;I)Ljava/lang/Object;
    .locals 7
    .param p0, "$this$commonGet"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;I)TE;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    const/4 v0, 0x0

    .local v0, "defaultValue$iv":Ljava/lang/Object;
    move-object v1, p0

    .local v1, "$this$internalGet$iv":Landroidx/collection/SparseArrayCompat;
    move v2, p1

    .local v2, "key$iv":I
    const/4 v3, 0x0

    .line 507
    .local v3, "$i$f$internalGet":I
    iget-object v4, v1, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v5, v1, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v4, v5, v2}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v4

    .line 508
    .local v4, "i$iv":I
    if-ltz v4, :cond_1

    iget-object v5, v1, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v5, v5, v4

    sget-object v6, Landroidx/collection/SparseArrayCompatKt;->DELETED:Ljava/lang/Object;

    if-ne v5, v6, :cond_0

    goto :goto_0

    .line 512
    :cond_0
    iget-object v5, v1, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v5, v5, v4

    goto :goto_1

    .line 509
    :cond_1
    :goto_0
    move-object v5, v0

    .line 508
    :goto_1
    nop

    .line 233
    .end local v0    # "defaultValue$iv":Ljava/lang/Object;
    .end local v1    # "$this$internalGet$iv":Landroidx/collection/SparseArrayCompat;
    .end local v2    # "key$iv":I
    .end local v3    # "$i$f$internalGet":I
    .end local v4    # "i$iv":I
    return-object v5
.end method

.method public static final commonGet(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "$this$commonGet"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .param p2, "defaultValue"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;ITE;)TE;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    move-object v0, p2

    .local v0, "defaultValue$iv":Ljava/lang/Object;
    move v1, p1

    .local v1, "key$iv":I
    move-object v2, p0

    .local v2, "$this$internalGet$iv":Landroidx/collection/SparseArrayCompat;
    const/4 v3, 0x0

    .line 513
    .local v3, "$i$f$internalGet":I
    iget-object v4, v2, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v5, v2, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v4, v5, v1}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v4

    .line 514
    .local v4, "i$iv":I
    if-ltz v4, :cond_1

    iget-object v5, v2, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v5, v5, v4

    sget-object v6, Landroidx/collection/SparseArrayCompatKt;->DELETED:Ljava/lang/Object;

    if-ne v5, v6, :cond_0

    goto :goto_0

    .line 518
    :cond_0
    iget-object v5, v2, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v5, v5, v4

    goto :goto_1

    .line 515
    :cond_1
    :goto_0
    move-object v5, v0

    .line 514
    :goto_1
    nop

    .line 239
    .end local v0    # "defaultValue$iv":Ljava/lang/Object;
    .end local v1    # "key$iv":I
    .end local v2    # "$this$internalGet$iv":Landroidx/collection/SparseArrayCompat;
    .end local v3    # "$i$f$internalGet":I
    .end local v4    # "i$iv":I
    return-object v5
.end method

.method public static final commonIndexOfKey(Landroidx/collection/SparseArrayCompat;I)I
    .locals 3
    .param p0, "$this$commonIndexOfKey"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;I)I"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 422
    .local v0, "$i$f$commonIndexOfKey":I
    iget-boolean v1, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v1, :cond_0

    .line 423
    invoke-static {p0}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 425
    :cond_0
    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v1, v2, p1}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v1

    return v1
.end method

.method public static final commonIndexOfValue(Landroidx/collection/SparseArrayCompat;Ljava/lang/Object;)I
    .locals 4
    .param p0, "$this$commonIndexOfValue"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;TE;)I"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 430
    .local v0, "$i$f$commonIndexOfValue":I
    iget-boolean v1, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v1, :cond_0

    .line 431
    invoke-static {p0}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 433
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    :goto_0
    if-ge v1, v2, :cond_2

    .line 434
    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v3, v3, v1

    if-ne v3, p1, :cond_1

    .line 435
    return v1

    .line 433
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 438
    .end local v1    # "i":I
    :cond_2
    const/4 v1, -0x1

    return v1
.end method

.method public static final commonIsEmpty(Landroidx/collection/SparseArrayCompat;)Z
    .locals 2
    .param p0, "$this$commonIsEmpty"    # Landroidx/collection/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;)Z"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 387
    .local v0, "$i$f$commonIsEmpty":I
    invoke-virtual {p0}, Landroidx/collection/SparseArrayCompat;->size()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static final commonKeyAt(Landroidx/collection/SparseArrayCompat;I)I
    .locals 4
    .param p0, "$this$commonKeyAt"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;I)I"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 391
    .local v0, "$i$f$commonKeyAt":I
    iget-boolean v1, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v1, :cond_0

    .line 392
    invoke-static {p0}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 394
    :cond_0
    iget v1, p0, Landroidx/collection/SparseArrayCompat;->size:I

    if-ge p1, v1, :cond_1

    if-ltz p1, :cond_1

    .line 397
    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    aget v1, v1, p1

    return v1

    .line 395
    :cond_1
    sget-object v1, Landroidx/collection/CollectionPlatformUtils;->INSTANCE:Landroidx/collection/CollectionPlatformUtils;

    .local v1, "this_$iv":Landroidx/collection/CollectionPlatformUtils;
    const/4 v2, 0x0

    .line 579
    .local v2, "$i$f$createIndexOutOfBoundsException$collection":I
    new-instance v3, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v3}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    check-cast v3, Ljava/lang/IndexOutOfBoundsException;

    .end local v1    # "this_$iv":Landroidx/collection/CollectionPlatformUtils;
    .end local v2    # "$i$f$createIndexOutOfBoundsException$collection":I
    throw v3
.end method

.method public static final commonPut(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)V
    .locals 6
    .param p0, "$this$commonPut"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;ITE;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 331
    .local v0, "$i$f$commonPut":I
    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v1, v2, p1}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v1

    .line 332
    .local v1, "i":I
    if-ltz v1, :cond_0

    .line 333
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object p2, v2, v1

    goto/16 :goto_0

    .line 335
    :cond_0
    not-int v1, v1

    .line 336
    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v2, v2, v1

    invoke-static {}, Landroidx/collection/SparseArrayCompatKt;->access$getDELETED$p()Ljava/lang/Object;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 337
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    aput p1, v2, v1

    .line 338
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object p2, v2, v1

    .line 339
    return-void

    .line 341
    :cond_1
    iget-boolean v2, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v2, :cond_2

    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    array-length v3, v3

    if-lt v2, v3, :cond_2

    .line 342
    invoke-static {p0}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 345
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v3, p0, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v2, v3, p1}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v2

    not-int v1, v2

    .line 347
    :cond_2
    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    array-length v3, v3

    if-lt v2, v3, :cond_3

    .line 348
    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Landroidx/collection/internal/ContainerHelpersKt;->idealIntArraySize(I)I

    move-result v2

    .line 349
    .local v2, "n":I
    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    invoke-static {v3, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    const-string v4, "copyOf(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    .line 350
    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    invoke-static {v3, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    .line 352
    .end local v2    # "n":I
    :cond_3
    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    sub-int/2addr v2, v1

    if-eqz v2, :cond_4

    .line 353
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    add-int/lit8 v4, v1, 0x1

    iget v5, p0, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v2, v3, v4, v1, v5}, Lkotlin/collections/ArraysKt;->copyInto([I[IIII)[I

    .line 354
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    add-int/lit8 v4, v1, 0x1

    iget v5, p0, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v2, v3, v4, v1, v5}, Lkotlin/collections/ArraysKt;->copyInto([Ljava/lang/Object;[Ljava/lang/Object;III)[Ljava/lang/Object;

    .line 356
    :cond_4
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    aput p1, v2, v1

    .line 357
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object p2, v2, v1

    .line 358
    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    .line 360
    :goto_0
    return-void
.end method

.method public static final commonPutAll(Landroidx/collection/SparseArrayCompat;Landroidx/collection/SparseArrayCompat;)V
    .locals 12
    .param p0, "$this$commonPutAll"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "other"    # Landroidx/collection/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;",
            "Landroidx/collection/SparseArrayCompat<",
            "+TE;>;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 364
    .local v0, "$i$f$commonPutAll":I
    const/4 v1, 0x0

    .local v1, "i":I
    invoke-virtual {p1}, Landroidx/collection/SparseArrayCompat;->size()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_5

    .line 365
    invoke-virtual {p1, v1}, Landroidx/collection/SparseArrayCompat;->keyAt(I)I

    move-result v3

    .local v3, "key$iv":I
    invoke-virtual {p1, v1}, Landroidx/collection/SparseArrayCompat;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "value$iv":Ljava/lang/Object;
    move-object v5, p0

    .local v5, "$this$commonPut$iv":Landroidx/collection/SparseArrayCompat;
    const/4 v6, 0x0

    .line 519
    .local v6, "$i$f$commonPut":I
    iget-object v7, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v8, v5, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v7, v8, v3}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v7

    .line 520
    .local v7, "i$iv":I
    if-ltz v7, :cond_0

    .line 521
    iget-object v8, v5, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object v4, v8, v7

    goto/16 :goto_1

    .line 523
    :cond_0
    not-int v7, v7

    .line 524
    iget v8, v5, Landroidx/collection/SparseArrayCompat;->size:I

    if-ge v7, v8, :cond_1

    iget-object v8, v5, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v8, v8, v7

    invoke-static {}, Landroidx/collection/SparseArrayCompatKt;->access$getDELETED$p()Ljava/lang/Object;

    move-result-object v9

    if-ne v8, v9, :cond_1

    .line 525
    iget-object v8, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    aput v3, v8, v7

    .line 526
    iget-object v8, v5, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object v4, v8, v7

    .line 527
    goto :goto_2

    .line 529
    :cond_1
    iget-boolean v8, v5, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v8, :cond_2

    iget v8, v5, Landroidx/collection/SparseArrayCompat;->size:I

    iget-object v9, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    array-length v9, v9

    if-lt v8, v9, :cond_2

    .line 530
    invoke-static {v5}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 533
    iget-object v8, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v9, v5, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v8, v9, v3}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v8

    not-int v7, v8

    .line 535
    :cond_2
    iget v8, v5, Landroidx/collection/SparseArrayCompat;->size:I

    iget-object v9, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    array-length v9, v9

    if-lt v8, v9, :cond_3

    .line 536
    iget v8, v5, Landroidx/collection/SparseArrayCompat;->size:I

    add-int/lit8 v8, v8, 0x1

    invoke-static {v8}, Landroidx/collection/internal/ContainerHelpersKt;->idealIntArraySize(I)I

    move-result v8

    .line 537
    .local v8, "n$iv":I
    iget-object v9, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    invoke-static {v9, v8}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v9

    const-string v10, "copyOf(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v9, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    .line 538
    iget-object v9, v5, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    invoke-static {v9, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v9, v5, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    .line 540
    .end local v8    # "n$iv":I
    :cond_3
    iget v8, v5, Landroidx/collection/SparseArrayCompat;->size:I

    sub-int/2addr v8, v7

    if-eqz v8, :cond_4

    .line 541
    iget-object v8, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget-object v9, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    add-int/lit8 v10, v7, 0x1

    iget v11, v5, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v8, v9, v10, v7, v11}, Lkotlin/collections/ArraysKt;->copyInto([I[IIII)[I

    .line 542
    iget-object v8, v5, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    iget-object v9, v5, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    add-int/lit8 v10, v7, 0x1

    iget v11, v5, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v8, v9, v10, v7, v11}, Lkotlin/collections/ArraysKt;->copyInto([Ljava/lang/Object;[Ljava/lang/Object;III)[Ljava/lang/Object;

    .line 544
    :cond_4
    iget-object v8, v5, Landroidx/collection/SparseArrayCompat;->keys:[I

    aput v3, v8, v7

    .line 545
    iget-object v8, v5, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object v4, v8, v7

    .line 546
    iget v8, v5, Landroidx/collection/SparseArrayCompat;->size:I

    add-int/lit8 v8, v8, 0x1

    iput v8, v5, Landroidx/collection/SparseArrayCompat;->size:I

    .line 548
    :goto_1
    nop

    .line 364
    .end local v3    # "key$iv":I
    .end local v4    # "value$iv":Ljava/lang/Object;
    .end local v5    # "$this$commonPut$iv":Landroidx/collection/SparseArrayCompat;
    .end local v6    # "$i$f$commonPut":I
    .end local v7    # "i$iv":I
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 367
    .end local v1    # "i":I
    :cond_5
    return-void
.end method

.method public static final commonPutIfAbsent(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 11
    .param p0, "$this$commonPutIfAbsent"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;ITE;)TE;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 371
    .local v0, "$i$f$commonPutIfAbsent":I
    invoke-static {p0, p1}, Landroidx/collection/SparseArrayCompatKt;->commonGet(Landroidx/collection/SparseArrayCompat;I)Ljava/lang/Object;

    move-result-object v1

    .line 372
    .local v1, "mapValue":Ljava/lang/Object;
    if-nez v1, :cond_5

    .line 373
    move-object v2, p2

    .local v2, "value$iv":Ljava/lang/Object;
    move v3, p1

    .local v3, "key$iv":I
    move-object v4, p0

    .local v4, "$this$commonPut$iv":Landroidx/collection/SparseArrayCompat;
    const/4 v5, 0x0

    .line 549
    .local v5, "$i$f$commonPut":I
    iget-object v6, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v7, v4, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v6, v7, v3}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v6

    .line 550
    .local v6, "i$iv":I
    if-ltz v6, :cond_0

    .line 551
    iget-object v7, v4, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object v2, v7, v6

    goto/16 :goto_0

    .line 553
    :cond_0
    not-int v6, v6

    .line 554
    iget v7, v4, Landroidx/collection/SparseArrayCompat;->size:I

    if-ge v6, v7, :cond_1

    iget-object v7, v4, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v7, v7, v6

    invoke-static {}, Landroidx/collection/SparseArrayCompatKt;->access$getDELETED$p()Ljava/lang/Object;

    move-result-object v8

    if-ne v7, v8, :cond_1

    .line 555
    iget-object v7, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    aput v3, v7, v6

    .line 556
    iget-object v7, v4, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object v2, v7, v6

    .line 557
    goto :goto_1

    .line 559
    :cond_1
    iget-boolean v7, v4, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v7, :cond_2

    iget v7, v4, Landroidx/collection/SparseArrayCompat;->size:I

    iget-object v8, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    array-length v8, v8

    if-lt v7, v8, :cond_2

    .line 560
    invoke-static {v4}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 563
    iget-object v7, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v8, v4, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v7, v8, v3}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v7

    not-int v6, v7

    .line 565
    :cond_2
    iget v7, v4, Landroidx/collection/SparseArrayCompat;->size:I

    iget-object v8, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    array-length v8, v8

    if-lt v7, v8, :cond_3

    .line 566
    iget v7, v4, Landroidx/collection/SparseArrayCompat;->size:I

    add-int/lit8 v7, v7, 0x1

    invoke-static {v7}, Landroidx/collection/internal/ContainerHelpersKt;->idealIntArraySize(I)I

    move-result v7

    .line 567
    .local v7, "n$iv":I
    iget-object v8, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    invoke-static {v8, v7}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v8

    const-string v9, "copyOf(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v8, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    .line 568
    iget-object v8, v4, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    invoke-static {v8, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v8, v4, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    .line 570
    .end local v7    # "n$iv":I
    :cond_3
    iget v7, v4, Landroidx/collection/SparseArrayCompat;->size:I

    sub-int/2addr v7, v6

    if-eqz v7, :cond_4

    .line 571
    iget-object v7, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget-object v8, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    add-int/lit8 v9, v6, 0x1

    iget v10, v4, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v7, v8, v9, v6, v10}, Lkotlin/collections/ArraysKt;->copyInto([I[IIII)[I

    .line 572
    iget-object v7, v4, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    iget-object v8, v4, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    add-int/lit8 v9, v6, 0x1

    iget v10, v4, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v7, v8, v9, v6, v10}, Lkotlin/collections/ArraysKt;->copyInto([Ljava/lang/Object;[Ljava/lang/Object;III)[Ljava/lang/Object;

    .line 574
    :cond_4
    iget-object v7, v4, Landroidx/collection/SparseArrayCompat;->keys:[I

    aput v3, v7, v6

    .line 575
    iget-object v7, v4, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object v2, v7, v6

    .line 576
    iget v7, v4, Landroidx/collection/SparseArrayCompat;->size:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v4, Landroidx/collection/SparseArrayCompat;->size:I

    .line 578
    :goto_0
    nop

    .line 375
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "key$iv":I
    .end local v4    # "$this$commonPut$iv":Landroidx/collection/SparseArrayCompat;
    .end local v5    # "$i$f$commonPut":I
    .end local v6    # "i$iv":I
    :cond_5
    :goto_1
    return-object v1
.end method

.method public static final commonRemove(Landroidx/collection/SparseArrayCompat;I)V
    .locals 3
    .param p0, "$this$commonRemove"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;I)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    iget-object v0, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v1, p0, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v0, v1, p1}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v0

    .line 245
    .local v0, "i":I
    if-ltz v0, :cond_0

    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v1, v1, v0

    sget-object v2, Landroidx/collection/SparseArrayCompatKt;->DELETED:Ljava/lang/Object;

    if-eq v1, v2, :cond_0

    .line 246
    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    sget-object v2, Landroidx/collection/SparseArrayCompatKt;->DELETED:Ljava/lang/Object;

    aput-object v2, v1, v0

    .line 247
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    .line 249
    :cond_0
    return-void
.end method

.method public static final commonRemove(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)Z
    .locals 4
    .param p0, "$this$commonRemove"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;I",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 254
    .local v0, "$i$f$commonRemove":I
    invoke-virtual {p0, p1}, Landroidx/collection/SparseArrayCompat;->indexOfKey(I)I

    move-result v1

    .line 255
    .local v1, "index":I
    if-ltz v1, :cond_0

    .line 256
    invoke-virtual {p0, v1}, Landroidx/collection/SparseArrayCompat;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    .line 257
    .local v2, "mapValue":Ljava/lang/Object;
    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 258
    invoke-virtual {p0, v1}, Landroidx/collection/SparseArrayCompat;->removeAt(I)V

    .line 259
    const/4 v3, 0x1

    return v3

    .line 262
    .end local v2    # "mapValue":Ljava/lang/Object;
    :cond_0
    const/4 v2, 0x0

    return v2
.end method

.method public static final commonRemoveAt(Landroidx/collection/SparseArrayCompat;I)V
    .locals 3
    .param p0, "$this$commonRemoveAt"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;I)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 267
    .local v0, "$i$f$commonRemoveAt":I
    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v1, v1, p1

    invoke-static {}, Landroidx/collection/SparseArrayCompatKt;->access$getDELETED$p()Ljava/lang/Object;

    move-result-object v2

    if-eq v1, v2, :cond_0

    .line 268
    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    invoke-static {}, Landroidx/collection/SparseArrayCompatKt;->access$getDELETED$p()Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v1, p1

    .line 269
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    .line 271
    :cond_0
    return-void
.end method

.method public static final commonRemoveAtRange(Landroidx/collection/SparseArrayCompat;II)V
    .locals 3
    .param p0, "$this$commonRemoveAtRange"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "index"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;II)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 275
    .local v0, "$i$f$commonRemoveAtRange":I
    add-int v1, p1, p2

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 276
    .local v1, "end":I
    move v2, p1

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_0

    .line 277
    invoke-virtual {p0, v2}, Landroidx/collection/SparseArrayCompat;->removeAt(I)V

    .line 276
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 279
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method public static final commonReplace(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "$this$commonReplace"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;ITE;)TE;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 283
    .local v0, "$i$f$commonReplace":I
    invoke-virtual {p0, p1}, Landroidx/collection/SparseArrayCompat;->indexOfKey(I)I

    move-result v1

    .line 284
    .local v1, "index":I
    if-ltz v1, :cond_0

    .line 285
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v2, v2, v1

    .line 286
    .local v2, "oldValue":Ljava/lang/Object;
    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object p2, v3, v1

    .line 287
    return-object v2

    .line 289
    .end local v2    # "oldValue":Ljava/lang/Object;
    :cond_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public static final commonReplace(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;Ljava/lang/Object;)Z
    .locals 4
    .param p0, "$this$commonReplace"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .param p2, "oldValue"    # Ljava/lang/Object;
    .param p3, "newValue"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;ITE;TE;)Z"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 298
    .local v0, "$i$f$commonReplace":I
    invoke-virtual {p0, p1}, Landroidx/collection/SparseArrayCompat;->indexOfKey(I)I

    move-result v1

    .line 299
    .local v1, "index":I
    if-ltz v1, :cond_0

    .line 300
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v2, v2, v1

    .line 301
    .local v2, "mapValue":Ljava/lang/Object;
    invoke-static {v2, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 302
    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object p3, v3, v1

    .line 303
    const/4 v3, 0x1

    return v3

    .line 306
    .end local v2    # "mapValue":Ljava/lang/Object;
    :cond_0
    const/4 v2, 0x0

    return v2
.end method

.method public static final commonSetValueAt(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)V
    .locals 2
    .param p0, "$this$commonSetValueAt"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "index"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;ITE;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 414
    .local v0, "$i$f$commonSetValueAt":I
    iget-boolean v1, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v1, :cond_0

    .line 415
    invoke-static {p0}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 417
    :cond_0
    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aput-object p2, v1, p1

    .line 418
    return-void
.end method

.method public static final commonSize(Landroidx/collection/SparseArrayCompat;)I
    .locals 2
    .param p0, "$this$commonSize"    # Landroidx/collection/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;)I"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 380
    .local v0, "$i$f$commonSize":I
    iget-boolean v1, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v1, :cond_0

    .line 381
    invoke-static {p0}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 383
    :cond_0
    iget v1, p0, Landroidx/collection/SparseArrayCompat;->size:I

    return v1
.end method

.method public static final commonToString(Landroidx/collection/SparseArrayCompat;)Ljava/lang/String;
    .locals 7
    .param p0, "$this$commonToString"    # Landroidx/collection/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 484
    .local v0, "$i$f$commonToString":I
    invoke-virtual {p0}, Landroidx/collection/SparseArrayCompat;->size()I

    move-result v1

    if-gtz v1, :cond_0

    .line 485
    const-string v1, "{}"

    return-object v1

    .line 487
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    mul-int/lit8 v2, v2, 0x1c

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 488
    .local v1, "buffer":Ljava/lang/StringBuilder;
    const/16 v2, 0x7b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 489
    const/4 v2, 0x0

    .local v2, "i":I
    iget v3, p0, Landroidx/collection/SparseArrayCompat;->size:I

    :goto_0
    if-ge v2, v3, :cond_3

    .line 490
    if-lez v2, :cond_1

    .line 491
    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 493
    :cond_1
    invoke-virtual {p0, v2}, Landroidx/collection/SparseArrayCompat;->keyAt(I)I

    move-result v4

    .line 494
    .local v4, "key":I
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 495
    const/16 v5, 0x3d

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 496
    invoke-virtual {p0, v2}, Landroidx/collection/SparseArrayCompat;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    .line 497
    .local v5, "value":Ljava/lang/Object;
    if-eq v5, p0, :cond_2

    .line 498
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 500
    :cond_2
    const-string v6, "(this Map)"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    :goto_1
    nop

    .end local v4    # "key":I
    .end local v5    # "value":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 503
    .end local v2    # "i":I
    :cond_3
    const/16 v2, 0x7d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 504
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v2
.end method

.method public static final commonValueAt(Landroidx/collection/SparseArrayCompat;I)Ljava/lang/Object;
    .locals 4
    .param p0, "$this$commonValueAt"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;I)TE;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 402
    .local v0, "$i$f$commonValueAt":I
    iget-boolean v1, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    if-eqz v1, :cond_0

    .line 403
    invoke-static {p0}, Landroidx/collection/SparseArrayCompatKt;->access$gc(Landroidx/collection/SparseArrayCompat;)V

    .line 405
    :cond_0
    iget v1, p0, Landroidx/collection/SparseArrayCompat;->size:I

    if-ge p1, v1, :cond_1

    if-ltz p1, :cond_1

    .line 409
    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v1, v1, p1

    return-object v1

    .line 406
    :cond_1
    sget-object v1, Landroidx/collection/CollectionPlatformUtils;->INSTANCE:Landroidx/collection/CollectionPlatformUtils;

    .local v1, "this_$iv":Landroidx/collection/CollectionPlatformUtils;
    const/4 v2, 0x0

    .line 580
    .local v2, "$i$f$createIndexOutOfBoundsException$collection":I
    new-instance v3, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v3}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    check-cast v3, Ljava/lang/IndexOutOfBoundsException;

    .end local v1    # "this_$iv":Landroidx/collection/CollectionPlatformUtils;
    .end local v2    # "$i$f$createIndexOutOfBoundsException$collection":I
    throw v3
.end method

.method private static final gc(Landroidx/collection/SparseArrayCompat;)V
    .locals 7
    .param p0, "$this$gc"    # Landroidx/collection/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;)V"
        }
    .end annotation

    .line 310
    iget v0, p0, Landroidx/collection/SparseArrayCompat;->size:I

    .line 311
    .local v0, "n":I
    const/4 v1, 0x0

    .line 312
    .local v1, "o":I
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    .line 313
    .local v2, "keys":[I
    iget-object v3, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    .line 314
    .local v3, "values":[Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v0, :cond_2

    .line 315
    aget-object v5, v3, v4

    .line 316
    .local v5, "value":Ljava/lang/Object;
    sget-object v6, Landroidx/collection/SparseArrayCompatKt;->DELETED:Ljava/lang/Object;

    if-eq v5, v6, :cond_1

    .line 317
    if-eq v4, v1, :cond_0

    .line 318
    aget v6, v2, v4

    aput v6, v2, v1

    .line 319
    aput-object v5, v3, v1

    .line 320
    const/4 v6, 0x0

    aput-object v6, v3, v4

    .line 322
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 314
    .end local v5    # "value":Ljava/lang/Object;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 325
    .end local v4    # "i":I
    :cond_2
    const/4 v4, 0x0

    iput-boolean v4, p0, Landroidx/collection/SparseArrayCompat;->garbage:Z

    .line 326
    iput v1, p0, Landroidx/collection/SparseArrayCompat;->size:I

    .line 327
    return-void
.end method

.method private static final internalGet(Landroidx/collection/SparseArrayCompat;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "$this$internalGet"    # Landroidx/collection/SparseArrayCompat;
    .param p1, "key"    # I
    .param p2, "defaultValue"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            "T::TE;>(",
            "Landroidx/collection/SparseArrayCompat<",
            "TE;>;ITT;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 221
    .local v0, "$i$f$internalGet":I
    iget-object v1, p0, Landroidx/collection/SparseArrayCompat;->keys:[I

    iget v2, p0, Landroidx/collection/SparseArrayCompat;->size:I

    invoke-static {v1, v2, p1}, Landroidx/collection/internal/ContainerHelpersKt;->binarySearch([III)I

    move-result v1

    .line 222
    .local v1, "i":I
    if-ltz v1, :cond_1

    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v2, v2, v1

    sget-object v3, Landroidx/collection/SparseArrayCompatKt;->DELETED:Ljava/lang/Object;

    if-ne v2, v3, :cond_0

    goto :goto_0

    .line 226
    :cond_0
    iget-object v2, p0, Landroidx/collection/SparseArrayCompat;->values:[Ljava/lang/Object;

    aget-object v2, v2, v1

    goto :goto_1

    .line 223
    :cond_1
    :goto_0
    move-object v2, p2

    .line 222
    :goto_1
    return-object v2
.end method
