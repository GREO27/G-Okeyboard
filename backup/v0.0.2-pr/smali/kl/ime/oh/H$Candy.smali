.class Lkl/ime/oh/H$Candy;
.super Ljava/lang/Object;
.source "H.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/H;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Candy"
.end annotation


# instance fields
.field b:I

.field cH:I

.field cW:I

.field h:I

.field private list:[C

.field nCol:I

.field nRow:I

.field pad:I

.field pg:I

.field r:I

.field final synthetic this$0:Lkl/ime/oh/H;


# direct methods
.method private constructor <init>(Lkl/ime/oh/H;)V
    .locals 1

    iput-object p1, p0, Lkl/ime/oh/H$Candy;->this$0:Lkl/ime/oh/H;

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0xc8

    new-array p1, p1, [C

    fill-array-data p1, :array_0

    iput-object p1, p0, Lkl/ime/oh/H$Candy;->list:[C

    const/4 p1, 0x4

    iput p1, p0, Lkl/ime/oh/H$Candy;->nRow:I

    const/4 p1, 0x0

    iput p1, p0, Lkl/ime/oh/H$Candy;->pg:I

    const/4 v0, 0x2

    iput v0, p0, Lkl/ime/oh/H$Candy;->b:I

    iput p1, p0, Lkl/ime/oh/H$Candy;->pad:I

    return-void

    :array_0
    .array-data 2
        0x624bs
        0x5bebs
        -0x70c8s
        0x5165s
        0x25c6s
        0x624bs
        0x66f8s
        0x304ds
        0x5165s
        0x529bs
        -0x2abcs
        -0x51d0s
        -0x387bs
        -0x47dbs
        0x25c6s
        0x624bs
        0x5199s
        -0x706ds
        0x5165s
        0x25c6s
        0x6e2cs
        -0x759as
        0x7248s
        0x25c6s
        0x25c6s
        0x30d9s
        0x30fcs
        0x30bfs
        0x7248s
        0x25c6s
        -0x4360s
        -0x2f40s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x6f22s
        0x66f8s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x6f22s
        0x66f8s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x6f22s
        0x66f8s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x6f22s
        0x66f8s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x624bs
        0x5bebs
        -0x70c8s
        0x5165s
        0x25c6s
        0x624bs
        0x66f8s
        0x304ds
        0x5165s
        0x529bs
        -0x2abcs
        -0x51d0s
        -0x387bs
        -0x47dbs
        0x25c6s
        0x624bs
        0x5199s
        -0x706ds
        0x5165s
        0x25c6s
        0x6e2cs
        -0x759as
        0x7248s
        0x25c6s
        0x25c6s
        0x30d9s
        0x30fcs
        0x30bfs
        0x7248s
        0x25c6s
        -0x4360s
        -0x2f40s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x6f22s
        0x66f8s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x6f22s
        0x66f8s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x6f22s
        0x66f8s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x6f22s
        0x66f8s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
        0x25c6s
    .end array-data
.end method

.method synthetic constructor <init>(Lkl/ime/oh/H;Lkl/ime/oh/H$1;)V
    .locals 0

    .line 291
    invoke-direct {p0, p1}, Lkl/ime/oh/H$Candy;-><init>(Lkl/ime/oh/H;)V

    return-void
.end method

.method static synthetic access$000(Lkl/ime/oh/H$Candy;)[C
    .locals 0

    .line 291
    iget-object p0, p0, Lkl/ime/oh/H$Candy;->list:[C

    return-object p0
.end method

.method static synthetic access$1700(Lkl/ime/oh/H$Candy;I)V
    .locals 0

    .line 291
    invoke-direct {p0, p1}, Lkl/ime/oh/H$Candy;->pgDown(I)V

    return-void
.end method

.method static synthetic access$1800(Lkl/ime/oh/H$Candy;Landroid/graphics/Canvas;)V
    .locals 0

    .line 291
    invoke-direct {p0, p1}, Lkl/ime/oh/H$Candy;->d(Landroid/graphics/Canvas;)V

    return-void
.end method

.method static synthetic access$2200(Lkl/ime/oh/H$Candy;II)C
    .locals 0

    .line 291
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/H$Candy;->get(II)C

    move-result p0

    return p0
.end method

.method private d(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v1, p0

    iget v0, v1, Lkl/ime/oh/H$Candy;->nCol:I

    const/4 v2, 0x4

    if-ge v0, v2, :cond_0

    const/16 v0, 0xc

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    :try_start_0
    iget v4, v1, Lkl/ime/oh/H$Candy;->nRow:I

    mul-int/lit8 v4, v4, 0x2

    if-ge v3, v4, :cond_4

    const/4 v4, 0x0

    :goto_2
    iget v5, v1, Lkl/ime/oh/H$Candy;->nCol:I

    if-ge v4, v5, :cond_3

    iget v6, v1, Lkl/ime/oh/H$Candy;->nRow:I

    mul-int v6, v6, v4

    add-int/2addr v6, v3

    add-int/lit8 v5, v5, -0x1

    sub-int/2addr v5, v4

    iget v7, v1, Lkl/ime/oh/H$Candy;->cW:I

    mul-int v5, v5, v7

    iget v7, v1, Lkl/ime/oh/H$Candy;->cH:I

    mul-int v7, v7, v3

    iget v8, v1, Lkl/ime/oh/H$Candy;->r:I

    .line 368
    div-int/lit8 v8, v8, 0x2

    add-int/2addr v7, v8

    iget v8, v1, Lkl/ime/oh/H$Candy;->pad:I

    add-int/2addr v7, v8

    iget-object v8, v1, Lkl/ime/oh/H$Candy;->this$0:Lkl/ime/oh/H;

    invoke-static {v8}, Lkl/ime/oh/H;->access$900(Lkl/ime/oh/H;)I

    move-result v8

    sub-int/2addr v7, v8

    add-int v8, v3, v4

    mul-int v8, v8, v0

    rsub-int v8, v8, 0xef

    const/4 v9, 0x3

    if-ge v8, v9, :cond_1

    const/4 v8, 0x3

    :cond_1
    iget-object v9, v1, Lkl/ime/oh/H$Candy;->this$0:Lkl/ime/oh/H;

    .line 372
    invoke-static {v9}, Lkl/ime/oh/H;->access$300(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v9

    sget-object v10, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v10, :cond_2

    iget-object v10, v10, Lkl/ime/oh/V;->co:[I

    if-eqz v10, :cond_2

    array-length v11, v10

    const/4 v12, 0x1

    if-le v11, v12, :cond_2

    aget v10, v10, v12

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    :cond_2
    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v8, v1, Lkl/ime/oh/H$Candy;->nCol:I

    iget v9, v1, Lkl/ime/oh/H$Candy;->nRow:I

    mul-int v8, v8, v9

    iget v9, v1, Lkl/ime/oh/H$Candy;->pg:I

    mul-int v8, v8, v9

    add-int v11, v6, v8

    .line 378
    sget-object v12, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v6, v1, Lkl/ime/oh/H$Candy;->b:I

    add-int v14, v5, v6

    add-int v15, v7, v6

    iget v8, v1, Lkl/ime/oh/H$Candy;->cW:I

    add-int/2addr v8, v5

    sub-int v16, v8, v6

    iget v8, v1, Lkl/ime/oh/H$Candy;->cH:I

    add-int/2addr v8, v7

    sub-int v17, v8, v6

    iget-object v6, v1, Lkl/ime/oh/H$Candy;->this$0:Lkl/ime/oh/H;

    invoke-static {v6}, Lkl/ime/oh/H;->access$300(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v18

    move-object/from16 v13, p1

    invoke-virtual/range {v12 .. v18}, Lkl/ime/oh/K;->drr(Landroid/graphics/Canvas;IIIILandroid/graphics/Paint;)V

    .line 382
    sget-object v6, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    iget-object v8, v1, Lkl/ime/oh/H$Candy;->list:[C

    aget-char v8, v8, v11

    invoke-static {v8}, Lkl/ime/oh/H;->access$1200(C)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v10, v1, Lkl/ime/oh/H$Candy;->list:[C

    const/4 v12, 0x1

    iget v6, v1, Lkl/ime/oh/H$Candy;->cW:I

    .line 383
    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    int-to-float v13, v5

    sget v5, Lkl/ime/oh/H;->fhch:I

    iget v6, v1, Lkl/ime/oh/H$Candy;->cH:I

    add-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v7, v5

    int-to-float v14, v7

    sget-object v15, Lkl/ime/oh/H;->p2:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :catch_0
    move-exception v0

    .line 388
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    iget-object v0, v1, Lkl/ime/oh/H$Candy;->this$0:Lkl/ime/oh/H;

    .line 390
    invoke-static {v0}, Lkl/ime/oh/H;->access$300(Lkl/ime/oh/H;)Landroid/graphics/Paint;

    move-result-object v0

    const/16 v2, 0x28

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method private get(II)C
    .locals 0

    .line 404
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/H$Candy;->pt2i(II)I

    move-result p1

    if-ltz p1, :cond_0

    iget-object p2, p0, Lkl/ime/oh/H$Candy;->list:[C

    .line 405
    array-length p2, p2

    if-le p1, p2, :cond_1

    :cond_0
    const/4 p1, 0x0

    :cond_1
    iget-object p2, p0, Lkl/ime/oh/H$Candy;->list:[C

    .line 408
    aget-char p1, p2, p1

    return p1
.end method

.method private pgDown(I)V
    .locals 3

    iget v0, p0, Lkl/ime/oh/H$Candy;->pg:I

    add-int/2addr v0, p1

    iput v0, p0, Lkl/ime/oh/H$Candy;->pg:I

    const/4 p1, 0x0

    if-gez v0, :cond_0

    iput p1, p0, Lkl/ime/oh/H$Candy;->pg:I

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/H$Candy;->list:[C

    iget v1, p0, Lkl/ime/oh/H$Candy;->nCol:I

    iget v2, p0, Lkl/ime/oh/H$Candy;->nRow:I

    mul-int v1, v1, v2

    iget v2, p0, Lkl/ime/oh/H$Candy;->pg:I

    mul-int v1, v1, v2

    .line 328
    aget-char v0, v0, v1

    const/16 v1, 0x25c6

    if-ne v1, v0, :cond_1

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lkl/ime/oh/H$Candy;->pg:I

    :cond_1
    iget v0, p0, Lkl/ime/oh/H$Candy;->pg:I

    if-gez v0, :cond_2

    iput p1, p0, Lkl/ime/oh/H$Candy;->pg:I

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/H$Candy;->this$0:Lkl/ime/oh/H;

    .line 333
    invoke-static {v0, p1}, Lkl/ime/oh/H;->access$902(Lkl/ime/oh/H;I)I

    iget-object p1, p0, Lkl/ime/oh/H$Candy;->this$0:Lkl/ime/oh/H;

    .line 334
    invoke-virtual {p1}, Lkl/ime/oh/H;->invalidate()V

    return-void
.end method

.method private pt2i(II)I
    .locals 3

    iget v0, p0, Lkl/ime/oh/H$Candy;->nCol:I

    iget v1, p0, Lkl/ime/oh/H$Candy;->nRow:I

    mul-int v1, v1, v0

    iget v2, p0, Lkl/ime/oh/H$Candy;->pg:I

    mul-int v1, v1, v2

    iget v2, p0, Lkl/ime/oh/H$Candy;->cW:I

    .line 398
    invoke-direct {p0, p1, v2}, Lkl/ime/oh/H$Candy;->x2i(II)I

    move-result p1

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    iget p1, p0, Lkl/ime/oh/H$Candy;->nRow:I

    mul-int v0, v0, p1

    add-int/2addr v1, v0

    iget p1, p0, Lkl/ime/oh/H$Candy;->cH:I

    .line 399
    invoke-direct {p0, p2, p1}, Lkl/ime/oh/H$Candy;->x2i(II)I

    move-result p1

    add-int/2addr v1, p1

    return v1
.end method

.method private x2i(II)I
    .locals 1

    iget v0, p0, Lkl/ime/oh/H$Candy;->pad:I

    sub-int/2addr p1, v0

    .line 394
    div-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method protected onSizeChanged(IIII)V
    .locals 0

    iput p2, p0, Lkl/ime/oh/H$Candy;->h:I

    iget p1, p0, Lkl/ime/oh/H$Candy;->nRow:I

    .line 339
    div-int p3, p2, p1

    iput p3, p0, Lkl/ime/oh/H$Candy;->cH:I

    mul-int/lit8 p3, p3, 0x5

    .line 340
    div-int/lit8 p3, p3, 0x6

    iput p3, p0, Lkl/ime/oh/H$Candy;->cW:I

    .line 342
    rem-int/2addr p2, p1

    iput p2, p0, Lkl/ime/oh/H$Candy;->r:I

    if-nez p3, :cond_0

    const/4 p1, 0x1

    iput p1, p0, Lkl/ime/oh/H$Candy;->cW:I

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/H$Candy;->this$0:Lkl/ime/oh/H;

    .line 345
    invoke-static {p1}, Lkl/ime/oh/H;->access$1000(Lkl/ime/oh/H;)[Lkl/ime/oh/H$KanjiBoard;

    move-result-object p1

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-static {p1}, Lkl/ime/oh/H$KanjiBoard;->access$1100(Lkl/ime/oh/H$KanjiBoard;)I

    move-result p1

    iget p3, p0, Lkl/ime/oh/H$Candy;->cW:I

    div-int/2addr p1, p3

    iput p1, p0, Lkl/ime/oh/H$Candy;->nCol:I

    const/4 p3, 0x2

    if-ge p1, p3, :cond_1

    iput p3, p0, Lkl/ime/oh/H$Candy;->nCol:I

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/H$Candy;->this$0:Lkl/ime/oh/H;

    .line 350
    invoke-static {p1}, Lkl/ime/oh/H;->access$1000(Lkl/ime/oh/H;)[Lkl/ime/oh/H$KanjiBoard;

    move-result-object p1

    aget-object p1, p1, p2

    invoke-static {p1}, Lkl/ime/oh/H$KanjiBoard;->access$1100(Lkl/ime/oh/H$KanjiBoard;)I

    move-result p1

    iget p2, p0, Lkl/ime/oh/H$Candy;->nCol:I

    div-int/2addr p1, p2

    iput p1, p0, Lkl/ime/oh/H$Candy;->cW:I

    const/16 p1, 0xa

    if-le p2, p1, :cond_2

    iput p1, p0, Lkl/ime/oh/H$Candy;->nCol:I

    :cond_2
    return-void
.end method

.method public xa()[Ljava/lang/String;
    .locals 6

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lkl/ime/oh/H$Candy;->list:[C

    .line 414
    array-length v4, v3

    if-ge v2, v4, :cond_1

    aget-char v3, v3, v2

    const/16 v4, 0x25c6

    if-eq v3, v4, :cond_1

    .line 415
    invoke-static {v3}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lkl/ime/oh/H$Candy;->list:[C

    .line 416
    aget-char v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 419
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2

    .line 420
    new-array v3, v2, [Ljava/lang/String;

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-ge v1, v2, :cond_3

    add-int/lit8 v4, v1, 0x1

    .line 422
    invoke-virtual {v0, v1, v4}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v1

    move v1, v4

    goto :goto_1

    :cond_3
    return-object v3
.end method
