.class public Lco/bloomora/app/BloomoraAlarmActivity;
.super Landroid/app/Activity;
.source "BloomoraAlarmActivity.java"


# static fields
.field public static final EXTRA_ALARM_ID:Ljava/lang/String; = "bloomora_alarm_id"

.field public static final EXTRA_BODY:Ljava/lang/String; = "bloomora_alarm_body"

.field public static final EXTRA_KIND:Ljava/lang/String; = "bloomora_alarm_kind"

.field public static final EXTRA_TITLE:Ljava/lang/String; = "bloomora_alarm_title"

.field public static final EXTRA_URL:Ljava/lang/String; = "bloomora_alarm_url"


# instance fields
.field private alarmId:I

.field private ringtone:Landroid/media/Ringtone;

.field private vibrator:Landroid/os/Vibrator;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 39
    const/4 v0, -0x1

    iput v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    return-void
.end method

.method private applyLockScreenFlags()V
    .registers 4

    .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_1b

    .line 68
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->setShowWhenLocked(Z)V

    .line 69
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->setTurnScreenOn(Z)V

    .line 70
    const-string v0, "keyguard"

    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 71
    if-eqz v0, :cond_1b

    .line 72
    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2}, Landroid/app/KeyguardManager;->requestDismissKeyguard(Landroid/app/Activity;Landroid/app/KeyguardManager$KeyguardDismissCallback;)V

    .line 75
    :cond_1b
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 76
    const/16 v2, 0x81

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 79
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v1, :cond_31

    .line 80
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 81
    const/high16 v1, 0x680000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 86
    :cond_31
    return-void
.end method

