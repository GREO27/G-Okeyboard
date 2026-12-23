.class public Lkl/ime/oh/LC;
.super Ljava/lang/Object;
.source "LC.java"


# static fields
.field private static final SS:Ljava/lang/String; = "lc"

.field private static final cat:[Ljava/lang/CharSequence;


# instance fields
.field private cats:[[Ljava/lang/CharSequence;

.field gc:C

.field isCJ:Z

.field ncmd:Z

.field ns:Z

.field public nsp:Z

.field tx:[C

.field ul:[I

.field private ztL:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const-string v2, "1. Latin (abc)"

    .line 26
    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "2. Cyrillic (\u0430\u0431\u0432\u0433\u0434)"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "3. Middle Eastern/Central Asian (\u0623\u200b\u0628\u200b\u062c)"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "4. East Asian (\ud55c\u4e2d\u65e5)"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "5. South Asian (\u0985\u0905\u092d\u0a97\u0939\u0c95\u0d2e\u0b13\u0a2a\u0dc3\u0ba4\u0c24)"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "6. South East Asian (\u1781\u17d2\u1798\u17c2\u179a\u0e44\u0e17\u0e22\u0f56\u0f7c\u1019\u103c)"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "7. Others (\u121b\u0540\u13e3\u14c0\u10e5\u03ac\u05e2)"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "8. Transliteration"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "- Clear -"

    aput-object v2, v0, v1

    sput-object v0, Lkl/ime/oh/LC;->cat:[Ljava/lang/CharSequence;

    return-void
.end method

.method constructor <init>()V
    .locals 6

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    sget-object v0, Lkl/ime/oh/X;->ul:[I

    iput-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v0, 0x5

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    iput-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    const/4 v0, 0x1

    iput-char v0, p0, Lkl/ime/oh/LC;->gc:C

    const/16 v0, 0x50

    iput v0, p0, Lkl/ime/oh/LC;->ztL:I

    .line 65
    sget-object v0, Lkl/ime/oh/X;->catid:[[I

    array-length v0, v0

    new-array v0, v0, [[Ljava/lang/CharSequence;

    iput-object v0, p0, Lkl/ime/oh/LC;->cats:[[Ljava/lang/CharSequence;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 66
    :goto_0
    sget-object v2, Lkl/ime/oh/X;->catid:[[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 67
    sget-object v2, Lkl/ime/oh/X;->catid:[[I

    aget-object v2, v2, v1

    array-length v2, v2

    iget-object v3, p0, Lkl/ime/oh/LC;->cats:[[Ljava/lang/CharSequence;

    .line 68
    new-array v4, v2, [Ljava/lang/CharSequence;

    aput-object v4, v3, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_0

    iget-object v4, p0, Lkl/ime/oh/LC;->cats:[[Ljava/lang/CharSequence;

    .line 70
    aget-object v4, v4, v1

    sget-object v5, Lkl/ime/oh/X;->catid:[[I

    aget-object v5, v5, v1

    aget v5, v5, v3

    invoke-static {v5}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 73
    :cond_1
    invoke-virtual {p0}, Lkl/ime/oh/LC;->ls()V

    return-void

    :array_0
    .array-data 2
        0x1s
        0x0s
        0x0s
        0x0s
        0x17efs
    .end array-data
.end method

.method public static cd(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 97
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 98
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    invoke-static {v0, p1}, Lkl/ime/oh/LC;->ts(Ljava/lang/StringBuilder;I)V

    .line 100
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private ed()V
    .locals 5

    .line 690
    invoke-virtual {p0}, Lkl/ime/oh/LC;->gc()C

    move-result v0

    iput-char v0, p0, Lkl/ime/oh/LC;->gc:C

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 692
    invoke-direct {p0, v0}, Lkl/ime/oh/LC;->gc(C)C

    move-result v0

    iput-char v0, p0, Lkl/ime/oh/LC;->gc:C

    :cond_0
    iget-char v0, p0, Lkl/ime/oh/LC;->gc:C

    if-nez v0, :cond_2

    .line 696
    invoke-virtual {p0}, Lkl/ime/oh/LC;->me()I

    move-result v0

    const/16 v2, 0x6168

    if-eq v0, v2, :cond_1

    const/16 v2, 0x6c63

    if-eq v0, v2, :cond_1

    const/16 v2, 0x6d68

    if-eq v0, v2, :cond_1

    const/16 v2, 0x6e6c

    if-eq v0, v2, :cond_1

    const/16 v2, 0x736c

    if-eq v0, v2, :cond_1

    const v2, 0x316173

    if-eq v0, v2, :cond_1

    const v2, 0x616b6f

    if-eq v0, v2, :cond_1

    const v2, 0x6b776b

    if-eq v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x3978

    .line 709
    :goto_0
    invoke-virtual {p0, v0}, Lkl/ime/oh/LC;->pn(I)Ljava/lang/String;

    move-result-object v2

    .line 712
    :try_start_0
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v3, v2}, Lkl/ime/oh/I;->lf(Ljava/lang/String;)Z

    .line 713
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iput v1, v3, Lkl/ime/oh/I;->sb:I

    .line 714
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v1, v2}, Lkl/ime/oh/K;->sa(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 716
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 719
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/16 v3, 0xc

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lkl/ime/oh/I;->ul:Ljava/lang/String;

    .line 720
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u200b\u2193Download font\u2193\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    :cond_2
    :goto_1
    return-void
.end method

.method private f(I)I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lkl/ime/oh/LC;->ul:[I

    .line 612
    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 613
    aget v1, v1, v0

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method private gc(C)C
    .locals 13

    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    const/4 v1, 0x0

    .line 732
    aput-char p1, v0, v1

    .line 735
    sget-object p1, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    const/16 v0, 0x1e

    int-to-float v9, v0

    invoke-virtual {p1, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 736
    sget-object p1, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    const v2, -0xff0001

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 737
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 738
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 740
    :try_start_0
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 741
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v3, p0, Lkl/ime/oh/LC;->tx:[C

    const/4 v12, 0x1

    .line 744
    aget-char v4, v3, v12

    if-nez v4, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 745
    sget-object v8, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    move v7, v9

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lkl/ime/oh/LC;->tx:[C

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 746
    sget-object v8, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    move-object v2, v11

    move v7, v9

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    .line 748
    sget-object v8, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    move v7, v9

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lkl/ime/oh/LC;->tx:[C

    const/4 v4, 0x2

    const/4 v5, 0x2

    const/4 v6, 0x0

    .line 749
    sget-object v8, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    move-object v2, v11

    move v7, v9

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    :goto_0
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_3

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v0, :cond_2

    .line 755
    invoke-virtual {p1, v2, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v4

    invoke-virtual {v10, v2, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v4, v5, :cond_1

    .line 764
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 765
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    return v12

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 764
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 765
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    return v1

    :catchall_0
    move-exception v0

    .line 764
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 765
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 767
    throw v0
.end method

.method private ts()Ljava/lang/String;
    .locals 4

    .line 181
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lkl/ime/oh/LC;->ul:[I

    .line 183
    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 184
    aget v2, v2, v1

    invoke-static {v0, v2}, Lkl/ime/oh/LC;->ts(Ljava/lang/StringBuilder;I)V

    const-string v2, ","

    .line 185
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 188
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static ts(Ljava/lang/StringBuilder;I)V
    .locals 4

    const v0, 0xffffff

    const/4 v1, 0x0

    if-le p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-lez p1, :cond_2

    and-int/lit16 v2, p1, 0xff

    int-to-char v2, v2

    if-eqz v0, :cond_1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    const/16 v3, 0x5f

    .line 86
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 87
    :cond_1
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    shr-int/lit8 p1, p1, 0x8

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public abc()Z
    .locals 1

    .line 1571
    invoke-virtual {p0}, Lkl/ime/oh/LC;->nc()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x7968

    invoke-virtual {p0, v0}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lkl/ime/oh/LC;->cyr()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method ar()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 305
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    return v1

    :sswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3273 -> :sswitch_0
        0x6166 -> :sswitch_0
        0x616d -> :sswitch_0
        0x6473 -> :sswitch_0
        0x6775 -> :sswitch_0
        0x6e70 -> :sswitch_0
        0x7261 -> :sswitch_0
        0x7275 -> :sswitch_0
        0x736b -> :sswitch_0
        0x7370 -> :sswitch_0
        0x776a -> :sswitch_0
        0x7a6d -> :sswitch_0
        0x326b74 -> :sswitch_0
        0x327274 -> :sswitch_0
        0x627a61 -> :sswitch_0
        0x6b6c67 -> :sswitch_0
        0x6c6162 -> :sswitch_0
        0x726b73 -> :sswitch_0
        0x77686b -> :sswitch_0
        0x4e436b6b -> :sswitch_0
        0x4e43796b -> :sswitch_0
        0x52527a75 -> :sswitch_0
    .end sparse-switch
.end method

.method public as()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1298
    aget v0, v0, v1

    const/16 v1, 0x6974

    if-eq v0, v1, :cond_0

    const/16 v1, 0x6d61

    if-eq v0, v1, :cond_0

    const/16 v1, 0x6f6b

    if-eq v0, v1, :cond_0

    const/16 v1, 0x7069

    if-eq v0, v1, :cond_0

    const/16 v1, 0x7a67

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lkl/ime/oh/LC;->isCJ:Z

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method bho()Z
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 397
    aget v0, v0, v1

    const/16 v2, 0x6f62

    if-eq v0, v2, :cond_0

    const/16 v2, 0x7a64

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public cc()V
    .locals 1

    .line 1598
    invoke-virtual {p0}, Lkl/ime/oh/LC;->isCJ1()V

    .line 1599
    invoke-virtual {p0}, Lkl/ime/oh/LC;->ncmd1()Z

    move-result v0

    iput-boolean v0, p0, Lkl/ime/oh/LC;->ncmd:Z

    if-eqz v0, :cond_0

    .line 1600
    invoke-virtual {p0}, Lkl/ime/oh/LC;->bho()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x7769

    invoke-virtual {p0, v0}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x6979

    invoke-virtual {p0, v0}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lkl/ime/oh/LC;->ns:Z

    .line 1601
    invoke-virtual {p0}, Lkl/ime/oh/LC;->nsp()Z

    return-void
.end method

.method public cd(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 949
    aget v0, v0, v1

    invoke-static {p1, v0}, Lkl/ime/oh/LC;->cd(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public cj()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1022
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    return v1

    :sswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3254687a -> :sswitch_0
        0x3343687a -> :sswitch_0
        0x3857687a -> :sswitch_0
        0x4257687a -> :sswitch_0
        0x4a43687a -> :sswitch_0
        0x7970687a -> :sswitch_0
        0x797a687a -> :sswitch_0
    .end sparse-switch
.end method

.method public cyr()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1041
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    return v1

    :sswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x6162 -> :sswitch_0
        0x6562 -> :sswitch_0
        0x6762 -> :sswitch_0
        0x6774 -> :sswitch_0
        0x6b6b -> :sswitch_0
        0x6b6d -> :sswitch_0
        0x6b75 -> :sswitch_0
        0x6e6d -> :sswitch_0
        0x7273 -> :sswitch_0
        0x7474 -> :sswitch_0
        0x7572 -> :sswitch_0
        0x7663 -> :sswitch_0
        0x7674 -> :sswitch_0
        0x796b -> :sswitch_0
        0x61616b -> :sswitch_0
        0x686173 -> :sswitch_0
        0x76726f -> :sswitch_0
        0x797473 -> :sswitch_0
        0x55527a75 -> :sswitch_0
    .end sparse-switch
.end method

.method public dn()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1232
    aget v0, v0, v1

    invoke-static {v0}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public dr()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1314
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    const/4 v0, 0x1

    return v0

    :sswitch_0
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x3178 -> :sswitch_0
        0x326d -> :sswitch_0
        0x3278 -> :sswitch_0
        0x3378 -> :sswitch_0
        0x3678 -> :sswitch_0
        0x3778 -> :sswitch_0
        0x3878 -> :sswitch_0
        0x6162 -> :sswitch_0
        0x617a -> :sswitch_0
        0x626b -> :sswitch_0
        0x626c -> :sswitch_0
        0x636f -> :sswitch_0
        0x6565 -> :sswitch_0
        0x6576 -> :sswitch_0
        0x6577 -> :sswitch_0
        0x6674 -> :sswitch_0
        0x676c -> :sswitch_0
        0x6773 -> :sswitch_0
        0x6878 -> :sswitch_0
        0x6964 -> :sswitch_0
        0x6970 -> :sswitch_0
        0x6a66 -> :sswitch_0
        0x6b61 -> :sswitch_0
        0x6d62 -> :sswitch_0
        0x6d68 -> :sswitch_0
        0x6d6d -> :sswitch_0
        0x6d73 -> :sswitch_0
        0x6e67 -> :sswitch_0
        0x6e72 -> :sswitch_0
        0x6f66 -> :sswitch_0
        0x6f69 -> :sswitch_0
        0x6f6b -> :sswitch_0
        0x6f74 -> :sswitch_0
        0x7061 -> :sswitch_0
        0x7069 -> :sswitch_0
        0x726b -> :sswitch_0
        0x736b -> :sswitch_0
        0x7373 -> :sswitch_0
        0x7374 -> :sswitch_0
        0x7473 -> :sswitch_0
        0x7563 -> :sswitch_0
        0x757a -> :sswitch_0
        0x766d -> :sswitch_0
        0x7674 -> :sswitch_0
        0x7761 -> :sswitch_0
        0x7763 -> :sswitch_0
        0x7774 -> :sswitch_0
        0x7873 -> :sswitch_0
        0x7961 -> :sswitch_0
        0x7962 -> :sswitch_0
        0x7966 -> :sswitch_0
        0x796e -> :sswitch_0
        0x7974 -> :sswitch_0
        0x31616a -> :sswitch_0
        0x316273 -> :sswitch_0
        0x316873 -> :sswitch_0
        0x31687a -> :sswitch_0
        0x316c62 -> :sswitch_0
        0x316e6d -> :sswitch_0
        0x316f62 -> :sswitch_0
        0x316f6b -> :sswitch_0
        0x317261 -> :sswitch_0
        0x317262 -> :sswitch_0
        0x326562 -> :sswitch_0
        0x326666 -> :sswitch_0
        0x326775 -> :sswitch_0
        0x326b6b -> :sswitch_0
        0x326b74 -> :sswitch_0
        0x327274 -> :sswitch_0
        0x327573 -> :sswitch_0
        0x336775 -> :sswitch_0
        0x427363 -> :sswitch_0
        0x616168 -> :sswitch_0
        0x61616b -> :sswitch_0
        0x616775 -> :sswitch_0
        0x616b6f -> :sswitch_0
        0x616c62 -> :sswitch_0
        0x61726a -> :sswitch_0
        0x617464 -> :sswitch_0
        0x617564 -> :sswitch_0
        0x617977 -> :sswitch_0
        0x627a61 -> :sswitch_0
        0x636576 -> :sswitch_0
        0x636e6d -> :sswitch_0
        0x637267 -> :sswitch_0
        0x64626b -> :sswitch_0
        0x646964 -> :sswitch_0
        0x656374 -> :sswitch_0
        0x656573 -> :sswitch_0
        0x656e6f -> :sswitch_0
        0x657661 -> :sswitch_0
        0x66696c -> :sswitch_0
        0x66786b -> :sswitch_0
        0x676170 -> :sswitch_0
        0x676c61 -> :sswitch_0
        0x677063 -> :sswitch_0
        0x677562 -> :sswitch_0
        0x686f6d -> :sswitch_0
        0x687262 -> :sswitch_0
        0x687363 -> :sswitch_0
        0x68746d -> :sswitch_0
        0x696168 -> :sswitch_0
        0x696c74 -> :sswitch_0
        0x69726b -> :sswitch_0
        0x6a6572 -> :sswitch_0
        0x6a696c -> :sswitch_0
        0x6b6164 -> :sswitch_0
        0x6b7462 -> :sswitch_0
        0x6b746f -> :sswitch_0
        0x6b7562 -> :sswitch_0
        0x6b776b -> :sswitch_0
        0x6c6162 -> :sswitch_0
        0x6c6178 -> :sswitch_0
        0x6c6362 -> :sswitch_0
        0x6c766b -> :sswitch_0
        0x6c7973 -> :sswitch_0
        0x6c7a73 -> :sswitch_0
        0x6d6170 -> :sswitch_0
        0x6d6f73 -> :sswitch_0
        0x6e6162 -> :sswitch_0
        0x6e616d -> :sswitch_0
        0x6e656d -> :sswitch_0
        0x6e6873 -> :sswitch_0
        0x6e6961 -> :sswitch_0
        0x6e696d -> :sswitch_0
        0x6e6e68 -> :sswitch_0
        0x6e6f6e -> :sswitch_0
        0x6e7261 -> :sswitch_0
        0x6e796d -> :sswitch_0
        0x6f6861 -> :sswitch_0
        0x6f6a73 -> :sswitch_0
        0x6f6c69 -> :sswitch_0
        0x6f6e6f -> :sswitch_0
        0x6f736e -> :sswitch_0
        0x6f746f -> :sswitch_0
        0x6f7770 -> :sswitch_0
        0x6f7778 -> :sswitch_0
        0x70626b -> :sswitch_0
        0x706363 -> :sswitch_0
        0x70656c -> :sswitch_0
        0x706f63 -> :sswitch_0
        0x726b73 -> :sswitch_0
        0x73696c -> :sswitch_0
        0x73756e -> :sswitch_0
        0x737574 -> :sswitch_0
        0x746173 -> :sswitch_0
        0x746574 -> :sswitch_0
        0x746c62 -> :sswitch_0
        0x746e70 -> :sswitch_0
        0x756174 -> :sswitch_0
        0x756469 -> :sswitch_0
        0x756470 -> :sswitch_0
        0x756b62 -> :sswitch_0
        0x756e61 -> :sswitch_0
        0x75796b -> :sswitch_0
        0x757972 -> :sswitch_0
        0x76726f -> :sswitch_0
        0x77686b -> :sswitch_0
        0x776e6d -> :sswitch_0
        0x777367 -> :sswitch_0
        0x77736b -> :sswitch_0
        0x796163 -> :sswitch_0
        0x796d67 -> :sswitch_0
        0x796d72 -> :sswitch_0
        0x797473 -> :sswitch_0
        0x424c7261 -> :sswitch_0
        0x4d5a687a -> :sswitch_0
        0x4e436e6d -> :sswitch_0
        0x52527a75 -> :sswitch_0
        0x67676174 -> :sswitch_0
    .end sparse-switch
.end method

.method dsw()Z
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1120
    aget v0, v0, v1

    const/16 v2, 0x6969

    const/4 v3, 0x1

    if-eq v0, v2, :cond_1

    const/16 v2, 0x6a6f

    if-eq v0, v2, :cond_1

    const/16 v2, 0x6f6b

    if-eq v0, v2, :cond_1

    const/16 v2, 0x7263

    if-eq v0, v2, :cond_1

    const/16 v2, 0x7569

    if-eq v0, v2, :cond_1

    const v2, 0x316865

    if-eq v0, v2, :cond_1

    .line 1130
    invoke-virtual {p0}, Lkl/ime/oh/LC;->zt()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v3
.end method

.method dvn()Z
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 334
    aget v0, v0, v1

    const/16 v2, 0x6173

    if-eq v0, v2, :cond_0

    const/16 v2, 0x656e

    if-eq v0, v2, :cond_0

    const/16 v2, 0x6862

    if-eq v0, v2, :cond_0

    const/16 v2, 0x6968

    if-eq v0, v2, :cond_0

    const/16 v2, 0x6970

    if-eq v0, v2, :cond_0

    const/16 v2, 0x726d

    if-eq v0, v2, :cond_0

    const/16 v2, 0x7761

    if-eq v0, v2, :cond_0

    const/16 v2, 0x776e

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public es()Z
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1172
    aget v0, v0, v1

    const/16 v2, 0x6163

    if-eq v0, v2, :cond_0

    const/16 v2, 0x6c67

    if-eq v0, v2, :cond_0

    const/16 v2, 0x7365

    if-eq v0, v2, :cond_0

    const/16 v2, 0x7461

    if-eq v0, v2, :cond_0

    const/16 v2, 0x7565

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method gc()C
    .locals 10

    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 775
    aput-char v2, v0, v1

    .line 776
    invoke-virtual {p0}, Lkl/ime/oh/LC;->me()I

    move-result v0

    const v3, 0xd800

    const v4, 0xd804

    const v5, 0xd801

    const v6, 0xdc03

    const v7, 0xdc04

    const/4 v8, 0x3

    const/4 v9, 0x2

    sparse-switch v0, :sswitch_data_0

    return v1

    :sswitch_0
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    .line 778
    aput-char v3, v0, v2

    aput-char v3, v0, v9

    .line 779
    aput-char v7, v0, v1

    const v1, 0xdc05

    .line 780
    aput-char v1, v0, v8

    return v3

    :sswitch_1
    const v0, 0xa901

    return v0

    :sswitch_2
    const v0, 0xaaba

    return v0

    :sswitch_3
    const/16 v0, 0x1c50

    return v0

    :sswitch_4
    const v0, 0xa4d8

    return v0

    :sswitch_5
    const/16 v0, 0x2c98

    return v0

    :sswitch_6
    const/16 v0, 0x1c00

    return v0

    :sswitch_7
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    .line 799
    aput-char v4, v0, v2

    aput-char v4, v0, v9

    const v2, 0xdd03

    .line 800
    aput-char v2, v0, v1

    const v1, 0xdd04

    .line 801
    aput-char v1, v0, v8

    return v4

    :sswitch_8
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    const v3, 0xd805

    .line 831
    aput-char v3, v0, v2

    aput-char v3, v0, v9

    const v2, 0xdf07    # 8.0007E-41f

    .line 832
    aput-char v2, v0, v1

    const v1, 0xdf08    # 8.0009E-41f

    .line 833
    aput-char v1, v0, v8

    return v3

    :sswitch_9
    const/16 v0, 0x7d2

    return v0

    :sswitch_a
    const/16 v0, 0x1b29

    return v0

    :sswitch_b
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    .line 826
    aput-char v5, v0, v2

    aput-char v5, v0, v9

    const v2, 0xdca1

    .line 827
    aput-char v2, v0, v1

    const v1, 0xdca2

    .line 828
    aput-char v1, v0, v8

    return v5

    :sswitch_c
    const v0, 0xa824

    return v0

    :sswitch_d
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    const v3, 0xd803

    .line 793
    aput-char v3, v0, v2

    aput-char v3, v0, v9

    const v2, 0xdc00

    .line 794
    aput-char v2, v0, v1

    const v1, 0xdc01

    .line 795
    aput-char v1, v0, v8

    return v3

    :sswitch_e
    const/16 v0, 0x1bc5

    return v0

    :sswitch_f
    const v0, 0xa93d

    return v0

    :sswitch_10
    const/16 v0, 0x1a01

    return v0

    :sswitch_11
    const/16 v0, 0x1900

    return v0

    :sswitch_12
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    const v3, 0xd802

    .line 804
    aput-char v3, v0, v2

    aput-char v3, v0, v9

    const v2, 0xdf00    # 7.9997E-41f

    .line 805
    aput-char v2, v0, v1

    const v1, 0xdd01

    .line 806
    aput-char v1, v0, v8

    return v3

    :sswitch_13
    const/16 v0, 0x718

    return v0

    :sswitch_14
    const/16 v0, 0x182f

    return v0

    :sswitch_15
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    .line 783
    aput-char v3, v0, v2

    aput-char v3, v0, v9

    const v2, 0xdf80

    .line 784
    aput-char v2, v0, v1

    const v1, 0xdf81

    .line 785
    aput-char v1, v0, v8

    return v3

    :sswitch_16
    const v0, 0xa9b1

    return v0

    :sswitch_17
    const/16 v0, 0x1b83

    return v0

    :sswitch_18
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    .line 836
    aput-char v4, v0, v2

    aput-char v4, v0, v9

    .line 837
    aput-char v6, v0, v1

    .line 838
    aput-char v7, v0, v8

    return v4

    :sswitch_19
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    .line 788
    aput-char v5, v0, v2

    aput-char v5, v0, v9

    const v2, 0xdc50

    .line 789
    aput-char v2, v0, v1

    const v1, 0xdc51

    .line 790
    aput-char v1, v0, v8

    return v5

    :sswitch_1a
    iget-object v0, p0, Lkl/ime/oh/LC;->tx:[C

    const v3, 0xd80c

    .line 810
    aput-char v3, v0, v2

    aput-char v3, v0, v9

    .line 811
    aput-char v6, v0, v1

    .line 812
    aput-char v7, v0, v8

    return v3

    :sswitch_1b
    const/16 v0, 0x1e41

    return v0

    :sswitch_1c
    const/16 v0, 0x12dd

    return v0

    :sswitch_1d
    const/16 v0, 0x101e

    return v0

    :sswitch_1e
    const/16 v0, 0x170c

    return v0

    :sswitch_1f
    const/16 v0, 0x788

    return v0

    :sswitch_20
    const/16 v0, 0xa9c

    return v0

    :sswitch_21
    const/16 v0, 0x2c00

    return v0

    :sswitch_22
    const/16 v0, 0xb06

    return v0

    :sswitch_23
    const/16 v0, 0x1403

    return v0

    :sswitch_24
    const/16 v0, 0xe9e

    return v0

    :sswitch_25
    const/16 v0, 0xf58

    return v0

    :sswitch_26
    const/16 v0, 0x194

    return v0

    :sswitch_27
    const v0, 0xabe4

    return v0

    :sswitch_28
    const/16 v0, 0x1798

    return v0

    :sswitch_29
    const/16 v0, 0x3bb

    return v0

    :sswitch_2a
    const/16 v0, 0x13af

    return v0

    :sswitch_2b
    const/16 v0, 0xdc4

    return v0

    :sswitch_2c
    const v0, 0xa320

    return v0

    :sswitch_2d
    const/16 v0, 0x2d3c

    return v0

    :sswitch_2e
    const/16 v0, 0xba4

    return v0

    :sswitch_2f
    const/16 v0, 0xa1c

    return v0

    :sswitch_30
    const/16 v0, 0x198

    return v0

    :sswitch_31
    return v2

    :sswitch_data_0
    .sparse-switch
        0x3378 -> :sswitch_31
        0x3678 -> :sswitch_31
        0x3778 -> :sswitch_31
        0x3878 -> :sswitch_31
        0x6168 -> :sswitch_30
        0x6170 -> :sswitch_2f
        0x6174 -> :sswitch_2e
        0x6674 -> :sswitch_2d
        0x6969 -> :sswitch_2c
        0x6973 -> :sswitch_2b
        0x6b63 -> :sswitch_2a
        0x6c63 -> :sswitch_29
        0x6d68 -> :sswitch_29
        0x6d6b -> :sswitch_28
        0x6d6d -> :sswitch_27
        0x6e6c -> :sswitch_26
        0x6f62 -> :sswitch_25
        0x6f6c -> :sswitch_24
        0x7263 -> :sswitch_23
        0x726f -> :sswitch_22
        0x736c -> :sswitch_29
        0x7563 -> :sswitch_21
        0x7567 -> :sswitch_20
        0x7664 -> :sswitch_1f
        0x7962 -> :sswitch_1e
        0x796d -> :sswitch_1d
        0x7a64 -> :sswitch_25
        0x7a67 -> :sswitch_1c
        0x316173 -> :sswitch_1b
        0x316865 -> :sswitch_1a
        0x316873 -> :sswitch_19
        0x317262 -> :sswitch_18
        0x326666 -> :sswitch_31
        0x327573 -> :sswitch_17
        0x32766a -> :sswitch_16
        0x616775 -> :sswitch_15
        0x616b6f -> :sswitch_29
        0x636e6d -> :sswitch_14
        0x637973 -> :sswitch_13
        0x657661 -> :sswitch_12
        0x66696c -> :sswitch_11
        0x677562 -> :sswitch_10
        0x6a6572 -> :sswitch_f
        0x6b7462 -> :sswitch_e
        0x6b746f -> :sswitch_d
        0x6b776b -> :sswitch_29
        0x6c7973 -> :sswitch_c
        0x6d6f73 -> :sswitch_b
        0x6e6162 -> :sswitch_a
        0x6e616d -> :sswitch_9
        0x6f6861 -> :sswitch_8
        0x706363 -> :sswitch_7
        0x70656c -> :sswitch_6
        0x706f63 -> :sswitch_5
        0x73696c -> :sswitch_4
        0x746173 -> :sswitch_3
        0x746c62 -> :sswitch_2
        0x75796b -> :sswitch_1
        0x796d67 -> :sswitch_0
    .end sparse-switch
.end method

.method in()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 352
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    return v1

    :sswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x6170 -> :sswitch_0
        0x6173 -> :sswitch_0
        0x6174 -> :sswitch_0
        0x656e -> :sswitch_0
        0x6574 -> :sswitch_0
        0x6862 -> :sswitch_0
        0x6968 -> :sswitch_0
        0x6970 -> :sswitch_0
        0x6973 -> :sswitch_0
        0x6c6d -> :sswitch_0
        0x6e62 -> :sswitch_0
        0x6e6b -> :sswitch_0
        0x7062 -> :sswitch_0
        0x726d -> :sswitch_0
        0x726f -> :sswitch_0
        0x7361 -> :sswitch_0
        0x7567 -> :sswitch_0
        0x7761 -> :sswitch_0
        0x776e -> :sswitch_0
        0x6c7973 -> :sswitch_0
        0x6f6767 -> :sswitch_0
    .end sparse-switch
.end method

.method isCJ()Z
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/LC;->isCJ:Z

    return v0
.end method

.method isCJ1()V
    .locals 2

    .line 1225
    invoke-virtual {p0}, Lkl/ime/oh/LC;->zt()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v0, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v1, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lkl/ime/oh/LC;->isCJ:Z

    return-void
.end method

.method public jfs()Z
    .locals 2

    .line 1188
    invoke-virtual {p0}, Lkl/ime/oh/LC;->zt()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/16 v1, 0x57

    if-eq v0, v1, :cond_0

    .line 1189
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public l(I)Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 132
    aget v0, v0, v1

    if-ne v0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public ls()V
    .locals 9

    const-string v0, ""

    const-string v1, "lc"

    .line 524
    :try_start_0
    sget-object v2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v2, v1, v0}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 525
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v3, v3, Lkl/ime/oh/S;->ed:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 526
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_4

    const/4 v2, 0x1

    .line 527
    invoke-static {v2}, Lkl/ime/oh/Th;->set(I)V

    .line 534
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v3, v3, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 535
    sget-object v5, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v5, v5, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v3, v5

    const/16 v5, 0x687a

    const/16 v6, 0x6e65

    const/4 v7, 0x2

    if-ne v3, v5, :cond_1

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    .line 538
    aput v6, v0, v2

    .line 539
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const v2, 0x595a687a

    const/4 v3, 0x3

    const v5, 0x5950687a

    const/4 v6, 0x5

    if-ne v0, v6, :cond_0

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v8, 0x43

    if-ne v0, v8, :cond_0

    .line 541
    sput v7, Lkl/ime/oh/Zh;->hz:I

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    .line 542
    aput v5, v0, v4

    .line 543
    aput v2, v0, v7

    const/4 v2, 0x7

    const v4, 0x3857687a

    .line 544
    aput v4, v0, v2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    .line 546
    aput v5, v0, v7

    .line 547
    aput v2, v0, v4

    :goto_0
    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const v2, 0x5343687a

    .line 549
    aput v2, v0, v3

    const/4 v2, 0x4

    const v3, 0x4842687a

    .line 550
    aput v3, v0, v2

    const v2, 0x3343687a

    .line 551
    aput v2, v0, v6

    const/4 v2, 0x6

    const v3, 0x5059687a

    .line 552
    aput v3, v0, v2

    goto :goto_1

    :cond_1
    if-ne v3, v6, :cond_2

    .line 554
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v7, :cond_3

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->lc:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x47

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const v2, 0x42476e65

    .line 556
    aput v2, v0, v4

    goto :goto_1

    :cond_2
    if-eq v3, v6, :cond_3

    .line 560
    invoke-static {v3}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object v5

    if-eq v5, v0, :cond_3

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    .line 561
    aput v3, v0, v4

    .line 562
    aput v6, v0, v2

    .line 565
    :cond_3
    :goto_1
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v0}, Lkl/ime/oh/S;->s()V

    .line 566
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-direct {p0}, Lkl/ime/oh/LC;->ts()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lkl/ime/oh/S;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 581
    :cond_4
    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 582
    :goto_2
    array-length v6, v0

    if-ge v1, v6, :cond_8

    .line 583
    aget-char v6, v0, v1

    const/16 v7, 0x2c

    if-eq v6, v7, :cond_5

    const/16 v7, 0x5f

    if-eq v6, v7, :cond_7

    goto :goto_3

    :cond_5
    iget-object v7, p0, Lkl/ime/oh/LC;->ul:[I

    .line 587
    aput v3, v7, v2

    add-int/lit8 v2, v2, 0x1

    .line 589
    array-length v7, v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, v7, :cond_6

    :goto_3
    shl-int/2addr v6, v5

    add-int/2addr v3, v6

    add-int/lit8 v5, v5, 0x8

    goto :goto_4

    :cond_6
    const/4 v3, 0x0

    const/4 v5, 0x0

    :cond_7
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :catchall_0
    :cond_8
    :goto_5
    return-void
.end method

.method m()V
    .locals 4

    .line 630
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-object v1, Lkl/ime/oh/LC;->cat:[Ljava/lang/CharSequence;

    new-instance v2, Lkl/ime/oh/LC$1;

    invoke-direct {v2, p0}, Lkl/ime/oh/LC$1;-><init>(Lkl/ime/oh/LC;)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method m(I)V
    .locals 3

    const/16 v0, 0x8

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    :goto_0
    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    .line 649
    array-length v1, v0

    if-ge p1, v1, :cond_0

    const/4 v1, 0x0

    .line 650
    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 652
    :cond_0
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v0, "lc"

    invoke-direct {p0}, Lkl/ime/oh/LC;->ts()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lkl/ime/oh/S;->s(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 655
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, p0, Lkl/ime/oh/LC;->cats:[[Ljava/lang/CharSequence;

    aget-object v1, v1, p1

    new-instance v2, Lkl/ime/oh/LC$2;

    invoke-direct {v2, p0, p1}, Lkl/ime/oh/LC$2;-><init>(Lkl/ime/oh/LC;I)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method protected m(II)V
    .locals 2

    .line 668
    sget-object v0, Lkl/ime/oh/X;->catid:[[I

    aget-object p1, v0, p1

    aget p1, p1, p2

    const/16 p2, 0x687a

    if-ne p1, p2, :cond_0

    .line 670
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p2, p0, Lkl/ime/oh/LC;->cats:[[Ljava/lang/CharSequence;

    const/16 v0, 0x8

    aget-object p2, p2, v0

    new-instance v0, Lkl/ime/oh/LC$3;

    invoke-direct {v0, p0}, Lkl/ime/oh/LC$3;-><init>(Lkl/ime/oh/LC;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p2, v0}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void

    .line 679
    :cond_0
    invoke-virtual {p0, p1}, Lkl/ime/oh/LC;->snl(I)V

    .line 680
    invoke-direct {p0}, Lkl/ime/oh/LC;->ed()V

    .line 681
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    return-void
.end method

.method public md()I
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 967
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    return v0

    :sswitch_0
    const/16 v0, 0x6e65

    return v0

    :sswitch_1
    const/16 v0, 0x616a

    return v0

    :sswitch_2
    const/16 v0, 0x6f62

    return v0

    :sswitch_3
    const/16 v0, 0x7268

    return v0

    :sswitch_4
    const/16 v0, 0x7263

    return v0

    :sswitch_5
    const v0, 0x726262

    return v0

    :sswitch_6
    const v0, 0x327273

    return v0

    :sswitch_data_0
    .sparse-switch
        0x3173 -> :sswitch_6
        0x6262 -> :sswitch_5
        0x6a6f -> :sswitch_4
        0x7362 -> :sswitch_3
        0x7569 -> :sswitch_4
        0x7a64 -> :sswitch_2
        0x32616a -> :sswitch_1
        0x33616a -> :sswitch_1
        0x6e6961 -> :sswitch_1
        0x757972 -> :sswitch_1
        0x42476e65 -> :sswitch_0
    .end sparse-switch
.end method

.method public me()I
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 994
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    .line 1015
    invoke-virtual {p0}, Lkl/ime/oh/LC;->md()I

    move-result v0

    return v0

    :sswitch_0
    const/16 v0, 0x796d

    return v0

    :sswitch_1
    const v0, 0x636e6d

    return v0

    :sswitch_2
    const/16 v0, 0x7263

    return v0

    :sswitch_3
    const/16 v0, 0x7a67

    return v0

    :sswitch_data_0
    .sparse-switch
        0x6974 -> :sswitch_3
        0x6a6f -> :sswitch_2
        0x6d61 -> :sswitch_3
        0x7569 -> :sswitch_2
        0x617464 -> :sswitch_1
        0x636e6d -> :sswitch_1
        0x687363 -> :sswitch_0
        0x6e6873 -> :sswitch_0
        0x6f6a73 -> :sswitch_1
        0x6f7770 -> :sswitch_0
        0x6f7778 -> :sswitch_1
        0x776e6d -> :sswitch_0
        0x77736b -> :sswitch_0
        0x4e436e6d -> :sswitch_1
    .end sparse-switch
.end method

.method public nbc()Z
    .locals 1

    .line 1280
    invoke-virtual {p0}, Lkl/ime/oh/LC;->as()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lkl/ime/oh/LC;->nsp()Z

    move-result v0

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

.method public nc()Z
    .locals 1

    .line 1566
    invoke-virtual {p0}, Lkl/ime/oh/LC;->isCJ()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v0, v0, Lkl/ime/oh/L;->ls1:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lkl/ime/oh/LC;->ncmd:Z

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

.method ncmd1()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 217
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    .line 239
    invoke-virtual {p0}, Lkl/ime/oh/LC;->ncmd2()Z

    move-result v0

    return v0

    :sswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x326d -> :sswitch_0
        0x616b -> :sswitch_0
        0x6969 -> :sswitch_0
        0x6979 -> :sswitch_0
        0x6a6c -> :sswitch_0
        0x6a6f -> :sswitch_0
        0x6f6b -> :sswitch_0
        0x7069 -> :sswitch_0
        0x7263 -> :sswitch_0
        0x7569 -> :sswitch_0
        0x7769 -> :sswitch_0
        0x316865 -> :sswitch_0
        0x317074 -> :sswitch_0
    .end sparse-switch
.end method

.method ncmd2()Z
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 244
    aget v0, v0, v1

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    .line 301
    invoke-virtual {p0}, Lkl/ime/oh/LC;->bho()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lkl/ime/oh/LC;->in()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lkl/ime/oh/LC;->ar()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v0, v0, Lkl/ime/oh/L;->am1:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :sswitch_0
    return v2

    :cond_0
    :goto_0
    const/4 v1, 0x1

    :cond_1
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x6674 -> :sswitch_0
        0x6874 -> :sswitch_0
        0x6b63 -> :sswitch_0
        0x6d6b -> :sswitch_0
        0x6d6d -> :sswitch_0
        0x6f6c -> :sswitch_0
        0x7563 -> :sswitch_0
        0x7664 -> :sswitch_0
        0x7962 -> :sswitch_0
        0x796d -> :sswitch_0
        0x316873 -> :sswitch_0
        0x317262 -> :sswitch_0
        0x327573 -> :sswitch_0
        0x32766a -> :sswitch_0
        0x616775 -> :sswitch_0
        0x617464 -> :sswitch_0
        0x636e6d -> :sswitch_0
        0x637973 -> :sswitch_0
        0x66696c -> :sswitch_0
        0x677562 -> :sswitch_0
        0x687363 -> :sswitch_0
        0x6a6572 -> :sswitch_0
        0x6b7462 -> :sswitch_0
        0x6d6170 -> :sswitch_0
        0x6d6f73 -> :sswitch_0
        0x6e6162 -> :sswitch_0
        0x6e616d -> :sswitch_0
        0x6e6873 -> :sswitch_0
        0x6e6e68 -> :sswitch_0
        0x6f6861 -> :sswitch_0
        0x6f6a73 -> :sswitch_0
        0x6f7770 -> :sswitch_0
        0x6f7778 -> :sswitch_0
        0x70656c -> :sswitch_0
        0x73696c -> :sswitch_0
        0x746173 -> :sswitch_0
        0x746c62 -> :sswitch_0
        0x756b62 -> :sswitch_0
        0x75796b -> :sswitch_0
        0x776e6d -> :sswitch_0
        0x77736b -> :sswitch_0
        0x796d67 -> :sswitch_0
        0x4e436e6d -> :sswitch_0
        0x67676174 -> :sswitch_0
    .end sparse-switch
.end method

.method public ned1()Z
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 409
    aget v0, v0, v1

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    .line 514
    invoke-virtual {p0}, Lkl/ime/oh/LC;->cyr()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lkl/ime/oh/LC;->in()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lkl/ime/oh/LC;->ar()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 411
    :sswitch_0
    invoke-static {}, Lkl/ime/oh/Old;->g233()Z

    move-result v0

    return v0

    :sswitch_1
    return v2

    :cond_0
    :goto_0
    const/4 v1, 0x1

    :cond_1
    return v1

    :sswitch_data_0
    .sparse-switch
        0x6974 -> :sswitch_1
        0x6979 -> :sswitch_1
        0x6b63 -> :sswitch_1
        0x6c65 -> :sswitch_1
        0x6d61 -> :sswitch_1
        0x6d6b -> :sswitch_1
        0x6d6d -> :sswitch_1
        0x6f6c -> :sswitch_1
        0x6f79 -> :sswitch_1
        0x7664 -> :sswitch_1
        0x7768 -> :sswitch_1
        0x7968 -> :sswitch_1
        0x796d -> :sswitch_1
        0x7a61 -> :sswitch_0
        0x7a67 -> :sswitch_1
        0x32766a -> :sswitch_1
        0x637267 -> :sswitch_1
        0x677063 -> :sswitch_1
        0x687363 -> :sswitch_1
        0x6e6873 -> :sswitch_1
        0x6f7770 -> :sswitch_1
        0x73696c -> :sswitch_1
        0x746e70 -> :sswitch_1
        0x776e6d -> :sswitch_1
        0x77736b -> :sswitch_1
        0x4842687a -> :sswitch_1
    .end sparse-switch
.end method

.method public nm(I)Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    .line 104
    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget p1, v0, p1

    invoke-static {p1}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public nm1(I)Ljava/lang/String;
    .locals 2

    .line 108
    invoke-virtual {p0, p1}, Lkl/ime/oh/LC;->nm(I)Ljava/lang/String;

    move-result-object p1

    .line 109
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v0, v0, Lkl/ime/oh/L;->zt:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5

    .line 110
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0}, Lkl/ime/oh/K;->uc()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p1, Lkl/ime/oh/Zh;->fw:Z

    if-eqz p1, :cond_0

    const-string p1, "(\u534a)"

    goto :goto_0

    :cond_0
    const-string p1, "(\u5168)"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 112
    :cond_1
    sget v0, Lkl/ime/oh/Zh;->hz:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    goto :goto_1

    .line 121
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "(\u65e5)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 118
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "(\u7b80)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 115
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "(\u53f0)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_5
    :goto_1
    return-object p1
.end method

.method public nsp()Z
    .locals 2

    .line 1239
    invoke-virtual {p0}, Lkl/ime/oh/LC;->nsp1()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lkl/ime/oh/LC;->zt()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->em:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lkl/ime/oh/LC;->nsp:Z

    return v0
.end method

.method public nsp1()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1246
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    return v1

    :sswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x616a -> :sswitch_0
        0x6874 -> :sswitch_0
        0x6969 -> :sswitch_0
        0x6a6f -> :sswitch_0
        0x6d6b -> :sswitch_0
        0x6f62 -> :sswitch_0
        0x6f6c -> :sswitch_0
        0x7069 -> :sswitch_0
        0x7263 -> :sswitch_0
        0x7569 -> :sswitch_0
        0x796d -> :sswitch_0
        0x7a64 -> :sswitch_0
        0x316865 -> :sswitch_0
        0x32616a -> :sswitch_0
        0x33616a -> :sswitch_0
        0x687363 -> :sswitch_0
        0x6e6873 -> :sswitch_0
        0x6e6961 -> :sswitch_0
        0x6f7770 -> :sswitch_0
        0x757972 -> :sswitch_0
        0x776e6d -> :sswitch_0
        0x77736b -> :sswitch_0
    .end sparse-switch
.end method

.method public phw()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 204
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    return v1

    :sswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4759687a -> :sswitch_0
        0x5059687a -> :sswitch_0
        0x5343687a -> :sswitch_0
        0x5950687a -> :sswitch_0
        0x5959687a -> :sswitch_0
        0x595a687a -> :sswitch_0
    .end sparse-switch
.end method

.method public pn()Ljava/lang/String;
    .locals 1

    .line 1206
    invoke-virtual {p0}, Lkl/ime/oh/LC;->md()I

    move-result v0

    invoke-virtual {p0, v0}, Lkl/ime/oh/LC;->pn(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public pn(I)Ljava/lang/String;
    .locals 1

    const-string v0, "klye.plugin."

    .line 1198
    invoke-static {v0, p1}, Lkl/ime/oh/LC;->cd(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public s(I)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    .line 147
    aget v0, v0, p1

    invoke-virtual {p0, v0, p1}, Lkl/ime/oh/LC;->s(II)V

    .line 148
    invoke-direct {p0}, Lkl/ime/oh/LC;->ed()V

    return-void
.end method

.method public s(II)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lkl/ime/oh/LC;->ncmd:Z

    if-eqz v0, :cond_1

    .line 161
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->fc()V

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 163
    invoke-static {v0, v2, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p2, p0, Lkl/ime/oh/LC;->ul:[I

    .line 165
    aput p1, p2, v2

    .line 168
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string p2, "lc"

    invoke-direct {p0}, Lkl/ime/oh/LC;->ts()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lkl/ime/oh/S;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {p1}, Lkl/ime/oh/L;->olc()V

    iget-boolean p1, p0, Lkl/ime/oh/LC;->ncmd:Z

    if-eqz p1, :cond_2

    .line 171
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->fc()V

    .line 173
    :cond_2
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1, v2}, Lkl/ime/oh/I;->cf(Z)V

    return-void
.end method

.method public seq()Z
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1605
    aget v0, v0, v1

    const/16 v2, 0x6167

    if-eq v0, v2, :cond_0

    const/16 v2, 0x6467

    if-eq v0, v2, :cond_0

    .line 1611
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v0, v0, Lkl/ime/oh/L;->ls1:Z

    xor-int/lit8 v0, v0, 0x1

    return v0

    :cond_0
    return v1
.end method

.method public snl(I)V
    .locals 1

    .line 623
    invoke-direct {p0, p1}, Lkl/ime/oh/LC;->f(I)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lkl/ime/oh/LC;->s(II)V

    return-void
.end method

.method ts0()Ljava/lang/String;
    .locals 2

    .line 195
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 196
    invoke-virtual {p0}, Lkl/ime/oh/LC;->md()I

    move-result v1

    invoke-static {v0, v1}, Lkl/ime/oh/LC;->ts(Ljava/lang/StringBuilder;I)V

    .line 197
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public udx()Z
    .locals 1

    .line 1213
    sget-object v0, Lkl/ime/oh/Old;->dicU:Lkl/ime/oh/UserDictionary;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lkl/ime/oh/LC;->as()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lkl/ime/oh/M;->hw()Z

    move-result v0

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

.method public voIL()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1290
    aget v0, v0, v1

    const/16 v2, 0x7273

    if-ne v0, v2, :cond_0

    const-string v0, "sr"

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lkl/ime/oh/LC;->ts()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public zhen()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1578
    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    return v1

    :sswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3254687a -> :sswitch_0
        0x3343687a -> :sswitch_0
        0x3857687a -> :sswitch_0
        0x424a687a -> :sswitch_0
        0x4257687a -> :sswitch_0
        0x4842687a -> :sswitch_0
        0x485a687a -> :sswitch_0
        0x4a43687a -> :sswitch_0
    .end sparse-switch
.end method

.method public zt()I
    .locals 1

    .line 1077
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v0, v0, Lkl/ime/oh/L;->zt:I

    return v0
.end method

.method public zt1()I
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    .line 1095
    aget v0, v0, v1

    shr-int/lit8 v0, v0, 0x10

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public ztL()I
    .locals 2

    .line 1070
    invoke-virtual {p0}, Lkl/ime/oh/LC;->zt()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iput v0, p0, Lkl/ime/oh/LC;->ztL:I

    :cond_0
    iget v0, p0, Lkl/ime/oh/LC;->ztL:I

    return v0
.end method
