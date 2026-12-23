.class public Lkl/ime/go/GOKSettingsUI$3;
.super Landroid/graphics/drawable/Drawable;
.source "GOKSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/go/GOKSettingsUI;->makeEyeToggleDrawable(Landroid/app/Activity;IZ)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field final synthetic val$color:I

.field final synthetic val$size:I

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(IZI)V
    .locals 0

    .line 1392
    iput p1, p0, Lkl/ime/go/GOKSettingsUI$3;->val$color:I

    iput-boolean p2, p0, Lkl/ime/go/GOKSettingsUI$3;->val$visible:Z

    iput p3, p0, Lkl/ime/go/GOKSettingsUI$3;->val$size:I

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1393
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 1396
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$3;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1397
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    .line 1398
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    .line 1399
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    .line 1400
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    .line 1401
    const v4, 0x3ec28f5c    # 0.38f

    mul-float v4, v4, v1

    .line 1402
    const v5, 0x3e75c28f    # 0.24f

    mul-float v2, v2, v5

    .line 1403
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    iget v6, p0, Lkl/ime/go/GOKSettingsUI$3;->val$color:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1404
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1405
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    const v6, 0x3dae147b    # 0.085f

    mul-float v6, v6, v1

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1406
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1407
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1409
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 1410
    sub-float v6, v3, v4

    invoke-virtual {v5, v6, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1411
    const v7, 0x3fb9999a    # 1.45f

    mul-float v7, v7, v2

    sub-float v8, v0, v7

    add-float v9, v3, v4

    invoke-virtual {v5, v3, v8, v9, v0}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1412
    add-float/2addr v7, v0

    invoke-virtual {v5, v3, v7, v6, v0}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1413
    iget-object v6, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1415
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1416
    const v5, 0x3de147ae    # 0.11f

    mul-float v1, v1, v5

    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1418
    iget-boolean v1, p0, Lkl/ime/go/GOKSettingsUI$3;->val$visible:Z

    if-nez v1, :cond_0

    .line 1419
    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1420
    const v1, 0x3f59999a    # 0.85f

    mul-float v4, v4, v1

    sub-float v6, v3, v4

    const v1, 0x3f933333    # 1.15f

    mul-float v2, v2, v1

    add-float v7, v0, v2

    add-float v8, v3, v4

    sub-float v9, v0, v2

    iget-object v10, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1422
    :cond_0
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 1427
    iget v0, p0, Lkl/ime/go/GOKSettingsUI$3;->val$size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 1426
    iget v0, p0, Lkl/ime/go/GOKSettingsUI$3;->val$size:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 1425
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 1423
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 1424
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$3;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
