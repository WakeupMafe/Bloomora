.class public Lco/bloomora/app/BloomoraAlarmActivity;
.super Landroid/app/Activity;
.source "BloomoraAlarmActivity.java"


# static fields
.field private static final COLOR_BLUSH:I = -0x2110c

.field private static final COLOR_CARD:I = -0x8

.field private static final COLOR_DEEP:I = -0xa4b574

.field private static final COLOR_MIST:I = -0xc0f05

.field private static final COLOR_MUTED:I = -0x748050

.field private static final COLOR_ROSE:I = -0xb4730

.field private static final COLOR_ROSE_DEEP:I = -0x176448

.field private static final COLOR_SNOW:I = -0x50701

.field private static final COLOR_TEXT:I = -0xb5c095

.field private static final COLOR_VIOLET:I = -0x83944b

.field private static final COLOR_WHITE:I = -0x1

.field public static final EXTRA_ALARM_ID:Ljava/lang/String; = "bloomora_alarm_id"

.field public static final EXTRA_BODY:Ljava/lang/String; = "bloomora_alarm_body"

.field public static final EXTRA_KIND:Ljava/lang/String; = "bloomora_alarm_kind"

.field public static final EXTRA_RUTINA_ID:Ljava/lang/String; = "bloomora_alarm_rutina_id"

.field public static final EXTRA_SNOOZE_COUNT:Ljava/lang/String; = "bloomora_alarm_snooze_count"

.field public static final EXTRA_TITLE:Ljava/lang/String; = "bloomora_alarm_title"

.field public static final EXTRA_URL:Ljava/lang/String; = "bloomora_alarm_url"


# instance fields
.field private alarmId:I

.field private alarmKind:Ljava/lang/String;

.field private ringtone:Landroid/media/Ringtone;

.field private rutinaId:I

.field private snoozeCount:I

.field private vibrator:Landroid/os/Vibrator;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, -0x1

    .line 63
    iput v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->snoozeCount:I

    .line 65
    iput v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->rutinaId:I

    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmKind:Ljava/lang/String;

    return-void
.end method

.method private applyLockScreenFlags()V
    .registers 4

    .line 109
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_1b

    const/4 v0, 0x1

    .line 110
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->setShowWhenLocked(Z)V

    .line 111
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->setTurnScreenOn(Z)V

    const-string v0, "keyguard"

    .line 112
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    if-eqz v0, :cond_1b

    const/4 v2, 0x0

    .line 114
    invoke-virtual {v0, p0, v2}, Landroid/app/KeyguardManager;->requestDismissKeyguard(Landroid/app/Activity;Landroid/app/KeyguardManager$KeyguardDismissCallback;)V

    .line 117
    :cond_1b
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x81

    .line 118
    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 121
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v1, :cond_31

    .line 122
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x680000

    .line 123
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    :cond_31
    return-void
.end method

