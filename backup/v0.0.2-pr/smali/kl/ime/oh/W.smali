.class public Lkl/ime/oh/W;
.super Ljava/lang/Object;
.source "W.java"


# static fields
.field static final M1:I = 0x58

.field private static final N:I = 0x420

.field private static final NS:I = 0x10000

.field static final am:I = 0xc

.field private static final h:I


# instance fields
.field au:Z

.field buf:[I

.field private buf1:[I

.field buf2:[I

.field private cc:I

.field private cc1:I

.field dc:[C

.field gac:Ljava/lang/String;

.field private gac1:Ljava/lang/String;

.field i:I

.field private i1:I

.field j:I

.field private j1:I

.field public ml:B

.field nc:Z

.field ns:I

.field t9:B


# direct methods
.method constructor <init>()V
    .locals 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x438

    new-array v0, v0, [I

    iput-object v0, p0, Lkl/ime/oh/W;->buf:[I

    const/16 v0, 0x59

    new-array v0, v0, [C

    iput-object v0, p0, Lkl/ime/oh/W;->dc:[C

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/W;->cc:I

    const/4 v1, 0x0

    iput-object v1, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    const/4 v1, -0x1

    iput v1, p0, Lkl/ime/oh/W;->i1:I

    const/16 v1, 0xd

    new-array v1, v1, [I

    iput-object v1, p0, Lkl/ime/oh/W;->buf1:[I

    iput-byte v0, p0, Lkl/ime/oh/W;->t9:B

    .line 84
    invoke-virtual {p0}, Lkl/ime/oh/W;->rs()V

    return-void
.end method

.method private ie()Z
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    const/4 v1, 0x0

    .line 205
    aget v0, v0, v1

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private nf()Z
    .locals 2

    iget v0, p0, Lkl/ime/oh/W;->i:I

    const/16 v1, 0x58

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private ts()Ljava/lang/String;
    .locals 6

    const-string v0, "W:"

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, p0, Lkl/ime/oh/W;->i:I

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0xc

    if-ge v3, v4, :cond_0

    .line 348
    invoke-virtual {p0, v2, v3}, Lkl/ime/oh/W;->c(II)C

    move-result v4

    if-eqz v4, :cond_0

    .line 349
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-char v0, v4

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 352
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " | "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public ac(I)V
    .locals 6

    :try_start_0
    iget v0, p0, Lkl/ime/oh/W;->j:I

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0xc

    if-ge v1, v2, :cond_4

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const v0, 0xf000

    if-le p1, v0, :cond_2

    return-void

    :cond_0
    iget v0, p0, Lkl/ime/oh/W;->i:I

    iget-object v3, p0, Lkl/ime/oh/W;->dc:[C

    .line 280
    array-length v4, v3

    if-ge v0, v4, :cond_2

    int-to-char v4, p1

    .line 281
    aput-char v4, v3, v0

    const/16 v0, 0x40

    if-ne p1, v0, :cond_1

    iput-boolean v1, p0, Lkl/ime/oh/W;->nc:Z

    goto :goto_0

    .line 285
    :cond_1
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(I)I

    move-result v0

    if-eq v0, p1, :cond_2

    iget v0, p0, Lkl/ime/oh/W;->cc:I

    add-int/2addr v0, v1

    iput v0, p0, Lkl/ime/oh/W;->cc:I

    iget v0, p0, Lkl/ime/oh/W;->i:I

    if-nez v0, :cond_2

    .line 292
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v0, v0, Lkl/ime/oh/K;->au:Z

    if-eqz v0, :cond_2

    iput-boolean v1, p0, Lkl/ime/oh/W;->au:Z

    .line 296
    :cond_2
    :goto_0
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-boolean v0, v0, Lkl/ime/oh/LC;->isCJ:Z

    if-eqz v0, :cond_3

    .line 297
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(I)I

    move-result p1

    :cond_3
    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    iget v3, p0, Lkl/ime/oh/W;->i:I

    mul-int/lit8 v4, v3, 0xc

    iget v5, p0, Lkl/ime/oh/W;->j:I

    add-int/2addr v4, v5

    .line 299
    aput p1, v0, v4

    add-int/2addr v5, v1

    iput v5, p0, Lkl/ime/oh/W;->j:I

    mul-int/lit8 v3, v3, 0xc

    add-int/2addr v3, v5

    const/4 p1, -0x1

    .line 301
    aput p1, v0, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 306
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public ac()Z
    .locals 2

    iget v0, p0, Lkl/ime/oh/W;->cc:I

    iget v1, p0, Lkl/ime/oh/W;->i:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public ap(Ljava/lang/CharSequence;II)V
    .locals 4

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    :goto_0
    if-ge p2, p3, :cond_0

    iget v0, p0, Lkl/ime/oh/W;->i:I

    iget-object v1, p0, Lkl/ime/oh/W;->dc:[C

    .line 849
    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 850
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    aput-char v2, v1, v0

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    iget v1, p0, Lkl/ime/oh/W;->i:I

    mul-int/lit8 v2, v1, 0xc

    iget-object v3, p0, Lkl/ime/oh/W;->dc:[C

    .line 851
    aget-char v3, v3, v1

    aput v3, v0, v2

    mul-int/lit8 v2, v1, 0xc

    add-int/lit8 v2, v2, 0x1

    const/4 v3, -0x1

    .line 852
    aput v3, v0, v2

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lkl/ime/oh/W;->i:I

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method bak()V
    .locals 4

    .line 113
    invoke-virtual {p0}, Lkl/ime/oh/W;->ns()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lkl/ime/oh/W;->cc:I

    iput v0, p0, Lkl/ime/oh/W;->cc1:I

    iget v0, p0, Lkl/ime/oh/W;->i:I

    iput v0, p0, Lkl/ime/oh/W;->i1:I

    iget v0, p0, Lkl/ime/oh/W;->j:I

    iput v0, p0, Lkl/ime/oh/W;->j1:I

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    iget-object v1, p0, Lkl/ime/oh/W;->buf1:[I

    const/16 v2, 0xd

    const/4 v3, 0x0

    .line 118
    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    invoke-virtual {p0}, Lkl/ime/oh/W;->gac()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/W;->gac1:Ljava/lang/String;

    goto :goto_0

    .line 122
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/W;->fg()V

    :goto_0
    return-void
.end method

.method bak2()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    iput-object v0, p0, Lkl/ime/oh/W;->gac1:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/oh/W;->i1:I

    return-void
.end method

.method public bh()V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lkl/ime/oh/W;->dc:[C

    .line 1028
    array-length v2, v1

    if-ge v0, v2, :cond_5

    .line 1029
    aget-char v1, v1, v0

    const/16 v2, 0x30ce

    if-eq v1, v2, :cond_4

    const/16 v2, 0x30fd

    if-eq v1, v2, :cond_3

    const/16 v2, 0x4e00

    if-eq v1, v2, :cond_2

    const/16 v2, 0x4e28

    if-eq v1, v2, :cond_1

    const/16 v2, 0x4e59

    if-eq v1, v2, :cond_0

    goto :goto_1

    :cond_0
    const/16 v1, 0x35

    goto :goto_1

    :cond_1
    const/16 v1, 0x32

    goto :goto_1

    :cond_2
    const/16 v1, 0x31

    goto :goto_1

    :cond_3
    const/16 v1, 0x34

    goto :goto_1

    :cond_4
    const/16 v1, 0x33

    :goto_1
    iget-object v2, p0, Lkl/ime/oh/W;->buf:[I

    mul-int/lit8 v3, v0, 0xc

    .line 1050
    aput v1, v2, v3

    add-int/lit8 v3, v3, 0x1

    const/4 v1, -0x1

    .line 1051
    aput v1, v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public buf()[I
    .locals 8

    .line 819
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v0, v0, Lkl/ime/oh/L;->ned:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lkl/ime/oh/W;->buf2:[I

    if-nez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    .line 821
    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lkl/ime/oh/W;->buf2:[I

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lkl/ime/oh/W;->i:I

    if-ge v1, v2, :cond_2

    mul-int/lit8 v2, v1, 0xc

    const/4 v3, 0x0

    :goto_1
    :try_start_0
    iget-object v4, p0, Lkl/ime/oh/W;->buf:[I

    add-int v5, v2, v3

    .line 827
    aget v4, v4, v5

    const/4 v6, -0x1

    if-eq v4, v6, :cond_1

    iget-object v6, p0, Lkl/ime/oh/W;->buf2:[I

    .line 828
    sget-object v7, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v7, v7, Lkl/ime/oh/LC;->ul:[I

    aget v7, v7, v0

    invoke-static {v4, v7}, Lkl/ime/oh/HKM;->encode(II)I

    move-result v4

    aput v4, v6, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lkl/ime/oh/W;->buf2:[I

    .line 831
    aput v6, v2, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/W;->buf2:[I

    return-object v0

    :cond_3
    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    return-object v0
.end method

.method c(II)C
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    mul-int/lit8 p1, p1, 0xc

    add-int/2addr p1, p2

    .line 361
    aget p1, v0, p1

    int-to-char p1, p1

    return p1
.end method

.method c1()C
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    const/4 v1, 0x0

    .line 409
    aget-char v0, v0, v1

    return v0
.end method

.method public cc()V
    .locals 4

    iget v0, p0, Lkl/ime/oh/W;->i:I

    iget-object v1, p0, Lkl/ime/oh/W;->dc:[C

    .line 419
    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 420
    aget-char v0, v1, v0

    invoke-static {v0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lkl/ime/oh/W;->cc:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lkl/ime/oh/W;->cc:I

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    iget v1, p0, Lkl/ime/oh/W;->i:I

    const/4 v2, 0x0

    .line 424
    aput-char v2, v0, v1

    iput v2, p0, Lkl/ime/oh/W;->j:I

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    mul-int/lit8 v2, v1, 0xc

    mul-int/lit8 v1, v1, 0xc

    add-int/lit8 v1, v1, 0x1

    const/4 v3, -0x1

    .line 426
    aput v3, v0, v1

    aput v3, v0, v2

    :cond_1
    return-void
.end method

.method public cs()V
    .locals 5

    iget v0, p0, Lkl/ime/oh/W;->i:I

    const/4 v1, 0x0

    if-lez v0, :cond_2

    iget-object v2, p0, Lkl/ime/oh/W;->buf:[I

    mul-int/lit8 v3, v0, 0xc

    const/4 v4, -0x1

    .line 230
    aput v4, v2, v3

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lkl/ime/oh/W;->i:I

    iget-object v2, p0, Lkl/ime/oh/W;->dc:[C

    .line 233
    aget-char v0, v2, v0

    const/16 v2, 0x40

    if-ne v0, v2, :cond_0

    iput-boolean v1, p0, Lkl/ime/oh/W;->nc:Z

    goto :goto_0

    .line 234
    :cond_0
    invoke-static {v0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lkl/ime/oh/W;->cc:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lkl/ime/oh/W;->cc:I

    :cond_1
    :goto_0
    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    iget v2, p0, Lkl/ime/oh/W;->i:I

    mul-int/lit8 v2, v2, 0xc

    .line 243
    aget v0, v0, v2

    int-to-char v0, v0

    invoke-static {v0}, Lkl/ime/oh/UR;->hs(C)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 244
    invoke-virtual {p0}, Lkl/ime/oh/W;->cs()V

    :cond_2
    iput v1, p0, Lkl/ime/oh/W;->j:I

    return-void
.end method

.method public df(C)V
    .locals 0

    .line 452
    invoke-virtual {p0}, Lkl/ime/oh/W;->cc()V

    .line 453
    invoke-virtual {p0, p1}, Lkl/ime/oh/W;->ac(I)V

    return-void
.end method

.method public df(I)V
    .locals 5

    iget v0, p0, Lkl/ime/oh/W;->j:I

    if-nez v0, :cond_0

    return-void

    .line 488
    :cond_0
    rem-int/2addr p1, v0

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    iget v1, p0, Lkl/ime/oh/W;->i:I

    mul-int/lit8 v2, v1, 0xc

    add-int/2addr v2, p1

    .line 491
    aget v2, v0, v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    if-lez p1, :cond_1

    add-int/2addr p1, v3

    mul-int/lit8 v2, v1, 0xc

    add-int/2addr v2, p1

    .line 494
    aget v2, v0, v2

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/W;->dc:[C

    mul-int/lit8 v4, v1, 0xc

    .line 496
    aput v2, v0, v4

    int-to-char v2, v2

    aput-char v2, p1, v1

    mul-int/lit8 v1, v1, 0xc

    add-int/lit8 v1, v1, 0x1

    .line 497
    aput v3, v0, v1

    return-void
.end method

.method public df1(C)V
    .locals 0

    .line 439
    invoke-virtual {p0}, Lkl/ime/oh/W;->cc()V

    .line 441
    invoke-virtual {p0, p1}, Lkl/ime/oh/W;->ac(I)V

    return-void
.end method

.method public df2(C)V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    iget v1, p0, Lkl/ime/oh/W;->i:I

    .line 462
    aput-char p1, v0, v1

    return-void
.end method

.method public eat(I)V
    .locals 4

    iget v0, p0, Lkl/ime/oh/W;->i:I

    if-le p1, v0, :cond_0

    move p1, v0

    :cond_0
    sub-int/2addr v0, p1

    iput v0, p0, Lkl/ime/oh/W;->i:I

    iget-object v1, p0, Lkl/ime/oh/W;->buf:[I

    mul-int/lit8 v2, p1, 0xc

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v0, v0, 0xc

    const/4 v3, 0x0

    .line 962
    invoke-static {v1, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    iget v1, p0, Lkl/ime/oh/W;->i:I

    add-int/lit8 v1, v1, 0x1

    .line 963
    invoke-static {v0, p1, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x0

    iput-object p1, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    return-void
.end method

.method public fc(C)Z
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    .line 658
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xc

    if-ge v2, v3, :cond_1

    .line 661
    aget v3, v0, v2

    if-ne v3, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method fg()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/W;->gac1:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/oh/W;->i1:I

    return-void
.end method

.method public gac()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 515
    invoke-virtual {p0}, Lkl/ime/oh/W;->gac1()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 519
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v1, v1, Lkl/ime/oh/L;->zt:I

    const/16 v2, 0x50

    if-ne v1, v2, :cond_0

    invoke-static {v0}, Lkl/ime/oh/Zh;->pyt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 521
    :cond_0
    invoke-static {v0}, Lkl/ime/oh/AP;->ime(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 523
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v1, v1, Lkl/ime/oh/L;->pp:Z

    if-nez v1, :cond_2

    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->ns()Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, p0, Lkl/ime/oh/W;->i:I

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v1, v2, :cond_2

    .line 524
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6976

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 525
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1, v0}, Lkl/ime/oh/W;->setVi(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 527
    :cond_1
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, v2}, Lkl/ime/oh/W;->set(Ljava/lang/CharSequence;ZZ)V

    :cond_2
    :goto_0
    iput-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    :cond_3
    iget-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    return-object v0
.end method

.method public gac1()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lkl/ime/oh/W;->i:I

    if-eqz v0, :cond_7

    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    const/4 v1, 0x0

    .line 551
    aget-char v0, v0, v1

    const/16 v2, 0x20

    if-gt v0, v2, :cond_0

    goto/16 :goto_3

    .line 553
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v0, v0, Lkl/ime/oh/LC;->ul:[I

    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 555
    :sswitch_0
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 557
    invoke-virtual {p0}, Lkl/ime/oh/W;->lc()C

    iget-object v2, p0, Lkl/ime/oh/W;->dc:[C

    iget v3, p0, Lkl/ime/oh/W;->i:I

    .line 563
    invoke-virtual {v0, v2, v1, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    iget v1, p0, Lkl/ime/oh/W;->i:I

    .line 564
    invoke-static {v0, v1}, Lkl/ime/oh/Ko;->ime(Ljava/lang/StringBuilder;I)Ljava/lang/CharSequence;

    .line 565
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 568
    :sswitch_1
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ns()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-boolean v0, Lkl/ime/oh/V;->tlx:Z

    if-nez v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-boolean v0, Lkl/ime/oh/V;->vni:Z

    if-eqz v0, :cond_2

    .line 569
    :cond_1
    invoke-static {}, Lkl/ime/oh/Zh;->viIme()Ljava/lang/CharSequence;

    move-result-object v0

    .line 573
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 581
    :sswitch_2
    sget-object v0, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    iget-object v0, v0, Lkl/ime/oh/CC;->ja:Lkl/ime/oh/Ja;

    invoke-virtual {v0}, Lkl/ime/oh/Ja;->jaIme()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 599
    :cond_2
    :goto_0
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v0, v0, Lkl/ime/oh/L;->f9:[Ljava/lang/String;

    if-nez v0, :cond_3

    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v0, v0, Lkl/ime/oh/L;->almc:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 600
    :cond_3
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x0

    :goto_1
    iget v3, p0, Lkl/ime/oh/W;->i:I

    if-ge v2, v3, :cond_5

    iget-object v3, p0, Lkl/ime/oh/W;->dc:[C

    .line 603
    aget-char v3, v3, v2

    .line 604
    sget-object v4, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v4, v3}, Lkl/ime/oh/L;->g(C)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 606
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 608
    :cond_4
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 611
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_6
    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    iget v2, p0, Lkl/ime/oh/W;->i:I

    .line 616
    invoke-static {v0, v1, v2}, Ljava/lang/String;->copyValueOf([CII)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_7
    :goto_3
    const/4 v0, 0x0

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x616a -> :sswitch_2
        0x6976 -> :sswitch_1
        0x6f6b -> :sswitch_0
        0x32616a -> :sswitch_2
        0x33616a -> :sswitch_2
        0x6e6961 -> :sswitch_2
        0x757972 -> :sswitch_2
    .end sparse-switch
.end method

.method public gacT()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public hb()Z
    .locals 2

    iget v0, p0, Lkl/ime/oh/W;->i1:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hc(I)Z
    .locals 1

    iget v0, p0, Lkl/ime/oh/W;->cc:I

    if-lt v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public htm()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method lc()C
    .locals 1

    const/4 v0, 0x1

    .line 388
    invoke-virtual {p0, v0}, Lkl/ime/oh/W;->lc(I)C

    move-result v0

    return v0
.end method

.method lc(I)C
    .locals 2

    iget v0, p0, Lkl/ime/oh/W;->i:I

    sub-int v1, v0, p1

    if-gez v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/W;->dc:[C

    sub-int/2addr v0, p1

    .line 395
    aget-char p1, v1, v0

    :goto_0
    return p1
.end method

.method lcb()C
    .locals 2

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    iget v1, p0, Lkl/ime/oh/W;->i:I

    .line 375
    aget-char v0, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const/16 v0, 0x20

    return v0
.end method

.method lcs()Z
    .locals 3

    iget v0, p0, Lkl/ime/oh/W;->i:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    iget-object v2, p0, Lkl/ime/oh/W;->buf:[I

    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0xc

    .line 402
    aget v0, v2, v0

    const/high16 v2, 0x10000

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public mfc(C)Z
    .locals 4

    .line 946
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xc

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lkl/ime/oh/W;->buf:[I

    .line 947
    aget v2, v2, v1

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 948
    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(I)I

    move-result v2

    if-ne p1, v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public ml()Z
    .locals 3

    iget-byte v0, p0, Lkl/ime/oh/W;->t9:B

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    if-nez v0, :cond_0

    iget-byte v0, p0, Lkl/ime/oh/W;->ml:B

    if-lez v0, :cond_0

    iget v2, p0, Lkl/ime/oh/W;->i:I

    if-lt v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public ms()V
    .locals 1

    const v0, 0x10020

    .line 974
    invoke-virtual {p0, v0}, Lkl/ime/oh/W;->ac(I)V

    .line 975
    invoke-virtual {p0}, Lkl/ime/oh/W;->n()V

    return-void
.end method

.method public n()V
    .locals 3

    .line 318
    invoke-direct {p0}, Lkl/ime/oh/W;->nf()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lkl/ime/oh/W;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkl/ime/oh/W;->i:I

    iget-object v1, p0, Lkl/ime/oh/W;->buf:[I

    mul-int/lit8 v0, v0, 0xc

    const/4 v2, -0x1

    .line 321
    aput v2, v1, v0

    goto :goto_0

    :cond_0
    iget v0, p0, Lkl/ime/oh/W;->i:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lkl/ime/oh/W;->i:I

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/W;->j:I

    iget v0, p0, Lkl/ime/oh/W;->i:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 335
    invoke-virtual {p0}, Lkl/ime/oh/W;->fg()V

    :cond_1
    return-void
.end method

.method public nr()Z
    .locals 3

    .line 914
    invoke-virtual {p0}, Lkl/ime/oh/W;->lc()C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v0

    invoke-virtual {p0}, Lkl/ime/oh/W;->lcb()C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 917
    invoke-virtual {p0}, Lkl/ime/oh/W;->n()V

    goto :goto_1

    :cond_1
    iput v2, p0, Lkl/ime/oh/W;->j:I

    :goto_1
    return v0
.end method

.method public ns()Z
    .locals 6

    iget v0, p0, Lkl/ime/oh/W;->i:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v2, p0, Lkl/ime/oh/W;->buf:[I

    const/4 v3, 0x0

    .line 900
    aget v4, v2, v3

    const/high16 v5, 0x10000

    if-ge v4, v5, :cond_0

    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0xc

    aget v0, v2, v0

    if-ge v0, v5, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public ot()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lkl/ime/oh/W;->i:I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/W;->dc:[C

    const/4 v2, 0x0

    .line 623
    invoke-static {v1, v2, v0}, Ljava/lang/String;->copyValueOf([CII)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method res()V
    .locals 5

    iget v0, p0, Lkl/ime/oh/W;->i1:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget v2, p0, Lkl/ime/oh/W;->i:I

    const/4 v3, 0x1

    if-ge v2, v3, :cond_0

    iget v2, p0, Lkl/ime/oh/W;->cc1:I

    iput v2, p0, Lkl/ime/oh/W;->cc:I

    iput v0, p0, Lkl/ime/oh/W;->i:I

    iget v0, p0, Lkl/ime/oh/W;->j1:I

    iput v0, p0, Lkl/ime/oh/W;->j:I

    iget-object v0, p0, Lkl/ime/oh/W;->buf1:[I

    iget-object v2, p0, Lkl/ime/oh/W;->buf:[I

    const/16 v3, 0xd

    const/4 v4, 0x0

    .line 164
    invoke-static {v0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    iget-object v2, p0, Lkl/ime/oh/W;->buf:[I

    .line 166
    aget v2, v2, v4

    int-to-char v2, v2

    aput-char v2, v0, v4

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/W;->gac1:Ljava/lang/String;

    .line 169
    invoke-virtual {p0, v0}, Lkl/ime/oh/W;->set(Ljava/lang/CharSequence;)V

    :goto_0
    iget-object v0, p0, Lkl/ime/oh/W;->gac1:Ljava/lang/String;

    iput-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    .line 173
    invoke-virtual {p0}, Lkl/ime/oh/W;->lcb()C

    move-result v0

    shr-int/lit8 v0, v0, 0x8

    const/16 v2, 0xf8

    if-ne v0, v2, :cond_1

    .line 177
    invoke-virtual {p0}, Lkl/ime/oh/W;->cc()V

    :cond_1
    iput v1, p0, Lkl/ime/oh/W;->i1:I

    return-void
.end method

.method public rs()V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    const/4 v1, -0x1

    const/4 v2, 0x0

    .line 94
    aput v1, v0, v2

    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    .line 95
    aput-char v2, v0, v2

    iput-byte v2, p0, Lkl/ime/oh/W;->ml:B

    iput v2, p0, Lkl/ime/oh/W;->j:I

    iput v2, p0, Lkl/ime/oh/W;->i:I

    iput v2, p0, Lkl/ime/oh/W;->cc:I

    iput v2, p0, Lkl/ime/oh/W;->ns:I

    iput-boolean v2, p0, Lkl/ime/oh/W;->nc:Z

    iput-boolean v2, p0, Lkl/ime/oh/W;->au:Z

    return-void
.end method

.method public set(C)V
    .locals 2

    .line 804
    invoke-direct {p0}, Lkl/ime/oh/W;->nf()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    iget-object v0, p0, Lkl/ime/oh/W;->dc:[C

    const/4 v1, 0x0

    .line 809
    aput-char p1, v0, v1

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    .line 810
    aput p1, v0, v1

    const/4 p1, -0x1

    const/4 v1, 0x1

    .line 811
    aput p1, v0, v1

    iput v1, p0, Lkl/ime/oh/W;->i:I

    :cond_0
    return-void
.end method

.method public set(Ljava/lang/CharSequence;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 719
    invoke-virtual {p0, p1, v0, v1}, Lkl/ime/oh/W;->set(Ljava/lang/CharSequence;ZZ)V

    return-void
.end method

.method public set(Ljava/lang/CharSequence;ZZ)V
    .locals 6

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    .line 730
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v1, 0x58

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_0

    .line 734
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lkl/ime/oh/UR;->iv(C)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v3, 0x2

    if-le v0, v3, :cond_1

    .line 736
    invoke-interface {p1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lkl/ime/oh/UR;->iv(C)Z

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    if-ge v1, v0, :cond_6

    .line 739
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    iget-object v4, p0, Lkl/ime/oh/W;->dc:[C

    int-to-char v5, v3

    .line 740
    aput-char v5, v4, v1

    if-eqz p2, :cond_4

    .line 742
    sget-object v4, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v4, v4, Lkl/ime/oh/L;->zt:I

    const/16 v5, 0x5a

    if-ne v4, v5, :cond_2

    and-int/lit16 v3, v3, 0x1fff

    goto :goto_1

    :cond_2
    if-eqz v2, :cond_3

    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(I)I

    move-result v3

    .line 744
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lkl/ime/oh/W;->ns()Z

    move-result v4

    if-nez v4, :cond_4

    const/high16 v4, 0x10000

    or-int/2addr v3, v4

    :cond_4
    iget-object v4, p0, Lkl/ime/oh/W;->buf:[I

    mul-int/lit8 v5, v1, 0xc

    .line 747
    aput v3, v4, v5

    if-eqz p3, :cond_5

    add-int/lit8 v5, v5, 0x1

    const/4 v3, -0x1

    .line 749
    aput v3, v4, v5

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    iput v1, p0, Lkl/ime/oh/W;->i:I

    return-void
.end method

.method public setH(Ljava/lang/CharSequence;I)V
    .locals 8

    .line 781
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iget v1, p0, Lkl/ime/oh/W;->i:I

    add-int v2, v1, v0

    sub-int/2addr v2, p2

    if-gez v2, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x1

    if-le v1, p2, :cond_1

    .line 785
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v1, v1, Lkl/ime/oh/L;->zt:I

    const/16 v4, 0x43

    if-eq v1, v4, :cond_1

    iget-object v1, p0, Lkl/ime/oh/W;->buf:[I

    mul-int/lit8 v4, p2, 0xc

    add-int/lit8 v5, v0, 0x1

    mul-int/lit8 v6, v5, 0xc

    iget v7, p0, Lkl/ime/oh/W;->i:I

    sub-int/2addr v7, p2

    add-int/2addr v7, v3

    mul-int/lit8 v7, v7, 0xc

    .line 787
    invoke-static {v1, v4, v1, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lkl/ime/oh/W;->dc:[C

    iget v4, p0, Lkl/ime/oh/W;->i:I

    sub-int/2addr v4, p2

    add-int/2addr v4, v3

    .line 788
    invoke-static {v1, p2, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p2, p0, Lkl/ime/oh/W;->dc:[C

    const/16 v1, 0x20

    .line 789
    aput-char v1, p2, v0

    iget-object p2, p0, Lkl/ime/oh/W;->buf:[I

    mul-int/lit8 v0, v0, 0xc

    .line 790
    aput v1, p2, v0

    add-int/2addr v0, v3

    const/4 v1, -0x1

    .line 791
    aput v1, p2, v0

    add-int/lit8 v2, v2, 0x1

    .line 795
    :cond_1
    invoke-virtual {p0, p1, v3, v3}, Lkl/ime/oh/W;->set(Ljava/lang/CharSequence;ZZ)V

    iput v2, p0, Lkl/ime/oh/W;->i:I

    return-void
.end method

.method public setVi(Ljava/lang/CharSequence;)V
    .locals 5

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/W;->gac:Ljava/lang/String;

    iget-object v0, p0, Lkl/ime/oh/W;->buf2:[I

    if-nez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    .line 763
    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lkl/ime/oh/W;->buf2:[I

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/W;->buf2:[I

    .line 766
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/16 v2, 0x58

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 769
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    mul-int/lit8 v4, v2, 0xc

    .line 771
    aput v3, v0, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public size()I
    .locals 1

    iget v0, p0, Lkl/ime/oh/W;->i:I

    return v0
.end method

.method public tht()V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    const/4 v1, 0x0

    .line 883
    aget v2, v0, v1

    const/high16 v3, 0x10000

    or-int/2addr v2, v3

    aput v2, v0, v1

    iget v1, p0, Lkl/ime/oh/W;->i:I

    add-int/lit8 v1, v1, -0x1

    mul-int/lit8 v1, v1, 0xc

    if-ltz v1, :cond_0

    .line 885
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 886
    aget v2, v0, v1

    or-int/2addr v2, v3

    aput v2, v0, v1

    :cond_0
    return-void
.end method

.method public tl()V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    const/4 v1, 0x0

    .line 983
    aget v2, v0, v1

    const/16 v3, 0xff

    if-ge v2, v3, :cond_0

    .line 984
    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(I)I

    move-result v2

    aput v2, v0, v1

    :cond_0
    return-void
.end method

.method public tn(I)V
    .locals 3

    iget v0, p0, Lkl/ime/oh/W;->i:I

    sub-int/2addr v0, p1

    mul-int/lit8 v0, v0, 0xc

    if-ltz v0, :cond_0

    iget-object p1, p0, Lkl/ime/oh/W;->buf:[I

    .line 871
    aget v1, p1, v0

    const/high16 v2, 0x10000

    or-int/2addr v1, v2

    aput v1, p1, v0

    iget p1, p0, Lkl/ime/oh/W;->ns:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lkl/ime/oh/W;->ns:I

    :cond_0
    return-void
.end method

.method public u(Z)V
    .locals 3

    iget v0, p0, Lkl/ime/oh/W;->i:I

    if-lez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lkl/ime/oh/W;->buf:[I

    .line 992
    aget v2, v1, v0

    if-lez v2, :cond_1

    if-eqz p1, :cond_0

    .line 993
    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(I)I

    move-result v2

    goto :goto_1

    .line 994
    :cond_0
    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(I)I

    move-result v2

    :goto_1
    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public up()V
    .locals 6

    iget v0, p0, Lkl/ime/oh/W;->ns:I

    if-lez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/W;->buf:[I

    const/16 v1, 0xc

    const/4 v2, -0x1

    .line 932
    aput v2, v0, v1

    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    iget-object v4, p0, Lkl/ime/oh/W;->buf:[I

    .line 934
    aget v5, v4, v3

    if-eq v5, v2, :cond_1

    .line 935
    invoke-static {v5}, Ljava/lang/Character;->toUpperCase(I)I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iput v0, p0, Lkl/ime/oh/W;->j:I

    const/4 v1, 0x1

    iput v1, p0, Lkl/ime/oh/W;->cc:I

    iput v0, p0, Lkl/ime/oh/W;->i:I

    return-void
.end method
