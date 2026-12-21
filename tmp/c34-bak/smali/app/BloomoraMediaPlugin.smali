.class public Lco/bloomora/app/BloomoraMediaPlugin;
.super Lcom/getcapacitor/Plugin;
.source "BloomoraMediaPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "BloomoraMedia"
.end annotation


# static fields
.field private static final ALBUM:Ljava/lang/String; = "Bloomora"


# direct methods
.method public static synthetic $r8$lambda$y4CdRrm2CxXFfOVEPgVl6AOnoUA(Lco/bloomora/app/BloomoraMediaPlugin;)V
    .locals 0

    invoke-direct {p0}, Lco/bloomora/app/BloomoraMediaPlugin;->lambda$saveImage$0()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method private static decode(Ljava/lang/String;)[B
    .locals 3
    .param p0, "base64"    # Ljava/lang/String;

    .line 31
    move-object v0, p0

    .line 32
    .local v0, "data":Ljava/lang/String;
    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 33
    .local v1, "comma":I
    const-string v2, "data:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-ltz v1, :cond_0

    .line 34
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 36
    :cond_0
    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    return-object v2
.end method

.method private synthetic lambda$saveImage$0()V
    .locals 3

    .line 108
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraMediaPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u2713 Imagen descargada en tu galer\u00eda"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static safeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "name"    # Ljava/lang/String;

    .line 40
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p0

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "bloomora-logro.png"

    .line 41
    .local v0, "n":Ljava/lang/String;
    :goto_1
    const-string v1, "[\\\\/:*?\"<>|]"

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public saveImage(Lcom/getcapacitor/PluginCall;)V
    .locals 18
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 46
    move-object/from16 v1, p1

    const-string v0, "is_pending"

    const-string v2, "base64"

    invoke-virtual {v1, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 47
    .local v2, "base64":Ljava/lang/String;
    if-eqz v2, :cond_8

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    move-object/from16 v10, p0

    goto/16 :goto_7

    .line 51
    :cond_0
    const-string v3, "filename"

    invoke-virtual {v1, v3}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lco/bloomora/app/BloomoraMediaPlugin;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 52
    .local v3, "filename":Ljava/lang/String;
    const-string v4, "mimeType"

    const-string v5, "image/png"

    invoke-virtual {v1, v4, v5}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 54
    .local v4, "mimeType":Ljava/lang/String;
    :try_start_0
    invoke-static {v2}, Lco/bloomora/app/BloomoraMediaPlugin;->decode(Ljava/lang/String;)[B

    move-result-object v5

    .line 55
    .local v5, "bytes":[B
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraMediaPlugin;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 56
    .local v6, "ctx":Landroid/content/Context;
    new-instance v7, Lcom/getcapacitor/JSObject;

    invoke-direct {v7}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 57
    .local v7, "ret":Lcom/getcapacitor/JSObject;
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/16 v9, 0x1d

    const-string v10, "uri"

    const-string v11, "saved"

    const-string v12, "Bloomora"

    if-lt v8, v9, :cond_5

    .line 58
    :try_start_1
    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    .line 59
    .local v8, "resolver":Landroid/content/ContentResolver;
    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    .line 60
    .local v9, "values":Landroid/content/ContentValues;
    const/16 v16, 0x0

    const-string v13, "_display_name"

    invoke-virtual {v9, v13, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v13, "mime_type"

    invoke-virtual {v9, v13, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v13, "relative_path"

    const/16 v17, 0x1

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v14, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v9, v0, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 67
    sget-object v12, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v8, v12, v9}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v12

    .line 68
    .local v12, "uri":Landroid/net/Uri;
    if-nez v12, :cond_1

    .line 69
    const-string v0, "No se pudo crear la imagen en la galer\u00eda"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 70
    return-void

    .line 72
    :cond_1
    :try_start_2
    invoke-virtual {v8, v12}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v13
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 73
    .local v13, "out":Ljava/io/OutputStream;
    if-eqz v13, :cond_3

    .line 74
    :try_start_3
    invoke-virtual {v13, v5}, Ljava/io/OutputStream;->write([B)V

    .line 75
    invoke-virtual {v13}, Ljava/io/OutputStream;->flush()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 76
    if-eqz v13, :cond_2

    :try_start_4
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 79
    .end local v13    # "out":Ljava/io/OutputStream;
    :cond_2
    nop

    .line 80
    :try_start_5
    new-instance v13, Landroid/content/ContentValues;

    invoke-direct {v13}, Landroid/content/ContentValues;-><init>()V

    .line 81
    .local v13, "done":Landroid/content/ContentValues;
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v0, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 82
    const/4 v14, 0x0

    invoke-virtual {v8, v12, v13, v14, v14}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 83
    move/from16 v0, v17

    invoke-virtual {v7, v11, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 84
    invoke-virtual {v12}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v10, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    .line 85
    nop

    .end local v8    # "resolver":Landroid/content/ContentResolver;
    .end local v9    # "values":Landroid/content/ContentValues;
    .end local v12    # "uri":Landroid/net/Uri;
    .end local v13    # "done":Landroid/content/ContentValues;
    goto/16 :goto_2

    .line 72
    .restart local v8    # "resolver":Landroid/content/ContentResolver;
    .restart local v9    # "values":Landroid/content/ContentValues;
    .restart local v12    # "uri":Landroid/net/Uri;
    .local v13, "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v0

    move-object v10, v0

    goto :goto_0

    .line 73
    :cond_3
    :try_start_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v10, "Sin flujo de salida"

    invoke-direct {v0, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "base64":Ljava/lang/String;
    .end local v3    # "filename":Ljava/lang/String;
    .end local v4    # "mimeType":Ljava/lang/String;
    .end local v5    # "bytes":[B
    .end local v6    # "ctx":Landroid/content/Context;
    .end local v7    # "ret":Lcom/getcapacitor/JSObject;
    .end local v8    # "resolver":Landroid/content/ContentResolver;
    .end local v9    # "values":Landroid/content/ContentValues;
    .end local v12    # "uri":Landroid/net/Uri;
    .end local v13    # "out":Ljava/io/OutputStream;
    .end local p1    # "call":Lcom/getcapacitor/PluginCall;
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 72
    .restart local v2    # "base64":Ljava/lang/String;
    .restart local v3    # "filename":Ljava/lang/String;
    .restart local v4    # "mimeType":Ljava/lang/String;
    .restart local v5    # "bytes":[B
    .restart local v6    # "ctx":Landroid/content/Context;
    .restart local v7    # "ret":Lcom/getcapacitor/JSObject;
    .restart local v8    # "resolver":Landroid/content/ContentResolver;
    .restart local v9    # "values":Landroid/content/ContentValues;
    .restart local v12    # "uri":Landroid/net/Uri;
    .restart local v13    # "out":Ljava/io/OutputStream;
    .restart local p1    # "call":Lcom/getcapacitor/PluginCall;
    :goto_0
    if-eqz v13, :cond_4

    :try_start_7
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_8
    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "base64":Ljava/lang/String;
    .end local v3    # "filename":Ljava/lang/String;
    .end local v4    # "mimeType":Ljava/lang/String;
    .end local v5    # "bytes":[B
    .end local v6    # "ctx":Landroid/content/Context;
    .end local v7    # "ret":Lcom/getcapacitor/JSObject;
    .end local v8    # "resolver":Landroid/content/ContentResolver;
    .end local v9    # "values":Landroid/content/ContentValues;
    .end local v12    # "uri":Landroid/net/Uri;
    .end local p1    # "call":Lcom/getcapacitor/PluginCall;
    :cond_4
    :goto_1
    throw v10
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 76
    .end local v13    # "out":Ljava/io/OutputStream;
    .restart local v2    # "base64":Ljava/lang/String;
    .restart local v3    # "filename":Ljava/lang/String;
    .restart local v4    # "mimeType":Ljava/lang/String;
    .restart local v5    # "bytes":[B
    .restart local v6    # "ctx":Landroid/content/Context;
    .restart local v7    # "ret":Lcom/getcapacitor/JSObject;
    .restart local v8    # "resolver":Landroid/content/ContentResolver;
    .restart local v9    # "values":Landroid/content/ContentValues;
    .restart local v12    # "uri":Landroid/net/Uri;
    .restart local p1    # "call":Lcom/getcapacitor/PluginCall;
    :catch_0
    move-exception v0

    .line 77
    .local v0, "e":Ljava/lang/Exception;
    const/4 v14, 0x0

    :try_start_9
    invoke-virtual {v8, v12, v14, v14}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 78
    nop

    .end local v2    # "base64":Ljava/lang/String;
    .end local v3    # "filename":Ljava/lang/String;
    .end local v4    # "mimeType":Ljava/lang/String;
    .end local p1    # "call":Lcom/getcapacitor/PluginCall;
    throw v0

    .line 86
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v8    # "resolver":Landroid/content/ContentResolver;
    .end local v9    # "values":Landroid/content/ContentValues;
    .end local v12    # "uri":Landroid/net/Uri;
    .restart local v2    # "base64":Ljava/lang/String;
    .restart local v3    # "filename":Ljava/lang/String;
    .restart local v4    # "mimeType":Ljava/lang/String;
    .restart local p1    # "call":Lcom/getcapacitor/PluginCall;
    :cond_5
    const/16 v16, 0x0

    new-instance v0, Ljava/io/File;

    sget-object v8, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v6, v8}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    invoke-direct {v0, v8, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v8, v0

    .line 87
    .local v8, "dir":Ljava/io/File;
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_6

    .line 88
    const-string v0, "No se pudo crear la carpeta"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 89
    return-void

    .line 91
    :cond_6
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v8, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v9, v0

    .line 92
    .local v9, "file":Ljava/io/File;
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    move-object v12, v0

    .line 93
    .local v12, "out":Ljava/io/FileOutputStream;
    :try_start_a
    invoke-virtual {v12, v5}, Ljava/io/FileOutputStream;->write([B)V

    .line 94
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->flush()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 95
    :try_start_b
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V

    .line 96
    .end local v12    # "out":Ljava/io/FileOutputStream;
    const/4 v0, 0x1

    new-array v12, v0, [Ljava/lang/String;

    .line 98
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v16

    new-array v13, v0, [Ljava/lang/String;

    aput-object v4, v13, v16

    .line 96
    const/4 v14, 0x0

    invoke-static {v6, v12, v13, v14}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 102
    const/4 v0, 0x1

    invoke-virtual {v7, v11, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 103
    invoke-static {v9}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v10, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 105
    .end local v8    # "dir":Ljava/io/File;
    .end local v9    # "file":Ljava/io/File;
    :goto_2
    const-string v0, "location"

    const-string v8, "Pictures/Bloomora"

    invoke-virtual {v7, v0, v8}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 106
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraMediaPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 107
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraMediaPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    new-instance v8, Lco/bloomora/app/BloomoraMediaPlugin$$ExternalSyntheticLambda0;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2

    move-object/from16 v10, p0

    :try_start_c
    invoke-direct {v8, v10}, Lco/bloomora/app/BloomoraMediaPlugin$$ExternalSyntheticLambda0;-><init>(Lco/bloomora/app/BloomoraMediaPlugin;)V

    invoke-virtual {v0, v8}, Landroidx/appcompat/app/AppCompatActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_3

    .line 106
    :cond_7
    move-object/from16 v10, p0

    .line 111
    :goto_3
    invoke-virtual {v1, v7}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1

    .line 114
    .end local v5    # "bytes":[B
    .end local v6    # "ctx":Landroid/content/Context;
    .end local v7    # "ret":Lcom/getcapacitor/JSObject;
    goto :goto_6

    .line 92
    .restart local v5    # "bytes":[B
    .restart local v6    # "ctx":Landroid/content/Context;
    .restart local v7    # "ret":Lcom/getcapacitor/JSObject;
    .restart local v8    # "dir":Ljava/io/File;
    .restart local v9    # "file":Ljava/io/File;
    .restart local v12    # "out":Ljava/io/FileOutputStream;
    :catchall_2
    move-exception v0

    move-object/from16 v10, p0

    move-object v11, v0

    :try_start_d
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    :try_start_e
    invoke-virtual {v11, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "base64":Ljava/lang/String;
    .end local v3    # "filename":Ljava/lang/String;
    .end local v4    # "mimeType":Ljava/lang/String;
    .end local p1    # "call":Lcom/getcapacitor/PluginCall;
    :goto_4
    throw v11
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1

    .line 112
    .end local v5    # "bytes":[B
    .end local v6    # "ctx":Landroid/content/Context;
    .end local v7    # "ret":Lcom/getcapacitor/JSObject;
    .end local v8    # "dir":Ljava/io/File;
    .end local v9    # "file":Ljava/io/File;
    .end local v12    # "out":Ljava/io/FileOutputStream;
    .restart local v2    # "base64":Ljava/lang/String;
    .restart local v3    # "filename":Ljava/lang/String;
    .restart local v4    # "mimeType":Ljava/lang/String;
    .restart local p1    # "call":Lcom/getcapacitor/PluginCall;
    :catch_1
    move-exception v0

    goto :goto_5

    :catch_2
    move-exception v0

    move-object/from16 v10, p0

    .line 113
    .restart local v0    # "e":Ljava/lang/Exception;
    :goto_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No se pudo guardar la imagen: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 115
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_6
    return-void

    .line 47
    .end local v3    # "filename":Ljava/lang/String;
    .end local v4    # "mimeType":Ljava/lang/String;
    :cond_8
    move-object/from16 v10, p0

    .line 48
    :goto_7
    const-string v0, "base64 requerido"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 49
    return-void
.end method

.method public shareImage(Lcom/getcapacitor/PluginCall;)V
    .locals 16
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 119
    move-object/from16 v1, p1

    const-string v0, "base64"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 120
    .local v2, "base64":Ljava/lang/String;
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 124
    :cond_0
    const-string v0, "filename"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lco/bloomora/app/BloomoraMediaPlugin;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 125
    .local v3, "filename":Ljava/lang/String;
    const-string v0, "mimeType"

    const-string v4, "image/png"

    invoke-virtual {v1, v0, v4}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 126
    .local v4, "mimeType":Ljava/lang/String;
    const-string v0, "title"

    const-string v5, "Compartir"

    invoke-virtual {v1, v0, v5}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 127
    .local v5, "title":Ljava/lang/String;
    const-string v0, "text"

    const-string v6, ""

    invoke-virtual {v1, v0, v6}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 129
    .local v6, "text":Ljava/lang/String;
    :try_start_0
    invoke-static {v2}, Lco/bloomora/app/BloomoraMediaPlugin;->decode(Ljava/lang/String;)[B

    move-result-object v0

    move-object v7, v0

    .line 130
    .local v7, "bytes":[B
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraMediaPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    move-object v8, v0

    .line 131
    .local v8, "ctx":Landroid/content/Context;
    new-instance v0, Ljava/io/File;

    invoke-virtual {v8}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v9

    const-string v10, "share"

    invoke-direct {v0, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v9, v0

    .line 132
    .local v9, "dir":Ljava/io/File;
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_1

    .line 133
    const-string v0, "No se pudo preparar la imagen"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 134
    return-void

    .line 136
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v9, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v10, v0

    .line 137
    .local v10, "file":Ljava/io/File;
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v11, v0

    .line 138
    .local v11, "out":Ljava/io/FileOutputStream;
    :try_start_1
    invoke-virtual {v11, v7}, Ljava/io/FileOutputStream;->write([B)V

    .line 139
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 140
    :try_start_2
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    .line 141
    .end local v11    # "out":Ljava/io/FileOutputStream;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, ".fileprovider"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0, v10}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 142
    .local v0, "uri":Landroid/net/Uri;
    new-instance v11, Landroid/content/Intent;

    const-string v12, "android.intent.action.SEND"

    invoke-direct {v11, v12}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 143
    .local v11, "send":Landroid/content/Intent;
    invoke-virtual {v11, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 144
    const-string v12, "android.intent.extra.STREAM"

    invoke-virtual {v11, v12, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 145
    if-eqz v6, :cond_2

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_2

    const-string v12, "android.intent.extra.TEXT"

    invoke-virtual {v11, v12, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 146
    :cond_2
    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 147
    invoke-static {v11, v5}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v13

    .line 148
    .local v13, "chooser":Landroid/content/Intent;
    invoke-virtual {v13, v12}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 149
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraMediaPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v14

    invoke-virtual {v14, v13}, Landroidx/appcompat/app/AppCompatActivity;->startActivity(Landroid/content/Intent;)V

    .line 150
    new-instance v14, Lcom/getcapacitor/JSObject;

    invoke-direct {v14}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 151
    .local v14, "ret":Lcom/getcapacitor/JSObject;
    const-string v15, "shared"

    invoke-virtual {v14, v15, v12}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 152
    invoke-virtual {v1, v14}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 155
    .end local v0    # "uri":Landroid/net/Uri;
    .end local v7    # "bytes":[B
    .end local v8    # "ctx":Landroid/content/Context;
    .end local v9    # "dir":Ljava/io/File;
    .end local v10    # "file":Ljava/io/File;
    .end local v11    # "send":Landroid/content/Intent;
    .end local v13    # "chooser":Landroid/content/Intent;
    .end local v14    # "ret":Lcom/getcapacitor/JSObject;
    goto :goto_1

    .line 137
    .restart local v7    # "bytes":[B
    .restart local v8    # "ctx":Landroid/content/Context;
    .restart local v9    # "dir":Ljava/io/File;
    .restart local v10    # "file":Ljava/io/File;
    .local v11, "out":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v0

    move-object v12, v0

    :try_start_3
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v12, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "base64":Ljava/lang/String;
    .end local v3    # "filename":Ljava/lang/String;
    .end local v4    # "mimeType":Ljava/lang/String;
    .end local v5    # "title":Ljava/lang/String;
    .end local v6    # "text":Ljava/lang/String;
    .end local p1    # "call":Lcom/getcapacitor/PluginCall;
    :goto_0
    throw v12
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 153
    .end local v7    # "bytes":[B
    .end local v8    # "ctx":Landroid/content/Context;
    .end local v9    # "dir":Ljava/io/File;
    .end local v10    # "file":Ljava/io/File;
    .end local v11    # "out":Ljava/io/FileOutputStream;
    .restart local v2    # "base64":Ljava/lang/String;
    .restart local v3    # "filename":Ljava/lang/String;
    .restart local v4    # "mimeType":Ljava/lang/String;
    .restart local v5    # "title":Ljava/lang/String;
    .restart local v6    # "text":Ljava/lang/String;
    .restart local p1    # "call":Lcom/getcapacitor/PluginCall;
    :catch_0
    move-exception v0

    .line 154
    .local v0, "e":Ljava/lang/Exception;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "No se pudo compartir la imagen: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 156
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void

    .line 121
    .end local v3    # "filename":Ljava/lang/String;
    .end local v4    # "mimeType":Ljava/lang/String;
    .end local v5    # "title":Ljava/lang/String;
    .end local v6    # "text":Ljava/lang/String;
    :cond_3
    :goto_2
    const-string v0, "base64 requerido"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 122
    return-void
.end method
