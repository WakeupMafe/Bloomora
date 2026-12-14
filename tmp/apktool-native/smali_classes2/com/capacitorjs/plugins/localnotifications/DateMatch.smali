.class public final Lcom/capacitorjs/plugins/localnotifications/DateMatch;
.super Ljava/lang/Object;
.source "DateMatch.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/capacitorjs/plugins/localnotifications/DateMatch$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDateMatch.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DateMatch.kt\ncom/capacitorjs/plugins/localnotifications/DateMatch\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,105:1\n1#2:106\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u001d\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0018\u0000 .2\u00020\u0001:\u0001.B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%H\u0002J\u000e\u0010&\u001a\u00020\'2\u0006\u0010$\u001a\u00020%J\u0018\u0010(\u001a\u00020\'2\u0006\u0010)\u001a\u00020#2\u0006\u0010*\u001a\u00020#H\u0002J\u0010\u0010+\u001a\u00020#2\u0006\u0010$\u001a\u00020%H\u0002J\u0006\u0010,\u001a\u00020-R\u001e\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\n\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001e\u0010\u000b\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\n\u001a\u0004\u0008\u000c\u0010\u0007\"\u0004\u0008\r\u0010\tR\u001e\u0010\u000e\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\n\u001a\u0004\u0008\u000f\u0010\u0007\"\u0004\u0008\u0010\u0010\tR\u001e\u0010\u0011\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\n\u001a\u0004\u0008\u0012\u0010\u0007\"\u0004\u0008\u0013\u0010\tR\u001e\u0010\u0014\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\n\u001a\u0004\u0008\u0015\u0010\u0007\"\u0004\u0008\u0016\u0010\tR\u001e\u0010\u0017\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\n\u001a\u0004\u0008\u0018\u0010\u0007\"\u0004\u0008\u0019\u0010\tR\u001e\u0010\u001a\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\n\u001a\u0004\u0008\u001b\u0010\u0007\"\u0004\u0008\u001c\u0010\tR\u001a\u0010\u001d\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u001f\"\u0004\u0008 \u0010!\u00a8\u0006/"
    }
    d2 = {
        "Lcom/capacitorjs/plugins/localnotifications/DateMatch;",
        "",
        "<init>",
        "()V",
        "year",
        "",
        "getYear",
        "()Ljava/lang/Integer;",
        "setYear",
        "(Ljava/lang/Integer;)V",
        "Ljava/lang/Integer;",
        "month",
        "getMonth",
        "setMonth",
        "day",
        "getDay",
        "setDay",
        "weekday",
        "getWeekday",
        "setWeekday",
        "hour",
        "getHour",
        "setHour",
        "minute",
        "getMinute",
        "setMinute",
        "second",
        "getSecond",
        "setSecond",
        "unit",
        "getUnit",
        "()I",
        "setUnit",
        "(I)V",
        "buildCalendar",
        "Ljava/util/Calendar;",
        "date",
        "Ljava/util/Date;",
        "nextTrigger",
        "",
        "postponeTriggerIfNeeded",
        "current",
        "next",
        "buildNextTriggerTime",
        "toMatchString",
        "",
        "Companion",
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
.field public static final Companion:Lcom/capacitorjs/plugins/localnotifications/DateMatch$Companion;

.field private static final separator:Ljava/lang/String; = " "


# instance fields
.field private day:Ljava/lang/Integer;

.field private hour:Ljava/lang/Integer;

.field private minute:Ljava/lang/Integer;

.field private month:Ljava/lang/Integer;

.field private second:Ljava/lang/Integer;

.field private unit:I

.field private weekday:Ljava/lang/Integer;

.field private year:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/capacitorjs/plugins/localnotifications/DateMatch$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/capacitorjs/plugins/localnotifications/DateMatch$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->Companion:Lcom/capacitorjs/plugins/localnotifications/DateMatch$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const/4 v0, -0x1

    iput v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    .line 9
    return-void
.end method

.method private final buildCalendar(Ljava/util/Date;)Ljava/util/Calendar;
    .locals 3
    .param p1, "date"    # Ljava/util/Date;

    .line 23
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 24
    .local v0, "cal":Ljava/util/Calendar;
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 25
    const/16 v1, 0xe

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 26
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final buildNextTriggerTime(Ljava/util/Date;)Ljava/util/Calendar;
    .locals 6
    .param p1, "date"    # Ljava/util/Date;

    .line 54
    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->buildCalendar(Ljava/util/Date;)Ljava/util/Calendar;

    move-result-object v0

    .line 55
    .local v0, "next":Ljava/util/Calendar;
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->year:Ljava/lang/Integer;

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 106
    .local v1, "it":I
    const/4 v3, 0x0

    .line 55
    .local v3, "$i$a$-let-DateMatch$buildNextTriggerTime$1":I
    const/4 v4, 0x1

    invoke-virtual {v0, v4, v1}, Ljava/util/Calendar;->set(II)V

    iget v5, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    if-ne v5, v2, :cond_0

    iput v4, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    .line 56
    .end local v1    # "it":I
    .end local v3    # "$i$a$-let-DateMatch$buildNextTriggerTime$1":I
    :cond_0
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->month:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 106
    .restart local v1    # "it":I
    const/4 v3, 0x0

    .line 56
    .local v3, "$i$a$-let-DateMatch$buildNextTriggerTime$2":I
    const/4 v4, 0x2

    invoke-virtual {v0, v4, v1}, Ljava/util/Calendar;->set(II)V

    iget v5, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    if-ne v5, v2, :cond_1

    iput v4, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    .line 57
    .end local v1    # "it":I
    .end local v3    # "$i$a$-let-DateMatch$buildNextTriggerTime$2":I
    :cond_1
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->day:Ljava/lang/Integer;

    if-eqz v1, :cond_2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 106
    .restart local v1    # "it":I
    const/4 v3, 0x0

    .line 57
    .local v3, "$i$a$-let-DateMatch$buildNextTriggerTime$3":I
    const/4 v4, 0x5

    invoke-virtual {v0, v4, v1}, Ljava/util/Calendar;->set(II)V

    iget v5, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    if-ne v5, v2, :cond_2

    iput v4, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    .line 58
    .end local v1    # "it":I
    .end local v3    # "$i$a$-let-DateMatch$buildNextTriggerTime$3":I
    :cond_2
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->weekday:Ljava/lang/Integer;

    if-eqz v1, :cond_3

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 106
    .restart local v1    # "it":I
    const/4 v3, 0x0

    .line 58
    .local v3, "$i$a$-let-DateMatch$buildNextTriggerTime$4":I
    const/4 v4, 0x7

    invoke-virtual {v0, v4, v1}, Ljava/util/Calendar;->set(II)V

    iget v5, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    if-ne v5, v2, :cond_3

    iput v4, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    .line 59
    .end local v1    # "it":I
    .end local v3    # "$i$a$-let-DateMatch$buildNextTriggerTime$4":I
    :cond_3
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->hour:Ljava/lang/Integer;

    if-eqz v1, :cond_4

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 106
    .restart local v1    # "it":I
    const/4 v3, 0x0

    .line 59
    .local v3, "$i$a$-let-DateMatch$buildNextTriggerTime$5":I
    const/16 v4, 0xb

    invoke-virtual {v0, v4, v1}, Ljava/util/Calendar;->set(II)V

    iget v5, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    if-ne v5, v2, :cond_4

    iput v4, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    .line 60
    .end local v1    # "it":I
    .end local v3    # "$i$a$-let-DateMatch$buildNextTriggerTime$5":I
    :cond_4
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->minute:Ljava/lang/Integer;

    if-eqz v1, :cond_5

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 106
    .restart local v1    # "it":I
    const/4 v3, 0x0

    .line 60
    .local v3, "$i$a$-let-DateMatch$buildNextTriggerTime$6":I
    const/16 v4, 0xc

    invoke-virtual {v0, v4, v1}, Ljava/util/Calendar;->set(II)V

    iget v5, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    if-ne v5, v2, :cond_5

    iput v4, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    .line 61
    .end local v1    # "it":I
    .end local v3    # "$i$a$-let-DateMatch$buildNextTriggerTime$6":I
    :cond_5
    iget-object v1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->second:Ljava/lang/Integer;

    if-eqz v1, :cond_6

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 106
    .restart local v1    # "it":I
    const/4 v3, 0x0

    .line 61
    .local v3, "$i$a$-let-DateMatch$buildNextTriggerTime$7":I
    const/16 v4, 0xd

    invoke-virtual {v0, v4, v1}, Ljava/util/Calendar;->set(II)V

    iget v5, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    if-ne v5, v2, :cond_6

    iput v4, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    .line 62
    .end local v1    # "it":I
    .end local v3    # "$i$a$-let-DateMatch$buildNextTriggerTime$7":I
    :cond_6
    return-object v0
.end method

.method private final postponeTriggerIfNeeded(Ljava/util/Calendar;Ljava/util/Calendar;)J
    .locals 4
    .param p1, "current"    # Ljava/util/Calendar;
    .param p2, "next"    # Ljava/util/Calendar;

    .line 36
    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 37
    iget v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 44
    :pswitch_0
    move v0, v1

    goto :goto_0

    .line 43
    :pswitch_1
    const/16 v0, 0xc

    goto :goto_0

    .line 42
    :pswitch_2
    const/16 v0, 0xb

    goto :goto_0

    .line 41
    :pswitch_3
    const/4 v0, 0x5

    goto :goto_0

    .line 40
    :pswitch_4
    const/4 v0, 0x4

    goto :goto_0

    .line 39
    :pswitch_5
    const/4 v0, 0x2

    goto :goto_0

    .line 38
    :pswitch_6
    move v0, v2

    .line 37
    :goto_0
    nop

    .line 46
    .local v0, "incrementUnit":I
    if-eq v0, v1, :cond_0

    .line 47
    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {p2, v0, v1}, Ljava/util/Calendar;->set(II)V

    .line 50
    .end local v0    # "incrementUnit":I
    :cond_0
    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method static final toMatchString$lambda$7(Ljava/lang/Integer;)Ljava/lang/CharSequence;
    .locals 1
    .param p0, "it"    # Ljava/lang/Integer;

    .line 67
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "*"

    :goto_0
    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method


# virtual methods
.method public final getDay()Ljava/lang/Integer;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->day:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getHour()Ljava/lang/Integer;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->hour:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getMinute()Ljava/lang/Integer;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->minute:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getMonth()Ljava/lang/Integer;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->month:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getSecond()Ljava/lang/Integer;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->second:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getUnit()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    return v0
.end method

.method public final getWeekday()Ljava/lang/Integer;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->weekday:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getYear()Ljava/lang/Integer;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->year:Ljava/lang/Integer;

    return-object v0
.end method

.method public final nextTrigger(Ljava/util/Date;)J
    .locals 4
    .param p1, "date"    # Ljava/util/Date;

    const-string v0, "date"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->buildCalendar(Ljava/util/Date;)Ljava/util/Calendar;

    move-result-object v0

    .line 31
    .local v0, "current":Ljava/util/Calendar;
    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->buildNextTriggerTime(Ljava/util/Date;)Ljava/util/Calendar;

    move-result-object v1

    .line 32
    .local v1, "next":Ljava/util/Calendar;
    invoke-direct {p0, v0, v1}, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->postponeTriggerIfNeeded(Ljava/util/Calendar;Ljava/util/Calendar;)J

    move-result-wide v2

    return-wide v2
.end method

.method public final setDay(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/lang/Integer;

    .line 13
    iput-object p1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->day:Ljava/lang/Integer;

    return-void
.end method

.method public final setHour(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/lang/Integer;

    .line 15
    iput-object p1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->hour:Ljava/lang/Integer;

    return-void
.end method

.method public final setMinute(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/lang/Integer;

    .line 16
    iput-object p1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->minute:Ljava/lang/Integer;

    return-void
.end method

.method public final setMonth(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/lang/Integer;

    .line 12
    iput-object p1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->month:Ljava/lang/Integer;

    return-void
.end method

.method public final setSecond(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/lang/Integer;

    .line 17
    iput-object p1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->second:Ljava/lang/Integer;

    return-void
.end method

.method public final setUnit(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 20
    iput p1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    return-void
.end method

.method public final setWeekday(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/lang/Integer;

    .line 14
    iput-object p1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->weekday:Ljava/lang/Integer;

    return-void
.end method

.method public final setYear(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/lang/Integer;

    .line 11
    iput-object p1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->year:Ljava/lang/Integer;

    return-void
.end method

.method public final toMatchString()Ljava/lang/String;
    .locals 10

    .line 66
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->year:Ljava/lang/Integer;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->month:Ljava/lang/Integer;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->day:Ljava/lang/Integer;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->weekday:Ljava/lang/Integer;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->hour:Ljava/lang/Integer;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->minute:Ljava/lang/Integer;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->second:Ljava/lang/Integer;

    aput-object v2, v0, v1

    iget v1, p0, Lcom/capacitorjs/plugins/localnotifications/DateMatch;->unit:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .line 67
    const-string v0, " "

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v7, Lcom/capacitorjs/plugins/localnotifications/DateMatch$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/capacitorjs/plugins/localnotifications/DateMatch$$ExternalSyntheticLambda0;-><init>()V

    const/16 v8, 0x1e

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v9}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
