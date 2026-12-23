.class public Lkl/ime/oh/UR;
.super Ljava/lang/Object;
.source "UR.java"


# static fields
.field public static final c14:C = '\uf200'

.field public static final c32:C = '\uf300'

.field public static final c4d:C = '\ufa00'

.field public static final cTr:C = '\ue300'

.field public static final ced:C = '\ue700'

.field public static final cemj:C = '\ue900'

.field public static final cf8:C = '\uf800'

.field public static final cf9:C = '\uf900'

.field public static final cfn:C = '\ue400'

.field public static final cjksp:C = '\u3000'

.field public static final clg:C = '\uf100'

.field public static final clo:C = '\uf000'

.field public static final cmc:C = '\uf400'

.field public static final cmn:C = '\ue300'

.field public static final cmt:C = '\ue500'

.field public static final cs0:C = '\uf700'

.field public static final cs1:C = '\uf600'

.field public static final cs2:C = '\uf500'

.field public static final csc:C = '\uef00'

.field public static final cxk:C = '\ue600'

.field public static final emsp:C = '\u2003'

.field public static final emsp13:C = '\u2004'

.field public static final enmsp14:C = '\u2005'

.field public static final ensp:C = '\u2002'

.field public static final esc:C = '\u001b'

.field public static final hairsp:C = '\u200a'

.field public static final ltr:C = '\u200e'

.field public static final ltre:C = '\u202a'

.field public static final ltro:C = '\u202d'

.field public static final mmsp:C = '\u205f'

.field public static final mvsp:C = '\u180e'

.field public static final nbsp:C = '\u00a0'

.field public static final nnbsp:C = '\u202f'

.field public static final numsp:C = '\u2007'

.field public static final pdf:C = '\u202c'

.field public static final puncsp:C = '\u2008'

.field public static final rtl:C = '\u200f'

.field public static final rtle:C = '\u202b'

.field public static final rtlo:C = '\u202e'

.field public static final thinsp:C = '\u2009'

.field public static final wj:C = '\u2060'

.field public static final zwj:C = '\u200d'

.field public static final zwnb:C = '\ufeff'

.field public static final zwnj:C = '\u200c'

