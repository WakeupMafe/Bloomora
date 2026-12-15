.class public Lco/bloomora/app/BloomoraTtsPlugin;
.super Lcom/getcapacitor/Plugin;
.source "BloomoraTtsPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "BloomoraTts"
.end annotation


# instance fields
.field private failed:Z

.field private pendingCall:Lcom/getcapacitor/PluginCall;

.field private pendingLang:Ljava/lang/String;

.field private pendingRate:F

.field private pendingText:Ljava/lang/String;

.field private ready:Z

.field private tts:Landroid/speech/tts/TextToSpeech;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->ready:Z

    .line 15
    iput-boolean v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->failed:Z

    return-void
.end method

.method private doSpeak(Lcom/getcapacitor/PluginCall;Ljava/lang/String;Ljava/lang/String;F)V
    .registers 8

    .line 46
    iget-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-static {p3}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result p3

    const/4 v0, -0x2

    const/4 v1, -0x1

    if-eq p3, v1, :cond_10

    if-ne p3, v0, :cond_18

    .line 48
    :cond_10
    iget-object p3, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p3, v2}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result p3

    :cond_18
    if-eq p3, v1, :cond_48

    if-ne p3, v0, :cond_1d

    goto :goto_48

    .line 54
    :cond_1d
    iget-object p3, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {p3, p4}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 55
    iget-object p3, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v2, "bloomora-"

    invoke-direct {p4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p3, p2, v0, v1, p4}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_42

    .line 56
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    goto :goto_47

    :cond_42
    const-string p2, "TTS speak error"

    .line 57
    invoke-virtual {p1, p2}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_47
    return-void

    :cond_48
    :goto_48
    const-string p2, "LANG_NOT_SUPPORTED"

    .line 51
    invoke-virtual {p1, p2}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized initEngine()V
    .registers 4

    monitor-enter p0

    .line 27
    :try_start_1
    iget-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1c

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x0

    .line 28
    :try_start_8
    iput-boolean v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->failed:Z

    .line 29
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    invoke-virtual {p0}, Lco/bloomora/app/BloomoraTtsPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lco/bloomora/app/BloomoraTtsPlugin$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lco/bloomora/app/BloomoraTtsPlugin$$ExternalSyntheticLambda0;-><init>(Lco/bloomora/app/BloomoraTtsPlugin;)V

    invoke-direct {v0, v1, v2}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1c

    .line 30
    monitor-exit p0

    return-void

    :catchall_1c
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized onEngineInit(I)V
    .registers 5

    monitor-enter p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_7

    move p1, v0

    goto :goto_8

    :cond_7
    move p1, v1

    .line 33
    :goto_8
    :try_start_8
    iput-boolean p1, p0, Lco/bloomora/app/BloomoraTtsPlugin;->ready:Z

    if-nez p1, :cond_d

    goto :goto_e

    :cond_d
    move v0, v1

    .line 34
    :goto_e
    iput-boolean v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->failed:Z

    .line 35
    iget-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingCall:Lcom/getcapacitor/PluginCall;

    const/4 v1, 0x0

    .line 36
    iput-object v1, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingCall:Lcom/getcapacitor/PluginCall;
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_2d

    if-nez v0, :cond_19

    .line 37
    monitor-exit p0

    return-void

    :cond_19
    if-nez p1, :cond_22

    :try_start_1b
    const-string p1, "TTS init failed"

    .line 39
    invoke-virtual {v0, p1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_2d

    .line 40
    monitor-exit p0

    return-void

    .line 42
    :cond_22
    :try_start_22
    iget-object p1, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingText:Ljava/lang/String;

    iget-object v1, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingLang:Ljava/lang/String;

    iget v2, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingRate:F

    invoke-direct {p0, v0, p1, v1, v2}, Lco/bloomora/app/BloomoraTtsPlugin;->doSpeak(Lcom/getcapacitor/PluginCall;Ljava/lang/String;Ljava/lang/String;F)V
    :try_end_2b
    .catchall {:try_start_22 .. :try_end_2b} :catchall_2d

    .line 43
    monitor-exit p0

    return-void

    :catchall_2d
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method protected handleOnDestroy()V
    .registers 2

    .line 102
    iget-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_f

    .line 103
    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 104
    iget-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    const/4 v0, 0x0

    .line 105
    iput-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;

    :cond_f
    const/4 v0, 0x0

    .line 107
    iput-boolean v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->ready:Z

    return-void
.end method

.method synthetic lambda$initEngine$0$co-bloomora-app-BloomoraTtsPlugin(I)V
    .registers 2

    .line 29
    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraTtsPlugin;->onEngineInit(I)V

    return-void
.end method

.method public load()V
    .registers 1

    .line 23
    invoke-direct {p0}, Lco/bloomora/app/BloomoraTtsPlugin;->initEngine()V

    return-void
.end method

.method public speak(Lcom/getcapacitor/PluginCall;)V
    .registers 7
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    const-string v0, "text"

    const-string v1, ""

    .line 62
    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_68

    .line 63
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_68

    :cond_15
    const-string v1, "lang"

    const-string v2, "en-US"

    .line 67
    invoke-virtual {p1, v1, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "rate"

    const-wide v3, 0x3fee666666666666L    # 0.95

    .line 68
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Lcom/getcapacitor/PluginCall;->getDouble(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v2

    if-nez v2, :cond_32

    const v2, 0x3f733333    # 0.95f

    goto :goto_36

    .line 69
    :cond_32
    invoke-virtual {v2}, Ljava/lang/Double;->floatValue()F

    move-result v2

    .line 70
    :goto_36
    monitor-enter p0

    .line 71
    :try_start_37
    iget-object v3, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez v3, :cond_3e

    invoke-direct {p0}, Lco/bloomora/app/BloomoraTtsPlugin;->initEngine()V

    .line 72
    :cond_3e
    iget-boolean v3, p0, Lco/bloomora/app/BloomoraTtsPlugin;->failed:Z

    if-eqz v3, :cond_49

    const-string v0, "TTS init failed"

    .line 73
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 74
    monitor-exit p0

    return-void

    .line 76
    :cond_49
    iget-boolean v3, p0, Lco/bloomora/app/BloomoraTtsPlugin;->ready:Z

    if-nez v3, :cond_60

    .line 77
    iget-object v3, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingCall:Lcom/getcapacitor/PluginCall;

    if-eqz v3, :cond_56

    const-string v4, "superseded"

    invoke-virtual {v3, v4}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 78
    :cond_56
    iput-object p1, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingCall:Lcom/getcapacitor/PluginCall;

    .line 79
    iput-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingText:Ljava/lang/String;

    .line 80
    iput-object v1, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingLang:Ljava/lang/String;

    .line 81
    iput v2, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingRate:F

    .line 82
    monitor-exit p0

    return-void

    .line 84
    :cond_60
    monitor-exit p0
    :try_end_61
    .catchall {:try_start_37 .. :try_end_61} :catchall_65

    .line 85
    invoke-direct {p0, p1, v0, v1, v2}, Lco/bloomora/app/BloomoraTtsPlugin;->doSpeak(Lcom/getcapacitor/PluginCall;Ljava/lang/String;Ljava/lang/String;F)V

    return-void

    :catchall_65
    move-exception p1

    .line 84
    :try_start_66
    monitor-exit p0
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_65

    throw p1

    :cond_68
    :goto_68
    const-string v0, "text required"

    .line 64
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public stop(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 90
    iget-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 91
    :cond_7
    monitor-enter p0

    .line 92
    :try_start_8
    iget-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingCall:Lcom/getcapacitor/PluginCall;

    if-eqz v0, :cond_14

    const-string v1, "stopped"

    .line 93
    invoke-virtual {v0, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 94
    iput-object v0, p0, Lco/bloomora/app/BloomoraTtsPlugin;->pendingCall:Lcom/getcapacitor/PluginCall;

    .line 96
    :cond_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_19

    .line 97
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void

    :catchall_19
    move-exception p1

    .line 96
    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw p1
.end method
