.class public Lkl/ime/oh/AP;
.super Ljava/lang/Object;
.source "AP.java"


# static fields
.field private static ra:Z = false

.field static seq:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aad(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 8

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1619
    :cond_0
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1620
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    .line 1623
    invoke-static {p0, v3, v1}, Lkl/ime/oh/AP;->ca(Ljava/lang/CharSequence;II)C

    move-result v4

    add-int/lit8 v5, v3, 0x1

    .line 1624
    invoke-static {p0, v5, v1}, Lkl/ime/oh/AP;->ca(Ljava/lang/CharSequence;II)C

    move-result v6

    .line 1625
    sget-object v7, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v7, v7, Lkl/ime/oh/S;->mdr:Lkl/ime/oh/Mdr;

    invoke-virtual {v7, v4, v6}, Lkl/ime/oh/Mdr;->lkp(CC)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 1627
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v3, v3, 0x2

    goto :goto_0

    .line 1630
    :cond_2
    invoke-static {v4, v6}, Lkl/ime/oh/AP;->pdk(CC)C

    move-result v7

    if-eqz v7, :cond_3

    move v4, v7

    const/4 v6, 0x0

    .line 1635
    :cond_3
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_1

    move v3, v5

    goto :goto_0

    .line 1643
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static am(CC)C
    .locals 9

    const/16 v0, 0x57

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0x55

    :goto_0
    const/16 v0, 0x41

    const/16 v1, 0x131

    const/16 v2, 0xf8

    const/16 v3, 0x75

    const/16 v4, 0x6f

    const/16 v5, 0x69

    const/16 v6, 0x65

    const/16 v7, 0x61

    const/16 v8, 0x31

    sparse-switch p0, :sswitch_data_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    packed-switch p0, :pswitch_data_3

    packed-switch p0, :pswitch_data_4

    packed-switch p0, :pswitch_data_5

    packed-switch p0, :pswitch_data_6

    packed-switch p0, :pswitch_data_7

    packed-switch p0, :pswitch_data_8

    goto/16 :goto_1

    :pswitch_0
    if-eq p1, v8, :cond_8

    if-eq p1, v0, :cond_7

    if-eq p1, v7, :cond_6

    if-eq p1, v6, :cond_5

    if-eq p1, v5, :cond_4

    if-eq p1, v4, :cond_3

    if-eq p1, v3, :cond_2

    if-eq p1, v2, :cond_1

    if-eq p1, v1, :cond_4

    goto/16 :goto_1

    :cond_1
    const/16 p0, 0x12dc

    return p0

    :cond_2
    const/16 p0, 0x12d9

    return p0

    :cond_3
    const/16 p0, 0x12de

    return p0

    :cond_4
    const/16 p0, 0x12da

    return p0

    :cond_5
    const/16 p0, 0x12dd

    return p0

    :cond_6
    const/16 p0, 0x12db

    return p0

    :cond_7
    const/16 p0, 0x12df

    return p0

    :cond_8
    const/16 p0, 0x12d8

    return p0

    :pswitch_1
    if-eq p1, v8, :cond_10

    if-eq p1, v0, :cond_f

    if-eq p1, v7, :cond_e

    if-eq p1, v6, :cond_d

    if-eq p1, v5, :cond_c

    if-eq p1, v4, :cond_b

    if-eq p1, v3, :cond_a

    if-eq p1, v2, :cond_9

    if-eq p1, v1, :cond_c

    goto/16 :goto_1

    :cond_9
    const/16 p0, 0x12ec

    return p0

    :cond_a
    const/16 p0, 0x12e9

    return p0

    :cond_b
    const/16 p0, 0x12ee

    return p0

    :cond_c
    const/16 p0, 0x12ea

    return p0

    :cond_d
    const/16 p0, 0x12ed

    return p0

    :cond_e
    const/16 p0, 0x12eb

    return p0

    :cond_f
    const/16 p0, 0x12ef

    return p0

    :cond_10
    const/16 p0, 0x12e8

    return p0

    :pswitch_2
    if-eq p1, v8, :cond_18

    if-eq p1, v0, :cond_17

    if-eq p1, v7, :cond_16

    if-eq p1, v6, :cond_15

    if-eq p1, v5, :cond_14

    if-eq p1, v4, :cond_13

    if-eq p1, v3, :cond_12

    if-eq p1, v2, :cond_11

    if-eq p1, v1, :cond_14

    goto/16 :goto_1

    :cond_11
    const/16 p0, 0x12cc

    return p0

    :cond_12
    const/16 p0, 0x12c9

    return p0

    :cond_13
    const/16 p0, 0x12ce

    return p0

    :cond_14
    const/16 p0, 0x12ca

    return p0

    :cond_15
    const/16 p0, 0x12cd

    return p0

    :cond_16
    const/16 p0, 0x12cb

    return p0

    :cond_17
    const/16 p0, 0x12cf

    return p0

    :cond_18
    const/16 p0, 0x12c8

    return p0

    :pswitch_3
    if-eq p1, v8, :cond_20

    if-eq p1, v0, :cond_1f

    if-eq p1, v7, :cond_1e

    if-eq p1, v6, :cond_1d

    if-eq p1, v5, :cond_1c

    if-eq p1, v4, :cond_1b

    if-eq p1, v3, :cond_1a

    if-eq p1, v2, :cond_19

    if-eq p1, v1, :cond_1c

    goto/16 :goto_1

    :cond_19
    const/16 p0, 0x123c

    return p0

    :cond_1a
    const/16 p0, 0x1239

    return p0

    :cond_1b
    const/16 p0, 0x123e

    return p0

    :cond_1c
    const/16 p0, 0x123a

    return p0

    :cond_1d
    const/16 p0, 0x123d

    return p0

    :cond_1e
    const/16 p0, 0x123b

    return p0

    :cond_1f
    const/16 p0, 0x123f

    return p0

    :cond_20
    const/16 p0, 0x1238

    return p0

    :pswitch_4
    if-eq p1, v8, :cond_28

    if-eq p1, v0, :cond_27

    if-eq p1, v7, :cond_26

    if-eq p1, v6, :cond_25

    if-eq p1, v5, :cond_24

    if-eq p1, v4, :cond_23

    if-eq p1, v3, :cond_22

    if-eq p1, v2, :cond_21

    if-eq p1, v1, :cond_24

    goto/16 :goto_1

    :cond_21
    const/16 p0, 0x1274

    return p0

    :cond_22
    const/16 p0, 0x1271

    return p0

    :cond_23
    const/16 p0, 0x1276

    return p0

    :cond_24
    const/16 p0, 0x1272

    return p0

    :cond_25
    const/16 p0, 0x1275

    return p0

    :cond_26
    const/16 p0, 0x1273

    return p0

    :cond_27
    const/16 p0, 0x1277

    return p0

    :cond_28
    const/16 p0, 0x1270

    return p0

    :pswitch_5
    if-eq p1, v8, :cond_30

    if-eq p1, v0, :cond_2f

    if-eq p1, v7, :cond_2e

    if-eq p1, v6, :cond_2d

    if-eq p1, v5, :cond_2c

    if-eq p1, v4, :cond_2b

    if-eq p1, v3, :cond_2a

    if-eq p1, v2, :cond_29

    if-eq p1, v1, :cond_2c

    goto/16 :goto_1

    :cond_29
    const/16 p0, 0x1234

    return p0

    :cond_2a
    const/16 p0, 0x1231

    return p0

    :cond_2b
    const/16 p0, 0x1236

    return p0

    :cond_2c
    const/16 p0, 0x1232

    return p0

    :cond_2d
    const/16 p0, 0x1235

    return p0

    :cond_2e
    const/16 p0, 0x1233

    return p0

    :cond_2f
    const/16 p0, 0x1237

    return p0

    :cond_30
    const/16 p0, 0x1230

    return p0

    :pswitch_6
    if-eq p1, v8, :cond_39

    if-eq p1, v0, :cond_38

    const/16 v0, 0x59

    if-eq p1, v0, :cond_37

    if-eq p1, v7, :cond_36

    if-eq p1, v6, :cond_35

    if-eq p1, v5, :cond_34

    if-eq p1, v4, :cond_33

    if-eq p1, v3, :cond_32

    if-eq p1, v2, :cond_31

    if-eq p1, v1, :cond_34

    goto/16 :goto_1

    :cond_31
    const/16 p0, 0x122c

    return p0

    :cond_32
    const/16 p0, 0x1229

    return p0

    :cond_33
    const/16 p0, 0x122e

    return p0

    :cond_34
    const/16 p0, 0x122a

    return p0

    :cond_35
    const/16 p0, 0x122d

    return p0

    :cond_36
    const/16 p0, 0x122b

    return p0

    :cond_37
    const/16 p0, 0x1358

    return p0

    :cond_38
    const/16 p0, 0x122f

    return p0

    :cond_39
    const/16 p0, 0x1228

    return p0

    :pswitch_7
    sparse-switch p1, :sswitch_data_1

    goto/16 :goto_1

    :sswitch_0
    const/16 p0, 0x1244

    return p0

    :sswitch_1
    const/16 p0, 0x1241

    return p0

    :sswitch_2
    const/16 p0, 0x1246

    return p0

    :sswitch_3
    const/16 p0, 0x1242

    return p0

    :sswitch_4
    const/16 p0, 0x1245

    return p0

    :sswitch_5
    const/16 p0, 0x1243

    return p0

    :sswitch_6
    const/16 p0, 0x1248

    return p0

    :sswitch_7
    const/16 p0, 0x124d

    return p0

    :sswitch_8
    const/16 p0, 0x124a

    return p0

    :sswitch_9
    const/16 p0, 0x124c

    return p0

    :sswitch_a
    const/16 p0, 0x124b

    return p0

    :sswitch_b
    const/16 p0, 0x1240

    return p0

    :pswitch_8
    sparse-switch p1, :sswitch_data_2

    goto/16 :goto_1

    :sswitch_c
    const/16 p0, 0x1354

    return p0

    :sswitch_d
    const/16 p0, 0x1351

    return p0

    :sswitch_e
    const/16 p0, 0x1356

    return p0

    :sswitch_f
    const/16 p0, 0x1352

    return p0

    :sswitch_10
    const/16 p0, 0x1355

    return p0

    :sswitch_11
    const/16 p0, 0x1353

    return p0

    :sswitch_12
    const/16 p0, 0x138c

    return p0

    :sswitch_13
    const/16 p0, 0x138f

    return p0

    :sswitch_14
    const/16 p0, 0x138d

    return p0

    :sswitch_15
    const/16 p0, 0x138e

    return p0

    :sswitch_16
    const/16 p0, 0x1357

    return p0

    :sswitch_17
    const/16 p0, 0x1350

    return p0

    :pswitch_9
    if-eq p1, v8, :cond_41

    if-eq p1, v0, :cond_40

    if-eq p1, v7, :cond_3f

    if-eq p1, v6, :cond_3e

    if-eq p1, v5, :cond_3d

    if-eq p1, v4, :cond_3c

    if-eq p1, v3, :cond_3b

    if-eq p1, v2, :cond_3a

    if-eq p1, v1, :cond_3d

    goto/16 :goto_1

    :cond_3a
    const/16 p0, 0x1294

    return p0

    :cond_3b
    const/16 p0, 0x1291

    return p0

    :cond_3c
    const/16 p0, 0x1296

    return p0

    :cond_3d
    const/16 p0, 0x1292

    return p0

    :cond_3e
    const/16 p0, 0x1295

    return p0

    :cond_3f
    const/16 p0, 0x1293

    return p0

    :cond_40
    const/16 p0, 0x1297

    return p0

    :cond_41
    const/16 p0, 0x1290

    return p0

    :pswitch_a
    sparse-switch p1, :sswitch_data_3

    goto/16 :goto_1

    :sswitch_18
    const/16 p0, 0x121c

    return p0

    :sswitch_19
    const/16 p0, 0x1219

    return p0

    :sswitch_1a
    const/16 p0, 0x121e

    return p0

    :sswitch_1b
    const/16 p0, 0x121a

    return p0

    :sswitch_1c
    const/16 p0, 0x121d

    return p0

    :sswitch_1d
    const/16 p0, 0x121b

    return p0

    :sswitch_1e
    const/16 p0, 0x1359

    return p0

    :sswitch_1f
    const/16 p0, 0x1380

    return p0

    :sswitch_20
    const/16 p0, 0x1383    # 7.0E-42f

    return p0

    :sswitch_21
    const/16 p0, 0x1381

    return p0

    :sswitch_22
    const/16 p0, 0x1382

    return p0

    :sswitch_23
    const/16 p0, 0x121f

    return p0

    :sswitch_24
    const/16 p0, 0x1218

    return p0

    :pswitch_b
    if-eq p1, v8, :cond_49

    if-eq p1, v0, :cond_48

    if-eq p1, v7, :cond_47

    if-eq p1, v6, :cond_46

    if-eq p1, v5, :cond_45

    if-eq p1, v4, :cond_44

    if-eq p1, v3, :cond_43

    if-eq p1, v2, :cond_42

    if-eq p1, v1, :cond_45

    goto/16 :goto_1

    :cond_42
    const/16 p0, 0x120c

    return p0

    :cond_43
    const/16 p0, 0x1209

    return p0

    :cond_44
    const/16 p0, 0x120e

    return p0

    :cond_45
    const/16 p0, 0x120a

    return p0

    :cond_46
    const/16 p0, 0x120d

    return p0

    :cond_47
    const/16 p0, 0x120b

    return p0

    :cond_48
    const/16 p0, 0x120f

    return p0

    :cond_49
    const/16 p0, 0x1208

    return p0

    :pswitch_c
    sparse-switch p1, :sswitch_data_4

    goto/16 :goto_1

    :sswitch_25
    const/16 p0, 0x12ac

    return p0

    :sswitch_26
    const/16 p0, 0x12a9

    return p0

    :sswitch_27
    const/16 p0, 0x12ae

    return p0

    :sswitch_28
    const/16 p0, 0x12aa

    return p0

    :sswitch_29
    const/16 p0, 0x12ad

    return p0

    :sswitch_2a
    const/16 p0, 0x12ab

    return p0

    :sswitch_2b
    const/16 p0, 0x12b0

    return p0

    :sswitch_2c
    const/16 p0, 0x12b5

    return p0

    :sswitch_2d
    const/16 p0, 0x12b2

    return p0

    :sswitch_2e
    const/16 p0, 0x12b4

    return p0

    :sswitch_2f
    const/16 p0, 0x12b3

    return p0

    :sswitch_30
    const/16 p0, 0x12a8

    return p0

    :pswitch_d
    if-eq p1, v8, :cond_51

    if-eq p1, v0, :cond_50

    if-eq p1, v7, :cond_4f

    if-eq p1, v6, :cond_4e

    if-eq p1, v5, :cond_4d

    if-eq p1, v4, :cond_4c

    if-eq p1, v3, :cond_4b

    if-eq p1, v2, :cond_4a

    if-eq p1, v1, :cond_4d

    goto/16 :goto_1

    :cond_4a
    const/16 p0, 0x1304

    return p0

    :cond_4b
    const/16 p0, 0x1301

    return p0

    :cond_4c
    const/16 p0, 0x1306

    return p0

    :cond_4d
    const/16 p0, 0x1302

    return p0

    :cond_4e
    const/16 p0, 0x1305

    return p0

    :cond_4f
    const/16 p0, 0x1303

    return p0

    :cond_50
    const/16 p0, 0x1307

    return p0

    :cond_51
    const/16 p0, 0x1300

    return p0

    :pswitch_e
    if-eq p1, v8, :cond_59

    if-eq p1, v0, :cond_58

    if-eq p1, v7, :cond_57

    if-eq p1, v6, :cond_56

    if-eq p1, v5, :cond_55

    if-eq p1, v4, :cond_54

    if-eq p1, v3, :cond_53

    if-eq p1, v2, :cond_52

    if-eq p1, v1, :cond_55

    goto/16 :goto_1

    :cond_52
    const/16 p0, 0x1204

    return p0

    :cond_53
    const/16 p0, 0x1201

    return p0

    :cond_54
    const/16 p0, 0x1206

    return p0

    :cond_55
    const/16 p0, 0x1202

    return p0

    :cond_56
    const/16 p0, 0x1205

    return p0

    :cond_57
    const/16 p0, 0x1203

    return p0

    :cond_58
    const/16 p0, 0x1207

    return p0

    :cond_59
    const/16 p0, 0x1200

    return p0

    :pswitch_f
    sparse-switch p1, :sswitch_data_5

    goto/16 :goto_1

    :sswitch_31
    const/16 p0, 0x130c

    return p0

    :sswitch_32
    const/16 p0, 0x1309

    return p0

    :sswitch_33
    const/16 p0, 0x130e

    return p0

    :sswitch_34
    const/16 p0, 0x130a

    return p0

    :sswitch_35
    const/16 p0, 0x130d

    return p0

    :sswitch_36
    const/16 p0, 0x130b

    return p0

    :sswitch_37
    const/16 p0, 0x1310

    return p0

    :sswitch_38
    const/16 p0, 0x1315

    return p0

    :sswitch_39
    const/16 p0, 0x1312

    return p0

    :sswitch_3a
    const/16 p0, 0x1314

    return p0

    :sswitch_3b
    const/16 p0, 0x1313

    return p0

    :sswitch_3c
    const/16 p0, 0x1308

    return p0

    :pswitch_10
    sparse-switch p1, :sswitch_data_6

    goto/16 :goto_1

    :sswitch_3d
    const/16 p0, 0x134c

    return p0

    :sswitch_3e
    const/16 p0, 0x1349

    return p0

    :sswitch_3f
    const/16 p0, 0x134e

    return p0

    :sswitch_40
    const/16 p0, 0x134a

    return p0

    :sswitch_41
    const/16 p0, 0x134d

    return p0

    :sswitch_42
    const/16 p0, 0x134b

    return p0

    :sswitch_43
    const/16 p0, 0x135a

    return p0

    :sswitch_44
    const/16 p0, 0x1388

    return p0

    :sswitch_45
    const/16 p0, 0x138b

    return p0

    :sswitch_46
    const/16 p0, 0x1389

    return p0

    :sswitch_47
    const/16 p0, 0x138a

    return p0

    :sswitch_48
    const/16 p0, 0x134f

    return p0

    :sswitch_49
    const/16 p0, 0x1348

    return p0

    :pswitch_11
    if-eq p1, v8, :cond_61

    if-eq p1, v0, :cond_60

    if-eq p1, v7, :cond_5f

    if-eq p1, v6, :cond_5e

    if-eq p1, v5, :cond_5d

    if-eq p1, v4, :cond_5c

    if-eq p1, v3, :cond_5b

    if-eq p1, v2, :cond_5a

    if-eq p1, v1, :cond_5d

    goto/16 :goto_1

    :cond_5a
    const/16 p0, 0x12f4

    return p0

    :cond_5b
    const/16 p0, 0x12f1

    return p0

    :cond_5c
    const/16 p0, 0x12f6

    return p0

    :cond_5d
    const/16 p0, 0x12f2

    return p0

    :cond_5e
    const/16 p0, 0x12f5

    return p0

    :cond_5f
    const/16 p0, 0x12f3

    return p0

    :cond_60
    const/16 p0, 0x12f7

    return p0

    :cond_61
    const/16 p0, 0x12f0

    return p0

    :pswitch_12
    if-eq p1, v8, :cond_69

    if-eq p1, v0, :cond_68

    if-eq p1, v7, :cond_67

    if-eq p1, v6, :cond_66

    if-eq p1, v5, :cond_65

    if-eq p1, v4, :cond_64

    if-eq p1, v3, :cond_63

    if-eq p1, v2, :cond_62

    if-eq p1, v1, :cond_65

    goto/16 :goto_1

    :cond_62
    const/16 p0, 0x132c

    return p0

    :cond_63
    const/16 p0, 0x1329

    return p0

    :cond_64
    const/16 p0, 0x132e

    return p0

    :cond_65
    const/16 p0, 0x132a

    return p0

    :cond_66
    const/16 p0, 0x132d

    return p0

    :cond_67
    const/16 p0, 0x132b

    return p0

    :cond_68
    const/16 p0, 0x132f

    return p0

    :cond_69
    const/16 p0, 0x1328

    return p0

    :pswitch_13
    sparse-switch p1, :sswitch_data_7

    goto/16 :goto_1

    :sswitch_4a
    const/16 p0, 0x1264

    return p0

    :sswitch_4b
    const/16 p0, 0x1261

    return p0

    :sswitch_4c
    const/16 p0, 0x1266

    return p0

    :sswitch_4d
    const/16 p0, 0x1262

    return p0

    :sswitch_4e
    const/16 p0, 0x1265

    return p0

    :sswitch_4f
    const/16 p0, 0x1263

    return p0

    :sswitch_50
    const/16 p0, 0x1384    # 7.001E-42f

    return p0

    :sswitch_51
    const/16 p0, 0x1387

    return p0

    :sswitch_52
    const/16 p0, 0x1385

    return p0

    :sswitch_53
    const/16 p0, 0x1386

    return p0

    :sswitch_54
    const/16 p0, 0x1267

    return p0

    :sswitch_55
    const/16 p0, 0x1260

    return p0

    :pswitch_14
    if-eq p1, v8, :cond_71

    if-eq p1, v0, :cond_70

    if-eq p1, v7, :cond_6f

    if-eq p1, v6, :cond_6e

    if-eq p1, v5, :cond_6d

    if-eq p1, v4, :cond_6c

    if-eq p1, v3, :cond_6b

    if-eq p1, v2, :cond_6a

    if-eq p1, v1, :cond_6d

    goto/16 :goto_1

    :cond_6a
    const/16 p0, 0x12e4

    return p0

    :cond_6b
    const/16 p0, 0x12e1

    return p0

    :cond_6c
    const/16 p0, 0x12e6

    return p0

    :cond_6d
    const/16 p0, 0x12e2

    return p0

    :cond_6e
    const/16 p0, 0x12e5

    return p0

    :cond_6f
    const/16 p0, 0x12e3

    return p0

    :cond_70
    const/16 p0, 0x12e7

    return p0

    :cond_71
    const/16 p0, 0x12e0

    return p0

    :pswitch_15
    if-eq p1, v8, :cond_79

    if-eq p1, v0, :cond_78

    if-eq p1, v7, :cond_77

    if-eq p1, v6, :cond_76

    if-eq p1, v5, :cond_75

    if-eq p1, v4, :cond_74

    if-eq p1, v3, :cond_73

    if-eq p1, v2, :cond_72

    if-eq p1, v1, :cond_75

    goto/16 :goto_1

    :cond_72
    const/16 p0, 0x126c

    return p0

    :cond_73
    const/16 p0, 0x1269

    return p0

    :cond_74
    const/16 p0, 0x126e

    return p0

    :cond_75
    const/16 p0, 0x126a

    return p0

    :cond_76
    const/16 p0, 0x126d

    return p0

    :cond_77
    const/16 p0, 0x126b

    return p0

    :cond_78
    const/16 p0, 0x126f

    return p0

    :cond_79
    const/16 p0, 0x1268

    return p0

    :pswitch_16
    if-eq p1, v8, :cond_81

    if-eq p1, v0, :cond_80

    if-eq p1, v7, :cond_7f

    if-eq p1, v6, :cond_7e

    if-eq p1, v5, :cond_7d

    if-eq p1, v4, :cond_7c

    if-eq p1, v3, :cond_7b

    if-eq p1, v2, :cond_7a

    if-eq p1, v1, :cond_7d

    goto/16 :goto_1

    :cond_7a
    const/16 p0, 0x1324

    return p0

    :cond_7b
    const/16 p0, 0x1321

    return p0

    :cond_7c
    const/16 p0, 0x1326

    return p0

    :cond_7d
    const/16 p0, 0x1322

    return p0

    :cond_7e
    const/16 p0, 0x1325

    return p0

    :cond_7f
    const/16 p0, 0x1323

    return p0

    :cond_80
    const/16 p0, 0x1327

    return p0

    :cond_81
    const/16 p0, 0x1320

    return p0

    :pswitch_17
    if-eq p1, v8, :cond_89

    if-eq p1, v0, :cond_88

    if-eq p1, v7, :cond_87

    if-eq p1, v6, :cond_86

    if-eq p1, v5, :cond_85

    if-eq p1, v4, :cond_84

    if-eq p1, v3, :cond_83

    if-eq p1, v2, :cond_82

    if-eq p1, v1, :cond_85

    goto/16 :goto_1

    :cond_82
    const/16 p0, 0x1224

    return p0

    :cond_83
    const/16 p0, 0x1221

    return p0

    :cond_84
    const/16 p0, 0x1226

    return p0

    :cond_85
    const/16 p0, 0x1222

    return p0

    :cond_86
    const/16 p0, 0x1225

    return p0

    :cond_87
    const/16 p0, 0x1223

    return p0

    :cond_88
    const/16 p0, 0x1227

    return p0

    :cond_89
    const/16 p0, 0x1220

    return p0

    :pswitch_18
    sparse-switch p1, :sswitch_data_8

    goto/16 :goto_1

    :sswitch_56
    const/16 p0, 0x1254

    return p0

    :sswitch_57
    const/16 p0, 0x125d

    return p0

    :sswitch_58
    const/16 p0, 0x1251

    return p0

    :sswitch_59
    const/16 p0, 0x1256

    return p0

    :sswitch_5a
    const/16 p0, 0x1252

    return p0

    :sswitch_5b
    const/16 p0, 0x1255

    return p0

    :sswitch_5c
    const/16 p0, 0x1253

    return p0

    :sswitch_5d
    const/16 p0, 0x1258

    return p0

    :sswitch_5e
    const/16 p0, 0x125a

    return p0

    :sswitch_5f
    const/16 p0, 0x125b

    return p0

    :sswitch_60
    const/16 p0, 0x125c

    return p0

    :sswitch_61
    const/16 p0, 0x1250

    return p0

    :pswitch_19
    if-eq p1, v8, :cond_91

    if-eq p1, v0, :cond_90

    if-eq p1, v7, :cond_8f

    if-eq p1, v6, :cond_8e

    if-eq p1, v5, :cond_8d

    if-eq p1, v4, :cond_8c

    if-eq p1, v3, :cond_8b

    if-eq p1, v2, :cond_8a

    if-eq p1, v1, :cond_8d

    goto/16 :goto_1

    :cond_8a
    const/16 p0, 0x1214

    return p0

    :cond_8b
    const/16 p0, 0x1211

    return p0

    :cond_8c
    const/16 p0, 0x1216

    return p0

    :cond_8d
    const/16 p0, 0x1212

    return p0

    :cond_8e
    const/16 p0, 0x1215

    return p0

    :cond_8f
    const/16 p0, 0x1213

    return p0

    :cond_90
    const/16 p0, 0x1217

    return p0

    :cond_91
    const/16 p0, 0x1210

    return p0

    :pswitch_1a
    sparse-switch p1, :sswitch_data_9

    goto/16 :goto_1

    :sswitch_62
    const/16 p0, 0x131c

    return p0

    :sswitch_63
    const/16 p0, 0x1319

    return p0

    :sswitch_64
    const/16 p0, 0x131e

    return p0

    :sswitch_65
    const/16 p0, 0x131a

    return p0

    :sswitch_66
    const/16 p0, 0x131d

    return p0

    :sswitch_67
    const/16 p0, 0x131b

    return p0

    :sswitch_68
    const/16 p0, 0x2d93

    return p0

    :sswitch_69
    const/16 p0, 0x2d96

    return p0

    :sswitch_6a
    const/16 p0, 0x2d94

    return p0

    :sswitch_6b
    const/16 p0, 0x2d95

    return p0

    :sswitch_6c
    const/16 p0, 0x131f

    return p0

    :sswitch_6d
    const/16 p0, 0x1318

    return p0

    :pswitch_1b
    if-eq p1, v8, :cond_99

    if-eq p1, v0, :cond_98

    if-eq p1, v7, :cond_97

    if-eq p1, v6, :cond_96

    if-eq p1, v5, :cond_95

    if-eq p1, v4, :cond_94

    if-eq p1, v3, :cond_93

    if-eq p1, v2, :cond_92

    if-eq p1, v1, :cond_95

    goto/16 :goto_1

    :cond_92
    const/16 p0, 0x12fc

    return p0

    :cond_93
    const/16 p0, 0x12f9

    return p0

    :cond_94
    const/16 p0, 0x12fe

    return p0

    :cond_95
    const/16 p0, 0x12fa

    return p0

    :cond_96
    const/16 p0, 0x12fd

    return p0

    :cond_97
    const/16 p0, 0x12fb

    return p0

    :cond_98
    const/16 p0, 0x12ff

    return p0

    :cond_99
    const/16 p0, 0x12f8

    return p0

    :pswitch_1c
    if-eq p1, v8, :cond_a1

    if-eq p1, v0, :cond_a0

    if-eq p1, v7, :cond_9f

    if-eq p1, v6, :cond_9e

    if-eq p1, v5, :cond_9d

    if-eq p1, v4, :cond_9c

    if-eq p1, v3, :cond_9b

    if-eq p1, v2, :cond_9a

    if-eq p1, v1, :cond_9d

    goto/16 :goto_1

    :cond_9a
    const/16 p0, 0x127c

    return p0

    :cond_9b
    const/16 p0, 0x1279

    return p0

    :cond_9c
    const/16 p0, 0x127e

    return p0

    :cond_9d
    const/16 p0, 0x127a

    return p0

    :cond_9e
    const/16 p0, 0x127d

    return p0

    :cond_9f
    const/16 p0, 0x127b

    return p0

    :cond_a0
    const/16 p0, 0x127f

    return p0

    :cond_a1
    const/16 p0, 0x1278

    return p0

    :pswitch_1d
    :sswitch_6e
    if-eq p1, v8, :cond_a9

    if-eq p1, v0, :cond_a8

    if-eq p1, v7, :cond_a7

    if-eq p1, v6, :cond_a6

    if-eq p1, v5, :cond_a5

    if-eq p1, v4, :cond_a4

    if-eq p1, v3, :cond_a3

    if-eq p1, v2, :cond_a2

    if-eq p1, v1, :cond_a5

    goto/16 :goto_1

    :cond_a2
    const/16 p0, 0x1334

    return p0

    :cond_a3
    const/16 p0, 0x1331

    return p0

    :cond_a4
    const/16 p0, 0x1336

    return p0

    :cond_a5
    const/16 p0, 0x1332

    return p0

    :cond_a6
    const/16 p0, 0x1335

    return p0

    :cond_a7
    const/16 p0, 0x1333

    return p0

    :cond_a8
    const/16 p0, 0x1337

    return p0

    :cond_a9
    const/16 p0, 0x1330

    return p0

    :pswitch_1e
    :sswitch_6f
    if-eq p1, v8, :cond_b1

    if-eq p1, v0, :cond_b0

    if-eq p1, v7, :cond_af

    if-eq p1, v6, :cond_ae

    if-eq p1, v5, :cond_ad

    if-eq p1, v4, :cond_ac

    if-eq p1, v3, :cond_ab

    if-eq p1, v2, :cond_aa

    if-eq p1, v1, :cond_ad

    goto/16 :goto_1

    :cond_aa
    const/16 p0, 0x133c

    return p0

    :cond_ab
    const/16 p0, 0x1339

    return p0

    :cond_ac
    const/16 p0, 0x133e

    return p0

    :cond_ad
    const/16 p0, 0x133a

    return p0

    :cond_ae
    const/16 p0, 0x133d

    return p0

    :cond_af
    const/16 p0, 0x133b

    return p0

    :cond_b0
    const/16 p0, 0x133f

    return p0

    :cond_b1
    const/16 p0, 0x1338

    return p0

    :sswitch_70
    if-eq p1, v8, :cond_b9

    if-eq p1, v0, :cond_b8

    if-eq p1, v7, :cond_b7

    if-eq p1, v6, :cond_b6

    if-eq p1, v5, :cond_b5

    if-eq p1, v4, :cond_b4

    if-eq p1, v3, :cond_b3

    if-eq p1, v2, :cond_b2

    if-eq p1, v1, :cond_b5

    goto/16 :goto_1

    :cond_b2
    const/16 p0, 0x129c

    return p0

    :cond_b3
    const/16 p0, 0x1299

    return p0

    :cond_b4
    const/16 p0, 0x129e

    return p0

    :cond_b5
    const/16 p0, 0x129a

    return p0

    :cond_b6
    const/16 p0, 0x129d

    return p0

    :cond_b7
    const/16 p0, 0x129b

    return p0

    :cond_b8
    const/16 p0, 0x129f

    return p0

    :cond_b9
    const/16 p0, 0x1298

    return p0

    :pswitch_1f
    :sswitch_71
    const/16 p0, 0x20

    return p0

    :sswitch_72
    if-eq p1, v8, :cond_c1

    if-eq p1, v0, :cond_c0

    if-eq p1, v7, :cond_bf

    if-eq p1, v6, :cond_be

    if-eq p1, v5, :cond_bd

    if-eq p1, v4, :cond_bc

    if-eq p1, v3, :cond_bb

    if-eq p1, v2, :cond_ba

    if-eq p1, v1, :cond_bd

    goto/16 :goto_1

    :cond_ba
    const/16 p0, 0x1344

    return p0

    :cond_bb
    const/16 p0, 0x1341

    return p0

    :cond_bc
    const/16 p0, 0x1346

    return p0

    :cond_bd
    const/16 p0, 0x1342

    return p0

    :cond_be
    const/16 p0, 0x1345

    return p0

    :cond_bf
    const/16 p0, 0x1343

    return p0

    :cond_c0
    const/16 p0, 0x1347

    return p0

    :cond_c1
    const/16 p0, 0x1340

    return p0

    :sswitch_73
    sparse-switch p1, :sswitch_data_a

    goto/16 :goto_1

    :sswitch_74
    const/16 p0, 0x12bc

    return p0

    :sswitch_75
    const/16 p0, 0x12b9

    return p0

    :sswitch_76
    const/16 p0, 0x12be

    return p0

    :sswitch_77
    const/16 p0, 0x12ba

    return p0

    :sswitch_78
    const/16 p0, 0x12bd

    return p0

    :sswitch_79
    const/16 p0, 0x12bb

    return p0

    :sswitch_7a
    const/16 p0, 0x12c0

    return p0

    :sswitch_7b
    const/16 p0, 0x12c5

    return p0

    :sswitch_7c
    const/16 p0, 0x12c2

    return p0

    :sswitch_7d
    const/16 p0, 0x12c4

    return p0

    :sswitch_7e
    const/16 p0, 0x12c3

    return p0

    :sswitch_7f
    const/16 p0, 0x12b8

    return p0

    :sswitch_80
    sparse-switch p1, :sswitch_data_b

    goto :goto_1

    :sswitch_81
    const/16 p0, 0x1284

    return p0

    :sswitch_82
    const/16 p0, 0x1281

    return p0

    :sswitch_83
    const/16 p0, 0x1286

    return p0

    :sswitch_84
    const/16 p0, 0x1282

    return p0

    :sswitch_85
    const/16 p0, 0x1285

    return p0

    :sswitch_86
    const/16 p0, 0x1283

    return p0

    :sswitch_87
    const/16 p0, 0x1288

    return p0

    :sswitch_88
    const/16 p0, 0x128d

    return p0

    :sswitch_89
    const/16 p0, 0x128a

    return p0

    :sswitch_8a
    const/16 p0, 0x128c

    return p0

    :sswitch_8b
    const/16 p0, 0x128b

    return p0

    :sswitch_8c
    const/16 p0, 0x1280

    return p0

    :pswitch_20
    :sswitch_8d
    if-eq p1, v8, :cond_c9

    if-eq p1, v0, :cond_c8

    if-eq p1, v7, :cond_c7

    if-eq p1, v6, :cond_c6

    if-eq p1, v5, :cond_c5

    if-eq p1, v4, :cond_c4

    if-eq p1, v3, :cond_c3

    if-eq p1, v2, :cond_c2

    if-eq p1, v1, :cond_c5

    goto :goto_1

    :cond_c2
    const/16 p0, 0x12a4

    return p0

    :cond_c3
    const/16 p0, 0x12a1

    return p0

    :cond_c4
    const/16 p0, 0x12a6

    return p0

    :cond_c5
    const/16 p0, 0x12a2

    return p0

    :cond_c6
    const/16 p0, 0x12a5

    return p0

    :cond_c7
    const/16 p0, 0x12a3

    return p0

    :cond_c8
    const/16 p0, 0x12a7

    return p0

    :cond_c9
    const/16 p0, 0x12a0

    return p0

    :pswitch_21
    :sswitch_8e
    if-eq p1, v8, :cond_d0

    if-eq p1, v7, :cond_cf

    if-eq p1, v6, :cond_ce

    if-eq p1, v5, :cond_cd

    if-eq p1, v4, :cond_cc

    if-eq p1, v3, :cond_cb

    if-eq p1, v2, :cond_ca

    if-eq p1, v1, :cond_cd

    :goto_1
    return p0

    :cond_ca
    const/16 p0, 0x12d4

    return p0

    :cond_cb
    const/16 p0, 0x12d1

    return p0

    :cond_cc
    const/16 p0, 0x12d6

    return p0

    :cond_cd
    const/16 p0, 0x12d2

    return p0

    :cond_ce
    const/16 p0, 0x12d5

    return p0

    :cond_cf
    const/16 p0, 0x12d3

    return p0

    :cond_d0
    const/16 p0, 0x12d0

    return p0

    :sswitch_data_0
    .sparse-switch
        0x27 -> :sswitch_8e
        0x2d -> :sswitch_8d
        0x4a -> :sswitch_80
        0x4b -> :sswitch_73
        0x4c -> :sswitch_72
        0x4d -> :sswitch_71
        0x4e -> :sswitch_70
        0xc7 -> :sswitch_6f
        0xd1 -> :sswitch_71
        0xde -> :sswitch_71
        0xe7 -> :sswitch_72
        0xf1 -> :sswitch_70
        0xfe -> :sswitch_6e
        0x160 -> :sswitch_71
        0x1e62 -> :sswitch_71
        0x1e6c -> :sswitch_71
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x42
        :pswitch_1e
        :pswitch_1c
        :pswitch_1b
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x46
        :pswitch_1f
        :pswitch_1a
        :pswitch_19
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x50
        :pswitch_1d
        :pswitch_18
        :pswitch_1f
        :pswitch_17
        :pswitch_16
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x56
        :pswitch_15
        :pswitch_1f
        :pswitch_21
        :pswitch_1f
        :pswitch_14
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x62
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x66
        :pswitch_10
        :pswitch_f
        :pswitch_e
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x6a
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x70
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x76
        :pswitch_3
        :pswitch_2
        :pswitch_20
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        0x31 -> :sswitch_b
        0x41 -> :sswitch_a
        0x45 -> :sswitch_9
        0x49 -> :sswitch_8
        0x4f -> :sswitch_7
        0x55 -> :sswitch_6
        0x61 -> :sswitch_5
        0x65 -> :sswitch_4
        0x69 -> :sswitch_3
        0x6f -> :sswitch_2
        0x75 -> :sswitch_1
        0xf8 -> :sswitch_0
        0x131 -> :sswitch_3
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x31 -> :sswitch_17
        0x41 -> :sswitch_16
        0x45 -> :sswitch_15
        0x49 -> :sswitch_14
        0x4f -> :sswitch_13
        0x55 -> :sswitch_12
        0x61 -> :sswitch_11
        0x65 -> :sswitch_10
        0x69 -> :sswitch_f
        0x6f -> :sswitch_e
        0x75 -> :sswitch_d
        0xf8 -> :sswitch_c
        0x131 -> :sswitch_f
    .end sparse-switch

    :sswitch_data_3
    .sparse-switch
        0x31 -> :sswitch_24
        0x41 -> :sswitch_23
        0x45 -> :sswitch_22
        0x49 -> :sswitch_21
        0x4f -> :sswitch_20
        0x55 -> :sswitch_1f
        0x59 -> :sswitch_1e
        0x61 -> :sswitch_1d
        0x65 -> :sswitch_1c
        0x69 -> :sswitch_1b
        0x6f -> :sswitch_1a
        0x75 -> :sswitch_19
        0xf8 -> :sswitch_18
        0x131 -> :sswitch_1b
    .end sparse-switch

    :sswitch_data_4
    .sparse-switch
        0x31 -> :sswitch_30
        0x41 -> :sswitch_2f
        0x45 -> :sswitch_2e
        0x49 -> :sswitch_2d
        0x4f -> :sswitch_2c
        0x55 -> :sswitch_2b
        0x61 -> :sswitch_2a
        0x65 -> :sswitch_29
        0x69 -> :sswitch_28
        0x6f -> :sswitch_27
        0x75 -> :sswitch_26
        0xf8 -> :sswitch_25
        0x131 -> :sswitch_28
    .end sparse-switch

    :sswitch_data_5
    .sparse-switch
        0x31 -> :sswitch_3c
        0x41 -> :sswitch_3b
        0x45 -> :sswitch_3a
        0x49 -> :sswitch_39
        0x4f -> :sswitch_38
        0x55 -> :sswitch_37
        0x61 -> :sswitch_36
        0x65 -> :sswitch_35
        0x69 -> :sswitch_34
        0x6f -> :sswitch_33
        0x75 -> :sswitch_32
        0xf8 -> :sswitch_31
        0x131 -> :sswitch_34
    .end sparse-switch

    :sswitch_data_6
    .sparse-switch
        0x31 -> :sswitch_49
        0x41 -> :sswitch_48
        0x45 -> :sswitch_47
        0x49 -> :sswitch_46
        0x4f -> :sswitch_45
        0x55 -> :sswitch_44
        0x59 -> :sswitch_43
        0x61 -> :sswitch_42
        0x65 -> :sswitch_41
        0x69 -> :sswitch_40
        0x6f -> :sswitch_3f
        0x75 -> :sswitch_3e
        0xf8 -> :sswitch_3d
        0x131 -> :sswitch_40
    .end sparse-switch

    :sswitch_data_7
    .sparse-switch
        0x31 -> :sswitch_55
        0x41 -> :sswitch_54
        0x45 -> :sswitch_53
        0x49 -> :sswitch_52
        0x4f -> :sswitch_51
        0x55 -> :sswitch_50
        0x61 -> :sswitch_4f
        0x65 -> :sswitch_4e
        0x69 -> :sswitch_4d
        0x6f -> :sswitch_4c
        0x75 -> :sswitch_4b
        0xf8 -> :sswitch_4a
        0x131 -> :sswitch_4d
    .end sparse-switch

    :sswitch_data_8
    .sparse-switch
        0x31 -> :sswitch_61
        0x45 -> :sswitch_60
        0x49 -> :sswitch_5f
        0x4f -> :sswitch_5e
        0x55 -> :sswitch_5d
        0x61 -> :sswitch_5c
        0x65 -> :sswitch_5b
        0x69 -> :sswitch_5a
        0x6f -> :sswitch_59
        0x75 -> :sswitch_58
        0xd8 -> :sswitch_57
        0xf8 -> :sswitch_56
        0x131 -> :sswitch_5a
    .end sparse-switch

    :sswitch_data_9
    .sparse-switch
        0x31 -> :sswitch_6d
        0x41 -> :sswitch_6c
        0x45 -> :sswitch_6b
        0x49 -> :sswitch_6a
        0x4f -> :sswitch_69
        0x55 -> :sswitch_68
        0x61 -> :sswitch_67
        0x65 -> :sswitch_66
        0x69 -> :sswitch_65
        0x6f -> :sswitch_64
        0x75 -> :sswitch_63
        0xf8 -> :sswitch_62
        0x131 -> :sswitch_65
    .end sparse-switch

    :sswitch_data_a
    .sparse-switch
        0x31 -> :sswitch_7f
        0x41 -> :sswitch_7e
        0x45 -> :sswitch_7d
        0x49 -> :sswitch_7c
        0x4f -> :sswitch_7b
        0x55 -> :sswitch_7a
        0x61 -> :sswitch_79
        0x65 -> :sswitch_78
        0x69 -> :sswitch_77
        0x6f -> :sswitch_76
        0x75 -> :sswitch_75
        0xf8 -> :sswitch_74
        0x131 -> :sswitch_77
    .end sparse-switch

    :sswitch_data_b
    .sparse-switch
        0x31 -> :sswitch_8c
        0x41 -> :sswitch_8b
        0x45 -> :sswitch_8a
        0x49 -> :sswitch_89
        0x4f -> :sswitch_88
        0x55 -> :sswitch_87
        0x61 -> :sswitch_86
        0x65 -> :sswitch_85
        0x69 -> :sswitch_84
        0x6f -> :sswitch_83
        0x75 -> :sswitch_82
        0xf8 -> :sswitch_81
        0x131 -> :sswitch_84
    .end sparse-switch
.end method

.method public static am1(C)C
    .locals 3

    .line 1244
    invoke-static {p0}, Lkl/ime/oh/AP;->ethd(C)C

    move-result p0

    .line 1245
    invoke-static {p0}, Lkl/ime/oh/AP;->ev(C)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1247
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->lc()C

    move-result v0

    const/16 v1, 0x20

    if-eqz v0, :cond_1

    .line 1248
    invoke-static {v0}, Lkl/ime/oh/AP;->ev(C)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0, p0}, Lkl/ime/oh/AP;->am(CC)C

    move-result p0

    goto :goto_1

    :cond_1
    :goto_0
    const/16 p0, 0x20

    :goto_1
    const/16 v0, 0x100

    if-ge p0, v0, :cond_2

    goto :goto_2

    :cond_2
    move v1, p0

    :goto_2
    return v1

    :cond_3
    const/16 v0, 0x31

    .line 1262
    invoke-static {p0, v0}, Lkl/ime/oh/AP;->am(CC)C

    move-result p0

    return p0