.field public static final zwsp:C = '\u200b'


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static ABC(C)Z
    .locals 2

    const/16 v0, 0x41

    const/16 v1, 0x5a

    .line 127
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static abc(C)Z
    .locals 2

    const/16 v0, 0x61

    const/16 v1, 0x7a

    .line 123
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method private static am(C)Z
    .locals 2

    const/16 v0, 0x1200

    const/16 v1, 0x139f

    .line 330
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static ar(C)Z
    .locals 1

    const/16 v0, 0x600

    if-le p0, v0, :cond_0

    const/16 v0, 0x6ff

    if-lt p0, v0, :cond_3

    :cond_0
    const/16 v0, 0x750

    if-le p0, v0, :cond_1

    const/16 v0, 0x77f

    if-lt p0, v0, :cond_3

    :cond_1
    const v0, 0xfb50

    if-le p0, v0, :cond_2

    const v0, 0xfdff

    if-lt p0, v0, :cond_3

    :cond_2
    const v0, 0xfe70

    if-le p0, v0, :cond_4

    const v0, 0xfeff

    if-ge p0, v0, :cond_4

    :cond_3
    const/4 p0, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static arc(C)Z
    .locals 2

    const/16 v0, 0x820

    const/16 v1, 0x83f

    .line 189
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static ban(C)Z
    .locals 2

    const/16 v0, 0x1b00

    const/16 v1, 0x1b7f

    .line 161
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method private static bmk(C)Z
    .locals 2

    const/16 v0, 0xf00

    const/16 v1, 0x10ff

    .line 214
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static bo(C)Z
    .locals 2

    const/16 v0, 0xf00

    const/16 v1, 0xfff

    .line 308
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static bu(C)Z
    .locals 2

    const v0, 0xd800

    const v1, 0xdfff

    .line 991
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static by(C)Z
    .locals 2

    const/16 v0, 0x1700

    const/16 v1, 0x171f

    .line 237
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static calc(Ljava/lang/String;)D
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 748
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 750
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x1

    if-ge v3, v0, :cond_3

    .line 752
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x28

    if-eq v6, v7, :cond_0

    .line 756
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v3, 0x1

    .line 759
    invoke-static {p0, v6, v0}, Lkl/ime/oh/UR;->fc(Ljava/lang/String;II)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_2

    add-int/lit8 v8, v7, -0x1

    if-le v8, v6, :cond_1

    .line 766
    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkl/ime/oh/UR;->calc(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v3, v7

    const/4 v4, 0x1

    :cond_1
    :goto_1
    add-int/2addr v3, v5

    goto :goto_0

    .line 762
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "("

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    if-eqz v4, :cond_4

    .line 772
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lkl/ime/oh/UR;->calc(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0

    :cond_4
    const-string v0, "\\+"

    .line 775
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 776
    array-length v1, v0

    if-le v1, v5, :cond_6

    const-wide/16 v3, 0x0

    .line 777
    :goto_2
    array-length p0, v0

    if-ge v2, p0, :cond_5

    .line 778
    aget-object p0, v0, v2

    invoke-static {p0}, Lkl/ime/oh/UR;->calc(Ljava/lang/String;)D

    move-result-wide v5

    add-double/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    return-wide v3

    :cond_6
    const-string v0, "\uff0d"

    .line 781
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 782
    array-length v1, v0

    if-le v1, v5, :cond_8

    .line 783
    aget-object p0, v0, v2

    invoke-static {p0}, Lkl/ime/oh/UR;->calc(Ljava/lang/String;)D

    move-result-wide v1

    .line 784
    :goto_3
    array-length p0, v0

    if-ge v5, p0, :cond_7

    .line 785
    aget-object p0, v0, v5

    invoke-static {p0}, Lkl/ime/oh/UR;->calc(Ljava/lang/String;)D

    move-result-wide v3

    sub-double/2addr v1, v3

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_7
    return-wide v1

    :cond_8
    const-string v0, "\\*"

    .line 788
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 789
    array-length v1, v0

    if-le v1, v5, :cond_a

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    .line 791
    :goto_4
    array-length p0, v0

    if-ge v2, p0, :cond_9

    .line 792
    aget-object p0, v0, v2

    invoke-static {p0}, Lkl/ime/oh/UR;->calc(Ljava/lang/String;)D

    move-result-wide v5

    mul-double v3, v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_9
    return-wide v3

    :cond_a
    const-string v0, "[/\u00f7]"

    .line 795
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 796
    array-length v1, v0

    if-le v1, v5, :cond_c

    .line 797
    aget-object p0, v0, v2

    invoke-static {p0}, Lkl/ime/oh/UR;->calc(Ljava/lang/String;)D

    move-result-wide v1

    .line 798
    :goto_5
    array-length p0, v0

    if-ge v5, p0, :cond_b

    .line 799
    aget-object p0, v0, v5

    :try_start_0
    invoke-static {p0}, Lkl/ime/oh/UR;->calc(Ljava/lang/String;)D

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    div-double/2addr v1, v3

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :catchall_0
    move-exception p0

    throw p0

    :cond_b
    return-wide v1

    .line 802
    :cond_c
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0
.end method

.method static cir(C)Z
    .locals 2

    const/16 v0, 0x2460

    const/16 v1, 0x24ff

    .line 131
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static cy(C)Z
    .locals 2

    const/16 v0, 0x430

    const/16 v1, 0x451

    .line 154
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method private static dv(C)Z
    .locals 2

    const/16 v0, 0x780

    const/16 v1, 0x7bf

    .line 301
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static dw(C)Z
    .locals 1

    const/16 v0, 0x20

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static el(I)Z
    .locals 2

    const/16 v0, 0x370

    const/16 v1, 0x3ff

    .line 847
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static emj(I)Z
    .locals 2

    const v0, 0xd800

    const v1, 0xd8ff

    .line 252
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x2100

    const/16 v1, 0x2700

    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static enclosed(C)Z
    .locals 2

    const/16 v0, 0x2460

    const/16 v1, 0x24ff

    .line 855
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x3200

    const/16 v1, 0x32ff

    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static f8(C)Z
    .locals 2

    const v0, 0xf800

    const v1, 0xf890

    .line 982
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method private static fc(Ljava/lang/String;II)I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    if-ge p1, p2, :cond_3

    .line 820
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x28

    if-eq v1, v2, :cond_2

    const/16 v2, 0x29

    if-eq v1, v2, :cond_0

    goto :goto_1

    :cond_0
    if-nez v0, :cond_1

    return p1

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, -0x1

    return p0
.end method

.method public static fw(C)Z
    .locals 1

    .line 640
    invoke-static {p0}, Lkl/ime/oh/H;->IsCJKPunct(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/H;->isH(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/H;->isKana(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/H;->IsBopomofoAll(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static h2k(CI)C
    .locals 2

    const/16 v0, 0x3096

    const/16 v1, 0x3041

    .line 368
    invoke-static {p0, v1, v0}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_0

    sub-int/2addr p1, v1

    add-int/2addr p0, p1

    int-to-char p0, p0

    :cond_0
    return p0
.end method

.method public static hs(C)Z
    .locals 2

    const v0, 0xdc00

    const v1, 0xdfff

    .line 994
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static hyv(C)Z
    .locals 1

    .line 920
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    const/16 v0, 0x561

    if-eq p0, v0, :cond_0

    const/16 v0, 0x565

    if-eq p0, v0, :cond_0

    const/16 v0, 0x567

    if-eq p0, v0, :cond_0

    const/16 v0, 0x56b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x578

    if-eq p0, v0, :cond_0

    const/16 v0, 0x585

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static ias(C)Z
    .locals 3

    const/16 v0, 0x20

    const/4 v1, 0x1

    if-eq p0, v0, :cond_2

    const/16 v0, 0x21

    const/4 v2, 0x0

    if-eq p0, v0, :cond_0

    const/16 v0, 0x29

    if-eq p0, v0, :cond_2

    const/16 v0, 0x2c

    if-eq p0, v0, :cond_2

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_2

    const/16 v0, 0x3f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x60c

    if-eq p0, v0, :cond_2

    const/16 v0, 0x61b

    if-eq p0, v0, :cond_2

    const/16 v0, 0x61f

    if-eq p0, v0, :cond_2

    const/16 v0, 0x2026

    if-eq p0, v0, :cond_2

    const/16 v0, 0x2103

    if-eq p0, v0, :cond_2

    const/16 v0, 0x2109

    if-eq p0, v0, :cond_2

    const/16 v0, 0x3a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x964

    if-eq p0, v0, :cond_2

    const/16 v0, 0x965

    if-eq p0, v0, :cond_2

    return v2

    .line 434
    :cond_0
    sget-object p0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v0, 0x7266

    invoke-virtual {p0, v0}, Lkl/ime/oh/LC;->l(I)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean p0, p0, Lkl/ime/oh/I;->apfr:Z

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method static in(C)Z
    .locals 2

    const/16 v0, 0x900

    const/16 v1, 0xdff

    .line 223
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static ir(III)Z
    .locals 0

    if-lt p0, p1, :cond_0

    if-gt p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static isRTL(C)Z
    .locals 1

    .line 275
    invoke-static {p0}, Lkl/ime/oh/UR;->iw(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->ar(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->dv(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isWordSep(C)Z
    .locals 5

    .line 498
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v0, v0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/16 v2, 0x3473

    const/16 v3, 0x27

    const/4 v4, 0x1

    if-eq v0, v2, :cond_4

    const/16 v2, 0x696d

    if-eq v0, v2, :cond_3

    const/16 v2, 0x6a6c

    if-eq v0, v2, :cond_2

    const/16 v2, 0x6c63

    if-eq v0, v2, :cond_4

    const/16 v2, 0x6d68

    if-eq v0, v2, :cond_4

    const/16 v2, 0x736c

    if-eq v0, v2, :cond_4

    const/16 v2, 0x7768

    if-eq v0, v2, :cond_3

    const/16 v2, 0x7968

    if-eq v0, v2, :cond_0

    const v2, 0x616b6f

    if-eq v0, v2, :cond_4

    goto :goto_0

    :cond_0
    const/16 v0, 0x55b

    if-eq p0, v0, :cond_1

    const/16 v0, 0x55c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x55e

    if-eq p0, v0, :cond_1

    goto :goto_0

    .line 521
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iput-char p0, v0, Lkl/ime/oh/I;->hyp:C

    return v4

    :cond_2
    const/16 v0, 0x2e

    if-ne p0, v0, :cond_5

    return v1

    :cond_3
    if-ne p0, v3, :cond_5

    return v1

    :cond_4
    const/16 v0, 0x2c

    if-eq p0, v0, :cond_9

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_9

    const/16 v0, 0x5f

    if-eq p0, v0, :cond_9

    .line 536
    :cond_5
    :goto_0
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->size()I

    move-result v0

    if-ne v0, v4, :cond_7

    if-eq p0, v3, :cond_6

    const/16 v0, 0x22

    if-ne p0, v0, :cond_7

    :cond_6
    return v4

    .line 563
    :cond_7
    invoke-static {p0}, Lkl/ime/oh/UR;->ss(I)Z

    move-result v0

    if-nez v0, :cond_9

    .line 564
    invoke-static {p0}, Lkl/ime/oh/UR;->iss(C)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-static {p0}, Lkl/ime/oh/UR;->lp(C)Z

    move-result v0

    if-nez v0, :cond_8

    const v0, 0xff01

    const v2, 0xff60

    invoke-static {p0, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_8

    const v0, 0xfff0

    const v2, 0xffff

    .line 565
    invoke-static {p0, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_8

    const/16 v0, 0x66a

    const/16 v2, 0x66d

    .line 566
    invoke-static {p0, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_8

    const/16 v0, 0x6dd

    const/16 v2, 0x6de

    .line 568
    invoke-static {p0, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_8

    const/16 v0, 0x61b

    const/16 v2, 0x61f

    invoke-static {p0, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_8

    const/16 v0, 0x3008

    const/16 v2, 0x303f

    .line 569
    invoke-static {p0, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_8

    const/16 v0, 0x3000

    const/16 v2, 0x3006

    invoke-static {p0, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_8

    const/16 v0, 0x2000

    const/16 v2, 0x206f

    .line 570
    invoke-static {p0, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    if-eqz p0, :cond_9

    :cond_8
    const/4 v1, 0x1

    :cond_9
    return v1
.end method

.method public static isp(C)Z
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const/4 p0, 0x1

    return p0

    :sswitch_0
    const/4 p0, 0x0

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x20 -> :sswitch_0
        0x22 -> :sswitch_0
        0x27 -> :sswitch_0
        0x28 -> :sswitch_0
        0x2a -> :sswitch_0
        0x2d -> :sswitch_0
        0x3c -> :sswitch_0
        0x5b -> :sswitch_0
        0x7b -> :sswitch_0
        0xa1 -> :sswitch_0
        0xab -> :sswitch_0
        0xbf -> :sswitch_0
        0x201a -> :sswitch_0
        0x201e -> :sswitch_0
        0x2039 -> :sswitch_0
    .end sparse-switch
.end method

.method public static iss(C)Z
    .locals 1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3e

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3f

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa0

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa1

    if-eq p0, v0, :cond_0

    const/16 v0, 0x61e

    if-eq p0, v0, :cond_0

    const/16 v0, 0x61f

    if-eq p0, v0, :cond_0

    sparse-switch p0, :sswitch_data_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    const/4 p0, 0x0

    return p0

    :cond_0
    :pswitch_0
    :sswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_0
        0x29 -> :sswitch_0
        0x5d -> :sswitch_0
        0x7d -> :sswitch_0
        0xab -> :sswitch_0
        0xbb -> :sswitch_0
        0xbf -> :sswitch_0
        0x589 -> :sswitch_0
        0x60c -> :sswitch_0
        0x61b -> :sswitch_0
        0x6d4 -> :sswitch_0
        0x964 -> :sswitch_0
        0x2014 -> :sswitch_0
        0x2026 -> :sswitch_0
        0x300b -> :sswitch_0
        0x300d -> :sswitch_0
        0x300f -> :sswitch_0
        0x3011 -> :sswitch_0
        0xff61 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x2c
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x559
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static iv(C)Z
    .locals 1

    const/16 v0, 0x61

    if-eq p0, v0, :cond_0

    const/16 v0, 0x65

    if-eq p0, v0, :cond_0

    const/16 v0, 0x69

    if-eq p0, v0, :cond_0

    const/16 v0, 0x6f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x75

    if-eq p0, v0, :cond_0

    const/16 v0, 0xfc

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static iw(C)Z
    .locals 1

    const/16 v0, 0x590

    if-le p0, v0, :cond_0

    const/16 v0, 0x5ff

    if-lt p0, v0, :cond_1

    :cond_0
    const v0, 0xfb1d

    if-le p0, v0, :cond_2

    const v0, 0xfb4f

    if-ge p0, v0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static ja(C)Z
    .locals 2

    const/16 v0, 0x3040

    const/16 v1, 0x30ff

    .line 356
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static jv(C)Z
    .locals 2

    const v0, 0xa980

    const v1, 0xa9df

    .line 207
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static kh(C)Z
    .locals 2

    const/16 v0, 0x1780

    const/16 v1, 0x17ff

    .line 315
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static kl(C)Z
    .locals 2

    const v0, 0xa900

    const v1, 0xa92f

    .line 248
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static ko(C)Z
    .locals 2

    const/16 v0, 0x3130

    const/16 v1, 0x318f

    .line 340
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static ko1(C)Z
    .locals 2

    const v0, 0xac00

    const v1, 0xd7a3

    .line 352
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->ko(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static lc(Ljava/lang/String;)I
    .locals 1

    .line 839
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 840
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static lis(C)Z
    .locals 2

    const v0, 0xa4d0

    const v1, 0xa4ff

    .line 182
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static lp(C)Z
    .locals 2

    const/16 v0, 0x20

    const/16 v1, 0x2f

    .line 579
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x3a

    const/16 v1, 0x3f

    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x5b

    const/16 v1, 0x60

    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x7b

    const/16 v1, 0x7e

    .line 580
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static m(I)Z
    .locals 1

    .line 672
    invoke-static {p0}, Lkl/ime/oh/UR;->m1(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->n(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static m1(I)Z
    .locals 1

    int-to-char p0, p0

    .line 681
    invoke-static {p0}, Lkl/ime/oh/Zh;->toPuncCJK(C)C

    move-result p0

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    .line 690
    invoke-static {p0}, Lkl/ime/oh/UR;->m2(I)Z

    move-result p0

    return p0

    :cond_0
    :pswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0xff08
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static m2(I)Z
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const/4 p0, 0x0

    return p0

    :sswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x23 -> :sswitch_0
        0x25 -> :sswitch_0
        0x2a -> :sswitch_0
        0x2b -> :sswitch_0
        0x2d -> :sswitch_0
        0x2f -> :sswitch_0
        0xd7 -> :sswitch_0
        0xf7 -> :sswitch_0
        0xff03 -> :sswitch_0
        0xff05 -> :sswitch_0
        0xff0a -> :sswitch_0
        0xff0b -> :sswitch_0
        0xff0d -> :sswitch_0
        0xff0f -> :sswitch_0
        0xff20 -> :sswitch_0
    .end sparse-switch
.end method

.method static mm(C)Z
    .locals 2

    const v0, 0xabc0

    const v1, 0xabf9

    .line 230
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static mn(C)Z
    .locals 2

    const/16 v0, 0x1800

    const/16 v1, 0x18af

    .line 168
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static my(C)Z
    .locals 2

    const/16 v0, 0x1000

    const/16 v1, 0x109f

    .line 244
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0xaa60

    const v1, 0xaa7b

    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static n(I)Z
    .locals 2

    const/16 v0, 0x30

    const/16 v1, 0x39

    .line 147
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static nko(C)Z
    .locals 2

    const/16 v0, 0x7c0

    const/16 v1, 0x7ff

    .line 196
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static py(C)Z
    .locals 1

    .line 139
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    .line 140
    invoke-static {p0}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0xfc

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static rcs(C)Z
    .locals 2

    .line 656
    invoke-static {p0}, Lkl/ime/oh/UR;->rcs1(C)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x2000

    const v1, 0x9fff

    .line 657
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static rcs1(C)Z
    .locals 1

    .line 665
    invoke-static {p0}, Lkl/ime/oh/UR;->ss1(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->isWordSep(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static si(C)Z
    .locals 2

    const/16 v0, 0xd80

    const/16 v1, 0xdff

    .line 219
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static ss(I)Z
    .locals 1

    .line 378
    invoke-static {p0}, Lkl/ime/oh/UR;->ss1(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->n(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static ss1(I)Z
    .locals 3

    const/16 v0, 0x22

    if-eq p0, v0, :cond_4

    const/16 v0, 0x23

    const/4 v1, 0x1

    if-eq p0, v0, :cond_3

    const/16 v0, 0x26

    if-eq p0, v0, :cond_3

    const/16 v0, 0x27

    if-eq p0, v0, :cond_3

    const/16 v0, 0x2b

    const/4 v2, 0x0

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_0

    const/16 v0, 0x40

    if-eq p0, v0, :cond_3

    const/16 v0, 0x60

    if-eq p0, v0, :cond_3

    const/16 v0, 0xa8

    if-eq p0, v0, :cond_3

    const/16 v0, 0xaf

    if-eq p0, v0, :cond_3

    const/16 v0, 0xb4

    if-eq p0, v0, :cond_3

    const/16 v0, 0x2d8

    if-eq p0, v0, :cond_3

    const/16 v0, 0x2024

    if-eq p0, v0, :cond_3

    const v0, 0xff07

    if-eq p0, v0, :cond_3

    const/16 v0, 0xb7

    if-eq p0, v0, :cond_3

    const/16 v0, 0xb8

    if-eq p0, v0, :cond_3

    const/16 v0, 0x200c

    if-eq p0, v0, :cond_3

    const/16 v0, 0x200d

    if-eq p0, v0, :cond_3

    const/16 v0, 0x1f00

    const/16 v1, 0x1ffe

    .line 419
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0

    :cond_0
    return v2

    .line 416
    :cond_1
    sget-object p0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    if-eqz p0, :cond_2

    sget-object p0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    if-ne p0, v1, :cond_2

    sget-object p0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p0, p0, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p0

    const/16 v0, 0x55

    if-ne p0, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_0
    return v1

    .line 388
    :cond_4
    sget-object p0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v0, 0x7769

    invoke-virtual {p0, v0}, Lkl/ime/oh/LC;->l(I)Z

    move-result p0

    return p0
.end method

.method static su(C)Z
    .locals 2

    const/16 v0, 0x1b80

    const/16 v1, 0x1bbf

    .line 293
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static syr(C)Z
    .locals 2

    const/16 v0, 0x700

    const/16 v1, 0x74f

    .line 175
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static thmy(C)Z
    .locals 2

    const/16 v0, 0xe00

    const/16 v1, 0x109f

    .line 322
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method static ugi(C)Z
    .locals 2

    const/16 v0, 0x1a00

    const/16 v1, 0x1a1f

    .line 286
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0
.end method

.method public static xf1(C)Z
    .locals 1

    .line 644
    invoke-static {p0}, Lkl/ime/oh/UR;->in(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->am(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->mm(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static xf2(C)Z
    .locals 1

    .line 648
    invoke-static {p0}, Lkl/ime/oh/UR;->by(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->my(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->kl(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->su(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->ugi(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->ar(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lkl/ime/oh/UR;->dv(C)Z

    move-result v0

    if-nez v0, :cond_1

    .line 649
    invoke-static {p0}, Lkl/ime/oh/UR;->isRTL(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
