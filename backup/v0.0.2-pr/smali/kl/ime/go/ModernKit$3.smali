.class public Lkl/ime/go/ModernKit$3;
.super Landroid/graphics/drawable/Drawable;
.source "ModernKit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/go/ModernKit;->handleCustomColorActivity(Landroid/app/Activity;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field final synthetic val$icSz:I

.field final synthetic val$txtPrim:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 1896
    iput p1, p0, Lkl/ime/go/ModernKit$3;->val$icSz:I

    iput p2, p0, Lkl/ime/go/ModernKit$3;->val$txtPrim:I

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1897
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lkl/ime/go/ModernKit$3;->p:Landroid/graphics/Paint;

    .line 1898
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ModernKit$3;->path:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 1902
    invoke-virtual {p0}, Lkl/ime/go/ModernKit$3;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1903
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float v5, v1, v4

    add-float/2addr v3, v5

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    div-float v5, v2, v4

    add-float/2addr v0, v5

    .line 1904
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v1, v2

    .line 1905
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->p:Landroid/graphics/Paint;

    iget v5, p0, Lkl/ime/go/ModernKit$3;->val$txtPrim:I

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1906
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1907
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->p:Landroid/graphics/Paint;

    mul-float v4, v4, v1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1908
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1909
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1910
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1911
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->path:Landroid/graphics/Path;

    const/high16 v4, 0x40e00000    # 7.0f

    mul-float v4, v4, v1

    add-float v5, v3, v4

    invoke-virtual {v2, v5, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1912
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->path:Landroid/graphics/Path;

    sub-float v4, v3, v4

    invoke-virtual {v2, v4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1913
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->path:Landroid/graphics/Path;

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float v5, v5, v1

    sub-float/2addr v3, v5

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v1, v1, v5

    sub-float v5, v0, v1

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1914
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1915
    iget-object v2, p0, Lkl/ime/go/ModernKit$3;->path:Landroid/graphics/Path;

    add-float/2addr v0, v1

    invoke-virtual {v2, v3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1916
    iget-object v0, p0, Lkl/ime/go/ModernKit$3;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lkl/ime/go/ModernKit$3;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1917
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 1900
    iget v0, p0, Lkl/ime/go/ModernKit$3;->val$icSz:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 1899
    iget v0, p0, Lkl/ime/go/ModernKit$3;->val$icSz:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 1920
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 1918
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 1919
    return-void
.end method