.method private buildUi()Landroid/view/View;
    .registers 14

    .line 94
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 96
    const/4 v1, 0x0

    if-eqz v0, :cond_e

    const-string v2, "bloomora_alarm_title"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    :cond_e
    move-object v2, v1

    .line 97
    :goto_f
    if-eqz v0, :cond_17

    const-string v1, "bloomora_alarm_body"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 98
    :cond_17
    const-string v0, "\u00a1Recuerda!"

    if-eqz v2, :cond_25

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_26

    :cond_25
    move-object v2, v0

    .line 99
    :cond_26
    if-nez v1, :cond_2a

    const-string v1, ""

    .line 101
    :cond_2a
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 102
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 103
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 104
    const-string v5, "#0F1A14"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 105
    const/16 v6, 0x1c

    invoke-direct {p0, v6}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v6

    .line 106
    const/16 v7, 0x38

    invoke-direct {p0, v7}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v7

    invoke-virtual {v3, v6, v7, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 109
    const-string v7, "Bloomora"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    const-string v7, "#7CFFB2"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    const/high16 v8, 0x41900000    # 18.0f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 112
    const-string v9, "sans-serif-medium"

    const/4 v10, 0x0

    invoke-static {v9, v10}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 113
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 114
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 117
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    const/4 v0, -0x1

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    const/high16 v9, 0x42100000    # 36.0f

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 120
    const-string v9, "sans-serif"

    invoke-static {v9, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 121
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 122
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v9, v0, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 125
    const/16 v12, 0x18

    invoke-direct {p0, v12}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 126
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 130
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    const-string v9, "#E8FFF2"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    const/high16 v9, 0x41b00000    # 22.0f

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 133
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 134
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v0, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 137
    const/16 v12, 0x14

    invoke-direct {p0, v12}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 138
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const/16 v9, 0xc

    const/high16 v12, 0x41800000    # 16.0f

    if-nez v6, :cond_10b

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10b

    .line 142
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    const-string v1, "#A8C4B4"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 145
    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 146
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 147
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 150
    invoke-direct {p0, v9}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 151
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    :cond_10b
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 156
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v0, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 158
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 162
    const-string v2, "Detener"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 163
    invoke-virtual {v1, v10}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 164
    invoke-virtual {v1, v8}, Landroid/widget/Button;->setTextSize(F)V

    .line 165
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 166
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 167
    new-instance v2, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda0;-><init>(Lco/bloomora/app/BloomoraAlarmActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 171
    const/16 v6, 0x34

    invoke-direct {p0, v6}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 172
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 176
    const-string v2, "Abrir Bloomora"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 177
    invoke-virtual {v1, v10}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 178
    invoke-virtual {v1, v12}, Landroid/widget/Button;->setTextSize(F)V

    .line 179
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 180
    invoke-virtual {v1, v10}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 181
    new-instance v2, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda1;-><init>(Lco/bloomora/app/BloomoraAlarmActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 185
    invoke-direct {p0, v9}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 186
    const/16 v0, 0x30

    invoke-direct {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 187
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 191
    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 192
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 193
    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 194
    return-object v0
.end method

.method private dismissAlarm(Z)V
    .registers 4

    .line 257
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->stopAlert()V

    .line 258
    iget v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    if-lez v0, :cond_1d

    .line 260
    :try_start_7
    const-string v0, "notification"

    .line 261
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 262
    if-eqz v0, :cond_16

    iget v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_16} :catch_17

    .line 264
    :cond_16
    goto :goto_18

    .line 263
    :catch_17
    move-exception v0

    .line 265
    :goto_18
    iget v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    invoke-static {p0, v0}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V

    .line 268
    :cond_1d
    if-eqz p1, :cond_67

    .line 269
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 270
    if-nez p1, :cond_40

    .line 271
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 272
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 273
    const-string v0, "android.intent.category.LAUNCHER"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 275
    :cond_40
    const/high16 v0, 0x14000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 276
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_56

    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "bloomora_alarm_url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_57

    :cond_56
    const/4 v0, 0x0

    .line 277
    :goto_57
    if-eqz v0, :cond_64

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_64

    .line 278
    const-string v1, "bloomora_open_url"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 280
    :cond_64
    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->startActivity(Landroid/content/Intent;)V

    .line 282
    :cond_67
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->finish()V

    .line 283
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 286
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 287
    int-to-float p1, p1

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private readExtras(Landroid/content/Intent;)V
    .registers 4

    .line 89
    if-nez p1, :cond_3

    return-void

    .line 90
    :cond_3
    const-string v0, "bloomora_alarm_id"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    .line 91
    return-void
.end method

.method private startAlert()V
    .registers 4

    .line 198
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->stopAlert()V

    .line 200
    const/4 v0, 0x4

    :try_start_4
    invoke-static {v0}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v1

    .line 201
    if-nez v1, :cond_f

    .line 202
    const/4 v1, 0x2

    invoke-static {v1}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v1

    .line 204
    :cond_f
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object v1

    iput-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    .line 205
    if-eqz v1, :cond_42

    .line 206
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_27

    .line 207
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/Ringtone;->setLooping(Z)V

    .line 209
    :cond_27
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 211
    invoke-virtual {v1, v0}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 212
    invoke-virtual {v1, v0}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    .line 214
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v1, v0}, Landroid/media/Ringtone;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 215
    iget-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v0}, Landroid/media/Ringtone;->play()V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_42} :catch_43

    .line 218
    :cond_42
    goto :goto_44

    .line 217
    :catch_43
    move-exception v0

    .line 221
    :goto_44
    :try_start_44
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_5d

    .line 222
    const-string v0, "vibrator_manager"

    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibratorManager;

    .line 223
    if-eqz v0, :cond_59

    invoke-virtual {v0}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object v0

    goto :goto_5a

    :cond_59
    const/4 v0, 0x0

    :goto_5a
    iput-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    .line 224
    goto :goto_67

    .line 225
    :cond_5d
    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    .line 227
    :goto_67
    iget-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    if-eqz v0, :cond_82

    invoke-virtual {v0}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result v0

    if-eqz v0, :cond_82

    .line 228
    const/4 v0, 0x6

    new-array v0, v0, [J

    fill-array-data v0, :array_86

    .line 229
    nop

    .line 230
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_82} :catch_83

    .line 236
    :cond_82
    goto :goto_84

    .line 235
    :catch_83
    move-exception v0

    .line 237
    :goto_84
    return-void

    nop

    :array_86
    .array-data 8
        0x0
        0x1f4
        0x190
        0x1f4
        0x190
        0x1f4
    .end array-data
.end method

.method private stopAlert()V
    .registers 3

    .line 241
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    if-eqz v1, :cond_12

    .line 242
    invoke-virtual {v1}, Landroid/media/Ringtone;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v1}, Landroid/media/Ringtone;->stop()V

    .line 243
    :cond_10
    iput-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_12} :catch_13

    .line 246
    :cond_12
    goto :goto_14

    .line 245
    :catch_13
    move-exception v1

    .line 248
    :goto_14
    :try_start_14
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    if-eqz v1, :cond_1d

    .line 249
    invoke-virtual {v1}, Landroid/os/Vibrator;->cancel()V

    .line 250
    iput-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_1d} :catch_1e

    .line 253
    :cond_1d
    goto :goto_1f

    .line 252
    :catch_1e
    move-exception v0

    .line 254
    :goto_1f
    return-void
.end method


# virtual methods
.method synthetic lambda$buildUi$0$co-bloomora-app-BloomoraAlarmActivity(Landroid/view/View;)V
    .registers 2

    .line 167
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->dismissAlarm(Z)V

    return-void
.end method

.method synthetic lambda$buildUi$1$co-bloomora-app-BloomoraAlarmActivity(Landroid/view/View;)V
    .registers 2

    .line 181
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->dismissAlarm(Z)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 44
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->setVolumeControlStream(I)V

    .line 45
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->applyLockScreenFlags()V

    .line 46
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->readExtras(Landroid/content/Intent;)V

    .line 47
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->setContentView(Landroid/view/View;)V

    .line 48
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->startAlert()V

    .line 49
    return-void
.end method

.method protected onDestroy()V
    .registers 1

    .line 62
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->stopAlert()V

    .line 63
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 64
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 2

    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 54
    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->setIntent(Landroid/content/Intent;)V

    .line 55
    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->readExtras(Landroid/content/Intent;)V

    .line 56
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->setContentView(Landroid/view/View;)V

    .line 57
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->startAlert()V

    .line 58
    return-void
.end method
