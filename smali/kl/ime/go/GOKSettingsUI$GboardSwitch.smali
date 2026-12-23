.class public Lkl/ime/go/GOKSettingsUI$GboardSwitch;
.super Landroid/view/View;
.source "GOKSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/go/GOKSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GboardSwitch"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private checked:Z

.field private final paint:Landroid/graphics/Paint;

.field private final pal:Lkl/ime/go/GOKSettingsUI$Palette;

.field private progress:F

.field private final trackRect:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;Lkl/ime/go/GOKSettingsUI$Palette;)V
    .locals 1

    .line 4505
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 4498
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    .line 4499
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->trackRect:Landroid/graphics/RectF;

    .line 4500
    const/4 p1, 0x0

    iput-boolean p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->checked:Z

    .line 4501
    const/4 p1, 0x0

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    .line 4506
    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->pal:Lkl/ime/go/GOKSettingsUI$Palette;

    .line 4507
    return-void
.end method

.method private static lerpColor(IIF)I
    .locals 5

    .line 4576
    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-float v1, v0

    ushr-int/lit8 v2, p1, 0x18

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float v0, v0, p2

    add-float/2addr v1, v0

    float-to-int v0, v1

    .line 4577
    ushr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-float v2, v1

    ushr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float v1, v1, p2

    add-float/2addr v2, v1

    float-to-int v1, v2

    .line 4578
    ushr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v3, v2

    ushr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    sub-int/2addr v4, v2

    int-to-float v2, v4

    mul-float v2, v2, p2

    add-float/2addr v3, v2

    float-to-int v2, v3

    .line 4579
    and-int/lit16 p0, p0, 0xff

    int-to-float v3, p0

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float p0, p0, p2

    add-float/2addr v3, p0

    float-to-int p0, v3

    .line 4580
    shl-int/lit8 p1, v0, 0x18

    shl-int/lit8 p2, v1, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v2, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method isChecked()Z
    .locals 1

    .line 4510
    iget-boolean v0, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->checked:Z

    return v0
.end method

.method synthetic lambda$setChecked$0$kl-ime-oh-AlphaSettingsUI$GboardSwitch(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 4526
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    .line 4527
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->invalidate()V

    .line 4528
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 4534
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 4535
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 4536
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 4537
    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_5

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_0

    goto/16 :goto_3

    .line 4539
    :cond_0
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 4540
    const v3, 0x3fe66666    # 1.8f

    mul-float v2, v2, v3

    .line 4541
    const v3, 0x3f19999a    # 0.6f

    mul-float v3, v3, v2

    .line 4543
    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->trackRect:Landroid/graphics/RectF;

    sub-float v5, v0, v3

    sub-float v6, v1, v3

    invoke-virtual {v4, v3, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 4544
    const/high16 v4, 0x40000000    # 2.0f

    mul-float v3, v3, v4

    sub-float v3, v1, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v3, v3, v4

    .line 4546
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4547
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    iget-object v6, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->pal:Lkl/ime/go/GOKSettingsUI$Palette;

    iget v6, v6, Lkl/ime/go/GOKSettingsUI$Palette;->switchOffTrack:I

    iget-object v7, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->pal:Lkl/ime/go/GOKSettingsUI$Palette;

    iget v7, v7, Lkl/ime/go/GOKSettingsUI$Palette;->switchOnTrack:I

    iget v8, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    invoke-static {v6, v7, v8}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->lerpColor(IIF)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 4548
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->isEnabled()Z

    move-result v6

    const/16 v7, 0xff

    const/16 v8, 0x61

    if-eqz v6, :cond_1

    const/16 v6, 0xff

    goto :goto_0

    :cond_1
    const/16 v6, 0x61

    :goto_0
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4549
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->trackRect:Landroid/graphics/RectF;

    iget-object v6, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4551
    iget v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    const v6, 0x3f7d70a4    # 0.99f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_3

    .line 4552
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4553
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4554
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->pal:Lkl/ime/go/GOKSettingsUI$Palette;

    iget v5, v5, Lkl/ime/go/GOKSettingsUI$Palette;->switchOffStroke:I

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 4555
    const/high16 v2, 0x3f800000    # 1.0f

    iget v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    sub-float/2addr v2, v5

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->isEnabled()Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0xff

    goto :goto_1

    :cond_2
    const/16 v5, 0x61

    :goto_1
    int-to-float v5, v5

    mul-float v2, v2, v5

    float-to-int v2, v2

    .line 4556
    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4557
    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->trackRect:Landroid/graphics/RectF;

    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4560
    :cond_3
    const/high16 v2, 0x3e800000    # 0.25f

    mul-float v2, v2, v1

    .line 4561
    const/high16 v3, 0x3ec00000    # 0.375f

    mul-float v3, v3, v1

    .line 4562
    sub-float/2addr v3, v2

    iget v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    mul-float v3, v3, v5

    add-float/2addr v2, v3

    .line 4564
    mul-float v1, v1, v4

    .line 4565
    sub-float/2addr v0, v1

    .line 4566
    sub-float/2addr v0, v1

    iget v3, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    mul-float v0, v0, v3

    add-float/2addr v0, v1

    .line 4567
    nop

    .line 4569
    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4570
    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->pal:Lkl/ime/go/GOKSettingsUI$Palette;

    iget v4, v4, Lkl/ime/go/GOKSettingsUI$Palette;->switchOffThumb:I

    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->pal:Lkl/ime/go/GOKSettingsUI$Palette;

    iget v5, v5, Lkl/ime/go/GOKSettingsUI$Palette;->switchOnThumb:I

    iget v6, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    invoke-static {v4, v5, v6}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->lerpColor(IIF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 4571
    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_2

    :cond_4
    const/16 v7, 0x61

    :goto_2
    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4572
    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4573
    return-void

    .line 4537
    :cond_5
    :goto_3
    return-void
.end method

.method setChecked(ZZ)V
    .locals 2

    .line 4514
    iput-boolean p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->checked:Z

    .line 4515
    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 4516
    :goto_0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 4517
    :cond_1
    if-nez p2, :cond_2

    .line 4518
    iput p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    .line 4519
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->invalidate()V

    .line 4520
    return-void

    .line 4522
    :cond_2
    iget p2, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->progress:F

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 p2, 0x1

    aput p1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->anim:Landroid/animation/ValueAnimator;

    .line 4523
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xa0

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 4524
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 4525
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Lkl/ime/go/GOKSettingsUI$GboardSwitch$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lkl/ime/go/GOKSettingsUI$GboardSwitch$$ExternalSyntheticLambda0;-><init>(Lkl/ime/go/GOKSettingsUI$GboardSwitch;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 4529
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 4530
    return-void
.end method
