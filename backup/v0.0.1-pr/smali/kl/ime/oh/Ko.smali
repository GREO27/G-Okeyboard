.class public Lkl/ime/oh/Ko;
.super Ljava/lang/Object;
.source "Ko.java"


# static fields
.field static final F:[C

.field static final N1:C = '\u0301'

.field static final N2:C = '\u0302'

.field static cji:Z

.field public static h:Z

.field static nrg:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "\u3131\u3132\u3133\u3134\u3135\u3136\u3137\u3139\u313a\u313b\u313c\u313d\u313e\u313f\u3140\u3141\u3142\u3144\u3145\u3146\u3147\u3148\u314a\u314b\u314c\u314d\u314e"

    .line 892
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lkl/ime/oh/Ko;->F:[C

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a2j(C)C
    .locals 2

    const/16 v0, 0xc0

    const/16 v1, 0xff

    .line 43
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_0

    add-int/lit16 p0, p0, 0x3070

    :cond_0
    int-to-char p0, p0

    return p0
.end method

.method static a2j(Ljava/lang/StringBuilder;I)V
    .locals 3

    .line 34
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 35
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    :goto_0
    if-ge v1, p1, :cond_0

    .line 37
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lkl/ime/oh/Ko;->a2j(C)C

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static h2j(CLjava/lang/StringBuilder;)V
    .locals 5

    .line 922
    invoke-static {p0}, Lkl/ime/oh/H;->IsHangul(C)Z

    move-result v0

    if-eqz v0, :cond_6

    const v0, 0xac00

    sub-int/2addr p0, v0

    int-to-char p0, p0

    .line 924
    div-int/lit16 v0, p0, 0x24c

    rem-int/lit8 v0, v0, 0x13

    invoke-static {v0}, Lkl/ime/oh/Ko;->koI(I)C

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 925
    div-int/lit8 v0, p0, 0x1c

    rem-int/lit8 v0, v0, 0x15

    invoke-static {v0}, Lkl/ime/oh/Ko;->koM(I)C

    move-result v0

    .line 983
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 985
    rem-int/lit8 p0, p0, 0x1c

    if-lez p0, :cond_7

    .line 987
    invoke-static {p0}, Lkl/ime/oh/Ko;->koF(I)C

    move-result p0

    const/16 v0, 0x3132

    const/16 v1, 0x3131

    if-eq p0, v0, :cond_5

    const/16 v0, 0x3133

    const/16 v2, 0x3145

    if-eq p0, v0, :cond_4

    const/16 v0, 0x3135

    const/16 v3, 0x3134

    if-eq p0, v0, :cond_3

    const/16 v0, 0x3136

    const/16 v4, 0x314e

    if-eq p0, v0, :cond_2

    const/16 v0, 0x3144

    const/16 v3, 0x3142

    if-eq p0, v0, :cond_1

    const/16 v0, 0x3146

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3139

    packed-switch p0, :pswitch_data_0

    .line 991
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 1034
    :pswitch_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1035
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1030
    :pswitch_1
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p0, 0x314d

    .line 1031
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1026
    :pswitch_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p0, 0x314c

    .line 1027
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1022
    :pswitch_3
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1023
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1018
    :pswitch_4
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1019
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1014
    :pswitch_5
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p0, 0x3141

    .line 1015
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1010
    :pswitch_6
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1011
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1042
    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1043
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1038
    :cond_1
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1039
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1006
    :cond_2
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1007
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1002
    :cond_3
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p0, 0x3148

    .line 1003
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 998
    :cond_4
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 999
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 994
    :cond_5
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 995
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1049
    :cond_6
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_7
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x313a
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static ime(Ljava/lang/StringBuilder;I)Ljava/lang/CharSequence;
    .locals 0

    .line 48
    invoke-static {p0, p1}, Lkl/ime/oh/Ko;->koIme1(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 49
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    invoke-static {p0, p1}, Lkl/ime/oh/Ko;->koIme2(Ljava/lang/StringBuilder;I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method private static isKoF(C)I
    .locals 3

    const/16 v0, 0x1e

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    const/16 v1, 0x314e

    const/16 v2, 0x3131

    .line 806
    invoke-static {p0, v2, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v1

    if-eqz v1, :cond_0

    sub-int/2addr p0, v2

    aget p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0

    nop

    :array_0
    .array-data 4
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        -0x1
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        -0x1
        0x12
        0x13
        0x14
        0x15
        0x16
        -0x1
        0x17
        0x18
        0x19
        0x1a
        0x1b
    .end array-data
.end method

.method private static isKoI(C)I
    .locals 3

    const/16 v0, 0x1e

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    const/16 v1, 0x314e

    const/16 v2, 0x3131

    .line 792
    invoke-static {p0, v2, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v1

    if-eqz v1, :cond_0

    sub-int/2addr p0, v2

    aget p0, v0, p0

    goto :goto_0

    :cond_0
    const/16 v0, 0x1112

    const/16 v1, 0x1100

    invoke-static {p0, v1, v0}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_1

    sub-int/2addr p0, v1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    :goto_0
    return p0

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        -0x1
        0x2
        -0x1
        -0x1
        0x3
        0x4
        0x5
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x6
        0x7
        0x8
        -0x1
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
    .end array-data
.end method

.method private static isKoM(C)I
    .locals 3

    const/16 v0, 0x15

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    const/16 v1, 0x3163

    const/16 v2, 0x314f

    .line 799
    invoke-static {p0, v2, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v1

    if-eqz v1, :cond_0

    sub-int/2addr p0, v2

    aget p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
    .end array-data
.end method

.method private static ko2A(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 864
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 868
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 870
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3, v1}, Lkl/ime/oh/Ko;->ko2A(CLjava/lang/StringBuilder;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 873
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ko2A(CLjava/lang/StringBuilder;)V
    .locals 1

    .line 904
    invoke-static {p0}, Lkl/ime/oh/UR;->ko(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 906
    invoke-static {p0}, Lkl/ime/oh/Ko;->koB(C)C

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 907
    :cond_0
    invoke-static {p0}, Lkl/ime/oh/H;->IsHangul(C)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0xac00

    sub-int/2addr p0, v0

    int-to-char p0, p0

    .line 909
    div-int/lit16 v0, p0, 0x24c

    rem-int/lit8 v0, v0, 0x13

    invoke-static {v0}, Lkl/ime/oh/Ko;->koI(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/Ko;->koB(C)C

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 910
    div-int/lit8 v0, p0, 0x1c

    rem-int/lit8 v0, v0, 0x15

    invoke-static {v0}, Lkl/ime/oh/Ko;->koM(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/Ko;->koB(C)C

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 911
    rem-int/lit8 p0, p0, 0x1c

    if-lez p0, :cond_1

    .line 913
    invoke-static {p0}, Lkl/ime/oh/Ko;->koF(I)C

    move-result p0

    invoke-static {p0}, Lkl/ime/oh/Ko;->koB(C)C

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    return-void
.end method

.method private static koB(C)C
    .locals 0

    add-int/lit16 p0, p0, -0x3070

    int-to-char p0, p0

    return p0
.end method

.method private static koDC(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0xc2

    if-eq p0, v0, :cond_5

    const/16 v0, 0xc3

    if-eq p0, v0, :cond_4

    const/16 v0, 0xc5

    if-eq p0, v0, :cond_3

    const/16 v0, 0xc6

    if-eq p0, v0, :cond_2

    const/16 v0, 0xd4

    if-eq p0, v0, :cond_1

    const/16 v0, 0xd6

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    :pswitch_0
    const-string p0, "\u00c9\u00de"

    return-object p0

    :pswitch_1
    const-string p0, "\u00c9\u00dd"

    return-object p0

    :pswitch_2
    const-string p0, "\u00c9\u00dc"

    return-object p0

    :pswitch_3
    const-string p0, "\u00c9\u00d5"

    return-object p0

    :pswitch_4
    const-string p0, "\u00c9\u00d2"

    return-object p0

    :pswitch_5
    const-string p0, "\u00c9\u00d1"

    return-object p0

    :pswitch_6
    const-string p0, "\u00c9\u00c1"

    return-object p0

    :cond_0
    const-string p0, "\u00d5\u00d5"

    return-object p0

    :cond_1
    const-string p0, "\u00d2\u00d5"

    return-object p0

    :cond_2
    const-string p0, "\u00c4\u00de"

    return-object p0

    :cond_3
    const-string p0, "\u00c4\u00d8"

    return-object p0

    :cond_4
    const-string p0, "\u00c1\u00d5"

    return-object p0

    :cond_5
    const-string p0, "\u00c1\u00c1"

    return-object p0

    :pswitch_data_0
    .packed-switch 0xca
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static koF(I)C
    .locals 1

    sget-object v0, Lkl/ime/oh/Ko;->F:[C

    add-int/lit8 p0, p0, -0x1

    .line 895
    aget-char p0, v0, p0

    return p0
.end method

.method private static koI(I)C
    .locals 1

    const-string v0, "\u3131\u3132\u3134\u3137\u3138\u3139\u3141\u3142\u3143\u3145\u3146\u3147\u3148\u3149\u314a\u314b\u314c\u314d\u314e"

    .line 879
    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0
.end method

.method private static koIme1(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    :goto_0
    const/4 v2, 0x1

    if-le v1, v2, :cond_44

    add-int/lit8 v3, v1, -0x2

    .line 57
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    add-int/lit8 v5, v1, -0x1

    .line 58
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v5

    const/4 v6, 0x2

    const/4 v7, -0x1

    if-le v1, v6, :cond_0

    add-int/lit8 v6, v1, -0x3

    .line 62
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v8

    .line 63
    invoke-static {v8}, Lkl/ime/oh/Ko;->isKoI(C)I

    move-result v8

    .line 64
    invoke-static {v4}, Lkl/ime/oh/Ko;->isKoM(C)I

    move-result v9

    .line 65
    invoke-static {v5}, Lkl/ime/oh/Ko;->isKoF(C)I

    move-result v10

    if-eq v8, v7, :cond_0

    if-eq v9, v7, :cond_0

    if-eq v10, v7, :cond_0

    mul-int/lit16 v8, v8, 0x24c

    mul-int/lit8 v9, v9, 0x1c

    add-int/2addr v8, v9

    add-int/2addr v8, v10

    const v2, 0xac00

    add-int/2addr v8, v2

    int-to-char v2, v8

    .line 68
    invoke-static {v2}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v6, v1, v2}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual/range {p0 .. p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    goto :goto_0

    .line 77
    :cond_0
    invoke-static {v4}, Lkl/ime/oh/Ko;->isKoI(C)I

    move-result v6

    .line 78
    invoke-static {v5}, Lkl/ime/oh/Ko;->isKoM(C)I

    move-result v8

    if-eq v6, v7, :cond_1

    if-eq v8, v7, :cond_1

    mul-int/lit16 v6, v6, 0x24c

    mul-int/lit8 v8, v8, 0x1c

    add-int/2addr v6, v8

    const v8, 0xac00

    add-int/2addr v6, v8

    int-to-char v6, v6

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    if-nez v6, :cond_42

    const/16 v8, 0x3132

    const/16 v9, 0x3131

    const/16 v12, 0x301

    const/16 v13, 0x302

    if-eq v4, v9, :cond_3e

    if-eq v4, v8, :cond_3c

    const/16 v14, 0x3134

    if-eq v4, v14, :cond_38

    const/16 v14, 0x315a

    const/16 v15, 0x3153

    const/16 v8, 0x3163

    if-eq v4, v14, :cond_37

    const/16 v14, 0x315f

    const/16 v16, 0x315e

    if-eq v4, v14, :cond_36

    const/16 v14, 0x3161

    const/16 v9, 0x315d

    const/16 v7, 0x315c

    const/16 v10, 0x318d

    if-eq v4, v14, :cond_34

    const/16 v14, 0x3150

    if-eq v4, v8, :cond_32

    const/16 v2, 0x3157

    const/16 v11, 0x3154

    if-eq v4, v10, :cond_31

    if-eq v4, v2, :cond_29

    const/16 v2, 0x3158

    if-eq v4, v2, :cond_37

    if-eq v4, v7, :cond_24

    if-eq v4, v9, :cond_36

    packed-switch v4, :pswitch_data_0

    packed-switch v4, :pswitch_data_1

    packed-switch v4, :pswitch_data_2

    packed-switch v4, :pswitch_data_3

    goto/16 :goto_12

    :pswitch_0
    if-eq v5, v12, :cond_3

    if-eq v5, v13, :cond_3

    if-eq v5, v8, :cond_3

    goto/16 :goto_12

    :pswitch_1
    if-eq v5, v12, :cond_3

    if-eq v5, v13, :cond_3

    if-eq v5, v11, :cond_3

    goto/16 :goto_12

    :pswitch_2
    if-eq v5, v12, :cond_4

    if-eq v5, v13, :cond_4

    if-eq v5, v15, :cond_4

    if-eq v5, v11, :cond_3

    if-eq v5, v8, :cond_2

    goto/16 :goto_12

    :cond_2
    const/16 v6, 0x3154

    goto/16 :goto_12

    :cond_3
    :goto_2
    const/16 v6, 0x3156

    goto/16 :goto_12

    :cond_4
    :goto_3
    const/16 v6, 0x3155

    goto/16 :goto_12

    :pswitch_3
    if-eq v5, v12, :cond_5

    if-eq v5, v13, :cond_5

    if-eq v5, v8, :cond_5

    goto/16 :goto_12

    :cond_5
    const/16 v6, 0x3152

    goto/16 :goto_12

    :pswitch_4
    if-eq v5, v12, :cond_5

    if-eq v5, v13, :cond_5

    if-eq v5, v14, :cond_5

    goto/16 :goto_12

    :pswitch_5
    if-eq v5, v12, :cond_9

    if-eq v5, v13, :cond_9

    if-eq v5, v8, :cond_8

    if-eq v5, v10, :cond_9

    packed-switch v5, :pswitch_data_4

    goto/16 :goto_12

    :pswitch_6
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_42

    goto :goto_2

    :pswitch_7
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_42

    goto :goto_3

    :pswitch_8
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_6

    const/16 v14, 0x3154

    goto :goto_4

    :cond_6
    const/16 v14, 0x3152

    :goto_4
    move v6, v14

    goto/16 :goto_12

    :pswitch_9
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_7

    goto :goto_5

    :cond_7
    const/16 v15, 0x3151

    :goto_5
    move v6, v15

    goto/16 :goto_12

    :cond_8
    const/16 v6, 0x3150

    goto/16 :goto_12

    :cond_9
    const/16 v2, 0x3151

    const/16 v6, 0x3151

    goto/16 :goto_12

    :pswitch_a
    if-eq v5, v12, :cond_21

    if-eq v5, v13, :cond_a

    goto/16 :goto_a

    :cond_a
    const/16 v4, 0x3147

    goto/16 :goto_b

    :pswitch_b
    if-eq v5, v12, :cond_c

    if-eq v5, v13, :cond_b

    goto/16 :goto_12

    :cond_b
    const/16 v6, 0x3141

    goto/16 :goto_12

    :cond_c
    const/16 v6, 0x3143

    goto/16 :goto_12

    :pswitch_c
    if-eq v5, v12, :cond_21

    if-eq v5, v13, :cond_d

    goto/16 :goto_a

    :cond_d
    const/16 v4, 0x3134

    goto/16 :goto_b

    :pswitch_d
    if-eq v5, v12, :cond_f

    if-eq v5, v13, :cond_e

    goto/16 :goto_12

    :cond_e
    const/16 v6, 0x3131

    goto/16 :goto_12

    :cond_f
    :goto_6
    const/16 v6, 0x3132

    goto/16 :goto_12

    :pswitch_e
    if-eq v5, v12, :cond_11

    if-eq v5, v13, :cond_10

    goto/16 :goto_12

    :cond_10
    const/16 v6, 0x3145

    goto/16 :goto_12

    :cond_11
    const/16 v6, 0x3149

    goto/16 :goto_12

    :pswitch_f
    if-eq v5, v12, :cond_13

    if-eq v5, v13, :cond_12

    goto/16 :goto_12

    :cond_12
    :goto_7
    const/16 v6, 0x3146

    goto/16 :goto_12

    :cond_13
    :goto_8
    const/16 v6, 0x3148

    goto/16 :goto_12

    :pswitch_10
    if-eq v5, v12, :cond_11

    if-eq v5, v13, :cond_14

    goto/16 :goto_12

    :cond_14
    const/16 v6, 0x314a

    goto/16 :goto_12

    :pswitch_11
    if-eq v5, v12, :cond_21

    if-eq v5, v13, :cond_15

    goto/16 :goto_a

    :cond_15
    const/16 v4, 0x314e

    goto/16 :goto_b

    :pswitch_12
    if-eq v5, v12, :cond_10

    if-eq v5, v13, :cond_11

    goto/16 :goto_12

    :pswitch_13
    if-eq v5, v12, :cond_18

    if-eq v5, v13, :cond_17

    const/16 v2, 0x3145

    if-eq v5, v2, :cond_16

    goto/16 :goto_12

    .line 362
    :cond_16
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v2, v2, Lkl/ime/oh/K$MT;->b:B

    const/4 v4, 0x1

    if-eq v2, v4, :cond_42

    const/4 v2, 0x3

    if-lt v1, v2, :cond_42

    add-int/lit8 v2, v1, -0x3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lkl/ime/oh/Ko;->isKoM(C)I

    move-result v2

    const/4 v4, -0x1

    if-eq v4, v2, :cond_42

    goto :goto_9

    :cond_17
    const/16 v2, 0x3148

    goto :goto_8

    :cond_18
    :goto_9
    const/16 v2, 0x3146

    goto :goto_7

    :pswitch_14
    if-eq v5, v12, :cond_1a

    if-eq v5, v13, :cond_19

    goto/16 :goto_12

    :cond_19
    const/16 v6, 0x314d

    goto/16 :goto_12

    :cond_1a
    const/16 v6, 0x3142

    goto/16 :goto_12

    :pswitch_15
    if-eq v5, v12, :cond_c

    if-eq v5, v13, :cond_19

    const/16 v2, 0x3145

    if-eq v5, v2, :cond_1b

    goto/16 :goto_12

    :cond_1b
    const/16 v6, 0x3144

    goto/16 :goto_12

    :pswitch_16
    if-eq v5, v12, :cond_c

    if-eq v5, v13, :cond_1a

    goto/16 :goto_12

    :pswitch_17
    if-eq v5, v12, :cond_21

    if-eq v5, v13, :cond_21

    const/16 v2, 0x3131

    if-eq v5, v2, :cond_1f

    const/16 v2, 0x3145

    if-eq v5, v2, :cond_1e

    const/16 v2, 0x3141

    if-eq v5, v2, :cond_1d

    const/16 v2, 0x3142

    if-eq v5, v2, :cond_1c

    packed-switch v5, :pswitch_data_5

    goto :goto_a

    :pswitch_18
    const/16 v4, 0x3140

    goto :goto_b

    :pswitch_19
    const/16 v4, 0x313f

    goto :goto_b

    :pswitch_1a
    const/16 v4, 0x313e

    goto :goto_b

    :cond_1c
    const/16 v4, 0x313c

    goto :goto_b

    :cond_1d
    const/16 v4, 0x313b

    goto :goto_b

    :cond_1e
    const/16 v4, 0x313d

    goto :goto_b

    :cond_1f
    const/16 v4, 0x313a

    goto :goto_b

    :pswitch_1b
    if-eq v5, v12, :cond_20

    if-eq v5, v13, :cond_21

    :goto_a
    move v4, v6

    goto :goto_b

    :cond_20
    const/16 v4, 0x3137

    :cond_21
    :goto_b
    move v6, v4

    goto/16 :goto_12

    :pswitch_1c
    if-eq v5, v12, :cond_23

    if-eq v5, v13, :cond_22

    goto/16 :goto_12

    :cond_22
    const/16 v6, 0x314c

    goto/16 :goto_12

    :cond_23
    const/16 v6, 0x3138

    goto/16 :goto_12

    :cond_24
    if-eq v5, v13, :cond_28

    if-eq v5, v7, :cond_28

    if-eq v5, v8, :cond_27

    if-eq v5, v10, :cond_28

    packed-switch v5, :pswitch_data_6

    goto/16 :goto_12

    :cond_25
    :goto_c
    :pswitch_1d
    const/16 v6, 0x315e

    goto/16 :goto_12

    :cond_26
    :goto_d
    :pswitch_1e
    const/16 v6, 0x315d

    goto/16 :goto_12

    :pswitch_1f
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_42

    goto :goto_c

    :cond_27
    :goto_e
    const/16 v6, 0x315f

    goto/16 :goto_12

    .line 403
    :cond_28
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v2}, Lkl/ime/oh/L;->koF()Z

    move-result v2

    if-nez v2, :cond_42

    :goto_f
    const/16 v2, 0x3160

    const/16 v6, 0x3160

    goto/16 :goto_12

    :cond_29
    if-eq v5, v12, :cond_30

    if-eq v5, v13, :cond_30

    const/16 v2, 0x314f

    if-eq v5, v2, :cond_2f

    if-eq v5, v14, :cond_2d

    if-eq v5, v8, :cond_2c

    packed-switch v5, :pswitch_data_7

    goto/16 :goto_12

    :pswitch_20
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_42

    goto :goto_f

    :pswitch_21
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_42

    goto :goto_e

    :pswitch_22
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_42

    goto :goto_c

    :pswitch_23
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_42

    goto :goto_d

    :pswitch_24
    sget-boolean v2, Lkl/ime/oh/Ko;->nrg:Z

    if-eqz v2, :cond_2b

    :cond_2a
    const/16 v6, 0x315c

    goto/16 :goto_12

    .line 459
    :cond_2b
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v2}, Lkl/ime/oh/L;->koF()Z

    move-result v2

    if-nez v2, :cond_42

    goto :goto_10

    :cond_2c
    :pswitch_25
    const/16 v6, 0x315a

    goto/16 :goto_12

    :cond_2d
    const/16 v2, 0x3159

    :cond_2e
    const/16 v6, 0x3159

    goto/16 :goto_12

    :cond_2f
    const/16 v2, 0x3158

    const/16 v6, 0x3158

    goto/16 :goto_12

    :cond_30
    :goto_10
    const/16 v2, 0x315b

    const/16 v6, 0x315b

    goto/16 :goto_12

    :cond_31
    if-eq v5, v15, :cond_4

    if-eq v5, v11, :cond_3

    if-eq v5, v2, :cond_30

    packed-switch v5, :pswitch_data_8

    goto/16 :goto_12

    :pswitch_26
    const/16 v6, 0x3153

    goto/16 :goto_12

    :pswitch_27
    const/16 v6, 0x3157

    goto/16 :goto_12

    :cond_32
    if-eq v5, v12, :cond_8

    if-eq v5, v13, :cond_8

    if-eq v5, v15, :cond_8

    const/16 v2, 0x3155

    if-eq v5, v2, :cond_5

    if-eq v5, v10, :cond_33

    goto/16 :goto_12

    :cond_33
    const/16 v6, 0x314f

    goto/16 :goto_12

    :cond_34
    if-eq v5, v12, :cond_35

    if-eq v5, v13, :cond_35

    if-eq v5, v15, :cond_27

    if-eq v5, v8, :cond_35

    if-eq v5, v10, :cond_2a

    const/16 v2, 0x3155

    if-eq v5, v2, :cond_26

    const/16 v2, 0x3156

    if-eq v5, v2, :cond_25

    goto/16 :goto_12

    :cond_35
    const/16 v6, 0x3162

    goto :goto_12

    :cond_36
    if-eq v5, v12, :cond_25

    if-eq v5, v13, :cond_25

    if-eq v5, v8, :cond_25

    goto :goto_12

    :cond_37
    if-eq v5, v15, :cond_2e

    if-eq v5, v8, :cond_2e

    goto :goto_12

    :cond_38
    if-eq v5, v12, :cond_23

    if-eq v5, v13, :cond_3b

    const/16 v2, 0x3148

    if-eq v5, v2, :cond_3a

    const/16 v2, 0x314e

    if-eq v5, v2, :cond_39

    goto :goto_12

    :cond_39
    const/16 v6, 0x3136

    goto :goto_12

    :cond_3a
    const/16 v6, 0x3135

    goto :goto_12

    :cond_3b
    const/16 v6, 0x3137

    goto :goto_12

    :cond_3c
    if-eq v5, v12, :cond_e

    if-eq v5, v13, :cond_3d

    goto :goto_12

    :cond_3d
    :goto_11
    const/16 v6, 0x314b

    goto :goto_12

    :cond_3e
    if-eq v5, v12, :cond_f

    if-eq v5, v13, :cond_41

    const/16 v2, 0x3131

    if-eq v5, v2, :cond_40

    const/16 v2, 0x3145

    if-eq v5, v2, :cond_3f

    goto :goto_12

    :cond_3f
    const/16 v2, 0x3133

    const/16 v6, 0x3133

    goto :goto_12

    :cond_40
    const/4 v2, 0x3

    if-lt v1, v2, :cond_42

    add-int/lit8 v2, v1, -0x3

    .line 270
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lkl/ime/oh/Ko;->isKoM(C)I

    move-result v2

    const/4 v4, -0x1

    if-eq v4, v2, :cond_42

    goto/16 :goto_6

    :cond_41
    const/16 v2, 0x314b

    goto :goto_11

    :cond_42
    :goto_12
    if-eqz v6, :cond_43

    .line 603
    invoke-static {v6}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v1, v2}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 605
    invoke-virtual/range {p0 .. p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    goto/16 :goto_0

    :cond_43
    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_0

    :cond_44
    return-object v0

    :pswitch_data_0
    .packed-switch 0x3137
        :pswitch_1c
        :pswitch_1b
        :pswitch_17
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3141
        :pswitch_16
        :pswitch_15
        :pswitch_14
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x3145
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x3153
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x314f
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x314c
        :pswitch_1a
        :pswitch_19
        :pswitch_18
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x3152
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x3157
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x3161
        :pswitch_27
        :pswitch_25
        :pswitch_26
    .end packed-switch
.end method

.method private static koIme2(Ljava/lang/StringBuilder;I)Ljava/lang/CharSequence;
    .locals 14

    :goto_0
    const/4 v0, 0x1

    if-le p1, v0, :cond_27

    add-int/lit8 v1, p1, -0x2

    .line 620
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    add-int/lit8 v3, p1, -0x1

    .line 621
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    const v4, 0xae4b

    const v5, 0xac00

    const/16 v6, 0x1100

    const/4 v7, 0x0

    if-eq v2, v6, :cond_22

    const v6, 0xb52f

    const v8, 0xb2e4

    const/16 v9, 0x1103

    if-eq v2, v9, :cond_1f

    const v9, 0xbe5f

    const v10, 0xbc14

    const/16 v11, 0x1107

    const/16 v12, 0x314d

    const/16 v13, 0x3143

    if-eq v2, v11, :cond_1c

    const/16 v11, 0x1109

    if-eq v2, v11, :cond_1a

    const/16 v11, 0x110c

    if-eq v2, v11, :cond_18

    const/16 v11, 0x3131

    if-eq v2, v11, :cond_14

    const/16 v4, 0x3137

    if-eq v2, v4, :cond_10

    const/16 v4, 0x3142

    if-eq v2, v4, :cond_a

    const/16 v4, 0x3145

    if-eq v2, v4, :cond_6

    const/16 v4, 0x3147

    if-eq v2, v4, :cond_4

    const/16 v4, 0x3148

    if-eq v2, v4, :cond_0

    goto/16 :goto_7

    :cond_0
    if-eq v3, v4, :cond_1

    const v0, 0xc790

    const v2, 0xc9db

    .line 658
    invoke-static {v3, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    goto/16 :goto_6

    :cond_1
    sget-boolean v2, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v2, :cond_2

    const/16 v0, 0x314a

    const/16 v7, 0x314a

    goto/16 :goto_7

    .line 655
    :cond_2
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v2, v2, Lkl/ime/oh/K$MT;->b:B

    if-ne v2, v0, :cond_3

    goto/16 :goto_7

    :cond_3
    const/16 v0, 0x3149

    goto/16 :goto_5

    :cond_4
    if-eq v3, v4, :cond_5

    goto/16 :goto_7

    :cond_5
    sget-boolean v0, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v0, :cond_25

    const/16 v7, 0x3141

    goto/16 :goto_7

    :cond_6
    if-eq v3, v4, :cond_7

    const v0, 0xc0ac

    const v2, 0xc2f7

    .line 724
    invoke-static {v3, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    goto/16 :goto_6

    :cond_7
    sget-boolean v2, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v2, :cond_8

    :goto_1
    const/16 v0, 0x314e

    const/16 v7, 0x314e

    goto/16 :goto_7

    .line 721
    :cond_8
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v2, v2, Lkl/ime/oh/K$MT;->b:B

    if-ne v2, v0, :cond_9

    goto/16 :goto_7

    :cond_9
    const/16 v0, 0x3146

    const/16 v7, 0x3146

    goto/16 :goto_7

    :cond_a
    if-eq v3, v4, :cond_e

    if-eq v3, v13, :cond_d

    if-eq v3, v12, :cond_b

    .line 636
    invoke-static {v3, v10, v9}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    goto/16 :goto_6

    :cond_b
    sget-boolean v0, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v0, :cond_25

    :cond_c
    const/16 v7, 0x3143

    goto/16 :goto_7

    :cond_d
    sget-boolean v0, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v0, :cond_25

    const/16 v7, 0x3142

    goto/16 :goto_7

    :cond_e
    sget-boolean v2, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v2, :cond_f

    :goto_2
    const/16 v7, 0x314d

    goto/16 :goto_7

    .line 633
    :cond_f
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v2, v2, Lkl/ime/oh/K$MT;->b:B

    if-ne v2, v0, :cond_c

    goto/16 :goto_7

    :cond_10
    if-eq v3, v4, :cond_11

    .line 680
    invoke-static {v3, v8, v6}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    goto/16 :goto_6

    :cond_11
    sget-boolean v2, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v2, :cond_12

    :goto_3
    const/16 v0, 0x314c

    const/16 v7, 0x314c

    goto/16 :goto_7

    .line 677
    :cond_12
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v2, v2, Lkl/ime/oh/K$MT;->b:B

    if-ne v2, v0, :cond_13

    goto/16 :goto_7

    :cond_13
    const/16 v0, 0x3138

    const/16 v7, 0x3138

    goto/16 :goto_7

    :cond_14
    if-eq v3, v11, :cond_15

    .line 702
    invoke-static {v3, v5, v4}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    goto/16 :goto_6

    :cond_15
    sget-boolean v2, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v2, :cond_16

    :goto_4
    const/16 v0, 0x314b

    const/16 v7, 0x314b

    goto/16 :goto_7

    .line 699
    :cond_16
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v2, v2, Lkl/ime/oh/K$MT;->b:B

    if-ne v2, v0, :cond_17

    goto/16 :goto_7

    :cond_17
    const/16 v0, 0x3132

    const/16 v7, 0x3132

    goto/16 :goto_7

    :cond_18
    if-eq v3, v11, :cond_19

    const v0, 0xc790

    const v2, 0xc9db

    .line 669
    invoke-static {v3, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_6

    :cond_19
    :goto_5
    const/16 v7, 0x3149

    goto/16 :goto_7

    :cond_1a
    if-eq v3, v11, :cond_1b

    const v0, 0xc0ac

    const v2, 0xc2f7

    .line 735
    invoke-static {v3, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_6

    :cond_1b
    sget-boolean v0, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v0, :cond_9

    goto/16 :goto_1

    :cond_1c
    if-eq v3, v11, :cond_1d

    .line 647
    invoke-static {v3, v10, v9}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_6

    :cond_1d
    sget-boolean v2, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v2, :cond_1e

    goto/16 :goto_2

    .line 644
    :cond_1e
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v2, v2, Lkl/ime/oh/K$MT;->b:B

    if-ne v2, v0, :cond_c

    goto :goto_7

    :cond_1f
    if-eq v3, v9, :cond_20

    .line 691
    invoke-static {v3, v8, v6}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_6

    :cond_20
    sget-boolean v2, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v2, :cond_21

    goto/16 :goto_3

    .line 688
    :cond_21
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v2, v2, Lkl/ime/oh/K$MT;->b:B

    if-ne v2, v0, :cond_13

    goto :goto_7

    :cond_22
    if-eq v3, v6, :cond_23

    .line 713
    invoke-static {v3, v5, v4}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_25

    :goto_6
    add-int/lit16 v3, v3, 0x24c

    int-to-char v7, v3

    goto :goto_7

    :cond_23
    sget-boolean v2, Lkl/ime/oh/Ko;->cji:Z

    if-eqz v2, :cond_24

    goto :goto_4

    .line 710
    :cond_24
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte v2, v2, Lkl/ime/oh/K$MT;->b:B

    if-ne v2, v0, :cond_17

    :cond_25
    :goto_7
    if-eqz v7, :cond_26

    .line 750
    invoke-static {v7}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, p1, v0}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 752
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    goto/16 :goto_0

    :cond_26
    add-int/lit8 p1, p1, -0x1

    goto/16 :goto_0

    :cond_27
    return-object p0
.end method

.method private static koM(I)C
    .locals 1

    const-string v0, "\u314f\u3150\u3151\u3152\u3153\u3154\u3155\u3156\u3157\u3158\u3159\u315a\u315b\u315c\u315d\u315e\u315f\u3160\u3161\u3162\u3163"

    .line 885
    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0
.end method

.method public static kogs(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 811
    invoke-static {p0}, Lkl/ime/oh/Ko;->ko2A(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 813
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 815
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lkl/ime/oh/Ko;->koDC(C)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x2

    .line 816
    :goto_0
    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 817
    aput-object p0, v3, v4

    if-eqz v2, :cond_2

    .line 819
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v1

    :cond_2
    return-object v3

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method
