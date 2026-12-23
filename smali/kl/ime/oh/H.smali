.class public Lkl/ime/oh/H;
.super Ljava/lang/Object;
.source "H.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/H$EMode;,
        Lkl/ime/oh/H$KanjiBoard;,
        Lkl/ime/oh/H$Candy;,
        Lkl/ime/oh/H$EState;
    }
.end annotation


# static fields
.field private static final DoneRec:I = 0x0

.field public static final eMaxPt:I = 0x640

.field static fhch:I = 0x0

.field static final hl:Ljava/lang/String; = "\u200b\u2193\u4e0b\u8f09\u4e2d\u6587\u63d2\u4ef6\u2193\nDownload Chinese plugin"

.field public static hwt:I = 0x12c

.field static p:Landroid/graphics/Paint;

.field static p2:Landroid/graphics/Paint;


# instance fields
.field public candy:Lkl/ime/oh/H$Candy;

.field private defChr:[C

.field private fm2:Landroid/graphics/Paint$FontMetrics;

.field private fm4:Landroid/graphics/Paint$FontMetrics;

.field private hRefresh:Landroid/os/Handler;

.field public hwF:I

.field m1:Ljava/lang/reflect/Method;

.field m2:Ljava/lang/reflect/Method;

.field m3:Ljava/lang/reflect/Method;

.field m4:Ljava/lang/reflect/Method;

.field m5:Ljava/lang/reflect/Method;

.field private mBitmapPaint:Landroid/graphics/Paint;

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mTargetScrollX:I

.field private mTargetScrollY:I

.field private mode:Lkl/ime/oh/H$EMode;

.field public n:I

.field private nPad:I

.field old:Z

.field private p3:Landroid/graphics/Paint;

.field private p4:Landroid/graphics/Paint;

.field private pi:I

.field private pt:[F

.field private rt:Landroid/graphics/Rect;

.field private sPad:I

.field state:Lkl/ime/oh/H$EState;

.field private sug:[Ljava/lang/String;

.field private thread:Ljava/lang/Thread;

.field private xRem:F

.field private yRem:F

.field private yb:[Lkl/ime/oh/H$KanjiBoard;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 452
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkl/ime/oh/H;->p:Landroid/graphics/Paint;

    .line 453
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 735
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 431
    new-instance v0, Lkl/ime/oh/H$Candy;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lkl/ime/oh/H$Candy;-><init>(Lkl/ime/oh/H;Lkl/ime/oh/H$1;)V

    iput-object v0, p0, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    const/16 v0, 0xff

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    const/4 v0, 0x1

    iput v0, p0, Lkl/ime/oh/H;->nPad:I

    const/4 v2, 0x0

    iput v2, p0, Lkl/ime/oh/H;->sPad:I

    iput-boolean v2, p0, Lkl/ime/oh/H;->old:Z

    .line 456
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lkl/ime/oh/H;->p3:Landroid/graphics/Paint;

    .line 457
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lkl/ime/oh/H;->p4:Landroid/graphics/Paint;

    .line 469
    sget-object v3, Lkl/ime/oh/H$EMode;->eNull:Lkl/ime/oh/H$EMode;

    iput-object v3, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    iput-object v1, p0, Lkl/ime/oh/H;->pt:[F

    const/4 v1, 0x2

    new-array v3, v1, [C

    fill-array-data v3, :array_0

    iput-object v3, p0, Lkl/ime/oh/H;->defChr:[C

    .line 651
    new-instance v3, Landroid/view/GestureDetector;

    new-instance v4, Lkl/ime/oh/H$1;

    invoke-direct {v4, p0}, Lkl/ime/oh/H$1;-><init>(Lkl/ime/oh/H;)V

    invoke-direct {v3, v4}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v3, p0, Lkl/ime/oh/H;->mGestureDetector:Landroid/view/GestureDetector;

    .line 692
    new-instance v3, Lkl/ime/oh/H$2;

    invoke-direct {v3, p0}, Lkl/ime/oh/H$2;-><init>(Lkl/ime/oh/H;)V

    iput-object v3, p0, Lkl/ime/oh/H;->hRefresh:Landroid/os/Handler;

    .line 726
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    iput-object v3, p0, Lkl/ime/oh/H;->rt:Landroid/graphics/Rect;

    .line 954
    sget-object v3, Lkl/ime/oh/H$EState;->eHibernate:Lkl/ime/oh/H$EState;

    iput-object v3, p0, Lkl/ime/oh/H;->state:Lkl/ime/oh/H$EState;

    const/16 v3, 0x643

    new-array v3, v3, [F

    iput-object v3, p0, Lkl/ime/oh/H;->pt:[F

    iput v2, p0, Lkl/ime/oh/H;->pi:I

    const/high16 v4, -0x40800000    # -1.0f

    aput v4, v3, v2

    .line 741
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lkl/ime/oh/H;->mBitmapPaint:Landroid/graphics/Paint;

    sget-object v1, Lkl/ime/oh/H;->p:Landroid/graphics/Paint;

    .line 743
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lkl/ime/oh/H;->p:Landroid/graphics/Paint;

    .line 745
    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v2, v2

    const/high16 v3, 0x40400000    # 3.0f

    mul-float v2, v2, v3

    const/high16 v3, 0x43800000    # 256.0f

    div-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    const/4 v2, -0x1

    .line 753
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    .line 754
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v0, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    .line 755
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    .line 756
    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/H;->fm2:Landroid/graphics/Paint$FontMetrics;

    iget-object v0, p0, Lkl/ime/oh/H;->p3:Landroid/graphics/Paint;

    .line 758
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lkl/ime/oh/H;->p3:Landroid/graphics/Paint;

    const/4 v1, 0x0

    .line 759
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lkl/ime/oh/H;->p3:Landroid/graphics/Paint;

    const/high16 v1, 0x44000000    # 512.0f

    .line 760
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lkl/ime/oh/H;->p4:Landroid/graphics/Paint;

    .line 765
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lkl/ime/oh/H;->p4:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    .line 766
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lkl/ime/oh/H;->p4:Landroid/graphics/Paint;

    .line 769
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v0, -0x8

    .line 793
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 794
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lkl/ime/oh/H;->thread:Ljava/lang/Thread;

    .line 796
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :array_0
    .array-data 2
        0x6f22s
        0x66f8s
    .end array-data
.end method

.method private static InRange(CCC)Z
    .locals 0

    if-gt p0, p1, :cond_0

    if-gt p1, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static IsAsciiPunct(C)Z
    .locals 2

    const/16 v0, 0x20

    const/16 v1, 0x7e

    .line 610
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lkl/ime/oh/H;->IsEnglish(C)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lkl/ime/oh/H;->IsHWDigit(C)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static IsBopomofoAll(C)Z
    .locals 2

    const/16 v0, 0x3100

    const/16 v1, 0x312f

    .line 561
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method static IsCJKPunct(C)Z
    .locals 2

    const/16 v0, 0x3000

    const/16 v1, 0x303f

    .line 606
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/H;->IsFWAscii(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static IsCJamu(C)Z
    .locals 2

    const/16 v0, 0x3130

    const/16 v1, 0x318f

    .line 573
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method private static IsEnclosed(C)Z
    .locals 2

    const/16 v0, 0x3200

    const/16 v1, 0x32fe

    .line 598
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method static IsEnglish(C)Z
    .locals 1

    .line 618
    invoke-static {p0}, Lkl/ime/oh/H;->IsHWUpper(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/H;->IsHWLower(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static IsFWAscii(C)Z
    .locals 2

    const v0, 0xff01

    const v1, 0xff5e

    .line 602
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method private static IsHWAscii(C)Z
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0xff

    .line 594
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method static IsHWDigit(C)Z
    .locals 2

    const/16 v0, 0x30

    const/16 v1, 0x39

    .line 582
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method private static IsHWLower(C)Z
    .locals 2

    const/16 v0, 0x61

    const/16 v1, 0x7a

    .line 590
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method private static IsHWUpper(C)Z
    .locals 2

    const/16 v0, 0x41

    const/16 v1, 0x5a

    .line 586
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method static IsHangul(C)Z
    .locals 2

    const v0, 0xac00

    const v1, 0xd7af

    .line 565
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method static IsHangulAll(C)Z
    .locals 1

    .line 577
    invoke-static {p0}, Lkl/ime/oh/H;->IsCJamu(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/H;->IsJamu(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/H;->IsHangul(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static IsHiragana(C)Z
    .locals 2

    const/16 v0, 0x3040

    const/16 v1, 0x309f

    .line 553
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method private static IsJamu(C)Z
    .locals 2

    const/16 v0, 0x1100

    const/16 v1, 0x11ff

    .line 569
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method private static IsKatakana(C)Z
    .locals 2

    const/16 v0, 0x30a0

    const/16 v1, 0x30ff

    .line 557
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method static IsPunct(C)Z
    .locals 1

    .line 614
    invoke-static {p0}, Lkl/ime/oh/H;->IsCJKPunct(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/H;->IsAsciiPunct(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static synthetic access$100(Lkl/ime/oh/H;[CCC)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 66
    invoke-direct {p0, p1, p2, p3}, Lkl/ime/oh/H;->convert([CCC)V

    return-void
.end method

.method static synthetic access$1000(Lkl/ime/oh/H;)[Lkl/ime/oh/H$KanjiBoard;
    .locals 0

    .line 66
    iget-object p0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    return-object p0
.end method

.method static synthetic access$1200(C)I
    .locals 0

    .line 66
    invoke-static {p0}, Lkl/ime/oh/H;->charColor(C)I

    move-result p0

    return p0
.end method

.method static synthetic access$1416(Lkl/ime/oh/H;F)I
    .locals 1

    .line 66
    iget v0, p0, Lkl/ime/oh/H;->mTargetScrollX:I

    int-to-float v0, v0

    add-float/2addr v0, p1

    float-to-int p1, v0

    iput p1, p0, Lkl/ime/oh/H;->mTargetScrollX:I

    return p1
.end method

.method static synthetic access$1500(Lkl/ime/oh/H;)[Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lkl/ime/oh/H;->sug:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1602(Lkl/ime/oh/H;Lkl/ime/oh/H$EMode;)Lkl/ime/oh/H$EMode;
    .locals 0

    .line 66
    iput-object p1, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    return-object p1
.end method

.method static synthetic access$202(Lkl/ime/oh/H;I)I
    .locals 0

    .line 66
    iput p1, p0, Lkl/ime/oh/H;->pi:I

    return p1
.end method

.method static synthetic access$300(Lkl/ime/oh/H;)Landroid/graphics/Paint;
    .locals 0

    .line 66
    iget-object p0, p0, Lkl/ime/oh/H;->p3:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$400(Lkl/ime/oh/H;)Landroid/graphics/Paint;
    .locals 0

    .line 66
    iget-object p0, p0, Lkl/ime/oh/H;->p4:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$500(Lkl/ime/oh/H;)Landroid/graphics/Paint$FontMetrics;
    .locals 0

    .line 66
    iget-object p0, p0, Lkl/ime/oh/H;->fm4:Landroid/graphics/Paint$FontMetrics;

    return-object p0
.end method

.method static synthetic access$600(Lkl/ime/oh/H;)Landroid/graphics/Paint$FontMetrics;
    .locals 0

    .line 66
    iget-object p0, p0, Lkl/ime/oh/H;->fm2:Landroid/graphics/Paint$FontMetrics;

    return-object p0
.end method

.method static synthetic access$700(Lkl/ime/oh/H;)Landroid/graphics/Paint;
    .locals 0

    .line 66
    iget-object p0, p0, Lkl/ime/oh/H;->mBitmapPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$800(Lkl/ime/oh/H;[CC)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 66
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/H;->getYinBiao([CC)V

    return-void
.end method

.method static synthetic access$900(Lkl/ime/oh/H;)I
    .locals 0

    .line 66
    iget p0, p0, Lkl/ime/oh/H;->mTargetScrollY:I

    return p0
.end method

.method static synthetic access$902(Lkl/ime/oh/H;I)I
    .locals 0

    .line 66
    iput p1, p0, Lkl/ime/oh/H;->mTargetScrollY:I

    return p1
.end method

.method static synthetic access$916(Lkl/ime/oh/H;F)I
    .locals 1

    .line 66
    iget v0, p0, Lkl/ime/oh/H;->mTargetScrollY:I

    int-to-float v0, v0

    add-float/2addr v0, p1

    float-to-int p1, v0

    iput p1, p0, Lkl/ime/oh/H;->mTargetScrollY:I

    return p1
.end method

.method private add(FF)V
    .locals 8

    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v1, p0, Lkl/ime/oh/H;->sPad:I

    .line 889
    aget-object v0, v0, v1

    .line 891
    invoke-virtual {v0, p1}, Lkl/ime/oh/H$KanjiBoard;->X(F)F

    move-result p1

    .line 892
    invoke-virtual {v0, p2}, Lkl/ime/oh/H$KanjiBoard;->Y(F)F

    move-result p2

    iget v0, p0, Lkl/ime/oh/H;->pi:I

    const/16 v1, 0x640

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/H;->pt:[F

    .line 895
    aget v0, v1, v0

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 896
    :goto_0
    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lkl/ime/oh/H;->pt:[F

    iget v3, p0, Lkl/ime/oh/H;->pi:I

    add-int/lit8 v4, v3, 0x1

    .line 903
    aput p1, v2, v4

    const/4 v4, 0x2

    add-int/2addr v3, v4

    iput v3, p0, Lkl/ime/oh/H;->pi:I

    .line 904
    aput p2, v2, v3

    .line 905
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v1, Lkl/ime/oh/H;->p:Landroid/graphics/Paint;

    .line 906
    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v2, v2, Lkl/ime/oh/V;->co:[I

    aget v2, v2, v4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v1, p0, Lkl/ime/oh/H;->sPad:I

    .line 908
    aget-object v0, v0, v1

    invoke-static {v0}, Lkl/ime/oh/H$KanjiBoard;->access$2000(Lkl/ime/oh/H$KanjiBoard;)Landroid/graphics/Canvas;

    move-result-object v1

    iget-object v0, p0, Lkl/ime/oh/H;->pt:[F

    iget v2, p0, Lkl/ime/oh/H;->pi:I

    add-int/lit8 v3, v2, -0x3

    aget v3, v0, v3

    add-int/lit8 v4, v2, -0x2

    aget v4, v0, v4

    add-int/lit8 v5, v2, -0x1

    aget v5, v0, v5

    aget v0, v0, v2

    sget-object v6, Lkl/ime/oh/H;->p:Landroid/graphics/Paint;

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v1, p0, Lkl/ime/oh/H;->sPad:I

    .line 911
    aget-object v0, v0, v1

    invoke-static {v0}, Lkl/ime/oh/H$KanjiBoard;->access$2000(Lkl/ime/oh/H$KanjiBoard;)Landroid/graphics/Canvas;

    move-result-object v0

    iget-object v1, p0, Lkl/ime/oh/H;->pt:[F

    iget v2, p0, Lkl/ime/oh/H;->pi:I

    add-int/lit8 v3, v2, -0x1

    aget v3, v1, v3

    aget v1, v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sget-object v4, Lkl/ime/oh/H;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 912
    :goto_1
    invoke-virtual {p0}, Lkl/ime/oh/H;->invalidate()V

    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v1, p0, Lkl/ime/oh/H;->sPad:I

    .line 913
    aget-object v0, v0, v1

    invoke-virtual {v0}, Lkl/ime/oh/H$KanjiBoard;->W()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    float-to-int v1, p1

    iget-object v2, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v3, p0, Lkl/ime/oh/H;->sPad:I

    .line 914
    aget-object v2, v2, v3

    invoke-static {v2}, Lkl/ime/oh/H$KanjiBoard;->access$1100(Lkl/ime/oh/H$KanjiBoard;)I

    move-result v2

    add-int/2addr v1, v2

    float-to-int p2, p2

    int-to-float v2, v0

    cmpl-float p1, p1, v2

    if-lez p1, :cond_3

    neg-int p1, v0

    add-int/2addr p1, v1

    move v4, p1

    goto :goto_2

    :cond_3
    move v4, v1

    :goto_2
    const/16 v3, 0x64

    neg-int p1, v0

    add-int v5, p1, p2

    add-int v6, v0, v1

    add-int v7, v0, p2

    move-object v2, p0

    .line 916
    invoke-direct/range {v2 .. v7}, Lkl/ime/oh/H;->postInvalidateDelayed(IIIII)V

    return-void

    :catchall_0
    move-exception p1

    .line 905
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method static bits()I
    .locals 2

    .line 1024
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v0, v0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    const/16 v0, 0x31

    goto :goto_0

    :sswitch_0
    const/16 v0, 0x29

    goto :goto_0

    :sswitch_1
    const/16 v0, 0x61

    goto :goto_0

    :sswitch_2
    const/16 v0, 0x120

    goto :goto_0

    :sswitch_3
    const/16 v0, 0x23

    goto :goto_0

    :sswitch_4
    const/16 v0, 0x25

    :goto_0
    return v0

    :sswitch_data_0
    .sparse-switch
        0x616a -> :sswitch_4
        0x6f6b -> :sswitch_3
        0x6e6961 -> :sswitch_4
        0x757972 -> :sswitch_4
        0x4759687a -> :sswitch_2
        0x5059687a -> :sswitch_2
        0x5950687a -> :sswitch_1
        0x5959687a -> :sswitch_2
        0x595a687a -> :sswitch_0
    .end sparse-switch
.end method

.method private static charColor(C)I
    .locals 1

    .line 629
    invoke-static {p0}, Lkl/ime/oh/H;->IsBopomofoAll(C)Z

    move-result v0

    if-eqz v0, :cond_0

    const p0, -0xaa0001

    goto/16 :goto_0

    .line 631
    :cond_0
    invoke-static {p0}, Lkl/ime/oh/H;->IsHiragana(C)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p0, -0x4500

    goto :goto_0

    .line 634
    :cond_1
    invoke-static {p0}, Lkl/ime/oh/H;->IsKatakana(C)Z

    move-result v0

    if-eqz v0, :cond_2

    const p0, -0x880384

    goto :goto_0

    .line 635
    :cond_2
    invoke-static {p0}, Lkl/ime/oh/H;->IsCJKPunct(C)Z

    move-result v0

    if-eqz v0, :cond_3

    const p0, -0x337701

    goto :goto_0

    .line 636
    :cond_3
    invoke-static {p0}, Lkl/ime/oh/H;->IsEnclosed(C)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 p0, -0xef

    goto :goto_0

    .line 639
    :cond_4
    invoke-static {p0}, Lkl/ime/oh/H;->IsHangulAll(C)Z

    move-result v0

    if-eqz v0, :cond_5

    const/16 p0, -0x11bc

    goto :goto_0

    .line 640
    :cond_5
    invoke-static {p0}, Lkl/ime/oh/H;->IsHWDigit(C)Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 p0, -0x5164

    goto :goto_0

    .line 641
    :cond_6
    invoke-static {p0}, Lkl/ime/oh/H;->IsHWUpper(C)Z

    move-result v0

    if-eqz v0, :cond_7

    const p0, -0x5500bc

    goto :goto_0

    .line 642
    :cond_7
    invoke-static {p0}, Lkl/ime/oh/H;->IsHWLower(C)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 p0, -0x33ab

    goto :goto_0

    .line 643
    :cond_8
    invoke-static {p0}, Lkl/ime/oh/H;->IsHWAscii(C)Z

    move-result v0

    if-eqz v0, :cond_9

    const p0, -0x110001

    goto :goto_0

    .line 644
    :cond_9
    invoke-static {p0}, Lkl/ime/oh/H;->isH(C)Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, -0x1

    goto :goto_0

    :cond_a
    const p0, -0x111112

    :goto_0
    return p0
.end method

.method private convert([CCC)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    iget-object v0, p0, Lkl/ime/oh/H;->m3:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    .line 1214
    invoke-virtual {p0}, Lkl/ime/oh/H;->getHW()V

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/H;->m3:Ljava/lang/reflect/Method;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    .line 1215
    invoke-static {p2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x2

    invoke-static {p3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private getYinBiao([CC)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 1221
    invoke-static {p2}, Lkl/ime/oh/H;->isH(C)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/H;->m4:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    .line 1223
    invoke-virtual {p0}, Lkl/ime/oh/H;->getHW()V

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/H;->m4:Ljava/lang/reflect/Method;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    .line 1224
    invoke-static {p2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method private howFarY(F)F
    .locals 1

    iget v0, p0, Lkl/ime/oh/H;->yRem:F

    sub-float/2addr v0, p1

    .line 1447
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    return p1
.end method

.method static isH(C)Z
    .locals 2

    const/16 v0, 0x3400

    const v1, 0x9fff

    .line 622
    invoke-static {v0, p0, v1}, Lkl/ime/oh/H;->InRange(CCC)Z

    move-result p0

    return p0
.end method

.method public static isKana(C)Z
    .locals 1

    .line 1568
    invoke-static {p0}, Lkl/ime/oh/H;->IsHiragana(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/H;->IsKatakana(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private pgDown(I)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    .line 852
    invoke-static {v0, p1}, Lkl/ime/oh/H$Candy;->access$1700(Lkl/ime/oh/H$Candy;I)V

    .line 853
    invoke-virtual {p0}, Lkl/ime/oh/H;->invalidate()V

    return-void
.end method

.method private postInvalidateDelayed(IIIII)V
    .locals 8

    .line 925
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    int-to-long v2, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v1 .. v7}, Lkl/ime/oh/V$V1;->postInvalidateDelayed(JIIII)V

    return-void
.end method

.method private recognize([C[FIIIIILjava/lang/String;CI)[Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    iget-object v0, p0, Lkl/ime/oh/H;->m2:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    .line 1166
    invoke-virtual {p0}, Lkl/ime/oh/H;->getHW()V

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/H;->m2:Ljava/lang/reflect/Method;

    const/16 v1, 0xa

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    .line 1168
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x4

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x5

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x6

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x7

    aput-object p8, v1, p1

    const/16 p1, 0x8

    invoke-static {p9}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p2

    aput-object p2, v1, p1

    const/16 p1, 0x9

    .line 1169
    invoke-static {p10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x0

    .line 1168
    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method private remember(FF)V
    .locals 0

    iput p1, p0, Lkl/ime/oh/H;->xRem:F

    iput p2, p0, Lkl/ime/oh/H;->yRem:F

    return-void
.end method

.method private signalAbort()V
    .locals 0

    return-void
.end method

.method private up()V
    .locals 4

    iget v0, p0, Lkl/ime/oh/H;->pi:I

    const/16 v1, 0x640

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/H;->pt:[F

    .line 933
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lkl/ime/oh/H;->pt:[F

    iget v2, p0, Lkl/ime/oh/H;->pi:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lkl/ime/oh/H;->pi:I

    const/high16 v3, -0x40800000    # -1.0f

    .line 934
    aput v3, v1, v2

    .line 935
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public clearStrokes()V
    .locals 2

    .line 1498
    :try_start_0
    sget-object v0, Lkl/ime/oh/H$EMode;->eNull:Lkl/ime/oh/H$EMode;

    iput-object v0, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lkl/ime/oh/H;->nPad:I

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    .line 1500
    aget-object v1, v1, v0

    invoke-virtual {v1}, Lkl/ime/oh/H$KanjiBoard;->clearStrokes()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1501
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/H;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 1503
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public del()Z
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/H;->mTargetScrollX:I

    iput v0, p0, Lkl/ime/oh/H;->mTargetScrollY:I

    iget v1, p0, Lkl/ime/oh/H;->pi:I

    if-lez v1, :cond_0

    .line 1488
    invoke-virtual {p0}, Lkl/ime/oh/H;->clearStrokes()V

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method getHW()V
    .locals 2

    .line 1059
    invoke-virtual {p0}, Lkl/ime/oh/H;->loadHW()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1062
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const-string v1, "\u200b\u2193\u4e0b\u8f09\u4e2d\u6587\u63d2\u4ef6\u2193\nDownload Chinese plugin"

    iput-object v1, v0, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public h()I
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    .line 1560
    iget v0, v0, Lkl/ime/oh/H$Candy;->h:I

    return v0
.end method

.method public invalidate()V
    .locals 1

    .line 921
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    return-void
.end method

.method public isOK()Z
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/H;->m1:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iss()Z
    .locals 2

    iget v0, p0, Lkl/ime/oh/H;->mTargetScrollY:I

    .line 1564
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-virtual {p0}, Lkl/ime/oh/H;->h()I

    move-result v1

    div-int/lit8 v1, v1, 0x3

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method isw()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/H;->state:Lkl/ime/oh/H$EState;

    .line 958
    sget-object v1, Lkl/ime/oh/H$EState;->eWaking:Lkl/ime/oh/H$EState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method loadHW()Z
    .locals 12

    const-string v0, "klye.hanwriting"

    const-class v1, [C

    const/4 v2, 0x0

    .line 1074
    :try_start_0
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v3}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 1076
    iget v3, v3, Landroid/content/pm/PackageInfo;->versionCode:I

    const/16 v4, 0x13

    if-ge v3, v4, :cond_0

    return v2

    .line 1080
    :cond_0
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    # P1-7: verify plugin signer (own signer or pinned Honso cert)
    invoke-static {v3, v0}, Lkl/ime/oh/H;->gokPluginSignerOk(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :p17_signer_ok

    return v2

    :p17_signer_ok

    const/4 v4, 0x3

    # P1-7: signer verified above; INCLUDE_CODE|IGNORE_SECURITY
    invoke-virtual {v3, v0, v4}, Lkl/ime/oh/I;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    .line 1082
    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v3, "klye.hanwriting.M"

    .line 1085
    invoke-virtual {v0, v3}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v3, "predict"

    new-array v5, v4, [Ljava/lang/Class;

    .line 1089
    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v2

    sget-object v6, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x2

    aput-object v6, v5, v8

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lkl/ime/oh/H;->m1:Ljava/lang/reflect/Method;

    const-string v3, "recognize"

    const/16 v5, 0xa

    new-array v5, v5, [Ljava/lang/Class;

    aput-object v1, v5, v2

    const-class v6, [F

    aput-object v6, v5, v7

    .line 1091
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v8

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v4

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x4

    aput-object v6, v5, v9

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x5

    aput-object v6, v5, v10

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x6

    aput-object v6, v5, v11

    const-class v6, Ljava/lang/String;

    const/4 v11, 0x7

    aput-object v6, v5, v11

    sget-object v6, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    const/16 v11, 0x8

    aput-object v6, v5, v11

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v11, 0x9

    aput-object v6, v5, v11

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lkl/ime/oh/H;->m2:Ljava/lang/reflect/Method;

    const-string v3, "convert"

    new-array v5, v4, [Ljava/lang/Class;

    aput-object v1, v5, v2

    .line 1094
    sget-object v6, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v8

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lkl/ime/oh/H;->m3:Ljava/lang/reflect/Method;

    const-string v3, "getYinBiao"

    new-array v5, v8, [Ljava/lang/Class;

    aput-object v1, v5, v2

    .line 1096
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    aput-object v1, v5, v7

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/H;->m4:Ljava/lang/reflect/Method;

    const-string v1, "predict2"

    new-array v3, v10, [Ljava/lang/Class;

    const-class v5, [I

    aput-object v5, v3, v2

    .line 1097
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v7

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v8

    sget-object v5, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v9

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/H;->m5:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v7

    :catchall_0
    move-exception v0

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v0}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 1108
    invoke-static {v0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    return v2
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    if-nez v0, :cond_0

    return-void

    .line 873
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, Lkl/ime/oh/H;->rt:Landroid/graphics/Rect;

    .line 874
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    .line 875
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0}, Lkl/ime/oh/H;->h()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget-object v0, p0, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    .line 877
    invoke-static {v0, p1}, Lkl/ime/oh/H$Candy;->access$1800(Lkl/ime/oh/H$Candy;Landroid/graphics/Canvas;)V

    :goto_0
    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    .line 880
    array-length v1, v0

    if-ge v2, v1, :cond_1

    .line 881
    aget-object v0, v0, v2

    invoke-static {v0, p1}, Lkl/ime/oh/H$KanjiBoard;->access$1900(Lkl/ime/oh/H$KanjiBoard;Landroid/graphics/Canvas;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 883
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 5

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_1

    .line 805
    :cond_0
    :try_start_0
    div-int/lit8 v0, p2, 0xa

    sput v0, Lkl/ime/oh/H;->fhch:I

    sget-object v1, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    int-to-float v0, v0

    .line 806
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lkl/ime/oh/H;->p4:Landroid/graphics/Paint;

    mul-int/lit8 v1, p2, 0x2

    .line 807
    div-int/lit8 v1, v1, 0x3

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lkl/ime/oh/H;->p4:Landroid/graphics/Paint;

    .line 808
    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/H;->fm4:Landroid/graphics/Paint$FontMetrics;

    mul-int/lit8 v0, p1, 0x4b

    .line 833
    div-int/lit8 v0, v0, 0x64

    iget v1, p0, Lkl/ime/oh/H;->nPad:I

    .line 836
    new-array v1, v1, [Lkl/ime/oh/H$KanjiBoard;

    iput-object v1, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lkl/ime/oh/H;->nPad:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    .line 838
    new-instance v3, Lkl/ime/oh/H$KanjiBoard;

    iget v4, p0, Lkl/ime/oh/H;->nPad:I

    sub-int/2addr v4, v1

    mul-int v4, v4, v0

    sub-int v4, p1, v4

    invoke-direct {v3, p0, v0, p2, v4}, Lkl/ime/oh/H$KanjiBoard;-><init>(Lkl/ime/oh/H;III)V

    aput-object v3, v2, v1

    iget-object v2, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    .line 841
    aget-object v2, v2, v1

    invoke-virtual {v2}, Lkl/ime/oh/H$KanjiBoard;->clearStrokes()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    .line 844
    invoke-virtual {v0, p1, p2, p3, p4}, Lkl/ime/oh/H$Candy;->onSizeChanged(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 846
    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1280
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 1281
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    .line 1286
    aget-object v3, v3, v1

    invoke-static {v3}, Lkl/ime/oh/H$KanjiBoard;->access$1100(Lkl/ime/oh/H$KanjiBoard;)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x1

    cmpg-float v3, v0, v3

    if-gez v3, :cond_1

    iget-object v3, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    sget-object v5, Lkl/ime/oh/H$EMode;->eWrite:Lkl/ime/oh/H$EMode;

    if-eq v3, v5, :cond_1

    iget-object v3, p0, Lkl/ime/oh/H;->mGestureDetector:Landroid/view/GestureDetector;

    .line 1287
    invoke-virtual {v3, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v4

    .line 1291
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-eqz v3, :cond_d

    const/4 v5, 0x2

    if-eq v3, v4, :cond_2

    if-eq v3, v5, :cond_10

    goto/16 :goto_6

    .line 1325
    :cond_2
    sget-object p1, Lkl/ime/oh/H$3;->$SwitchMap$kl$ime$oh$H$EMode:[I

    iget-object v3, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    invoke-virtual {v3}, Lkl/ime/oh/H$EMode;->ordinal()I

    move-result v3

    aget p1, p1, v3

    if-eq p1, v4, :cond_c

    if-eq p1, v5, :cond_3

    goto/16 :goto_6

    :cond_3
    :try_start_0
    iget p1, p0, Lkl/ime/oh/H;->mTargetScrollY:I

    const/16 v3, -0x21

    const/4 v5, -0x1

    if-ge p1, v3, :cond_4

    .line 1376
    invoke-direct {p0, v5}, Lkl/ime/oh/H;->pgDown(I)V

    goto/16 :goto_3

    :cond_4
    const/16 v3, 0x21

    if-le p1, v3, :cond_5

    .line 1378
    invoke-direct {p0, v4}, Lkl/ime/oh/H;->pgDown(I)V

    goto/16 :goto_3

    .line 1385
    :cond_5
    invoke-direct {p0, v2}, Lkl/ime/oh/H;->howFarY(F)F

    move-result p1

    iget-object v3, p0, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    iget v3, v3, Lkl/ime/oh/H$Candy;->cH:I

    int-to-float v3, v3

    cmpg-float p1, p1, v3

    if-gez p1, :cond_b

    iget-object p1, p0, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    float-to-int v0, v0

    float-to-int v2, v2

    .line 1386
    invoke-static {p1, v0, v2}, Lkl/ime/oh/H$Candy;->access$2200(Lkl/ime/oh/H$Candy;II)C

    move-result p1

    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v2, p0, Lkl/ime/oh/H;->sPad:I

    .line 1387
    aget-object v0, v0, v2

    invoke-static {v0}, Lkl/ime/oh/H$KanjiBoard;->access$2300(Lkl/ime/oh/H$KanjiBoard;)C

    move-result v0

    if-eq p1, v0, :cond_7

    invoke-static {p1}, Lkl/ime/oh/H;->IsHWDigit(C)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v2, p0, Lkl/ime/oh/H;->sPad:I

    .line 1390
    aget-object v0, v0, v2

    sget v2, Lkl/ime/oh/Zh;->hz:I

    invoke-static {v0, p1, v2}, Lkl/ime/oh/H$KanjiBoard;->access$2100(Lkl/ime/oh/H$KanjiBoard;CI)V

    goto :goto_1

    :cond_7
    :goto_0
    iput-boolean v1, p0, Lkl/ime/oh/H;->old:Z

    .line 1394
    :goto_1
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v0, v0, Lkl/ime/oh/L;->zt:I

    if-eq v0, v5, :cond_9

    iget-boolean v0, p0, Lkl/ime/oh/H;->old:Z

    if-eqz v0, :cond_8

    .line 1396
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->del2()V

    .line 1398
    :cond_8
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {p1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v4, v4}, Lkl/ime/oh/I;->zhps(Ljava/lang/CharSequence;IZ)Z

    goto :goto_2

    :cond_9
    iget-boolean v0, p0, Lkl/ime/oh/H;->old:Z

    if-eqz v0, :cond_a

    .line 1401
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->cs()V

    .line 1403
    :cond_a
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, p1}, Lkl/ime/oh/W;->ac(I)V

    .line 1404
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->n()V

    .line 1407
    :goto_2
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1, p0}, Lkl/ime/oh/I;->p(Ljava/lang/Object;)V

    iput-boolean v4, p0, Lkl/ime/oh/H;->old:Z

    iget-object p1, p0, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    .line 1411
    iput v1, p1, Lkl/ime/oh/H$Candy;->pg:I

    .line 1415
    invoke-virtual {p0}, Lkl/ime/oh/H;->clearStrokes()V

    .line 1416
    sget-object p1, Lkl/ime/oh/H$EMode;->eNull:Lkl/ime/oh/H$EMode;

    iput-object p1, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    .line 1421
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1426
    :cond_b
    :goto_3
    sget-object p1, Lkl/ime/oh/H$EMode;->eNull:Lkl/ime/oh/H$EMode;

    iput-object p1, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    goto :goto_6

    .line 1334
    :cond_c
    invoke-direct {p0, v0, v2}, Lkl/ime/oh/H;->add(FF)V

    .line 1335
    invoke-direct {p0}, Lkl/ime/oh/H;->up()V

    .line 1336
    invoke-virtual {p0}, Lkl/ime/oh/H;->process()V

    .line 1338
    sget-object p1, Lkl/ime/oh/H$EMode;->eNull:Lkl/ime/oh/H$EMode;

    iput-object p1, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    goto :goto_6

    :cond_d
    iput v1, p0, Lkl/ime/oh/H;->mTargetScrollX:I

    iput v1, p0, Lkl/ime/oh/H;->mTargetScrollY:I

    .line 1294
    sget-object v3, Lkl/ime/oh/H$EMode;->eWrite:Lkl/ime/oh/H$EMode;

    iput-object v3, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    .line 1295
    invoke-direct {p0, v0, v2}, Lkl/ime/oh/H;->remember(FF)V

    iget-object v3, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    .line 1296
    aget-object v3, v3, v1

    invoke-static {v3}, Lkl/ime/oh/H$KanjiBoard;->access$1100(Lkl/ime/oh/H$KanjiBoard;)I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, v0, v3

    if-gez v3, :cond_e

    .line 1298
    sget-object p1, Lkl/ime/oh/H$EMode;->eCandy:Lkl/ime/oh/H$EMode;

    iput-object p1, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    goto :goto_6

    :cond_e
    iget v3, p0, Lkl/ime/oh/H;->nPad:I

    if-le v3, v4, :cond_f

    iget-object v3, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    .line 1301
    aget-object v3, v3, v4

    invoke-static {v3}, Lkl/ime/oh/H$KanjiBoard;->access$1100(Lkl/ime/oh/H$KanjiBoard;)I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v0, v3

    if-lez v3, :cond_f

    iput v4, p0, Lkl/ime/oh/H;->sPad:I

    goto :goto_4

    :cond_f
    iput v1, p0, Lkl/ime/oh/H;->sPad:I

    .line 1309
    :cond_10
    :goto_4
    sget-object v3, Lkl/ime/oh/H$3;->$SwitchMap$kl$ime$oh$H$EMode:[I

    iget-object v5, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    invoke-virtual {v5}, Lkl/ime/oh/H$EMode;->ordinal()I

    move-result v5

    aget v3, v3, v5

    if-eq v3, v4, :cond_11

    goto :goto_6

    .line 1311
    :cond_11
    invoke-direct {p0}, Lkl/ime/oh/H;->signalAbort()V

    iput-boolean v1, p0, Lkl/ime/oh/H;->old:Z

    .line 1313
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v3

    :goto_5
    if-ge v1, v3, :cond_12

    .line 1317
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getHistoricalX(I)F

    move-result v5

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getHistoricalY(I)F

    move-result v6

    invoke-direct {p0, v5, v6}, Lkl/ime/oh/H;->add(FF)V

    add-int/lit8 v1, v1, 0x6

    goto :goto_5

    .line 1319
    :cond_12
    invoke-direct {p0, v0, v2}, Lkl/ime/oh/H;->add(FF)V

    :goto_6
    return v4
.end method

.method public predict2([IIICI)[Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lkl/ime/oh/H;->m5:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    .line 1194
    invoke-virtual {p0}, Lkl/ime/oh/H;->loadHW()Z

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/H;->m5:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 1196
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string v3, "\u8acb\u66f4\u65b0\u63d2\u4ef6"

    const-string v4, "hw.html"

    invoke-static {v4}, Lkl/ime/oh/M;->hp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    invoke-static {v1, v3, v4, v2}, Lkl/ime/oh/M;->noti(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Z)V

    :cond_1
    iget-object v1, p0, Lkl/ime/oh/H;->m5:Ljava/lang/reflect/Method;

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    .line 1197
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v2

    or-int/lit16 p1, p3, 0x100

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v3, p2

    invoke-static {p4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v3, p2

    .line 1198
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v3, p2

    .line 1197
    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 1199
    array-length p2, p1

    iput p2, p0, Lkl/ime/oh/H;->n:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {p1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    .line 1203
    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    iput-object v0, p0, Lkl/ime/oh/H;->m1:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method process()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/H;->thread:Ljava/lang/Thread;

    .line 940
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lkl/ime/oh/H;->thread:Ljava/lang/Thread;

    .line 942
    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 945
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public run()V
    .locals 14

    const/4 v0, -0x1

    .line 967
    :goto_0
    :try_start_0
    sget-object v1, Lkl/ime/oh/H$3;->$SwitchMap$kl$ime$oh$H$EState:[I

    iget-object v2, p0, Lkl/ime/oh/H;->state:Lkl/ime/oh/H$EState;

    invoke-virtual {v2}, Lkl/ime/oh/H$EState;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_7

    const/4 v2, 0x2

    if-eq v1, v2, :cond_5

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v2, p0, Lkl/ime/oh/H;->sPad:I

    .line 995
    aget-object v1, v1, v2

    iget v2, p0, Lkl/ime/oh/H;->pi:I

    if-lez v2, :cond_3

    .line 999
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v2}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, ""

    :cond_1
    move-object v10, v2

    iget-object v2, p0, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    .line 1003
    invoke-static {v2}, Lkl/ime/oh/H$Candy;->access$000(Lkl/ime/oh/H$Candy;)[C

    move-result-object v3

    iget-object v4, p0, Lkl/ime/oh/H;->pt:[F

    iget v5, p0, Lkl/ime/oh/H;->pi:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v1}, Lkl/ime/oh/H$KanjiBoard;->W()I

    move-result v8

    invoke-virtual {v1}, Lkl/ime/oh/H$KanjiBoard;->H()I

    move-result v9

    .line 1004
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v1, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v2, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v1, v2, :cond_2

    const/16 v1, 0x65e5

    goto :goto_1

    :cond_2
    sget v1, Lkl/ime/oh/Zh;->hz:I

    :goto_1
    int-to-char v11, v1

    invoke-static {}, Lkl/ime/oh/H;->bits()I

    move-result v12

    move-object v2, p0

    .line 1003
    invoke-direct/range {v2 .. v12}, Lkl/ime/oh/H;->recognize([C[FIIIIILjava/lang/String;CI)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/H;->sug:[Ljava/lang/String;

    iget-object v1, p0, Lkl/ime/oh/H;->hRefresh:Landroid/os/Handler;

    const/4 v2, 0x0

    .line 1007
    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_3
    iget v1, p0, Lkl/ime/oh/H;->pi:I

    if-eq v0, v1, :cond_4

    .line 1012
    sget-object v1, Lkl/ime/oh/H$EState;->eWaking:Lkl/ime/oh/H$EState;

    goto :goto_2

    :cond_4
    sget-object v1, Lkl/ime/oh/H$EState;->eHibernate:Lkl/ime/oh/H$EState;

    :goto_2
    iput-object v1, p0, Lkl/ime/oh/H;->state:Lkl/ime/oh/H$EState;

    goto :goto_0

    :cond_5
    :goto_3
    iget v1, p0, Lkl/ime/oh/H;->pi:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eq v0, v1, :cond_6

    :try_start_1
    iget-object v0, p0, Lkl/ime/oh/H;->thread:Ljava/lang/Thread;

    .line 982
    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v2, p0, Lkl/ime/oh/H;->thread:Ljava/lang/Thread;

    sget v3, Lkl/ime/oh/H;->hwt:I

    int-to-long v3, v3

    .line 983
    invoke-virtual {v2, v3, v4}, Ljava/lang/Object;->wait(J)V

    .line 984
    monitor-exit v0

    move v0, v1

    goto :goto_3

    :catchall_0
    move-exception v2

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v0}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    move v13, v1

    move-object v1, v0

    move v0, v13

    goto :goto_4

    .line 988
    :cond_6
    :try_start_4
    sget-object v1, Lkl/ime/oh/H$EState;->eRun:Lkl/ime/oh/H$EState;

    iput-object v1, p0, Lkl/ime/oh/H;->state:Lkl/ime/oh/H$EState;

    goto/16 :goto_0

    :cond_7
    iget-object v1, p0, Lkl/ime/oh/H;->thread:Ljava/lang/Thread;

    .line 969
    monitor-enter v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    iget-object v2, p0, Lkl/ime/oh/H;->thread:Ljava/lang/Thread;

    .line 970
    invoke-virtual {v2}, Ljava/lang/Object;->wait()V

    .line 971
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 973
    :try_start_6
    sget-object v1, Lkl/ime/oh/H$EState;->eWaking:Lkl/ime/oh/H$EState;

    iput-object v1, p0, Lkl/ime/oh/H;->state:Lkl/ime/oh/H$EState;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto/16 :goto_0

    :catchall_2
    move-exception v2

    .line 971
    :try_start_7
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v1

    .line 1016
    :goto_4
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1017
    sget-object v1, Lkl/ime/oh/H$EState;->eHibernate:Lkl/ime/oh/H$EState;

    iput-object v1, p0, Lkl/ime/oh/H;->state:Lkl/ime/oh/H$EState;

    goto/16 :goto_0
.end method

.method sb(C)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    if-eqz v0, :cond_1

    .line 1263
    invoke-static {}, Lkl/ime/oh/M;->hw()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v1, p0, Lkl/ime/oh/H;->sPad:I

    .line 1264
    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    .line 1267
    sget v1, Lkl/ime/oh/Zh;->hz:I

    invoke-static {v0, p1, v1}, Lkl/ime/oh/H$KanjiBoard;->access$2100(Lkl/ime/oh/H$KanjiBoard;CI)V

    .line 1270
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/H;->clearStrokes()V

    :cond_1
    return-void
.end method

.method public setV()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/H;->m1:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    .line 1541
    invoke-virtual {p0}, Lkl/ime/oh/H;->getHW()V

    :cond_0
    return-void
.end method

.method public strokesCode()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/H;->yb:[Lkl/ime/oh/H$KanjiBoard;

    iget v1, p0, Lkl/ime/oh/H;->sPad:I

    .line 1513
    aget-object v0, v0, v1

    .line 1514
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1}, Ljava/lang/String;-><init>()V

    .line 1515
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "int w="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lkl/ime/oh/H$KanjiBoard;->W()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",h="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lkl/ime/oh/H$KanjiBoard;->H()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",n="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lkl/ime/oh/H;->pi:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1516
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "float ft[]={"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lkl/ime/oh/H;->pi:I

    if-ge v1, v2, :cond_0

    .line 1524
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lkl/ime/oh/H;->pt:[F

    aget v0, v0, v1

    float-to-int v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1525
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1527
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "};"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public suggest(CI)[Ljava/lang/String;
    .locals 7

    .line 1229
    sget v0, Lkl/ime/oh/Zh;->hz:I

    int-to-char v5, v0

    if-lez p2, :cond_1

    .line 1236
    :try_start_0
    invoke-virtual {p0, p1}, Lkl/ime/oh/H;->sb(C)V

    .line 1241
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->ml()Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lkl/ime/oh/H;->hwF:I

    or-int/lit16 p1, p1, 0x80

    iput p1, p0, Lkl/ime/oh/H;->hwF:I

    .line 1243
    :cond_0
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v2, p1, Lkl/ime/oh/W;->buf:[I

    const/16 v4, 0xc

    iget v6, p0, Lkl/ime/oh/H;->hwF:I

    move-object v1, p0

    move v3, p2

    invoke-virtual/range {v1 .. v6}, Lkl/ime/oh/H;->predict2([IIICI)[Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1246
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public td()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    .line 1576
    sget-object v1, Lkl/ime/oh/H$EMode;->eNull:Lkl/ime/oh/H$EMode;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public wm()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/H;->mode:Lkl/ime/oh/H$EMode;

    .line 1572
    sget-object v1, Lkl/ime/oh/H$EMode;->eWrite:Lkl/ime/oh/H$EMode;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public zhFlag()V
    .locals 2

    const/16 v0, 0x27

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    .line 498
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->ztL()I

    move-result v0

    const/16 v1, 0x43

    if-eq v0, v1, :cond_3

    const/16 v1, 0x50

    if-eq v0, v1, :cond_2

    const/16 v1, 0x59

    if-eq v0, v1, :cond_1

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    or-int/lit16 v0, v0, 0x100

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    goto :goto_0

    :cond_2
    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    goto :goto_0

    :cond_3
    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    or-int/lit16 v0, v0, 0x800

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    .line 516
    :goto_0
    invoke-static {}, Lkl/ime/oh/M;->hw()Z

    move-result v0

    if-nez v0, :cond_4

    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    .line 520
    :cond_4
    sget-boolean v0, Lkl/ime/oh/Zh;->mh:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    or-int/lit16 v0, v0, 0x1000

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    .line 522
    :cond_5
    sget-boolean v0, Lkl/ime/oh/Zh;->mhNgN:Z

    if-eqz v0, :cond_6

    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    or-int/lit16 v0, v0, 0x2000

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    .line 524
    :cond_6
    sget-boolean v0, Lkl/ime/oh/Zh;->mhNL:Z

    if-eqz v0, :cond_7

    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    or-int/lit16 v0, v0, 0x4000

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    .line 526
    :cond_7
    sget-boolean v0, Lkl/ime/oh/Zh;->mhHuF:Z

    if-eqz v0, :cond_8

    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    const v1, 0x8000

    or-int/2addr v0, v1

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    .line 530
    :cond_8
    sget-boolean v0, Lkl/ime/oh/Zh;->sy:Z

    if-eqz v0, :cond_9

    iget v0, p0, Lkl/ime/oh/H;->hwF:I

    or-int/lit16 v0, v0, 0x400

    iput v0, p0, Lkl/ime/oh/H;->hwF:I

    :cond_9
    return-void
.end method


.method private static gokSha256Hex([B)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    if-eqz p0, :p17_hex_done

    :try_start_p17_hex
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0123456789abcdef"

    const/4 v3, 0x0

    array-length v4, p0

    :p17_hex_loop
    if-ge v3, v4, :p17_hex_end

    aget-byte v5, p0, v3

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v0, v5, 0x4

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v5, v5, 0xf

    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :p17_hex_loop

    :p17_hex_end
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_p17_hex
    .catchall {:try_start_p17_hex .. :try_end_p17_hex} :catch_p17_hex

    :p17_hex_done
    return-object v0

    :catch_p17_hex
    move-exception v1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    const-string v0, ""

    return-object v0
.end method

.method private static gokSignerHexes(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    if-eqz p0, :p17_hexes_done

    if-eqz p1, :p17_hexes_done

    :try_start_p17_hexes
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :p17_legacy_sigs

    const v2, 0x8000000

    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    if-eqz v3, :p17_hexes_done

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v3, :p17_hexes_done

    invoke-virtual {v3}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v4

    if-eqz v4, :p17_history

    invoke-virtual {v3}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v3

    goto :p17_convert

    :p17_history
    invoke-virtual {v3}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    move-result-object v3

    goto :p17_convert

    :p17_legacy_sigs
    const/16 v2, 0x40

    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    if-eqz v3, :p17_hexes_done

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    :p17_convert
    if-eqz v3, :p17_hexes_done

    array-length v4, v3

    new-array v5, v4, [Ljava/lang/String;

    const/4 v1, 0x0

    :p17_hexes_loop
    if-ge v1, v4, :p17_hexes_ret

    aget-object v2, v3, v1

    if-eqz v2, :p17_hexes_next

    invoke-virtual {v2}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v2

    invoke-static {v2}, Lkl/ime/oh/H;->gokSha256Hex([B)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v1

    :p17_hexes_next
    add-int/lit8 v1, v1, 0x1

    goto :p17_hexes_loop

    :p17_hexes_ret
    move-object v0, v5
    :try_end_p17_hexes
    .catchall {:try_start_p17_hexes .. :try_end_p17_hexes} :catch_p17_hexes

    :p17_hexes_done
    return-object v0

    :catch_p17_hexes
    move-exception v1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    return-object v0
.end method

.method private static gokPluginSignerOk(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :p17_ok_done

    if-eqz p1, :p17_ok_done

    :try_start_p17_ok
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    if-eqz v1, :p17_ok_done

    invoke-static {v1, p1}, Lkl/ime/oh/H;->gokSignerHexes(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    if-eqz v3, :p17_ok_done

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkl/ime/oh/H;->gokSignerHexes(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    array-length v3, v2

    :p17_outer
    if-ge v5, v3, :p17_ok_done

    aget-object v6, v2, v5

    if-eqz v6, :p17_outer_next

    const-string v7, "30a18300be41ea12b82e6f4abf65661993342081b42c5ca8685b5523ae4f42c6"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :p17_own_loop_init

    const/4 v0, 0x1

    goto :p17_ok_done

    :p17_own_loop_init
    const/4 v7, 0x0

    array-length v8, v4

    :p17_inner
    if-ge v7, v8, :p17_outer_next

    aget-object v8, v4, v7

    if-eqz v8, :p17_inner_next

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :p17_inner_next

    const/4 v0, 0x1

    goto :p17_ok_done

    :p17_inner_next
    add-int/lit8 v7, v7, 0x1

    array-length v8, v4

    goto :p17_inner

    :p17_outer_next
    add-int/lit8 v5, v5, 0x1

    goto :p17_outer
    :try_end_p17_ok
    .catchall {:try_start_p17_ok .. :try_end_p17_ok} :catch_p17_ok

    :p17_ok_done
    return v0

    :catch_p17_ok
    move-exception v1

    # Item 4 (0.0.3-pr): record swallowed exception (throttled)
    invoke-static {v1}, Lkl/ime/go/ModernKit;->logCaught(Ljava/lang/Object;)V

    const/4 v0, 0x0

    return v0
.end method
