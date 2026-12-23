.class Lkl/ime/oh/H$KanjiBoard;
.super Ljava/lang/Object;
.source "H.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/H;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "KanjiBoard"
.end annotation


# instance fields
.field private c:[C

.field private final lenJP:B

.field private final lenJa:B

.field private final lenKo:B

.field private final lenPy:B

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mCanvas:Landroid/graphics/Canvas;

.field private final nJP:B

.field private final nJa:B

.field private final nKo:B

.field private final nPy:B

.field private py:[C

.field final synthetic this$0:Lkl/ime/oh/H;

.field private xBM:I


# direct methods
.method public constructor <init>(Lkl/ime/oh/H;III)V
    .locals 2

    iput-object p1, p0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0xc

    iput-byte p1, p0, Lkl/ime/oh/H$KanjiBoard;->lenPy:B

    const/16 p1, 0x8

    iput-byte p1, p0, Lkl/ime/oh/H$KanjiBoard;->nPy:B

    const/4 v0, 0x7

    iput-byte v0, p0, Lkl/ime/oh/H$KanjiBoard;->lenJP:B

    iput-byte v0, p0, Lkl/ime/oh/H$KanjiBoard;->nJP:B

    const/4 v0, 0x4

    iput-byte v0, p0, Lkl/ime/oh/H$KanjiBoard;->lenJa:B

    iput-byte p1, p0, Lkl/ime/oh/H$KanjiBoard;->nJa:B

    const/4 p1, 0x1

    iput-byte p1, p0, Lkl/ime/oh/H$KanjiBoard;->lenKo:B

    iput-byte v0, p0, Lkl/ime/oh/H$KanjiBoard;->nKo:B

    new-array p1, p1, [C

    const/4 v0, 0x0

    const/16 v1, 0x6f22

    aput-char v1, p1, v0

    iput-object p1, p0, Lkl/ime/oh/H$KanjiBoard;->c:[C

    const/16 p1, 0xb6

    new-array p1, p1, [C

    fill-array-data p1, :array_0

    iput-object p1, p0, Lkl/ime/oh/H$KanjiBoard;->py:[C

    .line 106
    invoke-direct {p0, p2, p3}, Lkl/ime/oh/H$KanjiBoard;->CreateCanvas(II)V

    iput p4, p0, Lkl/ime/oh/H$KanjiBoard;->xBM:I

    return-void

    :array_0
    .array-data 2
        0x48s
        0x61s
        0x6es
        0x34s
        0x2cs
        0x310fs
        0x3122s
        0x2cbs
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x68s
        0x6fs
        0x6es
        0x32s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x304bs
        0x3093s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        0x20s
        -0x2aa4s
        0x20s
        0x20s
        0x20s
        0x20s
    .end array-data
.end method

.method private CreateCanvas(II)V
    .locals 3

    .line 225
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 227
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2}, Landroid/graphics/Canvas;-><init>()V

    .line 228
    invoke-virtual {p2, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 229
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->setDensity(I)V

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 231
    invoke-virtual {p2, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    iput-object p1, p0, Lkl/ime/oh/H$KanjiBoard;->mBitmap:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    return-void
.end method

.method private JP(I)I
    .locals 0

    mul-int/lit8 p1, p1, 0x7

    add-int/lit8 p1, p1, 0x60

    return p1
.end method

.method private Ja(I)I
    .locals 0

    mul-int/lit8 p1, p1, 0x4

    add-int/lit16 p1, p1, 0x91

    return p1
.end method

.method private Ko(I)I
    .locals 0

    add-int/lit16 p1, p1, 0xb1

    return p1
.end method

.method private Py(I)I
    .locals 0

    mul-int/lit8 p1, p1, 0xc

    return p1
.end method

.method static synthetic access$1100(Lkl/ime/oh/H$KanjiBoard;)I
    .locals 0

    .line 67
    iget p0, p0, Lkl/ime/oh/H$KanjiBoard;->xBM:I

    return p0
.end method

.method static synthetic access$1900(Lkl/ime/oh/H$KanjiBoard;Landroid/graphics/Canvas;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lkl/ime/oh/H$KanjiBoard;->d(Landroid/graphics/Canvas;)V

    return-void
.end method

.method static synthetic access$2000(Lkl/ime/oh/H$KanjiBoard;)Landroid/graphics/Canvas;
    .locals 0

    .line 67
    iget-object p0, p0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    return-object p0
.end method

.method static synthetic access$2100(Lkl/ime/oh/H$KanjiBoard;CI)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 67
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/H$KanjiBoard;->set(CI)V

    return-void
.end method

.method static synthetic access$2300(Lkl/ime/oh/H$KanjiBoard;)C
    .locals 0

    .line 67
    invoke-direct {p0}, Lkl/ime/oh/H$KanjiBoard;->get()C

    move-result p0

    return p0
.end method

.method private clear()V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->py:[C

    .line 146
    array-length v0, v0

    :goto_0
    add-int/lit8 v1, v0, -0x1

    if-lez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->py:[C

    const/16 v2, 0x20

    .line 148
    aput-char v2, v0, v1

    move v0, v1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private d(Landroid/graphics/Canvas;)V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget v1, p0, Lkl/ime/oh/H$KanjiBoard;->xBM:I

    int-to-float v1, v1

    iget-object v2, p0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 250
    invoke-static {v2}, Lkl/ime/oh/H;->access$700(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private get()C
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->c:[C

    const/4 v1, 0x0

    .line 164
    aget-char v0, v0, v1

    return v0
.end method

.method private getYBiao()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    iget-object v1, p0, Lkl/ime/oh/H$KanjiBoard;->py:[C

    .line 265
    invoke-direct {p0}, Lkl/ime/oh/H$KanjiBoard;->get()C

    move-result v2

    invoke-static {v0, v1, v2}, Lkl/ime/oh/H;->access$800(Lkl/ime/oh/H;[CC)V

    return-void
.end method

.method private set(CI)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->c:[C

    const/4 v1, 0x0

    .line 153
    aget-char v2, v0, v1

    if-ne v2, p1, :cond_0

    return-void

    .line 155
    :cond_0
    aput-char p1, v0, v1

    .line 156
    invoke-direct {p0}, Lkl/ime/oh/H$KanjiBoard;->clear()V

    .line 158
    invoke-direct {p0}, Lkl/ime/oh/H$KanjiBoard;->getYBiao()V

    iget-object p1, p0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 160
    iget-object v0, p1, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    invoke-static {v0}, Lkl/ime/oh/H$Candy;->access$000(Lkl/ime/oh/H$Candy;)[C

    move-result-object v0

    int-to-char p2, p2

    invoke-direct {p0}, Lkl/ime/oh/H$KanjiBoard;->get()C

    move-result v1

    invoke-static {p1, v0, p2, v1}, Lkl/ime/oh/H;->access$100(Lkl/ime/oh/H;[CCC)V

    return-void
.end method


# virtual methods
.method H()I
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    .line 118
    invoke-virtual {v0}, Landroid/graphics/Canvas;->getHeight()I

    move-result v0

    return v0
.end method

.method W()I
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    .line 122
    invoke-virtual {v0}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    return v0
.end method

.method X(F)F
    .locals 3

    .line 271
    invoke-virtual {p0}, Lkl/ime/oh/H$KanjiBoard;->W()I

    move-result v0

    iget v1, p0, Lkl/ime/oh/H$KanjiBoard;->xBM:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    int-to-float v0, v0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    move p1, v0

    :cond_1
    :goto_0
    return p1
.end method

.method Y(F)F
    .locals 3

    .line 277
    invoke-virtual {p0}, Lkl/ime/oh/H$KanjiBoard;->H()I

    move-result v0

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    int-to-float v0, v0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    move p1, v0

    :cond_1
    :goto_0
    return p1
.end method

.method public clearStrokes()V
    .locals 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    const/4 v2, 0x0

    .line 168
    invoke-static {v1, v2}, Lkl/ime/oh/H;->access$202(Lkl/ime/oh/H;I)I

    iget-object v1, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    if-eqz v1, :cond_4

    .line 170
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    iget-object v3, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    .line 171
    invoke-virtual {v3}, Landroid/graphics/Canvas;->getWidth()I

    move-result v10

    .line 172
    div-int/lit8 v11, v10, 0x32

    iget-object v3, v0, Lkl/ime/oh/H$KanjiBoard;->mBitmap:Landroid/graphics/Bitmap;

    .line 175
    invoke-virtual {v3, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 176
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v2, v4}, Lkl/ime/oh/K;->ss(ILandroid/graphics/Paint;)V

    .line 177
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v4, Lkl/ime/oh/V;->co:[I

    const/4 v12, 0x1

    aget v4, v4, v12

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 178
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v4, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    const/4 v6, 0x0

    sub-int v7, v10, v11

    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v9, v5, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    move v5, v11

    move v8, v1

    invoke-virtual/range {v3 .. v9}, Lkl/ime/oh/K;->drr(Landroid/graphics/Canvas;IIIILandroid/graphics/Paint;)V

    shl-int/lit8 v3, v11, 0x1

    iget-object v4, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 180
    invoke-static {v4}, Lkl/ime/oh/H;->access$300(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v4

    sget-object v5, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v5, v5, Lkl/ime/oh/V;->co:[I

    const/4 v6, 0x2

    aget v5, v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 181
    invoke-static {v4}, Lkl/ime/oh/H;->access$300(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v4

    const/16 v5, 0x33

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v11, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    .line 185
    div-int/lit8 v4, v10, 0x2

    int-to-float v4, v4

    int-to-float v7, v3

    sub-int v8, v1, v3

    int-to-float v15, v8

    iget-object v9, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    invoke-static {v9}, Lkl/ime/oh/H;->access$300(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v16

    move v12, v4

    move v13, v7

    move v14, v4

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v12, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    .line 186
    div-int/lit8 v9, v1, 0x2

    int-to-float v9, v9

    sub-int/2addr v10, v3

    int-to-float v10, v10

    iget-object v11, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    invoke-static {v11}, Lkl/ime/oh/H;->access$300(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v17

    move v14, v9

    move v15, v10

    move/from16 v16, v9

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v9, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 187
    invoke-static {v9}, Lkl/ime/oh/H;->access$300(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v9

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 188
    sget-object v9, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    sget-object v11, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v11, v11, Lkl/ime/oh/V;->co:[I

    aget v11, v11, v6

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 189
    sget-object v9, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    const/16 v11, 0x77

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v9, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 190
    invoke-static {v9}, Lkl/ime/oh/H;->access$400(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v9

    sget-object v11, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v11, v11, Lkl/ime/oh/V;->co:[I

    aget v6, v11, v6

    invoke-virtual {v9, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v6, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 191
    invoke-static {v6}, Lkl/ime/oh/H;->access$400(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v12, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    iget-object v13, v0, Lkl/ime/oh/H$KanjiBoard;->c:[C

    const/4 v14, 0x0

    const/4 v15, 0x1

    int-to-float v1, v1

    iget-object v5, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 193
    invoke-static {v5}, Lkl/ime/oh/H;->access$500(Lkl/ime/oh/H;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v1, v5

    iget-object v5, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    invoke-static {v5}, Lkl/ime/oh/H;->access$500(Lkl/ime/oh/H;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->descent:F

    sub-float/2addr v1, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float v17, v1, v5

    iget-object v1, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    invoke-static {v1}, Lkl/ime/oh/H;->access$400(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v18

    move/from16 v16, v4

    .line 192
    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    .line 194
    sget-object v1, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v1, 0x0

    :goto_0
    const/16 v4, 0x8

    if-ge v1, v4, :cond_0

    iget-object v12, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    iget-object v13, v0, Lkl/ime/oh/H$KanjiBoard;->py:[C

    .line 198
    invoke-direct {v0, v1}, Lkl/ime/oh/H$KanjiBoard;->Py(I)I

    move-result v14

    const/16 v15, 0xb

    sget v4, Lkl/ime/oh/H;->fhch:I

    add-int/lit8 v1, v1, 0x1

    mul-int v4, v4, v1

    add-int/2addr v4, v3

    int-to-float v4, v4

    iget-object v5, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 199
    invoke-static {v5}, Lkl/ime/oh/H;->access$600(Lkl/ime/oh/H;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->ascent:F

    add-float/2addr v4, v5

    iget-object v5, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    invoke-static {v5}, Lkl/ime/oh/H;->access$600(Lkl/ime/oh/H;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float v17, v4, v5

    sget-object v18, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    move/from16 v16, v7

    .line 198
    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_1
    const/4 v5, 0x4

    if-ge v1, v5, :cond_1

    iget-object v12, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    iget-object v13, v0, Lkl/ime/oh/H$KanjiBoard;->py:[C

    .line 206
    invoke-direct {v0, v1}, Lkl/ime/oh/H$KanjiBoard;->Ko(I)I

    move-result v14

    const/4 v15, 0x1

    sget v5, Lkl/ime/oh/H;->fhch:I

    mul-int v5, v5, v1

    sub-int v5, v8, v5

    int-to-float v5, v5

    sget-object v18, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    move/from16 v16, v7

    move/from16 v17, v5

    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 207
    :cond_1
    sget-object v1, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v1, 0x0

    :goto_2
    const/4 v5, 0x7

    if-ge v1, v5, :cond_2

    iget-object v13, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    iget-object v14, v0, Lkl/ime/oh/H$KanjiBoard;->py:[C

    .line 211
    invoke-direct {v0, v1}, Lkl/ime/oh/H$KanjiBoard;->JP(I)I

    move-result v15

    const/16 v16, 0x7

    sget v5, Lkl/ime/oh/H;->fhch:I

    add-int/lit8 v1, v1, 0x1

    mul-int v5, v5, v1

    add-int/2addr v5, v3

    int-to-float v5, v5

    iget-object v6, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 212
    invoke-static {v6}, Lkl/ime/oh/H;->access$600(Lkl/ime/oh/H;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Paint$FontMetrics;->ascent:F

    add-float/2addr v5, v6

    iget-object v6, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    invoke-static {v6}, Lkl/ime/oh/H;->access$600(Lkl/ime/oh/H;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float v18, v5, v6

    sget-object v19, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    move/from16 v17, v10

    .line 211
    invoke-virtual/range {v13 .. v19}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_2
    :goto_3
    if-ge v2, v4, :cond_3

    iget-object v13, v0, Lkl/ime/oh/H$KanjiBoard;->mCanvas:Landroid/graphics/Canvas;

    iget-object v14, v0, Lkl/ime/oh/H$KanjiBoard;->py:[C

    .line 215
    invoke-direct {v0, v2}, Lkl/ime/oh/H$KanjiBoard;->Ja(I)I

    move-result v15

    const/16 v16, 0x4

    sget v1, Lkl/ime/oh/H;->fhch:I

    mul-int v1, v1, v2

    sub-int v1, v8, v1

    int-to-float v1, v1

    sget-object v19, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    move/from16 v17, v10

    move/from16 v18, v1

    invoke-virtual/range {v13 .. v19}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 217
    :cond_3
    sget-object v1, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, v0, Lkl/ime/oh/H$KanjiBoard;->this$0:Lkl/ime/oh/H;

    .line 218
    invoke-virtual {v1}, Lkl/ime/oh/H;->invalidate()V

    :cond_4
    return-void
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 243
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    iget-object v0, p0, Lkl/ime/oh/H$KanjiBoard;->mBitmap:Landroid/graphics/Bitmap;

    .line 244
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method
