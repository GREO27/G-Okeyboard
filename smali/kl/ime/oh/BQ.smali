.class public Lkl/ime/oh/BQ;
.super Ljava/lang/Object;
.source "BQ.java"


# static fields
.field static final BQlg:Ljava/lang/String; = "BQ.lg"

.field static final BQlgJa:Ljava/lang/String; = "BQ.ja"

.field static final BQlgZh:Ljava/lang/String; = "BQ.zh"


# instance fields
.field id:[I

.field j:I

.field lg:[Z

.field lgJa:[Z

.field lgZh:[Z

.field xid:[I

.field xidja:[I

.field xidzh:[I


# direct methods
.method public constructor <init>()V
    .locals 7

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x17

    new-array v1, v0, [I

    .line 15
    sget v2, Lkl/ime/oh/R$id;->i0:I

    const/4 v3, 0x0

    aput v2, v1, v3

    const/4 v2, 0x1

    sget v4, Lkl/ime/oh/R$id;->i1:I

    aput v4, v1, v2

    const/4 v2, 0x2

    sget v4, Lkl/ime/oh/R$id;->i2:I

    aput v4, v1, v2

    const/4 v2, 0x3

    sget v4, Lkl/ime/oh/R$id;->i3:I

    aput v4, v1, v2

    const/4 v2, 0x4

    sget v4, Lkl/ime/oh/R$id;->i4:I

    aput v4, v1, v2

    const/4 v2, 0x5

    sget v4, Lkl/ime/oh/R$id;->i5:I

    aput v4, v1, v2

    const/4 v2, 0x6

    sget v4, Lkl/ime/oh/R$id;->i6:I

    aput v4, v1, v2

    const/4 v2, 0x7

    sget v4, Lkl/ime/oh/R$id;->i7:I

    aput v4, v1, v2

    const/16 v2, 0x8

    sget v4, Lkl/ime/oh/R$id;->i8:I

    aput v4, v1, v2

    const/16 v2, 0x9

    sget v4, Lkl/ime/oh/R$id;->i9:I

    aput v4, v1, v2

    const/16 v2, 0xa

    sget v4, Lkl/ime/oh/R$id;->i10:I

    aput v4, v1, v2

    const/16 v2, 0xb

    sget v4, Lkl/ime/oh/R$id;->i11:I

    aput v4, v1, v2

    const/16 v2, 0xc

    sget v4, Lkl/ime/oh/R$id;->i12:I

    aput v4, v1, v2

    const/16 v2, 0xd

    sget v4, Lkl/ime/oh/R$id;->i13:I

    aput v4, v1, v2

    const/16 v2, 0xe

    sget v4, Lkl/ime/oh/R$id;->i14:I

    aput v4, v1, v2

    const/16 v2, 0xf

    sget v4, Lkl/ime/oh/R$id;->i15:I

    aput v4, v1, v2

    const/16 v2, 0x10

    sget v4, Lkl/ime/oh/R$id;->i16:I

    aput v4, v1, v2

    const/16 v2, 0x11

    sget v4, Lkl/ime/oh/R$id;->i17:I

    aput v4, v1, v2

    const/16 v2, 0x12

    sget v4, Lkl/ime/oh/R$id;->i18:I

    aput v4, v1, v2

    const/16 v2, 0x13

    sget v4, Lkl/ime/oh/R$id;->i19:I

    aput v4, v1, v2

    const/16 v2, 0x14

    sget v4, Lkl/ime/oh/R$id;->i20:I

    aput v4, v1, v2

    const/16 v2, 0x15

    sget v4, Lkl/ime/oh/R$id;->i21:I

    aput v4, v1, v2

    const/16 v2, 0x16

    sget v4, Lkl/ime/oh/R$id;->i22:I

    aput v4, v1, v2

    iput-object v1, p0, Lkl/ime/oh/BQ;->id:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lkl/ime/oh/BQ;->xid:[I

    const v1, 0x4842687a

    const v2, 0x5059687a

    const v4, 0x5950687a

    const v5, 0x595a687a

    const v6, 0x3343687a

    filled-new-array {v4, v5, v6, v1, v2}, [I

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/BQ;->xidzh:[I

    const v2, 0x32616a

    const v4, 0x33616a

    filled-new-array {v2, v4}, [I

    move-result-object v2

    iput-object v2, p0, Lkl/ime/oh/BQ;->xidja:[I

    array-length v0, v0

    .line 78
    new-array v0, v0, [Z

    iput-object v0, p0, Lkl/ime/oh/BQ;->lg:[Z

    array-length v0, v1

    .line 79
    new-array v0, v0, [Z

    iput-object v0, p0, Lkl/ime/oh/BQ;->lgZh:[Z

    array-length v0, v2

    .line 80
    new-array v0, v0, [Z

    iput-object v0, p0, Lkl/ime/oh/BQ;->lgJa:[Z

    iput v3, p0, Lkl/ime/oh/BQ;->j:I

    return-void

    nop

    :array_0
    .array-data 4
        0x6e65
        0x687a
        0x616a
        0x7363
        0x6164
        0x6564
        0x7365
        0x7266
        0x7469
        0x7568
        0x6c6e
        0x626e
        0x6c70
        0x7470
        0x6f72
        0x6966
        0x7673
        0x6976
        0x6c65
        0x7572
        0x7261
        0x6166
        0x6874
    .end array-data
.end method


# virtual methods
.method ex()V
    .locals 6

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/BQ;->j:I

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lkl/ime/oh/BQ;->id:[I

    .line 163
    array-length v2, v2

    if-ge v1, v2, :cond_5

    .line 164
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->lg:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_4

    .line 165
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->xid:[I

    aget v2, v2, v1

    const/16 v3, 0x616a

    if-eq v2, v3, :cond_2

    const/16 v3, 0x687a

    if-eq v2, v3, :cond_0

    .line 181
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v2, v2, Lkl/ime/oh/LC;->ul:[I

    iget v3, p0, Lkl/ime/oh/BQ;->j:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lkl/ime/oh/BQ;->j:I

    sget-object v4, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v4, v4, Lkl/ime/oh/BQ;->xid:[I

    aget v4, v4, v1

    aput v4, v2, v3

    goto :goto_3

    :cond_0
    const/4 v2, 0x0

    :goto_1
    iget-object v3, p0, Lkl/ime/oh/BQ;->lgZh:[Z

    .line 167
    array-length v3, v3

    if-ge v2, v3, :cond_4

    .line 168
    sget-object v3, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v3, v3, Lkl/ime/oh/BQ;->lgZh:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_1

    .line 169
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v3, v3, Lkl/ime/oh/LC;->ul:[I

    iget v4, p0, Lkl/ime/oh/BQ;->j:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lkl/ime/oh/BQ;->j:I

    sget-object v5, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v5, v5, Lkl/ime/oh/BQ;->xidzh:[I

    aget v5, v5, v2

    aput v5, v3, v4

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_2
    iget-object v3, p0, Lkl/ime/oh/BQ;->lgJa:[Z

    .line 174
    array-length v4, v3

    if-ge v2, v4, :cond_4

    .line 175
    aget-boolean v3, v3, v2

    if-eqz v3, :cond_3

    .line 176
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v3, v3, Lkl/ime/oh/LC;->ul:[I

    iget v4, p0, Lkl/ime/oh/BQ;->j:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lkl/ime/oh/BQ;->j:I

    sget-object v5, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v5, v5, Lkl/ime/oh/BQ;->xidja:[I

    aget v5, v5, v2

    aput v5, v3, v4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    iget v1, p0, Lkl/ime/oh/BQ;->j:I

    if-nez v1, :cond_6

    .line 187
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v1, v1, Lkl/ime/oh/LC;->ul:[I

    iget v2, p0, Lkl/ime/oh/BQ;->j:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lkl/ime/oh/BQ;->j:I

    const/16 v3, 0x6e65

    aput v3, v1, v2

    .line 189
    :cond_6
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v1, v1, Lkl/ime/oh/LC;->ul:[I

    iget v2, p0, Lkl/ime/oh/BQ;->j:I

    aput v0, v1, v2

    return-void
.end method

.method public gl(Ljava/util/List;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lkl/ime/oh/BQ;->id:[I

    .line 199
    array-length v2, v2

    if-ge v1, v2, :cond_6

    .line 200
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->lg:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_5

    .line 201
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->xid:[I

    aget v2, v2, v1

    const/16 v3, 0x616a

    if-eq v2, v3, :cond_2

    const/16 v3, 0x687a

    if-eq v2, v3, :cond_0

    .line 217
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->xid:[I

    aget v2, v2, v1

    invoke-static {v2}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_0
    const/4 v2, 0x0

    :goto_1
    iget-object v3, p0, Lkl/ime/oh/BQ;->lgZh:[Z

    .line 203
    array-length v3, v3

    if-ge v2, v3, :cond_5

    .line 204
    sget-object v3, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v3, v3, Lkl/ime/oh/BQ;->lgZh:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_1

    .line 205
    sget-object v3, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v3, v3, Lkl/ime/oh/BQ;->xidzh:[I

    aget v3, v3, v2

    invoke-static {v3}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_2
    iget-object v3, p0, Lkl/ime/oh/BQ;->lgJa:[Z

    .line 210
    array-length v4, v3

    if-ge v2, v4, :cond_5

    .line 211
    aget-boolean v3, v3, v2

    if-eqz v3, :cond_4

    .line 212
    sget-object v3, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v3, v3, Lkl/ime/oh/BQ;->xidja:[I

    aget v3, v3, v2

    const v4, 0x33616a

    if-ne v3, v4, :cond_3

    const-string v3, "\u65e5\u672c\u8a9e\u304c\u306a"

    goto :goto_3

    :cond_3
    sget-object v3, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v3, v3, Lkl/ime/oh/BQ;->xidja:[I

    aget v3, v3, v2

    invoke-static {v3}, Lkl/ime/oh/X;->dn(I)Ljava/lang/String;

    move-result-object v3

    :goto_3
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 222
    :cond_6
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method hs([Z)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 101
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 102
    aget-boolean v2, p1, v1

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public init()V
    .locals 1

    iget v0, p0, Lkl/ime/oh/BQ;->j:I

    if-eqz v0, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/BQ;->ls()V

    .line 154
    invoke-virtual {p0}, Lkl/ime/oh/BQ;->ex()V

    return-void
.end method

.method ls()V
    .locals 3

    const-string v0, "1---"

    iget-object v1, p0, Lkl/ime/oh/BQ;->lg:[Z

    const-string v2, "BQ.lg"

    .line 113
    invoke-virtual {p0, v2, v0, v1}, Lkl/ime/oh/BQ;->ls(Ljava/lang/String;Ljava/lang/String;[Z)V

    const-string v0, "----"

    iget-object v1, p0, Lkl/ime/oh/BQ;->lgZh:[Z

    const-string v2, "BQ.zh"

    .line 114
    invoke-virtual {p0, v2, v0, v1}, Lkl/ime/oh/BQ;->ls(Ljava/lang/String;Ljava/lang/String;[Z)V

    const-string v0, "--"

    iget-object v1, p0, Lkl/ime/oh/BQ;->lgJa:[Z

    const-string v2, "BQ.ja"

    .line 115
    invoke-virtual {p0, v2, v0, v1}, Lkl/ime/oh/BQ;->ls(Ljava/lang/String;Ljava/lang/String;[Z)V

    return-void
.end method

.method ls(Ljava/lang/String;Ljava/lang/String;[Z)V
    .locals 1

    .line 122
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v0, p1, p2}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 123
    invoke-virtual {p0, p1, p3}, Lkl/ime/oh/BQ;->ls(Ljava/lang/String;[Z)V

    return-void
.end method

.method ls(Ljava/lang/String;[Z)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 127
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 128
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x31

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    aput-boolean v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method ss(Ljava/lang/String;)V
    .locals 2

    .line 134
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v1, "BQ.lg"

    invoke-virtual {v0, v1, p1}, Lkl/ime/oh/S;->s(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lkl/ime/oh/BQ;->lg:[Z

    .line 135
    invoke-virtual {p0, p1, v0}, Lkl/ime/oh/BQ;->ls(Ljava/lang/String;[Z)V

    return-void
.end method

.method ssLg(Ljava/lang/String;Ljava/lang/String;[Z)V
    .locals 1

    .line 145
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v0, p1, p2}, Lkl/ime/oh/S;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0, p2, p3}, Lkl/ime/oh/BQ;->ls(Ljava/lang/String;[Z)V

    return-void
.end method
