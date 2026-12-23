.class public Lkl/ime/oh/TE;
.super Ljava/lang/Object;
.source "TE.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/TE$T;
    }
.end annotation


# static fields
.field static rt:I = 0x64

.field static to:I = 0x190


# instance fields
.field d:B

.field protected dxy2:I

.field public me:Landroid/view/MotionEvent;

.field t:Lkl/ime/oh/TE$T;

.field to1:I

.field public x:I

.field public x1:I

.field x2:I

.field public x3:I

.field public y:I

.field public y1:I

.field y2:I

.field public y3:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/oh/TE;->x1:I

    iput v0, p0, Lkl/ime/oh/TE;->x2:I

    .line 252
    new-instance v0, Lkl/ime/oh/TE$T;

    invoke-direct {v0, p0}, Lkl/ime/oh/TE$T;-><init>(Lkl/ime/oh/TE;)V

    iput-object v0, p0, Lkl/ime/oh/TE;->t:Lkl/ime/oh/TE$T;

    return-void
.end method

.method private static dr(IIIIII)I
    .locals 0

    if-le p5, p0, :cond_3

    if-le p3, p4, :cond_1

    if-gez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 p0, 0x2

    goto :goto_0

    :cond_1
    if-gez p2, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x3

    goto :goto_0

    :cond_3
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method private static dr8(IIIIIII)I
    .locals 0

    if-le p5, p0, :cond_5

    if-le p3, p4, :cond_0

    mul-int/lit8 p2, p2, 0x64

    .line 141
    div-int/2addr p2, p1

    goto :goto_0

    :cond_0
    mul-int/lit8 p0, p1, 0x64

    div-int p2, p0, p2

    :goto_0
    if-le p2, p6, :cond_2

    if-lez p1, :cond_1

    const/4 p0, 0x6

    goto :goto_1

    :cond_1
    const/4 p0, 0x4

    goto :goto_1

    :cond_2
    neg-int p0, p6

    if-ge p2, p0, :cond_4

    if-lez p1, :cond_3

    const/4 p0, 0x5

    goto :goto_1

    :cond_3
    const/4 p0, 0x7

    goto :goto_1

    :cond_4
    const/4 p0, -0x2

    :goto_1
    return p0

    :cond_5
    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public ad()V
    .locals 3

    iget-byte v0, p0, Lkl/ime/oh/TE;->d:B

    add-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    iput-byte v0, p0, Lkl/ime/oh/TE;->d:B

    sget v0, Lkl/ime/oh/TE;->rt:I

    iput v0, p0, Lkl/ime/oh/TE;->to1:I

    iget-object v0, p0, Lkl/ime/oh/TE;->t:Lkl/ime/oh/TE$T;

    sget v1, Lkl/ime/oh/TE;->to:I

    int-to-long v1, v1

    .line 46
    invoke-virtual {v0, v1, v2}, Lkl/ime/oh/TE$T;->lp(J)V

    return-void
.end method

.method public ad(FF)V
    .locals 0

    float-to-int p1, p1

    iput p1, p0, Lkl/ime/oh/TE;->x:I

    float-to-int p1, p2

    iput p1, p0, Lkl/ime/oh/TE;->y:I

    .line 167
    invoke-virtual {p0}, Lkl/ime/oh/TE;->ad()V

    return-void
.end method

.method public apd()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/TE;->t:Lkl/ime/oh/TE$T;

    .line 65
    iget-boolean v0, v0, Lkl/ime/oh/TE$T;->lp:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/TE;->t:Lkl/ime/oh/TE$T;

    const/4 v1, 0x1

    .line 66
    iput-boolean v1, v0, Lkl/ime/oh/TE$T;->mt:Z

    iget-object v0, p0, Lkl/ime/oh/TE;->me:Landroid/view/MotionEvent;

    .line 68
    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lkl/ime/oh/TE;->x:I

    iget-object v0, p0, Lkl/ime/oh/TE;->me:Landroid/view/MotionEvent;

    .line 69
    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lkl/ime/oh/TE;->y:I

    .line 70
    invoke-virtual {p0}, Lkl/ime/oh/TE;->ad()V

    iget-object v0, p0, Lkl/ime/oh/TE;->t:Lkl/ime/oh/TE$T;

    const/4 v1, 0x0

    .line 71
    invoke-virtual {v0, v1}, Lkl/ime/oh/TE$T;->c(I)V

    return-void
.end method

.method public apu()V
    .locals 0

    .line 79
    invoke-virtual {p0}, Lkl/ime/oh/TE;->au()V

    return-void
.end method

.method public au()V
    .locals 2

    iget-byte v0, p0, Lkl/ime/oh/TE;->d:B

    add-int/lit8 v0, v0, -0x1

    int-to-byte v0, v0

    iput-byte v0, p0, Lkl/ime/oh/TE;->d:B

    iget-object v0, p0, Lkl/ime/oh/TE;->t:Lkl/ime/oh/TE$T;

    const/4 v1, 0x0

    .line 59
    invoke-virtual {v0, v1}, Lkl/ime/oh/TE$T;->c(I)V

    return-void
