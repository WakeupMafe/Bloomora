.class public final Lcom/capacitorjs/plugins/localnotifications/SoundResolver;
.super Ljava/lang/Object;
.source "SoundResolver.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoundResolver.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoundResolver.kt\ncom/capacitorjs/plugins/localnotifications/SoundResolver\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,94:1\n1310#2,2:95\n1310#2,2:97\n1#3:99\n*S KotlinDebug\n*F\n+ 1 SoundResolver.kt\ncom/capacitorjs/plugins/localnotifications/SoundResolver\n*L\n59#1:95,2\n66#1:97,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001a\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0005J\u000e\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u0005J\u001a\u0010\u0010\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0008X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\t\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/SoundResolver;",
        "",
        "<init>",
        "()V",
        "AUTHORITY_SUFFIX",
        "",
        "COPY_DIR",
        "ASSET_FOLDERS",
        "",
        "[Ljava/lang/String;",
        "resolveUri",
        "Landroid/net/Uri;",
        "context",
        "Landroid/content/Context;",
        "sound",
        "baseName",
        "resolveFromAssets",
        "capacitor-local-notifications"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final ASSET_FOLDERS:[Ljava/lang/String;

.field private static final AUTHORITY_SUFFIX:Ljava/lang/String; = ".localnotifications.fileprovider"

.field private static final COPY_DIR:Ljava/lang/String; = "ln_sounds"

.field public static final INSTANCE:Lcom/capacitorjs/plugins/localnotifications/SoundResolver;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;

    invoke-direct {v0}, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;-><init>()V

    sput-object v0, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->INSTANCE:Lcom/capacitorjs/plugins/localnotifications/SoundResolver;

    .line 27
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "public"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "www"

    aput-object v2, v0, v1

    sput-object v0, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->ASSET_FOLDERS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final resolveFromAssets(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;
    .locals 28
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "sound"    # Ljava/lang/String;

    .line 50
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v0, v2

    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, "/"

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v0, v4, v5, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    const-string v4, "substring(...)"

    const/4 v8, 0x1

    if-eqz v0, :cond_0

    move-object v9, v2

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v13, 0x6

    const/4 v14, 0x0

    const/16 v10, 0x2f

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    add-int/2addr v0, v8

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    move-object v9, v0

    .line 51
    .local v9, "fileName":Ljava/lang/String;
    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    const/4 v14, 0x6

    const/4 v15, 0x0

    const/16 v11, 0x2e

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v10

    .line 52
    .local v10, "dot":I
    if-ltz v10, :cond_1

    invoke-virtual {v9, v5, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    move-object v0, v9

    :goto_1
    move-object v11, v0

    .line 53
    .local v11, "base":Ljava/lang/String;
    if-ltz v10, :cond_2

    add-int/lit8 v0, v10, 0x1

    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const-string v0, ""

    :goto_2
    move-object v12, v0

    .line 54
    .local v12, "ext":Ljava/lang/String;
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v13

    .line 56
    .local v13, "assets":Landroid/content/res/AssetManager;
    const/4 v14, 0x0

    .line 57
    .local v14, "resolvedPath":Ljava/lang/String;
    sget-object v15, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->ASSET_FOLDERS:[Ljava/lang/String;

    array-length v5, v15

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v5, :cond_c

    move-object/from16 v18, v7

    aget-object v7, v15, v6

    .line 58
    .local v7, "folder":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v13, v7}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    move-object/from16 v0, v18

    :goto_4
    if-nez v0, :cond_3

    move/from16 v22, v5

    move/from16 v23, v6

    goto/16 :goto_a

    .line 59
    .local v0, "files":[Ljava/lang/String;
    :cond_3
    move-object/from16 v19, v0

    .local v19, "$this$firstOrNull$iv":[Ljava/lang/Object;
    const/16 v20, 0x0

    .line 95
    .local v20, "$i$f$firstOrNull":I
    move-object/from16 v8, v19

    .end local v0    # "files":[Ljava/lang/String;
    .local v8, "$this$firstOrNull$iv":[Ljava/lang/Object;
    .local v19, "files":[Ljava/lang/String;
    array-length v0, v8

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v0, :cond_5

    aget-object v22, v8, v2

    .local v22, "element$iv":Ljava/lang/Object;
    move-object/from16 v23, v22

    .local v23, "it":Ljava/lang/String;
    const/16 v24, 0x0

    .line 59
    .local v24, "$i$a$-firstOrNull-SoundResolver$resolveFromAssets$exact$1":I
    move/from16 v25, v0

    move-object/from16 v0, v23

    move/from16 v23, v2

    const/4 v2, 0x1

    .end local v23    # "it":Ljava/lang/String;
    .local v0, "it":Ljava/lang/String;
    invoke-static {v0, v9, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    .line 95
    .end local v0    # "it":Ljava/lang/String;
    .end local v24    # "$i$a$-firstOrNull-SoundResolver$resolveFromAssets$exact$1":I
    if-eqz v0, :cond_4

    goto :goto_6

    .end local v22    # "element$iv":Ljava/lang/Object;
    :cond_4
    add-int/lit8 v2, v23, 0x1

    move/from16 v0, v25

    goto :goto_5

    .line 96
    :cond_5
    move-object/from16 v22, v18

    .line 59
    .end local v8    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    .end local v20    # "$i$f$firstOrNull":I
    :goto_6
    move-object/from16 v0, v22

    .line 60
    .local v0, "exact":Ljava/lang/String;
    if-eqz v0, :cond_6

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 62
    goto/16 :goto_b

    .line 64
    :cond_6
    move-object v2, v12

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_7

    const/4 v2, 0x1

    goto :goto_7

    :cond_7
    const/4 v2, 0x0

    :goto_7
    if-eqz v2, :cond_a

    .line 65
    new-instance v2, Lkotlin/text/Regex;

    sget-object v8, Lkotlin/text/Regex;->Companion:Lkotlin/text/Regex$Companion;

    invoke-virtual {v8, v11}, Lkotlin/text/Regex$Companion;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v20, v0

    .end local v0    # "exact":Ljava/lang/String;
    .local v20, "exact":Ljava/lang/String;
    sget-object v0, Lkotlin/text/Regex;->Companion:Lkotlin/text/Regex$Companion;

    invoke-virtual {v0, v12}, Lkotlin/text/Regex$Companion;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move/from16 v22, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v23, v6

    const-string v6, "^"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "__.+\\."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "$"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v5, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v2, v0, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 66
    .local v2, "regex":Lkotlin/text/Regex;
    move-object/from16 v0, v19

    .local v0, "$this$firstOrNull$iv":[Ljava/lang/Object;
    const/4 v5, 0x0

    .line 97
    .local v5, "$i$f$firstOrNull":I
    array-length v6, v0

    const/4 v8, 0x0

    :goto_8
    if-ge v8, v6, :cond_9

    aget-object v24, v0, v8

    .local v24, "element$iv":Ljava/lang/Object;
    move-object/from16 v25, v24

    .local v25, "it":Ljava/lang/String;
    const/16 v26, 0x0

    .line 66
    .local v26, "$i$a$-firstOrNull-SoundResolver$resolveFromAssets$match$1":I
    invoke-static/range {v25 .. v25}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v27, v0

    .end local v0    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    .local v27, "$this$firstOrNull$iv":[Ljava/lang/Object;
    move-object/from16 v0, v25

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 97
    .end local v25    # "it":Ljava/lang/String;
    .end local v26    # "$i$a$-firstOrNull-SoundResolver$resolveFromAssets$match$1":I
    if-eqz v0, :cond_8

    goto :goto_9

    .end local v24    # "element$iv":Ljava/lang/Object;
    :cond_8
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, v27

    goto :goto_8

    .line 98
    .end local v27    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    .restart local v0    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    :cond_9
    move-object/from16 v27, v0

    .end local v0    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    .restart local v27    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    move-object/from16 v24, v18

    .line 66
    .end local v5    # "$i$f$firstOrNull":I
    .end local v27    # "$this$firstOrNull$iv":[Ljava/lang/Object;
    :goto_9
    move-object/from16 v0, v24

    .line 67
    .local v0, "match":Ljava/lang/String;
    if-eqz v0, :cond_b

    .line 68
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 69
    goto :goto_b

    .line 64
    .end local v2    # "regex":Lkotlin/text/Regex;
    .end local v20    # "exact":Ljava/lang/String;
    .local v0, "exact":Ljava/lang/String;
    :cond_a
    move-object/from16 v20, v0

    move/from16 v22, v5

    move/from16 v23, v6

    .line 57
    .end local v0    # "exact":Ljava/lang/String;
    .end local v7    # "folder":Ljava/lang/String;
    .end local v19    # "files":[Ljava/lang/String;
    :cond_b
    :goto_a
    add-int/lit8 v6, v23, 0x1

    move-object/from16 v2, p2

    move-object/from16 v7, v18

    move/from16 v5, v22

    const/4 v8, 0x1

    goto/16 :goto_3

    :cond_c
    move-object/from16 v18, v7

    .line 74
    :goto_b
    if-nez v14, :cond_d

    return-object v18

    :cond_d
    move-object v2, v14

    .line 75
    .local v2, "assetPath":Ljava/lang/String;
    move-object/from16 v22, v2

    check-cast v22, Ljava/lang/CharSequence;

    const/16 v26, 0x6

    const/16 v27, 0x0

    const/16 v23, 0x2f

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v22 .. v27}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    const/16 v21, 0x1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v0

    .line 76
    .local v3, "outName":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    move-object/from16 v4, v18

    invoke-virtual {v1, v4}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_e

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    :cond_e
    const-string v4, "ln_sounds"

    invoke-direct {v0, v5, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v0

    .line 77
    .local v4, "dir":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 78
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v0

    .line 79
    .local v5, "outFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_f

    .line 80
    nop

    .line 81
    :try_start_1
    invoke-virtual {v13, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    :try_start_2
    move-object v0, v6

    check-cast v0, Ljava/io/InputStream;

    move-object v7, v0

    .line 99
    .local v7, "input":Ljava/io/InputStream;
    const/4 v8, 0x0

    .local v8, "$i$a$-use-SoundResolver$resolveFromAssets$1":I
    new-instance v0, Ljava/io/FileOutputStream;

    .line 81
    invoke-direct {v0, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v15, v0

    check-cast v15, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    move-object v0, v15

    check-cast v0, Ljava/io/FileOutputStream;

    .line 99
    .local v0, "it":Ljava/io/FileOutputStream;
    const/16 v19, 0x0

    .line 81
    .local v19, "$i$a$-use-SoundResolver$resolveFromAssets$1$1":I
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v20, v0

    .end local v0    # "it":Ljava/io/FileOutputStream;
    .local v20, "it":Ljava/io/FileOutputStream;
    move-object/from16 v0, v20

    check-cast v0, Ljava/io/OutputStream;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v21, v2

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    .end local v2    # "assetPath":Ljava/lang/String;
    .end local v3    # "outName":Ljava/lang/String;
    .end local v4    # "dir":Ljava/io/File;
    .local v16, "outName":Ljava/lang/String;
    .local v17, "dir":Ljava/io/File;
    .local v21, "assetPath":Ljava/lang/String;
    :try_start_4
    invoke-static {v7, v0, v2, v3, v4}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .end local v19    # "$i$a$-use-SoundResolver$resolveFromAssets$1$1":I
    .end local v20    # "it":Ljava/io/FileOutputStream;
    :try_start_5
    invoke-static {v15, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .end local v7    # "input":Ljava/io/InputStream;
    .end local v8    # "$i$a$-use-SoundResolver$resolveFromAssets$1":I
    :try_start_6
    invoke-static {v6, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    const/16 v18, 0x0

    goto :goto_f

    .restart local v7    # "input":Ljava/io/InputStream;
    .restart local v8    # "$i$a$-use-SoundResolver$resolveFromAssets$1":I
    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_c

    .end local v16    # "outName":Ljava/lang/String;
    .end local v17    # "dir":Ljava/io/File;
    .end local v21    # "assetPath":Ljava/lang/String;
    .restart local v2    # "assetPath":Ljava/lang/String;
    .restart local v3    # "outName":Ljava/lang/String;
    .restart local v4    # "dir":Ljava/io/File;
    :catchall_1
    move-exception v0

    move-object/from16 v21, v2

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-object v2, v0

    .end local v2    # "assetPath":Ljava/lang/String;
    .end local v3    # "outName":Ljava/lang/String;
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "outFile":Ljava/io/File;
    .end local v7    # "input":Ljava/io/InputStream;
    .end local v8    # "$i$a$-use-SoundResolver$resolveFromAssets$1":I
    .end local v9    # "fileName":Ljava/lang/String;
    .end local v10    # "dot":I
    .end local v11    # "base":Ljava/lang/String;
    .end local v12    # "ext":Ljava/lang/String;
    .end local v13    # "assets":Landroid/content/res/AssetManager;
    .end local v14    # "resolvedPath":Ljava/lang/String;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "sound":Ljava/lang/String;
    :goto_c
    :try_start_7
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .restart local v5    # "outFile":Ljava/io/File;
    .restart local v7    # "input":Ljava/io/InputStream;
    .restart local v8    # "$i$a$-use-SoundResolver$resolveFromAssets$1":I
    .restart local v9    # "fileName":Ljava/lang/String;
    .restart local v10    # "dot":I
    .restart local v11    # "base":Ljava/lang/String;
    .restart local v12    # "ext":Ljava/lang/String;
    .restart local v13    # "assets":Landroid/content/res/AssetManager;
    .restart local v14    # "resolvedPath":Ljava/lang/String;
    .restart local v16    # "outName":Ljava/lang/String;
    .restart local v17    # "dir":Ljava/io/File;
    .restart local v21    # "assetPath":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "sound":Ljava/lang/String;
    :catchall_2
    move-exception v0

    :try_start_8
    invoke-static {v15, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v5    # "outFile":Ljava/io/File;
    .end local v9    # "fileName":Ljava/lang/String;
    .end local v10    # "dot":I
    .end local v11    # "base":Ljava/lang/String;
    .end local v12    # "ext":Ljava/lang/String;
    .end local v13    # "assets":Landroid/content/res/AssetManager;
    .end local v14    # "resolvedPath":Ljava/lang/String;
    .end local v16    # "outName":Ljava/lang/String;
    .end local v17    # "dir":Ljava/io/File;
    .end local v21    # "assetPath":Ljava/lang/String;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "sound":Ljava/lang/String;
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .end local v7    # "input":Ljava/io/InputStream;
    .end local v8    # "$i$a$-use-SoundResolver$resolveFromAssets$1":I
    .restart local v5    # "outFile":Ljava/io/File;
    .restart local v9    # "fileName":Ljava/lang/String;
    .restart local v10    # "dot":I
    .restart local v11    # "base":Ljava/lang/String;
    .restart local v12    # "ext":Ljava/lang/String;
    .restart local v13    # "assets":Landroid/content/res/AssetManager;
    .restart local v14    # "resolvedPath":Ljava/lang/String;
    .restart local v16    # "outName":Ljava/lang/String;
    .restart local v17    # "dir":Ljava/io/File;
    .restart local v21    # "assetPath":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "sound":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v2, v0

    goto :goto_d

    .end local v16    # "outName":Ljava/lang/String;
    .end local v17    # "dir":Ljava/io/File;
    .end local v21    # "assetPath":Ljava/lang/String;
    .restart local v2    # "assetPath":Ljava/lang/String;
    .restart local v3    # "outName":Ljava/lang/String;
    .restart local v4    # "dir":Ljava/io/File;
    :catchall_4
    move-exception v0

    move-object/from16 v21, v2

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-object v2, v0

    .end local v2    # "assetPath":Ljava/lang/String;
    .end local v3    # "outName":Ljava/lang/String;
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "outFile":Ljava/io/File;
    .end local v9    # "fileName":Ljava/lang/String;
    .end local v10    # "dot":I
    .end local v11    # "base":Ljava/lang/String;
    .end local v12    # "ext":Ljava/lang/String;
    .end local v13    # "assets":Landroid/content/res/AssetManager;
    .end local v14    # "resolvedPath":Ljava/lang/String;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "sound":Ljava/lang/String;
    :goto_d
    :try_start_9
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .restart local v5    # "outFile":Ljava/io/File;
    .restart local v9    # "fileName":Ljava/lang/String;
    .restart local v10    # "dot":I
    .restart local v11    # "base":Ljava/lang/String;
    .restart local v12    # "ext":Ljava/lang/String;
    .restart local v13    # "assets":Landroid/content/res/AssetManager;
    .restart local v14    # "resolvedPath":Ljava/lang/String;
    .restart local v16    # "outName":Ljava/lang/String;
    .restart local v17    # "dir":Ljava/io/File;
    .restart local v21    # "assetPath":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "sound":Ljava/lang/String;
    :catchall_5
    move-exception v0

    :try_start_a
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v5    # "outFile":Ljava/io/File;
    .end local v9    # "fileName":Ljava/lang/String;
    .end local v10    # "dot":I
    .end local v11    # "base":Ljava/lang/String;
    .end local v12    # "ext":Ljava/lang/String;
    .end local v13    # "assets":Landroid/content/res/AssetManager;
    .end local v14    # "resolvedPath":Ljava/lang/String;
    .end local v16    # "outName":Ljava/lang/String;
    .end local v17    # "dir":Ljava/io/File;
    .end local v21    # "assetPath":Ljava/lang/String;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "sound":Ljava/lang/String;
    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    .line 82
    .restart local v5    # "outFile":Ljava/io/File;
    .restart local v9    # "fileName":Ljava/lang/String;
    .restart local v10    # "dot":I
    .restart local v11    # "base":Ljava/lang/String;
    .restart local v12    # "ext":Ljava/lang/String;
    .restart local v13    # "assets":Landroid/content/res/AssetManager;
    .restart local v14    # "resolvedPath":Ljava/lang/String;
    .restart local v16    # "outName":Ljava/lang/String;
    .restart local v17    # "dir":Ljava/io/File;
    .restart local v21    # "assetPath":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "sound":Ljava/lang/String;
    :catch_1
    move-exception v0

    goto :goto_e

    .end local v16    # "outName":Ljava/lang/String;
    .end local v17    # "dir":Ljava/io/File;
    .end local v21    # "assetPath":Ljava/lang/String;
    .restart local v2    # "assetPath":Ljava/lang/String;
    .restart local v3    # "outName":Ljava/lang/String;
    .restart local v4    # "dir":Ljava/io/File;
    :catch_2
    move-exception v0

    move-object/from16 v21, v2

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    .line 83
    .end local v2    # "assetPath":Ljava/lang/String;
    .end local v3    # "outName":Ljava/lang/String;
    .end local v4    # "dir":Ljava/io/File;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v16    # "outName":Ljava/lang/String;
    .restart local v17    # "dir":Ljava/io/File;
    .restart local v21    # "assetPath":Ljava/lang/String;
    :goto_e
    const/16 v18, 0x0

    return-object v18

    .line 79
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v16    # "outName":Ljava/lang/String;
    .end local v17    # "dir":Ljava/io/File;
    .end local v21    # "assetPath":Ljava/lang/String;
    .restart local v2    # "assetPath":Ljava/lang/String;
    .restart local v3    # "outName":Ljava/lang/String;
    .restart local v4    # "dir":Ljava/io/File;
    :cond_f
    move-object/from16 v21, v2

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    const/16 v18, 0x0

    .line 87
    .end local v2    # "assetPath":Ljava/lang/String;
    .end local v3    # "outName":Ljava/lang/String;
    .end local v4    # "dir":Ljava/io/File;
    .restart local v16    # "outName":Ljava/lang/String;
    .restart local v17    # "dir":Ljava/io/File;
    .restart local v21    # "assetPath":Ljava/lang/String;
    :goto_f
    nop

    .line 88
    :try_start_b
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".localnotifications.fileprovider"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v5}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v7
    :try_end_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_b} :catch_3

    goto :goto_10

    .line 89
    :catch_3
    move-exception v0

    .line 90
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    move-object/from16 v7, v18

    .line 87
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :goto_10
    return-object v7
.end method


# virtual methods
.method public final baseName(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "sound"    # Ljava/lang/String;

    const-string v0, "sound"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    move-object v0, p1

    .line 44
    .local v0, "name":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "/"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    const-string v2, "substring(...)"

    if-eqz v1, :cond_0

    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v10, 0x6

    const/4 v11, 0x0

    const/16 v7, 0x2f

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v1

    .line 45
    :cond_0
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v6, "."

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v1, v6, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/16 v5, 0x2e

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v1

    .line 46
    :cond_1
    return-object v0
.end method

.method public final resolveUri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "sound"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    const/4 v0, 0x0

    return-object v0

    .line 32
    :cond_2
    invoke-virtual {p0, p2}, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 33
    .local v0, "base":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "raw"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 34
    .local v1, "resId":I
    if-eqz v1, :cond_3

    .line 35
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "android.resource://"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/raw/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    return-object v2

    .line 38
    :cond_3
    invoke-direct {p0, p1, p2}, Lcom/capacitorjs/plugins/localnotifications/SoundResolver;->resolveFromAssets(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    return-object v2
.end method
