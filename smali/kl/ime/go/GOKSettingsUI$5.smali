.class public Lkl/ime/go/GOKSettingsUI$5;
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
.field private final clipPath:Landroid/graphics/Path;

.field private lastHue:F

.field private final p:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private satShader:Landroid/graphics/Shader;

.field private final thumbP:Landroid/graphics/Paint;

.field final synthetic val$curHSV:[F

.field final synthetic val$d:F

.field private valShader:Landroid/graphics/Shader;


# direct methods
.method constructor <init>(Landroid/content/Context;F[F)V
    .locals 0

    .line 5796
    iput p2, p0, Lkl/ime/go/GOKSettingsUI$5;->val$d:F

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$5;->val$curHSV:[F

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 5797
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$5;->p:Landroid/graphics/Paint;

    .line 5798
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$5;->thumbP:Landroid/graphics/Paint;

    .line 5799
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$5;->rect:Landroid/graphics/RectF;

    .line 5800
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$5;->clipPath:Landroid/graphics/Path;

    .line 5801
    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$5;->lastHue:F

    .line 5802
    const/4 p1, 0x0

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$5;->valShader:Landroid/graphics/Shader;

    .line 5803
    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$5;->satShader:Landroid/graphics/Shader;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    .line 5806
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 5807
    invoke-virtual/range {p0 .. p0}, Lkl/ime/go/GOKSettingsUI$5;->getWidth()I

    move-result v2

    .line 5808
    invoke-virtual/range {p0 .. p0}, Lkl/ime/go/GOKSettingsUI$5;->getHeight()I

    move-result v3

    .line 5809
    if-lez v2, :cond_4

    if-gtz v3, :cond_0

    goto/16 :goto_0

    .line 5810
    :cond_0
    const/high16 v4, 0x41600000    # 14.0f

    iget v5, v0, Lkl/ime/go/GOKSettingsUI$5;->val$d:F

    mul-float v5, v5, v4

    .line 5811
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->rect:Landroid/graphics/RectF;

    int-to-float v2, v2

    int-to-float v3, v3

    const/4 v14, 0x0

    invoke-virtual {v4, v14, v14, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 5812
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 5813
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->clipPath:Landroid/graphics/Path;

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$5;->rect:Landroid/graphics/RectF;

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v6, v5, v5, v7}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 5814
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 5815
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 5817
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->val$curHSV:[F

    const/4 v5, 0x0

    aget v4, v4, v5

    const/4 v6, 0x3

    new-array v6, v6, [F

    aput v4, v6, v5

    const/4 v4, 0x1

    const/high16 v15, 0x3f800000    # 1.0f

    aput v15, v6, v4

    const/16 v16, 0x2

    aput v15, v6, v16

    invoke-static {v6}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v12

    .line 5818
    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$5;->satShader:Landroid/graphics/Shader;

    if-eqz v6, :cond_1

    iget v6, v0, Lkl/ime/go/GOKSettingsUI$5;->lastHue:F

    iget-object v7, v0, Lkl/ime/go/GOKSettingsUI$5;->val$curHSV:[F

    aget v7, v7, v5

    cmpl-float v6, v6, v7

    if-eqz v6, :cond_2

    .line 5819
    :cond_1
    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$5;->val$curHSV:[F

    aget v5, v6, v5

    iput v5, v0, Lkl/ime/go/GOKSettingsUI$5;->lastHue:F

    .line 5820
    new-instance v5, Landroid/graphics/LinearGradient;

    const/4 v11, -0x1

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object v6, v5

    move v9, v2

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v5, v0, Lkl/ime/go/GOKSettingsUI$5;->satShader:Landroid/graphics/Shader;

    .line 5823
    :cond_2
    iget-object v5, v0, Lkl/ime/go/GOKSettingsUI$5;->valShader:Landroid/graphics/Shader;

    if-nez v5, :cond_3

    .line 5824
    new-instance v5, Landroid/graphics/LinearGradient;

    const/high16 v12, -0x1000000

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object v6, v5

    move v10, v3

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v5, v0, Lkl/ime/go/GOKSettingsUI$5;->valShader:Landroid/graphics/Shader;

    .line 5827
    :cond_3
    iget-object v5, v0, Lkl/ime/go/GOKSettingsUI$5;->p:Landroid/graphics/Paint;

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$5;->satShader:Landroid/graphics/Shader;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5828
    iget-object v5, v0, Lkl/ime/go/GOKSettingsUI$5;->rect:Landroid/graphics/RectF;

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$5;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 5829
    iget-object v5, v0, Lkl/ime/go/GOKSettingsUI$5;->p:Landroid/graphics/Paint;

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$5;->valShader:Landroid/graphics/Shader;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5830
    iget-object v5, v0, Lkl/ime/go/GOKSettingsUI$5;->rect:Landroid/graphics/RectF;

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$5;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 5831
    iget-object v5, v0, Lkl/ime/go/GOKSettingsUI$5;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5832
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 5834
    iget-object v5, v0, Lkl/ime/go/GOKSettingsUI$5;->val$curHSV:[F

    aget v4, v5, v4

    mul-float v4, v4, v2

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 5835
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->val$curHSV:[F

    aget v4, v4, v16

    sub-float/2addr v15, v4

    mul-float v15, v15, v3

    invoke-static {v3, v15}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v14, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 5836
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->thumbP:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 5837
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->thumbP:Landroid/graphics/Paint;

    const/high16 v5, 0x40200000    # 2.5f

    iget v6, v0, Lkl/ime/go/GOKSettingsUI$5;->val$d:F

    mul-float v6, v6, v5

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 5838
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->thumbP:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 5839
    const/high16 v4, 0x41100000    # 9.0f

    iget v5, v0, Lkl/ime/go/GOKSettingsUI$5;->val$d:F

    mul-float v5, v5, v4

    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->thumbP:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 5840
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->thumbP:Landroid/graphics/Paint;

    const v5, 0x3f99999a    # 1.2f

    iget v6, v0, Lkl/ime/go/GOKSettingsUI$5;->val$d:F

    mul-float v6, v6, v5

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 5841
    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->thumbP:Landroid/graphics/Paint;

    const/high16 v5, -0x78000000

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 5842
    const/high16 v4, 0x41280000    # 10.5f

    iget v5, v0, Lkl/ime/go/GOKSettingsUI$5;->val$d:F

    mul-float v5, v5, v4

    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$5;->thumbP:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 5843
    return-void

    .line 5809
    :cond_4
    :goto_0
    return-void
.end method
