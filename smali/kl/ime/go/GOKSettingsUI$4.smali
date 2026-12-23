.class public Lkl/ime/go/GOKSettingsUI$4;
.super Lkl/ime/go/GOKSettingsUI$M3SliderView;
.source "GOKSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/go/GOKSettingsUI;->createM3Slider(Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$Palette;IIILjava/lang/Runnable;Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;)Lkl/ime/go/GOKSettingsUI$M3SliderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeRect:Landroid/graphics/RectF;

.field final synthetic val$d:F

.field final synthetic val$dragging:[Z

.field final synthetic val$inactiveColor:I

.field final synthetic val$inactiveRect:Landroid/graphics/RectF;

.field final synthetic val$p:Landroid/graphics/Paint;

.field final synthetic val$pal:Lkl/ime/go/GOKSettingsUI$Palette;

.field final synthetic val$range:I

.field final synthetic val$thumbRect:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;IIIFI[ZLandroid/graphics/Paint;Lkl/ime/go/GOKSettingsUI$Palette;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 0

    .line 3104
    iput p5, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    iput p6, p0, Lkl/ime/go/GOKSettingsUI$4;->val$range:I

    iput-object p7, p0, Lkl/ime/go/GOKSettingsUI$4;->val$dragging:[Z

    iput-object p8, p0, Lkl/ime/go/GOKSettingsUI$4;->val$p:Landroid/graphics/Paint;

    iput-object p9, p0, Lkl/ime/go/GOKSettingsUI$4;->val$pal:Lkl/ime/go/GOKSettingsUI$Palette;

    iput-object p10, p0, Lkl/ime/go/GOKSettingsUI$4;->val$activeRect:Landroid/graphics/RectF;

    iput p11, p0, Lkl/ime/go/GOKSettingsUI$4;->val$inactiveColor:I

    iput-object p12, p0, Lkl/ime/go/GOKSettingsUI$4;->val$inactiveRect:Landroid/graphics/RectF;

    iput-object p13, p0, Lkl/ime/go/GOKSettingsUI$4;->val$thumbRect:Landroid/graphics/RectF;

    invoke-direct {p0, p1, p2, p3, p4}, Lkl/ime/go/GOKSettingsUI$M3SliderView;-><init>(Landroid/content/Context;III)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 3107
    invoke-super {p0, p1}, Lkl/ime/go/GOKSettingsUI$M3SliderView;->onDraw(Landroid/graphics/Canvas;)V

    .line 3108
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$4;->getWidth()I

    move-result v0

    .line 3109
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$4;->getHeight()I

    move-result v1

    .line 3110
    if-lez v0, :cond_7

    if-gtz v1, :cond_0

    goto/16 :goto_3

    .line 3112
    :cond_0
    const/high16 v2, 0x40c00000    # 6.0f

    iget v3, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    mul-float v3, v3, v2

    .line 3113
    const/high16 v2, 0x41400000    # 12.0f

    iget v4, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    mul-float v4, v4, v2

    .line 3114
    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v4, v2

    .line 3115
    int-to-float v1, v1

    div-float/2addr v1, v2

    .line 3116
    nop

    .line 3117
    const/high16 v5, 0x3f800000    # 1.0f

    add-float v6, v3, v5

    int-to-float v0, v0

    sub-float/2addr v0, v3

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 3118
    sub-float v6, v0, v3

    .line 3120
    iget v7, p0, Lkl/ime/go/GOKSettingsUI$4;->val:I

    iget v8, p0, Lkl/ime/go/GOKSettingsUI$4;->min:I

    sub-int/2addr v7, v8

    int-to-float v7, v7

    iget v8, p0, Lkl/ime/go/GOKSettingsUI$4;->val$range:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 3121
    const/4 v8, 0x0

    cmpg-float v9, v7, v8

    if-gez v9, :cond_1

    const/4 v7, 0x0

    .line 3122
    :cond_1
    cmpl-float v8, v7, v5

    if-lez v8, :cond_2

    goto :goto_0

    :cond_2
    move v5, v7

    .line 3123
    :goto_0
    mul-float v5, v5, v6

    add-float/2addr v5, v3

    .line 3125
    iget-object v6, p0, Lkl/ime/go/GOKSettingsUI$4;->val$dragging:[Z

    const/4 v7, 0x0

    aget-boolean v6, v6, v7

    if-eqz v6, :cond_3

    const/high16 v6, 0x40b00000    # 5.5f

    goto :goto_1

    :cond_3
    const/high16 v6, 0x40800000    # 4.0f

    :goto_1
    iget v8, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    mul-float v6, v6, v8

    .line 3126
    iget-object v8, p0, Lkl/ime/go/GOKSettingsUI$4;->val$dragging:[Z

    aget-boolean v7, v8, v7

    if-eqz v7, :cond_4

    const/high16 v7, 0x41f00000    # 30.0f

    goto :goto_2

    :cond_4
    const/high16 v7, 0x41d00000    # 26.0f

    :goto_2
    iget v8, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    mul-float v7, v7, v8

    .line 3127
    const/high16 v8, 0x40a00000    # 5.0f

    iget v9, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    mul-float v9, v9, v8

    .line 3130
    div-float/2addr v6, v2

    sub-float v8, v5, v6

    sub-float v10, v8, v9

    .line 3131
    iget v11, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    mul-float v11, v11, v2

    add-float/2addr v11, v3

    cmpl-float v11, v10, v11

    if-lez v11, :cond_5

    .line 3132
    iget-object v11, p0, Lkl/ime/go/GOKSettingsUI$4;->val$p:Landroid/graphics/Paint;

    iget-object v12, p0, Lkl/ime/go/GOKSettingsUI$4;->val$pal:Lkl/ime/go/GOKSettingsUI$Palette;

    iget v12, v12, Lkl/ime/go/GOKSettingsUI$Palette;->accent:I

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 3133
    iget-object v11, p0, Lkl/ime/go/GOKSettingsUI$4;->val$activeRect:Landroid/graphics/RectF;

    sub-float v12, v1, v4

    add-float v13, v1, v4

    invoke-virtual {v11, v3, v12, v10, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3134
    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$4;->val$activeRect:Landroid/graphics/RectF;

    iget-object v10, p0, Lkl/ime/go/GOKSettingsUI$4;->val$p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v4, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3138
    :cond_5
    add-float/2addr v5, v6

    add-float/2addr v9, v5

    .line 3139
    sub-float v3, v0, v9

    iget v10, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    mul-float v10, v10, v2

    cmpl-float v10, v3, v10

    if-lez v10, :cond_6

    .line 3140
    iget-object v10, p0, Lkl/ime/go/GOKSettingsUI$4;->val$p:Landroid/graphics/Paint;

    iget v11, p0, Lkl/ime/go/GOKSettingsUI$4;->val$inactiveColor:I

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 3141
    iget-object v10, p0, Lkl/ime/go/GOKSettingsUI$4;->val$inactiveRect:Landroid/graphics/RectF;

    sub-float v11, v1, v4

    add-float v12, v1, v4

    invoke-virtual {v10, v9, v11, v0, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3142
    iget-object v9, p0, Lkl/ime/go/GOKSettingsUI$4;->val$inactiveRect:Landroid/graphics/RectF;

    iget-object v10, p0, Lkl/ime/go/GOKSettingsUI$4;->val$p:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v4, v4, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3144
    const/high16 v9, 0x41200000    # 10.0f

    iget v10, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    mul-float v10, v10, v9

    cmpl-float v3, v3, v10

    if-lez v3, :cond_6

    .line 3145
    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$4;->val$p:Landroid/graphics/Paint;

    iget-object v9, p0, Lkl/ime/go/GOKSettingsUI$4;->val$pal:Lkl/ime/go/GOKSettingsUI$Palette;

    iget v9, v9, Lkl/ime/go/GOKSettingsUI$Palette;->accent:I

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 3146
    sub-float/2addr v0, v4

    iget v3, p0, Lkl/ime/go/GOKSettingsUI$4;->val$d:F

    mul-float v3, v3, v2

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$4;->val$p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 3151
    :cond_6
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$4;->val$p:Landroid/graphics/Paint;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$4;->val$pal:Lkl/ime/go/GOKSettingsUI$Palette;

    iget v3, v3, Lkl/ime/go/GOKSettingsUI$Palette;->accent:I

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 3152
    nop

    .line 3153
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$4;->val$thumbRect:Landroid/graphics/RectF;

    div-float/2addr v7, v2

    sub-float v2, v1, v7

    add-float/2addr v1, v7

    invoke-virtual {v0, v8, v2, v5, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3154
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$4;->val$thumbRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$4;->val$p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v6, v6, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3155
    return-void

    .line 3110
    :cond_7
    :goto_3
    return-void
.end method
