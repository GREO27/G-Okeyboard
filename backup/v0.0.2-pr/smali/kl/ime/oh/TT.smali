.class public Lkl/ime/oh/TT;
.super Ljava/lang/Object;
.source "TT.java"


# static fields
.field private static final USD:[C

.field static final ca:[Ljava/lang/String;

.field private static final sc:[C

.field private static final usd:[C


# direct methods
.method static constructor <clinit>()V
    .locals 26

    const-string v0, "\u15e9\u15c5\u1555\u1554\u1556\u1402\u1430\u1431\u1432\u143d\u143e\u143f\u15c5\u15cb\u15d7"

    const-string v1, "\u15f7\u15f8\u15f9\u15fa\u15fd\u15fe\u15ff"

    const-string v2, "\u1462\u1461\u1462\u1463\u1464\u1465\u1645"

    const-string v3, "\u15de\u15df\u15ec\u15e0\u15e4\u15e5\u15e6"

    const-string v4, "\u15f4\u14ec\u156e"

    const-string v5, "\u15b4\u14ae\u14af\u15bc"

    const-string v6, "\uff27"

    const-string v7, "\u157c"

    const-string v8, "\uff29"

    const-string v9, "\u148f\u15bd\u1491"

    const-string v10, "\uff2b"

    const-string v11, "\u14aa\u14ab\u1602\u149d\u14b6\u14b7\u14b8\u14b9\u14ba"

    const-string v12, "\u15f0\u163b\u164f\u15fc"

    const-string v13, "\u144d\u162f\u144e\u144f\u1459\u145a\u145b\u145c\u161e\u160f\u1560\u1561\u156c"

    const-string v14, "\u15dc"

    const-string v15, "\u146d\u146c\u146e\u1476\u1477\u1478\u1479"

    const-string v16, "\u1597\u1474\u1475"

    const-string v17, "\u1587\u1494\u1495\u1496\u1497"

    const-string v18, "\uff33"

    const-string v19, "T"

    const-string v20, "\u144c\u160e\u162e\u1640\u1648\u156b"

    const-string v21, "\u142f\u143a\u143b"

    const-string v22, "\u15ef\u163a\u15fb\u164e\u1654\u1661"

    const-string v23, "\u166d"

    const-string v24, "\uff39"

    const-string v25, "\u1646"

    .line 14
    filled-new-array/range {v0 .. v25}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/TT;->ca:[Ljava/lang/String;

    const/16 v0, 0x1a

    new-array v1, v0, [C

    fill-array-data v1, :array_0

    sput-object v1, Lkl/ime/oh/TT;->USD:[C

    new-array v1, v0, [C

    fill-array-data v1, :array_1

    sput-object v1, Lkl/ime/oh/TT;->usd:[C

    new-array v0, v0, [C

    fill-array-data v0, :array_2

    sput-object v0, Lkl/ime/oh/TT;->sc:[C

    return-void

    :array_0
    .array-data 2
        0x2200s
        0x42s
        0x2183s
        0x44s
        0x18es
        0x2132s
        0x2141s
        0x48s
        0x49s
        0x17fs
        0x29es
        0x2142s
        0x57s
        0x1d0es
        0x4fs
        0x500s
        0x38cs
        0x1d1as
        0x53s
        0x22a5s
        0x6es
        0x1d27s
        0x4ds
        0x58s
        0x2144s
        0x5as
    .end array-data

    :array_1
    .array-data 2
        0x250s
        0x71s
        0x254s
        0x70s
        0x4d9s
        0x25fs
        0x183s
        0x265s
        0x131s
        0x27es
        0x29es
        0x6cs
        0x26fs
        0x75s
        0x6fs
        0x64s
        0x62s
        0x279s
        0x73s
        0x287s
        0x6es
        0x28cs
        0x28ds
        0x78s
        0x28es
        0x7as
    .end array-data

    :array_2
    .array-data 2
        0x1d00s
        0x299s
        0x1d04s
        0x1d05s
        0x1d07s
        -0x58d0s
        0x262s
        0x29cs
        0x26as
        0x1d0as
        0x1d0bs
        0x29fs
        0x1d0ds
        0x274s
        0x1d0fs
        0x1d18s
        0x1ebs
        0x280s
        0x73s
        0x1d1bs
        0x1d1cs
        0x1d20s
        0x1d21s
        0x78s
        0x28fs
        0x1d22s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a_b(CLjava/lang/StringBuilder;Ljava/lang/CharSequence;)V
    .locals 4

    const/4 v0, 0x0

    if-nez p2, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 721
    :cond_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    :goto_1
    if-ge v0, v1, :cond_3

    .line 725
    invoke-interface {p2, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v3, 0x20

    if-ne v2, v3, :cond_2

    if-lez v0, :cond_2

    add-int/lit8 v2, v0, -0x1

    .line 727
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x3000

    .line 728
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 730
    :cond_2
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 731
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private static bc(Ljava/lang/StringBuilder;CCC)V
    .locals 1

    const/16 v0, 0x20

    if-eq p1, v0, :cond_6

    const/16 v0, 0x21

    if-eq p1, v0, :cond_5

    const/16 v0, 0x2c

    if-eq p1, v0, :cond_4

    const/16 v0, 0x2e

    if-eq p1, v0, :cond_3

    const/16 v0, 0x3f

    if-eq p1, v0, :cond_2

    const/16 v0, 0x266a

    if-eq p1, v0, :cond_1

    .line 868
    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    .line 869
    invoke-static {p1}, Lkl/ime/oh/UR;->ABC(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 870
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/2addr p3, p1

    add-int/lit8 p3, p3, -0x41

    int-to-char p1, p3

    .line 873
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 875
    :cond_0
    invoke-static {p1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string p1, "\ud83c\udfb5"

    .line 859
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    const-string p1, "\u2754"

    .line 853
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const-string p1, "\ud83d\udd38"

    .line 862
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    const-string p1, "\ud83d\udd3c"

    .line 865
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    const-string p1, "\u2755"

    .line 856
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_6
    const-string p1, "\u3000"

    .line 850
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    return-void
.end method

.method static bc(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 838
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    .line 842
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lkl/ime/oh/BinaryDictionary;->toAccentLessSafe(I)I

    move-result v3

    int-to-char v3, v3

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/4 v5, 0x1

    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {p0, v3, v4, v5}, Lkl/ime/oh/TT;->bc(Ljava/lang/StringBuilder;CCC)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private static big(Ljava/lang/StringBuilder;C)V
    .locals 1

    const/16 v0, 0x20

    if-eq p1, v0, :cond_6

    const/16 v0, 0x21

    if-eq p1, v0, :cond_5

    const/16 v0, 0x2c

    if-eq p1, v0, :cond_4

    const/16 v0, 0x2e

    if-eq p1, v0, :cond_3

    const/16 v0, 0x3f

    if-eq p1, v0, :cond_2

    const/16 v0, 0x266a

    if-eq p1, v0, :cond_1

    .line 823
    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    .line 824
    invoke-static {p1}, Lkl/ime/oh/UR;->ABC(C)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u200c\ud83c"

    .line 825
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v0, 0xdda5

    add-int/2addr p1, v0

    int-to-char p1, p1

    .line 828
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 830
    :cond_0
    invoke-static {p1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string p1, "\ud83c\udfb5"

    .line 814
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    const-string p1, "\u2754"

    .line 808
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const-string p1, "\ud83d\udd38"

    .line 817
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    const-string p1, "\ud83d\udd3c"

    .line 820
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    const-string p1, "\u2755"

    .line 811
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_6
    const-string p1, "\u3000"

    .line 805
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    return-void
.end method

.method static big(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 793
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    :goto_1
    if-ge v0, v1, :cond_2

    .line 797
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lkl/ime/oh/BinaryDictionary;->toAccentLessSafe(I)I

    move-result v2

    int-to-char v2, v2

    invoke-static {p0, v2}, Lkl/ime/oh/TT;->big(Ljava/lang/StringBuilder;C)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method static ca(C)C
    .locals 1

    .line 46
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    .line 47
    invoke-static {p0}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/oh/TT;->ca:[Ljava/lang/String;

    add-int/lit8 p0, p0, -0x61

    .line 48
    aget-object p0, v0, p0

    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :cond_0
    const/16 v0, 0x20

    if-ne p0, v0, :cond_1

    const/16 p0, 0x3000

    :cond_1
    return p0
.end method

.method private static el(I)C
    .locals 1

    .line 882
    invoke-static {p0}, Lkl/ime/oh/UR;->el(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 883
    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(I)I

    move-result p0

    :cond_0
    packed-switch p0, :pswitch_data_0

    :pswitch_0
    int-to-char p0, p0

    return p0

    :pswitch_1
    const/16 p0, 0x58

    return p0

    :pswitch_2
    const/16 p0, 0x59

    return p0

    :pswitch_3
    const/16 p0, 0x54

    return p0

    :pswitch_4
    const/16 p0, 0x50

    return p0

    :pswitch_5
    const/16 p0, 0x4f

    return p0

    :pswitch_6
    const/16 p0, 0x4e

    return p0

    :pswitch_7
    const/16 p0, 0x4d

    return p0

    :pswitch_8
    const/16 p0, 0x4b

    return p0

    :pswitch_9
    const/16 p0, 0x49

    return p0

    :pswitch_a
    const/16 p0, 0x48

    return p0

    :pswitch_b
    const/16 p0, 0x5a

    return p0

    :pswitch_c
    const/16 p0, 0x45

    return p0

    :pswitch_d
    const/16 p0, 0x42

    return p0

    :pswitch_e
    const/16 p0, 0x41

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x391
        :pswitch_e
        :pswitch_d
        :pswitch_0
        :pswitch_0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_0
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method static enc(CCLjava/lang/StringBuilder;Ljava/lang/CharSequence;)V
    .locals 1

    if-nez p3, :cond_0

    goto :goto_0

    .line 709
    :cond_0
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 712
    :cond_1
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 713
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 717
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method static ex(C)C
    .locals 1

    const/16 v0, 0x42

    if-eq p0, v0, :cond_3

    const/16 v0, 0x43

    if-eq p0, v0, :cond_2

    const/16 v0, 0x49

    if-eq p0, v0, :cond_1

    const/16 v0, 0x4a

    if-eq p0, v0, :cond_0

    sparse-switch p0, :sswitch_data_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    packed-switch p0, :pswitch_data_3

    packed-switch p0, :pswitch_data_4

    packed-switch p0, :pswitch_data_5

    packed-switch p0, :pswitch_data_6

    return p0

    :pswitch_0
    const-string p0, "\u06ba\ufee7\u06bb\u06bc\u06bd"

    .line 254
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :pswitch_1
    const-string p0, "\ufee3\ufee3\u0310\u0323\u0325\ufee3\u0332\ufee3\u031d\u031a\ufee3"

    .line 250
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :pswitch_2
    const-string p0, "\ufee0\u06b5\u06b6\u06b7"

    .line 246
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :pswitch_3
    const-string p0, "\u06a9\u06aa\u06ab\u06ac\u06ad\u06ae\u06af\u06b0\ufb91\ufb90\ufb8f\u06b2\ufb93\ufb94\ufb95"

    .line 242
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :pswitch_4
    const-string p0, "\u06a8\ufed7\ufed8"

    .line 238
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :pswitch_5
    const-string p0, "\u06a1\u06a2\u06a3\u06a4\u06a5\u06a6\u06a7\ufed3"

    .line 234
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :pswitch_6
    const-string p0, "\ufece\ufecf\ufed0\u06a0"

    .line 230
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :pswitch_7
    const-string p0, "\ufeca\ufecb\ufecc\u03be\u03b6\u06f6"

    .line 226
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :pswitch_8
    const-string p0, "\u069f"

    .line 222
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :pswitch_9
    const/16 p0, 0x3b3

    return p0

    :pswitch_a
    const/16 p0, 0x3c7

    return p0

    :pswitch_b
    const/16 p0, 0xe1e

    return p0

    :pswitch_c
    const/16 p0, 0x3bd

    return p0

    :pswitch_d
    const/16 p0, 0xe1a

    return p0

    :pswitch_e
    const/16 p0, 0x442

    return p0

    :pswitch_f
    const/16 p0, 0xe23

    return p0

    :pswitch_10
    const/16 p0, 0x44f

    return p0

    :pswitch_11
    const/16 p0, 0x3c1

    return p0

    :pswitch_12
    const/16 p0, 0xe51

    return p0

    :pswitch_13
    const/16 p0, 0xe17

    return p0

    :pswitch_14
    const/16 p0, 0xe53

    return p0

    :pswitch_15
    const/16 p0, 0x2113

    return p0

    :pswitch_16
    const/16 p0, 0x43a

    return p0

    :pswitch_17
    const/16 p0, 0x29d

    return p0

    :pswitch_18
    const/16 p0, 0xef

    return p0

    :pswitch_19
    const/16 p0, 0x43d

    return p0

    :pswitch_1a
    const/16 p0, 0x192

    return p0

    :pswitch_1b
    const/16 p0, 0x3b5

    return p0

    :pswitch_1c
    const/16 p0, 0x2202

    return p0

    :pswitch_1d
    const/16 p0, 0x3c2

    return p0

    :pswitch_1e
    const/16 p0, 0x432

    return p0

    :pswitch_1f
    const/16 p0, 0x3b1

    return p0

    :pswitch_20
    const/16 p0, 0x3b6

    return p0

    :pswitch_21
    const/16 p0, 0x423

    return p0

    :pswitch_22
    const/16 p0, 0x436

    return p0

    :pswitch_23
    const/16 p0, 0xe1f

    return p0

    :pswitch_24
    const/16 p0, 0xe1b

    return p0

    :pswitch_25
    const/16 p0, 0x426

    return p0

    :pswitch_26
    const/16 p0, 0x2118

    return p0

    :pswitch_27
    const/16 p0, 0x398

    return p0

    :pswitch_28
    const/16 p0, 0x418

    return p0

    :sswitch_0
    const-string p0, "\ufbae\ufbaf\ufbb0\ufbb1"

    .line 267
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_1
    const-string p0, "\u0676\u0677\u06c4\u06c5\u06c6\u06c7\u06c8\u06c9\u06ca\u06cb"

    .line 263
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_2
    const-string p0, "\ufebf\u069e"

    .line 214
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_3
    const-string p0, "\ufebb\u069d"

    .line 210
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_4
    const-string p0, "\ufeb7\u069c"

    .line 206
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_5
    const-string p0, "\u069a\u069b\ufeb3"

    .line 202
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_6
    const-string p0, "\u0697\u0698\u0699"

    .line 198
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_7
    const-string p0, "\u0691\u0692\u0693\u0694\u0695\u0696"

    .line 194
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_8
    const-string p0, "\u068e\u068f\u0690"

    .line 190
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_9
    const-string p0, "\u0688\u0689\u068a\u068b"

    .line 186
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_a
    const-string p0, "\ufea6\ufea7\u0682\u0685"

    .line 182
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_b
    const-string p0, "\ufea2\ufea3\u0681"

    .line 178
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_c
    const-string p0, "\ufe9e\ufe9f\ufb7a\ufb7b\ufb7c\ufb7d"

    .line 174
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_d
    const-string p0, "\ufe9a\ufe9b\u067d"

    .line 170
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_e
    const-string p0, "\u067c\u067f"

    .line 166
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_f
    const-string p0, "\u067b\u067e\u0680\ufb56\ufb57\ufb58\ufb59\ufe91\u0679"

    .line 162
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_10
    const-string p0, "\u0671\u0672\u0673\u0675"

    .line 158
    invoke-static {p0}, Lkl/ime/oh/TT;->x(Ljava/lang/String;)C

    move-result p0

    return p0

    :sswitch_11
    const/16 p0, 0x42f

    return p0

    :sswitch_12
    const/16 p0, 0xa3

    return p0

    :sswitch_13
    const/16 p0, 0x3be

    return p0

    :cond_0
    const/16 p0, 0x134

    return p0

    :cond_1
    const/16 p0, 0xe44

    return p0

    :cond_2
    const/16 p0, 0x2282

    return p0

    :cond_3
    const/16 p0, 0x3b2

    return p0

    :sswitch_data_0
    .sparse-switch
        0x45 -> :sswitch_13
        0x4c -> :sswitch_12
        0x52 -> :sswitch_11
        0x623 -> :sswitch_10
        0x628 -> :sswitch_f
        0x62a -> :sswitch_e
        0x62b -> :sswitch_d
        0x62c -> :sswitch_c
        0x62d -> :sswitch_b
        0x62e -> :sswitch_a
        0x62f -> :sswitch_9
        0x630 -> :sswitch_8
        0x631 -> :sswitch_7
        0x632 -> :sswitch_6
        0x633 -> :sswitch_5
        0x634 -> :sswitch_4
        0x635 -> :sswitch_3
        0x636 -> :sswitch_2
        0x648 -> :sswitch_1
        0x64a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x4e
        :pswitch_28
        :pswitch_27
        :pswitch_26
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x55
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x61
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x68
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x72
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x638
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x641
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static ex(ILjava/lang/CharSequence;II)V
    .locals 1

    .line 287
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 288
    invoke-static {p0, v0, p1}, Lkl/ime/oh/TT;->tr(ILjava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    .line 290
    invoke-static {v0, p2, p3}, Lkl/ime/oh/TT;->sd(Ljava/lang/StringBuilder;II)V

    return-void
.end method

.method static flu(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 774
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    const/4 v2, 0x1

    if-gt v1, v2, :cond_1

    return v0

    .line 778
    :cond_1
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 779
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    .line 780
    invoke-static {v3}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_2

    return v0

    .line 781
    :cond_2
    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    :goto_1
    if-ge v0, v1, :cond_3

    .line 783
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    .line 784
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    return v2
.end method

.method static fw(CCCCCC)C
    .locals 1

    .line 959
    invoke-static {p0}, Lkl/ime/oh/BinaryDictionary;->toAccentLessSafe(I)I

    move-result p0

    int-to-char p0, p0

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    move p4, p5

    goto :goto_1

    :cond_0
    const/16 p5, 0x2e

    if-ne p0, p5, :cond_1

    goto :goto_1

    .line 964
    :cond_1
    invoke-static {p0}, Lkl/ime/oh/UR;->ABC(C)Z

    move-result p4

    if-eqz p4, :cond_2

    add-int/lit8 p0, p0, -0x41

    add-int/2addr p0, p2

    :goto_0
    int-to-char p4, p0

    goto :goto_1

    .line 966
    :cond_2
    invoke-static {p0}, Lkl/ime/oh/UR;->abc(C)Z

    move-result p4

    if-eqz p4, :cond_3

    add-int/lit8 p0, p0, -0x61

    add-int/2addr p0, p1

    goto :goto_0

    .line 968
    :cond_3
    invoke-static {p0}, Lkl/ime/oh/UR;->n(I)Z

    move-result p1

    if-eqz p1, :cond_4

    add-int/lit8 p0, p0, -0x31

    add-int/2addr p0, p3

    goto :goto_0

    :cond_4
    const p1, 0xff21

    if-ne p2, p1, :cond_5

    .line 971
    invoke-static {p0}, Lkl/ime/oh/Zh;->toPuncCJK(C)C

    move-result p4

    goto :goto_1

    :cond_5
    move p4, p0

    :goto_1
    return p4
.end method

.method private static fw(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CCCCC)V
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 922
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    :goto_1
    if-ge v0, v1, :cond_2

    .line 939
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-static/range {v2 .. v7}, Lkl/ime/oh/TT;->fw(CCCCCC)C

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method static fw([CCCCCC)V
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 948
    :cond_0
    array-length v1, p0

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    :goto_1
    if-ge v0, v1, :cond_2

    .line 951
    aget-char v2, p0, v0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-static/range {v2 .. v7}, Lkl/ime/oh/TT;->fw(CCCCCC)C

    move-result v2

    aput-char v2, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method static ra(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 757
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v2, v1, :cond_3

    .line 762
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    .line 763
    invoke-static {v4}, Lkl/ime/oh/BinaryDictionary;->toAccentLessSafe(I)I

    move-result v5

    invoke-static {v5}, Lkl/ime/oh/TT;->el(I)C

    move-result v5

    .line 764
    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eq v4, v5, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    or-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return v3
.end method

.method private static sc(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 508
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    :goto_1
    if-ge v0, v1, :cond_3

    .line 512
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 513
    invoke-static {v2}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Lkl/ime/oh/TT;->sc:[C

    add-int/lit8 v2, v2, -0x61

    .line 514
    aget-char v2, v3, v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 516
    :cond_2
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method static sd(Ljava/lang/StringBuilder;II)V
    .locals 9

    .line 294
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 295
    new-instance v7, Lkl/ime/oh/TT$1;

    invoke-direct {v7, p1, p2, v0}, Lkl/ime/oh/TT$1;-><init>(IILjava/lang/String;)V

    .line 305
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget p2, Lkl/ime/oh/R$string;->tt:I

    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v2

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const p2, 0x104000a

    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v3

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/high16 p2, 0x1040000

    .line 306
    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object v6, p0

    .line 305
    invoke-virtual/range {v1 .. v8}, Lkl/ime/oh/V;->ad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;)V

    return-void
.end method

.method static sp(CLjava/lang/StringBuilder;Ljava/lang/CharSequence;)V
    .locals 6

    const/4 v0, 0x0

    if-nez p2, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 737
    :cond_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v2, v1, :cond_4

    .line 742
    invoke-interface {p2, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-ne v4, v5, :cond_3

    const/16 v3, 0x2a

    if-eq p0, v3, :cond_2

    .line 744
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    const/4 v3, 0x1

    goto :goto_2

    .line 747
    :cond_3
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    if-nez v3, :cond_5

    .line 750
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_5
    return-void
.end method

.method private static subs(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 644
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    :goto_1
    if-ge v0, v1, :cond_5

    .line 648
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 649
    invoke-static {v2}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v3

    if-eqz v3, :cond_2

    add-int/lit8 v2, v2, -0x61

    .line 650
    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 651
    :cond_2
    invoke-static {v2}, Lkl/ime/oh/UR;->ABC(C)Z

    move-result v3

    if-eqz v3, :cond_4

    add-int/lit8 v3, v2, -0x27

    .line 653
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v3, :cond_3

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    :cond_3
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 655
    :cond_4
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method static tr(ILjava/lang/StringBuilder;Ljava/lang/CharSequence;)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x20

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    const/16 p0, 0x64

    .line 372
    invoke-static {p1, p2, p0, v0}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto :goto_0

    :pswitch_2
    const/16 p0, 0x5f

    .line 369
    invoke-static {p1, p2, p0, v1}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto :goto_0

    :pswitch_3
    const/16 p0, 0x7e

    .line 366
    invoke-static {p1, p2, p0, v1}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto :goto_0

    :pswitch_4
    const/16 p0, 0x2e

    .line 363
    invoke-static {p1, p2, p0, v1}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto :goto_0

    :pswitch_5
    const/16 p0, 0x7c

    .line 360
    invoke-static {p1, p2, p0, v1}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto :goto_0

    .line 357
    :pswitch_6
    invoke-static {p1, p2}, Lkl/ime/oh/TT;->sc(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    goto :goto_0

    :pswitch_7
    const/16 p0, 0x35f

    .line 353
    invoke-static {p1, p2, p0, v0}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto :goto_0

    :pswitch_8
    const/16 p0, 0x336

    .line 350
    invoke-static {p1, p2, p0, v0}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto :goto_0

    :pswitch_9
    const-string p0, "\ud83c\udd50"

    .line 345
    invoke-static {p1, p2, p0}, Lkl/ime/oh/TT;->bc(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;Ljava/lang/String;)V

    goto :goto_0

    .line 341
    :pswitch_a
    invoke-static {p1, p2}, Lkl/ime/oh/TT;->usd(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 338
    :pswitch_b
    invoke-static {p1, p2}, Lkl/ime/oh/TT;->big(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 331
    :pswitch_c
    invoke-static {p1, p2}, Lkl/ime/oh/TT;->ra(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)Z

    goto :goto_0

    .line 319
    :pswitch_d
    invoke-static {p1, p2, p0}, Lkl/ime/oh/TT;->tt(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_0
        :pswitch_d
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_d
    .end packed-switch
.end method

.method private static tt(CI)C
    .locals 6

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x5

    if-eq p1, v0, :cond_2

    const/16 v0, 0x11

    if-eq p1, v0, :cond_1

    const/16 v0, 0x12

    if-eq p1, v0, :cond_0

    .line 690
    invoke-static {p0}, Lkl/ime/oh/TT;->ex(C)C

    move-result p0

    return p0

    .line 695
    :cond_0
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    return p0

    .line 694
    :cond_1
    invoke-static {p0}, Lkl/ime/oh/TT;->ca(C)C

    move-result p0

    return p0

    .line 693
    :cond_2
    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p0

    return p0

    :cond_3
    const/16 v1, 0x24d0

    const/16 v2, 0x24b6

    const/16 v3, 0x2776

    const/16 v4, 0x2e

    const/16 v5, 0x3000

    move v0, p0

    .line 692
    invoke-static/range {v0 .. v5}, Lkl/ime/oh/TT;->fw(CCCCCC)C

    move-result p0

    return p0

    :cond_4
    const v1, 0xff41

    const v2, 0xff21

    const v3, 0xff11

    const v4, 0xff0e

    const/16 v5, 0x3000

    move v0, p0

    .line 691
    invoke-static/range {v0 .. v5}, Lkl/ime/oh/TT;->fw(CCCCCC)C

    move-result p0

    return p0
.end method

.method static tt(CLjava/lang/CharSequence;Ljava/lang/StringBuilder;)V
    .locals 8

    const-string v0, "err:"

    .line 529
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v1, p0}, Lkl/ime/oh/L;->gtr(C)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 531
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 533
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_0

    .line 535
    invoke-static {p2, p1, p0}, Lkl/ime/oh/TT;->subs(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_0
    const/4 v3, 0x2

    if-le v2, v3, :cond_e

    .line 538
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x47

    if-eq v4, v5, :cond_d

    const/16 v5, 0x50

    if-eq v4, v5, :cond_c

    const/16 v5, 0x77

    if-eq v4, v5, :cond_b

    const/4 v6, 0x1

    const/16 v7, 0x73

    packed-switch v4, :pswitch_data_0

    const/4 v5, 0x6

    packed-switch v4, :pswitch_data_1

    packed-switch v4, :pswitch_data_2

    if-ne v2, v5, :cond_1

    .line 625
    invoke-static {p2, p1, p0}, Lkl/ime/oh/TT;->bc(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-void

    .line 628
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    :pswitch_0
    const/16 v2, 0x64

    .line 621
    invoke-static {p2, p1, v2, v1}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto/16 :goto_0

    .line 602
    :pswitch_1
    invoke-static {p2, p1}, Lkl/ime/oh/TT;->flu(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_e

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto/16 :goto_0

    .line 615
    :pswitch_2
    invoke-static {p2, p1}, Lkl/ime/oh/TT;->usd(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 569
    :pswitch_3
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x63

    if-eq v2, v4, :cond_3

    if-eq v2, v7, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v2, 0x336

    .line 571
    invoke-static {p2, p1, v2, v1}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto/16 :goto_0

    .line 574
    :cond_3
    invoke-static {p2, p1, v3}, Lkl/ime/oh/TT;->tt(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;I)V

    goto/16 :goto_0

    .line 554
    :pswitch_4
    invoke-static {p2, p1, v1}, Lkl/ime/oh/TT;->tt(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;I)V

    goto/16 :goto_0

    :pswitch_5
    const/16 v1, 0x11

    .line 618
    invoke-static {p2, p1, v1}, Lkl/ime/oh/TT;->tt(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;I)V

    goto/16 :goto_0

    .line 591
    :pswitch_6
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x41

    if-eq v2, v3, :cond_5

    const/16 v1, 0x53

    if-eq v2, v1, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v1, 0x2a

    .line 596
    invoke-static {v1, p2, p1}, Lkl/ime/oh/TT;->sp(CLjava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 593
    :cond_5
    invoke-static {p2, p1}, Lkl/ime/oh/TT;->ra(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_e

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto/16 :goto_0

    .line 558
    :pswitch_7
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x75

    if-eq v2, v3, :cond_7

    if-eq v2, v5, :cond_6

    goto/16 :goto_0

    .line 563
    :cond_6
    invoke-static {p2, p1, v6}, Lkl/ime/oh/TT;->tt(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;I)V

    goto :goto_0

    :cond_7
    const/16 v2, 0x35f

    .line 560
    invoke-static {p2, p1, v2, v1}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto :goto_0

    :pswitch_8
    const/4 v1, 0x3

    .line 550
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 551
    invoke-static {v1, p2, p1}, Lkl/ime/oh/TT;->sp(CLjava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 540
    :pswitch_9
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x61

    if-ne v1, v2, :cond_8

    .line 543
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x20

    invoke-static {p2, p1, v1, v2}, Lkl/ime/oh/TT;->udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V

    goto :goto_0

    .line 544
    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x4

    if-le v2, v3, :cond_e

    .line 545
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 546
    invoke-static {v1, v2, p2, p1}, Lkl/ime/oh/TT;->enc(CCLjava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 580
    :pswitch_a
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x62

    if-eq v1, v2, :cond_a

    if-eq v1, v7, :cond_9

    goto :goto_0

    .line 586
    :cond_9
    invoke-static {p2, p1}, Lkl/ime/oh/TT;->sc(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_a
    const-string v1, "\ud83c\udd50"

    .line 583
    invoke-static {p2, p1, v1}, Lkl/ime/oh/TT;->bc(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;Ljava/lang/String;)V

    goto :goto_0

    :cond_b
    const/16 v1, 0x12

    .line 612
    invoke-static {p2, p1, v1}, Lkl/ime/oh/TT;->tt(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;I)V

    goto :goto_0

    :cond_c
    const/4 v1, 0x5

    .line 606
    invoke-static {p2, p1, v1}, Lkl/ime/oh/TT;->tt(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;I)V

    goto :goto_0

    .line 609
    :cond_d
    invoke-static {p2, p1}, Lkl/ime/oh/TT;->big(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 633
    :catchall_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x61
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x6d
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x72
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static tt(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;I)V
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 668
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v2, v1, :cond_3

    .line 673
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    .line 674
    invoke-static {v4, p2}, Lkl/ime/oh/TT;->tt(CI)C

    move-result v5

    if-eq v4, v5, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    or-int/2addr v3, v4

    .line 676
    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    if-nez v3, :cond_4

    .line 678
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_4
    return-void
.end method

.method private static udl(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;CC)V
    .locals 6

    .line 397
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    move v3, p2

    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v2, v0, :cond_3

    .line 400
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    if-ne v5, p3, :cond_0

    if-lez v2, :cond_0

    .line 402
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    const/16 v5, 0x3000

    .line 405
    :cond_0
    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v4, 0x64

    if-ne p2, v4, :cond_1

    const/16 v3, 0x365

    packed-switch v5, :pswitch_data_0

    :pswitch_0
    const/4 v3, 0x0

    goto :goto_1

    :pswitch_1
    const/16 v3, 0x36f

    goto :goto_1

    :pswitch_2
    const/16 v3, 0x36e

    goto :goto_1

    :pswitch_3
    const/16 v3, 0x367

    goto :goto_1

    :pswitch_4
    const/16 v3, 0x36d

    goto :goto_1

    :pswitch_5
    const/16 v3, 0x36c

    goto :goto_1

    :pswitch_6
    const/16 v3, 0x366

    goto :goto_1

    :pswitch_7
    const/16 v3, 0x36b

    goto :goto_1

    :pswitch_8
    const/16 v3, 0x36a

    goto :goto_1

    :pswitch_9
    const/16 v3, 0x364

    goto :goto_1

    :pswitch_a
    const/16 v3, 0x369

    goto :goto_1

    :pswitch_b
    const/16 v3, 0x368

    goto :goto_1

    :pswitch_c
    const/16 v3, 0x363

    .line 458
    :cond_1
    :goto_1
    :pswitch_d
    invoke-static {v5}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz v3, :cond_2

    .line 461
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    if-le v0, v4, :cond_4

    const/16 p1, 0x20

    if-ne p3, p1, :cond_4

    .line 463
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    sub-int/2addr p1, v4

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x61
        :pswitch_c
        :pswitch_0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_d
        :pswitch_d
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static usd(C)C
    .locals 1

    const/16 v0, 0x21

    if-eq p0, v0, :cond_6

    const/16 v0, 0x2c

    if-eq p0, v0, :cond_5

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_4

    const/16 v0, 0x3b

    if-eq p0, v0, :cond_3

    const/16 v0, 0x3f

    if-eq p0, v0, :cond_2

    .line 484
    invoke-static {p0}, Lkl/ime/oh/UR;->ABC(C)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/oh/TT;->USD:[C

    add-int/lit8 p0, p0, -0x41

    aget-char p0, v0, p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/oh/TT;->usd:[C

    add-int/lit8 p0, p0, -0x61

    aget-char p0, v0, p0

    :cond_1
    :goto_0
    return p0

    :cond_2
    const/16 p0, 0xbf

    return p0

    :cond_3
    const/16 p0, 0x61b

    return p0

    :cond_4
    const/16 p0, 0x2d9

    return p0

    :cond_5
    const/16 p0, 0x2018

    return p0

    :cond_6
    const/16 p0, 0xa1

    return p0
.end method

.method private static usd(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)V
    .locals 3

    .line 384
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 386
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lkl/ime/oh/BinaryDictionary;->toAccentLessSafe(I)I

    move-result v2

    int-to-char v2, v2

    .line 387
    invoke-static {v2}, Lkl/ime/oh/TT;->usd(C)C

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 389
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->reverse()Ljava/lang/StringBuilder;

    return-void
.end method

.method private static x(Ljava/lang/String;)C
    .locals 4

    .line 274
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    int-to-double v0, v0

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    mul-double v0, v0, v2

    double-to-int v0, v0

    .line 275
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0
.end method
