.class public Lkl/ime/oh/HK;
.super Ljava/lang/Object;
.source "HK.java"


# instance fields
.field private i:I

.field private r:I

.field sc:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private tr(III)V
    .locals 1

    iget v0, p0, Lkl/ime/oh/HK;->sc:I

    .line 14
    invoke-static {v0, p1, p2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p2

    if-eqz p2, :cond_0

    iput p3, p0, Lkl/ime/oh/HK;->r:I

    iget p2, p0, Lkl/ime/oh/HK;->sc:I

    sub-int/2addr p2, p1

    iput p2, p0, Lkl/ime/oh/HK;->i:I

    :cond_0
    return-void
.end method


# virtual methods
.method public g()C
    .locals 7

    iget v0, p0, Lkl/ime/oh/HK;->sc:I

    const/16 v1, 0xe

    if-eq v0, v1, :cond_7

    const/16 v1, 0x1c

    if-eq v0, v1, :cond_6

    const/16 v1, 0x2a

    const/4 v2, 0x1

    if-eq v0, v1, :cond_5

    const/16 v1, 0x36

    if-eq v0, v1, :cond_5

    const/16 v1, 0x39

    if-eq v0, v1, :cond_4

    .line 50
    invoke-virtual {p0}, Lkl/ime/oh/HK;->tr()V

    const/4 v0, 0x0

    :try_start_0
    iget v1, p0, Lkl/ime/oh/HK;->r:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_3

    .line 53
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-byte v3, v3, Lkl/ime/oh/K;->st:B

    iget v4, p0, Lkl/ime/oh/HK;->r:I

    invoke-virtual {v1, v3, v4, v0}, Lkl/ime/oh/L;->g(III)C

    move-result v1

    shr-int/lit8 v1, v1, 0x8

    const/16 v3, 0xf8

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 54
    :goto_0
    sget-object v4, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v5, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-byte v5, v5, Lkl/ime/oh/K;->st:B

    iget v6, p0, Lkl/ime/oh/HK;->r:I

    if-eqz v1, :cond_1

    iget v1, p0, Lkl/ime/oh/HK;->i:I

    add-int/2addr v1, v2

    goto :goto_1

    :cond_1
    iget v1, p0, Lkl/ime/oh/HK;->i:I

    :goto_1
    invoke-virtual {v4, v5, v6, v1}, Lkl/ime/oh/L;->g(III)C

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    shr-int/lit8 v2, v1, 0x8

    if-ne v2, v3, :cond_2

    return v0

    :cond_2
    return v1

    :catchall_0
    :cond_3
    return v0

    :cond_4
    const/16 v0, 0x20

    return v0

    :cond_5
    return v2

    :cond_6
    const/4 v0, 0x7

    return v0

    :cond_7
    const/4 v0, 0x2

    return v0
.end method

.method tr()V
    .locals 5

    const/4 v0, -0x1

    iput v0, p0, Lkl/ime/oh/HK;->r:I

    const/16 v1, 0xe

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 25
    invoke-direct {p0, v3, v1, v2}, Lkl/ime/oh/HK;->tr(III)V

    iget v1, p0, Lkl/ime/oh/HK;->r:I

    if-ne v1, v0, :cond_0

    const/16 v1, 0x1b

    const/4 v2, 0x1

    const/16 v4, 0x10

    .line 27
    invoke-direct {p0, v4, v1, v2}, Lkl/ime/oh/HK;->tr(III)V

    :cond_0
    iget v1, p0, Lkl/ime/oh/HK;->r:I

    if-ne v1, v0, :cond_1

    const/16 v1, 0x1e

    const/16 v2, 0x28

    .line 29
    invoke-direct {p0, v1, v2, v3}, Lkl/ime/oh/HK;->tr(III)V

    :cond_1
    iget v1, p0, Lkl/ime/oh/HK;->r:I

    if-ne v1, v0, :cond_2

    const/16 v0, 0x35

    const/4 v1, 0x3

    const/16 v2, 0x2c

    .line 31
    invoke-direct {p0, v2, v0, v1}, Lkl/ime/oh/HK;->tr(III)V

    :cond_2
    return-void
.end method
