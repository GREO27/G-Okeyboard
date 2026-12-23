.class public Lkl/ime/oh/Old;
.super Ljava/lang/Object;
.source "Old.java"


# static fields
.field static FULL_WORD_FREQ_MULTIPLIER:I = 0x0

.field private static final MAX_ALTERNATIVES:I = 0x10

.field private static final MAX_WORD_LENGTH:I = 0x30

.field static TYPED_LETTER_MULTIPLIER:I = 0x0

.field static dicJa:Lkl/ime/oh/CC; = null

.field static dicM:Lkl/ime/oh/BinaryDictionary; = null

.field static dicU:Lkl/ime/oh/UserDictionary; = null

.field static dicU2:Lkl/ime/oh/BinaryDictionary; = null

.field static dicUt:Lkl/ime/oh/UText; = null

.field public static hat:Z = false

.field static mLC:I = 0x0

.field public static zt:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Lkl/ime/oh/UText;

    invoke-direct {v0}, Lkl/ime/oh/UText;-><init>()V

    sput-object v0, Lkl/ime/oh/Old;->dicUt:Lkl/ime/oh/UText;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Ljava/util/List;[Ljava/lang/String;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;[",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 337
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 339
    :goto_0
    array-length v2, p1

    if-ge p2, v2, :cond_3

    .line 341
    aget-object v2, p1, p2

    const/16 v3, 0xa

    if-ge p2, v3, :cond_1

    if-eqz v0, :cond_1

    .line 349
    invoke-interface {p0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 351
    :cond_1
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 352
    :goto_1
    aget-object v2, p1, p2

    invoke-static {v2}, Lkl/ime/oh/Old;->tfc(Ljava/lang/String;)C

    move-result v2

    if-eqz v2, :cond_2

    .line 355
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v3, v2}, Lkl/ime/oh/L;->ts(C)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static api(I)Z
    .locals 1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dicJa(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    sget-object v0, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    if-nez v0, :cond_0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "word"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 294
    new-instance v1, Lkl/ime/oh/CC;

    const-string v2, "content://klye.plugin.ja.dict"

    invoke-direct {v1, v2, v0}, Lkl/ime/oh/CC;-><init>(Ljava/lang/String;[Ljava/lang/String;)V

    sput-object v1, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    :cond_0
    sget-object v0, Lkl/ime/oh/Old;->dicJa:Lkl/ime/oh/CC;

    .line 296
    invoke-virtual {v0, p0}, Lkl/ime/oh/CC;->init(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 302
    :catchall_0
    sget-object p0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u200b\u2193Download\u2193\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1}, Lkl/ime/oh/LC;->dn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method static final dicParam()V
    .locals 4

    const/4 v0, 0x2

    sput v0, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    const/16 v0, 0xf

    sput v0, Lkl/ime/oh/Old;->FULL_WORD_FREQ_MULTIPLIER:I

    .line 365
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v0, v0, Lkl/ime/oh/L;->zt:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_2

    .line 366
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v1, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v3, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-ne v1, v3, :cond_0

    goto :goto_0

    .line 386
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v0}, Lkl/ime/oh/L;->t9()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v0, v0, Lkl/ime/oh/K;->tlo:Z

    if-nez v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->ml()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_1
    sput v2, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    const/16 v0, 0x32

    sput v0, Lkl/ime/oh/Old;->FULL_WORD_FREQ_MULTIPLIER:I

    goto :goto_1

    :cond_2
    :goto_0
    const/16 v1, 0x42

    const/16 v3, 0x1e

    if-eq v0, v1, :cond_5

    const/16 v1, 0x43

    if-eq v0, v1, :cond_4

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_3

    const/4 v0, 0x3

    sput v0, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    const/16 v0, 0xa

    sput v0, Lkl/ime/oh/Old;->FULL_WORD_FREQ_MULTIPLIER:I

    goto :goto_1

    :cond_3
    const/4 v0, 0x6

    sput v0, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    const/16 v0, 0x33

    sput v0, Lkl/ime/oh/Old;->FULL_WORD_FREQ_MULTIPLIER:I

    goto :goto_1

    :cond_4
    const/4 v0, 0x4

    sput v0, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    sput v3, Lkl/ime/oh/Old;->FULL_WORD_FREQ_MULTIPLIER:I

    goto :goto_1

    :cond_5
    sput v2, Lkl/ime/oh/Old;->TYPED_LETTER_MULTIPLIER:I

    sput v3, Lkl/ime/oh/Old;->FULL_WORD_FREQ_MULTIPLIER:I

    :cond_6
    :goto_1
    return-void
.end method

.method public static g233()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static ivw(C)C
    .locals 2

    .line 84
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v0

    .line 85
    invoke-static {p0, v0}, Lkl/ime/oh/Old;->ivw1(CC)C

    move-result v1

    if-ne v0, p0, :cond_0

    goto :goto_0

    .line 86
    :cond_0
    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    :goto_0
    return v1
.end method

.method public static ivw1(CC)C
    .locals 16

    move/from16 v0, p1

    .line 90
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v1, v1, Lkl/ime/oh/LC;->ul:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    const/16 v3, 0x443

    const/16 v4, 0x441

    const/16 v5, 0x43e

    const/16 v6, 0x438

    const/16 v7, 0x430

    const/16 v8, 0x79

    const/16 v10, 0x73

    const/16 v11, 0x6b

    const/16 v13, 0xe5

    const/16 v14, 0x65

    const/16 v15, 0x75

    const/16 v2, 0x69

    const/16 v9, 0x6f

    const/16 v12, 0x61

    sparse-switch v1, :sswitch_data_0

    :goto_0
    const/4 v0, 0x0

    goto/16 :goto_1

    :sswitch_0
    if-eq v0, v12, :cond_2

    if-eq v0, v2, :cond_1

    if-eq v0, v9, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xf6

    return v0

    :cond_1
    return p0

    :cond_2
    return v13

    :sswitch_1
    if-eq v0, v7, :cond_3

    const/16 v1, 0x432

    if-eq v0, v1, :cond_3

    if-eq v0, v6, :cond_3

    const/16 v1, 0x43a

    if-eq v0, v1, :cond_3

    if-eq v0, v5, :cond_3

    if-eq v0, v4, :cond_3

    if-eq v0, v3, :cond_3

    const/16 v1, 0x44f

    if-eq v0, v1, :cond_3

    goto :goto_0

    :cond_3
    return p0

    :sswitch_2
    if-eq v0, v12, :cond_5

    if-eq v0, v14, :cond_4

    if-eq v0, v9, :cond_5

    goto :goto_0

    :cond_4
    const/16 v0, 0xe9

    return v0

    :cond_5
    return p0

    :sswitch_3
    if-eq v0, v2, :cond_6

    if-eq v0, v9, :cond_6

    goto :goto_0

    :cond_6
    return p0

    :sswitch_4
    if-eq v0, v12, :cond_8

    const/16 v1, 0xe8

    if-eq v0, v14, :cond_7

    if-eq v0, v2, :cond_8

    if-eq v0, v9, :cond_8

    const/16 v2, 0x78

    if-eq v0, v2, :cond_8

    if-eq v0, v1, :cond_7

    goto :goto_0

    :cond_7
    return v1

    :cond_8
    return p0

    :sswitch_5
    if-eq v0, v12, :cond_9

    if-eq v0, v14, :cond_9

    if-eq v0, v9, :cond_9

    if-eq v0, v15, :cond_9

    if-eq v0, v8, :cond_9

    goto :goto_0

    :cond_9
    return p0

    :sswitch_6
    if-eq v0, v12, :cond_a

    if-eq v0, v2, :cond_a

    if-eq v0, v11, :cond_a

    if-eq v0, v9, :cond_a

    if-eq v0, v10, :cond_a

    const/16 v1, 0x7a

    if-eq v0, v1, :cond_a

    if-eq v0, v15, :cond_a

    const/16 v1, 0x76

    if-eq v0, v1, :cond_a

    goto :goto_0

    :cond_a
    return p0

    :sswitch_7
    if-eq v0, v9, :cond_b

    goto :goto_0

    :cond_b
    return p0

    :sswitch_8
    if-eq v0, v7, :cond_c

    if-eq v0, v6, :cond_c

    if-eq v0, v5, :cond_c

    if-eq v0, v4, :cond_c

    if-eq v0, v3, :cond_c

    const/16 v1, 0x445

    if-eq v0, v1, :cond_c

    goto :goto_0

    :cond_c
    return p0

    :sswitch_9
    if-eq v0, v12, :cond_e

    if-eq v0, v9, :cond_d

    if-eq v0, v8, :cond_d

    goto/16 :goto_0

    :cond_d
    return p0

    :cond_e
    const/16 v0, 0xe0

    return v0

    :sswitch_a
    if-eq v0, v12, :cond_10

    if-eq v0, v2, :cond_f

    const/4 v0, 0x0

    return v0

    :cond_f
    const/16 v0, 0x49

    return v0

    :cond_10
    return p0

    :sswitch_b
    if-eq v0, v2, :cond_11

    if-eq v0, v11, :cond_11

    if-eq v0, v10, :cond_11

    if-eq v0, v15, :cond_11

    const/16 v1, 0x76

    if-eq v0, v1, :cond_11

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :cond_11
    :pswitch_0
    return p0

    :sswitch_c
    if-eq v0, v12, :cond_12

    if-eq v0, v2, :cond_12

    if-eq v0, v9, :cond_12

    if-eq v0, v15, :cond_12

    const/16 v1, 0x77

    if-eq v0, v1, :cond_12

    const/16 v1, 0x7a

    if-eq v0, v1, :cond_12

    goto/16 :goto_0

    :cond_12
    return p0

    :sswitch_d
    if-eq v0, v15, :cond_13

    goto/16 :goto_0

    :cond_13
    return p0

    :sswitch_e
    const/16 v1, 0x3b5

    if-eq v0, v1, :cond_16

    const/16 v1, 0x3b7

    if-eq v0, v1, :cond_15

    const/16 v1, 0x3c7

    if-eq v0, v1, :cond_16

    const/16 v1, 0x3bf

    if-eq v0, v1, :cond_14

    const/16 v1, 0x3c0

    if-eq v0, v1, :cond_16

    goto/16 :goto_0

    :cond_14
    const/16 v0, 0x3cc

    return v0

    :cond_15
    const/16 v0, 0x3ae

    return v0

    :cond_16
    return p0

    :sswitch_f
    if-eq v0, v12, :cond_18

    if-eq v0, v2, :cond_17

    goto/16 :goto_0

    :cond_17
    return p0

    :cond_18
    return v13

    :sswitch_10
    if-eq v0, v12, :cond_1b

    if-eq v0, v2, :cond_1a

    if-eq v0, v9, :cond_19

    goto/16 :goto_0

    :cond_19
    const/16 v0, 0xf8

    return v0

    :cond_1a
    return p0

    :cond_1b
    return v13

    :goto_1
    return v0

    :sswitch_data_0
    .sparse-switch
        0x6164 -> :sswitch_10
        0x626e -> :sswitch_f
        0x6c65 -> :sswitch_e
        0x6c6e -> :sswitch_d
        0x6c70 -> :sswitch_c
        0x6c73 -> :sswitch_b
        0x6c74 -> :sswitch_a
        0x6e65 -> :sswitch_a
        0x6e69 -> :sswitch_a
        0x6e6e -> :sswitch_f
        0x7266 -> :sswitch_9
        0x7273 -> :sswitch_8
        0x7274 -> :sswitch_7
        0x7363 -> :sswitch_6
        0x7365 -> :sswitch_5
        0x736d -> :sswitch_a
        0x7469 -> :sswitch_4
        0x746c -> :sswitch_3
        0x7470 -> :sswitch_2
        0x7572 -> :sswitch_1
        0x7673 -> :sswitch_0
        0x616269 -> :sswitch_a
        0x42476e65 -> :sswitch_a
        0x52427470 -> :sswitch_2
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x78
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static sslw(Ljava/util/ArrayList;[I)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;[I)Z"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 43
    :goto_0
    aget v3, p1, v0

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2

    int-to-char v4, v3

    .line 44
    invoke-static {v4}, Lkl/ime/oh/Old;->ivw(C)C

    move-result v5

    if-eqz v5, :cond_1

    .line 51
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_1

    add-int/lit8 v6, v2, 0x1

    .line 57
    sget-object v7, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v7, v5}, Lkl/ime/oh/L;->ts(C)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {p0, v2, v7}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    if-eq v5, v3, :cond_0

    .line 60
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v2, v4}, Lkl/ime/oh/L;->ts(C)Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {p0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_0
    or-int/lit8 v1, v1, 0x1

    move v2, v6

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static tfc(Ljava/lang/String;)C
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 310
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    .line 311
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v1, 0x594f

    if-eq p0, v1, :cond_3

    const/16 v1, 0x7ad9

    if-eq p0, v1, :cond_2

    const v1, 0x838a

    if-eq p0, v1, :cond_1

    const v1, 0x8457

    if-eq p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 p0, 0x7740

    return p0

    :cond_1
    const/16 p0, 0x5e84

    return p0

    :cond_2
    const/16 p0, 0x66ab

    return p0

    :cond_3
    const p0, 0x9a5f

    return p0

    :cond_4
    :goto_0
    return v0
.end method

.method static to(Ljava/lang/CharSequence;I)Ljava/lang/CharSequence;
    .locals 6

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-object p0

    .line 411
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-string v1, ""

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_6

    .line 414
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/16 v4, 0x43

    if-eq p1, v4, :cond_5

    const/16 v4, 0x45

    if-eq p1, v4, :cond_3

    const/16 v4, 0x57

    if-eq p1, v4, :cond_1

    return-object p0

    .line 424
    :cond_1
    invoke-static {v3}, Lkl/ime/oh/Zh;->toWB(C)C

    move-result v4

    .line 425
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 432
    :cond_3
    invoke-static {v3}, Lkl/ime/oh/AP;->am1(C)C

    move-result v4

    .line 433
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    move v3, v4

    :goto_2
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 437
    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lkl/ime/oh/Zh;->toCJ(C)C

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    return-object v1
.end method
