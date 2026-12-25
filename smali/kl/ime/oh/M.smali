.class public Lkl/ime/oh/M;
.super Landroid/app/Activity;
.source "M.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/M$DV;
    }
.end annotation


# static fields
.field public static final N:Ljava/lang/String; = ""

.field static final PS:Z = false

.field static final benQ:Z = false

.field static final bf1:Z = false

.field static final bf2:Z = false

.field static final bf3:Z = false

.field static final bf4:Z = false

.field static final bf5:Z = false

.field static final bf6:Z = false

.field static final bf7:Z = false

.field static final bf8:Z = false

.field static final bq:Lkl/ime/oh/BQ;

.field static final bqx:I = 0x6

.field public static final bt1:Z = true

.field public static final bt10:Z = true

.field public static final bt2:Z = true

.field public static final bt3:Z = true

.field public static final bt4:Z = true

.field public static final bt5:Z = true

.field public static final bt6:Z = true

.field public static final bt7:Z = true

.field public static final bt8:Z = true

.field public static final bt9:Z = true

.field public static c:Lkl/ime/oh/C; = null

.field static cn:Z = false

.field static d:Z = false

.field static di:I = 0x0

.field public static dm:Landroid/util/DisplayMetrics; = null

.field public static dv:Lkl/ime/oh/M$DV; = null

.field public static final fb:Ljava/lang/String; = "https://plus.google.com/communities/107644390494533535449"

.field public static h:Lkl/ime/oh/H;

.field public static i:Lkl/ime/oh/I;

.field public static k:Lkl/ime/oh/K;

.field public static l:Lkl/ime/oh/L;

.field public static lc:Lkl/ime/oh/LC;

.field static lw:Ljava/lang/String;

.field private static sb:Ljava/lang/StringBuilder;

.field public static sg:Lkl/ime/oh/Suggest;