.end method

.method cp(Landroid/view/MotionEvent;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/TE;->me:Landroid/view/MotionEvent;

    .line 38
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lkl/ime/oh/TE;->x:I

    iget-object p1, p0, Lkl/ime/oh/TE;->me:Landroid/view/MotionEvent;

    .line 39
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lkl/ime/oh/TE;->y:I

    return-void
.end method

.method public dr(I[C)I
    .locals 13

    iget v0, p0, Lkl/ime/oh/TE;->x:I

    iget v1, p0, Lkl/ime/oh/TE;->x1:I

    sub-int/2addr v0, v1

    iget v1, p0, Lkl/ime/oh/TE;->y:I

    iget v2, p0, Lkl/ime/oh/TE;->y1:I

    sub-int/2addr v1, v2

    mul-int v9, v0, v0

    mul-int v10, v1, v1

    add-int v7, v9, v10

    iput v7, p0, Lkl/ime/oh/TE;->dxy2:I

    if-eqz p2, :cond_5

    .line 94
    array-length v2, p2

    const/4 v3, 0x6

    if-gt v2, v3, :cond_0

    goto/16 :goto_1

    :cond_0
    const/16 v8, 0x26

    move v2, p1

    move v3, v0

    move v4, v1

    move v5, v9

    move v6, v10

    .line 98
    invoke-static/range {v2 .. v8}, Lkl/ime/oh/TE;->dr8(IIIIIII)I

    move-result v2

    const/16 v11, 0x20

    const/4 v12, -0x2

    if-ne v2, v12, :cond_2

    iget v7, p0, Lkl/ime/oh/TE;->dxy2:I

    move v2, p1

    move v3, v0

    move v4, v1

    move v5, v9

    move v6, v10

    .line 100
    invoke-static/range {v2 .. v7}, Lkl/ime/oh/TE;->dr(IIIIII)I

    move-result v2

    add-int/lit8 v3, v2, 0x2

    .line 102
    array-length v4, p2

    if-ge v3, v4, :cond_1

    aget-char v3, p2, v3

    if-ne v3, v11, :cond_2

    :cond_1
    iget v7, p0, Lkl/ime/oh/TE;->dxy2:I

    const/4 v8, 0x3

    move v2, p1

    move v3, v0

    move v4, v1

    move v5, v9

    move v6, v10

    .line 104
    invoke-static/range {v2 .. v8}, Lkl/ime/oh/TE;->dr8(IIIIIII)I

    move-result v2

    if-ne v2, v12, :cond_2

    iget v7, p0, Lkl/ime/oh/TE;->dxy2:I

    move v2, p1

    move v3, v0

    move v4, v1

    move v5, v9

    move v6, v10

    .line 106
    invoke-static/range {v2 .. v7}, Lkl/ime/oh/TE;->dr(IIIIII)I

    move-result p1

    return p1

    :cond_2
    add-int/lit8 v3, v2, 0x2

    .line 113
    array-length v4, p2

    if-ge v3, v4, :cond_4

    aget-char p2, p2, v3

    if-ne p2, v11, :cond_3

    goto :goto_0

    :cond_3
    return v2

    :cond_4
    :goto_0
    iget v7, p0, Lkl/ime/oh/TE;->dxy2:I

    move v2, p1

    move v3, v0

    move v4, v1

    move v5, v9

    move v6, v10

    .line 115
    invoke-static/range {v2 .. v7}, Lkl/ime/oh/TE;->dr(IIIIII)I

    move-result p1

    return p1

    :cond_5
    :goto_1
    move v2, p1

    move v3, v0

    move v4, v1

    move v5, v9

    move v6, v10

    .line 96
    invoke-static/range {v2 .. v7}, Lkl/ime/oh/TE;->dr(IIIIII)I

    move-result p1

    return p1
.end method

.method fe(II)I
    .locals 1

    iget v0, p0, Lkl/ime/oh/TE;->x2:I

    sub-int/2addr p1, v0

    iget v0, p0, Lkl/ime/oh/TE;->y2:I

    sub-int/2addr p2, v0

    mul-int p1, p1, p1

    mul-int p2, p2, p2

    add-int/2addr p1, p2

    return p1
.end method

.method hm(Landroid/os/Message;)V
    .locals 0

    return-void
.end method

.method public rs()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/oh/TE;->y1:I

    iput v0, p0, Lkl/ime/oh/TE;->x1:I

    iput v0, p0, Lkl/ime/oh/TE;->y2:I

    iput v0, p0, Lkl/ime/oh/TE;->x2:I

    const/4 v0, 0x0

    iput-byte v0, p0, Lkl/ime/oh/TE;->d:B

    return-void
.end method

.method public rs1()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/oh/TE;->y1:I

    iput v0, p0, Lkl/ime/oh/TE;->x1:I

    iput v0, p0, Lkl/ime/oh/TE;->y2:I

    iput v0, p0, Lkl/ime/oh/TE;->x2:I

    return-void
.end method
