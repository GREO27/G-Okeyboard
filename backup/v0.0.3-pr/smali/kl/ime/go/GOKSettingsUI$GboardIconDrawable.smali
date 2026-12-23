.class public Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "GOKSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/go/GOKSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GboardIconDrawable"
.end annotation


# static fields
.field static final BACK:I = 0x0

.field static final CLIPBOARD:I = 0xd

.field static final COFFEE:I = 0xa

.field static final GESTURE:I = 0x2

.field static final INFO:I = 0xc

.field static final KEYBOARD:I = 0xb

.field static final KEYS:I = 0x6

.field static final LANGUAGE:I = 0x5

.field static final LAYOUT:I = 0x4

.field static final LONG_PRESS:I = 0x3

.field static final MISC:I = 0x9

.field static final PREDICTION:I = 0x1

.field static final RESET:I = 0x10

.field static final RESIZE:I = 0x7

.field static final SOUND:I = 0xe

.field static final THEME:I = 0x8

.field static final VIBRATION:I = 0xf


# instance fields
.field private final fillPaint:Landroid/graphics/Paint;

.field private final sizePx:I

.field private final strokePaint:Landroid/graphics/Paint;

.field private final type:I


# direct methods
.method constructor <init>(III)V
    .locals 2

    .line 4612
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 4609
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    .line 4610
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    .line 4613
    iput p1, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->type:I

    .line 4614
    iput p3, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->sizePx:I

    .line 4615
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 4616
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4617
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 4618
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 4620
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 4621
    iget-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4622
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 33

    .line 4632
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 4633
    invoke-virtual/range {p0 .. p0}, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 4634
    if-lez v1, :cond_1

    if-gtz v2, :cond_0

    goto/16 :goto_1

    .line 4635
    :cond_0
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    div-float v8, v1, v2

    .line 4636
    iget-object v1, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    const v2, 0x3fe66666    # 1.8f

    mul-float v2, v2, v8

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4638
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 4639
    invoke-virtual/range {p0 .. p0}, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    invoke-virtual/range {p0 .. p0}, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {v7, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 4641
    iget v1, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->type:I

    const/high16 v9, 0x41880000    # 17.0f

    const/high16 v10, 0x41840000    # 16.5f

    const/high16 v11, 0x41280000    # 10.5f

    const/high16 v12, 0x41100000    # 9.0f

    const/high16 v13, 0x40e00000    # 7.0f

    const/high16 v14, 0x41300000    # 11.0f

    const/high16 v15, 0x41780000    # 15.5f

    const/high16 v16, 0x40000000    # 2.0f

    const/high16 v3, 0x40600000    # 3.5f

    const/high16 v4, 0x40f00000    # 7.5f

    const/high16 v17, 0x419c0000    # 19.5f

    const/high16 v18, 0x41700000    # 15.0f

    const/high16 v19, 0x40800000    # 4.0f

    const/high16 v20, 0x41900000    # 18.0f

    const/high16 v21, 0x40c00000    # 6.0f

    const/high16 v22, 0x41080000    # 8.5f

    const/high16 v23, 0x41800000    # 16.0f

    const/high16 v5, 0x41980000    # 19.0f

    const/high16 v24, 0x41a40000    # 20.5f

    const/high16 v25, 0x41000000    # 8.0f

    const/high16 v6, 0x40a00000    # 5.0f

    const/high16 v26, 0x41400000    # 12.0f

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    .line 4793
    :pswitch_0
    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-static {v7, v8, v2}, Lkl/ime/go/ImeNavColor;->drawResetIcon(Landroid/graphics/Canvas;FLandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 4787
    :pswitch_1
    new-instance v1, Landroid/graphics/RectF;

    mul-float v3, v8, v25

    mul-float v6, v6, v8

    mul-float v4, v8, v23

    mul-float v5, v5, v8

    invoke-direct {v1, v3, v6, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4788
    const/high16 v1, 0x40900000    # 4.5f

    mul-float v4, v8, v1

    mul-float v9, v8, v22

    mul-float v10, v8, v15

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v4

    move v3, v9

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4789
    mul-float v4, v8, v17

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4790
    goto/16 :goto_0

    .line 4773
    :pswitch_2
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 4774
    mul-float v2, v8, v19

    const/high16 v3, 0x41200000    # 10.0f

    mul-float v3, v3, v8

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4775
    mul-float v4, v8, v25

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4776
    const/high16 v3, 0x41500000    # 13.0f

    mul-float v3, v3, v8

    mul-float v9, v8, v21

    invoke-virtual {v1, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4777
    mul-float v10, v8, v20

    invoke-virtual {v1, v3, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4778
    const/high16 v3, 0x41600000    # 14.0f

    mul-float v3, v3, v8

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4779
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4780
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 4781
    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4782
    new-instance v2, Landroid/graphics/RectF;

    mul-float v1, v8, v22

    const/high16 v4, 0x418c0000    # 17.5f

    mul-float v4, v4, v8

    mul-float v15, v15, v8

    invoke-direct {v2, v3, v1, v4, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    const/high16 v3, -0x3d900000    # -60.0f

    const/high16 v4, 0x42f00000    # 120.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 4783
    new-instance v2, Landroid/graphics/RectF;

    mul-float v1, v8, v18

    mul-float v8, v8, v24

    invoke-direct {v2, v1, v9, v8, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 4784
    goto/16 :goto_0

    .line 4766
    :pswitch_3
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x40b00000    # 5.5f

    mul-float v2, v2, v8

    mul-float v6, v6, v8

    const/high16 v3, 0x41940000    # 18.5f

    mul-float v3, v3, v8

    const/high16 v4, 0x41a00000    # 20.0f

    mul-float v4, v4, v8

    invoke-direct {v1, v2, v6, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v2, v8, v16

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4767
    new-instance v1, Landroid/graphics/RectF;

    mul-float v12, v12, v8

    const v2, 0x404ccccd    # 3.2f

    mul-float v2, v2, v8

    mul-float v9, v8, v18

    const/high16 v3, 0x40d00000    # 6.5f

    mul-float v3, v3, v8

    invoke-direct {v1, v12, v2, v9, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v2, v2, v8

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4768
    mul-float v10, v8, v22

    mul-float v5, v8, v14

    mul-float v4, v8, v15

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v10

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4769
    const/high16 v1, 0x41580000    # 13.5f

    mul-float v4, v8, v1

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v9

    move v5, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4770
    goto/16 :goto_0

    .line 4760
    :pswitch_4
    mul-float v4, v8, v26

    mul-float v1, v8, v22

    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4761
    const v1, 0x41033333    # 8.2f

    mul-float v1, v1, v8

    const v2, 0x3f8ccccd    # 1.1f

    mul-float v2, v2, v8

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4762
    const v1, 0x41333333    # 11.2f

    mul-float v3, v8, v1

    mul-float v5, v8, v10

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4763
    goto/16 :goto_0

    .line 4752
    :pswitch_5
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x40200000    # 2.5f

    mul-float v2, v2, v8

    mul-float v3, v8, v21

    const/high16 v5, 0x41ac0000    # 21.5f

    mul-float v5, v5, v8

    mul-float v6, v8, v20

    invoke-direct {v1, v2, v3, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v2, v8, v16

    iget-object v5, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4753
    const/high16 v1, 0x41200000    # 10.0f

    mul-float v12, v8, v1

    mul-float v4, v4, v8

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v3

    move v3, v12

    move v5, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4754
    mul-float v2, v8, v11

    mul-float v4, v8, v26

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4755
    mul-float v2, v8, v18

    mul-float v4, v8, v10

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4756
    mul-float v2, v8, v13

    const/high16 v1, 0x41680000    # 14.5f

    mul-float v5, v8, v1

    mul-float v4, v8, v9

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4757
    goto/16 :goto_0

    .line 4744
    :pswitch_6
    new-instance v1, Landroid/graphics/RectF;

    mul-float v6, v6, v8

    mul-float v2, v8, v25

    mul-float v3, v8, v23

    mul-float v4, v8, v20

    invoke-direct {v1, v6, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v2, v8, v16

    const/high16 v3, 0x40400000    # 3.0f

    mul-float v3, v3, v8

    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4745
    new-instance v2, Landroid/graphics/RectF;

    mul-float v1, v8, v18

    const/high16 v3, 0x41180000    # 9.5f

    mul-float v3, v3, v8

    mul-float v4, v8, v17

    const/high16 v5, 0x41680000    # 14.5f

    mul-float v5, v5, v8

    invoke-direct {v2, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    const/high16 v3, -0x3d4c0000    # -90.0f

    const/high16 v4, 0x43340000    # 180.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 4746
    mul-float v2, v8, v19

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float v5, v8, v1

    mul-float v4, v8, v9

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4747
    mul-float v4, v8, v22

    const/high16 v1, 0x40900000    # 4.5f

    mul-float v9, v8, v1

    mul-float v10, v8, v21

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v4

    move v3, v9

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4748
    const/high16 v1, 0x41480000    # 12.5f

    mul-float v4, v8, v1

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4749
    goto/16 :goto_0

    .line 4735
    :pswitch_7
    mul-float v9, v8, v19

    mul-float v10, v8, v4

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float v13, v8, v1

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v9

    move v3, v10

    move v4, v13

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4736
    mul-float v12, v12, v8

    mul-float v14, v8, v16

    iget-object v1, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v12, v10, v14, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4737
    const/high16 v1, 0x41480000    # 12.5f

    mul-float v10, v8, v1

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v10

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4738
    mul-float v15, v15, v8

    iget-object v1, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v10, v14, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4739
    const/high16 v1, 0x418c0000    # 17.5f

    mul-float v10, v8, v1

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v10

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4740
    mul-float v8, v8, v11

    iget-object v1, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v10, v14, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4741
    goto/16 :goto_0

    .line 4719
    :pswitch_8
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 4720
    mul-float v2, v8, v26

    mul-float v3, v3, v8

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4721
    const/high16 v5, 0x40d00000    # 6.5f

    mul-float v27, v8, v5

    mul-float v4, v4, v8

    move-object/from16 v26, v1

    move/from16 v28, v3

    move/from16 v29, v3

    move/from16 v30, v4

    move/from16 v31, v3

    move/from16 v32, v2

    invoke-virtual/range {v26 .. v32}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4722
    const v5, 0x41866666    # 16.8f

    mul-float v5, v5, v8

    const v6, 0x40e66666    # 7.2f

    mul-float v21, v8, v6

    mul-float v6, v8, v24

    const/high16 v9, 0x41380000    # 11.5f

    mul-float v9, v9, v8

    move-object/from16 v18, v1

    move/from16 v19, v3

    move/from16 v20, v5

    move/from16 v22, v6

    move/from16 v23, v9

    move/from16 v24, v6

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4723
    const/high16 v12, 0x41500000    # 13.0f

    mul-float v19, v8, v12

    const v12, 0x415ccccd    # 13.8f

    mul-float v12, v12, v8

    const v14, 0x419ccccd    # 19.6f

    mul-float v22, v8, v14

    const/high16 v14, 0x41940000    # 18.5f

    mul-float v24, v8, v14

    move/from16 v20, v6

    move/from16 v21, v12

    move/from16 v23, v12

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4724
    const/high16 v14, 0x418c0000    # 17.5f

    mul-float v14, v14, v8

    const v16, 0x41666666    # 14.4f

    mul-float v21, v8, v16

    mul-float v10, v10, v8

    const v16, 0x417ccccd    # 15.8f

    mul-float v23, v8, v16

    move/from16 v19, v12

    move/from16 v20, v14

    move/from16 v22, v10

    move/from16 v24, v10

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4725
    invoke-virtual {v1, v14, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4726
    mul-float v17, v17, v8

    const v12, 0x416ccccd    # 14.8f

    mul-float v20, v8, v12

    const v12, 0x41433333    # 12.2f

    mul-float v22, v8, v12

    move-object/from16 v16, v1

    move/from16 v18, v10

    move/from16 v19, v6

    move/from16 v21, v6

    invoke-virtual/range {v16 .. v22}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4727
    mul-float v18, v8, v13

    move/from16 v17, v6

    move/from16 v19, v5

    move/from16 v20, v3

    move/from16 v21, v2

    move/from16 v22, v3

    invoke-virtual/range {v16 .. v22}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4728
    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4729
    mul-float v1, v8, v25

    mul-float v11, v11, v8

    const v2, 0x3f8ccccd    # 1.1f

    mul-float v2, v2, v8

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v11, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4730
    iget-object v1, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v4, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4731
    mul-float v15, v15, v8

    const/high16 v1, 0x41180000    # 9.5f

    mul-float v8, v8, v1

    iget-object v1, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4732
    goto/16 :goto_0

    .line 4705
    :pswitch_9
    new-instance v1, Landroid/graphics/RectF;

    mul-float v3, v3, v8

    const/high16 v2, 0x40900000    # 4.5f

    mul-float v2, v2, v8

    mul-float v4, v8, v24

    mul-float v5, v8, v17

    invoke-direct {v1, v3, v2, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v2, v8, v16

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4706
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 4707
    mul-float v2, v8, v25

    mul-float v3, v8, v23

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4708
    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4709
    const/high16 v4, 0x41480000    # 12.5f

    mul-float v4, v4, v8

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4710
    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4711
    const/high16 v5, 0x41380000    # 11.5f

    mul-float v8, v8, v5

    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4712
    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4713
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4714
    invoke-virtual {v1, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4715
    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4716
    goto/16 :goto_0

    .line 4697
    :pswitch_a
    new-instance v1, Landroid/graphics/RectF;

    mul-float v3, v3, v8

    mul-float v6, v6, v8

    mul-float v2, v8, v24

    mul-float v5, v5, v8

    invoke-direct {v1, v3, v6, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x40200000    # 2.5f

    mul-float v2, v2, v8

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4698
    mul-float v2, v8, v4

    const/high16 v1, 0x41680000    # 14.5f

    mul-float v5, v8, v1

    mul-float v4, v8, v10

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4699
    mul-float v1, v8, v25

    const/high16 v2, 0x41180000    # 9.5f

    mul-float v2, v2, v8

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float v3, v3, v8

    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4700
    mul-float v1, v8, v26

    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4701
    mul-float v8, v8, v23

    iget-object v1, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v2, v3, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4702
    goto/16 :goto_0

    .line 4691
    :pswitch_b
    mul-float v5, v8, v26

    mul-float v1, v8, v22

    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v5, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4692
    new-instance v1, Landroid/graphics/RectF;

    const v2, 0x41033333    # 8.2f

    mul-float v2, v2, v8

    mul-float v3, v3, v8

    const v4, 0x417ccccd    # 15.8f

    mul-float v4, v4, v8

    mul-float v6, v8, v24

    invoke-direct {v1, v2, v3, v4, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 4693
    const v1, 0x40733333    # 3.8f

    mul-float v2, v8, v1

    const v1, 0x41a1999a    # 20.2f

    mul-float v4, v8, v1

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4694
    goto/16 :goto_0

    .line 4684
    :pswitch_c
    new-instance v1, Landroid/graphics/RectF;

    mul-float v3, v3, v8

    mul-float v11, v11, v8

    invoke-direct {v1, v3, v3, v11, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float v2, v2, v8

    iget-object v4, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4685
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v4, 0x41580000    # 13.5f

    mul-float v4, v4, v8

    mul-float v8, v8, v24

    invoke-direct {v1, v4, v3, v8, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4686
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v3, v4, v11, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4687
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v4, v4, v8, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4688
    goto/16 :goto_0

    .line 4678
    :pswitch_d
    mul-float v9, v8, v26

    const v1, 0x404ccccd    # 3.2f

    mul-float v1, v1, v8

    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v9, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4679
    new-instance v2, Landroid/graphics/RectF;

    mul-float v6, v6, v8

    mul-float v5, v5, v8

    invoke-direct {v2, v6, v6, v5, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    const/high16 v3, -0x3cef0000    # -145.0f

    const/high16 v4, 0x42dc0000    # 110.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 4680
    const v1, 0x41733333    # 15.2f

    mul-float v3, v8, v1

    mul-float v5, v8, v24

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v9

    move v4, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4681
    goto/16 :goto_0

    .line 4670
    :pswitch_e
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 4671
    mul-float v2, v8, v19

    mul-float v3, v8, v23

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4672
    mul-float v16, v8, v25

    mul-float v12, v8, v21

    mul-float v13, v8, v26

    mul-float v15, v8, v5

    move-object v10, v1

    move/from16 v11, v16

    move v14, v15

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4673
    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4674
    mul-float v1, v8, v17

    mul-float v4, v4, v8

    const v2, 0x3fcccccd    # 1.6f

    mul-float v8, v8, v2

    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v4, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4675
    goto/16 :goto_0

    .line 4653
    :pswitch_f
    mul-float v10, v8, v19

    mul-float v5, v8, v13

    const/high16 v1, 0x41600000    # 14.0f

    mul-float v11, v8, v1

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v10

    move v3, v5

    move v4, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4654
    mul-float v5, v8, v26

    mul-float v4, v8, v14

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4655
    mul-float v9, v9, v8

    mul-float v4, v8, v12

    iget-object v6, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    move v3, v9

    move v5, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 4656
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 4657
    const/high16 v2, 0x41200000    # 10.0f

    mul-float v2, v2, v8

    invoke-virtual {v1, v9, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4658
    mul-float v2, v8, v20

    const/high16 v3, 0x41500000    # 13.0f

    mul-float v3, v3, v8

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4659
    const/high16 v4, 0x41a80000    # 21.0f

    mul-float v4, v4, v8

    invoke-virtual {v1, v4, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4660
    mul-float v4, v8, v18

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4661
    invoke-virtual {v1, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4662
    mul-float v8, v8, v23

    invoke-virtual {v1, v8, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4663
    invoke-virtual {v1, v3, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4664
    invoke-virtual {v1, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4665
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 4666
    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4667
    goto :goto_0

    .line 4643
    :pswitch_10
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 4644
    mul-float v5, v5, v8

    mul-float v2, v8, v26

    invoke-virtual {v1, v5, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4645
    mul-float v6, v6, v8

    invoke-virtual {v1, v6, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4646
    mul-float v14, v14, v8

    mul-float v3, v8, v21

    invoke-virtual {v1, v14, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4647
    invoke-virtual {v1, v6, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4648
    mul-float v8, v8, v20

    invoke-virtual {v1, v14, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4649
    iget-object v2, v0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4650
    nop

    .line 4802
    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 4803
    return-void

    .line 4634
    :cond_1
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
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

.method public getIntrinsicHeight()I
    .locals 1

    .line 4628
    iget v0, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->sizePx:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 4625
    iget v0, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->sizePx:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 4819
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 4807
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4808
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4809
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 4813
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 4814
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$GboardIconDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 4815
    return-void
.end method