.field public static final ss:[Ljava/lang/CharSequence;

.field static st:C

.field public static v:Lkl/ime/oh/V;

.field public static w:Lkl/ime/oh/W;


# instance fields
.field private ev:Landroid/widget/MultiAutoCompleteTextView;

.field private lv1:Landroid/widget/ListView;

.field private lv2:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 118
    new-instance v0, Lkl/ime/oh/BQ;

    invoke-direct {v0}, Lkl/ime/oh/BQ;-><init>()V

    sput-object v0, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    # P1-5: verbose logcat logging off in production
    const/4 v0, 0x0

    sput-boolean v0, Lkl/ime/oh/M;->d:Z

    const/4 v1, 0x0

    sput v1, Lkl/ime/oh/M;->di:I

    sput-boolean v1, Lkl/ime/oh/M;->cn:Z

    .line 687
    new-instance v2, Lkl/ime/oh/C;

    invoke-direct {v2}, Lkl/ime/oh/C;-><init>()V

    sput-object v2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    .line 691
    new-instance v2, Lkl/ime/oh/W;

    invoke-direct {v2}, Lkl/ime/oh/W;-><init>()V

    sput-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/16 v2, 0xa

    new-array v2, v2, [Ljava/lang/CharSequence;

    const-string v3, "\u2070"

    .line 704
    aput-object v3, v2, v1

    const-string v3, "\u00b9"

    aput-object v3, v2, v0

    const/4 v0, 0x2

    const-string v3, "\u00b2"

    aput-object v3, v2, v0

    const/4 v0, 0x3

    const-string v3, "\u00b3"

    aput-object v3, v2, v0

    const/4 v0, 0x4

    const-string v3, "\u2074"

    aput-object v3, v2, v0

    const/4 v0, 0x5

    const-string v3, "\u2075"

    aput-object v3, v2, v0

    const/4 v0, 0x6

    const-string v3, "\u2076"

    aput-object v3, v2, v0

    const/4 v0, 0x7

    const-string v3, "\u2077"

    aput-object v3, v2, v0

    const/16 v0, 0x8

    const-string v3, "\u2078"

    aput-object v3, v2, v0

    const/16 v0, 0x9

    const-string v3, "\u2079"

    aput-object v3, v2, v0

    sput-object v2, Lkl/ime/oh/M;->ss:[Ljava/lang/CharSequence;

    .line 706
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v2, 0x30

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    sput-object v0, Lkl/ime/oh/M;->sb:Ljava/lang/StringBuilder;

    sput-char v1, Lkl/ime/oh/M;->st:C

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lkl/ime/oh/M;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lkl/ime/oh/M;->oic(I)V

    return-void
.end method

.method public static as(Z)V
    .locals 0

    if-nez p0, :cond_0

    const-string p0, "assert"

    .line 249
    invoke-static {p0}, Lkl/ime/oh/M;->err(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static ch(C)Ljava/lang/String;
    .locals 2

    .line 948
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, " 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static cl()Landroid/content/Intent;
    .locals 1

    const-string v0, "https://github.com/GREO27/G-Okeyboard/releases/tag/v0.1.3"

    .line 1106
    invoke-static {v0}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static dv()Landroid/view/View;
    .locals 1

    .line 1162
    new-instance v0, Lkl/ime/oh/M$DV;

    invoke-direct {v0}, Lkl/ime/oh/M$DV;-><init>()V

    sput-object v0, Lkl/ime/oh/M;->dv:Lkl/ime/oh/M$DV;

    return-object v0
.end method

.method public static em(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    const/4 v0, 0x0

    .line 656
    invoke-static {p0, v0}, Landroid/net/Uri;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 657
    invoke-static {p1, v0}, Landroid/net/Uri;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 658
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mailto:honsohanwriting@gmail.com?subject=[OKeyboard Bug] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&body="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method static en(Landroid/content/Context;)V
    .locals 4

    const-string v0, "input_method"

    .line 527
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 529
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 530
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->getEnabledInputMethodList()Ljava/util/List;

    move-result-object v2

    .line 531
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/inputmethod/InputMethodInfo;

    .line 533
    invoke-virtual {v3}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 534
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->showInputMethodPicker()V

    return-void

    :cond_1
    const-string v1, "Please authorize it first"

    const/4 v2, 0x0

    .line 542
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 543
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 545
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 546
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->showInputMethodPicker()V

    :goto_0
    return-void
.end method

.method public static err(Ljava/lang/String;)V
    .locals 1

    .line 944
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static err(Ljava/lang/Throwable;)V
    .locals 5

    const-string v0, "ERROR"

    const-string v1, "M.err"

    invoke-static {v0, v1, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_1

    .line 926
    invoke-virtual {v0}, Lkl/ime/oh/I;->cic()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 928
    :cond_0
    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 929
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 931
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error! Tap this notification to save crash.txt to Download. msg="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 933
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 934
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "1. What did you do when the error occurred?\n[...]\n\n2. Can the error be reproduced, or was is a one-time occurrence?\n[...]\n\n3. How seriuos is this bug?\n[Very serious / Not serious, I can still use it]\n-------\n\n\n"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 936
    invoke-static {}, Lkl/ime/oh/M;->info()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Param: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/M;->lw:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\npc:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-char v4, v4, Lkl/ime/oh/I;->pc:C

    .line 937
    invoke-static {v4}, Lkl/ime/oh/M;->ch(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nppc:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-char v4, v4, Lkl/ime/oh/I;->ppc:C

    invoke-static {v4}, Lkl/ime/oh/M;->ch(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 934
    invoke-static {v1, p0, v0}, Lkl/ime/go/ModernKit;->crashFileIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const/4 v0, 0x1

    .line 931
    invoke-static {v1, v2, p0, v0}, Lkl/ime/oh/M;->noti(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Z)V

    const/4 p0, 0x0

    sput-object p0, Lkl/ime/oh/M;->lw:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method

.method public static fi()Landroid/content/Intent;
    .locals 1

    const-string v0, "https://translate.google.com"

    invoke-static {v0}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method static g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p0, "benQ only"

    .line 195
    invoke-static {p0}, Lkl/ime/oh/M;->err(Ljava/lang/String;)V

    return-object p1
.end method

.method public static getAppUsableScreenSize(Landroid/content/Context;)Landroid/graphics/Point;
    .locals 1

    const-string v0, "window"

    .line 1123
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 1124
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 1125
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 1126
    invoke-virtual {p0, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    return-object v0
.end method

.method public static gsb()Ljava/lang/StringBuilder;
    .locals 2

    sget-object v0, Lkl/ime/oh/M;->sb:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 736
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    sget-object v0, Lkl/ime/oh/M;->sb:Ljava/lang/StringBuilder;

    return-object v0
.end method

.method public static hp(Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    .line 647
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://hanwriting.blogspot.com/p/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static hw()Z
    .locals 1

    sget-object v0, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    .line 714
    invoke-virtual {v0}, Lkl/ime/oh/L;->hw()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static hwok()Z
    .locals 1

    sget-object v0, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    if-eqz v0, :cond_0

    .line 721
    invoke-virtual {v0}, Lkl/ime/oh/H;->isOK()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static hws()Z
    .locals 1

    .line 728
    invoke-static {}, Lkl/ime/oh/M;->hw()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-virtual {v0}, Lkl/ime/oh/H;->iss()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static info()Ljava/lang/String;
    .locals 5

    const-string v0, " x "

    const-string v1, "Info:\n\nVersion: "

    :try_start_0
    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 955
    invoke-virtual {v2}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 956
    invoke-virtual {v3}, Lkl/ime/oh/I;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 955
    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 957
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 968
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nLanguage: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    .line 969
    invoke-virtual {v1}, Lkl/ime/oh/LC;->ts0()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nlayout: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    .line 971
    invoke-virtual {v1, v4}, Lkl/ime/oh/L;->nm(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nMode: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->mM:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\nDensityDpi: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\nDensity: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\nscaledDensity: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\ndpis: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->xdpi:F

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->ydpi:F

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\npixels: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\ncurrent size: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->mW:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mH:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\nsystem dir: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 993
    iget-object v0, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-nez v0, :cond_0

    const-string v0, "ic=null\n"

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "App: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nAndroid: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nModel: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nManufacturer: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nID: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build;->ID:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1000
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1001
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static init()Landroid/view/View;
    .locals 2

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_0

    .line 743
    invoke-virtual {v0}, Lkl/ime/oh/V;->d()V

    .line 744
    :cond_0
    new-instance v0, Lkl/ime/oh/V;

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-direct {v0, v1}, Lkl/ime/oh/V;-><init>(Landroid/content/Context;)V

    sput-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    .line 747
    iget-object v0, v0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    return-object v0
.end method

.method public static jb()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static l([I)Ljava/lang/String;
    .locals 6

    .line 341
    array-length v0, p0

    const-string v1, ""

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 345
    aget v3, p0, v2

    .line 346
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v3, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "L\'"

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v3, "\'"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static l(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lkl/ime/oh/M;->d:Z

    if-eqz v0, :cond_0

    const-string v0, "OKbd"

    .line 255
    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static l(Ljava/lang/String;Landroid/graphics/Rect;)V
    .locals 1

    .line 319
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": t:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " l:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " b:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " r:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 321
    invoke-static {p0}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    return-void
.end method

.method public static l(Ljava/lang/String;Landroid/graphics/RectF;)V
    .locals 1

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": t:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " l:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " b:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " r:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/graphics/RectF;->right:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 327
    invoke-static {p0}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    return-void
.end method

.method public static l(Ljava/lang/String;[C)V
    .locals 4

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_0

    .line 274
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "null"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 276
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-char v2, p1, v1

    .line 279
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p0, "\', "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 281
    :cond_1
    :goto_1
    invoke-static {p0}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    return-void
.end method

.method public static l(Ljava/lang/String;[I)V
    .locals 4

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_0

    .line 261
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "null"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 263
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p1, v1

    .line 266
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " | "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-char p0, v2

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p0, ", "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 268
    :cond_1
    :goto_1
    invoke-static {p0}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    return-void
.end method

.method public static l(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 4

    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_0

    .line 288
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "null"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 290
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 293
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\', "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 295
    :cond_1
    :goto_1
    invoke-static {p0}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    return-void
.end method

.method public static l(Ljava/lang/Throwable;)V
    .locals 2

    const-string v0, "ERROR"

    const-string v1, "M.l"

    invoke-static {v0, v1, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 93
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static l2(Ljava/lang/String;[II)V
    .locals 0

    .line 299
    invoke-static {p0, p1, p2}, Lkl/ime/oh/M;->l3(Ljava/lang/String;[II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    return-void
.end method

.method public static l3(Ljava/lang/String;[II)Ljava/lang/String;
    .locals 7

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_0

    .line 74
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "null"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 76
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    aget v3, p1, v1

    const v4, 0xffff

    if-le v3, v4, :cond_1

    .line 78
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "0x10000+"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 80
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p0, 0x1

    if-ge v3, p0, :cond_2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_1

    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "L\'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v3, v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v3, "\'"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/2addr v2, p0

    if-le v2, p2, :cond_3

    move-object p0, v3

    goto :goto_2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    move-object p0, v3

    goto :goto_0

    :cond_4
    :goto_2
    return-object p0
.end method

.method public static l3(Ljava/lang/String;[III)V
    .locals 4

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_0

    .line 306
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "null"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_3

    mul-int v1, p2, p3

    add-int/2addr v1, v0

    .line 309
    aget v1, p1, v1

    const v2, 0xffff

    if-le v1, v2, :cond_1

    .line 311
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "0x10000+"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 313
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p0, 0x1

    if-ge v1, p0, :cond_2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "L\'"

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v1, v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 315
    :cond_3
    :goto_2
    invoke-static {p0}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    return-void
.end method

.method public static le(Ljava/lang/String;)V
    .locals 3

    const-string v0, ""

    if-eqz p0, :cond_0

    :try_start_0
    const-string v1, "\"123\""

    const-string v2, "\"num\""

    .line 1033
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\ufeff"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u00a0"

    .line 1034
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 1032
    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "+"

    const-string v2, "%20"

    .line 1035
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1037
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 1039
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://ok-layout.appspot.com/le.html?"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_0
    const-string p0, "http://ok-layout.appspot.com/le.html"

    .line 1041
    :goto_1
    invoke-static {p0}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    invoke-static {p0}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    return-void
.end method

.method static lw(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lkl/ime/oh/M;->lw:Ljava/lang/String;

    return-void
.end method

.method public static msg(Landroid/content/Context;I)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 581
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static msg(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 586
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static msg(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 591
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static nbh()I
    .locals 2

    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    .line 1154
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41f00000    # 30.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public static ni()V
    .locals 2

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string v1, "feature not ready"

    .line 770
    invoke-static {v0, v1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static noti(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Z)V
    .locals 0

    .line 570
    :try_start_0
    invoke-static {p0, p1, p2}, Lkl/ime/oh/M;->noti1(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/content/Intent;)V

    if-eqz p3, :cond_0

    .line 572
    invoke-static {p0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 575
    :catchall_0
    invoke-static {p0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static noti1(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/content/Intent;)V
    .locals 7

    const-string v0, "notification"

    .line 596
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v1, 0x1

    if-nez p1, :cond_0

    .line 598
    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    goto :goto_0

    :cond_0
    const/16 v2, 0x10

    .line 604
    invoke-static {v2}, Lkl/ime/oh/Old;->api(I)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    const v3, 0x4800000

    # GOK: crash notification tap writes Download/crash.txt via receiver,
    # no longer opens Honso Gmail.
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    const-string v5, "kl.ime.go.CRASH_FILE"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :gok_noti_activity

    invoke-static {p0, v2, p2, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    goto :gok_noti_done

    :gok_noti_activity
    invoke-static {p0, v2, p2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    :gok_noti_done

    .line 606
    # P1-4: create channel (API 26+) and build with it
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v4, v5, :p14_legacy_builder

    new-instance v4, Landroid/app/NotificationChannel;

    const-string v5, "gokeyboard"

    sget v6, Lkl/ime/oh/R$string;->app_name:I

    invoke-virtual {p0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x3

    invoke-direct {v4, v5, v6, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :p14_builder_done

    :p14_legacy_builder
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :p14_builder_done

    .line 608
    sget v3, Lkl/ime/oh/R$string;->app_name:I

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 610
    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 611
    sget p0, Lkl/ime/oh/R$drawable;->ic_launcher:I

    invoke-virtual {v2, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 612
    invoke-virtual {v2, p2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 613
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    const/16 p0, 0x64

    .line 615
    invoke-virtual {v2, p0}, Landroid/app/Notification$Builder;->setNumber(I)Landroid/app/Notification$Builder;

    .line 616
    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 617
    invoke-virtual {v2}, Landroid/app/Notification$Builder;->getNotification()Landroid/app/Notification;

    move-result-object p0

    const/16 p1, 0xb

    .line 618
    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static np()V
    .locals 1

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 882
    invoke-static {v0}, Lkl/ime/oh/M;->pi1(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {v0}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    return-void
.end method

.method public static nz(I)V
    .locals 0

    if-nez p0, :cond_0

    const-string p0, "NZ"

    .line 243
    invoke-static {p0}, Lkl/ime/oh/M;->err(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private oic(I)V
    .locals 2

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string p1, "support-honso-multiling-o-keyboard.html"

    .line 503
    invoke-static {p1}, Lkl/ime/oh/M;->hp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_1
    iget-object p1, p0, Lkl/ime/oh/M;->lv1:Landroid/widget/ListView;

    const/16 v0, 0x8

    .line 489
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object p1, p0, Lkl/ime/oh/M;->lv2:Landroid/view/View;

    const/4 v0, 0x0

    .line 490
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lkl/ime/oh/M;->ev:Landroid/widget/MultiAutoCompleteTextView;

    .line 491
    invoke-virtual {p1}, Landroid/widget/MultiAutoCompleteTextView;->requestFocus()Z

    const-string p1, "input_method"

    .line 493
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object v0, p0, Lkl/ime/oh/M;->ev:Landroid/widget/MultiAutoCompleteTextView;

    const/4 v1, 0x1

    .line 494
    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    goto :goto_0

    .line 486
    :pswitch_2
    const-class p1, Lkl/ime/oh/SA;

    invoke-static {p0, p1}, Lkl/ime/oh/K;->l(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0

    .line 468
    :pswitch_3
    invoke-static {}, Lkl/ime/oh/M;->pp()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0

    .line 483
    :pswitch_4
    invoke-static {}, Lkl/ime/oh/M;->um()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0

    .line 471
    :pswitch_5
    invoke-static {p0}, Lkl/ime/oh/M;->pi(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0

    .line 480
    :pswitch_6
    invoke-static {p0}, Lkl/ime/oh/M;->en(Landroid/content/Context;)V

    goto :goto_0

    .line 474
    :pswitch_7
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.INPUT_METHOD_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "Error: Something wrong. However, you can set it up manually. Please read the FAQ and let developer know about this."

    invoke-static {p0, p1, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static pi(Landroid/content/Context;)Landroid/content/Intent;
    .locals 2

    .line 840
    invoke-static {p0}, Lkl/ime/oh/M;->st(Landroid/content/Context;)C

    move-result p0

    const/16 v0, 0x66

    if-eq p0, v0, :cond_1

    const/16 v0, 0x74

    if-eq p0, v0, :cond_0

    const-string p0, "http://hanwriting.blogspot.com/2015/08/direct-links-to-all-language-plugins.html"

    .line 852
    invoke-static {p0}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "tplg.html"

    .line 842
    invoke-static {p0}, Lkl/ime/oh/M;->hp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    .line 844
    :cond_1
    new-instance p0, Landroid/content/Intent;

    const-string v0, "com.fuhu.appzone.SHOWAPP"

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    .line 845
    invoke-virtual {v0}, Lkl/ime/oh/LC;->pn()Ljava/lang/String;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method public static pi1(Landroid/content/Context;)Landroid/content/Intent;
    .locals 2

    .line 860
    invoke-static {p0}, Lkl/ime/oh/M;->st(Landroid/content/Context;)C

    move-result p0

    const/16 v0, 0x66

    if-eq p0, v0, :cond_1

    const/16 v0, 0x74

    if-eq p0, v0, :cond_0

    sget-object p0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    .line 873
    invoke-virtual {p0}, Lkl/ime/oh/K;->url()Landroid/content/Intent;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "tplg.html"

    .line 862
    invoke-static {p0}, Lkl/ime/oh/M;->hp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    .line 864
    :cond_1
    new-instance p0, Landroid/content/Intent;

    const-string v0, "com.fuhu.appzone.SHOWAPP"

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    .line 865
    invoke-virtual {v0}, Lkl/ime/oh/LC;->pn()Ljava/lang/String;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method public static pie()Z
    .locals 1

    const/16 v0, 0x1a

    .line 1119
    invoke-static {v0}, Lkl/ime/oh/Old;->api(I)Z

    move-result v0

    return v0
.end method

.method public static pp()Landroid/content/Intent;
    .locals 1

    const-string v0, "https://hanwriting.blogspot.com/2019/12/privacy-policy-for-multiling-keyboard.html"

    .line 670
    invoke-static {v0}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method static sa(Landroid/content/Intent;)V
    .locals 2

    if-eqz p0, :cond_0

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string v1, "Error: open webpage"

    .line 1008
    invoke-static {v0, p0, v1}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    :cond_0
    return-void
.end method

.method public static sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    if-nez p1, :cond_1

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1, v0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_4

    :cond_2
    if-eqz p2, :cond_3

    invoke-static {p0, p2}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    :cond_3
    const/4 p0, 0x0

    return p0

    :cond_4
    const/high16 v0, 0x10000000

    .line 758
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 759
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    instance-of v0, p1, Landroid/content/ActivityNotFoundException;

    if-nez v0, :cond_5

    .line 762
    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :cond_5
    if-eqz p2, :cond_6

    .line 763
    invoke-static {p0, p2}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static sime(Landroid/content/Context;)V
    .locals 2

    const-string v0, "input_method"

    .line 1114
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v0, 0x0

    const/4 v1, 0x2

    .line 1115
    invoke-virtual {p0, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method public static st(Landroid/content/Context;)C
    .locals 1

    sget-char v0, Lkl/ime/oh/M;->st:C

    if-nez v0, :cond_2

    const-string v0, "com.skt.skaf.A000Z00040"

    .line 781
    invoke-static {p0, v0}, Lkl/ime/oh/I;->cpc(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 p0, 0x74

    sput-char p0, Lkl/ime/oh/M;->st:C

    goto :goto_0

    :cond_0
    const-string v0, "com.fuhu.appzone"

    .line 783
    invoke-static {p0, v0}, Lkl/ime/oh/I;->cpc(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_1

    const/16 p0, 0x66

    sput-char p0, Lkl/ime/oh/M;->st:C

    goto :goto_0

    :cond_1
    const/16 p0, 0x67

    sput-char p0, Lkl/ime/oh/M;->st:C

    :cond_2
    :goto_0
    sget-char p0, Lkl/ime/oh/M;->st:C

    return p0
.end method

.method public static t(Ljava/lang/String;)V
    .locals 0

    .line 352
    invoke-static {p0}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    .line 353
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private test()V
    .locals 3

    .line 216
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.speech.extra.LANGUAGE"

    const-string v2, "ko"

    .line 217
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    .line 218
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.speech.extra.PROMPT"

    const-string v2, "Speak now"

    .line 220
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0xa

    .line 222
    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/M;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public static trans(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 912
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://translate.google.com/#view=home&op=translate&sl=es&tl=en&text="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "?"

    const-string v2, "%3F"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "\n"

    const-string v2, "%0d"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "Error"

    invoke-static {p0, p1, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    return-void
.end method

.method public static um()Landroid/content/Intent;
    .locals 1

    const-string v0, "http://hanwriting.blogspot.com/p/multiling-o-keyboard-users-manual.html"

    .line 1110
    invoke-static {v0}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static wp(Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    .line 664
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p0, 0x10000000

    .line 665
    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    return-object v0
.end method

.method public static ws(Ljava/lang/CharSequence;)Landroid/content/Intent;
    .locals 0

    invoke-static {p0}, Lkl/ime/go/ModernKit;->createGoogleSearchIntent(Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 204
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onActivityResult:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    const-string p1, "android.speech.extra.RESULTS"

    .line 207
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    const/4 p2, 0x0

    .line 209
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p2, p3, :cond_0

    .line 210
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "results "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lkl/ime/oh/M;->l(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->handleBackPressed(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/M;->lv1:Landroid/widget/ListView;

    if-nez v0, :cond_1

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void

    .line 366
    :cond_1
    invoke-virtual {v0}, Landroid/widget/ListView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 367
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/M;->lv1:Landroid/widget/ListView;

    const/4 v1, 0x0

    .line 369
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lkl/ime/oh/M;->lv2:Landroid/view/View;

    const/16 v1, 0x8

    .line 370
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 376
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 395
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    # R5: edge-to-edge system-bar insets (Android 15+)
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->gokApplySystemBarInsets(Landroid/app/Activity;)V

    # Item 6: predictive back (API 33+ callback, guarded inside)
    invoke-static {p0}, Lkl/ime/go/PredictiveBack;->register(Landroid/app/Activity;)V

    .line 397
    invoke-virtual {p0}, Lkl/ime/oh/M;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/S;->init(Landroid/content/Context;)V

    invoke-static {p0}, Lkl/ime/go/ModernKit;->setupModernHome(Landroid/app/Activity;)V

    invoke-static {p0}, Lkl/ime/oh/M;->gokRequestNotificationPermission(Landroid/app/Activity;)V

    return-void

    .line 398
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v0, "V.dt"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lkl/ime/oh/S;->g(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    const p1, 0x103012b

    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->setTheme(I)V

    .line 400
    :cond_0
    sget p1, Lkl/ime/oh/R$layout;->m:I

    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->setContentView(I)V

    .line 401
    sget p1, Lkl/ime/oh/R$id;->lv:I

    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lkl/ime/oh/M;->lv1:Landroid/widget/ListView;

    .line 402
    sget p1, Lkl/ime/oh/R$id;->lv2:I

    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/M;->lv2:Landroid/view/View;

    .line 403
    sget p1, Lkl/ime/oh/R$id;->ev:I

    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/MultiAutoCompleteTextView;

    iput-object p1, p0, Lkl/ime/oh/M;->ev:Landroid/widget/MultiAutoCompleteTextView;

    .line 419
    sget p1, Lkl/ime/oh/R$string;->sg:I

    .line 420
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget p1, Lkl/ime/oh/R$string;->sg2:I

    .line 421
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget p1, Lkl/ime/oh/R$string;->sg3:I

    .line 422
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget p1, Lkl/ime/oh/R$string;->sg4:I

    .line 423
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget p1, Lkl/ime/oh/R$string;->sg5:I

    .line 424
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget p1, Lkl/ime/oh/R$string;->sg1:I

    .line 425
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getString(I)Ljava/lang/String;

    move-result-object v5

    sget p1, Lkl/ime/oh/R$string;->sts:I

    .line 426
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget p1, Lkl/ime/oh/R$string;->sg6:I

    .line 427
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getString(I)Ljava/lang/String;

    move-result-object v7

    sget p1, Lkl/ime/oh/R$string;->mbs:I

    .line 428
    invoke-virtual {p0, p1}, Lkl/ime/oh/M;->getString(I)Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object p1

    .line 436
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x1090003

    const v2, 0x1020014

    invoke-direct {v0, p0, v1, v2, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;II[Ljava/lang/Object;)V

    iget-object p1, p0, Lkl/ime/oh/M;->lv1:Landroid/widget/ListView;

    .line 440
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Lkl/ime/oh/M;->lv1:Landroid/widget/ListView;

    .line 442
    new-instance v0, Lkl/ime/oh/M$1;

    invoke-direct {v0, p0}, Lkl/ime/oh/M$1;-><init>(Lkl/ime/oh/M;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 552
    invoke-virtual {p0}, Lkl/ime/oh/M;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    sget v1, Lkl/ime/oh/R$menu;->m:I

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    .line 558
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    sget v0, Lkl/ime/oh/R$id;->hf:I

    if-ne p1, v0, :cond_0

    const-string p1, "https://plus.google.com/communities/107644390494533535449"

    .line 562
    invoke-static {p1}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onResume()V
    .locals 0

    .line 385
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lkl/ime/go/ModernKit;->refreshHomeIfThemeChanged(Landroid/app/Activity;)V

    return-void
.end method


.method static gokRequestNotificationPermission(Landroid/app/Activity;)V
    .locals 3

    # P1-4: POST_NOTIFICATIONS runtime request (API 33+), launcher only
    if-eqz p0, :p14_req_done

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :p14_req_done

    :try_start_p14_req
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :p14_req_done

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/16 v0, 0x193

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_p14_req
    .catchall {:try_start_p14_req .. :try_end_p14_req} :catch_p14_req

    :p14_req_done
    return-void

    :catch_p14_req
    move-exception v0

    return-void
.end method
