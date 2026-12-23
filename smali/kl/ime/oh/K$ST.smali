.class public Lkl/ime/oh/K$ST;
.super Ljava/lang/Object;
.source "K.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/K;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ST"
.end annotation


# static fields
.field private static final U:I = 0x2

.field private static final X:I = 0x3e8


# instance fields
.field n:I

.field t:Z

.field final synthetic this$0:Lkl/ime/oh/K;

.field tnb:Z

.field x:I

.field xy:[I

.field y:I


# direct methods
.method constructor <init>(Lkl/ime/oh/K;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/K$ST;->this$0:Lkl/ime/oh/K;

    .line 540
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x3e8

    new-array p1, p1, [I

    iput-object p1, p0, Lkl/ime/oh/K$ST;->xy:[I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lkl/ime/oh/K$ST;->tnb:Z

    return-void
.end method


# virtual methods
.method a()V
    .locals 2

    iget v0, p0, Lkl/ime/oh/K$ST;->n:I

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    iget v0, p0, Lkl/ime/oh/K$ST;->x:I

    .line 596
    invoke-virtual {p0, v0}, Lkl/ime/oh/K$ST;->a(I)V

    iget v0, p0, Lkl/ime/oh/K$ST;->y:I

    .line 597
    invoke-virtual {p0, v0}, Lkl/ime/oh/K$ST;->a(I)V

    :cond_0
    return-void
.end method

.method a(I)V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/K$ST;->xy:[I

    iget v1, p0, Lkl/ime/oh/K$ST;->n:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lkl/ime/oh/K$ST;->n:I

    .line 582
    aput p1, v0, v1

    return-void
.end method

.method d(Landroid/graphics/Canvas;)V
    .locals 8

    const/4 v0, 0x2

    :goto_0
    iget v1, p0, Lkl/ime/oh/K$ST;->n:I

    if-ge v0, v1, :cond_0

    .line 628
    invoke-virtual {p0, v0}, Lkl/ime/oh/K$ST;->x(I)I

    move-result v1

    int-to-float v3, v1

    invoke-virtual {p0, v0}, Lkl/ime/oh/K$ST;->y(I)I

    move-result v1

    int-to-float v4, v1

    add-int/lit8 v1, v0, -0x2

    invoke-virtual {p0, v1}, Lkl/ime/oh/K$ST;->x(I)I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {p0, v1}, Lkl/ime/oh/K$ST;->y(I)I

    move-result v1

    int-to-float v6, v1

    iget-object v1, p0, Lkl/ime/oh/K$ST;->this$0:Lkl/ime/oh/K;

    iget-object v7, v1, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method

.method public rs()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/K$ST;->n:I

    iput-boolean v0, p0, Lkl/ime/oh/K$ST;->t:Z

    return-void
.end method

.method public tn()Z
    .locals 8

    iget v0, p0, Lkl/ime/oh/K$ST;->n:I

    const/4 v1, 0x6

    if-lt v0, v1, :cond_3

    iget-boolean v2, p0, Lkl/ime/oh/K$ST;->tnb:Z

    if-nez v2, :cond_3

    iget-object v2, p0, Lkl/ime/oh/K$ST;->xy:[I

    add-int/lit8 v3, v0, -0x1

    .line 646
    aget v3, v2, v3

    add-int/lit8 v4, v0, -0x3

    aget v4, v2, v4

    sub-int/2addr v3, v4

    add-int/lit8 v4, v0, -0x2

    aget v4, v2, v4

    add-int/lit8 v5, v0, -0x4

    aget v5, v2, v5

    sub-int/2addr v4, v5

    add-int/lit8 v5, v0, -0x1

    .line 647
    aget v5, v2, v5

    add-int/lit8 v6, v0, -0x5

    aget v6, v2, v6

    sub-int/2addr v5, v6

    add-int/lit8 v6, v0, -0x2

    aget v6, v2, v6

    sub-int/2addr v0, v1

    aget v0, v2, v0

    sub-int/2addr v6, v0

    .line 649
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 650
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x1

    if-le v0, v1, :cond_1

    mul-int v5, v5, v4

    .line 652
    div-int/2addr v5, v6

    .line 654
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-gt v4, v0, :cond_0

    sub-int/2addr v5, v3

    .line 655
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v3

    mul-int/lit8 v3, v3, 0x8

    add-int/2addr v1, v0

    if-le v3, v1, :cond_3

    :cond_0
    iput-boolean v2, p0, Lkl/ime/oh/K$ST;->tnb:Z

    return v2

    .line 668
    :cond_1
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v7

    if-ge v7, v1, :cond_2

    mul-int v3, v3, v6

    div-int/2addr v3, v5

    sub-int/2addr v3, v4

    .line 669
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    mul-int/lit8 v3, v3, 0x8

    add-int/2addr v1, v0

    if-le v3, v1, :cond_3

    :cond_2
    iput-boolean v2, p0, Lkl/ime/oh/K$ST;->tnb:Z

    return v2

    :cond_3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/K$ST;->tnb:Z

    return v0
.end method

.method x(I)I
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/K$ST;->xy:[I

    .line 612
    aget p1, v0, p1

    return p1
.end method

.method y(I)I
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/K$ST;->xy:[I

    add-int/lit8 p1, p1, 0x1

    .line 616
    aget p1, v0, p1

    return p1
.end method