.method private buildUi()Landroid/view/View;
    .registers 17

    move-object/from16 v0, p0

    .line 143
    invoke-virtual/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_f

    const-string v3, "bloomora_alarm_title"

    .line 144
    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_10

    :cond_f
    const/4 v3, 0x0

    :goto_10
    if-eqz v1, :cond_19

    const-string v4, "bloomora_alarm_body"

    .line 145
    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1a

    :cond_19
    const/4 v1, 0x0

    :goto_1a
    const-string v4, "\u00c2\u00a1Recuerda!"

    if-eqz v3, :cond_28

    .line 146
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_29

    :cond_28
    move-object v3, v4

    :cond_29
    if-nez v1, :cond_2d

    const-string v1, ""

    .line 149
    :cond_2d
    iget-object v5, v0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmKind:Ljava/lang/String;

    const-string v6, "pomodoro"

    .line 150
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v8, 0x1

    if-nez v6, :cond_43

    const-string v6, "tabata"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_41

    goto :goto_43

    :cond_41
    const/4 v5, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    move v5, v8

    :goto_44
    if-eqz v5, :cond_48

    move-object v6, v3

    goto :goto_49

    :cond_48
    move-object v6, v4

    :goto_49
    if-nez v5, :cond_7d

    .line 154
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7d

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7d

    .line 155
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_62

    goto :goto_7e

    .line 157
    :cond_62
    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7d

    .line 158
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_7e

    :cond_7d
    move-object v3, v1

    .line 162
    :goto_7e
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 163
    invoke-direct/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmActivity;->softBackground()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 165
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 166
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 167
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v9, 0x1c

    .line 168
    invoke-direct {v0, v9}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v10

    const/16 v11, 0x30

    .line 169
    invoke-direct {v0, v11}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v11

    invoke-virtual {v4, v10, v11, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 171
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v11, "Bloomora"

    .line 172
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, -0x83944b

    .line 173
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v12, 0x41a00000    # 20.0f

    .line 174
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v12, "sans-serif-medium"

    .line 175
    invoke-static {v12, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 176
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setGravity(I)V

    const v13, 0x3d23d70a    # 0.04f

    .line 177
    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 178
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 180
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 181
    invoke-direct/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmActivity;->currentClockLabel()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v13, -0xa4b574    # -2.91488E38f

    .line 182
    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x42280000    # 42.0f

    .line 183
    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v14, "sans-serif"

    .line 184
    invoke-static {v14, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 185
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 186
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v11, -0x2

    invoke-direct {v15, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 189
    invoke-direct {v0, v9}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v7

    iput v7, v15, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 190
    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 194
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 195
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 196
    invoke-direct/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmActivity;->cardBackground()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x16

    .line 197
    invoke-direct {v0, v10}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v10

    .line 198
    invoke-virtual {v7, v10, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 199
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 202
    invoke-direct {v0, v9}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v9

    iput v9, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 203
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 206
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41e00000    # 28.0f

    .line 208
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 209
    invoke-static {v14, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 210
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 211
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x41880000    # 17.0f

    const/16 v13, 0xc

    if-nez v6, :cond_18c

    .line 214
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 215
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0xb5c095

    .line 216
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 217
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, 0x0

    .line 218
    invoke-static {v12, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 219
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v3, 0x4

    .line 220
    invoke-direct {v0, v3}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v6, v3, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 221
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 224
    invoke-direct {v0, v13}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v14

    iput v14, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 225
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    :cond_18c
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v5, :cond_196

    const-string v5, "Bloomora \u00c2\u00b7 Pomodoro"

    goto :goto_1a1

    .line 233
    :cond_196
    invoke-direct/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmActivity;->isRutinaAlarm()Z

    move-result v5

    if-eqz v5, :cond_19f

    const-string v5, "Alarma de rutina"

    goto :goto_1a1

    :cond_19f
    const-string v5, "Tu recordatorio Bloomora"

    .line 230
    :goto_1a1
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0x748050

    .line 236
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41500000    # 13.0f

    .line 237
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 238
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 239
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0xe

    .line 242
    invoke-direct {v0, v6}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 243
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 246
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 249
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    invoke-direct {v5, v2, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 251
    invoke-virtual {v3, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 254
    invoke-direct/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmActivity;->isRutinaAlarm()Z

    move-result v3

    const/16 v5, 0x32

    const/high16 v6, 0x41800000    # 16.0f

    if-eqz v3, :cond_23c

    iget v3, v0, Lco/bloomora/app/BloomoraAlarmActivity;->snoozeCount:I

    const/4 v7, 0x3

    if-ge v3, v7, :cond_23c

    sub-int/2addr v7, v3

    .line 256
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 257
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v14, "Posponer 5 min (quedan "

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x0

    .line 258
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 259
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 260
    invoke-static {v12, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const v7, -0x83944b

    .line 261
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setTextColor(I)V

    .line 262
    invoke-direct/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmActivity;->outlinePill()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 263
    new-instance v7, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda0;

    invoke-direct {v7, v0}, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda0;-><init>(Lco/bloomora/app/BloomoraAlarmActivity;)V

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 264
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 267
    invoke-direct {v0, v5}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 268
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v7, 0x0

    .line 269
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 270
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 273
    :cond_23c
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "Detener"

    .line 274
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x0

    .line 275
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 276
    invoke-virtual {v3, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 277
    invoke-static {v12, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 278
    invoke-virtual {v3, v2}, Landroid/widget/Button;->setTextColor(I)V

    const v7, -0x176448

    const v9, -0xb4730

    .line 279
    invoke-direct {v0, v7, v9}, Lco/bloomora/app/BloomoraAlarmActivity;->pillButton(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 280
    new-instance v7, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda1;

    invoke-direct {v7, v0}, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda1;-><init>(Lco/bloomora/app/BloomoraAlarmActivity;)V

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 284
    invoke-direct {v0, v13}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v9, 0x36

    .line 285
    invoke-direct {v0, v9}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 286
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v7, 0x0

    .line 287
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 288
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 290
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "Abrir Bloomora"

    .line 291
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x0

    .line 292
    invoke-virtual {v3, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 293
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 294
    invoke-static {v12, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const v6, -0x83944b

    .line 295
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 296
    invoke-direct/range {p0 .. p0}, Lco/bloomora/app/BloomoraAlarmActivity;->outlinePill()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 297
    new-instance v6, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda2;

    invoke-direct {v6, v0}, Lco/bloomora/app/BloomoraAlarmActivity$$ExternalSyntheticLambda2;-><init>(Lco/bloomora/app/BloomoraAlarmActivity;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 301
    invoke-direct {v0, v13}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 302
    invoke-direct {v0, v5}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 303
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x0

    .line 304
    invoke-virtual {v3, v5}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 305
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 307
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 308
    invoke-virtual {v3, v8}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/4 v5, 0x0

    .line 309
    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 310
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private cardBackground()Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 331
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, -0x8

    .line 332
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0x1c

    .line 333
    invoke-direct {p0, v1}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    .line 334
    invoke-direct {p0, v1}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v1

    const v2, 0x1f5b4a8c

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private currentClockLabel()Ljava/lang/String;
    .registers 4

    .line 355
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 356
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1c} :catch_1d

    return-object v0

    :catch_1d
    const-string v0, ""

    return-object v0
.end method

.method private dismissAlarm(Z)V
    .registers 4

    .line 441
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->stopAlert()V

    .line 442
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->isRutinaAlarm()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 443
    iget v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    iget v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->rutinaId:I

    invoke-static {p0, v0, v1}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancelRutinaAlarmAndSnoozes(Landroid/content/Context;II)V

    goto :goto_29

    .line 444
    :cond_11
    iget v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    if-lez v0, :cond_29

    :try_start_15
    const-string v0, "notification"

    .line 447
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_24

    .line 448
    iget v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_24} :catch_24

    .line 451
    :catch_24
    :cond_24
    iget v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    invoke-static {p0, v0}, Lco/bloomora/app/BloomoraAlarmScheduler;->cancel(Landroid/content/Context;I)V

    :cond_29
    :goto_29
    if-eqz p1, :cond_44

    .line 455
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_3c

    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "bloomora_alarm_url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3d

    :cond_3c
    const/4 p1, 0x0

    .line 456
    :goto_3d
    invoke-static {p0, p1}, Lco/bloomora/app/BloomoraAlarmReceiver;->openAppIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->startActivity(Landroid/content/Intent;)V

    .line 458
    :cond_44
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->finish()V

    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 462
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p1, v0

    .line 463
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private isRutinaAlarm()Z
    .registers 3

    const-string v0, "rutina-alarm"

    .line 139
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmKind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private outlinePill()Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 346
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, -0x1

    .line 347
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0x3e7

    .line 348
    invoke-direct {p0, v1}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x2

    .line 349
    invoke-direct {p0, v1}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result v1

    const v2, 0x66b8a8e8

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private pillButton(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 339
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 p1, 0x3e7

    .line 341
    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private readExtras(Landroid/content/Intent;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    const-string v0, "bloomora_alarm_id"

    const/4 v1, -0x1

    .line 132
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    const-string v0, "bloomora_alarm_snooze_count"

    const/4 v1, 0x0

    .line 133
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->snoozeCount:I

    const-string v0, "bloomora_alarm_rutina_id"

    .line 134
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->rutinaId:I

    const-string v0, "bloomora_alarm_kind"

    .line 135
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmKind:Ljava/lang/String;

    return-void
.end method

.method private snoozeAlarm()V
    .registers 13

    .line 422
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->stopAlert()V

    .line 423
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "\u00c2\u00a1Recuerda!"

    if-eqz v0, :cond_12

    const-string v2, "bloomora_alarm_title"

    .line 424
    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_13

    :cond_12
    move-object v2, v1

    :goto_13
    const-string v3, ""

    if-eqz v0, :cond_1e

    const-string v4, "bloomora_alarm_body"

    .line 425
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1f

    :cond_1e
    move-object v4, v3

    :goto_1f
    if-eqz v0, :cond_28

    const-string v5, "bloomora_alarm_url"

    .line 426
    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2a

    :cond_28
    const-string v0, "/app/routines"

    :goto_2a
    move-object v9, v0

    if-nez v2, :cond_2f

    move-object v7, v1

    goto :goto_30

    :cond_2f
    move-object v7, v2

    :goto_30
    if-nez v4, :cond_34

    move-object v8, v3

    goto :goto_35

    :cond_34
    move-object v8, v4

    .line 429
    :goto_35
    iget v6, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    iget v10, p0, Lco/bloomora/app/BloomoraAlarmActivity;->snoozeCount:I

    iget v11, p0, Lco/bloomora/app/BloomoraAlarmActivity;->rutinaId:I

    move-object v5, p0

    invoke-static/range {v5 .. v11}, Lco/bloomora/app/BloomoraAlarmScheduler;->snoozeRutinaAlarm(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    :try_start_3f
    const-string v0, "notification"

    .line 433
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_50

    .line 434
    iget v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->alarmId:I

    if-lez v1, :cond_50

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_50} :catch_50

    .line 437
    :catch_50
    :cond_50
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->finish()V

    return-void
.end method

.method private softBackground()Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .line 322
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x2110c

    const v3, -0xc0f05

    const v4, -0x50701

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/4 v1, 0x0

    .line 326
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    return-object v0
.end method

.method private startAlert()V
    .registers 5

    .line 363
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->stopAlert()V

    const/4 v0, 0x4

    .line 365
    :try_start_4
    invoke-static {v0}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_f

    const/4 v1, 0x2

    .line 367
    invoke-static {v1}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v1

    .line 369
    :cond_f
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object v1

    iput-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    if-eqz v1, :cond_42

    .line 371
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_27

    .line 372
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/Ringtone;->setLooping(Z)V

    .line 374
    :cond_27
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 376
    invoke-virtual {v1, v0}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 377
    invoke-virtual {v1, v0}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 378
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    .line 379
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v1, v0}, Landroid/media/Ringtone;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 380
    iget-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v0}, Landroid/media/Ringtone;->play()V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_42} :catch_42

    .line 386
    :catch_42
    :cond_42
    :try_start_42
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_5b

    const-string v0, "vibrator_manager"

    .line 387
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibratorManager;

    if-eqz v0, :cond_57

    .line 388
    invoke-virtual {v0}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object v0

    goto :goto_58

    :cond_57
    const/4 v0, 0x0

    :goto_58
    iput-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    goto :goto_65

    :cond_5b
    const-string v0, "vibrator"

    .line 390
    invoke-virtual {p0, v0}, Lco/bloomora/app/BloomoraAlarmActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    .line 392
    :goto_65
    iget-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    if-eqz v0, :cond_8b

    invoke-virtual {v0}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result v0

    if-eqz v0, :cond_8b

    const/4 v0, 0x6

    new-array v0, v0, [J

    .line 393
    fill-array-data v0, :array_8c

    .line 394
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    const/4 v3, 0x0

    if-lt v1, v2, :cond_86

    .line 395
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    invoke-static {v0, v3}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    goto :goto_8b

    .line 397
    :cond_86
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    invoke-virtual {v1, v0, v3}, Landroid/os/Vibrator;->vibrate([JI)V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_8b} :catch_8b

    :catch_8b
    :cond_8b
    :goto_8b
    return-void

    :array_8c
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

    const/4 v0, 0x0

    .line 406
    :try_start_1
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    if-eqz v1, :cond_12

    .line 407
    invoke-virtual {v1}, Landroid/media/Ringtone;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v1}, Landroid/media/Ringtone;->stop()V

    .line 408
    :cond_10
    iput-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->ringtone:Landroid/media/Ringtone;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_12} :catch_12

    .line 413
    :catch_12
    :cond_12
    :try_start_12
    iget-object v1, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;

    if-eqz v1, :cond_1b

    .line 414
    invoke-virtual {v1}, Landroid/os/Vibrator;->cancel()V

    .line 415
    iput-object v0, p0, Lco/bloomora/app/BloomoraAlarmActivity;->vibrator:Landroid/os/Vibrator;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_1b} :catch_1b

    :catch_1b
    :cond_1b
    return-void
.end method

.method private tintSystemBars()V
    .registers 3

    .line 96
    :try_start_0
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0x50701

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 97
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0x2110c

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 99
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    or-int/lit16 v1, v1, 0x2000

    .line 102
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_25} :catch_25

    :catch_25
    return-void
.end method


# virtual methods
.method synthetic lambda$buildUi$0$co-bloomora-app-BloomoraAlarmActivity(Landroid/view/View;)V
    .registers 2

    .line 263
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->snoozeAlarm()V

    return-void
.end method

.method synthetic lambda$buildUi$1$co-bloomora-app-BloomoraAlarmActivity(Landroid/view/View;)V
    .registers 2

    .line 0
    const/4 p1, 0x0

    .line 280
    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->dismissAlarm(Z)V

    return-void
.end method

.method synthetic lambda$buildUi$2$co-bloomora-app-BloomoraAlarmActivity(Landroid/view/View;)V
    .registers 2

    .line 0
    const/4 p1, 0x1

    .line 297
    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->dismissAlarm(Z)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 70
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x4

    .line 71
    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->setVolumeControlStream(I)V

    .line 72
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->applyLockScreenFlags()V

    .line 73
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->tintSystemBars()V

    .line 74
    invoke-virtual {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->readExtras(Landroid/content/Intent;)V

    .line 75
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->setContentView(Landroid/view/View;)V

    .line 76
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->startAlert()V

    return-void
.end method

.method protected onDestroy()V
    .registers 1

    .line 90
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->stopAlert()V

    .line 91
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 2

    .line 81
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 82
    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->setIntent(Landroid/content/Intent;)V

    .line 83
    invoke-direct {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->readExtras(Landroid/content/Intent;)V

    .line 84
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lco/bloomora/app/BloomoraAlarmActivity;->setContentView(Landroid/view/View;)V

    .line 85
    invoke-direct {p0}, Lco/bloomora/app/BloomoraAlarmActivity;->startAlert()V

    return-void
.end method
