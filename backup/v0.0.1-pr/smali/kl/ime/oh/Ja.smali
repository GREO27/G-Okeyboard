.class public Lkl/ime/oh/Ja;
.super Ljava/lang/Object;
.source "Ja.java"


# static fields
.field public static as:Z


# instance fields
.field mTW:Ljava/lang/StringBuilder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/Ja;->mTW:Ljava/lang/StringBuilder;

    return-void
.end method

.method private jaAdd(II)V
    .locals 24

    move-object/from16 v0, p0

    iget-object v1, v0, Lkl/ime/oh/Ja;->mTW:Ljava/lang/StringBuilder;

    .line 303
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v2}, Lkl/ime/oh/K;->uc()Z

    move-result v2

    .line 304
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v4, 0x6e6961

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_0

    xor-int/lit8 v2, v2, 0x1

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 306
    :goto_0
    sget-object v7, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v7}, Lkl/ime/oh/W;->size()I

    move-result v7

    if-ge v5, v7, :cond_45

    .line 307
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    .line 309
    sget-object v8, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v8, v8, Lkl/ime/oh/W;->dc:[C

    aget-char v8, v8, v5

    invoke-static {v8}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v8

    move v9, v7

    :goto_1
    if-lez v9, :cond_1

    add-int/lit8 v10, v7, -0x2

    if-le v9, v10, :cond_1

    add-int/lit8 v10, v9, -0x1

    .line 314
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    invoke-static {v10}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v10

    if-eqz v10, :cond_1

    add-int/lit8 v9, v9, -0x1

    goto :goto_1

    :cond_1
    const/16 v12, 0x77

    const/16 v14, 0x6f

    const/16 v4, 0x69

    const/16 v16, 0x3049

    const/16 v17, 0x3058

    const/16 v18, 0x3075

    const/16 v13, 0x75

    const/16 v10, 0x65

    const/16 v11, 0x61

    const/16 v20, 0x3043

    const/16 v21, 0x3047

    const/4 v15, 0x1

    if-ne v7, v9, :cond_9

    if-eq v8, v11, :cond_7

    if-eq v8, v10, :cond_6

    if-eq v8, v4, :cond_5

    if-eq v8, v14, :cond_4

    if-eq v8, v13, :cond_3

    const/16 v6, 0x5c0f

    if-eq v8, v6, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v9, v9, -0x1

    goto :goto_2

    :cond_3
    const/16 v8, 0x3046

    goto :goto_2

    :cond_4
    const/16 v8, 0x304a

    goto :goto_2

    :cond_5
    const/16 v8, 0x3044

    goto :goto_2

    :cond_6
    const/16 v8, 0x3048

    goto :goto_2

    :cond_7
    const/16 v8, 0x3042

    .line 345
    :goto_2
    invoke-static {v2, v8}, Lkl/ime/oh/Ja;->toKata(ZC)C

    move-result v8

    .line 346
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_8
    :goto_3
    const/4 v6, 0x1

    goto/16 :goto_11

    :cond_9
    sub-int v14, v7, v9

    const/4 v4, 0x2

    if-ne v14, v4, :cond_33

    new-array v4, v4, [C

    fill-array-data v4, :array_0

    add-int/lit8 v14, v9, 0x1

    .line 351
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v11, 0x68

    const/16 v3, 0x20

    if-eq v10, v11, :cond_14

    const/16 v11, 0x6b

    if-eq v10, v11, :cond_20

    if-eq v10, v12, :cond_15

    const/16 v11, 0x79

    if-eq v10, v11, :cond_14

    const/16 v11, 0x73

    if-eq v10, v11, :cond_d

    const/16 v11, 0x74

    if-eq v10, v11, :cond_a

    :goto_4
    const/4 v11, 0x0

    goto/16 :goto_10

    .line 466
    :cond_a
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v11, 0x78

    if-eq v10, v11, :cond_b

    goto :goto_4

    :cond_b
    aput-char v3, v4, v15

    if-eq v8, v13, :cond_c

    goto :goto_4

    :cond_c
    const/16 v10, 0x3063

    const/4 v11, 0x0

    aput-char v10, v4, v11

    goto/16 :goto_10

    :cond_d
    const/4 v11, 0x0

    .line 544
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v12, 0x74

    if-eq v10, v12, :cond_e

    :goto_5
    const/16 v10, 0x61

    goto :goto_6

    :cond_e
    const/16 v10, 0x3064

    aput-char v10, v4, v11

    goto :goto_5

    :goto_6
    if-eq v8, v10, :cond_13

    const/16 v10, 0x65

    if-eq v8, v10, :cond_12

    const/16 v10, 0x69

    if-eq v8, v10, :cond_11

    const/16 v10, 0x6f

    if-eq v8, v10, :cond_10

    if-eq v8, v13, :cond_f

    goto :goto_4

    :cond_f
    aput-char v3, v4, v15

    goto :goto_4

    :cond_10
    aput-char v16, v4, v15

    goto :goto_4

    :cond_11
    aput-char v20, v4, v15

    goto :goto_4

    :cond_12
    aput-char v21, v4, v15

    goto :goto_4

    :cond_13
    const/16 v10, 0x3041

    aput-char v10, v4, v15

    goto :goto_4

    :cond_14
    const/16 v10, 0x61

    const/16 v11, 0x65

    const/16 v12, 0x3041

    goto/16 :goto_d

    .line 496
    :cond_15
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v11, 0x63

    if-eq v10, v11, :cond_1a

    const/16 v11, 0x64

    if-eq v10, v11, :cond_19

    const/16 v11, 0x6b

    if-eq v10, v11, :cond_18

    const/16 v11, 0x6c

    if-eq v10, v11, :cond_16

    const/16 v11, 0x7a

    if-eq v10, v11, :cond_17

    packed-switch v10, :pswitch_data_0

    packed-switch v10, :pswitch_data_1

    :goto_7
    const/16 v10, 0x3068

    :goto_8
    const/16 v11, 0x61

    goto :goto_b

    :pswitch_0
    const/16 v10, 0x3068

    const/4 v11, 0x0

    goto :goto_a

    :pswitch_1
    const/16 v10, 0x3059

    const/4 v11, 0x0

    aput-char v10, v4, v11

    goto :goto_7

    :cond_16
    :pswitch_2
    const/4 v11, 0x0

    goto :goto_9

    :pswitch_3
    const/4 v11, 0x0

    const/16 v10, 0x3050

    aput-char v10, v4, v11

    goto :goto_7

    :pswitch_4
    const/4 v11, 0x0

    aput-char v18, v4, v11

    goto :goto_7

    :cond_17
    const/4 v11, 0x0

    const/16 v10, 0x305a

    aput-char v10, v4, v11

    goto :goto_7

    :goto_9
    const/16 v10, 0x308a

    aput-char v10, v4, v11

    goto :goto_7

    :cond_18
    const/4 v11, 0x0

    const/16 v10, 0x304f

    aput-char v10, v4, v11

    goto :goto_7

    :cond_19
    const/4 v11, 0x0

    const/16 v10, 0x3069

    aput-char v10, v4, v11

    goto :goto_7

    :cond_1a
    const/4 v11, 0x0

    const/16 v10, 0x3068

    :goto_a
    aput-char v10, v4, v11

    goto :goto_8

    :goto_b
    if-eq v8, v11, :cond_1f

    const/16 v11, 0x65

    if-eq v8, v11, :cond_1e

    const/16 v11, 0x69

    if-eq v8, v11, :cond_1d

    const/16 v11, 0x6f

    if-eq v8, v11, :cond_1c

    if-eq v8, v13, :cond_1b

    const/16 v11, 0x3045

    :goto_c
    const/16 v12, 0x3041

    goto/16 :goto_4

    :cond_1b
    const/16 v11, 0x3045

    aput-char v11, v4, v15

    goto :goto_c

    :cond_1c
    const/16 v11, 0x3045

    aput-char v16, v4, v15

    goto :goto_c

    :cond_1d
    const/16 v11, 0x3045

    aput-char v20, v4, v15

    goto :goto_c

    :cond_1e
    const/16 v11, 0x3045

    aput-char v21, v4, v15

    goto :goto_c

    :cond_1f
    const/16 v11, 0x3045

    const/16 v12, 0x3041

    aput-char v12, v4, v15

    goto/16 :goto_4

    :cond_20
    const/16 v11, 0x3045

    const/16 v12, 0x3041

    .line 478
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v11, 0x78

    if-eq v10, v11, :cond_21

    const/16 v10, 0x61

    const/16 v11, 0x65

    goto/16 :goto_4

    :cond_21
    aput-char v3, v4, v15

    const/16 v10, 0x61

    if-eq v8, v10, :cond_23

    const/16 v11, 0x65

    if-eq v8, v11, :cond_22

    goto/16 :goto_4

    :cond_22
    const/16 v22, 0x3096

    const/16 v23, 0x0

    aput-char v22, v4, v23

    goto/16 :goto_4

    :cond_23
    const/16 v11, 0x65

    const/16 v23, 0x0

    const/16 v22, 0x3095

    aput-char v22, v4, v23

    goto/16 :goto_4

    :goto_d
    if-eq v8, v10, :cond_2a

    if-eq v8, v11, :cond_29

    const/16 v10, 0x69

    if-eq v8, v10, :cond_27

    const/16 v10, 0x6f

    if-eq v8, v10, :cond_25

    if-eq v8, v13, :cond_24

    goto :goto_e

    :cond_24
    const/16 v10, 0x3085

    aput-char v10, v4, v15

    goto :goto_e

    .line 367
    :cond_25
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v11, 0x77

    if-eq v10, v11, :cond_26

    const/16 v10, 0x3087

    aput-char v10, v4, v15

    goto :goto_e

    :cond_26
    aput-char v16, v4, v15

    goto :goto_e

    .line 380
    :cond_27
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v11, 0x64

    if-eq v10, v11, :cond_28

    const/16 v11, 0x74

    if-eq v10, v11, :cond_28

    const/16 v11, 0x77

    if-eq v10, v11, :cond_28

    aput-char v3, v4, v15

    goto :goto_e

    :cond_28
    aput-char v20, v4, v15

    goto :goto_e

    :cond_29
    aput-char v21, v4, v15

    goto :goto_e

    :cond_2a
    const/16 v10, 0x3083

    aput-char v10, v4, v15

    .line 393
    :goto_e
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    packed-switch v10, :pswitch_data_2

    :pswitch_5
    goto/16 :goto_4

    :pswitch_6
    aput-char v3, v4, v15

    const/16 v10, 0x61

    if-eq v8, v10, :cond_2f

    const/16 v10, 0x65

    if-eq v8, v10, :cond_2e

    const/16 v10, 0x69

    if-eq v8, v10, :cond_2d

    const/16 v10, 0x6f

    if-eq v8, v10, :cond_2c

    if-eq v8, v13, :cond_2b

    goto/16 :goto_4

    :cond_2b
    const/16 v10, 0x3085

    const/4 v11, 0x0

    aput-char v10, v4, v11

    goto/16 :goto_10

    :cond_2c
    const/4 v11, 0x0

    const/16 v10, 0x3087

    aput-char v10, v4, v11

    goto/16 :goto_10

    :cond_2d
    const/4 v11, 0x0

    aput-char v20, v4, v11

    goto/16 :goto_10

    :cond_2e
    const/4 v11, 0x0

    aput-char v21, v4, v11

    goto/16 :goto_10

    :cond_2f
    const/4 v11, 0x0

    const/16 v10, 0x3083

    aput-char v10, v4, v11

    goto/16 :goto_10

    :pswitch_7
    const/16 v10, 0x3046

    const/4 v11, 0x0

    aput-char v10, v4, v11

    goto/16 :goto_10

    :pswitch_8
    const/4 v11, 0x0

    .line 411
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v12, 0x68

    if-ne v10, v12, :cond_31

    const/16 v10, 0x3066

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_9
    const/4 v11, 0x0

    const/16 v10, 0x3057

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_a
    const/4 v11, 0x0

    const/16 v10, 0x308a

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_b
    const/4 v11, 0x0

    const/16 v10, 0x3074

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_c
    const/4 v11, 0x0

    const/16 v10, 0x306b

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_d
    const/4 v11, 0x0

    const/16 v10, 0x307f

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_e
    const/4 v11, 0x0

    const/16 v10, 0x304d

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_f
    const/4 v11, 0x0

    aput-char v17, v4, v11

    goto :goto_10

    :pswitch_10
    const/4 v11, 0x0

    const/16 v10, 0x3072

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_11
    const/4 v11, 0x0

    const/16 v10, 0x304e

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_12
    const/4 v11, 0x0

    aput-char v18, v4, v11

    goto :goto_10

    :pswitch_13
    const/4 v11, 0x0

    .line 419
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v12, 0x68

    if-ne v10, v12, :cond_30

    const/16 v10, 0x3067

    goto :goto_f

    :cond_30
    const/16 v10, 0x3062

    :goto_f
    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_14
    const/4 v11, 0x0

    :cond_31
    const/16 v10, 0x3061

    aput-char v10, v4, v11

    goto :goto_10

    :pswitch_15
    const/4 v11, 0x0

    const/16 v10, 0x3073

    aput-char v10, v4, v11

    :goto_10
    aget-char v10, v4, v11

    if-eqz v10, :cond_32

    aget-char v10, v4, v15

    if-eqz v10, :cond_32

    .line 570
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->setLength(I)V

    aget-char v6, v4, v11

    .line 571
    invoke-static {v2, v6}, Lkl/ime/oh/Ja;->toKata(ZC)C

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-char v4, v4, v15

    if-eq v4, v3, :cond_8

    .line 574
    invoke-static {v2, v4}, Lkl/ime/oh/Ja;->toKata(ZC)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    :cond_32
    move v9, v14

    :cond_33
    :goto_11
    sub-int/2addr v7, v9

    if-ne v7, v15, :cond_44

    if-ltz v9, :cond_44

    const/16 v3, 0x27

    if-eq v8, v3, :cond_40

    const/16 v3, 0x3094

    const/16 v4, 0x61

    if-eq v8, v4, :cond_3f

    const/16 v4, 0x65

    if-eq v8, v4, :cond_3d

    const/16 v4, 0x69

    if-eq v8, v4, :cond_3b

    if-eq v8, v13, :cond_38

    const/16 v4, 0x77

    if-eq v8, v4, :cond_36

    const/16 v4, 0x5c0f

    if-eq v8, v4, :cond_35

    packed-switch v8, :pswitch_data_3

    .line 598
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v4, 0x6e6961

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-nez v3, :cond_34

    invoke-static {v8}, Lkl/ime/oh/UR;->abc(C)Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    if-ne v8, v3, :cond_34

    const/16 v11, 0x3063

    move v3, v8

    goto/16 :goto_14

    .line 913
    :pswitch_16
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    packed-switch v4, :pswitch_data_4

    :pswitch_17
    goto/16 :goto_12

    :pswitch_18
    const/16 v11, 0x305e

    goto/16 :goto_13

    :pswitch_19
    const/16 v11, 0x3088

    goto/16 :goto_13

    :pswitch_1a
    const/16 v11, 0x3092

    goto/16 :goto_13

    :pswitch_1b
    const/16 v3, 0x3049

    const v4, 0x6e6961

    const/16 v11, 0x3094

    goto/16 :goto_23

    :pswitch_1c
    const/4 v3, 0x0

    const v4, 0x6e6961

    const/16 v11, 0x3068

    goto/16 :goto_23

    :pswitch_1d
    const/16 v11, 0x305d

    goto :goto_13

    :pswitch_1e
    const/16 v11, 0x308d

    goto :goto_13

    :pswitch_1f
    const/16 v11, 0x307d

    goto :goto_13

    :pswitch_20
    const/16 v11, 0x306e

    goto :goto_13

    :pswitch_21
    const/16 v11, 0x3082

    goto :goto_13

    :pswitch_22
    const/4 v3, 0x0

    const v4, 0x6e6961

    const/16 v11, 0x3049

    goto/16 :goto_23

    :pswitch_23
    const/16 v16, 0x3087

    const/16 v3, 0x3087

    const v4, 0x6e6961

    const/16 v11, 0x3058

    goto/16 :goto_23

    :pswitch_24
    const/16 v11, 0x307b

    goto :goto_13

    :pswitch_25
    const/16 v11, 0x3054

    goto :goto_13

    :pswitch_26
    const/16 v3, 0x3049

    const v4, 0x6e6961

    const/16 v11, 0x3075

    goto/16 :goto_23

    :pswitch_27
    const/16 v11, 0x3069

    goto :goto_13

    :pswitch_28
    const/16 v11, 0x3053

    goto :goto_13

    :pswitch_29
    const/16 v11, 0x307c

    goto :goto_13

    .line 605
    :pswitch_2a
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    if-ne v8, v3, :cond_34

    const/16 v11, 0x3093

    goto :goto_13

    :cond_34
    :goto_12
    const/4 v3, 0x0

    const v4, 0x6e6961

    const/4 v11, 0x0

    goto/16 :goto_23

    .line 587
    :cond_35
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lkl/ime/oh/Ja;->jaTog(C)C

    move-result v11

    :goto_13
    const/4 v3, 0x0

    :goto_14
    const v4, 0x6e6961

    goto/16 :goto_23

    .line 617
    :cond_36
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    const/16 v4, 0x78

    if-eq v3, v4, :cond_37

    const/4 v11, 0x0

    goto :goto_13

    :cond_37
    const/16 v3, 0x308e

    const/16 v11, 0x308e

    goto :goto_13

    .line 767
    :cond_38
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    packed-switch v4, :pswitch_data_5

    :pswitch_2b
    const/4 v10, 0x0

    :goto_15
    const/16 v19, 0x0

    goto :goto_16

    :pswitch_2c
    const/16 v10, 0x305a

    goto :goto_15

    :pswitch_2d
    const/16 v10, 0x3086

    goto :goto_15

    :pswitch_2e
    const/16 v10, 0x3046

    goto :goto_15

    :pswitch_2f
    const/16 v10, 0x3094

    goto :goto_15

    .line 785
    :pswitch_30
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v3, v3, Lkl/ime/oh/LC;->ul:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    const v4, 0x6e6961

    if-eq v3, v4, :cond_3a

    const v4, 0x757972

    if-eq v3, v4, :cond_39

    const/16 v10, 0x3064

    goto :goto_15

    :cond_39
    const/16 v10, 0x3068

    const/16 v19, 0x3045

    goto :goto_16

    :cond_3a
    const/16 v10, 0x309a

    const/16 v10, 0x3068

    const/16 v19, 0x309a

    goto :goto_16

    :pswitch_31
    const/16 v10, 0x3059

    goto :goto_15

    :pswitch_32
    const/16 v10, 0x308b

    goto :goto_15

    :pswitch_33
    const/16 v10, 0x3077

    goto :goto_15

    :pswitch_34
    const/16 v10, 0x306c

    goto :goto_15

    :pswitch_35
    const/16 v10, 0x3080

    goto :goto_15

    :pswitch_36
    const/16 v10, 0x3045

    goto :goto_15

    :pswitch_37
    const/16 v10, 0x3085

    const/16 v10, 0x3058

    const/16 v19, 0x3085

    goto :goto_16

    :pswitch_38
    const/16 v10, 0x3050

    goto :goto_15

    :pswitch_39
    const/16 v10, 0x3075

    goto :goto_15

    :pswitch_3a
    const/16 v10, 0x3065

    goto :goto_15

    :pswitch_3b
    const/16 v10, 0x304f

    goto :goto_15

    :pswitch_3c
    const/16 v10, 0x3076

    goto :goto_15

    :goto_16
    move v11, v10

    move/from16 v3, v19

    goto :goto_14

    .line 690
    :cond_3b
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    packed-switch v4, :pswitch_data_6

    :pswitch_3d
    const/4 v11, 0x0

    :goto_17
    const/16 v16, 0x0

    goto/16 :goto_1a

    :pswitch_3e
    const/16 v3, 0x3044

    const/16 v11, 0x3044

    goto :goto_17

    :pswitch_3f
    const/16 v11, 0x3046

    goto :goto_18

    :pswitch_40
    const/16 v11, 0x3094

    goto :goto_18

    .line 710
    :pswitch_41
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v3, v3, Lkl/ime/oh/LC;->ul:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    const v4, 0x6e6961

    if-eq v3, v4, :cond_3c

    const v4, 0x757972

    if-eq v3, v4, :cond_3c

    goto :goto_19

    :cond_3c
    const/16 v3, 0x3066

    const/16 v11, 0x3066

    goto :goto_18

    :pswitch_42
    const/16 v3, 0x3057

    const/16 v11, 0x3057

    goto :goto_17

    :pswitch_43
    const/16 v3, 0x308a

    const/16 v11, 0x308a

    goto :goto_17

    :pswitch_44
    const/16 v3, 0x3074

    const/16 v11, 0x3074

    goto :goto_17

    :pswitch_45
    const/16 v3, 0x306b

    const/16 v11, 0x306b

    goto :goto_17

    :pswitch_46
    const/16 v3, 0x307f

    const/16 v11, 0x307f

    goto :goto_17

    :pswitch_47
    const/16 v11, 0x3043

    goto :goto_17

    :pswitch_48
    const/16 v3, 0x304d

    const/16 v11, 0x304d

    goto :goto_17

    :pswitch_49
    const/16 v11, 0x3058

    goto :goto_17

    :pswitch_4a
    const/16 v3, 0x3072

    const/16 v11, 0x3072

    goto :goto_17

    :pswitch_4b
    const/16 v3, 0x304e

    const/16 v11, 0x304e

    goto :goto_17

    :pswitch_4c
    const/16 v11, 0x3075

    :goto_18
    const/16 v16, 0x3043

    goto :goto_1a

    :pswitch_4d
    const/16 v3, 0x3062

    const/16 v11, 0x3062

    goto :goto_17

    :goto_19
    :pswitch_4e
    const/16 v3, 0x3061

    const/16 v11, 0x3061

    goto :goto_17

    :pswitch_4f
    const/16 v3, 0x3073

    const/16 v11, 0x3073

    goto :goto_17

    :goto_1a
    move/from16 v3, v16

    goto/16 :goto_14

    .line 841
    :cond_3d
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    packed-switch v4, :pswitch_data_7

    :pswitch_50
    const v4, 0x6e6961

    const/4 v11, 0x0

    :goto_1b
    const/16 v16, 0x0

    goto/16 :goto_1e

    :pswitch_51
    const/16 v3, 0x305c

    const v4, 0x6e6961

    const/16 v11, 0x305c

    goto :goto_1b

    :pswitch_52
    const/16 v3, 0x3044

    const v4, 0x6e6961

    const/16 v11, 0x3044

    goto :goto_1c

    :pswitch_53
    const v4, 0x6e6961

    const/16 v11, 0x3046

    goto :goto_1c

    :pswitch_54
    const v4, 0x6e6961

    const/16 v11, 0x3094

    goto :goto_1c

    :pswitch_55
    const/16 v3, 0x3066

    const v4, 0x6e6961

    const/16 v11, 0x3066

    goto :goto_1b

    :pswitch_56
    const v4, 0x6e6961

    goto/16 :goto_1d

    :pswitch_57
    const/16 v3, 0x308c

    const v4, 0x6e6961

    const/16 v11, 0x308c

    goto :goto_1b

    :pswitch_58
    const/16 v3, 0x307a

    const v4, 0x6e6961

    const/16 v11, 0x307a

    goto :goto_1b

    :pswitch_59
    const/16 v3, 0x306d

    const v4, 0x6e6961

    const/16 v11, 0x306d

    goto :goto_1b

    :pswitch_5a
    const/16 v3, 0x3081

    const v4, 0x6e6961

    const/16 v11, 0x3081

    goto :goto_1b

    :pswitch_5b
    const v4, 0x6e6961

    const/16 v11, 0x3047

    goto :goto_1b

    :pswitch_5c
    const/16 v3, 0x3051

    const v4, 0x6e6961

    const/16 v11, 0x3051

    goto :goto_1b

    :pswitch_5d
    const v4, 0x6e6961

    const/16 v11, 0x3058

    goto :goto_1c

    :pswitch_5e
    const/16 v3, 0x3078

    const v4, 0x6e6961

    const/16 v11, 0x3078

    goto :goto_1b

    :pswitch_5f
    const/16 v3, 0x3052

    const v4, 0x6e6961

    const/16 v11, 0x3052

    goto :goto_1b

    :pswitch_60
    const v4, 0x6e6961

    const/16 v11, 0x3075

    :goto_1c
    const/16 v16, 0x3047

    goto :goto_1e

    :pswitch_61
    const/16 v3, 0x3067

    const v4, 0x6e6961

    const/16 v11, 0x3067

    goto/16 :goto_1b

    .line 852
    :pswitch_62
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v4, 0x6e6961

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_3e

    const/16 v3, 0x30bb

    const/16 v7, 0x309a

    const/16 v11, 0x30bb

    const/16 v16, 0x309a

    goto :goto_1e

    :cond_3e
    :goto_1d
    const/16 v3, 0x305b

    const/16 v11, 0x305b

    goto/16 :goto_1b

    :pswitch_63
    const v4, 0x6e6961

    const/16 v3, 0x3079

    const/16 v11, 0x3079

    goto/16 :goto_1b

    :goto_1e
    move/from16 v3, v16

    goto/16 :goto_23

    :cond_3f
    const v4, 0x6e6961

    .line 624
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v7

    packed-switch v7, :pswitch_data_8

    :pswitch_64
    const/4 v11, 0x0

    :goto_1f
    const/16 v22, 0x0

    goto :goto_21

    :pswitch_65
    const/16 v3, 0x3056

    const/16 v11, 0x3056

    goto :goto_1f

    :pswitch_66
    const/16 v3, 0x3084

    const/16 v11, 0x3084

    goto :goto_1f

    :pswitch_67
    const/16 v3, 0x308f

    const/16 v11, 0x308f

    goto :goto_1f

    :pswitch_68
    const/16 v11, 0x3094

    goto :goto_20

    :pswitch_69
    const/16 v3, 0x305f

    const/16 v11, 0x305f

    goto :goto_1f

    :pswitch_6a
    const/16 v3, 0x3055

    const/16 v11, 0x3055

    goto :goto_1f

    :pswitch_6b
    const/16 v3, 0x3089

    const/16 v11, 0x3089

    goto :goto_1f

    :pswitch_6c
    const/16 v3, 0x3071

    const/16 v11, 0x3071

    goto :goto_1f

    :pswitch_6d
    const/16 v3, 0x306a

    const/16 v11, 0x306a

    goto :goto_1f

    :pswitch_6e
    const/16 v3, 0x307e

    const/16 v11, 0x307e

    goto :goto_1f

    :pswitch_6f
    const/16 v11, 0x3041

    goto :goto_1f

    :pswitch_70
    const/16 v3, 0x3083

    const/16 v11, 0x3058

    const/16 v22, 0x3083

    goto :goto_21

    :pswitch_71
    const/16 v3, 0x306f

    const/16 v11, 0x306f

    goto :goto_1f

    :pswitch_72
    const/16 v3, 0x304c

    const/16 v11, 0x304c

    goto :goto_1f

    :pswitch_73
    const/16 v11, 0x3075

    :goto_20
    const/16 v22, 0x3041

    goto :goto_21

    :pswitch_74
    const/16 v3, 0x3060

    const/16 v11, 0x3060

    goto :goto_1f

    :pswitch_75
    const/16 v3, 0x304b

    const/16 v11, 0x304b

    goto :goto_1f

    :pswitch_76
    const/16 v3, 0x3070

    const/16 v11, 0x3070

    goto :goto_1f

    :goto_21
    move/from16 v3, v22

    goto :goto_23

    :cond_40
    const v4, 0x6e6961

    .line 609
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    const/16 v7, 0x6d

    if-eq v3, v7, :cond_41

    const/16 v7, 0x6e

    if-eq v3, v7, :cond_41

    const/4 v11, 0x0

    goto :goto_22

    :cond_41
    const/16 v3, 0x3093

    const/16 v11, 0x3093

    :goto_22
    const/4 v3, 0x0

    :goto_23
    if-eqz v11, :cond_43

    .line 980
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 981
    invoke-static {v2, v11}, Lkl/ime/oh/Ja;->toKata(ZC)C

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_42

    .line 985
    invoke-static {v2, v3}, Lkl/ime/oh/Ja;->toKata(ZC)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_42
    const/4 v6, 0x1

    goto :goto_24

    .line 988
    :cond_43
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_24

    :cond_44
    const v4, 0x6e6961

    :goto_24
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_45
    if-nez v6, :cond_46

    .line 994
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v2, v2, Lkl/ime/oh/W;->dc:[C

    const/4 v3, 0x0

    aget-char v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_46
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x66
        :pswitch_4
        :pswitch_3
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x72
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x62
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_5
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_5
        :pswitch_f
        :pswitch_e
        :pswitch_5
        :pswitch_d
        :pswitch_c
        :pswitch_5
        :pswitch_b
        :pswitch_5
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_5
        :pswitch_5
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_f
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x6d
        :pswitch_2a
        :pswitch_2a
        :pswitch_16
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x62
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_17
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_17
        :pswitch_23
        :pswitch_28
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_17
        :pswitch_1f
        :pswitch_17
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_17
        :pswitch_1b
        :pswitch_1a
        :pswitch_22
        :pswitch_19
        :pswitch_18
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x62
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_2b
        :pswitch_39
        :pswitch_38
        :pswitch_39
        :pswitch_2b
        :pswitch_37
        :pswitch_3b
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_2b
        :pswitch_33
        :pswitch_2b
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2b
        :pswitch_2f
        :pswitch_2e
        :pswitch_36
        :pswitch_2d
        :pswitch_2c
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x62
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_3d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_3d
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_3d
        :pswitch_44
        :pswitch_3d
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_3d
        :pswitch_40
        :pswitch_3f
        :pswitch_47
        :pswitch_3e
        :pswitch_49
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x62
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_50
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_50
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_50
        :pswitch_58
        :pswitch_50
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_50
        :pswitch_54
        :pswitch_53
        :pswitch_5b
        :pswitch_52
        :pswitch_51
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x62
        :pswitch_76
        :pswitch_75
        :pswitch_74
        :pswitch_64
        :pswitch_73
        :pswitch_72
        :pswitch_71
        :pswitch_64
        :pswitch_70
        :pswitch_75
        :pswitch_6f
        :pswitch_6e
        :pswitch_6d
        :pswitch_64
        :pswitch_6c
        :pswitch_64
        :pswitch_6b
        :pswitch_6a
        :pswitch_69
        :pswitch_64
        :pswitch_68
        :pswitch_67
        :pswitch_6f
        :pswitch_66
        :pswitch_65
    .end packed-switch

    :array_0
    .array-data 2
        0x0s
        0x0s
    .end array-data
.end method

.method private jaIme(I)V
    .locals 1

    const/4 v0, 0x0

    .line 1022
    invoke-direct {p0, v0, p1}, Lkl/ime/oh/Ja;->jaAdd(II)V

    return-void
.end method

.method static jaTog(C)C
    .locals 1

    const/16 v0, 0x308e

    if-eq p0, v0, :cond_1

    const/16 v0, 0x308f

    if-eq p0, v0, :cond_0

    sparse-switch p0, :sswitch_data_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    packed-switch p0, :pswitch_data_3

    packed-switch p0, :pswitch_data_4

    packed-switch p0, :pswitch_data_5

    packed-switch p0, :pswitch_data_6

    packed-switch p0, :pswitch_data_7

    goto/16 :goto_1

    :pswitch_0
    const/16 p0, 0x30ed

    goto/16 :goto_1

    :pswitch_1
    const/16 p0, 0x30ec

    goto/16 :goto_1

    :pswitch_2
    const/16 p0, 0x30eb

    goto/16 :goto_1

    :pswitch_3
    const/16 p0, 0x30ea

    goto/16 :goto_1

    :pswitch_4
    const/16 p0, 0x30e9

    goto/16 :goto_1

    :pswitch_5
    const/16 p0, 0x30e0

    goto/16 :goto_1

    :pswitch_6
    const/16 p0, 0x30db

    goto/16 :goto_1

    :pswitch_7
    const/16 p0, 0x30d8

    goto/16 :goto_1

    :pswitch_8
    const/16 p0, 0x30d5

    goto/16 :goto_1

    :pswitch_9
    const/16 p0, 0x30d2

    goto/16 :goto_1

    :pswitch_a
    const/16 p0, 0x30cf

    goto/16 :goto_1

    :pswitch_b
    const/16 p0, 0x30cc

    goto/16 :goto_1

    :pswitch_c
    const/16 p0, 0x30c8

    goto/16 :goto_1

    :pswitch_d
    const/16 p0, 0x30b9

    goto/16 :goto_1

    :pswitch_e
    const/16 p0, 0x30b7

    goto/16 :goto_1

    :pswitch_f
    const/16 p0, 0x30af

    goto/16 :goto_1

    :pswitch_10
    const/16 p0, 0x30f2

    goto/16 :goto_1

    :pswitch_11
    const/16 p0, 0x30f1

    goto/16 :goto_1

    :pswitch_12
    const/16 p0, 0x30f0

    goto/16 :goto_1

    :pswitch_13
    const/16 p0, 0x30ee

    goto/16 :goto_1

    :pswitch_14
    const/16 p0, 0x30b1

    goto/16 :goto_1

    :pswitch_15
    const/16 p0, 0x30ab

    goto/16 :goto_1

    :pswitch_16
    const/16 p0, 0x30a5

    goto/16 :goto_1

    :pswitch_17
    const/16 p0, 0x30fa

    goto/16 :goto_1

    :pswitch_18
    const/16 p0, 0x30f9

    goto/16 :goto_1

    :pswitch_19
    const/16 p0, 0x30f8

    goto/16 :goto_1

    :pswitch_1a
    const/16 p0, 0x30f7

    goto/16 :goto_1

    :pswitch_1b
    const/16 p0, 0x30ef

    goto/16 :goto_1

    :pswitch_1c
    const/16 p0, 0x31ff

    goto/16 :goto_1

    :pswitch_1d
    const/16 p0, 0x31fe

    goto/16 :goto_1

    :pswitch_1e
    const/16 p0, 0x31fd

    goto/16 :goto_1

    :pswitch_1f
    const/16 p0, 0x31fc

    goto/16 :goto_1

    :pswitch_20
    const/16 p0, 0x31fb

    goto :goto_1

    :pswitch_21
    const/16 p0, 0x31f9

    goto :goto_1

    :pswitch_22
    const/16 p0, 0x31f8

    goto :goto_1

    :pswitch_23
    const/16 p0, 0x31f7

    goto :goto_1

    :pswitch_24
    const/16 p0, 0x31f6

    goto :goto_1

    :pswitch_25
    const/16 p0, 0x31f5

    goto :goto_1

    :pswitch_26
    const/16 p0, 0x31f3

    goto :goto_1

    :pswitch_27
    const/16 p0, 0x31f2

    goto :goto_1

    :pswitch_28
    const/16 p0, 0x31f1

    goto :goto_1

    :pswitch_29
    const/16 p0, 0x30f6

    goto :goto_1

    :pswitch_2a
    const/16 p0, 0x31f0

    goto :goto_1

    :pswitch_2b
    const/16 p0, 0x30f5

    goto :goto_1

    :pswitch_2c
    const/16 p0, 0x30f4

    goto :goto_1

    :pswitch_2d
    const/16 p0, 0x30a6

    goto :goto_1

    :pswitch_2e
    const/16 p0, 0x3051

    goto :goto_1

    :pswitch_2f
    const/16 p0, 0x304b

    goto :goto_1

    :pswitch_30
    const/16 p0, 0x3046

    goto :goto_1

    :sswitch_0
    const/16 p0, 0x31fa

    goto :goto_1

    :sswitch_1
    const/16 p0, 0x31f4

    goto :goto_1

    :pswitch_31
    :sswitch_2
    add-int/lit8 p0, p0, -0x2

    goto :goto_0

    :sswitch_3
    const/16 p0, 0x3096

    goto :goto_1

    :sswitch_4
    const/16 p0, 0x3095

    goto :goto_1

    :sswitch_5
    const/16 p0, 0x3045

    goto :goto_1

    :sswitch_6
    const/16 p0, 0x3094

    goto :goto_1

    :cond_0
    :pswitch_32
    :sswitch_7
    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_1
    :pswitch_33
    :sswitch_8
    add-int/lit8 p0, p0, 0x1

    :goto_0
    int-to-char p0, p0

    :goto_1
    return p0

    :sswitch_data_0
    .sparse-switch
        0x3041 -> :sswitch_8
        0x3042 -> :sswitch_7
        0x3043 -> :sswitch_8
        0x3044 -> :sswitch_7
        0x3045 -> :sswitch_6
        0x3046 -> :sswitch_5
        0x3047 -> :sswitch_8
        0x3048 -> :sswitch_7
        0x3049 -> :sswitch_8
        0x304a -> :sswitch_7
        0x304b -> :sswitch_8
        0x304c -> :sswitch_4
        0x304d -> :sswitch_8
        0x304e -> :sswitch_7
        0x304f -> :sswitch_8
        0x3050 -> :sswitch_7
        0x3051 -> :sswitch_8
        0x3052 -> :sswitch_3
        0x3053 -> :sswitch_8
        0x3054 -> :sswitch_7
        0x3055 -> :sswitch_8
        0x3056 -> :sswitch_7
        0x3057 -> :sswitch_8
        0x3058 -> :sswitch_7
        0x3059 -> :sswitch_8
        0x305a -> :sswitch_7
        0x305b -> :sswitch_8
        0x305c -> :sswitch_7
        0x305d -> :sswitch_8
        0x305e -> :sswitch_7
        0x305f -> :sswitch_8
        0x3060 -> :sswitch_7
        0x3061 -> :sswitch_8
        0x3062 -> :sswitch_7
        0x3063 -> :sswitch_8
        0x3064 -> :sswitch_8
        0x3065 -> :sswitch_2
        0x3066 -> :sswitch_8
        0x3067 -> :sswitch_7
        0x3068 -> :sswitch_8
        0x3069 -> :sswitch_7
        0x30cc -> :sswitch_1
        0x30e0 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x306f
        :pswitch_33
        :pswitch_33
        :pswitch_31
        :pswitch_33
        :pswitch_33
        :pswitch_31
        :pswitch_33
        :pswitch_33
        :pswitch_31
        :pswitch_33
        :pswitch_33
        :pswitch_31
        :pswitch_33
        :pswitch_33
        :pswitch_31
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3083
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x3094
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x30a1
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
        :pswitch_2d
        :pswitch_2c
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_2b
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_2a
        :pswitch_33
        :pswitch_29
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_28
        :pswitch_33
        :pswitch_27
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_33
        :pswitch_31
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_26
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x30cf
        :pswitch_33
        :pswitch_33
        :pswitch_25
        :pswitch_33
        :pswitch_33
        :pswitch_24
        :pswitch_33
        :pswitch_33
        :pswitch_23
        :pswitch_33
        :pswitch_33
        :pswitch_22
        :pswitch_33
        :pswitch_33
        :pswitch_21
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x30e3
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
        :pswitch_33
        :pswitch_32
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x30f4
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x31f0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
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
        :pswitch_0
    .end packed-switch
.end method

.method static toKata(ZC)C
    .locals 0

    if-eqz p0, :cond_0

    const/16 p0, 0x30a1

    .line 1026
    invoke-static {p1, p0}, Lkl/ime/oh/UR;->h2k(CI)C

    move-result p1

    :cond_0
    return p1
.end method


# virtual methods
.method public jaIme()Ljava/lang/String;
    .locals 2

    .line 8
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v0, p0, Lkl/ime/oh/Ja;->mTW:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 12
    invoke-direct {p0, v1}, Lkl/ime/oh/Ja;->jaIme(I)V

    .line 13
    invoke-virtual {p0}, Lkl/ime/oh/Ja;->jaMN()V

    iget-object v0, p0, Lkl/ime/oh/Ja;->mTW:Ljava/lang/StringBuilder;

    .line 14
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public jaK(Ljava/lang/StringBuilder;I)V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/Ja;->mTW:Ljava/lang/StringBuilder;

    .line 1034
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    .line 1035
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Lkl/ime/oh/Ja;->mTW:Ljava/lang/StringBuilder;

    .line 1037
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    invoke-static {v2, p2}, Lkl/ime/oh/UR;->h2k(CI)C

    move-result v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public jaMN()V
    .locals 10

    iget-object v0, p0, Lkl/ime/oh/Ja;->mTW:Ljava/lang/StringBuilder;

    .line 52
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v1}, Lkl/ime/oh/K;->uc()Z

    move-result v1

    .line 53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    .line 54
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v4, 0x6e6961

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    const/16 v5, 0x6e

    const/16 v6, 0x6d

    const/16 v7, 0x70

    const/16 v8, 0x6b

    const/4 v9, 0x0

    if-eqz v3, :cond_9

    if-nez v1, :cond_9

    :goto_0
    if-ge v9, v2, :cond_f

    .line 56
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    const/16 v3, 0x68

    if-eq v1, v3, :cond_7

    if-eq v1, v8, :cond_6

    if-eq v1, v7, :cond_5

    const/16 v4, 0x77

    if-eq v1, v4, :cond_4

    const/16 v4, 0x79

    if-eq v1, v4, :cond_3

    if-eq v1, v6, :cond_2

    if-eq v1, v5, :cond_1

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    const/16 v1, 0x31f3

    .line 61
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto/16 :goto_1

    :pswitch_1
    add-int/lit8 v1, v9, 0x1

    if-ge v1, v2, :cond_0

    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    if-ne v4, v3, :cond_0

    const-string v3, "\u31f2"

    invoke-virtual {v0, v9, v1, v3}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1

    :cond_0
    const/16 v1, 0x31f1

    .line 65
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto/16 :goto_1

    :pswitch_2
    add-int/lit8 v1, v9, -0x1

    if-ltz v1, :cond_8

    .line 171
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    packed-switch v1, :pswitch_data_1

    :pswitch_3
    const/16 v1, 0x31fb

    .line 188
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto/16 :goto_1

    :pswitch_4
    const/16 v1, 0x31ff

    .line 253
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :pswitch_5
    const/16 v1, 0x31fe

    .line 236
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :pswitch_6
    const/16 v1, 0x31fd

    .line 220
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :pswitch_7
    const/16 v1, 0x31fc

    .line 204
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :cond_1
    const/16 v1, 0x31f4

    .line 71
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :cond_2
    const/16 v1, 0x31fa

    .line 80
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :cond_3
    const/16 v1, 0x30a3

    .line 74
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :cond_4
    const/16 v1, 0x30a5

    .line 77
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :cond_5
    add-int/lit8 v1, v9, 0x1

    const-string v3, "\u31f7\u309a"

    .line 68
    invoke-virtual {v0, v9, v1, v3}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_6
    const/16 v1, 0x31f0

    .line 58
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :cond_7
    add-int/lit8 v1, v9, -0x1

    if-ltz v1, :cond_8

    .line 83
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    packed-switch v1, :pswitch_data_2

    :pswitch_8
    const/16 v1, 0x31f5

    .line 100
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :pswitch_9
    const/16 v1, 0x31f9

    .line 165
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :pswitch_a
    const/16 v1, 0x31f8

    .line 148
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :pswitch_b
    const/16 v1, 0x31f7

    .line 132
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_1

    :pswitch_c
    const/16 v1, 0x31f6

    .line 116
    invoke-virtual {v0, v9, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    :cond_8
    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 261
    :cond_9
    sget-object v3, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v3, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v3

    if-eqz v3, :cond_a

    xor-int/lit8 v1, v1, 0x1

    :cond_a
    :goto_2
    if-ge v9, v2, :cond_f

    .line 263
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    if-eq v3, v8, :cond_d

    if-eq v3, v7, :cond_d

    if-eq v3, v6, :cond_b

    if-eq v3, v5, :cond_b

    const/16 v4, 0x73

    if-eq v3, v4, :cond_d

    const/16 v4, 0x74

    if-eq v3, v4, :cond_d

    goto :goto_5

    :cond_b
    if-eqz v1, :cond_c

    const/16 v3, 0x30f3

    goto :goto_3

    :cond_c
    const/16 v3, 0x3093

    .line 272
    :goto_3
    invoke-virtual {v0, v9, v3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_5

    :cond_d
    if-eqz v1, :cond_e

    const/16 v3, 0x30c4

    goto :goto_4

    :cond_e
    const/16 v3, 0x3063

    .line 268
    :goto_4
    invoke-virtual {v0, v9, v3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_f
    return-void

    :pswitch_data_0
    .packed-switch 0x72
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x30a4
        :pswitch_7
        :pswitch_3
        :pswitch_6
        :pswitch_3
        :pswitch_5
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_7
        :pswitch_7
        :pswitch_3
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_6
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_7
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x30a4
        :pswitch_c
        :pswitch_8
        :pswitch_b
        :pswitch_8
        :pswitch_a
        :pswitch_8
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_c
        :pswitch_c
        :pswitch_8
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_b
        :pswitch_8
        :pswitch_9
        :pswitch_8
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_c
        :pswitch_a
        :pswitch_9
    .end packed-switch
.end method
