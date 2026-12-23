.class public Lkl/ime/oh/TF;
.super Ljava/lang/Object;
.source "TF.java"


# static fields
.field static pn:I

.field static xfc:Landroid/content/Context;


# instance fields
.field asc:Z

.field sf:Z

.field tf1:Landroid/graphics/Typeface;

.field tf2:Landroid/graphics/Typeface;

.field tf3:Landroid/graphics/Typeface;

.field tf4:Landroid/graphics/Typeface;

.field tf5:Landroid/graphics/Typeface;

.field tf6:Landroid/graphics/Typeface;

.field tf7:Landroid/graphics/Typeface;

.field tf8:Landroid/graphics/Typeface;

.field tf9:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/TF;->asc:Z

    iput-boolean v0, p0, Lkl/ime/oh/TF;->sf:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lkl/ime/oh/TF;->asc:Z

    iput-boolean v0, p0, Lkl/ime/oh/TF;->sf:Z

    sput-object p1, Lkl/ime/oh/TF;->xfc:Landroid/content/Context;

    return-void
.end method

.method public static gf(Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 1

    :try_start_0
    sget-object v0, Lkl/ime/oh/TF;->xfc:Landroid/content/Context;

    .line 50
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 55
    :catchall_0
    sget-object p0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/I;->tf:Lkl/ime/oh/TF;

    .line 57
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object p0
.end method


# virtual methods
.method public xtf(C)Landroid/graphics/Typeface;
    .locals 3

    iget-boolean v0, p0, Lkl/ime/oh/TF;->sf:Z

    const-string v1, "1.ttf"

    if-nez v0, :cond_14

    iget-boolean v0, p0, Lkl/ime/oh/TF;->asc:Z

    if-eqz v0, :cond_0

    .line 81
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->me()I

    move-result v0

    sget v2, Lkl/ime/oh/TF;->pn:I

    if-ne v0, v2, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v0, 0xff

    if-ge p1, v0, :cond_1

    .line 88
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object p1

    .line 90
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x796d

    invoke-virtual {v0, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p1, p0, Lkl/ime/oh/TF;->tf4:Landroid/graphics/Typeface;

    if-nez p1, :cond_3

    .line 93
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean p1, p1, Lkl/ime/oh/I;->zw:Z

    if-eqz p1, :cond_2

    const-string v1, "Z.ttf"

    :cond_2
    invoke-static {v1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf4:Landroid/graphics/Typeface;

    :cond_3
    iget-object p1, p0, Lkl/ime/oh/TF;->tf4:Landroid/graphics/Typeface;

    return-object p1

    .line 95
    :cond_4
    invoke-static {p1}, Lkl/ime/oh/UR;->jv(C)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object p1, p0, Lkl/ime/oh/TF;->tf5:Landroid/graphics/Typeface;

    if-nez p1, :cond_5

    const-string p1, "fonts/jv.ttf"

    .line 98
    invoke-static {p1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf5:Landroid/graphics/Typeface;

    :cond_5
    iget-object p1, p0, Lkl/ime/oh/TF;->tf5:Landroid/graphics/Typeface;

    return-object p1

    .line 100
    :cond_6
    invoke-static {p1}, Lkl/ime/oh/UR;->ban(C)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object p1, p0, Lkl/ime/oh/TF;->tf6:Landroid/graphics/Typeface;

    if-nez p1, :cond_7

    const-string p1, "fonts/ban.ttf"

    .line 103
    invoke-static {p1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf6:Landroid/graphics/Typeface;

    :cond_7
    iget-object p1, p0, Lkl/ime/oh/TF;->tf6:Landroid/graphics/Typeface;

    return-object p1

    .line 105
    :cond_8
    invoke-static {p1}, Lkl/ime/oh/UR;->mn(C)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object p1, p0, Lkl/ime/oh/TF;->tf7:Landroid/graphics/Typeface;

    if-nez p1, :cond_9

    const-string p1, "fonts/mn.ttf"

    .line 108
    invoke-static {p1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf7:Landroid/graphics/Typeface;

    :cond_9
    iget-object p1, p0, Lkl/ime/oh/TF;->tf7:Landroid/graphics/Typeface;

    return-object p1

    .line 110
    :cond_a
    invoke-static {p1}, Lkl/ime/oh/UR;->syr(C)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object p1, p0, Lkl/ime/oh/TF;->tf8:Landroid/graphics/Typeface;

    if-nez p1, :cond_b

    const-string p1, "fonts/src.ttf"

    .line 113
    invoke-static {p1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf8:Landroid/graphics/Typeface;

    :cond_b
    iget-object p1, p0, Lkl/ime/oh/TF;->tf8:Landroid/graphics/Typeface;

    return-object p1

    .line 115
    :cond_c
    invoke-static {p1}, Lkl/ime/oh/UR;->lis(C)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object p1, p0, Lkl/ime/oh/TF;->tf9:Landroid/graphics/Typeface;

    if-nez p1, :cond_d

    const-string p1, "fonts/lis.ttf"

    .line 118
    invoke-static {p1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf9:Landroid/graphics/Typeface;

    :cond_d
    iget-object p1, p0, Lkl/ime/oh/TF;->tf9:Landroid/graphics/Typeface;

    return-object p1

    .line 128
    :cond_e
    invoke-static {p1}, Lkl/ime/oh/UR;->xf1(C)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p1, p0, Lkl/ime/oh/TF;->tf2:Landroid/graphics/Typeface;

    if-nez p1, :cond_f

    const-string p1, "fonts/in.ttf"

    .line 131
    invoke-static {p1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf2:Landroid/graphics/Typeface;

    :cond_f
    iget-object p1, p0, Lkl/ime/oh/TF;->tf2:Landroid/graphics/Typeface;

    return-object p1

    .line 134
    :cond_10
    invoke-static {p1}, Lkl/ime/oh/UR;->xf2(C)Z

    move-result p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lkl/ime/oh/TF;->tf1:Landroid/graphics/Typeface;

    if-nez p1, :cond_11

    const-string p1, "fonts/iwArTh.ttf"

    .line 137
    invoke-static {p1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf1:Landroid/graphics/Typeface;

    :cond_11
    iget-object p1, p0, Lkl/ime/oh/TF;->tf1:Landroid/graphics/Typeface;

    return-object p1

    :cond_12
    iget-object p1, p0, Lkl/ime/oh/TF;->tf3:Landroid/graphics/Typeface;

    if-nez p1, :cond_13

    const-string p1, "fonts/djv.ttf"

    .line 143
    invoke-static {p1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf3:Landroid/graphics/Typeface;

    :cond_13
    iget-object p1, p0, Lkl/ime/oh/TF;->tf3:Landroid/graphics/Typeface;

    return-object p1

    :cond_14
    :goto_0
    iget-object p1, p0, Lkl/ime/oh/TF;->tf4:Landroid/graphics/Typeface;

    if-nez p1, :cond_15

    .line 85
    invoke-static {v1}, Lkl/ime/oh/TF;->gf(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/TF;->tf4:Landroid/graphics/Typeface;

    :cond_15
    iget-object p1, p0, Lkl/ime/oh/TF;->tf4:Landroid/graphics/Typeface;

    return-object p1
.end method
