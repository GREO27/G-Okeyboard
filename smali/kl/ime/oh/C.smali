.class public Lkl/ime/oh/C;
.super Ljava/lang/Object;
.source "C.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/C$TE1;
    }
.end annotation


# static fields
.field static final LM:I = 0x46

.field private static final MAX:I = 0x7d0

.field private static final MWL:I = 0x12


# instance fields
.field private bi:[I

.field private buf:[C

.field public ci:I

.field ci2:[Landroid/view/inputmethod/CompletionInfo;

.field public cm:Lkl/ime/oh/CM;

.field private down:Z

.field public emj:Z

.field emj1:Z

.field fi:I

.field ios:Z

.field is:[C

.field public final mWordX:[F

.field public moved:Z

.field public n:I

.field public nw:Lkl/ime/oh/NW;

.field oe:Z

.field p:[Ljava/lang/String;

.field pa:[I

.field pi:I

.field public s:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field sa:[Ljava/lang/CharSequence;

.field public sdi:Z

.field tdf:B

.field public te:Lkl/ime/oh/C$TE1;

.field zhnw:[Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x7d0

    new-array v0, v0, [C

    iput-object v0, p0, Lkl/ime/oh/C;->buf:[C

    const/16 v0, 0xc8

    new-array v1, v0, [I

    iput-object v1, p0, Lkl/ime/oh/C;->bi:[I

    new-array v0, v0, [F

    iput-object v0, p0, Lkl/ime/oh/C;->mWordX:[F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/C;->moved:Z

    iput-boolean v0, p0, Lkl/ime/oh/C;->down:Z

    const/4 v1, -0x1

    iput v1, p0, Lkl/ime/oh/C;->ci:I

    const/16 v1, 0xa

    new-array v1, v1, [C

    fill-array-data v1, :array_0

    iput-object v1, p0, Lkl/ime/oh/C;->is:[C

    iput-byte v0, p0, Lkl/ime/oh/C;->tdf:B

    .line 1002
    new-instance v1, Lkl/ime/oh/C$TE1;

    invoke-direct {v1, p0}, Lkl/ime/oh/C$TE1;-><init>(Lkl/ime/oh/C;)V

    iput-object v1, p0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    iput v0, p0, Lkl/ime/oh/C;->pi:I

    .line 112
    invoke-virtual {v1}, Lkl/ime/oh/C$TE1;->rs()V

    return-void

    nop

    :array_0
    .array-data 2
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x30s
    .end array-data
.end method

.method static synthetic access$002(Lkl/ime/oh/C;Z)Z
    .locals 0

    .line 21
    iput-boolean p1, p0, Lkl/ime/oh/C;->down:Z

    return p1
.end method

.method static synthetic access$100(Lkl/ime/oh/C;)Ljava/lang/CharSequence;
    .locals 0

    .line 21
    invoke-direct {p0}, Lkl/ime/oh/C;->ss()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static de(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;I)V
    .locals 4

    .line 821
    div-int/lit8 v0, p3, 0x4

    .line 822
    iget v1, p1, Landroid/graphics/RectF;->left:F

    float-to-int v1, v1

    add-int/2addr v1, v0

    iget v2, p1, Landroid/graphics/RectF;->top:F

    float-to-int v2, v2

    add-int/2addr v2, v0

    iget v3, p1, Landroid/graphics/RectF;->left:F

    float-to-int v3, v3

    add-int/2addr v3, p3

    sub-int/2addr v3, v0

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-int p1, p1

    sub-int/2addr p1, v0

    invoke-virtual {p2, v1, v2, v3, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 824
    invoke-virtual {p2, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method static de(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/CharSequence;I)Z
    .locals 1

    .line 801
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->ec:Landroid/content/res/AssetManager;

    if-eqz v0, :cond_0

    .line 802
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 803
    invoke-static {v0, p2}, Lkl/ime/oh/E;->ld(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    .line 805
    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p2, Lkl/ime/oh/I;->ec:Landroid/content/res/AssetManager;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, v0}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 807
    invoke-static {p0, p1, p2, p3}, Lkl/ime/oh/C;->de(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    .line 812
    invoke-static {p0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private di(I[IFLjava/lang/CharSequence;ILandroid/graphics/RectF;Landroid/graphics/Canvas;IIFIII)Z
    .locals 18

    move-object/from16 v10, p0

    move/from16 v9, p1

    move-object/from16 v0, p4

    move-object/from16 v11, p6

    move-object/from16 v1, p7

    move/from16 v2, p8

    const/4 v12, 0x0

    if-eqz v0, :cond_20

    .line 526
    invoke-interface/range {p4 .. p4}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_11

    .line 529
    :cond_0
    invoke-interface {v0, v12}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/4 v13, 0x1

    const/4 v5, 0x0

    if-ne v3, v13, :cond_7

    shr-int/lit8 v3, v4, 0x8

    const/16 v6, 0xe9

    if-eq v3, v6, :cond_4

    const/16 v6, 0xf4

    if-eq v3, v6, :cond_3

    const/16 v6, 0xf8

    if-eq v3, v6, :cond_2

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_0

    .line 553
    :pswitch_0
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v0, v4}, Lkl/ime/oh/L;->glg(C)[C

    move-result-object v0

    .line 555
    aget-char v3, v0, v13

    invoke-static {v3}, Lkl/ime/oh/UR;->n(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 556
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-static {v0}, Lkl/ime/oh/K;->num([C)I

    move-result v0

    invoke-virtual {v3, v0}, Lkl/ime/oh/LC;->nm(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 558
    :cond_1
    invoke-static {v0}, Lkl/ime/oh/K;->lc([C)I

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 564
    :pswitch_1
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v3, v4}, Lkl/ime/oh/L;->glo(C)[C

    move-result-object v3

    .line 566
    aget-char v6, v3, v13

    invoke-static {v6}, Lkl/ime/oh/UR;->n(I)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 567
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-static {v3}, Lkl/ime/oh/K;->num([C)I

    move-result v3

    invoke-virtual {v0, v3}, Lkl/ime/oh/L;->nm(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 541
    :pswitch_2
    :try_start_0
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v3, v4}, Lkl/ime/oh/L;->gsc(C)Ljava/lang/String;

    move-result-object v0

    .line 542
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v3}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const-string v0, " "
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 533
    :cond_2
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v0, v4}, Lkl/ime/oh/L;->f8s(C)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 536
    :cond_3
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v0, v4}, Lkl/ime/oh/L;->gmc2(C)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 572
    :cond_4
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v3, v4}, Lkl/ime/oh/L;->gemj(C)[C

    move-result-object v3

    .line 574
    aget-char v6, v3, v13

    invoke-static {v6}, Lkl/ime/oh/UR;->n(I)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 575
    sget-object v0, Lkl/ime/oh/E;->e1:[[Ljava/lang/String;

    invoke-static {v3}, Lkl/ime/oh/K;->num([C)I

    move-result v3

    aget-object v0, v0, v3

    aget-object v0, v0, v12

    .line 578
    :cond_5
    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->height()F

    move-result v3

    float-to-int v3, v3

    invoke-static {v1, v11, v0, v3}, Lkl/ime/oh/C;->de(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/CharSequence;I)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v0, ""

    .line 586
    :catch_0
    :cond_6
    :goto_0
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    goto :goto_1

    .line 589
    :cond_7
    sget-object v6, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v7, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v7, v4}, Lkl/ime/oh/I;->tf(C)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 593
    :goto_1
    sget-object v6, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v6, v6, Lkl/ime/oh/I;->pw1:Z

    const/16 v7, 0x46

    if-eqz v6, :cond_8

    iget-boolean v6, v10, Lkl/ime/oh/C;->moved:Z

    if-nez v6, :cond_8

    sget-object v6, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-byte v6, v6, Lkl/ime/oh/I;->pwlm:B

    goto :goto_2

    :cond_8
    const/16 v6, 0x46

    :goto_2
    if-le v3, v6, :cond_9

    .line 597
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0, v12, v6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\u2026"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 598
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    .line 600
    :cond_9
    sget-object v6, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v6, v6, Lkl/ime/oh/L;->zt:I

    const/4 v8, -0x1

    if-ne v6, v8, :cond_b

    :cond_a
    :goto_3
    move-object v6, v0

    goto :goto_4

    .line 604
    :cond_b
    invoke-static {v4}, Lkl/ime/oh/H;->isH(C)Z

    move-result v6

    if-eqz v6, :cond_c

    add-int/lit8 v6, v3, -0x1

    invoke-interface {v0, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    const/16 v8, 0xff

    if-ge v6, v8, :cond_c

    add-int/lit8 v3, v3, -0x1

    .line 606
    :cond_c
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 607
    invoke-static {v6, v3}, Lkl/ime/oh/Zh;->pyt(Ljava/lang/CharSequence;I)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 608
    invoke-static {v6}, Lkl/ime/oh/Zh;->pyt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 609
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    goto :goto_3

    :goto_4
    if-le v3, v7, :cond_d

    goto :goto_5

    :cond_d
    move v7, v3

    .line 630
    :goto_5
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->nc:Z

    if-nez v0, :cond_10

    iget-object v0, v10, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-nez v0, :cond_10

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ca:Z

    if-eqz v0, :cond_10

    iget-object v0, v10, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    iget-object v3, v10, Lkl/ime/oh/C;->p:[Ljava/lang/String;

    if-ne v0, v3, :cond_e

    goto :goto_7

    :cond_e
    iget-boolean v0, v10, Lkl/ime/oh/C;->emj:Z

    if-nez v0, :cond_10

    if-eqz v6, :cond_10

    iget-boolean v0, v10, Lkl/ime/oh/C;->sdi:Z

    if-eqz v0, :cond_f

    add-int/lit8 v0, v9, -0x1

    goto :goto_6

    :cond_f
    move v0, v9

    .line 633
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/C;->dfi()I

    move-result v3

    if-ne v0, v3, :cond_10

    .line 644
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    const/16 v3, 0x12

    aget v0, v0, v3

    goto :goto_8

    :cond_10
    :goto_7
    move/from16 v0, p11

    :goto_8
    const/4 v3, 0x5

    if-nez v0, :cond_11

    .line 645
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    aget v0, v0, v3

    .line 646
    :cond_11
    sget-object v8, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 647
    sget-object v8, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 652
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v6, v12, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v0

    add-float v0, v0, p3

    cmpg-float v8, v0, p10

    if-gez v8, :cond_14

    if-nez v9, :cond_12

    iget-boolean v8, v10, Lkl/ime/oh/C;->sdi:Z

    if-nez v8, :cond_13

    :cond_12
    move/from16 v0, p10

    goto :goto_9

    :cond_13
    iget-boolean v8, v10, Lkl/ime/oh/C;->emj:Z

    if-nez v8, :cond_14

    int-to-float v0, v2

    const/high16 v8, 0x41200000    # 10.0f

    div-float/2addr v0, v8

    :cond_14
    :goto_9
    const/high16 v8, 0x40400000    # 3.0f

    mul-float v14, v0, v8

    mul-int/lit8 v15, v2, 0x2

    int-to-float v15, v15

    cmpl-float v14, v14, v15

    if-lez v14, :cond_15

    const/4 v14, 0x1

    goto :goto_a

    :cond_15
    const/4 v14, 0x0

    :goto_a
    if-eqz v14, :cond_16

    .line 657
    div-int/lit8 v0, v2, 0x2

    int-to-float v0, v0

    .line 666
    :cond_16
    aget v16, p2, v13

    const/16 v17, 0x2

    .line 667
    aget v3, p2, v17

    .line 668
    iget v12, v11, Landroid/graphics/RectF;->left:F

    add-float/2addr v12, v0

    iput v12, v11, Landroid/graphics/RectF;->right:F

    .line 669
    iget v12, v11, Landroid/graphics/RectF;->right:F

    int-to-float v2, v2

    cmpl-float v12, v12, v2

    if-lez v12, :cond_18

    iget v12, v11, Landroid/graphics/RectF;->left:F

    mul-float v12, v12, v8

    cmpl-float v8, v12, v15

    if-lez v8, :cond_18

    .line 673
    iput v2, v11, Landroid/graphics/RectF;->right:F

    .line 674
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v2, 0x0

    .line 683
    iput v2, v11, Landroid/graphics/RectF;->left:F

    .line 684
    iget v2, v11, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v0

    iput v2, v11, Landroid/graphics/RectF;->right:F

    .line 685
    iget v0, v11, Landroid/graphics/RectF;->bottom:F

    iput v0, v11, Landroid/graphics/RectF;->top:F

    .line 688
    iget v0, v11, Landroid/graphics/RectF;->bottom:F

    move/from16 v8, p5

    int-to-float v2, v8

    add-float/2addr v0, v2

    iput v0, v11, Landroid/graphics/RectF;->bottom:F

    .line 689
    iget v0, v11, Landroid/graphics/RectF;->bottom:F

    move/from16 v2, p9

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_17

    return v13

    :cond_17
    const/4 v0, 0x0

    .line 696
    aget v2, p2, v0

    add-int/2addr v2, v13

    aput v2, p2, v0

    mul-int v2, v2, v3

    sub-int v16, p13, v2

    goto :goto_b

    :cond_18
    move/from16 v8, p5

    :goto_b
    move/from16 v12, v16

    iget-object v0, v10, Lkl/ime/oh/C;->mWordX:[F

    .line 705
    array-length v2, v0

    if-ge v9, v2, :cond_19

    .line 706
    iget v2, v11, Landroid/graphics/RectF;->right:F

    aput v2, v0, v9

    :cond_19
    iget-boolean v0, v10, Lkl/ime/oh/C;->sdi:Z

    if-eqz v0, :cond_1a

    if-nez v9, :cond_1a

    goto :goto_c

    :cond_1a
    iget-object v0, v10, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    .line 712
    iget v0, v0, Lkl/ime/oh/C$TE1;->y1:I

    if-lez v0, :cond_1b

    iget-object v0, v10, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    iget v0, v0, Lkl/ime/oh/C$TE1;->x1:I

    int-to-float v0, v0

    iget-object v2, v10, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    iget v2, v2, Lkl/ime/oh/C$TE1;->y1:I

    int-to-float v2, v2

    invoke-virtual {v11, v0, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 v0, 0x1

    goto :goto_d

    :cond_1b
    :goto_c
    const/4 v0, 0x0

    :goto_d
    if-eqz v0, :cond_1c

    iput v9, v10, Lkl/ime/oh/C;->ci:I

    .line 721
    :cond_1c
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    if-eqz v0, :cond_1d

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    const/4 v15, 0x5

    aget v0, v0, v15

    goto :goto_e

    :cond_1d
    move/from16 v0, p12

    :goto_e
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 725
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    if-eqz v5, :cond_1e

    .line 728
    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->height()F

    move-result v0

    float-to-int v0, v0

    invoke-static {v1, v11, v5, v0}, Lkl/ime/oh/C;->de(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;I)V

    move v15, v3

    goto :goto_f

    :cond_1e
    move-object/from16 v0, p0

    move-object/from16 v1, p7

    move-object/from16 v2, p6

    move v15, v3

    move/from16 v3, p5

    move-object v5, v6

    move v6, v7

    move/from16 v7, p3

    move v8, v14

    move/from16 v9, p1

    .line 730
    invoke-direct/range {v0 .. v9}, Lkl/ime/oh/C;->dt(Landroid/graphics/Canvas;Landroid/graphics/RectF;ICLjava/lang/CharSequence;IFZI)V

    .line 731
    :goto_f
    iget v0, v11, Landroid/graphics/RectF;->right:F

    iput v0, v11, Landroid/graphics/RectF;->left:F

    if-le v12, v15, :cond_1f

    sub-int v0, v12, v15

    goto :goto_10

    :cond_1f
    const/4 v0, 0x0

    .line 733
    :goto_10
    aput v0, p2, v13

    const/4 v0, 0x0

    return v0

    :cond_20
    :goto_11
    const/4 v0, 0x0

    return v0

    :pswitch_data_0
    .packed-switch 0xef
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private dt(Landroid/graphics/Canvas;Landroid/graphics/RectF;ICLjava/lang/CharSequence;IFZI)V
    .locals 10

    move-object v0, p0

    iget-boolean v1, v0, Lkl/ime/oh/C;->emj:Z

    if-eqz v1, :cond_0

    move-object v1, p1

    move-object v5, p2

    move v2, p3

    move-object v4, p5

    .line 759
    invoke-static {p1, p2, p5, p3}, Lkl/ime/oh/C;->de(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/CharSequence;I)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_0

    :cond_0
    move-object v1, p1

    move-object v5, p2

    move-object v4, p5

    .line 762
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 763
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    shr-int/lit8 v2, p4, 0x8

    const/16 v3, 0xf8

    if-ne v2, v3, :cond_gok_norm

    # GOK: function-icon item. Draw with a fresh Paint whose typeface is
    # explicitly the S.ttf icon font (V.sf); the shared V.p paint carries
    # leftover typeface/size/flags from neighbouring suggestion items,
    # which rendered these glyphs as tofu boxes. Undo the clipRect first
    # (item width was measured with the leftover paint and can clip the
    # glyph), then re-save so :goto_3 restore stays balanced.
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    invoke-interface {p5}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_gok_sf

    const/4 v1, 0x0

    invoke-interface {p5, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const v5, 0x2713

    if-ne v1, v5, :cond_gok_sf

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :cond_gok_sf
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v3, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    # Original size: shared paint text size scaled by the same factor
    # the old V.dt TextView path used (0.45 clipboard / 0.55 / 0.93).
    sget-object v3, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getTextSize()F

    move-result v3

    iget-object v4, v0, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-eqz v4, :cond_gok_sz1

    const v4, 0x3ee66666    # 0.45f

    goto :cond_gok_sz3

    :cond_gok_sz1
    if-eqz p8, :cond_gok_sz2

    const v4, 0x3f0ccccd    # 0.55f

    goto :cond_gok_sz3

    :cond_gok_sz2
    const v4, 0x3f6e147b    # 0.93f

    :cond_gok_sz3
    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    const/high16 v4, 0x40400000    # 3.0f

    div-float v4, v3, v4

    add-float/2addr v8, v4

    # drawText(seq, 0, len, centerX, baselineY, freshPaint)
    move-object v9, v2

    move-object v3, p1

    move-object v4, p5

    const/4 v5, 0x0

    move/from16 v6, p6

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    goto :goto_3

    :cond_gok_norm
    .line 764
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v2, v2, Lkl/ime/oh/L;->so:Z

    if-nez v2, :cond_2

    if-eqz p8, :cond_1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    .line 773
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v3, 0x40400000    # 3.0f

    div-float v3, p7, v3

    add-float v8, v2, v3

    sget-object v9, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    move-object v2, p1

    move-object v3, p5

    move v4, v6

    move/from16 v5, p6

    move v6, v7

    move v7, v8

    move-object v8, v9

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 767
    :cond_2
    :goto_1
    sget-object v2, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    move v6, p4

    invoke-virtual {v3, p4}, Lkl/ime/oh/I;->tf(C)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 768
    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-object v6, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    iget-object v3, v0, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-eqz v3, :cond_3

    const v3, 0x3ee66666    # 0.45f

    const v7, 0x3ee66666    # 0.45f

    goto :goto_2

    :cond_3
    if-eqz p8, :cond_4

    const v3, 0x3f0ccccd    # 0.55f

    const v7, 0x3f0ccccd    # 0.55f

    goto :goto_2

    :cond_4
    const v3, 0x3f6e147b    # 0.93f

    const v7, 0x3f6e147b    # 0.93f

    :goto_2
    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, p1

    move-object v4, p5

    move-object v5, p2

    invoke-virtual/range {v2 .. v9}, Lkl/ime/oh/V;->dt(Landroid/graphics/Canvas;Ljava/lang/CharSequence;Landroid/graphics/RectF;Landroid/graphics/Paint;FFF)V

    .line 780
    :goto_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_5
    return-void
.end method

.method private fk(III)V
    .locals 0

    return-void
.end method

.method private get(I)Ljava/lang/CharSequence;
    .locals 4

    iget v0, p0, Lkl/ime/oh/C;->fi:I

    add-int/2addr p1, v0

    iget-object v0, p0, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-eqz v0, :cond_0

    .line 448
    invoke-virtual {v0, p1}, Lkl/ime/oh/CM;->g(I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/C;->s:Ljava/util/List;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lkl/ime/oh/C;->ci2:[Landroid/view/inputmethod/CompletionInfo;

    if-nez v1, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    .line 453
    :cond_1
    array-length v2, v1

    :goto_0
    if-lez p1, :cond_3

    add-int/lit8 v3, v2, 0x1

    if-ge p1, v3, :cond_2

    add-int/lit8 p1, p1, -0x1

    .line 456
    aget-object p1, v1, p1

    invoke-virtual {p1}, Landroid/view/inputmethod/CompletionInfo;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    :cond_2
    sub-int/2addr p1, v2

    .line 462
    :cond_3
    invoke-direct {p0, v0, p1}, Lkl/ime/oh/C;->get(Ljava/util/List;I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    .line 475
    :cond_4
    invoke-virtual {p0}, Lkl/ime/oh/C;->nw()I

    move-result v0

    if-ge p1, v0, :cond_5

    .line 477
    sget-object v0, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    invoke-direct {p0, v0, p1}, Lkl/ime/oh/C;->get(Ljava/util/List;I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    .line 479
    :cond_5
    invoke-direct {p0}, Lkl/ime/oh/C;->zhnw()I

    move-result v1

    add-int/2addr v1, v0

    if-ge p1, v1, :cond_6

    iget-object v1, p0, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    sub-int/2addr p1, v0

    .line 481
    aget-object p1, v1, p1

    return-object p1

    :cond_6
    iget-object v0, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    if-eqz v0, :cond_8

    sub-int/2addr p1, v1

    .line 487
    array-length v1, v0

    if-ge p1, v1, :cond_7

    aget-object p1, v0, p1

    goto :goto_1

    :cond_7
    const/4 p1, 0x0

    :goto_1
    return-object p1

    .line 489
    :cond_8
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    iget-boolean p1, p1, Lkl/ime/oh/K$ST;->t:Z

    if-eqz p1, :cond_9

    const-string p1, ""

    goto :goto_2

    .line 491
    :cond_9
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->gacT()Ljava/lang/String;

    move-result-object p1

    :goto_2
    return-object p1
.end method

.method private get(Ljava/util/List;I)Ljava/lang/CharSequence;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;I)",
            "Ljava/lang/CharSequence;"
        }
    .end annotation

    .line 496
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    if-ge p2, v0, :cond_1

    .line 499
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 502
    sget-object p2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean p2, p2, Lkl/ime/oh/L;->pp:Z

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_0

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x200b

    if-eq v0, v1, :cond_0

    .line 503
    invoke-static {p1, p2}, Lkl/ime/oh/AP;->ime(Ljava/lang/CharSequence;Z)Ljava/lang/CharSequence;

    move-result-object p1

    :cond_0
    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private get2(I)Ljava/lang/CharSequence;
    .locals 2

    .line 423
    invoke-direct {p0, p1}, Lkl/ime/oh/C;->get(I)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 425
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 426
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    .line 427
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private ss()Ljava/lang/CharSequence;
    .locals 2

    iget v0, p0, Lkl/ime/oh/C;->ci:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 176
    :cond_0
    invoke-virtual {p0, v0}, Lkl/ime/oh/C;->get1(I)Ljava/lang/CharSequence;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private sz()I
    .locals 2

    .line 953
    invoke-direct {p0}, Lkl/ime/oh/C;->sz1()I

    move-result v0

    iget-boolean v1, p0, Lkl/ime/oh/C;->sdi:Z

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private sz1()I
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-eqz v0, :cond_0

    .line 948
    iget v0, v0, Lkl/ime/oh/CM;->sz:I

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/C;->s:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v2, p0, Lkl/ime/oh/C;->ci2:[Landroid/view/inputmethod/CompletionInfo;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    array-length v1, v2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    .line 949
    array-length v0, v0

    invoke-virtual {p0}, Lkl/ime/oh/C;->nw()I

    move-result v1

    add-int/2addr v0, v1

    invoke-direct {p0}, Lkl/ime/oh/C;->zhnw()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private zhnw()I
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/C;->zhnw:[Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 1198
    :cond_0
    array-length v0, v0

    :goto_0
    return v0
.end method


# virtual methods
.method public bu()Z
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/C;->moved:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lkl/ime/oh/C;->down:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public d(Landroid/graphics/Canvas;III)V
    .locals 2

    .line 187
    iget-boolean v0, p0, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lkl/ime/oh/C;->emj:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-eqz v0, :cond_1

    :cond_0
    div-int/lit8 v0, p3, 0x46

    sub-int/2addr p3, v0

    .line 188
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0}, Lkl/ime/oh/K;->sc()V

    .line 196
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 199
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 209
    invoke-virtual {p0, p1, p2, p3, p4}, Lkl/ime/oh/C;->d2(Landroid/graphics/Canvas;III)V

    return-void
.end method

.method public d2(Landroid/graphics/Canvas;III)V
    .locals 29

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move/from16 v13, p2

    .line 267
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->osY()I

    move-result v0

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->mH:I

    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v2, v2, Lkl/ime/oh/V;->tm:I

    mul-int v1, v1, v2

    div-int/lit16 v1, v1, 0x5dc

    sub-int v16, v0, v1

    iget-object v0, v15, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-eqz v0, :cond_0

    .line 268
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mH:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v1}, Lkl/ime/oh/K;->brh()I

    move-result v1

    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x2

    iget-object v1, v15, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    iget v1, v1, Lkl/ime/oh/CM;->sz:I

    div-int/2addr v0, v1

    goto :goto_0

    :cond_0
    move/from16 v0, v16

    :goto_0
    iget-boolean v1, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v1, :cond_3

    iget-boolean v1, v15, Lkl/ime/oh/C;->emj:Z

    if-eqz v1, :cond_2

    sub-int v1, p3, v16

    add-int/lit8 v1, v1, -0x1

    iget-boolean v2, v15, Lkl/ime/oh/C;->oe:Z

    if-eqz v2, :cond_1

    div-int/lit8 v1, v1, 0x3

    goto :goto_1

    :cond_1
    div-int/lit8 v1, v1, 0x5

    goto :goto_1

    .line 271
    :cond_2
    goto :goto_2

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->brh:I

    sub-int v1, p3, v1

    mul-int/lit8 v1, v1, 0x61

    div-int/lit16 v1, v1, 0x1f4

    :goto_1
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_3
    :goto_2
    const/4 v12, 0x5

    if-ge v0, v12, :cond_4

    return-void

    :cond_4
    iget-boolean v1, v15, Lkl/ime/oh/C;->emj:Z

    if-eqz v1, :cond_6

    iget-boolean v1, v15, Lkl/ime/oh/C;->oe:Z

    if-eqz v1, :cond_6

    iget-boolean v0, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_5

    sub-int v0, p3, v16

    add-int/lit8 v0, v0, -0x1

    div-int/lit8 v0, v0, 0x3

    goto :goto_3

    .line 280
    :cond_5
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->brh:I

    sub-int v0, p3, v0

    mul-int/lit8 v0, v0, 0x61

    div-int/lit16 v0, v0, 0x12c

    :cond_6
    :goto_3
    move v11, v0

    mul-int/lit8 v0, v11, 0x3

    .line 281
    div-int/lit8 v0, v0, 0x7

    int-to-float v10, v0

    .line 283
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0, v10}, Lkl/ime/oh/K;->sts(F)V

    iget-boolean v0, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_7

    iget-boolean v0, v15, Lkl/ime/oh/C;->emj:Z

    if-nez v0, :cond_7

    iget-object v0, v15, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-nez v0, :cond_7

    move/from16 v0, p3

    invoke-static {v0, v11}, Lkl/ime/go/GOKSettingsUI;->getExpandedSugRowHeight(II)I

    move-result v11

    .line 284
    :cond_7
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v9, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    .line 285
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    const/4 v8, 0x0

    .line 286
    iput v8, v9, Landroid/graphics/RectF;->top:F

    int-to-float v7, v11

    .line 287
    iput v7, v9, Landroid/graphics/RectF;->bottom:F

    .line 288
    iput v8, v9, Landroid/graphics/RectF;->left:F

    iput v8, v9, Landroid/graphics/RectF;->right:F

    .line 290
    invoke-direct/range {p0 .. p0}, Lkl/ime/oh/C;->sz()I

    move-result v0

    iput v0, v15, Lkl/ime/oh/C;->n:I

    .line 295
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    const/16 v1, 0xc

    aget v0, v0, v1

    const/16 v17, 0x3

    if-nez v0, :cond_8

    .line 297
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    aget v0, v0, v17

    :cond_8
    move v6, v0

    iget-boolean v0, v15, Lkl/ime/oh/C;->emj:Z

    if-eqz v0, :cond_a

    iget-boolean v0, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_a

    iget-boolean v0, v15, Lkl/ime/oh/C;->sdi:Z

    if-eqz v0, :cond_9

    move/from16 v0, v16

    int-to-float v0, v0

    iput v0, v9, Landroid/graphics/RectF;->bottom:F

    goto :goto_4

    :cond_9
    iput v8, v9, Landroid/graphics/RectF;->left:F

    iput v8, v9, Landroid/graphics/RectF;->top:F

    move/from16 v0, p2

    int-to-float v0, v0

    iput v0, v9, Landroid/graphics/RectF;->right:F

    move/from16 v0, v16

    int-to-float v0, v0

    iput v0, v9, Landroid/graphics/RectF;->bottom:F

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v14, v9, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iput v8, v9, Landroid/graphics/RectF;->left:F

    iput v8, v9, Landroid/graphics/RectF;->right:F

    iput v0, v9, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v7

    iput v0, v9, Landroid/graphics/RectF;->bottom:F

    :cond_a
    :goto_4
    ushr-int/lit8 v5, v6, 0x18

    shr-int/lit8 v0, v13, 0x1

    mul-int/lit8 v0, v0, 0x8

    .line 303
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    div-int/2addr v0, v1

    const/16 v18, 0x1

    if-nez v0, :cond_b

    const/4 v0, 0x1

    .line 308
    :cond_b
    div-int v0, v13, v0

    int-to-float v4, v0

    shr-int/lit8 v0, v5, 0x5

    const/4 v3, 0x0

    filled-new-array {v3, v5, v0}, [I

    move-result-object v19

    const/4 v2, -0x1

    iput v2, v15, Lkl/ime/oh/C;->ci:I

    .line 318
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    const/16 v1, 0xd

    aget v0, v0, v1

    if-nez v0, :cond_c

    .line 320
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    const/4 v1, 0x4

    aget v0, v0, v1

    :cond_c
    move/from16 v20, v0

    const/4 v1, 0x0

    :goto_5
    iget v0, v15, Lkl/ime/oh/C;->n:I

    if-ge v1, v0, :cond_13

    iget-boolean v0, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_e

    iget-boolean v0, v15, Lkl/ime/oh/C;->emj:Z

    if-nez v0, :cond_e

    iget-object v0, v15, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-nez v0, :cond_e

    iget-boolean v0, v15, Lkl/ime/oh/C;->sdi:Z

    if-eqz v0, :cond_d

    if-lez v1, :cond_e

    :cond_d
    move-object/from16 v26, v9

    move/from16 p4, v6

    move/from16 v25, v7

    move/from16 v27, v11

    move v6, v1

    move-object v0, v15

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, v16

    iget v5, v9, Landroid/graphics/RectF;->left:F

    move v7, v10

    move/from16 v8, p4

    move/from16 v9, v20

    invoke-static/range {v0 .. v9}, Lkl/ime/go/GOKSettingsUI;->drawExpandedSuggestions(Ljava/lang/Object;Landroid/graphics/Canvas;IIIFIFII)I

    move-result v22

    move/from16 v0, p2

    int-to-float v0, v0

    move-object/from16 v1, v26

    iput v0, v1, Landroid/graphics/RectF;->right:F

    goto/16 :goto_8

    .line 331
    :cond_e
    invoke-virtual {v15, v1}, Lkl/ime/oh/C;->get1(I)Ljava/lang/CharSequence;

    move-result-object v0

    :try_start_0
    iget-boolean v2, v15, Lkl/ime/oh/C;->sdi:Z

    if-eqz v2, :cond_10

    iget-boolean v2, v15, Lkl/ime/oh/C;->emj:Z

    if-eqz v2, :cond_f

    iget-boolean v2, v15, Lkl/ime/oh/C;->moved:Z

    if-nez v2, :cond_10

    .line 333
    :cond_f
    aget v2, v19, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_10

    sub-int v2, v13, v16

    move/from16 v22, v1

    move/from16 v21, v2

    goto :goto_6

    :cond_10
    move/from16 v22, v1

    move/from16 v21, v13

    :goto_6
    move-object/from16 v1, p0

    move/from16 v2, v22

    move-object/from16 v3, v19

    move/from16 v23, v4

    move v4, v10

    move/from16 v24, v5

    move-object v5, v0

    move/from16 p4, v6

    move v6, v11

    move/from16 v12, v16

    invoke-static {v15, v2, v12, v6}, Lkl/ime/go/ModernKit;->getHeaderRowHeightForC(Lkl/ime/oh/C;III)I

    move-result v6

    invoke-static {v15, v2, v12, v4}, Lkl/ime/go/ModernKit;->getHeaderTextSizeForC(Lkl/ime/oh/C;IIF)F

    move-result v4

    move/from16 v25, v7

    move-object v7, v9

    move-object/from16 v8, p1

    move-object/from16 v26, v9

    move/from16 v9, v21

    move/from16 v21, v10

    move/from16 v10, p3

    move/from16 v27, v11

    move/from16 v11, v23

    const/16 v28, 0x5

    move/from16 v12, v20

    move/from16 v13, p4

    move/from16 v14, v24

    :try_start_1
    invoke-direct/range {v1 .. v14}, Lkl/ime/oh/C;->di(I[IFLjava/lang/CharSequence;ILandroid/graphics/RectF;Landroid/graphics/Canvas;IIFIII)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_11

    goto :goto_8

    :catchall_0
    move-exception v0

    goto :goto_7

    :catchall_1
    move-exception v0

    move/from16 v22, v1

    move/from16 v23, v4

    move/from16 v24, v5

    move/from16 p4, v6

    move/from16 v25, v7

    move-object/from16 v26, v9

    move/from16 v21, v10

    move/from16 v27, v11

    const/16 v28, 0x5

    .line 338
    :goto_7
    invoke-static {v0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :cond_11
    move/from16 v0, v21

    move/from16 v1, v22

    invoke-static {v15, v1, v0}, Lkl/ime/go/ModernKit;->restoreItemTextSizeForC(Lkl/ime/oh/C;IF)V

    if-nez v22, :cond_12

    iget-boolean v0, v15, Lkl/ime/oh/C;->emj:Z

    if-eqz v0, :cond_12

    iget-boolean v0, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_12

    iget-boolean v0, v15, Lkl/ime/oh/C;->sdi:Z

    if-eqz v0, :cond_12

    move-object/from16 v0, v26

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iput v1, v0, Landroid/graphics/RectF;->left:F

    move/from16 v1, p2

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->right:F

    const/4 v1, 0x0

    iput v1, v0, Landroid/graphics/RectF;->top:F

    move/from16 v2, v16

    int-to-float v2, v2

    iput v2, v0, Landroid/graphics/RectF;->bottom:F

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    move/from16 v4, p4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    move-object/from16 v4, p1

    invoke-virtual {v4, v0, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iput v1, v0, Landroid/graphics/RectF;->left:F

    iput v1, v0, Landroid/graphics/RectF;->right:F

    iput v2, v0, Landroid/graphics/RectF;->top:F

    add-float v2, v2, v25

    iput v2, v0, Landroid/graphics/RectF;->bottom:F

    :cond_12
    add-int/lit8 v1, v22, 0x1

    move-object/from16 v14, p1

    move/from16 v13, p2

    move/from16 v6, p4

    move/from16 v10, v21

    move/from16 v4, v23

    move/from16 v5, v24

    move/from16 v7, v25

    move-object/from16 v9, v26

    move/from16 v11, v27

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x5

    goto/16 :goto_5

    :cond_13
    move/from16 v22, v1

    move/from16 p4, v6

    move/from16 v25, v7

    move-object/from16 v26, v9

    move/from16 v27, v11

    const/16 v28, 0x5

    :goto_8
    iget-boolean v0, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_16

    add-int v1, v22, v22

    iget v0, v15, Lkl/ime/oh/C;->n:I

    .line 342
    div-int v0, v0, v22

    add-int/2addr v1, v0

    iget-object v0, v15, Lkl/ime/oh/C;->pa:[I

    if-eqz v0, :cond_14

    iget v2, v15, Lkl/ime/oh/C;->pi:I

    if-nez v2, :cond_15

    .line 344
    array-length v0, v0

    if-ge v0, v1, :cond_15

    .line 345
    :cond_14
    new-array v0, v1, [I

    iput-object v0, v15, Lkl/ime/oh/C;->pa:[I

    :cond_15
    iget-object v0, v15, Lkl/ime/oh/C;->pa:[I

    iget v1, v15, Lkl/ime/oh/C;->pi:I

    .line 348
    aput v22, v0, v1

    :cond_16
    move-object/from16 v1, v26

    .line 352
    iget v0, v1, Landroid/graphics/RectF;->right:F

    move/from16 v2, p2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_19

    .line 353
    iget v0, v1, Landroid/graphics/RectF;->left:F

    const/4 v3, 0x0

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_18

    if-nez v22, :cond_17

    goto :goto_9

    :cond_17
    move-object/from16 v5, p1

    move/from16 v4, p4

    goto :goto_a

    .line 354
    :cond_18
    :goto_9
    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 355
    aget v0, v19, v18

    .line 356
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    move/from16 v4, p4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 359
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual {v5, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_a

    :cond_19
    move-object/from16 v5, p1

    move/from16 v4, p4

    const/4 v3, 0x0

    :goto_a
    iget-boolean v0, v15, Lkl/ime/oh/C;->sdi:Z

    if-eqz v0, :cond_1d

    .line 363
    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 364
    iget v0, v1, Landroid/graphics/RectF;->right:F

    iget-boolean v2, v15, Lkl/ime/oh/C;->emj:Z

    if-eqz v2, :cond_1a

    iget-boolean v2, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v2, :cond_1a

    move/from16 v2, v16

    int-to-float v2, v2

    move/from16 v11, v16

    goto :goto_b

    :cond_1a
    move/from16 v2, v25

    move/from16 v11, v27

    :goto_b
    iget-boolean v4, v15, Lkl/ime/oh/C;->emj:Z

    if-nez v4, :cond_1b

    move/from16 v4, p2

    int-to-float v4, v4

    const/high16 v6, 0x41200000    # 10.0f

    div-float/2addr v4, v6

    sub-float/2addr v0, v4

    goto :goto_c

    :cond_1b
    sub-float/2addr v0, v2

    :goto_c
    iput v0, v1, Landroid/graphics/RectF;->left:F

    .line 365
    iput v3, v1, Landroid/graphics/RectF;->top:F

    .line 366
    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    move/from16 v4, p4

    .line 367
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 368
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 371
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    const/16 v2, 0x88

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 372
    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v2, v2, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-boolean v0, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_1c

    const-string v0, "x"

    goto :goto_d

    :cond_1c
    const-string v0, "\u25bc"

    .line 373
    :goto_d
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget v4, v1, Landroid/graphics/RectF;->bottom:F

    div-int/lit8 v11, v11, 0x3

    int-to-float v6, v11

    sub-float/2addr v4, v6

    sget-object v6, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v0, v2, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1d
    iget-boolean v0, v15, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_1f

    iget v0, v15, Lkl/ime/oh/C;->ci:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1f

    .line 383
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mH:I

    div-int/lit8 v0, v0, 0x9

    .line 385
    iput v3, v1, Landroid/graphics/RectF;->top:F

    mul-int/lit8 v4, v0, 0x2

    int-to-float v6, v4

    .line 386
    iput v6, v1, Landroid/graphics/RectF;->bottom:F

    .line 387
    iput v3, v1, Landroid/graphics/RectF;->left:F

    .line 388
    sget-object v6, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v6, v6, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x33000000

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v6, v0

    .line 390
    sget-object v7, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 391
    sget-object v2, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v2, v15, Lkl/ime/oh/C;->ci:I

    .line 392
    invoke-virtual {v15, v2}, Lkl/ime/oh/C;->get1(I)Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_1f

    .line 393
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-lez v7, :cond_1f

    iget-object v8, v15, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    .line 396
    iget v8, v8, Lkl/ime/oh/C$TE1;->y:I

    int-to-float v8, v8

    iget v9, v1, Landroid/graphics/RectF;->bottom:F

    cmpg-float v8, v8, v9

    if-gez v8, :cond_1e

    sub-int v4, p3, v4

    int-to-float v4, v4

    .line 397
    invoke-virtual {v1, v3, v4}, Landroid/graphics/RectF;->offsetTo(FF)V

    .line 398
    :cond_1e
    div-int/lit8 v0, v0, 0x5

    int-to-float v0, v0

    invoke-virtual {v1, v0, v0}, Landroid/graphics/RectF;->inset(FF)V

    .line 400
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v5, v1, v4}, Lkl/ime/oh/K;->drr(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 401
    sget-object v3, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v8, 0x0

    invoke-interface {v2, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    invoke-virtual {v4, v8}, Lkl/ime/oh/I;->tf(C)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 402
    invoke-virtual {v1, v0, v0}, Landroid/graphics/RectF;->inset(FF)V

    const/4 v3, 0x0

    .line 403
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v6, v4

    add-float/2addr v6, v1

    sget-object v8, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v7

    move v5, v0

    move-object v7, v8

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    :cond_1f
    return-void
.end method

.method public df()Ljava/lang/CharSequence;
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 904
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->size()I

    move-result v0

    if-ne v0, v2, :cond_0

    .line 906
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    return-object v1

    .line 911
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->bak()V

    .line 927
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->p:Z

    if-nez v0, :cond_2

    iget v0, p0, Lkl/ime/oh/C;->fi:I

    if-nez v0, :cond_2

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_2
    sget-object v0, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    iget-object v3, p0, Lkl/ime/oh/C;->s:Ljava/util/List;

    if-ne v0, v3, :cond_3

    goto :goto_1

    .line 928
    :cond_3
    invoke-virtual {p0}, Lkl/ime/oh/C;->pe()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->gacT()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 932
    :cond_4
    invoke-direct {p0}, Lkl/ime/oh/C;->sz1()I

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->gacT()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 936
    :cond_5
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-boolean v0, v0, Lkl/ime/oh/W;->nc:Z

    if-nez v0, :cond_6

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ac:Z

    if-eqz v0, :cond_6

    iget-byte v0, p0, Lkl/ime/oh/C;->tdf:B

    if-nez v0, :cond_6

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->ca:Z

    if-eqz v0, :cond_6

    sget-object v0, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    if-eqz v0, :cond_6

    sget-object v0, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    .line 935
    invoke-virtual {v0}, Lkl/ime/oh/Suggest;->hasMainDictionary()Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    iget-boolean v0, v0, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_6

    iget v0, p0, Lkl/ime/oh/C;->fi:I

    if-nez v0, :cond_6

    iget-object v0, p0, Lkl/ime/oh/C;->p:[Ljava/lang/String;

    iget-object v1, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    if-eq v0, v1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v2, 0x0

    .line 933
    :goto_0
    invoke-direct {p0, v2}, Lkl/ime/oh/C;->get2(I)Ljava/lang/CharSequence;

    move-result-object v1

    :cond_7
    :goto_1
    return-object v1
.end method

.method public dfi()I
    .locals 2

    .line 739
    sget-object v0, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    if-eqz v0, :cond_1

    iget v0, p0, Lkl/ime/oh/C;->fi:I

    if-gtz v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    iget-boolean v0, v0, Lkl/ime/oh/Suggest;->ivw:Z

    if-nez v0, :cond_1

    iget-byte v0, p0, Lkl/ime/oh/C;->tdf:B

    if-nez v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    iget-object v1, p0, Lkl/ime/oh/C;->p:[Ljava/lang/String;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public fu(I)Z
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    .line 1154
    iget v0, v0, Lkl/ime/oh/C$TE1;->y1:I

    if-ge v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public get1(I)Ljava/lang/CharSequence;
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/C;->sdi:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    const-string p1, "\uf85c"

    return-object p1

    :cond_0
    add-int/lit8 p1, p1, -0x1

    .line 438
    :cond_1
    invoke-direct {p0, p1}, Lkl/ime/oh/C;->get(I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public hc()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/C;->s:Ljava/util/List;

    if-nez v0, :cond_1

    .line 1280
    invoke-direct {p0}, Lkl/ime/oh/C;->zhnw()I

    move-result v0

    invoke-virtual {p0}, Lkl/ime/oh/C;->nw()I

    move-result v1

    add-int/2addr v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public ip(I)Z
    .locals 2

    .line 1182
    invoke-virtual {p0}, Lkl/ime/oh/C;->nw()I

    move-result v0

    invoke-direct {p0}, Lkl/ime/oh/C;->zhnw()I

    move-result v1

    add-int/2addr v0, v1

    const/4 v1, 0x0

    if-ge p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    iget-object v0, p0, Lkl/ime/oh/C;->p:[Ljava/lang/String;

    if-ne p1, v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    return v1
.end method

.method public l([Ljava/lang/String;)V
    .locals 2

    iput-object p1, p0, Lkl/ime/oh/C;->p:[Ljava/lang/String;

    iput-object p1, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    const/4 v0, 0x0

    .line 1163
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 1164
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public mrs()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/C;->down:Z

    iget-object v0, p0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    .line 985
    invoke-virtual {v0}, Lkl/ime/oh/C$TE1;->rs()V

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/oh/C;->ci:I

    return-void
.end method

.method public mrs1()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/C;->moved:Z

    .line 999
    invoke-virtual {p0}, Lkl/ime/oh/C;->mrs()V

    return-void
.end method

.method public np()V
    .locals 5

    iget v0, p0, Lkl/ime/oh/C;->pi:I

    iget-object v1, p0, Lkl/ime/oh/C;->pa:[I

    .line 1269
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_0

    iget v2, p0, Lkl/ime/oh/C;->fi:I

    aget v1, v1, v0

    add-int v3, v2, v1

    iget v4, p0, Lkl/ime/oh/C;->n:I

    if-ge v3, v4, :cond_0

    add-int/2addr v2, v1

    iput v2, p0, Lkl/ime/oh/C;->fi:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkl/ime/oh/C;->pi:I

    :cond_0
    return-void
.end method

.method nw()I
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lkl/ime/oh/C;->emj:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1190
    :cond_0
    invoke-virtual {v0}, Lkl/ime/oh/NW;->nw()I

    move-result v0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public nwc()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-nez v0, :cond_0

    return-void

    .line 1011
    :cond_0
    sget-object v0, Lkl/ime/oh/NW;->nw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public pe()Z
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/C;->s:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public pp()Z
    .locals 5

    iget v0, p0, Lkl/ime/oh/C;->pi:I

    const/4 v1, 0x0

    if-lez v0, :cond_1

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    iput v0, p0, Lkl/ime/oh/C;->pi:I

    iget v3, p0, Lkl/ime/oh/C;->fi:I

    iget-object v4, p0, Lkl/ime/oh/C;->pa:[I

    .line 1247
    aget v0, v4, v0

    sub-int/2addr v3, v0

    iput v3, p0, Lkl/ime/oh/C;->fi:I

    if-gez v3, :cond_0

    iput v1, p0, Lkl/ime/oh/C;->fi:I

    :cond_0
    return v2

    :cond_1
    return v1
.end method

.method public ps()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    const/4 v1, 0x1

    .line 1016
    iput-byte v1, v0, Lkl/ime/oh/C$TE1;->d:B

    .line 1017
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iput v1, v0, Lkl/ime/oh/C;->ci:I

    .line 1018
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    invoke-virtual {v0}, Lkl/ime/oh/C$TE1;->au()V

    return-void
.end method

.method public rs()V
    .locals 2

    iget-byte v0, p0, Lkl/ime/oh/C;->tdf:B

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    int-to-byte v0, v0

    iput-byte v0, p0, Lkl/ime/oh/C;->tdf:B

    :cond_0
    iget-boolean v0, p0, Lkl/ime/oh/C;->moved:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lkl/ime/oh/C;->emj:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/C;->p:[Ljava/lang/String;

    iput-object v0, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/C;->s:Ljava/util/List;

    const/4 v1, 0x0

    iput v1, p0, Lkl/ime/oh/C;->pi:I

    iput v1, p0, Lkl/ime/oh/C;->fi:I

    .line 889
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v1}, Lkl/ime/oh/V;->iv()V

    iput-object v0, p0, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    return-void
.end method

.method public rs1()V
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/C;->emj:Z

    if-nez v0, :cond_0

    .line 872
    invoke-virtual {p0}, Lkl/ime/oh/C;->rs()V

    :cond_0
    return-void
.end method

.method public s(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 842
    invoke-virtual {p0}, Lkl/ime/oh/C;->rs()V

    if-eqz p1, :cond_1

    .line 844
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, p0, Lkl/ime/oh/C;->s:Ljava/util/List;

    const/4 p1, 0x0

    iput-object p1, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    :cond_1
    :goto_0
    return-void
.end method

.method public s([Ljava/lang/CharSequence;)V
    .locals 2

    .line 858
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lkl/ime/oh/I;->ca:Z

    iput-boolean v1, p0, Lkl/ime/oh/C;->moved:Z

    .line 860
    invoke-virtual {p0}, Lkl/ime/oh/C;->rs()V

    iput-object p1, p0, Lkl/ime/oh/C;->sa:[Ljava/lang/CharSequence;

    return-void
.end method

.method public sc(I)V
    .locals 1

    const/16 v0, 0x16

    if-eq p1, v0, :cond_1

    const/16 v0, 0x14

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p0, Lkl/ime/oh/C;->fi:I

    if-lez p1, :cond_2

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lkl/ime/oh/C;->fi:I

    goto :goto_1

    :cond_1
    :goto_0
    iget p1, p0, Lkl/ime/oh/C;->fi:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lkl/ime/oh/C;->fi:I

    :cond_2
    :goto_1
    return-void
.end method

.method public scr(I)V
    .locals 1

    iget v0, p0, Lkl/ime/oh/C;->fi:I

    add-int/2addr v0, p1

    iput v0, p0, Lkl/ime/oh/C;->fi:I

    if-gez v0, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Lkl/ime/oh/C;->fi:I

    :cond_0
    return-void
.end method

.method public te(Landroid/view/MotionEvent;)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    .line 140
    invoke-virtual {v0, p1}, Lkl/ime/oh/C$TE1;->cp(Landroid/view/MotionEvent;)V

    .line 142
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    .line 166
    invoke-virtual {p1}, Lkl/ime/oh/C$TE1;->am()V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    .line 163
    invoke-virtual {p1}, Lkl/ime/oh/C$TE1;->au()V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    .line 157
    invoke-virtual {p1}, Lkl/ime/oh/C$TE1;->ad()V

    :goto_0
    return-void
.end method

.method public up()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/C;->down:Z

    iput-boolean v0, p0, Lkl/ime/oh/C;->moved:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    iget-object v1, p0, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    .line 973
    iput-byte v0, v1, Lkl/ime/oh/C$TE1;->d:B

    .line 975
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v1}, Lkl/ime/oh/K;->sl()V

    iput-boolean v0, p0, Lkl/ime/oh/C;->emj:Z

    iput-boolean v0, p0, Lkl/ime/oh/C;->emj1:Z

    return-void
.end method
