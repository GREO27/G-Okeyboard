.class public Lkl/ime/oh/K$D1;
.super Lkl/ime/oh/D;
.source "K.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/K;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "D1"
.end annotation


# instance fields
.field private cm:[I

.field cx:Z

.field private gh1:I

.field gt9:[C

.field private gw1:I

.field hlk:Z

.field hs:Z

.field private hs1:Ljava/lang/String;

.field i:I

.field j:I

.field kh:F

.field kw:F

.field lr:[C

.field nr:I

.field private on:Z

.field oy:I

.field q:I

.field s:Ljava/lang/String;

.field private sh1:Z

.field ski:I

.field slr:[C

.field tf:Landroid/graphics/Typeface;

.field final synthetic this$0:Lkl/ime/oh/K;


# direct methods
.method constructor <init>(Lkl/ime/oh/K;)V
    .locals 1

    iput-object p1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1020
    invoke-direct {p0}, Lkl/ime/oh/D;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    iput-object p1, p0, Lkl/ime/oh/K$D1;->gt9:[C

    const/4 p1, 0x7

    new-array v0, p1, [C

    fill-array-data v0, :array_0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->slr:[C

    new-array p1, p1, [I

    fill-array-data p1, :array_1

    iput-object p1, p0, Lkl/ime/oh/K$D1;->cm:[I

    return-void

    :array_0
    .array-data 2
        -0x7d5s
        0x3cs
        -0x7des
        -0x7des
        0x3es
        -0x7dbs
        -0x7e1s
    .end array-data

    nop

    :array_1
    .array-data 4
        0x0
        0x0
        0x2
        0x2
        0x0
        0x2
        0x2
    .end array-data
.end method

.method private cb()V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1304
    iget-object v0, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    const/4 v1, 0x0

    iput v1, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1305
    invoke-virtual {v0}, Lkl/ime/oh/K;->kh()F

    move-result v0

    iput v0, p0, Lkl/ime/oh/K$D1;->kh:F

    .line 1309
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mH:I

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v2, v2, Lkl/ime/oh/K;->gh:I

    mul-int v0, v0, v2

    div-int/lit16 v0, v0, 0x7d0

    iput v0, p0, Lkl/ime/oh/K$D1;->gh1:I

    .line 1310
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mW:I

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v2, v2, Lkl/ime/oh/K;->gw:I

    mul-int v0, v0, v2

    div-int/lit16 v0, v0, 0x7d0

    iput v0, p0, Lkl/ime/oh/K$D1;->gw1:I

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1312
    invoke-static {v0}, Lkl/ime/oh/K;->access$1300(Lkl/ime/oh/K;)I

    move-result v0

    iput v0, p0, Lkl/ime/oh/K$D1;->nr:I

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/K$D1;->i:I

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->lr:[C

    .line 1315
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean v0, v0, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lkl/ime/oh/K$D1;->nr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lkl/ime/oh/K$D1;->i:I

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1317
    iget-object v2, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget v3, p0, Lkl/ime/oh/K$D1;->kh:F

    iget v0, v0, Lkl/ime/oh/K;->th1:I

    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    if-eqz v1, :cond_0

    iget-boolean v1, v1, Lkl/ime/oh/L;->hw:Z

    if-eqz v1, :cond_0

    const/16 v0, 0x29

    :cond_0
    iget v1, p0, Lkl/ime/oh/K$D1;->nr:I

    invoke-static {v3, v0, v1}, Lkl/ime/go/GOKSettingsUI;->getExpandedBottomRowTop(FII)F

    move-result v0

    iput v0, v2, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1318
    iget-object v1, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    invoke-static {v0}, Lkl/ime/oh/K;->access$000(Lkl/ime/oh/K;)F

    move-result v0

    iput v0, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v0, p0, Lkl/ime/oh/K$D1;->slr:[C

    iput-object v0, p0, Lkl/ime/oh/K$D1;->lr:[C

    const/16 v0, 0x28

    invoke-direct {p0, v0}, Lkl/ime/oh/K$D1;->r(I)V

    goto :goto_0

    :cond_1
    invoke-static {}, Lkl/ime/go/CalcEngine;->isActive()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-byte v1, v0, Lkl/ime/oh/K;->st:B

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    iget v1, p0, Lkl/ime/oh/K$D1;->kh:F

    iget v2, v0, Lkl/ime/oh/K;->th1:I

    add-int/lit8 v2, v2, 0xa

    int-to-float v2, v2

    mul-float v1, v1, v2

    const/high16 v2, 0x42480000    # 50.0f

    div-float/2addr v1, v2

    iget-object v0, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    iput v1, v0, Landroid/graphics/RectF;->top:F

    invoke-static {v1}, Lkl/ime/go/CalcEngine;->setRow0Bottom(F)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1322
    iget v0, v0, Lkl/ime/oh/K;->th1:I

    invoke-direct {p0, v0}, Lkl/ime/oh/K$D1;->r(I)V

    :goto_0
    iget v0, p0, Lkl/ime/oh/K$D1;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkl/ime/oh/K$D1;->i:I

    :goto_1
    iget v0, p0, Lkl/ime/oh/K$D1;->i:I

    iget v1, p0, Lkl/ime/oh/K$D1;->nr:I

    if-ge v0, v1, :cond_3

    const/16 v0, 0x28

    .line 1326
    invoke-direct {p0, v0}, Lkl/ime/oh/K$D1;->r(I)V

    iget v0, p0, Lkl/ime/oh/K$D1;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkl/ime/oh/K$D1;->i:I

    goto :goto_1

    :cond_3
    return-void
.end method

.method private d4d([CIIFFF)V
    .locals 9

    add-int/lit8 p2, p2, 0x1

    .line 2087
    array-length p3, p1

    if-ge p2, p3, :cond_0

    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v2, 0x0

    aget-char v3, p1, p2

    iget-object v4, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    const/4 v5, 0x0

    move-object v0, p0

    move v6, p6

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    :cond_0
    return-void
.end method

.method private dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V
    .locals 12

    move-object v0, p0

    move-object v2, p1

    move v1, p3

    .line 1549
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v3, v3, Lkl/ime/oh/S;->mdr:Lkl/ime/oh/Mdr;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-char v4, v4, Lkl/ime/oh/I;->pc:C

    invoke-virtual {v3, v4, p3}, Lkl/ime/oh/Mdr;->lkp(CC)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v3, p2

    :goto_0
    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v3, :cond_19

    shr-int/lit8 v7, v1, 0x8

    const/16 v8, 0xe3

    if-eq v7, v8, :cond_18

    const/16 v8, 0xe9

    if-eq v7, v8, :cond_16

    const/16 v8, 0xf4

    if-eq v7, v8, :cond_15

    const/16 v8, 0xf8

    if-eq v7, v8, :cond_14

    const/16 v8, 0xf9

    if-eq v7, v8, :cond_12

    packed-switch v7, :pswitch_data_0

    const/16 v7, 0x29

    const/16 v8, 0x28

    if-eq v1, v8, :cond_10

    if-eq v1, v7, :cond_f

    const/16 v7, 0x203a

    const/16 v8, 0x2039

    if-eq v1, v8, :cond_e

    if-eq v1, v7, :cond_d

    const/16 v7, 0x205f

    if-eq v1, v7, :cond_c

    const/16 v7, 0x2060

    if-eq v1, v7, :cond_b

    sparse-switch v1, :sswitch_data_0

    const/16 v7, 0x6f6b

    packed-switch v1, :pswitch_data_1

    packed-switch v1, :pswitch_data_2

    packed-switch v1, :pswitch_data_3

    packed-switch v1, :pswitch_data_4

    packed-switch v1, :pswitch_data_5

    .line 1869
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->ls1:Z

    if-eqz v7, :cond_1

    .line 1870
    invoke-static {p3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkl/ime/oh/AP;->lsIme(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 1871
    :cond_1
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->am1:Z

    if-eqz v7, :cond_2

    .line 1872
    invoke-static {p3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkl/ime/oh/AP;->amIme(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 1873
    :cond_2
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v7, v7, Lkl/ime/oh/L;->zt:I

    const/16 v8, 0x59

    if-ne v7, v8, :cond_3

    .line 1874
    invoke-static {p3}, Lkl/ime/oh/Zh;->Y(C)Ljava/lang/String;

    move-result-object v3

    .line 1877
    :cond_3
    :goto_1
    sget-object v7, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v7, v7, Lkl/ime/oh/I;->sc:Z

    if-eqz v7, :cond_4

    sget-object v7, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v7, v7, Lkl/ime/oh/I;->p:Z

    if-eqz v7, :cond_4

    const/4 v7, 0x1

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    :goto_2
    if-eqz v7, :cond_5

    .line 1878
    sget-object v8, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v8}, Lkl/ime/oh/W;->lc()C

    move-result v8

    goto :goto_3

    :cond_5
    sget-object v8, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-char v8, v8, Lkl/ime/oh/I;->pc:C

    .line 1880
    :goto_3
    sget-object v9, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v9}, Lkl/ime/oh/W;->size()I

    move-result v9

    if-le v9, v6, :cond_7

    if-eqz v7, :cond_6

    .line 1881
    sget-object v7, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v7, v4}, Lkl/ime/oh/W;->lc(I)C

    move-result v7

    goto :goto_4

    :cond_6
    sget-object v7, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-char v7, v7, Lkl/ime/oh/I;->ppc:C

    .line 1882
    :goto_4
    invoke-static {v7, v8}, Lkl/ime/oh/AP;->pdk(CC)C

    move-result v7

    if-eqz v7, :cond_7

    move v8, v7

    .line 1887
    :cond_7
    invoke-static {v8, p3}, Lkl/ime/oh/AP;->pdk(CC)C

    move-result v7

    if-eqz v7, :cond_19

    move v1, v7

    goto/16 :goto_5

    :pswitch_0
    const-string v3, "nnbsp"

    goto/16 :goto_5

    :pswitch_1
    const-string v3, "RTLO"

    goto/16 :goto_5

    :pswitch_2
    const-string v3, "LTRO"

    goto/16 :goto_5

    :pswitch_3
    const-string v3, "PDF"

    goto/16 :goto_5

    :pswitch_4
    const-string v3, "RTLE"

    goto/16 :goto_5

    :pswitch_5
    const-string v3, "LTRE"

    goto/16 :goto_5

    :pswitch_6
    const-string v3, "RTL"

    goto/16 :goto_5

    :pswitch_7
    const-string v3, "LTR"

    goto/16 :goto_5

    :pswitch_8
    const-string v3, "zwj"

    goto/16 :goto_5

    :pswitch_9
    const-string v3, "zwnj"

    goto/16 :goto_5

    :pswitch_a
    const-string v3, "zwsp"

    goto/16 :goto_5

    .line 1710
    :pswitch_b
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v7, 0x627a61

    invoke-virtual {v3, v7}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_8

    const-string v3, "\u06cc\u0627\u0631\u06cc\u0645\u0627\u0631\u0627"

    goto/16 :goto_5

    :cond_8
    const-string v3, "hairsp"

    goto/16 :goto_5

    :pswitch_c
    const-string v3, "thinsp"

    goto/16 :goto_5

    :pswitch_d
    const-string v3, "puncsp"

    goto/16 :goto_5

    :pswitch_e
    const-string v3, "numsp"

    goto/16 :goto_5

    :pswitch_f
    const-string v3, "enmsp14"

    goto/16 :goto_5

    :pswitch_10
    const-string v3, "emsp13"

    goto/16 :goto_5

    :pswitch_11
    const-string v3, "emsp"

    goto/16 :goto_5

    :pswitch_12
    const-string v3, "ensp"

    goto/16 :goto_5

    :pswitch_13
    const-string v3, "mvsp"

    goto/16 :goto_5

    :pswitch_14
    const-string v3, "fs3"

    goto/16 :goto_5

    :pswitch_15
    const-string v3, "fs2"

    goto/16 :goto_5

    :pswitch_16
    const-string v3, "fs1"

    goto/16 :goto_5

    :pswitch_17
    const-string v3, "\u25cc\u0319"

    goto/16 :goto_5

    :pswitch_18
    const-string v3, "\u25cc\u0318"

    goto/16 :goto_5

    :pswitch_19
    const-string v3, "\u25cc\u0317"

    goto/16 :goto_5

    :pswitch_1a
    const-string v3, "\u25cc\u0316"

    goto/16 :goto_5

    :pswitch_1b
    const-string v3, "\u25cc\u0315"

    goto/16 :goto_5

    :pswitch_1c
    const-string v3, "\u25cc\u0314"

    goto/16 :goto_5

    :pswitch_1d
    const-string v3, "\u25cc\u0313"

    goto/16 :goto_5

    :pswitch_1e
    const-string v3, "\u25cc\u0312"

    goto/16 :goto_5

    :pswitch_1f
    const-string v3, "\u25cc\u0311"

    goto/16 :goto_5

    :pswitch_20
    const-string v3, "\u25cc\u0310"

    goto/16 :goto_5

    :pswitch_21
    const-string v3, "\u25cc\u030f"

    goto/16 :goto_5

    :pswitch_22
    const-string v3, "\u25cc\u030e"

    goto/16 :goto_5

    :pswitch_23
    const-string v3, "\u25cc\u030d"

    goto/16 :goto_5

    :pswitch_24
    const-string v3, "\u25cc\u030c"

    goto/16 :goto_5

    :pswitch_25
    const-string v3, "\u25cc\u030b"

    goto/16 :goto_5

    :pswitch_26
    const-string v3, "\u25cc\u030a"

    goto/16 :goto_5

    :pswitch_27
    const-string v3, "\u25cc\u0309"

    goto/16 :goto_5

    :pswitch_28
    const-string v3, "\u25cc\u0308"

    goto/16 :goto_5

    :pswitch_29
    const-string v3, "\u25cc\u0307"

    goto/16 :goto_5

    :pswitch_2a
    const-string v3, "\u25cc\u0306"

    goto/16 :goto_5

    :pswitch_2b
    const-string v3, "\u25cc\u0305"

    goto/16 :goto_5

    :pswitch_2c
    const-string v3, "\u25cc\u0304"

    goto/16 :goto_5

    :pswitch_2d
    const-string v3, "\u25cc\u0303"

    goto/16 :goto_5

    .line 1793
    :pswitch_2e
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v3, v7}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_9

    const-string v3, "\ud68d\ucd94\uac00"

    goto/16 :goto_5

    :cond_9
    const-string v3, "\u25cc\u0302"

    goto/16 :goto_5

    .line 1790
    :pswitch_2f
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v3, v7}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_a

    const-string v3, "\uc30d\uc790\uc74c"

    goto/16 :goto_5

    :cond_a
    const-string v3, "\u25cc\u0301"

    goto/16 :goto_5

    :pswitch_30
    const-string v3, "\u25cc\u0300"

    goto/16 :goto_5

    :sswitch_0
    const-string v3, "zwnb"

    goto/16 :goto_5

    .line 1691
    :sswitch_1
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v7, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v8, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v7, v8, :cond_19

    const-string v3, "\u5c0f\uff9e\uff9f"

    goto/16 :goto_5

    :sswitch_2
    const-string v3, "cjksp"

    goto/16 :goto_5

    .line 1678
    :sswitch_3
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    const/16 v1, 0xab

    goto/16 :goto_5

    .line 1674
    :sswitch_4
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    const/16 v1, 0xbb

    goto/16 :goto_5

    :sswitch_5
    const-string v3, "nbsp"

    goto/16 :goto_5

    .line 1654
    :sswitch_6
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    const/16 v1, 0x7b

    goto/16 :goto_5

    .line 1650
    :sswitch_7
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    const/16 v1, 0x7d

    goto/16 :goto_5

    .line 1646
    :sswitch_8
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    const/16 v1, 0x5b

    goto/16 :goto_5

    .line 1642
    :sswitch_9
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    const/16 v1, 0x5d

    goto/16 :goto_5

    .line 1662
    :sswitch_a
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    const/16 v1, 0x3c

    goto/16 :goto_5

    .line 1658
    :sswitch_b
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    const/16 v1, 0x3e

    goto/16 :goto_5

    :sswitch_c
    const-string v3, "tab"

    goto/16 :goto_5

    :cond_b
    const-string v3, "wj"

    goto/16 :goto_5

    :cond_c
    const-string v3, "mmsp"

    goto/16 :goto_5

    .line 1686
    :cond_d
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    move-object/from16 v7, p4

    const/16 v1, 0x2039

    goto/16 :goto_6

    .line 1682
    :cond_e
    sget-object v8, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v8, v8, Lkl/ime/oh/L;->rtl:Z

    if-eqz v8, :cond_19

    move-object/from16 v7, p4

    const/16 v1, 0x203a

    goto/16 :goto_6

    .line 1670
    :cond_f
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v7, v7, Lkl/ime/oh/L;->rtl:Z

    if-eqz v7, :cond_19

    move-object/from16 v7, p4

    const/16 v1, 0x28

    goto/16 :goto_6

    .line 1666
    :cond_10
    sget-object v8, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v8, v8, Lkl/ime/oh/L;->rtl:Z

    if-eqz v8, :cond_19

    move-object/from16 v7, p4

    const/16 v1, 0x29

    goto/16 :goto_6

    .line 1609
    :pswitch_31
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v3, p3}, Lkl/ime/oh/L;->glg(C)[C

    move-result-object v3

    .line 1611
    aget-char v7, v3, v6

    invoke-static {v7}, Lkl/ime/oh/UR;->n(I)Z

    move-result v7

    if-eqz v7, :cond_11

    .line 1612
    sget-object v7, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-static {v3}, Lkl/ime/oh/K;->num([C)I

    move-result v3

    invoke-virtual {v7, v3}, Lkl/ime/oh/LC;->nm(I)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_5

    .line 1614
    :cond_11
    invoke-static {v3}, Lkl/ime/oh/K;->lc([C)I

    move-result v3

    invoke-static {v3}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_5

    .line 1620
    :pswitch_32
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v7, p3}, Lkl/ime/oh/L;->glo(C)[C

    move-result-object v7

    .line 1622
    aget-char v8, v7, v6

    invoke-static {v8}, Lkl/ime/oh/UR;->n(I)Z

    move-result v8

    if-eqz v8, :cond_19

    .line 1623
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-static {v7}, Lkl/ime/oh/K;->num([C)I

    move-result v7

    invoke-virtual {v3, v7}, Lkl/ime/oh/L;->nm(I)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_5

    .line 1569
    :pswitch_33
    :try_start_0
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v7, p3}, Lkl/ime/oh/L;->gsc(C)Ljava/lang/String;

    move-result-object v3

    .line 1570
    sget-object v7, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v7}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    invoke-virtual {v7, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    iget-object v8, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1571
    iget-object v8, v8, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget-object v9, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v9, v9, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    float-to-int v9, v9

    invoke-static {p1, v8, v7, v9}, Lkl/ime/oh/C;->de(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;I)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    nop

    goto :goto_5

    :cond_12
    const v3, 0xf903

    if-ne v1, v3, :cond_13

    .line 1578
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v7, 0x6973

    invoke-virtual {v3, v7}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_13

    const-string v3, "\u0dbb\u0dca"

    goto :goto_5

    .line 1579
    :cond_13
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v3, p3}, Lkl/ime/oh/L;->f9(C)Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    .line 1582
    :cond_14
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v3, p3}, Lkl/ime/oh/L;->f8s(C)Ljava/lang/String;

    move-result-object v3

    .line 1583
    sget-object v7, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v7, v7, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    goto :goto_6

    .line 1557
    :cond_15
    invoke-direct {p0, p3}, Lkl/ime/oh/K$D1;->gmc(C)Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    .line 1628
    :cond_16
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v7, p3}, Lkl/ime/oh/L;->gemj(C)[C

    move-result-object v7

    .line 1630
    aget-char v8, v7, v6

    invoke-static {v8}, Lkl/ime/oh/UR;->n(I)Z

    move-result v8

    if-eqz v8, :cond_17

    .line 1631
    sget-object v3, Lkl/ime/oh/E;->e1:[[Ljava/lang/String;

    invoke-static {v7}, Lkl/ime/oh/K;->num([C)I

    move-result v7

    aget-object v3, v3, v7

    aget-object v3, v3, v5

    :cond_17
    iget-object v7, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1634
    iget-object v7, v7, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget-object v8, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v8, v8, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v8

    float-to-int v8, v8

    invoke-static {p1, v7, v3, v8}, Lkl/ime/oh/C;->de(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/CharSequence;I)Z

    move-result v7

    if-nez v7, :cond_19

    const-string v3, ""

    goto :goto_5

    .line 1562
    :cond_18
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v3, p3}, Lkl/ime/oh/L;->gtr(C)Ljava/lang/String;

    move-result-object v3

    :cond_19
    :goto_5
    move-object/from16 v7, p4

    :goto_6
    const/high16 v8, 0x40000000    # 2.0f

    if-eqz v3, :cond_1f

    .line 1908
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    const/high16 v10, 0x40400000    # 3.0f

    if-le v9, v4, :cond_1d

    .line 1910
    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1911
    invoke-static {v4}, Lkl/ime/oh/UR;->bu(C)Z

    move-result v11

    if-eqz v11, :cond_1a

    shr-int/lit8 v9, v9, 0x1

    goto :goto_7

    :cond_1a
    const/16 v11, 0x1100

    if-le v4, v11, :cond_1b

    shl-int/lit8 v9, v9, 0x1

    :cond_1b
    :goto_7
    iget-object v4, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1913
    iget-byte v4, v4, Lkl/ime/oh/K;->st:B

    const/16 v11, 0xc

    if-lt v4, v11, :cond_1c

    mul-float v4, p6, v10

    const/high16 v9, 0x40a00000    # 5.0f

    div-float/2addr v4, v9

    goto :goto_8

    :cond_1c
    const/4 v4, 0x5

    if-le v9, v4, :cond_1e

    div-float v4, p6, v8

    goto :goto_8

    :cond_1d
    if-le v9, v6, :cond_1f

    .line 1915
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v4, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    if-ne v7, v4, :cond_1f

    :cond_1e
    mul-float v4, p6, v8

    div-float/2addr v4, v10

    goto :goto_8

    :cond_1f
    move/from16 v4, p6

    :goto_8
    iget-object v9, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1919
    invoke-virtual {v9, v4}, Lkl/ime/oh/K;->sts(F)V

    if-eqz v3, :cond_22

    .line 1921
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_25

    .line 1923
    sget-object v4, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v9, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v9, v9, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    if-ne v7, v9, :cond_20

    goto :goto_9

    :cond_20
    sget-object v7, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sub-int/2addr v1, v6

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v7, v1}, Lkl/ime/oh/I;->tf(C)Landroid/graphics/Typeface;

    move-result-object v7

    :goto_9
    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1925
    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v4, 0x200b

    if-eq v1, v4, :cond_21

    iget-object v1, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1926
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    add-float v1, v1, p7

    iget-object v4, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    add-float v4, v4, p8

    sget-object v5, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_b

    :cond_21
    iget-object v1, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1928
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    move/from16 v4, p5

    neg-float v4, v4

    div-float v5, v4, v8

    invoke-virtual {v1, v4, v5}, Landroid/graphics/RectF;->inset(FF)V

    .line 1930
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    sget-object v5, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    const v6, 0x3f6e147b    # 0.93f

    move-object v2, p1

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v1 .. v8}, Lkl/ime/oh/V;->dt(Landroid/graphics/Canvas;Ljava/lang/CharSequence;Landroid/graphics/RectF;Landroid/graphics/Paint;FFF)V

    goto :goto_b

    :cond_22
    const/4 v3, 0x1

    .line 1939
    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v4, v4, Lkl/ime/oh/I;->zw:Z

    if-eqz v4, :cond_23

    sget-object v4, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v6, 0x796d

    invoke-virtual {v4, v6}, Lkl/ime/oh/LC;->l(I)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 1940
    invoke-static {v1}, Lkl/ime/oh/AP;->zw(C)C

    move-result v1

    :cond_23
    iget-object v4, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1941
    invoke-static {v4}, Lkl/ime/oh/K;->access$2300(Lkl/ime/oh/K;)[C

    move-result-object v4

    aput-char v1, v4, v5

    .line 1944
    sget-object v1, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v4, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    if-ne v7, v4, :cond_24

    goto :goto_a

    :cond_24
    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v6, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v6}, Lkl/ime/oh/K;->access$2300(Lkl/ime/oh/K;)[C

    move-result-object v6

    aget-char v5, v6, v5

    invoke-virtual {v4, v5}, Lkl/ime/oh/I;->tf(C)Landroid/graphics/Typeface;

    move-result-object v7

    :goto_a
    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v1, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1945
    invoke-static {v1}, Lkl/ime/oh/K;->access$2300(Lkl/ime/oh/K;)[C

    move-result-object v1

    const/4 v4, 0x0

    iget-object v5, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v5, v5, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    add-float v5, v5, p7

    iget-object v6, v0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v6, v6, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    add-float v6, v6, p8

    sget-object v7, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    move-object p2, v1

    move p3, v4

    move/from16 p4, v3

    move/from16 p5, v5

    move/from16 p6, v6

    move-object/from16 p7, v7

    invoke-virtual/range {p1 .. p7}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    .line 1946
    sget-object v1, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_25
    :goto_b
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xef
        :pswitch_33
        :pswitch_32
        :pswitch_31
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_c
        0x3c -> :sswitch_b
        0x3e -> :sswitch_a
        0x5b -> :sswitch_9
        0x5d -> :sswitch_8
        0x7b -> :sswitch_7
        0x7d -> :sswitch_6
        0xa0 -> :sswitch_5
        0xab -> :sswitch_4
        0xbb -> :sswitch_3
        0x3000 -> :sswitch_2
        0x5c0f -> :sswitch_1
        0xfeff -> :sswitch_0
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x300
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x180b
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x2002
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x2007
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x202a
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private g(I)C
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/K$D1;->lr:[C

    if-eqz v0, :cond_1

    .line 2249
    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-char p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-byte v1, v1, Lkl/ime/oh/K;->st:B

    iget v2, p0, Lkl/ime/oh/K$D1;->i:I

    invoke-virtual {v0, v1, v2, p1}, Lkl/ime/oh/L;->g(III)C

    move-result p1

    :goto_0
    return p1
.end method

.method private gmc(C)Ljava/lang/String;
    .locals 2

    .line 1954
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v0, p1}, Lkl/ime/oh/L;->gmc2(C)Ljava/lang/String;

    move-result-object v0

    .line 1955
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v1, p1}, Lkl/ime/oh/L;->gmc(C)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const v1, 0xf82b

    if-ne p1, v1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lkl/ime/oh/K$D1;->hlk:Z

    :cond_0
    return-object v0
.end method

.method private h(FF)V
    .locals 10

    .line 2108
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->hc()V

    iget-object v2, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    iget p1, p0, Lkl/ime/oh/K$D1;->ski:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_c

    const/4 p1, 0x0

    if-nez v2, :cond_8

    .line 2113
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v0, v0, Lkl/ime/oh/L;->zt:I

    const/16 v1, 0x43

    if-ne v0, v1, :cond_0

    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v1, p0, Lkl/ime/oh/K$D1;->i:I

    iget v3, p0, Lkl/ime/oh/K$D1;->j:I

    invoke-virtual {v0, p1, v1, v3}, Lkl/ime/oh/L;->g(III)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/Zh;->toCJ(C)C

    move-result v0

    goto :goto_0

    .line 2114
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v0, v0, Lkl/ime/oh/L;->zt:I

    const/16 v1, 0x57

    if-ne v0, v1, :cond_1

    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v1, p0, Lkl/ime/oh/K$D1;->i:I

    iget v3, p0, Lkl/ime/oh/K$D1;->j:I

    invoke-virtual {v0, p1, v1, v3}, Lkl/ime/oh/L;->g(III)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/Zh;->toWB(C)C

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 2117
    sget v3, Lkl/ime/oh/Zh;->cjo:I

    if-eq v3, v1, :cond_4

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2

    goto :goto_1

    :cond_2
    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2119
    invoke-static {v3, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    goto :goto_2

    :cond_3
    :goto_1
    move p1, v0

    :cond_4
    :goto_2
    if-nez p1, :cond_6

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2126
    iget-boolean v0, v0, Lkl/ime/oh/K;->sw:Z

    if-eqz v0, :cond_6

    iget-object p1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2128
    iget-byte p1, p1, Lkl/ime/oh/K;->st:B

    if-eq p1, v1, :cond_5

    .line 2130
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v0, p0, Lkl/ime/oh/K$D1;->i:I

    iget v2, p0, Lkl/ime/oh/K$D1;->j:I

    invoke-virtual {p1, v1, v0, v2}, Lkl/ime/oh/L;->g(III)C

    move-result p1

    .line 2132
    invoke-direct {p0, p2, p1}, Lkl/ime/oh/K$D1;->h1(FC)V

    :cond_5
    return-void

    :cond_6
    if-nez p1, :cond_7

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2145
    iget-boolean v0, v0, Lkl/ime/oh/K;->sh:Z

    if-eqz v0, :cond_7

    .line 2146
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$2200(Lkl/ime/oh/K;)B

    move-result v0

    iget v1, p0, Lkl/ime/oh/K$D1;->i:I

    iget v3, p0, Lkl/ime/oh/K$D1;->j:I

    invoke-virtual {p1, v0, v1, v3}, Lkl/ime/oh/L;->g(III)C

    move-result p1

    :cond_7
    move v3, p1

    goto :goto_3

    :cond_8
    const/4 v3, 0x0

    :goto_3
    if-nez v3, :cond_9

    if-nez v2, :cond_9

    return-void

    :cond_9
    iget-object p1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2153
    iget-boolean p1, p1, Lkl/ime/oh/K;->sal1:Z

    if-eqz p1, :cond_a

    iget-object p1, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    if-nez p1, :cond_a

    .line 2155
    invoke-direct {p0, p2, v3}, Lkl/ime/oh/K$D1;->h1(FC)V

    goto :goto_4

    :cond_a
    iget-object p1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2159
    iget-object p1, p1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    const/high16 v0, 0x40400000    # 3.0f

    div-float/2addr p1, v0

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v0, v0, Lkl/ime/oh/K;->fs2:I

    int-to-float v0, v0

    mul-float p1, p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 2160
    iget-object v0, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    if-nez v0, :cond_b

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    const v1, 0x3f266666    # 0.65f

    mul-float v1, v1, p1

    sub-float v7, v0, v1

    const v0, -0x41800000    # -0.25f

    mul-float v8, p1, v0

    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v4, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    move-object v0, p0

    move v5, p2

    move v6, p1

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    goto :goto_4

    :cond_b
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v9, v0, Landroid/graphics/RectF;->bottom:F

    iget v1, v0, Landroid/graphics/RectF;->top:F

    const v4, 0x3fa66666    # 1.3f

    mul-float v4, v4, p1

    add-float/2addr v1, v4

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v4, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    move-object v0, p0

    move v5, p2

    move v6, p1

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iput v9, v0, Landroid/graphics/RectF;->bottom:F

    :cond_c
    :goto_4
    return-void
.end method

.method private h1(FC)V
    .locals 12

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2171
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2172
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr v1, v2

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v2, v2, Lkl/ime/oh/K;->fs2:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v9, v1, v2

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2173
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const v3, 0x3f933333    # 1.15f

    mul-float v3, v3, v9

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 2174
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    const v2, 0x3f266666    # 0.65f

    mul-float v2, v2, v9

    sub-float v10, v1, v2

    iget-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v5, 0x0

    iget-object v7, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    const/4 v11, 0x0

    move-object v3, p0

    move v6, p2

    move v8, p1

    invoke-direct/range {v3 .. v11}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    iget-object p1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2175
    iget-object p1, p1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method private h4d(FF[C)V
    .locals 25

    move-object/from16 v9, p0

    move-object/from16 v10, p3

    .line 1991
    invoke-direct/range {p0 .. p0}, Lkl/ime/oh/K$D1;->hc()V

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1992
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    const/4 v11, 0x0

    move/from16 v1, p1

    invoke-virtual {v0, v1, v11}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1994
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    iget-object v2, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v2, v2, Lkl/ime/oh/K;->fs2:I

    int-to-float v2, v2

    mul-float v0, v0, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v12, v0, v2

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1996
    invoke-virtual {v0, v12}, Lkl/ime/oh/K;->sts(F)V

    .line 1997
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v13, 0x0

    if-nez v10, :cond_0

    const/4 v14, 0x0

    goto :goto_0

    .line 1998
    :cond_0
    array-length v0, v10

    move v14, v0

    :goto_0
    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1999
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    mul-float v0, v0, v1

    const/high16 v2, 0x40e00000    # 7.0f

    div-float v15, v0, v2

    const/high16 v16, 0x40000000    # 2.0f

    div-float v8, p2, v16

    neg-float v0, v8

    div-float v17, v0, v16

    const/4 v2, 0x4

    .line 2007
    aget-char v0, v10, v13

    const/16 v3, 0xe5

    const/high16 v4, 0x40c00000    # 6.0f

    const/4 v5, 0x2

    const/4 v7, 0x1

    if-ne v0, v3, :cond_1

    if-le v14, v7, :cond_3

    .line 2010
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2011
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    sub-float/2addr v0, v12

    div-float/2addr v0, v4

    .line 2012
    iget-object v1, v9, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v2, v9, Lkl/ime/oh/K$D1;->gt9:[C

    const/16 v20, 0x1

    array-length v3, v2

    add-int/lit8 v21, v3, -0x2

    iget-object v3, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v22

    iget-object v3, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sub-float v23, v3, v0

    sget-object v24, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    move-object/from16 v18, v1

    move-object/from16 v19, v2

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    div-float v12, v12, v16

    sub-float v0, v17, v12

    iget-object v1, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2019
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v1, v11, v0}, Landroid/graphics/RectF;->offset(FF)V

    return-void

    :cond_1
    const/16 v3, 0xf2

    if-ne v0, v3, :cond_2

    if-le v14, v7, :cond_3

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2025
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    sub-float/2addr v0, v12

    div-float v0, v0, v16

    .line 2026
    sget-object v2, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2027
    iget-object v2, v9, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v3, v9, Lkl/ime/oh/K$D1;->gt9:[C

    const/16 v19, 0x2

    array-length v4, v3

    add-int/lit8 v20, v4, -0x2

    iget-object v4, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    div-float v1, v15, v1

    sub-float v21, v4, v1

    iget-object v1, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v22, v1, v0

    sget-object v23, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2029
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    neg-float v1, v15

    div-float v1, v1, v16

    const/high16 v2, 0x40800000    # 4.0f

    div-float/2addr v15, v2

    sub-float/2addr v1, v15

    invoke-virtual {v0, v1, v11}, Landroid/graphics/RectF;->offset(FF)V

    .line 2033
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void

    :cond_2
    const/16 v1, 0xf3

    if-ne v0, v1, :cond_3

    const/4 v0, 0x3

    const/16 v18, 0x3

    const/16 v19, 0x0

    goto :goto_1

    :cond_3
    const/16 v18, 0x2

    const/16 v19, 0x1

    :goto_1
    const/16 v6, 0x20

    const/4 v0, 0x5

    if-le v14, v0, :cond_4

    .line 2041
    aget-char v0, v10, v0

    if-eq v0, v6, :cond_4

    const/4 v0, 0x1

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    :goto_2
    const/16 v5, 0x9

    if-le v14, v5, :cond_5

    .line 2042
    aget-char v1, v10, v5

    if-eq v1, v6, :cond_5

    const/16 v20, 0x1

    goto :goto_3

    :cond_5
    const/16 v20, 0x0

    :goto_3
    const/16 v3, 0x8

    if-le v14, v3, :cond_6

    .line 2043
    aget-char v1, v10, v3

    if-eq v1, v6, :cond_6

    const/16 v21, 0x1

    goto :goto_4

    :cond_6
    const/16 v21, 0x0

    :goto_4
    if-nez v0, :cond_8

    if-nez v20, :cond_8

    if-eqz v21, :cond_7

    goto :goto_5

    :cond_7
    move/from16 v20, v8

    const/16 v13, 0x20

    const/16 v24, 0x1

    goto :goto_8

    :cond_8
    :goto_5
    iget-object v1, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2046
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v8

    iput v3, v1, Landroid/graphics/RectF;->bottom:F

    div-float v1, v12, v4

    sub-float v22, v11, v1

    if-eqz v0, :cond_9

    const/4 v3, 0x5

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    const/16 v23, 0x8

    const/16 v24, 0x9

    move/from16 v5, v22

    const/16 v13, 0x20

    move v6, v12

    .line 2049
    invoke-direct/range {v0 .. v6}, Lkl/ime/oh/K$D1;->d4d([CIIFFF)V

    goto :goto_6

    :cond_9
    const/16 v13, 0x20

    const/16 v23, 0x8

    const/16 v24, 0x9

    :goto_6
    if-eqz v20, :cond_a

    .line 2050
    iget-object v1, v9, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v2, 0x0

    aget-char v3, v10, v24

    iget-object v4, v9, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    const/4 v5, 0x0

    neg-float v6, v15

    move-object/from16 v0, p0

    move/from16 v20, v6

    move v6, v12

    const/16 v24, 0x1

    move/from16 v7, v20

    move/from16 v20, v8

    move/from16 v8, v22

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    goto :goto_7

    :cond_a
    move/from16 v20, v8

    const/16 v24, 0x1

    :goto_7
    if-eqz v21, :cond_b

    .line 2051
    iget-object v1, v9, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v2, 0x0

    aget-char v3, v10, v23

    iget-object v4, v9, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move v6, v12

    move v7, v15

    move/from16 v8, v22

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    :cond_b
    div-float v0, v12, v16

    sub-float v17, v17, v0

    :goto_8
    add-int/lit8 v0, v18, 0x1

    if-le v14, v0, :cond_c

    .line 2055
    aget-char v0, v10, v0

    if-eq v0, v13, :cond_c

    const/4 v7, 0x1

    goto :goto_9

    :cond_c
    const/4 v7, 0x0

    :goto_9
    const/4 v8, 0x6

    if-le v14, v8, :cond_d

    .line 2056
    aget-char v0, v10, v8

    if-eq v0, v13, :cond_d

    const/16 v21, 0x1

    goto :goto_a

    :cond_d
    const/16 v21, 0x0

    :goto_a
    const/4 v6, 0x7

    if-le v14, v6, :cond_e

    .line 2057
    aget-char v0, v10, v6

    if-eq v0, v13, :cond_e

    const/4 v13, 0x1

    goto :goto_b

    :cond_e
    const/4 v13, 0x0

    :goto_b
    if-nez v7, :cond_10

    if-nez v13, :cond_10

    if-eqz v21, :cond_f

    goto :goto_d

    :cond_f
    :goto_c
    move/from16 v0, v17

    goto :goto_f

    :cond_10
    :goto_d
    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2060
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->top:F

    add-float v1, v1, v20

    iput v1, v0, Landroid/graphics/RectF;->top:F

    if-eqz v7, :cond_11

    const/4 v3, 0x3

    const/4 v4, 0x0

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2061
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    sub-float v5, v12, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, v18

    const/4 v14, 0x7

    move v6, v12

    invoke-direct/range {v0 .. v6}, Lkl/ime/oh/K$D1;->d4d([CIIFFF)V

    goto :goto_e

    :cond_11
    const/4 v14, 0x7

    :goto_e
    if-eqz v21, :cond_12

    .line 2063
    iget-object v1, v9, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v2, 0x0

    aget-char v3, v10, v8

    iget-object v4, v9, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    const/4 v5, 0x0

    neg-float v7, v15

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    sub-float v8, v12, v0

    move-object/from16 v0, p0

    move v6, v12

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    :cond_12
    if-eqz v13, :cond_13

    .line 2064
    iget-object v1, v9, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v2, 0x0

    aget-char v3, v10, v14

    iget-object v4, v9, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    const/4 v5, 0x0

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    sub-float v8, v12, v0

    move-object/from16 v0, p0

    move v6, v12

    move v7, v15

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    :cond_13
    div-float v0, v12, v16

    add-float v17, v17, v0

    goto :goto_c

    :goto_f
    iget-object v1, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2072
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v1, v11, v0}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2074
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    sub-float/2addr v0, v12

    div-float v0, v0, v16

    if-eqz v19, :cond_14

    const/4 v2, 0x1

    const/4 v3, 0x2

    neg-float v4, v15

    neg-float v7, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move v5, v7

    move v6, v12

    .line 2079
    invoke-direct/range {v0 .. v6}, Lkl/ime/oh/K$D1;->d4d([CIIFFF)V

    const/4 v2, 0x3

    const/4 v3, 0x4

    move v4, v15

    .line 2082
    invoke-direct/range {v0 .. v6}, Lkl/ime/oh/K$D1;->d4d([CIIFFF)V

    :cond_14
    return-void
.end method

.method private hc()V
    .locals 3

    .line 2095
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    iget v1, p0, Lkl/ime/oh/K$D1;->q:I

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0xe

    aget v0, v0, v1

    if-nez v0, :cond_0

    .line 2097
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    iget v2, p0, Lkl/ime/oh/K$D1;->q:I

    add-int/lit8 v2, v2, 0x2

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2098
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    const/16 v1, 0xaa

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_0

    .line 2100
    :cond_0
    sget-object v1, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    :goto_0
    return-void
.end method

.method private i()V
    .locals 12

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/oh/K$D1;->ski:I

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1374
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    invoke-static {v1, v2}, Lkl/ime/oh/K;->access$1600(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 1375
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v1, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    iput-object v1, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    iput-object v1, p0, Lkl/ime/oh/K$D1;->gt9:[C

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    const/4 v3, 0x0

    .line 1380
    invoke-static {v2, v3}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1381
    iget-boolean v2, v2, Lkl/ime/oh/K;->sh:Z

    iput-boolean v2, p0, Lkl/ime/oh/K$D1;->sh1:Z

    .line 1383
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->st()V

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1391
    iget-byte v2, v2, Lkl/ime/oh/K;->st:B

    const/16 v4, 0xd

    const/4 v5, 0x2

    if-eq v2, v4, :cond_1

    sget-object v2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean v2, v2, Lkl/ime/oh/C;->moved:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lkl/ime/oh/K$D1;->cm:[I

    sget-object v4, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v6, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-byte v6, v6, Lkl/ime/oh/K;->st:B

    iget v7, p0, Lkl/ime/oh/K$D1;->i:I

    iget v8, p0, Lkl/ime/oh/K$D1;->j:I

    invoke-virtual {v4, v6, v7, v8}, Lkl/ime/oh/L;->co(III)B

    move-result v4

    aget v2, v2, v4

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x2

    :goto_1
    iput v2, p0, Lkl/ime/oh/K$D1;->q:I

    iput-object v1, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1397
    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    const/16 v2, 0x20

    const/4 v4, 0x1

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1398
    invoke-static {v1, v4}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    .line 1399
    :cond_2
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->ic()V

    iget-object v1, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 1400
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v4, :cond_3

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v6, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    .line 1402
    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v1, v3}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    .line 1403
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->ic()V

    :cond_3
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1406
    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    if-eq v1, v4, :cond_19

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1407
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v3, p0, Lkl/ime/oh/K$D1;->gw1:I

    int-to-float v3, v3

    iget v6, p0, Lkl/ime/oh/K$D1;->gh1:I

    int-to-float v6, v6

    invoke-virtual {v1, v3, v6}, Landroid/graphics/RectF;->inset(FF)V

    .line 1408
    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v3, p0, Lkl/ime/oh/K$D1;->c3:Landroid/graphics/Canvas;

    if-eq v1, v3, :cond_7

    .line 1410
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    iget v1, p0, Lkl/ime/oh/K$D1;->q:I

    add-int/2addr v1, v4

    aget v0, v0, v1

    iget v1, p0, Lkl/ime/oh/K$D1;->ski:I

    if-ne v1, v2, :cond_6

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1412
    iget-object v1, v1, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    if-eqz v1, :cond_4

    const/16 v0, -0x56

    const/16 v6, -0x56

    goto :goto_2

    .line 1415
    :cond_4
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    const/16 v2, 0x10

    aget v1, v1, v2

    if-nez v1, :cond_5

    const v1, 0xffffff

    if-ne v0, v1, :cond_6

    const v0, 0x30777777

    const v6, 0x30777777

    goto :goto_2

    :cond_5
    move v6, v1

    goto :goto_2

    :cond_6
    move v6, v0

    :goto_2
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v2, p0, Lkl/ime/oh/K$D1;->q:I

    .line 1424
    iget-object v3, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v4, 0x0

    iget v5, p0, Lkl/ime/oh/K$D1;->ski:I

    invoke-static/range {v1 .. v6}, Lkl/ime/oh/K;->access$1800(Lkl/ime/oh/K;ILandroid/graphics/Canvas;FII)V

    goto/16 :goto_8

    :cond_7
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1428
    invoke-static {v1}, Lkl/ime/oh/K;->access$1900(Lkl/ime/oh/K;)Z

    move-result v1

    const/4 v3, 0x5

    if-eqz v1, :cond_8

    iget-object v6, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v7, p0, Lkl/ime/oh/K$D1;->q:I

    .line 1434
    iget-object v8, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v9, 0x0

    iget v10, p0, Lkl/ime/oh/K$D1;->ski:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    aget v11, v1, v3

    invoke-static/range {v6 .. v11}, Lkl/ime/oh/K;->access$1800(Lkl/ime/oh/K;ILandroid/graphics/Canvas;FII)V

    :cond_8
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v6, p0, Lkl/ime/oh/K$D1;->q:I

    add-int/2addr v6, v4

    .line 1436
    sget-object v7, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v7}, Lkl/ime/oh/K;->ss(ILandroid/graphics/Paint;)V

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1437
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v6, 0x41200000    # 10.0f

    div-float/2addr v1, v6

    iget-object v6, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1438
    iget-object v6, v6, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    div-float/2addr v6, v7

    iget-object v7, p0, Lkl/ime/oh/K$D1;->gt9:[C

    if-eqz v7, :cond_9

    .line 1440
    invoke-direct {p0, v6, v1, v7}, Lkl/ime/oh/K$D1;->h4d(FF[C)V

    goto :goto_3

    :cond_9
    iget-boolean v7, p0, Lkl/ime/oh/K$D1;->sh1:Z

    if-nez v7, :cond_a

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1443
    iget-boolean v7, v7, Lkl/ime/oh/K;->sw:Z

    if-eqz v7, :cond_b

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v7}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v7

    and-int/2addr v7, v5

    if-eqz v7, :cond_b

    :cond_a
    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-byte v7, v7, Lkl/ime/oh/K;->st:B

    if-eqz v7, :cond_d

    :cond_b
    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-byte v7, v7, Lkl/ime/oh/K;->st:B

    if-gt v7, v4, :cond_c

    iget-boolean v7, p0, Lkl/ime/oh/K$D1;->sh1:Z

    if-nez v7, :cond_d

    :cond_c
    iget-object v7, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    if-eqz v7, :cond_e

    .line 1445
    :cond_d
    invoke-direct {p0, v6, v1}, Lkl/ime/oh/K$D1;->h(FF)V

    :cond_e
    :goto_3
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1447
    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v6, 0x42400000    # 48.0f

    mul-float v1, v1, v6

    iget-object v6, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v6, v6, Lkl/ime/oh/K;->fs:I

    mul-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    div-float/2addr v1, v6

    iget-object v6, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1448
    iget-object v6, v6, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v6, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 1449
    sget-object v6, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1454
    sget-object v6, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v6, v6, Lkl/ime/oh/V;->co:[I

    iget-boolean v7, p0, Lkl/ime/oh/K$D1;->on:Z

    if-nez v7, :cond_13

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1459
    iget-boolean v7, v7, Lkl/ime/oh/K;->lck:Z

    if-eqz v7, :cond_f

    iget v7, p0, Lkl/ime/oh/K$D1;->ski:I

    if-eq v7, v3, :cond_13

    :cond_f
    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v7, v7, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v7, v7, Lkl/ime/oh/K$MT;->b:B

    if-ne v7, v4, :cond_10

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1456
    invoke-static {v7}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v7

    const v8, 0xf85a

    if-eq v7, v8, :cond_13

    :cond_10
    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1457
    invoke-virtual {v7}, Lkl/ime/oh/K;->shd()Z

    move-result v7

    const-string v8, "\u21ea"

    if-eqz v7, :cond_11

    iget-object v7, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    if-eq v7, v8, :cond_13

    :cond_11
    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1458
    invoke-static {v7}, Lkl/ime/oh/K;->access$2000(Lkl/ime/oh/K;)Z

    move-result v7

    if-nez v7, :cond_13

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v7}, Lkl/ime/oh/K;->access$2100(Lkl/ime/oh/K;)Z

    move-result v7

    if-nez v7, :cond_13

    iget-object v7, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    if-ne v7, v8, :cond_12

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-boolean v7, v7, Lkl/ime/oh/K;->sel:Z

    if-eqz v7, :cond_12

    goto :goto_4

    :cond_12
    iget v3, p0, Lkl/ime/oh/K$D1;->q:I

    add-int/2addr v3, v5

    .line 1461
    :cond_13
    :goto_4
    aget v3, v6, v3

    iget v6, p0, Lkl/ime/oh/K$D1;->ski:I

    if-ne v6, v2, :cond_15

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1465
    iget-object v2, v2, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    if-nez v2, :cond_14

    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v2, v2, Lkl/ime/oh/V;->co:[I

    const/16 v6, 0x11

    aget v2, v2, v6

    goto :goto_5

    :cond_14
    const v2, -0xff8856

    :goto_5
    if-eqz v2, :cond_15

    move v3, v2

    .line 1469
    :cond_15
    sget-object v2, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1476
    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    .line 1478
    invoke-direct {p0, v1, v2}, Lkl/ime/oh/K$D1;->t(FF)V

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1480
    iget-object v1, v1, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v2, v2, Lkl/ime/oh/K$TE1;->x2:I

    int-to-float v2, v2

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v3, v3, Lkl/ime/oh/K$TE1;->y2:I

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_19

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1481
    iget-object v1, v1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v1, v1, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v1, v1, Lkl/ime/oh/TE$T;->lp:Z

    if-eqz v1, :cond_17

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v1

    and-int/2addr v1, v5

    if-nez v1, :cond_17

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-byte v1, v1, Lkl/ime/oh/K;->st:B

    if-ge v1, v5, :cond_17

    iget-object v1, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    if-nez v1, :cond_17

    iget v1, p0, Lkl/ime/oh/K$D1;->ski:I

    if-ne v1, v0, :cond_17

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1483
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-boolean v2, v2, Lkl/ime/oh/K;->sw:Z

    if-eqz v2, :cond_16

    goto :goto_6

    :cond_16
    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v2}, Lkl/ime/oh/K;->access$2200(Lkl/ime/oh/K;)B

    move-result v4

    :goto_6
    iget v2, p0, Lkl/ime/oh/K$D1;->i:I

    iget v3, p0, Lkl/ime/oh/K$D1;->j:I

    invoke-virtual {v1, v4, v2, v3}, Lkl/ime/oh/L;->g(III)C

    move-result v1

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$702(Lkl/ime/oh/K;C)C

    goto :goto_7

    :cond_17
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    .line 1485
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$1202(Lkl/ime/oh/K;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1486
    invoke-static {v0}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$702(Lkl/ime/oh/K;C)C

    :goto_7
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1488
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v0, v0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v0, v0, Lkl/ime/oh/TE$T;->lp:Z

    if-nez v0, :cond_18

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$1600(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    :cond_18
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    .line 1489
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$1002(Lkl/ime/oh/K;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_19
    :goto_8
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1494
    iget-object v0, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iput v1, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1495
    iget-object v0, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lkl/ime/oh/K$D1;->kw:F

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    return-void
.end method

.method private ic()V
    .locals 6

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->on:Z

    :try_start_0
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2265
    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    shr-int/lit8 v1, v1, 0x8

    const/16 v2, 0xf2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_d

    const/16 v2, 0xf3

    if-eq v1, v2, :cond_c

    const/16 v2, 0xfa

    if-eq v1, v2, :cond_b

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    goto/16 :goto_3

    .line 2335
    :pswitch_0
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v4}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v4

    invoke-virtual {v1, v4}, Lkl/ime/oh/L;->f8s(C)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    .line 2336
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    iput-object v1, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2337
    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_3

    .line 2354
    :sswitch_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ps:Z

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->on:Z

    goto/16 :goto_3

    .line 2350
    :sswitch_1
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ap:Z

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->on:Z

    goto/16 :goto_3

    .line 2346
    :sswitch_2
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->aA:Z

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->on:Z

    goto/16 :goto_3

    .line 2342
    :sswitch_3
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->p:Z

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->on:Z

    goto/16 :goto_3

    .line 2339
    :sswitch_4
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->on:Z

    goto/16 :goto_3

    :sswitch_5
    const/4 v1, 0x5

    iput v1, p0, Lkl/ime/oh/K$D1;->ski:I

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->sh1:Z

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2407
    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    if-eqz v0, :cond_e

    iput-boolean v3, p0, Lkl/ime/oh/K$D1;->hlk:Z

    goto/16 :goto_3

    :sswitch_6
    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->sh1:Z

    .line 2384
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v1, v1, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    const/16 v4, 0x20

    if-eqz v1, :cond_0

    const-string v0, "Clear"

    iput-object v0, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    iput v4, p0, Lkl/ime/oh/K$D1;->ski:I

    goto/16 :goto_2

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2387
    iget-byte v1, v1, Lkl/ime/oh/K;->st:B

    const/16 v5, 0xb

    if-ne v1, v5, :cond_1

    const-string v0, "Emoji"

    iput-object v0, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    iput v4, p0, Lkl/ime/oh/K$D1;->ski:I

    goto/16 :goto_2

    .line 2390
    :cond_1
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean v1, v1, Lkl/ime/oh/C;->moved:Z

    if-eqz v1, :cond_2

    const-string v0, ". . ."

    iput-object v0, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    iput v4, p0, Lkl/ime/oh/K$D1;->ski:I

    goto/16 :goto_2

    :cond_2
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2393
    iget-byte v1, v1, Lkl/ime/oh/K;->st:B

    if-gt v1, v3, :cond_8

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->sbl:Z

    if-eqz v1, :cond_8

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v1, v1, v5

    iget-object v5, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v5}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v5

    cmpg-float v1, v1, v5

    if-gez v1, :cond_3

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2397
    iget-object v1, v1, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    goto :goto_0

    :cond_4
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$2000(Lkl/ime/oh/K;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$2100(Lkl/ime/oh/K;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "ctrl-alt"

    goto :goto_0

    :cond_5
    const-string v0, "ctrl"

    goto :goto_0

    :cond_6
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2398
    invoke-static {v1}, Lkl/ime/oh/K;->access$2100(Lkl/ime/oh/K;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "alt"

    goto :goto_0

    :cond_7
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1, v0}, Lkl/ime/oh/LC;->nm1(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    iput v4, p0, Lkl/ime/oh/K$D1;->ski:I

    iput-object v2, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    goto :goto_2

    .line 2394
    :cond_8
    :goto_1
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    const v1, 0xf822

    invoke-virtual {v0, v1}, Lkl/ime/oh/L;->f8s(C)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    .line 2395
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    iput-object v0, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    :goto_2
    iput-boolean v3, p0, Lkl/ime/oh/K$D1;->hs:Z

    goto/16 :goto_3

    :sswitch_7
    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->sh1:Z

    .line 2374
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->size()I

    move-result v0

    if-lez v0, :cond_a

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v0

    if-nez v0, :cond_9

    sget-boolean v0, Lkl/ime/oh/Zh;->ty:Z

    if-eqz v0, :cond_a

    :cond_9
    const-string v0, "\u78ba\u5b9a\u200b"

    iput-object v0, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    .line 2377
    :cond_a
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->es:Z

    if-eqz v0, :cond_e

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->cl:Ljava/lang/CharSequence;

    if-eqz v0, :cond_e

    .line 2378
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->cl:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    goto/16 :goto_3

    :sswitch_8
    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->sh1:Z

    goto/16 :goto_3

    :sswitch_9
    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->sh1:Z

    goto/16 :goto_3

    :pswitch_1
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2419
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v3}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v3

    invoke-virtual {v2, v3}, Lkl/ime/oh/L;->g123(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v1, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    const-string v0, "123"

    iput-object v0, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    goto/16 :goto_3

    :pswitch_2
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2434
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v3}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v3

    invoke-virtual {v2, v3}, Lkl/ime/oh/L;->gSym(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v1, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    const-string v0, "Sym"

    iput-object v0, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    goto/16 :goto_3

    :pswitch_3
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2439
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v3}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v3

    invoke-virtual {v2, v3}, Lkl/ime/oh/L;->gALt(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v1, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    const-string v0, "AltGr"

    iput-object v0, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    goto/16 :goto_3

    :pswitch_4
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2429
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v3}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v3

    invoke-virtual {v2, v3}, Lkl/ime/oh/L;->gEd(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v1, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    const-string v0, "Edit"

    iput-object v0, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    goto/16 :goto_3

    .line 2305
    :pswitch_5
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    invoke-virtual {v0, v1}, Lkl/ime/oh/L;->gxk(C)[C

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->gt9:[C

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2306
    aget-char v0, v0, v3

    invoke-static {v1, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    iput-object v2, p0, Lkl/ime/oh/K$D1;->gt9:[C

    goto :goto_3

    .line 2301
    :pswitch_6
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    invoke-virtual {v0, v1}, Lkl/ime/oh/L;->gmt(C)[C

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->gt9:[C

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2302
    array-length v2, v0

    sub-int/2addr v2, v3

    aget-char v0, v0, v2

    invoke-static {v1, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    goto :goto_3

    :pswitch_7
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2424
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v3}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v3

    invoke-virtual {v2, v3}, Lkl/ime/oh/L;->gFn(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v1, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    const-string v0, "Fn"

    iput-object v0, p0, Lkl/ime/oh/K$D1;->hs1:Ljava/lang/String;

    goto :goto_3

    .line 2311
    :cond_b
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    invoke-virtual {v0, v1}, Lkl/ime/oh/L;->g4d(C)[C

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->gt9:[C

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2312
    aget-char v0, v0, v3

    invoke-static {v1, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    goto :goto_3

    .line 2320
    :cond_c
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    invoke-virtual {v0, v1}, Lkl/ime/oh/L;->g32(C)[C

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->gt9:[C

    goto :goto_3

    .line 2297
    :cond_d
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    invoke-virtual {v0, v1}, Lkl/ime/oh/L;->g14(C)[C

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->gt9:[C

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2298
    aget-char v0, v0, v3

    invoke-static {v1, v0}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    nop

    :cond_e
    :goto_3
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2456
    iget-boolean v0, v0, Lkl/ime/oh/K;->auc:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2457
    invoke-static {v0}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    :cond_f
    return-void

    :pswitch_data_0
    .packed-switch 0xe4
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xf5
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0xf812 -> :sswitch_9
        0xf813 -> :sswitch_9
        0xf819 -> :sswitch_9
        0xf81e -> :sswitch_8
        0xf81f -> :sswitch_7
        0xf820 -> :sswitch_9
        0xf822 -> :sswitch_6
        0xf825 -> :sswitch_9
        0xf82b -> :sswitch_5
        0xf82f -> :sswitch_9
        0xf831 -> :sswitch_9
        0xf832 -> :sswitch_9
        0xf833 -> :sswitch_9
        0xf834 -> :sswitch_9
        0xf844 -> :sswitch_4
        0xf845 -> :sswitch_3
        0xf846 -> :sswitch_2
        0xf847 -> :sswitch_1
        0xf848 -> :sswitch_0
    .end sparse-switch
.end method

.method private p()V
    .locals 13

    .line 1200
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->ps:Lkl/ime/oh/V$PS;

    iget-byte v0, v0, Lkl/ime/oh/V$PS;->d:B

    const/4 v9, 0x0

    if-lez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1201
    invoke-static {v0}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    div-float/2addr v0, v1

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1202
    iget-object v1, v1, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v2, v2, Lkl/ime/oh/V;->co:[I

    const/4 v3, 0x5

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1203
    iget-object v1, v1, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    const/16 v2, 0x88

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1204
    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v2}, Lkl/ime/oh/V;->osX()I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v9, v2

    iget v3, p0, Lkl/ime/oh/K$D1;->oy:I

    neg-int v3, v3

    int-to-float v3, v3

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1205
    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v2}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v2

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v3}, Lkl/ime/oh/V;->osX()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v3}, Lkl/ime/oh/K;->access$000(Lkl/ime/oh/K;)F

    move-result v3

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v4}, Lkl/ime/oh/K;->access$500(Lkl/ime/oh/K;)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1207
    iget-object v0, v0, Lkl/ime/oh/K;->scm:Lkl/ime/oh/K$SCM;

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1209
    invoke-static {v0}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v0

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-nez v0, :cond_3

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v0, v0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v0, v0, Lkl/ime/oh/TE$T;->lp:Z

    if-nez v0, :cond_3

    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-boolean v0, v0, Lkl/ime/oh/S;->pp:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$700(Lkl/ime/oh/K;)C

    move-result v0

    const/16 v2, 0x21ea

    if-ne v0, v2, :cond_12

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1210
    invoke-static {v0}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v0

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_12

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$700(Lkl/ime/oh/K;)C

    move-result v0

    const/16 v2, 0x20

    if-eq v0, v2, :cond_12

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$700(Lkl/ime/oh/K;)C

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1212
    invoke-static {v0}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object v0

    if-nez v0, :cond_12

    :cond_3
    iget v0, p0, Lkl/ime/oh/K$D1;->kh:F

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v0, v0, v2

    const/high16 v3, 0x40a00000    # 5.0f

    div-float/2addr v0, v3

    iput v0, p0, Lkl/ime/oh/K$D1;->kh:F

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1217
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v0, v0, Lkl/ime/oh/K$TE1;->y2:I

    int-to-float v0, v0

    iget v3, p0, Lkl/ime/oh/K$D1;->kh:F

    sub-float/2addr v0, v3

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v3, v3, Lkl/ime/oh/K;->po:I

    int-to-float v3, v3

    sub-float/2addr v0, v3

    iget v3, p0, Lkl/ime/oh/K$D1;->kh:F

    iget v4, p0, Lkl/ime/oh/K$D1;->oy:I

    int-to-float v4, v4

    sub-float/2addr v3, v4

    cmpg-float v4, v0, v3

    if-gez v4, :cond_4

    move v0, v3

    :cond_4
    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1221
    iget-object v3, v3, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v4, v4, Lkl/ime/oh/K$TE1;->x2:I

    int-to-float v4, v4

    iget v5, p0, Lkl/ime/oh/K$D1;->kh:F

    sub-float/2addr v4, v5

    sub-float v5, v0, v5

    iget-object v6, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v6, v6, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v6, v6, Lkl/ime/oh/K$TE1;->x2:I

    int-to-float v6, v6

    iget v7, p0, Lkl/ime/oh/K$D1;->kh:F

    add-float/2addr v6, v7

    add-float/2addr v0, v7

    invoke-virtual {v3, v4, v5, v6, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1223
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->co:[I

    const/16 v4, 0xb

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1225
    iget-object v0, v0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->co:[I

    const/16 v4, 0xa

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1226
    iget-object v0, v0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1227
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1228
    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    const/16 v3, 0xc

    const/high16 v4, 0x40000000    # 2.0f

    if-lt v0, v3, :cond_5

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1229
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v3, p0, Lkl/ime/oh/K$D1;->kh:F

    neg-float v3, v3

    mul-float v3, v3, v4

    invoke-virtual {v0, v3, v9}, Landroid/graphics/RectF;->inset(FF)V

    :cond_5
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1231
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    neg-float v0, v0

    iget v3, p0, Lkl/ime/oh/K$D1;->oy:I

    mul-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    sub-float/2addr v0, v3

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1232
    iget-object v3, v3, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    neg-float v3, v3

    cmpg-float v5, v0, v9

    if-gez v5, :cond_6

    const/4 v0, 0x0

    :cond_6
    cmpg-float v5, v3, v9

    if-gez v5, :cond_7

    const/4 v3, 0x0

    :cond_7
    iget-object v5, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1237
    iget-object v5, v5, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v5, v3, v0}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1238
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v0, v0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v0, v0, Lkl/ime/oh/TE$T;->lp:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$800(Lkl/ime/oh/K;)[C

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1241
    iget-object v0, v0, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v3, 0x41800000    # 16.0f

    div-float/2addr v0, v3

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1242
    iget-object v3, v3, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v5, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v5, v5, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v5, v0

    iput v5, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1243
    iget-object v3, v3, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v5, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v5, v5, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v6, v6, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    sub-float/2addr v5, v6

    add-float/2addr v5, v0

    iput v5, v3, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1244
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    neg-float v0, v0

    iget v3, p0, Lkl/ime/oh/K$D1;->oy:I

    int-to-float v3, v3

    sub-float/2addr v0, v3

    cmpg-float v3, v0, v9

    if-gez v3, :cond_8

    const/4 v0, 0x0

    :cond_8
    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1247
    iget-object v3, v3, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v3, v9, v0}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1249
    invoke-static {v0}, Lkl/ime/oh/K;->access$800(Lkl/ime/oh/K;)[C

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v3, v0, -0x2

    iget-object v5, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1250
    iget-object v5, v5, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    int-to-float v6, v3

    mul-float v5, v5, v6

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1253
    iget-object v7, v7, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget-object v8, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v8}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v8

    div-float/2addr v8, v4

    cmpg-float v4, v7, v8

    if-gez v4, :cond_9

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1254
    iget-object v4, v4, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v7, v7, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget-object v8, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v8, v8, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v8

    div-float/2addr v8, v2

    add-float/2addr v7, v8

    iput v7, v4, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1256
    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v5

    iput v4, v2, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1257
    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v4}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v4

    cmpl-float v2, v2, v4

    if-lez v2, :cond_a

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v4}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v4

    iput v4, v2, Landroid/graphics/RectF;->right:F

    goto :goto_0

    :cond_9
    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1259
    iget-object v4, v4, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v7, v7, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    iget-object v8, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v8, v8, Lkl/ime/oh/K;->rs:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v8

    div-float/2addr v8, v2

    sub-float/2addr v7, v8

    iput v7, v4, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1260
    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v5

    iput v4, v2, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1261
    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    cmpg-float v2, v2, v9

    if-gez v2, :cond_a

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iput v9, v2, Landroid/graphics/RectF;->left:F

    :cond_a
    :goto_0
    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1265
    iget-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v5, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v5, v5, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v7, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v7, v7, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4, v5, v7}, Lkl/ime/oh/K;->drr(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1266
    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float v10, v2, v6

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1267
    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v10

    iput v4, v2, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1268
    iget-object v2, v2, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    const/high16 v4, 0x40800000    # 4.0f

    div-float v4, v10, v4

    invoke-virtual {v2, v9, v4}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1269
    iget-object v2, v2, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v2, v2, Lkl/ime/oh/K$TE1;->x:I

    int-to-float v2, v2

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v4

    div-float/2addr v2, v10

    float-to-int v2, v2

    if-lt v2, v3, :cond_b

    add-int/lit8 v2, v0, -0x3

    goto :goto_1

    :cond_b
    if-gez v2, :cond_c

    const/4 v2, -0x1

    :cond_c
    :goto_1
    add-int/lit8 v11, v2, 0x2

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1275
    invoke-static {v0}, Lkl/ime/oh/K;->access$800(Lkl/ime/oh/K;)[C

    move-result-object v2

    aget-char v2, v2, v11

    invoke-static {v0, v2}, Lkl/ime/oh/K;->access$902(Lkl/ime/oh/K;C)C

    const/4 v12, 0x2

    :goto_2
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1276
    invoke-static {v0}, Lkl/ime/oh/K;->access$800(Lkl/ime/oh/K;)[C

    move-result-object v0

    array-length v0, v0

    if-ge v12, v0, :cond_e

    .line 1277
    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v2, 0x0

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$800(Lkl/ime/oh/K;)[C

    move-result-object v0

    aget-char v3, v0, v12

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$1000(Lkl/ime/oh/K;)Landroid/graphics/Typeface;

    move-result-object v4

    const/4 v5, 0x0

    if-ne v11, v12, :cond_d

    const v0, 0x3f4ccccd    # 0.8f

    goto :goto_3

    :cond_d
    const v0, 0x3f266666    # 0.65f

    :goto_3
    mul-float v0, v0, v10

    move v6, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1278
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0, v10, v9}, Landroid/graphics/RectF;->offset(FF)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_e
    return-void

    :cond_f
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1285
    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object v5, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v5, v5, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3, v5}, Lkl/ime/oh/K;->drr(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1286
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v1, p0, Lkl/ime/oh/K$D1;->kh:F

    mul-float v1, v1, v4

    div-float/2addr v1, v2

    invoke-virtual {v0, v9, v1}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1287
    invoke-static {v0}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object v0

    if-eqz v0, :cond_10

    .line 1289
    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v2, 0x0

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$900(Lkl/ime/oh/K;)C

    move-result v3

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$1000(Lkl/ime/oh/K;)Landroid/graphics/Typeface;

    move-result-object v4

    const/4 v5, 0x0

    iget v6, p0, Lkl/ime/oh/K$D1;->kh:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    goto :goto_4

    :cond_10
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1290
    invoke-static {v0}, Lkl/ime/oh/K;->access$1100(Lkl/ime/oh/K;)C

    move-result v0

    if-eqz v0, :cond_11

    .line 1291
    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    const/4 v2, 0x0

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$1100(Lkl/ime/oh/K;)C

    move-result v3

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$1000(Lkl/ime/oh/K;)Landroid/graphics/Typeface;

    move-result-object v4

    const/4 v5, 0x0

    iget v6, p0, Lkl/ime/oh/K$D1;->kh:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    goto :goto_4

    .line 1293
    :cond_11
    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$1200(Lkl/ime/oh/K;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$700(Lkl/ime/oh/K;)C

    move-result v3

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$1000(Lkl/ime/oh/K;)Landroid/graphics/Typeface;

    move-result-object v4

    const/4 v5, 0x0

    iget v6, p0, Lkl/ime/oh/K$D1;->kh:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    :goto_4
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    const/4 v1, 0x0

    .line 1294
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$1002(Lkl/ime/oh/K;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_12
    return-void
.end method

.method private r(I)V
    .locals 6

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1339
    iget-object v0, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    const/4 v1, 0x0

    iput v1, v0, Landroid/graphics/RectF;->left:F

    iget v0, p0, Lkl/ime/oh/K$D1;->kh:F

    add-int/lit8 p1, p1, 0xa

    int-to-float p1, p1

    mul-float v0, v0, p1

    const/high16 p1, 0x42480000    # 50.0f

    div-float/2addr v0, p1

    iget-object p1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1341
    iget-object p1, p1, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget v2, p0, Lkl/ime/oh/K$D1;->i:I

    iget v3, p0, Lkl/ime/oh/K$D1;->nr:I

    add-int/lit8 v3, v3, -0x1

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v2}, Lkl/ime/oh/K;->access$000(Lkl/ime/oh/K;)F

    move-result v2

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v0

    :goto_0
    iput v2, p1, Landroid/graphics/RectF;->bottom:F

    iget-object p1, p0, Lkl/ime/oh/K$D1;->lr:[C

    if-nez p1, :cond_1

    iget-object p1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v2, p0, Lkl/ime/oh/K$D1;->i:I

    .line 1342
    invoke-static {p1, v2}, Lkl/ime/oh/K;->access$1400(Lkl/ime/oh/K;I)I

    move-result p1

    goto :goto_1

    :cond_1
    array-length p1, p1

    :goto_1
    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1344
    invoke-static {v2}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v2

    int-to-float v3, p1

    div-float/2addr v2, v3

    iput v2, p0, Lkl/ime/oh/K$D1;->kw:F

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v3, p0, Lkl/ime/oh/K$D1;->i:I

    .line 1345
    invoke-static {v2, v3}, Lkl/ime/oh/K;->access$1500(Lkl/ime/oh/K;I)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1346
    invoke-static {v2}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v2

    add-int/lit8 v3, p1, 0x1

    int-to-float v3, v3

    div-float/2addr v2, v3

    iput v2, p0, Lkl/ime/oh/K$D1;->kw:F

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1347
    iget-object v2, v2, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v4, p0, Lkl/ime/oh/K$D1;->kw:F

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/RectF;->left:F

    :cond_2
    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1349
    iget-object v2, v2, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget v4, p0, Lkl/ime/oh/K$D1;->kw:F

    add-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/RectF;->right:F

    const/4 v2, 0x0

    :goto_2
    iput v2, p0, Lkl/ime/oh/K$D1;->j:I

    iget v2, p0, Lkl/ime/oh/K$D1;->j:I

    if-ge v2, p1, :cond_3

    .line 1357
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->i()V

    iget v2, p0, Lkl/ime/oh/K$D1;->j:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1360
    iget-object p1, p1, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/RectF;->offset(FF)V

    return-void
.end method

.method private st()V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2185
    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    const/16 v1, 0xd

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lkl/ime/oh/K$D1;->lr:[C

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->sh1:Z

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v1, p0, Lkl/ime/oh/K$D1;->j:I

    .line 2233
    invoke-direct {p0, v1}, Lkl/ime/oh/K$D1;->g(I)C

    move-result v1

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$1702(Lkl/ime/oh/K;C)C

    iget v0, p0, Lkl/ime/oh/K$D1;->j:I

    add-int/2addr v0, v2

    .line 2235
    invoke-direct {p0, v0}, Lkl/ime/oh/K$D1;->g(I)C

    move-result v0

    :goto_0
    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2237
    invoke-static {v1}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v1

    if-ne v0, v1, :cond_2

    if-lez v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2239
    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lkl/ime/oh/K$D1;->kw:F

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 2240
    iget-object v0, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lkl/ime/oh/K$D1;->kw:F

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    iget v0, p0, Lkl/ime/oh/K$D1;->j:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lkl/ime/oh/K$D1;->j:I

    add-int/lit8 v0, v0, 0x2

    .line 2243
    invoke-direct {p0, v0}, Lkl/ime/oh/K$D1;->g(I)C

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget v1, p0, Lkl/ime/oh/K$D1;->i:I

    iget v3, p0, Lkl/ime/oh/K$D1;->j:I

    .line 2203
    invoke-static {v0, v1, v3}, Lkl/ime/oh/K;->access$2400(Lkl/ime/oh/K;II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    .line 2204
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 2205
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    iput-object v0, p0, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    :cond_2
    return-void
.end method

.method private t()V
    .locals 10

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1179
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v0, v0, Lkl/ime/oh/K$TE1;->x2:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v0, v0, Lkl/ime/oh/K$TE1;->x1:I

    if-eq v0, v1, :cond_1

    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean v0, v0, Lkl/ime/oh/C;->moved:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1180
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v0, v0, Lkl/ime/oh/K$TE1;->x2:I

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1181
    iget-object v1, v1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v1, v1, Lkl/ime/oh/K$TE1;->y2:I

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1182
    iget-object v2, v2, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    iget v2, v2, Lkl/ime/oh/K$ST;->n:I

    if-lez v2, :cond_0

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1183
    iget-object v0, v0, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkl/ime/oh/K$ST;->x(I)I

    move-result v0

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1184
    iget-object v2, v2, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    invoke-virtual {v2, v1}, Lkl/ime/oh/K$ST;->y(I)I

    move-result v1

    :cond_0
    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1186
    iget-object v2, v2, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1187
    iget-object v2, v2, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->co:[I

    const/4 v4, 0x5

    aget v3, v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1190
    iget-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v2, v2, Lkl/ime/oh/K$TE1;->x1:I

    int-to-float v5, v2

    iget-object v2, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v2, v2, Lkl/ime/oh/K$TE1;->y1:I

    int-to-float v6, v2

    int-to-float v7, v0

    int-to-float v8, v1

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v9, v0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1191
    iget-object v0, v0, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Lkl/ime/oh/K$ST;->d(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method private t(FF)V
    .locals 15

    move-object v9, p0

    iget-object v0, v9, Lkl/ime/oh/K$D1;->gt9:[C

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 1502
    aget-char v0, v0, v1

    const/16 v1, 0xf3

    if-ne v0, v1, :cond_2

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    move/from16 v10, p2

    .line 1503
    invoke-virtual {v0, v10}, Lkl/ime/oh/K;->sts(F)V

    iget-object v0, v9, Lkl/ime/oh/K$D1;->gt9:[C

    .line 1505
    array-length v0, v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    add-int/lit8 v11, v0, -0x1

    const/4 v0, 0x1

    :goto_0
    if-gt v0, v11, :cond_1

    iget-object v2, v9, Lkl/ime/oh/K$D1;->gt9:[C

    .line 1507
    aget-char v2, v2, v0

    const v3, 0xe300

    if-lt v2, v3, :cond_0

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1514
    iget-object v0, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v2, 0x40800000    # 4.0f

    div-float v12, v0, v2

    neg-float v0, v12

    move v13, v0

    const/4 v14, 0x1

    :goto_1
    if-gt v14, v11, :cond_3

    .line 1518
    iget-object v1, v9, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v2, v9, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    iget-object v0, v9, Lkl/ime/oh/K$D1;->gt9:[C

    aget-char v3, v0, v14

    iget-object v4, v9, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    const/4 v8, 0x0

    move-object v0, p0

    move/from16 v5, p1

    move/from16 v6, p2

    move v7, v13

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    add-float/2addr v13, v12

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1522
    :cond_1
    iget-object v2, v9, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v3, v9, Lkl/ime/oh/K$D1;->gt9:[C

    const/4 v4, 0x1

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v7, v0, Landroid/graphics/RectF;->bottom:F

    sget-object v8, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    move v5, v11

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_2
    move/from16 v10, p2

    .line 1524
    iget-object v0, v9, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    sget-object v2, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    iget-object v3, v9, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    iget v4, v0, Lkl/ime/oh/K;->fs:I

    move v5, v10

    invoke-static {v1, v2, v3, v4, v5}, Lkl/ime/go/ModernKit;->getCenterDy(Landroid/graphics/RectF;Landroid/graphics/Paint;Ljava/lang/String;IF)F

    move-result v8

    iget-object v1, v9, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v2, v9, Lkl/ime/oh/K$D1;->s:Ljava/lang/String;

    invoke-static {v0}, Lkl/ime/oh/K;->access$1700(Lkl/ime/oh/K;)C

    move-result v3

    iget-object v4, v9, Lkl/ime/oh/K$D1;->tf:Landroid/graphics/Typeface;

    const/4 v7, 0x0

    move-object v0, p0

    move/from16 v5, p1

    move/from16 v6, p2

    invoke-direct/range {v0 .. v8}, Lkl/ime/oh/K$D1;->dt(Landroid/graphics/Canvas;Ljava/lang/String;CLandroid/graphics/Typeface;FFFF)V

    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public d()V
    .locals 8

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->hlk:Z

    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->hs:Z

    .line 1100
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean v1, v1, Lkl/ime/oh/C;->moved:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    if-nez v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->ps:Lkl/ime/oh/V$PS;

    iget-boolean v1, v1, Lkl/ime/oh/V$PS;->m:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lkl/ime/oh/K$D1;->cx:Z

    .line 1101
    iget-byte v1, p0, Lkl/ime/oh/K$D1;->cc:B

    const/4 v3, 0x0

    if-gtz v1, :cond_3

    iget-boolean v1, p0, Lkl/ime/oh/K$D1;->cx:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1102
    invoke-static {v1}, Lkl/ime/oh/K;->access$000(Lkl/ime/oh/K;)F

    move-result v1

    const/high16 v4, 0x40a00000    # 5.0f

    div-float/2addr v1, v4

    .line 1103
    iget-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iput-object v4, p0, Lkl/ime/oh/K$D1;->c3:Landroid/graphics/Canvas;

    .line 1104
    iget-object v4, p0, Lkl/ime/oh/K$D1;->b:Landroid/graphics/Bitmap;

    const/high16 v5, 0x40000000    # 2.0f

    if-nez v4, :cond_1

    iget-object v4, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1106
    invoke-static {v4}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v4

    add-float/2addr v4, v1

    float-to-int v4, v4

    iget-object v6, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    invoke-static {v6}, Lkl/ime/oh/K;->access$000(Lkl/ime/oh/K;)F

    move-result v6

    add-float/2addr v6, v1

    float-to-int v6, v6

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, p0, Lkl/ime/oh/K$D1;->b:Landroid/graphics/Bitmap;

    .line 1108
    iget-object v4, p0, Lkl/ime/oh/K$D1;->b:Landroid/graphics/Bitmap;

    sget-object v6, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v6, v6, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v4, v6}, Landroid/graphics/Bitmap;->setDensity(I)V

    .line 1110
    new-instance v4, Landroid/graphics/Canvas;

    iget-object v6, p0, Lkl/ime/oh/K$D1;->b:Landroid/graphics/Bitmap;

    invoke-direct {v4, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    .line 1111
    iget-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    div-float v6, v1, v5

    invoke-virtual {v4, v6, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1112
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->cb()V

    goto :goto_1

    .line 1114
    :cond_1
    iget-boolean v4, p0, Lkl/ime/oh/K$D1;->nrd:Z

    if-eqz v4, :cond_2

    .line 1115
    iget-object v4, p0, Lkl/ime/oh/K$D1;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v0}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 1116
    new-instance v4, Landroid/graphics/Canvas;

    iget-object v6, p0, Lkl/ime/oh/K$D1;->b:Landroid/graphics/Bitmap;

    invoke-direct {v4, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    .line 1117
    iget-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    div-float v6, v1, v5

    invoke-virtual {v4, v6, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1120
    iput-boolean v0, p0, Lkl/ime/oh/K$D1;->nrd:Z

    .line 1122
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->cb()V

    .line 1127
    :cond_2
    :goto_1
    iget-object v4, p0, Lkl/ime/oh/K$D1;->c3:Landroid/graphics/Canvas;

    iput-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    .line 1131
    iget-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iget-object v6, p0, Lkl/ime/oh/K$D1;->b:Landroid/graphics/Bitmap;

    neg-float v1, v1

    div-float/2addr v1, v5

    invoke-virtual {v4, v6, v1, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 1137
    :cond_3
    iput-object v3, p0, Lkl/ime/oh/K$D1;->c3:Landroid/graphics/Canvas;

    .line 1138
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->cb()V

    .line 1139
    iget-object v1, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    iput-object v1, p0, Lkl/ime/oh/K$D1;->c3:Landroid/graphics/Canvas;

    .line 1141
    :goto_2
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->t()V

    .line 1143
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->cb()V

    .line 1144
    invoke-direct {p0}, Lkl/ime/oh/K$D1;->p()V

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1146
    invoke-static {v1}, Lkl/ime/oh/K;->access$400(Lkl/ime/oh/K;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1149
    sget-object v1, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    iget-object v4, p0, Lkl/ime/oh/K$D1;->c:Landroid/graphics/Canvas;

    invoke-virtual {v1, v4}, Lkl/ime/oh/H;->onDraw(Landroid/graphics/Canvas;)V

    :cond_4
    iget-boolean v1, p0, Lkl/ime/oh/K$D1;->hs:Z

    if-nez v1, :cond_5

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1152
    iget-byte v1, v1, Lkl/ime/oh/K;->st:B

    if-nez v1, :cond_5

    .line 1154
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string v4, "Invalid DIY layout"

    invoke-static {v1, v4, v3, v2}, Lkl/ime/oh/M;->noti(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Z)V

    .line 1155
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iput-object v3, v1, Lkl/ime/oh/L;->r1:[[[C

    .line 1156
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v1, v2}, Lkl/ime/oh/L;->snl(I)V

    :cond_5
    iget-boolean v1, p0, Lkl/ime/oh/K$D1;->hlk:Z

    if-nez v1, :cond_6

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1158
    iget-boolean v1, v1, Lkl/ime/oh/K;->lck:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lkl/ime/oh/K$D1;->this$0:Lkl/ime/oh/K;

    .line 1159
    iput-boolean v0, v1, Lkl/ime/oh/K;->lck:Z

    :cond_6
    return-void
.end method
