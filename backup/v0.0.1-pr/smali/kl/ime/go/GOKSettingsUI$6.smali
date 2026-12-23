.class public Lkl/ime/go/GOKSettingsUI$6;
.super Landroid/view/View;
.source "GOKSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/go/GOKSettingsUI;->setupModernColorPicker(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private hueShader:Landroid/graphics/Shader;

.field private final indRect:Landroid/graphics/RectF;

.field private final p:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private final thumbP:Landroid/graphics/Paint;

.field final synthetic val$curHSV:[F

.field final synthetic val$d:F


# direct methods
.method constructor <init>(Landroid/content/Context;F[F)V
    .locals 0

    .line 5846
    iput p2, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$6;->val$curHSV:[F

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 5847
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$6;->p:Landroid/graphics/Paint;

    .line 5848
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$6;->thumbP:Landroid/graphics/Paint;

    .line 5849
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$6;->rect:Landroid/graphics/RectF;

    .line 5850
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$6;->indRect:Landroid/graphics/RectF;

    .line 5851
    const/4 p1, 0x0

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$6;->hueShader:Landroid/graphics/Shader;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 5854
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 5855
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$6;->getWidth()I

    move-result v0

    .line 5856
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$6;->getHeight()I

    move-result v1

    .line 5857
    if-lez v0, :cond_2

    if-gtz v1, :cond_0

    goto/16 :goto_0

    .line 5858
    :cond_0
    const/high16 v2, 0x41600000    # 14.0f

    iget v3, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    mul-float v3, v3, v2

    .line 5859
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$6;->rect:Landroid/graphics/RectF;

    int-to-float v0, v0

    int-to-float v1, v1

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 5860
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$6;->hueShader:Landroid/graphics/Shader;

    if-nez v2, :cond_1

    .line 5861
    const/4 v2, 0x7

    new-array v9, v2, [I

    fill-array-data v9, :array_0

    .line 5864
    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v4, v2

    move v8, v1

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, p0, Lkl/ime/go/GOKSettingsUI$6;->hueShader:Landroid/graphics/Shader;

    .line 5867
    :cond_1
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$6;->p:Landroid/graphics/Paint;

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$6;->hueShader:Landroid/graphics/Shader;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5868
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$6;->rect:Landroid/graphics/RectF;

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$6;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 5869
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$6;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5871
    iget v2, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    const/high16 v3, 0x40800000    # 4.0f

    mul-float v2, v2, v3

    iget v4, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    mul-float v4, v4, v3

    sub-float v4, v1, v4

    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$6;->val$curHSV:[F

    const/4 v6, 0x0

    aget v5, v5, v6

    const/high16 v6, 0x43b40000    # 360.0f

    div-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v6, v5

    mul-float v6, v6, v1

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 5872
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$6;->indRect:Landroid/graphics/RectF;

    iget v4, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v4, v4, v5

    iget v6, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    const/high16 v7, 0x40a00000    # 5.0f

    mul-float v6, v6, v7

    sub-float v6, v1, v6

    iget v8, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    mul-float v8, v8, v5

    sub-float/2addr v0, v8

    iget v5, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    mul-float v5, v5, v7

    add-float/2addr v1, v5

    invoke-virtual {v2, v4, v6, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 5873
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$6;->thumbP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 5874
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$6;->thumbP:Landroid/graphics/Paint;

    const v1, 0x400ccccd    # 2.2f

    iget v2, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    mul-float v2, v2, v1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 5875
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$6;->thumbP:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 5876
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$6;->indRect:Landroid/graphics/RectF;

    iget v1, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    mul-float v1, v1, v3

    iget v2, p0, Lkl/ime/go/GOKSettingsUI$6;->val$d:F

    mul-float v2, v2, v3

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$6;->thumbP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 5877
    return-void

    .line 5857
    :cond_2
    :goto_0
    return-void

    :array_0
    .array-data 4
        -0x10000
        -0xff01
        -0xffff01
        -0xff0001
        -0xff0100
        -0x100
        -0x10000
    .end array-data
.end method