.end method

.method public static amIme(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 7

    .line 1267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1268
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 1271
    invoke-static {p0, v2, v1}, Lkl/ime/oh/AP;->ca(Ljava/lang/CharSequence;II)C

    move-result v3

    add-int/lit8 v4, v2, 0x1

    .line 1272
    invoke-static {p0, v4, v1}, Lkl/ime/oh/AP;->ca(Ljava/lang/CharSequence;II)C

    move-result v5

    .line 1275
    invoke-static {v3, v5}, Lkl/ime/oh/AP;->am(CC)C

    move-result v6

    if-ne v6, v3, :cond_2

    add-int/lit8 v6, v2, 0x2

    .line 1278
    invoke-static {p0, v6, v1}, Lkl/ime/oh/AP;->ca(Ljava/lang/CharSequence;II)C

    move-result v6

    .line 1280
    invoke-static {v5, v6}, Lkl/ime/oh/AP;->am(CC)C

    move-result v6

    if-eq v6, v5, :cond_1

    .line 1283
    invoke-static {v3, v6}, Lkl/ime/oh/AP;->am(CC)C

    move-result v4

    if-eq v4, v3, :cond_0

    .line 1285
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1287
    :cond_0
    invoke-static {v3}, Lkl/ime/oh/AP;->am1(C)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1288
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v4, v2, 0x3

    goto :goto_2

    .line 1292
    :cond_1
    invoke-static {v3}, Lkl/ime/oh/AP;->am1(C)C

    move-result v2

    .line 1295
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    move v2, v4

    goto :goto_0

    .line 1299
    :cond_2
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 1303
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static ca(Ljava/lang/CharSequence;II)C
    .locals 0

    if-ge p1, p2, :cond_0

    .line 1608
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static ela(C)Z
    .locals 2

    const/16 v0, 0x60

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa8

    if-eq p0, v0, :cond_0

    const/16 v0, 0xb4

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3b9

    if-eq p0, v0, :cond_0

    const/16 v0, 0x1fbd

    if-eq p0, v0, :cond_0

    const/16 v0, 0x1fed

    if-eq p0, v0, :cond_0

    const/16 v0, 0x1ffe

    if-eq p0, v0, :cond_0

    const/16 v0, 0x384

    if-eq p0, v0, :cond_0

    const/16 v0, 0x385

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    const/16 v0, 0x2b0

    const/16 v1, 0x2ff

    .line 3960
    invoke-static {p0, v0, v1}, Lkl/ime/oh/UR;->ir(III)Z

    move-result p0

    return p0

    :cond_0
    :pswitch_0
    const/4 p0, 0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x1fbf
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1fcd
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1fdd
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static ethd(C)C
    .locals 1

    const/16 v0, 0x161

    if-eq p0, v0, :cond_3

    const/16 v0, 0x1e25

    if-eq p0, v0, :cond_2

    const/16 v0, 0x1e63

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1e6d

    if-eq p0, v0, :cond_0

    return p0

    :cond_0
    const/16 p0, 0x54

    return p0

    :cond_1
    const/16 p0, 0xe7

    return p0

    :cond_2
    const/16 p0, 0xfd

    return p0

    :cond_3
    const/16 p0, 0xdf

    return p0
.end method

.method static ev(C)Z
    .locals 1

    .line 1202
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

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

    const/16 v0, 0xf8

    if-eq p0, v0, :cond_0

    const/16 v0, 0x131

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static ime(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 3

    .line 114
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v0, v0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    .line 141
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v0, v0, Lkl/ime/oh/L;->ls1:Z

    if-eqz v0, :cond_2

    .line 142
    invoke-static {p0}, Lkl/ime/oh/AP;->lsIme(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 116
    :sswitch_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->zw:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lkl/ime/oh/AP;->aad(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lkl/ime/oh/AP;->zw(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    :cond_0
    return-object p0

    .line 135
    :sswitch_1
    invoke-static {p0}, Lkl/ime/oh/AP;->aad(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 136
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lkl/ime/oh/AP;->aad(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    .line 123
    :sswitch_2
    invoke-static {p0}, Lkl/ime/oh/AP;->yif(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 139
    :sswitch_3
    invoke-static {p0}, Lkl/ime/oh/AP;->s4Ime(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 143
    :cond_2
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v0, v0, Lkl/ime/oh/L;->am1:Z

    if-eqz v0, :cond_3

    .line 144
    invoke-static {p0}, Lkl/ime/oh/AP;->amIme(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 148
    :cond_3
    invoke-static {p0}, Lkl/ime/oh/AP;->aad(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x3473 -> :sswitch_3
        0x6979 -> :sswitch_2
        0x6c65 -> :sswitch_1
        0x796d -> :sswitch_0
        0x31616a -> :sswitch_1
        0x316173 -> :sswitch_1
        0x31687a -> :sswitch_1
        0x316968 -> :sswitch_1
        0x316970 -> :sswitch_1
        0x316f62 -> :sswitch_1
        0x316f6b -> :sswitch_1
        0x317261 -> :sswitch_1
        0x637267 -> :sswitch_1
    .end sparse-switch
.end method

.method public static ime(Ljava/lang/CharSequence;Z)Ljava/lang/CharSequence;
    .locals 2

    .line 66
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v0, v0, Lkl/ime/oh/LC;->ul:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/16 v1, 0x7461

    if-eq v0, v1, :cond_0

    .line 74
    invoke-static {p0}, Lkl/ime/oh/AP;->ime(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_0

    .line 71
    :cond_0
    invoke-static {p0}, Lkl/ime/oh/AP;->sud(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    :goto_0
    sget-boolean v0, Lkl/ime/oh/AP;->ra:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    const/16 p1, 0xe5

    .line 78
    invoke-static {p0, p1}, Lkl/ime/oh/Old;->to(Ljava/lang/CharSequence;I)Ljava/lang/CharSequence;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public static lsIme(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 13

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1309
    :cond_0
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1310
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_e

    .line 1313
    invoke-static {p0, v3, v1}, Lkl/ime/oh/AP;->ca(Ljava/lang/CharSequence;II)C

    move-result v4

    add-int/lit8 v5, v3, 0x1

    .line 1314
    invoke-static {p0, v5, v1}, Lkl/ime/oh/AP;->ca(Ljava/lang/CharSequence;II)C

    move-result v6

    const/16 v7, 0x313

    const/16 v8, 0x27

    const/16 v9, 0x301

    if-eq v6, v8, :cond_5

    const/16 v10, 0x2f

    if-eq v6, v10, :cond_1

    const/16 v10, 0xb4

    if-eq v6, v10, :cond_5

    goto :goto_2

    :cond_1
    const/16 v8, 0x61

    if-eq v4, v8, :cond_4

    const/16 v8, 0x63

    if-eq v4, v8, :cond_3

    const/16 v8, 0x74

    if-eq v4, v8, :cond_2

    goto :goto_2

    :cond_2
    const/16 v6, 0x2c66

    goto :goto_2

    :cond_3
    const/16 v4, 0x23c

    goto :goto_1

    :cond_4
    const/16 v4, 0x2c65

    goto :goto_1

    :cond_5
    sparse-switch v4, :sswitch_data_0

    goto :goto_2

    :sswitch_0
    const/16 v4, 0xfa

    goto :goto_1

    :sswitch_1
    const/16 v4, 0x165

    goto :goto_1

    :sswitch_2
    const/16 v4, 0x13e

    goto :goto_1

    :sswitch_3
    const/16 v4, 0xed

    goto :goto_1

    :sswitch_4
    const/16 v6, 0x301

    goto :goto_2

    :sswitch_5
    const/16 v6, 0x313

    goto :goto_2

    :sswitch_6
    const/16 v4, 0xe1

    goto :goto_1

    :sswitch_7
    const/16 v4, 0xe9

    :goto_1
    const/4 v6, 0x0

    goto :goto_2

    :sswitch_8
    const/16 v6, 0x27

    :goto_2
    const/16 v8, 0x323

    const/16 v10, 0x315

    const/16 v11, 0x6d68

    const/16 v12, 0x6c63

    sparse-switch v4, :sswitch_data_1

    goto/16 :goto_3

    :sswitch_9
    const/16 v4, 0x221a

    goto/16 :goto_3

    :sswitch_a
    const/16 v4, 0x30c

    goto/16 :goto_3

    :sswitch_b
    const/16 v4, 0x19b

    const/16 v6, 0x315

    goto/16 :goto_3

    :sswitch_c
    const/16 v4, 0x26c

    goto/16 :goto_3

    :sswitch_d
    const/16 v4, 0x301

    goto :goto_3

    .line 1405
    :sswitch_e
    sget-object v4, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v4, v4, Lkl/ime/oh/LC;->ul:[I

    aget v4, v4, v2

    if-eq v4, v12, :cond_7

    if-eq v4, v11, :cond_6

    const/16 v4, 0x1dbb

    goto :goto_3

    :cond_6
    const/16 v4, 0x3c7

    goto :goto_3

    :cond_7
    const/16 v4, 0x78

    const/16 v6, 0x323

    goto :goto_3

    .line 1444
    :sswitch_f
    sget-object v12, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v12, v12, Lkl/ime/oh/LC;->ul:[I

    aget v12, v12, v2

    if-eq v12, v11, :cond_9

    const/16 v11, 0x736c

    if-eq v12, v11, :cond_8

    goto :goto_3

    :cond_8
    const/16 v4, 0x1f0

    goto :goto_3

    :cond_9
    const/16 v4, 0x3b8

    goto :goto_3

    .line 1427
    :sswitch_10
    sget-object v11, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v11, v12}, Lkl/ime/oh/LC;->l(I)Z

    move-result v11

    if-eqz v11, :cond_a

    const/16 v4, 0x14b

    goto :goto_3

    :sswitch_11
    const/16 v4, 0x294

    goto :goto_3

    :sswitch_12
    const/16 v4, 0x259

    goto :goto_3

    :sswitch_13
    const/16 v4, 0x2b7

    goto :goto_3

    .line 1440
    :sswitch_14
    sget-object v12, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v12, v11}, Lkl/ime/oh/LC;->l(I)Z

    move-result v11

    if-eqz v11, :cond_a

    const/16 v4, 0x1dbf

    goto :goto_3

    .line 1423
    :sswitch_15
    sget-object v11, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v11, v12}, Lkl/ime/oh/LC;->l(I)Z

    move-result v11

    if-eqz v11, :cond_a

    const/16 v4, 0x65

    goto :goto_3

    :sswitch_16
    const/16 v4, 0x310

    goto :goto_3

    :sswitch_17
    const/16 v4, 0x300

    .line 1467
    :cond_a
    :goto_3
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_d

    if-eq v6, v9, :cond_c

    if-eq v6, v7, :cond_c

    if-eq v6, v10, :cond_b

    if-eq v6, v8, :cond_b

    goto :goto_4

    .line 1472
    :cond_b
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_4
    move v3, v5

    goto/16 :goto_0

    .line 1476
    :cond_c
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_d
    add-int/lit8 v3, v3, 0x2

    goto/16 :goto_0

    .line 1481
    :cond_e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x27 -> :sswitch_8
        0x45 -> :sswitch_7
        0x61 -> :sswitch_6
        0x63 -> :sswitch_5
        0x65 -> :sswitch_4
        0x67 -> :sswitch_5
        0x69 -> :sswitch_3
        0x6b -> :sswitch_5
        0x6c -> :sswitch_2
        0x6d -> :sswitch_5
        0x6e -> :sswitch_5
        0x70 -> :sswitch_5
        0x71 -> :sswitch_5
        0x74 -> :sswitch_1
        0x75 -> :sswitch_0
        0x77 -> :sswitch_5
        0x79 -> :sswitch_5
        0x131 -> :sswitch_3
        0x2c7 -> :sswitch_5
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x42 -> :sswitch_17
        0x43 -> :sswitch_16
        0x45 -> :sswitch_15
        0x4a -> :sswitch_14
        0x57 -> :sswitch_13
        0x65 -> :sswitch_12
        0x66 -> :sswitch_11
        0x67 -> :sswitch_10
        0x6a -> :sswitch_f
        0x7a -> :sswitch_e
        0xb4 -> :sswitch_d
        0xd0 -> :sswitch_c
        0xde -> :sswitch_b
        0xf0 -> :sswitch_c
        0xfe -> :sswitch_b
        0x2c7 -> :sswitch_a
        0x2714 -> :sswitch_9
    .end sparse-switch
.end method

.method public static pdk(CC)C
    .locals 16

    .line 1650
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v1, 0x6d6f

    invoke-virtual {v0, v1}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget-boolean v0, Lkl/ime/oh/AP;->seq:Z

    if-eqz v0, :cond_1

    .line 1658
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->seq()Z

    move-result v0

    if-eqz v0, :cond_1

    move/from16 v2, p0

    move/from16 v0, p1

    goto :goto_0

    :cond_1
    move/from16 v0, p0

    move/from16 v2, p1

    .line 1670
    :goto_0
    invoke-static {v0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    if-eq v3, v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 1672
    :goto_1
    sget-object v5, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v5}, Lkl/ime/oh/LC;->es()Z

    move-result v5

    const/16 v6, 0xb7

    const/16 v9, 0x131

    if-eq v2, v6, :cond_1f

    const/16 v6, 0xb8

    if-eq v2, v6, :cond_b7

    const/16 v6, 0x2c6

    const/16 v12, 0xf3

    const/16 v13, 0xf2

    const/16 v8, 0x6e

    const/16 v10, 0x6f

    if-eq v2, v6, :cond_b4

    const/16 v6, 0x2c7

    const/16 v14, 0x43a

    const/16 v4, 0x7a

    const/16 v1, 0x69

    const/16 v11, 0x61

    const/16 v7, 0x75

    if-eq v2, v6, :cond_9b

    const/16 v6, 0x301

    const/16 v15, 0xf9

    if-eq v2, v6, :cond_73

    const/16 v6, 0x302

    if-eq v2, v6, :cond_70

    const/16 v6, 0x308

    if-eq v2, v6, :cond_6c

    const/16 v6, 0x309

    if-eq v2, v6, :cond_6b

    const/16 v6, 0x340

    if-eq v2, v6, :cond_62

    const/16 v6, 0x341

    if-eq v2, v6, :cond_73

    const/16 v6, 0xa72

    if-eq v2, v6, :cond_5e

    const/16 v6, 0xa73

    if-eq v2, v6, :cond_5b

    sparse-switch v2, :sswitch_data_0

    packed-switch v2, :pswitch_data_0

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    goto/16 :goto_12

    :pswitch_0
    sparse-switch v3, :sswitch_data_1

    goto/16 :goto_12

    :pswitch_1
    :sswitch_0
    const/16 v1, 0x1fa6

    goto/16 :goto_13

    :pswitch_2
    :sswitch_1
    const/16 v1, 0x1f96

    goto/16 :goto_13

    :pswitch_3
    :sswitch_2
    const/16 v1, 0x1f86

    goto/16 :goto_13

    :sswitch_3
    const/16 v1, 0x1f66

    goto/16 :goto_13

    :sswitch_4
    const/16 v1, 0x1f56

    goto/16 :goto_13

    :sswitch_5
    const/16 v1, 0x1f42

    goto/16 :goto_13

    :sswitch_6
    const/16 v1, 0x1f36

    goto/16 :goto_13

    :sswitch_7
    const/16 v1, 0x1f26

    goto/16 :goto_13

    :sswitch_8
    const/16 v1, 0x1f12

    goto/16 :goto_13

    :sswitch_9
    const/16 v1, 0x1f06

    goto/16 :goto_13

    :cond_3
    :sswitch_a
    const/4 v1, 0x1

    goto/16 :goto_13

    :pswitch_4
    sparse-switch v3, :sswitch_data_2

    goto/16 :goto_12

    :pswitch_5
    :sswitch_b
    const/16 v1, 0x1fa4

    goto/16 :goto_13

    :pswitch_6
    :sswitch_c
    const/16 v1, 0x1f94

    goto/16 :goto_13

    :pswitch_7
    :sswitch_d
    const/16 v1, 0x1f84

    goto/16 :goto_13

    :sswitch_e
    const/16 v1, 0x1f64

    goto/16 :goto_13

    :sswitch_f
    const/16 v1, 0x1f54

    goto/16 :goto_13

    :sswitch_10
    const/16 v1, 0x1f44

    goto/16 :goto_13

    :sswitch_11
    const/16 v1, 0x1f34

    goto/16 :goto_13

    :sswitch_12
    const/16 v1, 0x1f24

    goto/16 :goto_13

    :sswitch_13
    const/16 v1, 0x1f14

    goto/16 :goto_13

    :sswitch_14
    const/16 v1, 0x1f04

    goto/16 :goto_13

    :pswitch_8
    sparse-switch v3, :sswitch_data_3

    goto/16 :goto_12

    :pswitch_9
    :sswitch_15
    const/16 v1, 0x1fa2

    goto/16 :goto_13

    :pswitch_a
    :sswitch_16
    const/16 v1, 0x1f92

    goto/16 :goto_13

    :pswitch_b
    :sswitch_17
    const/16 v1, 0x1f82

    goto/16 :goto_13

    :sswitch_18
    const/16 v1, 0x1f62

    goto/16 :goto_13

    :sswitch_19
    const/16 v1, 0x1f52

    goto/16 :goto_13

    :sswitch_1a
    const/16 v1, 0x1f32

    goto/16 :goto_13

    :sswitch_1b
    const/16 v1, 0x1f22

    goto/16 :goto_13

    :sswitch_1c
    const/16 v1, 0x1f02

    goto/16 :goto_13

    :pswitch_c
    const/16 v1, 0x2c9

    if-eq v3, v1, :cond_3

    const/16 v1, 0x2d8

    if-eq v3, v1, :cond_3

    const/16 v1, 0x3b9

    if-eq v3, v1, :cond_5

    const/16 v1, 0x3c5

    if-eq v3, v1, :cond_4

    goto/16 :goto_12

    :cond_4
    const/16 v1, 0x1fe7

    goto/16 :goto_13

    :cond_5
    const/16 v1, 0x1fd7

    goto/16 :goto_13

    :pswitch_d
    sparse-switch v3, :sswitch_data_4

    packed-switch v3, :pswitch_data_3

    packed-switch v3, :pswitch_data_4

    packed-switch v3, :pswitch_data_5

    goto/16 :goto_12

    :cond_6
    :pswitch_e
    const/16 v1, 0x1fa7

    goto/16 :goto_13

    :pswitch_f
    :sswitch_1d
    const/16 v1, 0x1fa5

    goto/16 :goto_13

    :pswitch_10
    :sswitch_1e
    const/16 v1, 0x1fa3

    goto/16 :goto_13

    :pswitch_11
    :sswitch_1f
    const/16 v1, 0x1fa1

    goto/16 :goto_13

    :pswitch_12
    :sswitch_20
    const/16 v1, 0x1fa0

    goto/16 :goto_13

    :cond_7
    :pswitch_13
    const/16 v1, 0x1f97

    goto/16 :goto_13

    :pswitch_14
    :sswitch_21
    const/16 v1, 0x1f95

    goto/16 :goto_13

    :pswitch_15
    :sswitch_22
    const/16 v1, 0x1f93

    goto/16 :goto_13

    :pswitch_16
    :sswitch_23
    const/16 v1, 0x1f91

    goto/16 :goto_13

    :pswitch_17
    :sswitch_24
    const/16 v1, 0x1f90

    goto/16 :goto_13

    :cond_8
    :pswitch_18
    const/16 v1, 0x1f87

    goto/16 :goto_13

    :pswitch_19
    :sswitch_25
    const/16 v1, 0x1f85

    goto/16 :goto_13

    :pswitch_1a
    :sswitch_26
    const/16 v1, 0x1f83

    goto/16 :goto_13

    :pswitch_1b
    :sswitch_27
    const/16 v1, 0x1f81

    goto/16 :goto_13

    :pswitch_1c
    :sswitch_28
    const/16 v1, 0x1f80

    goto/16 :goto_13

    :sswitch_29
    const/16 v1, 0x1ff7

    goto/16 :goto_13

    :sswitch_2a
    const/16 v1, 0x1fc7

    goto/16 :goto_13

    :sswitch_2b
    const/16 v1, 0x1fb7

    goto/16 :goto_13

    :sswitch_2c
    const/16 v1, 0x1ff2

    goto/16 :goto_13

    :sswitch_2d
    const/16 v1, 0x1fc2

    goto/16 :goto_13

    :sswitch_2e
    const/16 v1, 0x1fb2

    goto/16 :goto_13

    :sswitch_2f
    const/16 v1, 0x1ff4

    goto/16 :goto_13

    :sswitch_30
    const/16 v1, 0x1ff3

    goto/16 :goto_13

    :sswitch_31
    const/16 v1, 0x1fc3

    goto/16 :goto_13

    :sswitch_32
    const/16 v1, 0x1fb3

    goto/16 :goto_13

    :sswitch_33
    const/16 v1, 0x1fc4

    goto/16 :goto_13

    :sswitch_34
    const/16 v1, 0x1fb4

    goto/16 :goto_13

    :pswitch_1d
    sparse-switch v3, :sswitch_data_5

    goto/16 :goto_12

    :sswitch_35
    const/16 v1, 0x1f60

    goto/16 :goto_13

    :sswitch_36
    const/16 v1, 0x1f50

    goto/16 :goto_13

    :sswitch_37
    const/16 v1, 0x1fe4

    goto/16 :goto_13

    :sswitch_38
    const/16 v1, 0x1f40

    goto/16 :goto_13

    :sswitch_39
    const/16 v1, 0x1f30

    goto/16 :goto_13

    :sswitch_3a
    const/16 v1, 0x1f20

    goto/16 :goto_13

    :sswitch_3b
    const/16 v1, 0x1f10

    goto/16 :goto_13

    :sswitch_3c
    const/16 v1, 0x1f00

    goto/16 :goto_13

    :sswitch_3d
    sparse-switch v3, :sswitch_data_6

    goto/16 :goto_12

    :sswitch_3e
    const/16 v1, 0x1f61

    goto/16 :goto_13

    :sswitch_3f
    const/16 v1, 0x1f51

    goto/16 :goto_13

    :sswitch_40
    const/16 v1, 0x1fe5

    goto/16 :goto_13

    :sswitch_41
    const/16 v1, 0x1f41

    goto/16 :goto_13

    :sswitch_42
    const/16 v1, 0x1f31

    goto/16 :goto_13

    :sswitch_43
    const/16 v1, 0x1f21

    goto/16 :goto_13

    :sswitch_44
    const/16 v1, 0x1f11

    goto/16 :goto_13

    :sswitch_45
    const/16 v1, 0x1f01

    goto/16 :goto_13

    :sswitch_46
    const/16 v1, 0x3b9

    if-eq v3, v1, :cond_a

    const/16 v1, 0x3c5

    if-eq v3, v1, :cond_9

    goto/16 :goto_12

    :cond_9
    const/16 v1, 0x3b0

    goto/16 :goto_13

    :cond_a
    const/16 v1, 0x390

    goto/16 :goto_13

    :sswitch_47
    const/16 v1, 0x2c9

    if-eq v3, v1, :cond_3

    const/16 v1, 0x2d8

    if-eq v3, v1, :cond_3

    const/16 v1, 0x3b9

    if-eq v3, v1, :cond_c

    const/16 v1, 0x3c5

    if-eq v3, v1, :cond_b

    goto/16 :goto_12

    :cond_b
    const/16 v1, 0x1fe2

    goto/16 :goto_13

    :cond_c
    const/16 v1, 0x1fd2

    goto/16 :goto_13

    :sswitch_48
    const/16 v1, 0x2c9

    if-eq v3, v1, :cond_3

    const/16 v1, 0x2d8

    if-eq v3, v1, :cond_3

    const/16 v1, 0x3b1

    if-eq v3, v1, :cond_11

    const/16 v1, 0x3b7

    if-eq v3, v1, :cond_10

    const/16 v1, 0x3b9

    if-eq v3, v1, :cond_f

    const/16 v1, 0x3c5

    if-eq v3, v1, :cond_e

    const/16 v1, 0x3c9

    if-eq v3, v1, :cond_d

    const/16 v1, 0x1fb3

    if-eq v3, v1, :cond_8

    const/16 v1, 0x1fc3

    if-eq v3, v1, :cond_7

    const/16 v1, 0x1ff3

    if-eq v3, v1, :cond_6

    goto/16 :goto_12

    :cond_d
    const/16 v1, 0x1f67

    goto/16 :goto_13

    :cond_e
    const/16 v1, 0x1f57

    goto/16 :goto_13

    :cond_f
    const/16 v1, 0x1f37

    goto/16 :goto_13

    :cond_10
    const/16 v1, 0x1f27

    goto/16 :goto_13

    :cond_11
    const/16 v1, 0x1f07

    goto/16 :goto_13

    :sswitch_49
    sparse-switch v3, :sswitch_data_7

    goto/16 :goto_12

    :sswitch_4a
    const/16 v1, 0x1f65

    goto/16 :goto_13

    :sswitch_4b
    const/16 v1, 0x1f55

    goto/16 :goto_13

    :sswitch_4c
    const/16 v1, 0x1f45

    goto/16 :goto_13

    :sswitch_4d
    const/16 v1, 0x1f35

    goto/16 :goto_13

    :sswitch_4e
    const/16 v1, 0x1f25

    goto/16 :goto_13

    :sswitch_4f
    const/16 v1, 0x1f15

    goto/16 :goto_13

    :sswitch_50
    const/16 v1, 0x1f05

    goto/16 :goto_13

    :sswitch_51
    sparse-switch v3, :sswitch_data_8

    goto/16 :goto_12

    :sswitch_52
    const/16 v1, 0x1f63

    goto/16 :goto_13

    :sswitch_53
    const/16 v1, 0x1f53

    goto/16 :goto_13

    :sswitch_54
    const/16 v1, 0x1f43

    goto/16 :goto_13

    :sswitch_55
    const/16 v1, 0x1f33

    goto/16 :goto_13

    :sswitch_56
    const/16 v1, 0x1f23

    goto/16 :goto_13

    :sswitch_57
    const/16 v1, 0x1f13

    goto/16 :goto_13

    :sswitch_58
    const/16 v1, 0x1f03

    goto/16 :goto_13

    .line 3122
    :sswitch_59
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v1, v1, Lkl/ime/oh/I;->zw:Z

    if-eqz v1, :cond_71

    packed-switch v3, :pswitch_data_6

    :pswitch_1e
    goto/16 :goto_12

    :pswitch_1f
    const/16 v1, 0x1085

    goto/16 :goto_13

    :pswitch_20
    const/16 v1, 0x107c

    goto/16 :goto_13

    :pswitch_21
    const/16 v1, 0x107b

    goto/16 :goto_13

    :pswitch_22
    const/16 v1, 0x107a

    goto/16 :goto_13

    :pswitch_23
    const/16 v1, 0x1079

    goto/16 :goto_13

    :pswitch_24
    const/16 v1, 0x1078

    goto/16 :goto_13

    :pswitch_25
    const/16 v1, 0x1077

    goto/16 :goto_13

    :pswitch_26
    const/16 v1, 0x1076

    goto/16 :goto_13

    :pswitch_27
    const/16 v1, 0x1075

    goto/16 :goto_13

    :pswitch_28
    const/16 v1, 0x1073

    goto/16 :goto_13

    :pswitch_29
    const/16 v1, 0x1071

    goto/16 :goto_13

    :pswitch_2a
    const/16 v1, 0x1070

    goto/16 :goto_13

    :pswitch_2b
    const/16 v1, 0x106d

    goto/16 :goto_13

    :pswitch_2c
    const/16 v1, 0x106c

    goto/16 :goto_13

    :pswitch_2d
    const/16 v1, 0x1069

    goto/16 :goto_13

    :pswitch_2e
    const/16 v1, 0x1068

    goto/16 :goto_13

    :pswitch_2f
    const/16 v1, 0x1066

    goto/16 :goto_13

    :pswitch_30
    const/16 v1, 0x1065

    goto/16 :goto_13

    :pswitch_31
    const/16 v1, 0x1063

    goto/16 :goto_13

    :pswitch_32
    const/16 v1, 0x1062

    goto/16 :goto_13

    :pswitch_33
    const/16 v1, 0x1061

    goto/16 :goto_13

    :pswitch_34
    const/16 v1, 0x1060

    goto/16 :goto_13

    :sswitch_5a
    const/16 v1, 0xa3e

    if-eq v3, v1, :cond_14

    const/16 v1, 0xa48

    if-eq v3, v1, :cond_13

    const/16 v1, 0xa4c

    if-eq v3, v1, :cond_12

    goto/16 :goto_12

    :cond_12
    const/16 v1, 0xa14

    goto/16 :goto_13

    :cond_13
    const/16 v1, 0xa10

    goto/16 :goto_13

    :cond_14
    const/16 v1, 0xa06

    goto/16 :goto_13

    :sswitch_5b
    packed-switch v3, :pswitch_data_7

    goto/16 :goto_12

    :pswitch_35
    const v1, 0xfb2c

    goto/16 :goto_13

    :pswitch_36
    const v1, 0xfb2d

    goto/16 :goto_13

    :pswitch_37
    :sswitch_5c
    if-eq v3, v11, :cond_b3

    const/16 v2, 0x63

    if-eq v3, v2, :cond_1e

    const/16 v2, 0x65

    if-eq v3, v2, :cond_b2

    const/16 v2, 0x67

    if-eq v3, v2, :cond_b1

    if-eq v3, v1, :cond_b0

    if-eq v3, v4, :cond_1d

    if-eq v3, v9, :cond_b0

    if-eq v3, v14, :cond_1c

    const/16 v1, 0x445

    if-eq v3, v1, :cond_1b

    const/16 v1, 0x6b

    if-eq v3, v1, :cond_ad

    const/16 v1, 0x6c

    if-eq v3, v1, :cond_ac

    if-eq v3, v8, :cond_af

    if-eq v3, v10, :cond_1a

    const/16 v1, 0x442

    if-eq v3, v1, :cond_19

    const/16 v1, 0x443

    if-eq v3, v1, :cond_18

    const/16 v1, 0x447

    if-eq v3, v1, :cond_17

    const/16 v1, 0x448

    if-eq v3, v1, :cond_16

    packed-switch v3, :pswitch_data_8

    packed-switch v3, :pswitch_data_9

    packed-switch v3, :pswitch_data_a

    goto/16 :goto_12

    :pswitch_38
    const/16 v1, 0x525

    goto/16 :goto_13

    :pswitch_39
    const/16 v1, 0x47b

    goto/16 :goto_13

    :pswitch_3a
    const/16 v1, 0x4a3

    goto/16 :goto_13

    :pswitch_3b
    const/16 v1, 0x4cf

    goto/16 :goto_13

    :pswitch_3c
    const/16 v1, 0x507

    goto/16 :goto_13

    :pswitch_3d
    const/16 v1, 0x497

    goto/16 :goto_13

    :pswitch_3e
    const/16 v1, 0x465

    goto/16 :goto_13

    :pswitch_3f
    const/16 v1, 0x501

    goto/16 :goto_13

    :pswitch_40
    const/16 v1, 0x4f7

    goto/16 :goto_13

    :pswitch_41
    const/16 v1, 0x21b

    goto/16 :goto_13

    .line 3295
    :pswitch_42
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x766c

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_15

    const/16 v1, 0x161

    goto/16 :goto_13

    :cond_15
    const/16 v1, 0x219

    goto/16 :goto_13

    :pswitch_43
    :sswitch_5d
    const/16 v1, 0x157

    goto/16 :goto_13

    :cond_16
    const/16 v1, 0x527

    goto/16 :goto_13

    :cond_17
    const/16 v1, 0x4b7

    goto/16 :goto_13

    :cond_18
    const/16 v1, 0x4af

    goto/16 :goto_13

    :cond_19
    const/16 v1, 0x4ad

    goto/16 :goto_13

    :cond_1a
    const/16 v1, 0x14d

    goto/16 :goto_13

    :cond_1b
    const/16 v1, 0x4b3

    goto/16 :goto_13

    :cond_1c
    const/16 v1, 0x49b

    goto/16 :goto_13

    :cond_1d
    const/16 v1, 0x17e

    goto/16 :goto_13

    :cond_1e
    :goto_2
    const/16 v1, 0x10d

    goto/16 :goto_13

    :cond_1f
    :sswitch_5e
    const/4 v5, 0x0

    goto/16 :goto_23

    :sswitch_5f
    if-eq v3, v10, :cond_2a

    if-eq v3, v7, :cond_29

    const/16 v1, 0xf5

    if-eq v3, v1, :cond_28

    const/16 v1, 0x169

    if-eq v3, v1, :cond_27

    const/16 v1, 0x1ecd

    if-eq v3, v1, :cond_26

    const/16 v1, 0x1ecf

    if-eq v3, v1, :cond_25

    const/16 v1, 0x1ee7

    if-eq v3, v1, :cond_24

    if-eq v3, v13, :cond_23

    if-eq v3, v12, :cond_22

    if-eq v3, v15, :cond_21

    const/16 v1, 0xfa

    if-eq v3, v1, :cond_20

    goto/16 :goto_12

    :cond_20
    :sswitch_60
    const/16 v1, 0x1ee9

    goto/16 :goto_13

    :cond_21
    :sswitch_61
    const/16 v1, 0x1eeb

    goto/16 :goto_13

    :cond_22
    :sswitch_62
    const/16 v1, 0x1edb

    goto/16 :goto_13

    :cond_23
    :sswitch_63
    const/16 v1, 0x1edd

    goto/16 :goto_13

    :cond_24
    :sswitch_64
    const/16 v1, 0x1eed

    goto/16 :goto_13

    :cond_25
    :sswitch_65
    const/16 v1, 0x1edf

    goto/16 :goto_13

    :cond_26
    const/16 v1, 0x1ee3

    goto/16 :goto_13

    :cond_27
    :sswitch_66
    const/16 v1, 0x1eef

    goto/16 :goto_13

    :cond_28
    :sswitch_67
    const/16 v1, 0x1ee1

    goto/16 :goto_13

    :cond_29
    :goto_3
    const/16 v1, 0x1b0

    goto/16 :goto_13

    :cond_2a
    :goto_4
    const/16 v1, 0x1a1

    goto/16 :goto_13

    :sswitch_68
    if-eq v3, v10, :cond_2c

    if-eq v3, v7, :cond_2b

    goto/16 :goto_12

    :cond_2b
    const/16 v1, 0x171

    goto/16 :goto_13

    :cond_2c
    const/16 v1, 0x151

    goto/16 :goto_13

    :pswitch_44
    :sswitch_69
    sparse-switch v3, :sswitch_data_9

    goto/16 :goto_12

    :sswitch_6a
    const/16 v1, 0x4b1

    goto/16 :goto_13

    :sswitch_6b
    const/16 v1, 0x4a7

    goto/16 :goto_13

    :sswitch_6c
    const/16 v1, 0x4e9

    goto/16 :goto_13

    :sswitch_6d
    const/16 v1, 0x523

    goto/16 :goto_13

    :sswitch_6e
    const/16 v1, 0x521

    goto/16 :goto_13

    :sswitch_6f
    const/16 v1, 0x4a1

    goto/16 :goto_13

    :sswitch_70
    const/16 v1, 0x455

    goto/16 :goto_13

    :sswitch_71
    const/16 v1, 0x1ff6

    goto/16 :goto_13

    :sswitch_72
    const/16 v1, 0x1fe6

    goto/16 :goto_13

    :sswitch_73
    const/16 v1, 0x1fd6

    goto/16 :goto_13

    :sswitch_74
    const/16 v1, 0x1fc6

    goto/16 :goto_13

    :sswitch_75
    const/16 v1, 0x1fb6

    goto/16 :goto_13

    :sswitch_76
    const/16 v1, 0x1eb5

    goto/16 :goto_13

    :sswitch_77
    const/16 v1, 0x1ed7

    goto/16 :goto_13

    :sswitch_78
    const/16 v1, 0x1ec5

    goto/16 :goto_13

    :sswitch_79
    const/16 v1, 0x1eab

    goto/16 :goto_13

    :sswitch_7a
    const/16 v1, 0x169

    goto/16 :goto_13

    :sswitch_7b
    const/16 v1, 0xf5

    goto/16 :goto_13

    :goto_5
    :sswitch_7c
    const/16 v1, 0xf1

    goto/16 :goto_13

    :sswitch_7d
    const/16 v1, 0x26b

    goto/16 :goto_13

    :goto_6
    :sswitch_7e
    const/16 v1, 0x129

    goto/16 :goto_13

    :sswitch_7f
    const/16 v1, 0xe3

    goto/16 :goto_13

    :sswitch_80
    sparse-switch v3, :sswitch_data_a

    goto/16 :goto_12

    :sswitch_81
    const/16 v1, 0x4bf

    goto/16 :goto_13

    :sswitch_82
    const/16 v1, 0x4a9

    goto/16 :goto_13

    :sswitch_83
    const/16 v1, 0x481

    goto/16 :goto_13

    :sswitch_84
    const/16 v1, 0x505

    goto/16 :goto_13

    :goto_7
    :pswitch_45
    :sswitch_85
    const/16 v1, 0x17c

    goto/16 :goto_13

    :sswitch_86
    const/16 v1, 0x1e09

    goto/16 :goto_13

    :sswitch_87
    if-eqz v0, :cond_2d

    const/16 v1, 0x172

    goto/16 :goto_13

    :cond_2d
    const/16 v1, 0x173

    goto/16 :goto_13

    :sswitch_88
    if-eqz v0, :cond_2e

    const/16 v1, 0x1ea

    goto/16 :goto_13

    :cond_2e
    const/16 v1, 0x1eb

    goto/16 :goto_13

    :sswitch_89
    if-eqz v0, :cond_2f

    const/16 v1, 0x1e48

    goto/16 :goto_13

    :cond_2f
    const/16 v1, 0x1e49

    goto/16 :goto_13

    :sswitch_8a
    if-eqz v0, :cond_30

    const/16 v1, 0x141

    goto/16 :goto_13

    :cond_30
    :goto_8
    const/16 v1, 0x142

    goto/16 :goto_13

    :sswitch_8b
    if-eqz v0, :cond_31

    const/16 v1, 0x12e

    goto/16 :goto_13

    :cond_31
    :sswitch_8c
    const/16 v1, 0x12f

    goto/16 :goto_13

    :sswitch_8d
    const/16 v1, 0x119

    goto/16 :goto_13

    :sswitch_8e
    const/16 v1, 0x1e11

    goto/16 :goto_13

    :cond_32
    :sswitch_8f
    const/16 v1, 0xe7

    goto/16 :goto_13

    :sswitch_90
    if-eqz v0, :cond_33

    const/16 v1, 0x104

    goto/16 :goto_13

    :cond_33
    const/16 v1, 0x105

    goto/16 :goto_13

    :sswitch_91
    if-eq v3, v11, :cond_3d

    const/16 v1, 0x65

    if-eq v3, v1, :cond_3c

    if-eq v3, v10, :cond_3b

    if-eq v3, v7, :cond_3a

    const/16 v1, 0x430

    if-eq v3, v1, :cond_39

    const/16 v1, 0x436

    if-eq v3, v1, :cond_38

    const/16 v1, 0x43d

    if-eq v3, v1, :cond_37

    const/16 v1, 0x443

    if-eq v3, v1, :cond_36

    if-eq v3, v14, :cond_35

    const/16 v1, 0x43b

    if-eq v3, v1, :cond_34

    goto/16 :goto_12

    :cond_34
    const/16 v1, 0x459

    goto/16 :goto_13

    :cond_35
    const/16 v1, 0x51b

    goto/16 :goto_13

    :cond_36
    const/16 v1, 0x479

    goto/16 :goto_13

    :cond_37
    const/16 v1, 0x45a

    goto/16 :goto_13

    :cond_38
    const/16 v1, 0x45f

    goto/16 :goto_13

    :cond_39
    const/16 v1, 0x4db

    goto/16 :goto_13

    :cond_3a
    const/16 v1, 0x16f

    goto/16 :goto_13

    :cond_3b
    const/16 v1, 0xf8

    goto/16 :goto_13

    :cond_3c
    :goto_9
    const/16 v1, 0x259

    goto/16 :goto_13

    :cond_3d
    const/16 v1, 0xe5

    goto/16 :goto_13

    :sswitch_92
    if-eq v3, v9, :cond_44

    const/16 v1, 0x430

    if-eq v3, v1, :cond_43

    const/16 v1, 0x433

    if-eq v3, v1, :cond_42

    const/16 v1, 0x436

    if-eq v3, v1, :cond_41

    const/16 v1, 0x438

    if-eq v3, v1, :cond_40

    if-eq v3, v14, :cond_3f

    const/16 v1, 0x44f

    if-eq v3, v1, :cond_3e

    packed-switch v3, :pswitch_data_b

    packed-switch v3, :pswitch_data_c

    packed-switch v3, :pswitch_data_d

    goto/16 :goto_12

    :pswitch_46
    const/16 v1, 0x1e8f

    goto/16 :goto_13

    :pswitch_47
    const/16 v1, 0x1e8b

    goto/16 :goto_13

    :pswitch_48
    const/16 v1, 0x1e87

    goto/16 :goto_13

    :pswitch_49
    const/16 v1, 0x1e7f

    goto/16 :goto_13

    :pswitch_4a
    const/16 v1, 0x1ee5

    goto/16 :goto_13

    :pswitch_4b
    const/16 v1, 0x1e6b

    goto/16 :goto_13

    :pswitch_4c
    const/16 v1, 0x1e61

    goto/16 :goto_13

    :pswitch_4d
    const/16 v1, 0x1e59

    goto/16 :goto_13

    :pswitch_4e
    const/16 v1, 0x1e57

    goto/16 :goto_13

    :pswitch_4f
    const/16 v1, 0x22f

    goto/16 :goto_13

    :pswitch_50
    const/16 v1, 0x1e45

    goto/16 :goto_13

    :pswitch_51
    const/16 v1, 0x1e41

    goto/16 :goto_13

    :pswitch_52
    :sswitch_93
    const/16 v1, 0x140

    goto/16 :goto_13

    :pswitch_53
    const/16 v1, 0x133

    goto/16 :goto_13

    :goto_a
    :pswitch_54
    const/16 v1, 0x1e23

    goto/16 :goto_13

    :pswitch_55
    :sswitch_94
    const/16 v1, 0x121

    goto/16 :goto_13

    :pswitch_56
    const/16 v1, 0x1e1f

    goto/16 :goto_13

    :pswitch_57
    const/16 v1, 0x117

    goto/16 :goto_13

    :pswitch_58
    const/16 v1, 0x1e0b

    goto/16 :goto_13

    :goto_b
    :pswitch_59
    const/16 v1, 0x10b

    goto/16 :goto_13

    :pswitch_5a
    const/16 v1, 0x1e03

    goto/16 :goto_13

    :pswitch_5b
    const/16 v1, 0x227

    goto/16 :goto_13

    :cond_3e
    const/16 v1, 0x46d

    goto/16 :goto_13

    :cond_3f
    const/16 v1, 0x49d

    goto/16 :goto_13

    :cond_40
    const/16 v1, 0x456

    goto/16 :goto_13

    :cond_41
    const/16 v1, 0x458

    goto/16 :goto_13

    :cond_42
    const/16 v1, 0x491

    goto/16 :goto_13

    :cond_43
    const/16 v1, 0x4d9

    goto/16 :goto_13

    :cond_44
    :pswitch_5c
    const/16 v1, 0x131

    goto/16 :goto_13

    .line 2452
    :sswitch_95
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v5, 0x6b74

    invoke-virtual {v2, v5}, Lkl/ime/oh/LC;->l(I)Z

    move-result v2

    if-eqz v2, :cond_4f

    if-eq v3, v11, :cond_4e

    const/16 v2, 0x63

    if-eq v3, v2, :cond_32

    const/16 v2, 0x65

    if-eq v3, v2, :cond_3c

    const/16 v2, 0x67

    if-eq v3, v2, :cond_4d

    if-eq v3, v1, :cond_4b

    const/16 v2, 0x73

    if-eq v3, v2, :cond_4a

    if-eq v3, v7, :cond_49

    if-eq v3, v9, :cond_48

    if-eq v3, v8, :cond_47

    if-eq v3, v10, :cond_46

    const/16 v1, 0x79

    if-eq v3, v1, :cond_45

    if-eq v3, v4, :cond_1d

    goto/16 :goto_12

    :cond_45
    const/16 v1, 0xfd

    goto/16 :goto_13

    :cond_46
    const/16 v1, 0xf6

    goto/16 :goto_13

    :cond_47
    const/16 v1, 0x148

    goto/16 :goto_13

    :cond_48
    if-eqz v0, :cond_72

    const/16 v1, 0x130

    goto/16 :goto_13

    :cond_49
    :pswitch_5d
    const/16 v1, 0xfc

    goto/16 :goto_13

    :cond_4a
    :sswitch_96
    const/16 v1, 0x15f

    goto/16 :goto_13

    :cond_4b
    if-eqz v0, :cond_4c

    const/16 v9, 0x130

    :cond_4c
    move v1, v9

    goto/16 :goto_13

    :cond_4d
    :goto_c
    :sswitch_97
    const/16 v1, 0x11f

    goto/16 :goto_13

    :cond_4e
    :sswitch_98
    const/16 v1, 0xe4

    goto/16 :goto_13

    :cond_4f
    sparse-switch v3, :sswitch_data_b

    goto/16 :goto_12

    :sswitch_99
    const/16 v1, 0x1eb3

    goto/16 :goto_13

    :cond_50
    :sswitch_9a
    const/16 v1, 0x1eb7

    goto/16 :goto_13

    :sswitch_9b
    const/16 v1, 0x45e

    goto/16 :goto_13

    :sswitch_9c
    const/16 v1, 0x50f

    goto/16 :goto_13

    :sswitch_9d
    const/16 v1, 0x47d

    goto/16 :goto_13

    :sswitch_9e
    const/16 v1, 0x50b

    goto/16 :goto_13

    :sswitch_9f
    const/16 v1, 0x509

    goto/16 :goto_13

    :sswitch_a0
    const/16 v1, 0x511

    goto/16 :goto_13

    :sswitch_a1
    const/16 v1, 0x4c2

    goto/16 :goto_13

    :sswitch_a2
    const/16 v1, 0x4d7

    goto/16 :goto_13

    :sswitch_a3
    const/16 v1, 0x503

    goto/16 :goto_13

    :sswitch_a4
    const/16 v1, 0x4d1

    goto/16 :goto_13

    :sswitch_a5
    const/16 v1, 0x1fe0

    goto/16 :goto_13

    :sswitch_a6
    const/16 v1, 0x1fd0

    goto/16 :goto_13

    :sswitch_a7
    const/16 v1, 0x1fb0

    goto/16 :goto_13

    :sswitch_a8
    const/16 v1, 0x1eaf

    goto/16 :goto_13

    :sswitch_a9
    const/16 v1, 0x1eb1

    goto/16 :goto_13

    :cond_51
    :sswitch_aa
    const/16 v1, 0x16d

    goto/16 :goto_13

    :sswitch_ab
    const/16 v1, 0x14f

    goto/16 :goto_13

    :sswitch_ac
    const/16 v1, 0x12d

    goto/16 :goto_13

    :sswitch_ad
    const/16 v1, 0x115

    goto/16 :goto_13

    :sswitch_ae
    const/16 v1, 0x103

    goto/16 :goto_13

    :pswitch_5e
    :sswitch_af
    const/16 v6, 0x433

    if-eq v3, v6, :cond_55

    const/16 v6, 0x442

    if-eq v3, v6, :cond_54

    const/16 v6, 0x447

    if-eq v3, v6, :cond_53

    const/16 v6, 0x448

    if-eq v3, v6, :cond_52

    packed-switch v3, :pswitch_data_e

    goto/16 :goto_14

    :pswitch_5f
    const/16 v6, 0x4ca

    goto/16 :goto_15

    :pswitch_60
    const/16 v6, 0x4ce

    goto/16 :goto_15

    :pswitch_61
    const/16 v6, 0x4c6

    goto/16 :goto_15

    :pswitch_62
    const/16 v6, 0x45c

    goto/16 :goto_15

    :pswitch_63
    const/16 v6, 0x48b

    goto/16 :goto_15

    :pswitch_64
    const/16 v6, 0x475

    goto/16 :goto_15

    :cond_52
    const/16 v6, 0x4bb

    goto/16 :goto_15

    :cond_53
    const/16 v6, 0x4cc

    goto/16 :goto_15

    :cond_54
    const/16 v6, 0x4b5

    goto/16 :goto_15

    :cond_55
    const/16 v6, 0x453

    goto/16 :goto_15

    :pswitch_65
    :sswitch_b0
    sparse-switch v3, :sswitch_data_c

    goto/16 :goto_12

    :sswitch_b1
    const/16 v1, 0x467

    goto/16 :goto_13

    :sswitch_b2
    const/16 v1, 0x45b

    goto/16 :goto_13

    :sswitch_b3
    const/16 v1, 0x4ff

    goto/16 :goto_13

    :sswitch_b4
    const/16 v1, 0x4ef

    goto/16 :goto_13

    :sswitch_b5
    const/16 v1, 0x50d

    goto/16 :goto_13

    :sswitch_b6
    const/16 v1, 0x47f

    goto/16 :goto_13

    :sswitch_b7
    const/16 v1, 0x4a5

    goto/16 :goto_13

    :sswitch_b8
    const/16 v1, 0x49f

    goto/16 :goto_13

    :sswitch_b9
    const/16 v1, 0x4e3

    goto/16 :goto_13

    :sswitch_ba
    const/16 v1, 0x463

    goto/16 :goto_13

    :sswitch_bb
    const/16 v1, 0x452

    goto/16 :goto_13

    :sswitch_bc
    const/16 v1, 0x4fb

    goto/16 :goto_13

    :sswitch_bd
    const/16 v1, 0x1fe1

    goto/16 :goto_13

    :sswitch_be
    const/16 v1, 0x1fd1

    goto/16 :goto_13

    :sswitch_bf
    const/16 v1, 0x1fb1

    goto/16 :goto_13

    :sswitch_c0
    const/16 v1, 0x1d6

    goto/16 :goto_13

    :sswitch_c1
    const/16 v1, 0x1e3

    goto/16 :goto_13

    :sswitch_c2
    const/16 v1, 0x233

    goto/16 :goto_13

    .line 1888
    :sswitch_c3
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x61726a

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_ae

    goto/16 :goto_3

    :sswitch_c4
    const/16 v1, 0x1e6f

    goto/16 :goto_13

    :pswitch_66
    :sswitch_c5
    const/16 v1, 0x15b

    goto/16 :goto_13

    :sswitch_c6
    const/16 v1, 0x1e5d

    goto/16 :goto_13

    .line 1891
    :sswitch_c7
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x61726a

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto/16 :goto_4

    .line 1912
    :sswitch_c8
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v1, v1, Lkl/ime/oh/L;->iast:Z

    if-eqz v1, :cond_2f

    goto/16 :goto_5

    :sswitch_c9
    const/16 v1, 0x1e39

    goto/16 :goto_13

    :sswitch_ca
    const/16 v1, 0x1e35

    goto/16 :goto_13

    :sswitch_cb
    if-eqz v0, :cond_b0

    const/16 v1, 0x12a

    goto/16 :goto_13

    :goto_d
    :sswitch_cc
    const/16 v1, 0x127

    goto/16 :goto_13

    :sswitch_cd
    const/16 v1, 0x1e21

    goto/16 :goto_13

    :sswitch_ce
    if-eqz v0, :cond_b2

    const/16 v1, 0x112

    goto/16 :goto_13

    :goto_e
    :pswitch_67
    :sswitch_cf
    const/16 v1, 0x111

    goto/16 :goto_13

    :goto_f
    :pswitch_68
    :sswitch_d0
    const/16 v1, 0x180

    goto/16 :goto_13

    :sswitch_d1
    if-eqz v0, :cond_b3

    const/16 v1, 0x100

    goto/16 :goto_13

    .line 1733
    :sswitch_d2
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6f65

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_71

    const/16 v1, 0x63

    if-eq v3, v1, :cond_5a

    const/16 v1, 0x6a

    if-eq v3, v1, :cond_59

    const/16 v1, 0x73

    if-eq v3, v1, :cond_58

    if-eq v3, v7, :cond_51

    const/16 v1, 0x67

    if-eq v3, v1, :cond_57

    const/16 v1, 0x68

    if-eq v3, v1, :cond_56

    goto/16 :goto_12

    :cond_56
    :pswitch_69
    const/16 v1, 0x125

    goto/16 :goto_13

    :cond_57
    :pswitch_6a
    const/16 v1, 0x11d

    goto/16 :goto_13

    :cond_58
    :sswitch_d3
    const/16 v1, 0x15d

    goto/16 :goto_13

    :cond_59
    :goto_10
    :pswitch_6b
    const/16 v1, 0x135

    goto/16 :goto_13

    :cond_5a
    const/16 v1, 0x109

    goto/16 :goto_13

    .line 3388
    :sswitch_d4
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v1, v1, Lkl/ime/oh/L;->pp:Z

    if-nez v1, :cond_62

    goto/16 :goto_12

    .line 2921
    :sswitch_d5
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-boolean v1, v1, Lkl/ime/oh/L;->pp:Z

    if-nez v1, :cond_70

    goto/16 :goto_12

    :cond_5b
    const/16 v1, 0xa41

    if-eq v3, v1, :cond_5d

    const/16 v1, 0xa42

    if-eq v3, v1, :cond_5c

    goto/16 :goto_12

    :cond_5c
    const/16 v1, 0xa0a

    goto/16 :goto_13

    :cond_5d
    const/16 v1, 0xa09

    goto/16 :goto_13

    :cond_5e
    const/16 v1, 0xa3f

    if-eq v3, v1, :cond_61

    const/16 v1, 0xa40

    if-eq v3, v1, :cond_60

    const/16 v1, 0xa47

    if-eq v3, v1, :cond_5f

    goto/16 :goto_12

    :cond_5f
    const/16 v1, 0xa0f

    goto/16 :goto_13

    :cond_60
    const/16 v1, 0xa08

    goto/16 :goto_13

    :cond_61
    const/16 v1, 0xa07

    goto/16 :goto_13

    :cond_62
    :pswitch_6c
    :sswitch_d6
    sparse-switch v3, :sswitch_data_d

    goto/16 :goto_12

    :sswitch_d7
    const/16 v1, 0x469

    goto/16 :goto_13

    :sswitch_d8
    const/16 v1, 0x4b9

    goto/16 :goto_13

    :sswitch_d9
    const/16 v1, 0x48f

    goto/16 :goto_13

    :sswitch_da
    const/16 v1, 0x51f

    goto/16 :goto_13

    :sswitch_db
    const/16 v1, 0x45d

    goto/16 :goto_13

    :sswitch_dc
    const/16 v1, 0x450

    goto/16 :goto_13

    :sswitch_dd
    const/16 v1, 0x1f7c

    goto/16 :goto_13

    :sswitch_de
    const/16 v1, 0x1f7a

    goto/16 :goto_13

    :sswitch_df
    const/16 v1, 0x1f78

    goto/16 :goto_13

    :sswitch_e0
    const/16 v1, 0x1f76

    goto/16 :goto_13

    :sswitch_e1
    const/16 v1, 0x1f74

    goto/16 :goto_13

    :sswitch_e2
    const/16 v1, 0x1f72

    goto/16 :goto_13

    :sswitch_e3
    const/16 v1, 0x1f70

    goto/16 :goto_13

    :cond_63
    :sswitch_e4
    const/16 v1, 0x1dc

    goto/16 :goto_13

    :cond_64
    :sswitch_e5
    const/16 v1, 0x1ed3

    goto/16 :goto_13

    :cond_65
    :sswitch_e6
    const/16 v1, 0x1ec1

    goto/16 :goto_13

    :cond_66
    :sswitch_e7
    const/16 v1, 0x1ea7

    goto/16 :goto_13

    :sswitch_e8
    const/16 v1, 0x1ef3

    goto/16 :goto_13

    :sswitch_e9
    const/16 v1, 0x1e81

    goto/16 :goto_13

    :sswitch_ea
    const/16 v1, 0xf9

    goto/16 :goto_13

    :sswitch_eb
    const/16 v1, 0xf2

    goto/16 :goto_13

    .line 3447
    :sswitch_ec
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x636576

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_67

    goto/16 :goto_8

    :cond_67
    const/16 v1, 0x26c

    goto/16 :goto_13

    :cond_68
    :sswitch_ed
    const/16 v1, 0xec

    goto/16 :goto_13

    .line 3409
    :sswitch_ee
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x746d

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_71

    goto/16 :goto_d

    .line 3440
    :sswitch_ef
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x616b6f

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_69

    goto/16 :goto_9

    :cond_69
    const/16 v1, 0xe8

    goto/16 :goto_13

    .line 3400
    :sswitch_f0
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x746d

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_32

    goto/16 :goto_b

    :cond_6a
    :sswitch_f1
    const/16 v1, 0xe0

    goto/16 :goto_13

    :cond_6b
    sparse-switch v3, :sswitch_data_e

    goto/16 :goto_12

    :sswitch_f2
    const/16 v1, 0x1ed5

    goto/16 :goto_13

    :sswitch_f3
    const/16 v1, 0x1ec3

    goto/16 :goto_13

    :sswitch_f4
    const/16 v1, 0x1ea9

    goto/16 :goto_13

    :sswitch_f5
    const/16 v1, 0x1ef7

    goto/16 :goto_13

    :sswitch_f6
    const/16 v1, 0x1ee7

    goto/16 :goto_13

    :sswitch_f7
    const/16 v1, 0x1ecf

    goto/16 :goto_13

    :sswitch_f8
    const/16 v1, 0x1ec9

    goto/16 :goto_13

    :sswitch_f9
    const/16 v1, 0x1ebb

    goto/16 :goto_13

    :sswitch_fa
    const/16 v1, 0x1ea3

    goto/16 :goto_13

    :cond_6c
    :sswitch_fb
    if-eq v3, v8, :cond_6f

    if-eq v3, v10, :cond_46

    if-eq v3, v15, :cond_63

    const/16 v1, 0xfa

    if-eq v3, v1, :cond_6e

    sparse-switch v3, :sswitch_data_f

    packed-switch v3, :pswitch_data_f

    packed-switch v3, :pswitch_data_10

    packed-switch v3, :pswitch_data_11

    packed-switch v3, :pswitch_data_12

    goto/16 :goto_12

    :pswitch_6d
    const/16 v1, 0x457

    goto/16 :goto_13

    :pswitch_6e
    const/16 v1, 0x4e5

    goto/16 :goto_13

    :pswitch_6f
    const/16 v1, 0x4df

    goto/16 :goto_13

    :pswitch_70
    const/16 v1, 0x4dd

    goto/16 :goto_13

    :pswitch_71
    const/16 v1, 0x451

    goto/16 :goto_13

    :goto_11
    :pswitch_72
    const/16 v1, 0xff

    goto/16 :goto_13

    :pswitch_73
    const/16 v1, 0x1e8d

    goto/16 :goto_13

    :pswitch_74
    const/16 v1, 0x1e85

    goto/16 :goto_13

    :pswitch_75
    const/16 v1, 0x1e97

    goto/16 :goto_13

    :pswitch_76
    if-eqz v0, :cond_6d

    const/16 v1, 0x1e9e

    goto :goto_13

    :cond_6d
    const/16 v1, 0xdf

    goto :goto_13

    :pswitch_77
    const/16 v1, 0x1e27

    goto :goto_13

    :sswitch_fc
    const/16 v1, 0x6b3

    goto :goto_13

    :sswitch_fd
    const/16 v1, 0x762

    goto :goto_13

    :sswitch_fe
    const/16 v1, 0x768

    goto :goto_13

    :sswitch_ff
    const/16 v1, 0x76a

    goto :goto_13

    :sswitch_100
    const/16 v1, 0x759

    goto :goto_13

    :sswitch_101
    const/16 v1, 0x68a

    goto :goto_13

    :sswitch_102
    const/16 v1, 0x684

    goto :goto_13

    :sswitch_103
    const/16 v1, 0x67b

    goto :goto_13

    :sswitch_104
    const/16 v1, 0x46b

    goto :goto_13

    :sswitch_105
    const/16 v1, 0x4f9

    goto :goto_13

    :sswitch_106
    const/16 v1, 0x4f5

    goto :goto_13

    :sswitch_107
    const/16 v1, 0x4f1

    goto :goto_13

    :sswitch_108
    const/16 v1, 0x4e7

    goto :goto_13

    :sswitch_109
    const/16 v1, 0x3cb

    goto :goto_13

    :sswitch_10a
    const/16 v1, 0x3ca

    goto :goto_13

    :sswitch_10b
    const/16 v1, 0x1da

    goto :goto_13

    :pswitch_78
    :sswitch_10c
    const/16 v1, 0xef

    goto :goto_13

    :sswitch_10d
    const/16 v1, 0xeb

    goto :goto_13

    :cond_6e
    :sswitch_10e
    const/16 v1, 0x1d8

    goto :goto_13

    :cond_6f
    const/16 v1, 0x14b

    goto :goto_13

    .line 2923
    :cond_70
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x756470

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_b4

    :cond_71
    :goto_12
    const/4 v1, 0x0

    :cond_72
    :goto_13
    const/4 v2, 0x1

    goto/16 :goto_24

    :cond_73
    :goto_14
    const/4 v6, 0x0

    .line 2766
    :goto_15
    sget-object v7, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v8, 0x756470

    invoke-virtual {v7, v8}, Lkl/ime/oh/LC;->l(I)Z

    move-result v7

    if-eqz v7, :cond_74

    :goto_16
    move v1, v6

    goto :goto_13

    :cond_74
    const/16 v7, 0x79

    if-eq v3, v7, :cond_9a

    if-eq v3, v4, :cond_97

    const/16 v4, 0xe1

    if-eq v3, v4, :cond_96

    const/16 v4, 0xe2

    if-eq v3, v4, :cond_95

    const/16 v4, 0xe9

    if-eq v3, v4, :cond_94

    const/16 v4, 0xea

    if-eq v3, v4, :cond_93

    if-eq v3, v12, :cond_91

    const/16 v4, 0xf4

    if-eq v3, v4, :cond_90

    packed-switch v3, :pswitch_data_13

    packed-switch v3, :pswitch_data_14

    packed-switch v3, :pswitch_data_15

    const/16 v4, 0x1ffd

    sparse-switch v3, :sswitch_data_10

    goto :goto_16

    :sswitch_10f
    if-ne v2, v4, :cond_75

    const/16 v1, 0x1f7d

    goto :goto_13

    :cond_75
    const/16 v1, 0x3ce

    goto :goto_13

    :sswitch_110
    if-ne v2, v4, :cond_76

    const/16 v1, 0x1f7b

    goto :goto_13

    :cond_76
    const/16 v1, 0x3cd

    goto :goto_13

    :sswitch_111
    if-ne v2, v4, :cond_77

    const/16 v1, 0x1f79

    goto :goto_13

    :cond_77
    const/16 v1, 0x3cc

    goto :goto_13

    :sswitch_112
    if-ne v2, v4, :cond_78

    const/16 v1, 0x1f77

    goto :goto_13

    :cond_78
    const/16 v1, 0x3af

    goto :goto_13

    :sswitch_113
    if-ne v2, v4, :cond_79

    const/16 v1, 0x1f75

    goto :goto_13

    :cond_79
    const/16 v1, 0x3ae

    goto :goto_13

    :sswitch_114
    if-ne v2, v4, :cond_7a

    const/16 v1, 0x1f73

    goto :goto_13

    :cond_7a
    const/16 v1, 0x3ad

    goto :goto_13

    :sswitch_115
    if-ne v2, v4, :cond_7b

    const/16 v1, 0x1f71

    goto :goto_13

    :cond_7b
    const/16 v1, 0x3ac

    goto :goto_13

    .line 2837
    :sswitch_116
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v3, 0x6964

    invoke-virtual {v2, v3}, Lkl/ime/oh/LC;->l(I)Z

    move-result v2

    if-eqz v2, :cond_7c

    goto :goto_13

    :cond_7c
    const/16 v1, 0xed

    goto/16 :goto_13

    :sswitch_117
    if-eqz v5, :cond_7d

    goto :goto_17

    :cond_7d
    const/16 v11, 0xf9

    goto :goto_18

    :sswitch_118
    if-eqz v0, :cond_68

    const/16 v1, 0xcc

    goto/16 :goto_13

    .line 2808
    :sswitch_119
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x616b6f

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_7e

    const/16 v1, 0x2b7

    goto/16 :goto_13

    :cond_7e
    const/16 v1, 0x1e83

    goto/16 :goto_13

    .line 2850
    :pswitch_79
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_7f

    :goto_17
    const/16 v11, 0xfc

    goto :goto_18

    :cond_7f
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x646964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_80

    const/16 v11, 0x169

    goto :goto_18

    :cond_80
    const/16 v11, 0xfa

    :goto_18
    move v1, v11

    goto/16 :goto_13

    .line 2823
    :pswitch_7a
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_81

    const/16 v1, 0x165

    goto/16 :goto_13

    :cond_81
    const/16 v1, 0x167

    goto/16 :goto_13

    :pswitch_7b
    const/16 v1, 0x155

    goto/16 :goto_13

    .line 2846
    :pswitch_7c
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_82

    const/16 v12, 0x254

    goto :goto_19

    .line 2847
    :cond_82
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x646964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_83

    const/16 v12, 0xf5

    :cond_83
    :goto_19
    move v1, v12

    goto/16 :goto_13

    .line 2860
    :pswitch_7d
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x316173

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_84

    const/16 v14, 0x1e45

    goto :goto_1b

    :cond_84
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6f77

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_85

    const/16 v14, 0x14b

    goto :goto_1b

    :cond_85
    if-nez v5, :cond_87

    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x646964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_86

    goto :goto_1a

    :cond_86
    const/16 v14, 0x144

    goto :goto_1b

    :cond_87
    :goto_1a
    const/16 v14, 0xf1

    :goto_1b
    move v1, v14

    goto/16 :goto_13

    :pswitch_7e
    if-eqz v5, :cond_89

    if-eqz v0, :cond_88

    const/16 v1, 0x1e36

    goto/16 :goto_13

    :cond_88
    :goto_1c
    const/16 v1, 0x1e37

    goto/16 :goto_13

    .line 2856
    :cond_89
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6c70

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-nez v1, :cond_30

    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x6c7a73

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-nez v1, :cond_30

    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_8a

    goto/16 :goto_8

    .line 2857
    :cond_8a
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x616b6f

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_8b

    const/16 v1, 0x19b

    goto/16 :goto_13

    :cond_8b
    const/16 v1, 0x13a

    goto/16 :goto_13

    .line 2843
    :pswitch_7f
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x646964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_6f

    goto/16 :goto_10

    :pswitch_80
    const v2, 0x646964

    .line 2840
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_7c

    goto/16 :goto_6

    .line 2863
    :pswitch_81
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x316173

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_8c

    goto/16 :goto_a

    :cond_8c
    :pswitch_82
    const/16 v1, 0x1e25

    goto/16 :goto_13

    .line 2826
    :pswitch_83
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_b1

    goto/16 :goto_c

    :pswitch_84
    const/16 v1, 0x192

    goto/16 :goto_13

    :pswitch_85
    const/16 v1, 0xe9

    goto/16 :goto_13

    .line 2885
    :pswitch_86
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x7266

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-nez v1, :cond_8e

    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x636576

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_8d

    goto :goto_1d

    :cond_8d
    const/16 v10, 0x107

    goto :goto_1e

    :cond_8e
    :goto_1d
    const/16 v10, 0xe7

    :goto_1e
    move v1, v10

    goto/16 :goto_13

    :pswitch_87
    if-eqz v0, :cond_8f

    const/16 v1, 0xc1

    goto/16 :goto_13

    :cond_8f
    const/16 v1, 0xe1

    goto/16 :goto_13

    :cond_90
    const/16 v1, 0x1ed1

    goto/16 :goto_13

    :cond_91
    if-eqz v0, :cond_92

    const/16 v13, 0xd2

    :cond_92
    move v1, v13

    goto/16 :goto_13

    :cond_93
    const/16 v1, 0x1ebf

    goto/16 :goto_13

    :cond_94
    if-eqz v0, :cond_69

    const/16 v1, 0xc8

    goto/16 :goto_13

    :cond_95
    const/16 v1, 0x1ea5

    goto/16 :goto_13

    :cond_96
    if-eqz v0, :cond_6a

    const/16 v1, 0xc0

    goto/16 :goto_13

    .line 2897
    :cond_97
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_98

    const/16 v8, 0x17e

    goto :goto_1f

    :cond_98
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x646964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_99

    const/16 v8, 0x17c

    goto :goto_1f

    :cond_99
    const/16 v8, 0x17a

    :goto_1f
    move v1, v8

    goto/16 :goto_13

    :cond_9a
    const v2, 0x646964

    .line 2894
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_45

    goto/16 :goto_11

    :cond_9b
    if-eq v3, v11, :cond_aa

    const/16 v2, 0x6c

    if-eq v3, v2, :cond_a9

    if-eq v3, v4, :cond_a8

    const/16 v2, 0xfc

    if-eq v3, v2, :cond_a7

    if-eq v3, v9, :cond_a6

    const/16 v2, 0x438

    if-eq v3, v2, :cond_a5

    if-eq v3, v8, :cond_a3

    if-eq v3, v10, :cond_a2

    if-eq v3, v14, :cond_a1

    const/16 v2, 0x43b

    if-eq v3, v2, :cond_a0

    const/16 v2, 0x443

    if-eq v3, v2, :cond_9f

    const/16 v2, 0x444

    if-eq v3, v2, :cond_9e

    packed-switch v3, :pswitch_data_16

    packed-switch v3, :pswitch_data_17

    packed-switch v3, :pswitch_data_18

    packed-switch v3, :pswitch_data_19

    const/4 v2, 0x0

    goto/16 :goto_20

    :pswitch_88
    const/16 v2, 0x517

    goto/16 :goto_20

    :pswitch_89
    const/16 v2, 0x471

    goto/16 :goto_20

    :pswitch_8a
    const/16 v2, 0x461

    goto/16 :goto_20

    .line 3861
    :pswitch_8b
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v4, 0x7363

    invoke-virtual {v2, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v2

    if-eqz v2, :cond_9c

    const/16 v2, 0x16f

    goto/16 :goto_20

    :cond_9c
    const/16 v2, 0x1d4

    goto/16 :goto_20

    :pswitch_8c
    const/16 v2, 0x165

    goto/16 :goto_20

    :pswitch_8d
    const/16 v2, 0x161

    goto :goto_20

    :pswitch_8e
    const/16 v2, 0x159

    goto :goto_20

    :pswitch_8f
    const/16 v2, 0x21f

    goto :goto_20

    .line 3841
    :pswitch_90
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v4, 0x316c62

    invoke-virtual {v2, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v2

    if-eqz v2, :cond_9d

    const/16 v2, 0x11d

    goto :goto_20

    :cond_9d
    const/16 v2, 0x1e7

    goto :goto_20

    :pswitch_91
    const/16 v2, 0x11b

    goto :goto_20

    :pswitch_92
    const/16 v2, 0x10f

    goto :goto_20

    :pswitch_93
    const/16 v2, 0x10d

    goto :goto_20

    :cond_9e
    const/16 v2, 0x473

    goto :goto_20

    :cond_9f
    const/16 v2, 0x51d

    goto :goto_20

    :cond_a0
    const/16 v2, 0x515

    goto :goto_20

    :cond_a1
    const/16 v2, 0x46f

    goto :goto_20

    :cond_a2
    const/16 v2, 0x1d2

    goto :goto_20

    .line 3886
    :cond_a3
    sget-object v2, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v4, 0x646964

    invoke-virtual {v2, v4}, Lkl/ime/oh/LC;->l(I)Z

    move-result v2

    if-eqz v2, :cond_a4

    const/16 v2, 0x14b

    goto :goto_20

    :cond_a4
    const/16 v2, 0x148

    goto :goto_20

    :cond_a5
    const/16 v2, 0x477

    goto :goto_20

    :cond_a6
    :pswitch_94
    const/16 v2, 0x1d0

    goto :goto_20

    :cond_a7
    const/16 v2, 0x1da

    goto :goto_20

    :cond_a8
    const/16 v2, 0x17e

    goto :goto_20

    :cond_a9
    const/16 v2, 0x13e

    goto :goto_20

    :cond_aa
    const/16 v2, 0x1ce

    .line 3889
    :goto_20
    sget-object v4, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    iget-object v4, v4, Lkl/ime/oh/LC;->ul:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    const/16 v5, 0x766c

    if-eq v4, v5, :cond_ab

    goto :goto_21

    :cond_ab
    if-eq v3, v11, :cond_b3

    const/16 v4, 0x65

    if-eq v3, v4, :cond_b2

    const/16 v4, 0x67

    if-eq v3, v4, :cond_b1

    if-eq v3, v1, :cond_b0

    if-eq v3, v8, :cond_af

    if-eq v3, v7, :cond_ae

    if-eq v3, v9, :cond_b0

    const/16 v1, 0x6b

    if-eq v3, v1, :cond_ad

    const/16 v1, 0x6c

    if-eq v3, v1, :cond_ac

    :goto_21
    move v1, v2

    goto/16 :goto_13

    :cond_ac
    :sswitch_11a
    const/16 v1, 0x13c

    goto/16 :goto_13

    :cond_ad
    :sswitch_11b
    const/16 v1, 0x137

    goto/16 :goto_13

    :cond_ae
    :pswitch_95
    const/16 v1, 0x16b

    goto/16 :goto_13

    :cond_af
    const/16 v1, 0x146

    goto/16 :goto_13

    :cond_b0
    const/16 v1, 0x12b

    goto/16 :goto_13

    :cond_b1
    const/16 v1, 0x123

    goto/16 :goto_13

    :cond_b2
    const/16 v1, 0x113

    goto/16 :goto_13

    :cond_b3
    const/16 v1, 0x101

    goto/16 :goto_13

    :cond_b4
    const/4 v5, 0x0

    if-eq v3, v8, :cond_b6

    if-eq v3, v10, :cond_b5

    const/16 v1, 0xe0

    if-eq v3, v1, :cond_66

    const/16 v1, 0xe1

    if-eq v3, v1, :cond_95

    const/16 v1, 0xe8

    if-eq v3, v1, :cond_65

    const/16 v1, 0xe9

    if-eq v3, v1, :cond_93

    if-eq v3, v13, :cond_64

    if-eq v3, v12, :cond_90

    packed-switch v3, :pswitch_data_1a

    packed-switch v3, :pswitch_data_1b

    sparse-switch v3, :sswitch_data_11

    goto/16 :goto_12

    :sswitch_11c
    const/16 v1, 0x4f3

    goto/16 :goto_13

    :sswitch_11d
    const/16 v1, 0x4eb

    goto/16 :goto_13

    :sswitch_11e
    const/16 v1, 0x4e1

    goto/16 :goto_13

    :sswitch_11f
    const/16 v1, 0x177

    goto/16 :goto_13

    :sswitch_120
    const/16 v1, 0x175

    goto/16 :goto_13

    :sswitch_121
    const/16 v1, 0xfb

    goto/16 :goto_13

    :pswitch_96
    :sswitch_122
    const/16 v1, 0xee

    goto/16 :goto_13

    :goto_22
    :pswitch_97
    const/16 v1, 0xea

    goto/16 :goto_13

    .line 2955
    :pswitch_98
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x61726a

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_71

    goto/16 :goto_e

    :pswitch_99
    const v2, 0x61726a

    .line 2949
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_5a

    goto/16 :goto_2

    :pswitch_9a
    const v2, 0x61726a

    .line 2952
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_71

    goto/16 :goto_f

    :pswitch_9b
    const/16 v1, 0xe2

    goto/16 :goto_13

    :cond_b5
    const/16 v1, 0xf4

    goto/16 :goto_13

    .line 2958
    :cond_b6
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const v2, 0x61726a

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_71

    goto/16 :goto_5

    :cond_b7
    const/4 v5, 0x0

    sparse-switch v3, :sswitch_data_12

    goto/16 :goto_12

    :sswitch_123
    const/16 v1, 0x519

    goto/16 :goto_13

    :sswitch_124
    const/16 v1, 0x4bd

    goto/16 :goto_13

    :sswitch_125
    const/16 v1, 0x4fd

    goto/16 :goto_13

    :sswitch_126
    const/16 v1, 0x4ab

    goto/16 :goto_13

    :sswitch_127
    const/16 v1, 0x4c8

    goto/16 :goto_13

    :sswitch_128
    const/16 v1, 0x513

    goto/16 :goto_13

    :sswitch_129
    const/16 v1, 0x4c4

    goto/16 :goto_13

    :sswitch_12a
    const/16 v1, 0x499

    goto/16 :goto_13

    :sswitch_12b
    const/16 v1, 0x454

    goto/16 :goto_13

    :sswitch_12c
    const/16 v1, 0x495

    goto/16 :goto_13

    :sswitch_12d
    const/16 v1, 0x4d5

    goto/16 :goto_13

    :sswitch_12e
    const/16 v1, 0x163

    goto/16 :goto_13

    .line 3359
    :sswitch_12f
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_b8

    const/16 v1, 0x275

    goto/16 :goto_13

    :cond_b8
    const/16 v1, 0x153

    goto/16 :goto_13

    :sswitch_130
    const/16 v1, 0x1e29

    goto/16 :goto_13

    .line 3356
    :sswitch_131
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6964

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_b9

    goto/16 :goto_22

    :cond_b9
    const/16 v1, 0x229

    goto/16 :goto_13

    :sswitch_132
    const/16 v1, 0xe6

    goto/16 :goto_13

    :goto_23
    const/16 v1, 0xe2

    if-eq v3, v1, :cond_bf

    const/16 v1, 0xea

    if-eq v3, v1, :cond_be

    const/16 v1, 0xf4

    if-eq v3, v1, :cond_bd

    const/16 v1, 0x103

    if-eq v3, v1, :cond_50

    if-eq v3, v9, :cond_bc

    const/16 v1, 0x1a1

    if-eq v3, v1, :cond_26

    const/16 v1, 0x1b0

    if-eq v3, v1, :cond_bb

    packed-switch v3, :pswitch_data_1c

    packed-switch v3, :pswitch_data_1d

    packed-switch v3, :pswitch_data_1e

    goto/16 :goto_12

    .line 2179
    :pswitch_9c
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x746d

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_ba

    goto/16 :goto_7

    :cond_ba
    const/16 v1, 0x1e93

    goto/16 :goto_13

    :pswitch_9d
    const/16 v1, 0x1ef5

    goto/16 :goto_13

    :pswitch_9e
    const/16 v1, 0x1e89

    goto/16 :goto_13

    :pswitch_9f
    const/16 v1, 0x1e6d

    goto/16 :goto_13

    :pswitch_a0
    const/16 v1, 0x1e63

    goto/16 :goto_13

    :pswitch_a1
    const/16 v1, 0x1e5b

    goto/16 :goto_13

    :pswitch_a2
    const/16 v1, 0x1ecd

    goto/16 :goto_13

    :pswitch_a3
    const/16 v1, 0x1e47

    goto/16 :goto_13

    :pswitch_a4
    const/16 v1, 0x1e43

    goto/16 :goto_13

    .line 2138
    :pswitch_a5
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x6163

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-nez v1, :cond_71

    goto/16 :goto_1c

    :pswitch_a6
    const/16 v1, 0x1e33

    goto/16 :goto_13

    :pswitch_a7
    const/16 v1, 0x1eb9

    goto/16 :goto_13

    :pswitch_a8
    const/16 v1, 0x1e0d

    goto/16 :goto_13

    :pswitch_a9
    const/16 v1, 0x1e05

    goto/16 :goto_13

    :pswitch_aa
    const/16 v1, 0x1ea1

    goto/16 :goto_13

    :cond_bb
    const/16 v1, 0x1ef1

    goto/16 :goto_13

    :cond_bc
    :pswitch_ab
    const/16 v1, 0x1ecb

    goto/16 :goto_13

    :cond_bd
    const/16 v1, 0x1ed9

    goto/16 :goto_13

    :cond_be
    const/16 v1, 0x1ec7

    goto/16 :goto_13

    :cond_bf
    const/16 v1, 0x1ead

    goto/16 :goto_13

    :goto_24
    if-le v1, v2, :cond_c2

    if-eqz v0, :cond_c2

    .line 3923
    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v0

    if-eq v0, v1, :cond_c0

    return v0

    :cond_c0
    const/16 v0, 0x1f80

    const/16 v2, 0x1f87

    .line 3926
    invoke-static {v1, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_c1

    const/16 v0, 0x1fa0

    const/16 v2, 0x1fa7

    invoke-static {v1, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-nez v0, :cond_c1

    const/16 v0, 0x1f90

    const/16 v2, 0x1f97

    invoke-static {v1, v0, v2}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v0

    if-eqz v0, :cond_c2

    :cond_c1
    add-int/lit8 v1, v1, 0x8

    int-to-char v1, v1

    :cond_c2
    return v1

    :sswitch_data_0
    .sparse-switch
        0x5e -> :sswitch_d5
        0x60 -> :sswitch_d4
        0x78 -> :sswitch_d2
        0xa8 -> :sswitch_fb
        0xaf -> :sswitch_b0
        0xb4 -> :sswitch_af
        0x2d8 -> :sswitch_95
        0x2d9 -> :sswitch_92
        0x2da -> :sswitch_91
        0x2db -> :sswitch_80
        0x2dc -> :sswitch_69
        0x2dd -> :sswitch_68
        0x31b -> :sswitch_5f
        0x323 -> :sswitch_5e
        0x326 -> :sswitch_5c
        0x328 -> :sswitch_80
        0x5bc -> :sswitch_5b
        0xa05 -> :sswitch_5a
        0x1039 -> :sswitch_59
        0x1fdd -> :sswitch_51
        0x1fde -> :sswitch_49
        0x1fdf -> :sswitch_48
        0x1fed -> :sswitch_47
        0x1fee -> :sswitch_46
        0x1fef -> :sswitch_d6
        0x1ffd -> :sswitch_af
        0x1ffe -> :sswitch_3d
        0xfe50 -> :sswitch_5c
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x2c9
        :pswitch_65
        :pswitch_5e
        :pswitch_6c
        :pswitch_37
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1fbd
        :pswitch_1d
        :pswitch_d
        :pswitch_1d
        :pswitch_44
        :pswitch_c
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1fcd
        :pswitch_8
        :pswitch_4
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_9
        0x3b5 -> :sswitch_8
        0x3b7 -> :sswitch_7
        0x3b9 -> :sswitch_6
        0x3bf -> :sswitch_5
        0x3c5 -> :sswitch_4
        0x3c9 -> :sswitch_3
        0x1fb3 -> :sswitch_2
        0x1fc3 -> :sswitch_1
        0x1ff3 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_14
        0x3b5 -> :sswitch_13
        0x3b7 -> :sswitch_12
        0x3b9 -> :sswitch_11
        0x3bf -> :sswitch_10
        0x3c5 -> :sswitch_f
        0x3c9 -> :sswitch_e
        0x1fb3 -> :sswitch_d
        0x1fc3 -> :sswitch_c
        0x1ff3 -> :sswitch_b
    .end sparse-switch

    :sswitch_data_3
    .sparse-switch
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_1c
        0x3b5 -> :sswitch_8
        0x3b7 -> :sswitch_1b
        0x3b9 -> :sswitch_1a
        0x3bf -> :sswitch_5
        0x3c5 -> :sswitch_19
        0x3c9 -> :sswitch_18
        0x1fb3 -> :sswitch_17
        0x1fc3 -> :sswitch_16
        0x1ff3 -> :sswitch_15
    .end sparse-switch

    :sswitch_data_4
    .sparse-switch
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3ac -> :sswitch_34
        0x3ae -> :sswitch_33
        0x3b1 -> :sswitch_32
        0x3b7 -> :sswitch_31
        0x3c9 -> :sswitch_30
        0x3ce -> :sswitch_2f
        0x1f70 -> :sswitch_2e
        0x1f74 -> :sswitch_2d
        0x1f7c -> :sswitch_2c
        0x1fb6 -> :sswitch_2b
        0x1fc6 -> :sswitch_2a
        0x1ff6 -> :sswitch_29
    .end sparse-switch

    :pswitch_data_3
    .packed-switch 0x1f00
        :pswitch_1c
        :pswitch_1b
        :pswitch_b
        :pswitch_1a
        :pswitch_7
        :pswitch_19
        :pswitch_3
        :pswitch_18
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x1f20
        :pswitch_17
        :pswitch_16
        :pswitch_a
        :pswitch_15
        :pswitch_5
        :pswitch_14
        :pswitch_2
        :pswitch_13
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x1f60
        :pswitch_12
        :pswitch_11
        :pswitch_9
        :pswitch_10
        :pswitch_6
        :pswitch_f
        :pswitch_1
        :pswitch_e
    .end packed-switch

    :sswitch_data_5
    .sparse-switch
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_3c
        0x3b5 -> :sswitch_3b
        0x3b7 -> :sswitch_3a
        0x3b9 -> :sswitch_39
        0x3bf -> :sswitch_38
        0x3c1 -> :sswitch_37
        0x3c5 -> :sswitch_36
        0x3c9 -> :sswitch_35
        0x1fb3 -> :sswitch_28
        0x1fc3 -> :sswitch_24
        0x1ff3 -> :sswitch_20
    .end sparse-switch

    :sswitch_data_6
    .sparse-switch
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_45
        0x3b5 -> :sswitch_44
        0x3b7 -> :sswitch_43
        0x3b9 -> :sswitch_42
        0x3bf -> :sswitch_41
        0x3c1 -> :sswitch_40
        0x3c5 -> :sswitch_3f
        0x3c9 -> :sswitch_3e
        0x1fb3 -> :sswitch_27
        0x1fc3 -> :sswitch_23
        0x1ff3 -> :sswitch_1f
    .end sparse-switch

    :sswitch_data_7
    .sparse-switch
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_50
        0x3b5 -> :sswitch_4f
        0x3b7 -> :sswitch_4e
        0x3b9 -> :sswitch_4d
        0x3bf -> :sswitch_4c
        0x3c5 -> :sswitch_4b
        0x3c9 -> :sswitch_4a
        0x1fb3 -> :sswitch_25
        0x1fc3 -> :sswitch_21
        0x1ff3 -> :sswitch_1d
    .end sparse-switch

    :sswitch_data_8
    .sparse-switch
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_58
        0x3b5 -> :sswitch_57
        0x3b7 -> :sswitch_56
        0x3b9 -> :sswitch_55
        0x3bf -> :sswitch_54
        0x3c5 -> :sswitch_53
        0x3c9 -> :sswitch_52
        0x1fb3 -> :sswitch_26
        0x1fc3 -> :sswitch_22
        0x1ff3 -> :sswitch_1e
    .end sparse-switch

    :pswitch_data_6
    .packed-switch 0x1000
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_1e
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_1e
        :pswitch_1e
        :pswitch_2c
        :pswitch_2b
        :pswitch_1e
        :pswitch_1e
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1e
        :pswitch_1e
        :pswitch_1f
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0xfb2a
        :pswitch_36
        :pswitch_35
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x72
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_95
    .end packed-switch

    :pswitch_data_9
    .packed-switch 0x433
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
    .end packed-switch

    :pswitch_data_a
    .packed-switch 0x43d
        :pswitch_3a
        :pswitch_39
        :pswitch_38
    .end packed-switch

    :sswitch_data_9
    .sparse-switch
        0x61 -> :sswitch_7f
        0x69 -> :sswitch_7e
        0x6c -> :sswitch_7d
        0x6e -> :sswitch_7c
        0x6f -> :sswitch_7b
        0x75 -> :sswitch_7a
        0xe2 -> :sswitch_79
        0xea -> :sswitch_78
        0xf4 -> :sswitch_77
        0x103 -> :sswitch_76
        0x131 -> :sswitch_7e
        0x1a1 -> :sswitch_67
        0x1b0 -> :sswitch_66
        0x3b1 -> :sswitch_75
        0x3b7 -> :sswitch_74
        0x3b9 -> :sswitch_73
        0x3c5 -> :sswitch_72
        0x3c9 -> :sswitch_71
        0x437 -> :sswitch_70
        0x43a -> :sswitch_6f
        0x43b -> :sswitch_6e
        0x43d -> :sswitch_6d
        0x43e -> :sswitch_6c
        0x43f -> :sswitch_6b
        0x443 -> :sswitch_6a
        0x1fb3 -> :sswitch_2b
        0x1fc3 -> :sswitch_2a
        0x1ff3 -> :sswitch_29
    .end sparse-switch

    :sswitch_data_a
    .sparse-switch
        0x61 -> :sswitch_90
        0x63 -> :sswitch_8f
        0x64 -> :sswitch_8e
        0x65 -> :sswitch_8d
        0x69 -> :sswitch_8b
        0x6c -> :sswitch_8a
        0x6e -> :sswitch_89
        0x6f -> :sswitch_88
        0x75 -> :sswitch_87
        0x78 -> :sswitch_86
        0x7a -> :sswitch_85
        0x131 -> :sswitch_8b
        0x437 -> :sswitch_84
        0x43a -> :sswitch_83
        0x445 -> :sswitch_82
        0x447 -> :sswitch_81
    .end sparse-switch

    :pswitch_data_b
    .packed-switch 0x61
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_5c
        :pswitch_53
    .end packed-switch

    :pswitch_data_c
    .packed-switch 0x6c
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
    .end packed-switch

    :pswitch_data_d
    .packed-switch 0x72
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
    .end packed-switch

    :sswitch_data_b
    .sparse-switch
        0x61 -> :sswitch_ae
        0x65 -> :sswitch_ad
        0x67 -> :sswitch_97
        0x69 -> :sswitch_ac
        0x6f -> :sswitch_ab
        0x75 -> :sswitch_aa
        0xe0 -> :sswitch_a9
        0xe1 -> :sswitch_a8
        0xe3 -> :sswitch_76
        0x131 -> :sswitch_ac
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_a7
        0x3b9 -> :sswitch_a6
        0x3c5 -> :sswitch_a5
        0x430 -> :sswitch_a4
        0x434 -> :sswitch_a3
        0x435 -> :sswitch_a2
        0x436 -> :sswitch_a1
        0x437 -> :sswitch_a0
        0x43b -> :sswitch_9f
        0x43d -> :sswitch_9e
        0x43e -> :sswitch_9d
        0x442 -> :sswitch_9c
        0x443 -> :sswitch_9b
        0x1ea1 -> :sswitch_9a
        0x1ea3 -> :sswitch_99
    .end sparse-switch

    :pswitch_data_e
    .packed-switch 0x438
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
    .end packed-switch

    :sswitch_data_c
    .sparse-switch
        0x61 -> :sswitch_d1
        0x62 -> :sswitch_d0
        0x64 -> :sswitch_cf
        0x65 -> :sswitch_ce
        0x67 -> :sswitch_cd
        0x68 -> :sswitch_cc
        0x69 -> :sswitch_cb
        0x6b -> :sswitch_ca
        0x6c -> :sswitch_c9
        0x6e -> :sswitch_c8
        0x6f -> :sswitch_c7
        0x72 -> :sswitch_c6
        0x73 -> :sswitch_c5
        0x74 -> :sswitch_c4
        0x75 -> :sswitch_c3
        0x79 -> :sswitch_c2
        0xe6 -> :sswitch_c1
        0xfc -> :sswitch_c0
        0x131 -> :sswitch_cb
        0x3b1 -> :sswitch_bf
        0x3b9 -> :sswitch_be
        0x3c5 -> :sswitch_bd
        0x433 -> :sswitch_bc
        0x434 -> :sswitch_bb
        0x435 -> :sswitch_ba
        0x438 -> :sswitch_b9
        0x43a -> :sswitch_b8
        0x43d -> :sswitch_b7
        0x43e -> :sswitch_b6
        0x441 -> :sswitch_b5
        0x443 -> :sswitch_b4
        0x445 -> :sswitch_b3
        0x447 -> :sswitch_b2
        0x44f -> :sswitch_b1
        0x1e37 -> :sswitch_c9
        0x1e5b -> :sswitch_c6
    .end sparse-switch

    :sswitch_data_d
    .sparse-switch
        0x61 -> :sswitch_f1
        0x63 -> :sswitch_f0
        0x65 -> :sswitch_ef
        0x67 -> :sswitch_94
        0x68 -> :sswitch_ee
        0x69 -> :sswitch_ed
        0x6c -> :sswitch_ec
        0x6e -> :sswitch_7c
        0x6f -> :sswitch_eb
        0x75 -> :sswitch_ea
        0x77 -> :sswitch_e9
        0x79 -> :sswitch_e8
        0x7a -> :sswitch_85
        0xe2 -> :sswitch_e7
        0xea -> :sswitch_e6
        0xf4 -> :sswitch_e5
        0xfc -> :sswitch_e4
        0x103 -> :sswitch_a9
        0x131 -> :sswitch_ed
        0x1a1 -> :sswitch_63
        0x1b0 -> :sswitch_61
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_e3
        0x3b5 -> :sswitch_e2
        0x3b7 -> :sswitch_e1
        0x3b9 -> :sswitch_e0
        0x3bf -> :sswitch_df
        0x3c5 -> :sswitch_de
        0x3c9 -> :sswitch_dd
        0x435 -> :sswitch_dc
        0x438 -> :sswitch_db
        0x43a -> :sswitch_da
        0x440 -> :sswitch_d9
        0x447 -> :sswitch_d8
        0x44f -> :sswitch_d7
        0x1fb3 -> :sswitch_2e
        0x1fc3 -> :sswitch_2d
        0x1ff3 -> :sswitch_2c
    .end sparse-switch

    :sswitch_data_e
    .sparse-switch
        0x61 -> :sswitch_fa
        0x65 -> :sswitch_f9
        0x69 -> :sswitch_f8
        0x6f -> :sswitch_f7
        0x75 -> :sswitch_f6
        0x79 -> :sswitch_f5
        0xe2 -> :sswitch_f4
        0xea -> :sswitch_f3
        0xf4 -> :sswitch_f2
        0x103 -> :sswitch_99
        0x1a1 -> :sswitch_65
        0x1b0 -> :sswitch_64
    .end sparse-switch

    :sswitch_data_f
    .sparse-switch
        0x61 -> :sswitch_98
        0x65 -> :sswitch_10d
        0x6c -> :sswitch_93
        0x131 -> :sswitch_10c
        0x16b -> :sswitch_c0
        0x1d4 -> :sswitch_10b
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b9 -> :sswitch_10a
        0x3c5 -> :sswitch_109
        0x43e -> :sswitch_108
        0x443 -> :sswitch_107
        0x447 -> :sswitch_106
        0x44b -> :sswitch_105
        0x44f -> :sswitch_104
        0x628 -> :sswitch_103
        0x62c -> :sswitch_102
        0x62f -> :sswitch_101
        0x632 -> :sswitch_100
        0x644 -> :sswitch_ff
        0x646 -> :sswitch_fe
        0x686 -> :sswitch_102
        0x6a9 -> :sswitch_fd
        0x6af -> :sswitch_fc
    .end sparse-switch

    :pswitch_data_f
    .packed-switch 0x67
        :pswitch_55
        :pswitch_77
        :pswitch_78
        :pswitch_53
    .end packed-switch

    :pswitch_data_10
    .packed-switch 0x73
        :pswitch_76
        :pswitch_75
        :pswitch_5d
    .end packed-switch

    :pswitch_data_11
    .packed-switch 0x77
        :pswitch_74
        :pswitch_73
        :pswitch_72
        :pswitch_45
    .end packed-switch

    :pswitch_data_12
    .packed-switch 0x435
        :pswitch_71
        :pswitch_70
        :pswitch_6f
        :pswitch_6e
        :pswitch_6d
    .end packed-switch

    :pswitch_data_13
    .packed-switch 0x61
        :pswitch_87
        :pswitch_68
        :pswitch_86
        :pswitch_67
        :pswitch_85
        :pswitch_84
        :pswitch_83
        :pswitch_81
        :pswitch_80
        :pswitch_7f
    .end packed-switch

    :pswitch_data_14
    .packed-switch 0x6c
        :pswitch_7e
        :pswitch_51
        :pswitch_7d
        :pswitch_7c
    .end packed-switch

    :pswitch_data_15
    .packed-switch 0x72
        :pswitch_7b
        :pswitch_66
        :pswitch_7a
        :pswitch_79
    .end packed-switch

    :sswitch_data_10
    .sparse-switch
        0x77 -> :sswitch_119
        0xe7 -> :sswitch_86
        0xed -> :sswitch_118
        0xfa -> :sswitch_117
        0xfc -> :sswitch_10e
        0x103 -> :sswitch_a8
        0x131 -> :sswitch_116
        0x1a1 -> :sswitch_62
        0x1b0 -> :sswitch_60
        0x2c9 -> :sswitch_a
        0x2d8 -> :sswitch_a
        0x3b1 -> :sswitch_115
        0x3b5 -> :sswitch_114
        0x3b7 -> :sswitch_113
        0x3b9 -> :sswitch_112
        0x3bf -> :sswitch_111
        0x3c5 -> :sswitch_110
        0x3c9 -> :sswitch_10f
        0x1fb3 -> :sswitch_34
        0x1fc3 -> :sswitch_33
        0x1ff3 -> :sswitch_2f
    .end sparse-switch

    :pswitch_data_16
    .packed-switch 0x63
        :pswitch_93
        :pswitch_92
        :pswitch_91
    .end packed-switch

    :pswitch_data_17
    .packed-switch 0x67
        :pswitch_90
        :pswitch_8f
        :pswitch_94
    .end packed-switch

    :pswitch_data_18
    .packed-switch 0x72
        :pswitch_8e
        :pswitch_8d
        :pswitch_8c
        :pswitch_8b
    .end packed-switch

    :pswitch_data_19
    .packed-switch 0x43e
        :pswitch_8a
        :pswitch_89
        :pswitch_88
    .end packed-switch

    :pswitch_data_1a
    .packed-switch 0x61
        :pswitch_9b
        :pswitch_9a
        :pswitch_99
        :pswitch_98
        :pswitch_97
    .end packed-switch

    :pswitch_data_1b
    .packed-switch 0x67
        :pswitch_6a
        :pswitch_69
        :pswitch_96
        :pswitch_6b
    .end packed-switch

    :sswitch_data_11
    .sparse-switch
        0x73 -> :sswitch_d3
        0x75 -> :sswitch_121
        0x77 -> :sswitch_120
        0x79 -> :sswitch_11f
        0xe3 -> :sswitch_79
        0xf5 -> :sswitch_77
        0x131 -> :sswitch_122
        0x437 -> :sswitch_11e
        0x43e -> :sswitch_11d
        0x443 -> :sswitch_11c
        0x1ea3 -> :sswitch_f4
        0x1ebb -> :sswitch_f3
        0x1ebd -> :sswitch_78
        0x1ecf -> :sswitch_f2
    .end sparse-switch

    :sswitch_data_12
    .sparse-switch
        0x61 -> :sswitch_132
        0x63 -> :sswitch_8f
        0x65 -> :sswitch_131
        0x68 -> :sswitch_130
        0x69 -> :sswitch_8c
        0x6b -> :sswitch_11b
        0x6c -> :sswitch_11a
        0x6f -> :sswitch_12f
        0x72 -> :sswitch_5d
        0x73 -> :sswitch_96
        0x74 -> :sswitch_12e
        0x78 -> :sswitch_86
        0x430 -> :sswitch_12d
        0x433 -> :sswitch_12c
        0x435 -> :sswitch_12b
        0x437 -> :sswitch_12a
        0x43a -> :sswitch_129
        0x43b -> :sswitch_128
        0x43d -> :sswitch_127
        0x441 -> :sswitch_126
        0x445 -> :sswitch_125
        0x447 -> :sswitch_124
        0x44f -> :sswitch_123
    .end sparse-switch

    :pswitch_data_1c
    .packed-switch 0x61
        :pswitch_aa
        :pswitch_a9
        :pswitch_59
        :pswitch_a8
        :pswitch_a7
        :pswitch_56
        :pswitch_55
        :pswitch_82
        :pswitch_ab
    .end packed-switch

    :pswitch_data_1d
    .packed-switch 0x6b
        :pswitch_a6
        :pswitch_a5
        :pswitch_a4
        :pswitch_a3
        :pswitch_a2
        :pswitch_4e
    .end packed-switch

    :pswitch_data_1e
    .packed-switch 0x72
        :pswitch_a1
        :pswitch_a0
        :pswitch_9f
        :pswitch_4a
        :pswitch_49
        :pswitch_9e
        :pswitch_47
        :pswitch_9d
        :pswitch_9c
    .end packed-switch
.end method

.method public static s4Ime(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 15

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1487
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1488
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1

    .line 1489
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object p0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1b

    .line 1493
    invoke-static {p0, v3, v1}, Lkl/ime/oh/AP;->ca(Ljava/lang/CharSequence;II)C

    move-result v4

    .line 1494
    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v5

    if-eq v4, v5, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    add-int/lit8 v6, v3, 0x1

    .line 1496
    invoke-static {p0, v6, v1}, Lkl/ime/oh/AP;->ca(Ljava/lang/CharSequence;II)C

    move-result v7

    const/16 v8, 0x63

    const/16 v9, 0x61

    const/16 v10, 0x6b

    const/16 v11, 0x331

    const/16 v12, 0x27

    if-eq v7, v12, :cond_10

    const/16 v13, 0x2d

    const/16 v14, 0x74

    if-eq v7, v13, :cond_c

    const/16 v13, 0x2f

    if-eq v7, v13, :cond_8

    const/16 v13, 0x5f

    if-eq v7, v13, :cond_3

    const/16 v13, 0xb4

    if-eq v7, v13, :cond_10

    if-eq v7, v11, :cond_3

    goto/16 :goto_3

    :cond_3
    if-eq v5, v10, :cond_7

    const/16 v8, 0x6e

    if-eq v5, v8, :cond_6

    if-eq v5, v14, :cond_5

    const/16 v8, 0x77

    if-eq v5, v8, :cond_4

    const/16 v8, 0x78

    if-eq v5, v8, :cond_4

    goto/16 :goto_3

    :cond_4
    const/16 v7, 0x331

    goto/16 :goto_3

    :cond_5
    const/16 v5, 0x1e6f

    goto/16 :goto_2

    :cond_6
    const/16 v5, 0x1e49

    goto :goto_2

    :cond_7
    const/16 v5, 0x1e35

    goto :goto_2

    :cond_8
    if-eq v5, v9, :cond_b

    if-eq v5, v8, :cond_a

    if-eq v5, v14, :cond_9

    goto :goto_3

    :cond_9
    const/16 v5, 0x2c66

    goto :goto_2

    :cond_a
    const/16 v5, 0x23c

    goto :goto_2

    :cond_b
    const/16 v5, 0x2c65

    goto :goto_2

    :cond_c
    if-eq v5, v10, :cond_f

    const/16 v8, 0x6c

    if-eq v5, v8, :cond_e

    if-eq v5, v14, :cond_d

    goto :goto_3

    :cond_d
    const/16 v5, 0x167

    goto :goto_2

    :cond_e
    const/16 v5, 0x19a

    goto :goto_2

    :cond_f
    const/16 v5, 0x20ad

    goto :goto_2

    :cond_10
    if-eq v5, v12, :cond_17

    if-eq v5, v9, :cond_16

    if-eq v5, v8, :cond_15

    const/16 v8, 0x69

    if-eq v5, v8, :cond_14

    if-eq v5, v10, :cond_13

    const/16 v8, 0x73

    if-eq v5, v8, :cond_12

    const/16 v8, 0x75

    if-eq v5, v8, :cond_11

    const/16 v8, 0x131

    if-eq v5, v8, :cond_14

    goto :goto_3

    :cond_11
    const/16 v5, 0xfa

    goto :goto_2

    :cond_12
    const/16 v5, 0x15b

    goto :goto_2

    :cond_13
    const/16 v5, 0x1e31

    goto :goto_2

    :cond_14
    const/16 v5, 0xed

    goto :goto_2

    :cond_15
    const/16 v5, 0x107

    goto :goto_2

    :cond_16
    const/16 v5, 0xe1

    :goto_2
    const/4 v7, 0x0

    goto :goto_3

    :cond_17
    const/16 v7, 0x27

    :goto_3
    if-eqz v4, :cond_18

    .line 1589
    invoke-static {v5}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v5

    .line 1590
    :cond_18
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v7, :cond_1a

    if-eq v7, v11, :cond_19

    const/16 v4, 0x335

    if-eq v7, v4, :cond_19

    move v3, v6

    goto/16 :goto_0

    .line 1596
    :cond_19
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1a
    add-int/lit8 v3, v3, 0x2

    goto/16 :goto_0

    .line 1601
    :cond_1b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static sud(C)C
    .locals 1

    const/16 v0, 0x1e24

    if-eq p0, v0, :cond_3

    const/16 v0, 0x1e25

    if-eq p0, v0, :cond_2

    const/16 v0, 0x1e36

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1e37

    if-eq p0, v0, :cond_0

    return p0

    :cond_0
    const/16 p0, 0x6c

    return p0

    :cond_1
    const/16 p0, 0x4c

    return p0

    :cond_2
    const/16 p0, 0x68

    return p0

    :cond_3
    const/16 p0, 0x48

    return p0
.end method

.method private static sud(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 5

    .line 84
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 85
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne v1, p0, :cond_0

    return-object p0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 89
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 90
    invoke-static {v3}, Lkl/ime/oh/AP;->sud(C)C

    move-result v4

    .line 91
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eq v3, v4, :cond_1

    const/16 v3, 0x323

    .line 93
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public static yif(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 2

    if-nez p0, :cond_0

    return-object p0

    .line 214
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\ufb4c"

    const-string v1, "\u05d1\u05bf"

    .line 215
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\ufb4e"

    const-string v1, "\u05e4\u05bf"

    .line 216
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\ufb1f"

    const-string v1, "\u05f2\u05b7"

    .line 217
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static zw(C)C
    .locals 1

    const/16 v0, 0x1028

    if-eq p0, v0, :cond_2

    const/16 v0, 0x1033

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1034

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    return p0

    :pswitch_0
    const/16 p0, 0x106f

    return p0

    :pswitch_1
    const/16 p0, 0x106e

    return p0

    :pswitch_2
    const/16 p0, 0x1092

    return p0

    :pswitch_3
    const/16 p0, 0x1097

    return p0

    :pswitch_4
    const/16 p0, 0x1064

    return p0

    :pswitch_5
    const/16 p0, 0x1086

    return p0

    :pswitch_6
    const/16 p0, 0x103d

    return p0

    :pswitch_7
    const/16 p0, 0x103c

    return p0

    :pswitch_8
    const/16 p0, 0x103b

    return p0

    :pswitch_9
    const/16 p0, 0x103a

    return p0

    :pswitch_a
    const/16 p0, 0x1039

    return p0

    :pswitch_b
    const/16 p0, 0xb8

    return p0

    :cond_0
    const/16 p0, 0x108a

    return p0

    :cond_1
    const/16 p0, 0x108e

    return p0

    :cond_2
    const/16 p0, 0x1091

    return p0

    :pswitch_data_0
    .packed-switch 0x1039
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x105a
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static zw(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 156
    :cond_0
    invoke-static {}, Lkl/ime/oh/M;->gsb()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 157
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 160
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 161
    invoke-static {v3}, Lkl/ime/oh/AP;->zw(C)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 164
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
