.class Lkl/ime/oh/L$JSON;
.super Ljava/lang/Object;
.source "L.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/L;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "JSON"
.end annotation


# static fields
.field static final ALT:B = 0x2t

.field static final ALTS:B = 0x8t

.field static final AUTOS:B = 0xct

.field static final EDIT:B = 0x4t

.field static final EDITS:B = 0xat

.field static final EMJ:B = 0xet

.field static final FN:B = 0x5t

.field static final FNS:B = 0xbt

.field private static final HK:Ljava/lang/String; = "hardKeyboard"

.field static final LL:B = 0xdt

.field static final MSC:B = 0xft

.field static final N:B = 0x0t

.field static final NUM:B = 0x3t

.field static final NUMS:B = 0x9t

.field private static final O:Ljava/lang/String; = "option"

.field private static final OS:Ljava/lang/String; = "onScreen"

.field private static final P:Ljava/lang/String; = "prediction"

.field private static final P1:Ljava/lang/String; = "swipe"

.field private static final P2:Ljava/lang/String; = "type"

.field static final SB:B = 0x10t

.field static final SHF:B = 0x6t

.field static final SYM:B = 0x1t

.field static final SYMS:B = 0x7t

.field private static final TB:Ljava/lang/String; = "topBar"

.field private static final TT:Ljava/lang/String; = "title"


# instance fields
.field private final BR1:Ljava/lang/String;

.field private final BR2:Ljava/lang/String;

.field private final BR3:Ljava/lang/String;

.field private final DAB:Ljava/lang/String;

.field private final DALT:[Ljava/lang/String;

.field private final DALTzh:[Ljava/lang/String;

.field private final DSYM:[Ljava/lang/String;

.field private final LOI:[Ljava/lang/String;

.field private final LOIS:[Ljava/lang/String;

.field private final SSB:Ljava/lang/String;

.field final cvt:[B

.field final synthetic this$0:Lkl/ime/oh/L;


# direct methods
.method private constructor <init>(Lkl/ime/oh/L;)V
    .locals 6

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7056
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0xd

    new-array p1, p1, [B

    fill-array-data p1, :array_0

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->cvt:[B

    const-string v0, "main"

    const-string v1, "sym"

    const-string v2, "altGr"

    const-string v3, "num"

    const-string v4, "edit"

    const-string v5, "fn"

    .line 7112
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->LOI:[Ljava/lang/String;

    const-string v0, "shifted"

    const-string v1, "symShifted"

    const-string v2, "altGrShifted"

    const-string v3, "numShifted"

    const-string v4, "editShifted"

    const-string v5, "fnShifted"

    .line 7115
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->LOIS:[Ljava/lang/String;

    const-string p1, "[TOOL][ALTGR:,][Space][][][SYM:.][Enter]"

    .line 7120
    invoke-static {p1}, Lkl/ime/oh/L;->f8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->BR1:Ljava/lang/String;

    const-string p1, "[TOOL][SHIFT][ALTGR:,][Space][][SYM:.][DEL][Enter]"

    .line 7126
    invoke-static {p1}, Lkl/ime/oh/L;->f8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->BR2:Ljava/lang/String;

    const-string p1, "[TOOL][ALTGR:,][Space][][][][][SYM:.][Enter]"

    .line 7130
    invoke-static {p1}, Lkl/ime/oh/L;->f8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->BR3:Ljava/lang/String;

    const-string p1, "[Lock][123][Space][].[Enter]"

    .line 7141
    invoke-static {p1}, Lkl/ime/oh/L;->f8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->SSB:Ljava/lang/String;

    const-string v0, "[SHIFT]\u2026<>!;:?\u2039\u203a\u00b1.,"

    .line 7146
    invoke-static {v0}, Lkl/ime/oh/L;->f8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u00a3\u00a5\u20ac$\u20b9^&*()\u2116\u221a\u00f7"

    const-string v2, "~`{}%_-=|+\u00a7\u2237\u2021"

    const-string v3, "@[]#/\\\'\"\u00ab\u00bb\u2014\u2010\u2013"

    filled-new-array {v1, v2, v3, v0, p1}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->DSYM:[Ljava/lang/String;

    const-string p1, "[Lock],[Space][][123][Enter]"

    .line 7147
    invoke-static {p1}, Lkl/ime/oh/L;->f8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->DAB:Ljava/lang/String;

    const-string v0, "[SHIFT]\u0292\u03a9\u2248\u00e7\u00fe\u222b\u014b\u00b5\u2264\u2265\u00b0"

    .line 7149
    invoke-static {v0}, Lkl/ime/oh/L;->f8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u02c9\u02cb\u02c7\u00b4\u00a8\u02d9\u02da\u00b8\ufe50\u02db\u02d8\u02dc\u02c6"

    const-string v2, "\u2015\u2211\u00e9\u0259\u00ae\u2020\u03a9\u0153\u00f8\u03c0\u2022\u00b7\u00a1"

    const-string v3, "\u00e6\u00df\u2202\u00f0\u0192\u00a9\u00aa\u00ba\u2206\u2260\u2125\u221e\u00bf"

    filled-new-array {v1, v2, v3, v0, p1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/L$JSON;->DALT:[Ljava/lang/String;

    const-string v0, "\uff0a\uff03\uff20\uff0b\uff0d\uff1d\u303d\ufe4f\u2025\u30fb\uff3f"

    .line 7151
    invoke-static {v0}, Lkl/ime/oh/L;->f8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\uff11\uff12\uff13\uff14\uff15\uff16\uff17\uff18\uff19\uff10"

    const-string v3, "\u300e\u300f\u300c\u300d\u3010\u3011\u300a\u300b\u3001\u00b7\uff61\u301c"

    filled-new-array {v1, v2, v3, v0, p1}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/L$JSON;->DALTzh:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x6t
        0x1t
        0x2t
        0x8t
        0x7t
        0x3t
        0x9t
        0x4t
        0x5t
        0xbt
        0xet
        0xdt
    .end array-data
.end method

.method synthetic constructor <init>(Lkl/ime/oh/L;Lkl/ime/oh/L$1;)V
    .locals 0

    .line 7056
    invoke-direct {p0, p1}, Lkl/ime/oh/L$JSON;-><init>(Lkl/ime/oh/L;)V

    return-void
.end method

.method static synthetic access$100(Lkl/ime/oh/L$JSON;Ljava/lang/String;Z)Z
    .locals 0

    .line 7056
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/L$JSON;->p1(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Lkl/ime/oh/L$JSON;Ljava/lang/String;Z)Z
    .locals 0

    .line 7056
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/L$JSON;->p(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lkl/ime/oh/L$JSON;)V
    .locals 0

    .line 7056
    invoke-direct {p0}, Lkl/ime/oh/L$JSON;->xl()V

    return-void
.end method

.method private cbp(IIIC)B
    .locals 3

    const/4 v0, 0x7

    if-ge p4, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p1, :cond_5

    const/4 v2, 0x3

    if-eq p1, v2, :cond_3

    const/4 v2, 0x6

    if-eq p1, v2, :cond_5

    const/16 v2, 0x9

    if-eq p1, v2, :cond_3

    const/16 v2, 0xc

    if-eq p1, v2, :cond_5

    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7649
    iget-boolean p1, p1, Lkl/ime/oh/L;->ncb:Z

    if-eqz p1, :cond_2

    .line 7650
    invoke-static {p4}, Ljava/lang/Character;->isDigit(C)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0, p4}, Lkl/ime/oh/L$JSON;->ia(C)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    return v0

    :cond_2
    return v1

    .line 7642
    :cond_3
    invoke-static {p4}, Ljava/lang/Character;->isDigit(C)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    invoke-static {p1}, Lkl/ime/oh/L;->access$13200(Lkl/ime/oh/L;)B

    move-result p1

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    invoke-static {p1}, Lkl/ime/oh/L;->access$13300(Lkl/ime/oh/L;)B

    move-result p1

    :goto_0
    return p1

    :cond_5
    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7629
    iget-boolean p1, p1, Lkl/ime/oh/L;->ncb:Z

    if-eqz p1, :cond_7

    .line 7631
    invoke-direct {p0, p4}, Lkl/ime/oh/L$JSON;->ia(C)Z

    move-result p1

    if-eqz p1, :cond_6

    return v1

    :cond_6
    return v0

    :cond_7
    sub-int/2addr p3, p2

    const/4 p1, 0x4

    if-le p3, p1, :cond_9

    .line 7635
    invoke-static {p4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-static {p1}, Lkl/ime/oh/UR;->abc(C)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    invoke-static {p1}, Lkl/ime/oh/L;->access$13200(Lkl/ime/oh/L;)B

    move-result p1

    goto :goto_1

    :cond_8
    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    invoke-static {p1}, Lkl/ime/oh/L;->access$13300(Lkl/ime/oh/L;)B

    move-result p1

    :goto_1
    return p1

    :cond_9
    const p1, 0xe300

    if-gt p4, p1, :cond_b

    const/16 p1, 0x20

    if-ne p4, p1, :cond_a

    goto :goto_2

    :cond_a
    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7637
    invoke-static {p1}, Lkl/ime/oh/L;->access$13200(Lkl/ime/oh/L;)B

    move-result p1

    goto :goto_3

    :cond_b
    :goto_2
    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    invoke-static {p1}, Lkl/ime/oh/L;->access$13300(Lkl/ime/oh/L;)B

    move-result p1

    :goto_3
    return p1
.end method

.method private cp(II[CZ)V
    .locals 8

    .line 7937
    array-length v0, p3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p4, :cond_0

    add-int/lit8 p4, v0, 0x2

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move p4, v0

    const/4 v3, 0x0

    :goto_0
    iget-object v4, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7945
    iget-object v4, v4, Lkl/ime/oh/L;->r1:[[[C

    aget-object v4, v4, p1

    new-array v5, p4, [C

    aput-object v5, v4, p2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_1

    iget-object v5, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7948
    iget-object v5, v5, Lkl/ime/oh/L;->r1:[[[C

    aget-object v5, v5, p1

    aget-object v5, v5, p2

    add-int v6, v4, v3

    aget-char v7, p3, v4

    aput-char v7, v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    if-ne v3, v1, :cond_2

    iget-object p3, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7952
    iget-object p3, p3, Lkl/ime/oh/L;->r1:[[[C

    aget-object p3, p3, p1

    aget-object p3, p3, p2

    const v0, 0xf81e

    aput-char v0, p3, v2

    iget-object p3, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7953
    iget-object p3, p3, Lkl/ime/oh/L;->r1:[[[C

    aget-object p1, p3, p1

    aget-object p1, p1, p2

    sub-int/2addr p4, v1

    const p2, 0xf825

    aput-char p2, p1, p4

    :cond_2
    return-void
.end method

.method private cp(Ljava/lang/String;II)V
    .locals 8

    .line 7521
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 7522
    new-array v1, v0, [B

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 7526
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const v6, 0xf854

    const v7, 0xf84e

    .line 7527
    invoke-static {v5, v7, v6}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v6

    if-eqz v6, :cond_0

    sub-int/2addr v5, v7

    int-to-byte v3, v5

    goto :goto_2

    :cond_0
    if-nez v3, :cond_1

    iget-object v6, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7531
    iget-object v6, v6, Lkl/ime/oh/L;->r1:[[[C

    aget-object v6, v6, p3

    array-length v6, v6

    invoke-direct {p0, p3, p2, v6, v5}, Lkl/ime/oh/L$JSON;->gc(IIIC)B

    move-result v5

    goto :goto_1

    :cond_1
    move v5, v3

    :goto_1
    if-nez v5, :cond_2

    add-int/lit8 v5, v4, -0x1

    .line 7535
    aget-byte v5, v1, v5

    :cond_2
    aput-byte v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7538
    iget-object v0, v0, Lkl/ime/oh/L;->rxCO:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7540
    iget-object v0, v0, Lkl/ime/oh/L;->r1:[[[C

    aget-object v0, v0, p3

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    aput-object p1, v0, p2

    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7541
    iget-object p1, p1, Lkl/ime/oh/L;->co:[[[B

    aget-object p1, p1, p3

    aput-object v1, p1, p2

    return-void
.end method

.method private cp([C[CI)V
    .locals 2

    const/4 v0, 0x0

    .line 7837
    array-length v1, p2

    invoke-static {p2, v0, p1, p3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private df(I[[Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    .line 7452
    new-instance p2, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Missing layout: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 7449
    :pswitch_0
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->p:[Ljava/lang/String;

    aput-object v0, p2, p1

    goto :goto_1

    .line 7443
    :pswitch_1
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->bk:[Ljava/lang/String;

    aput-object v0, p2, p1

    goto :goto_1

    .line 7440
    :pswitch_2
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->DEMJ:[Ljava/lang/String;

    aput-object v0, p2, p1

    goto :goto_1

    .line 7437
    :pswitch_3
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->DLANG:[Ljava/lang/String;

    aput-object v0, p2, p1

    goto :goto_1

    .line 7434
    :cond_0
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->DFN:[Ljava/lang/String;

    aput-object v0, p2, p1

    goto :goto_1

    .line 7446
    :cond_1
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->DEDIT:[Ljava/lang/String;

    aput-object v0, p2, p1

    goto :goto_1

    .line 7431
    :cond_2
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->DNUM:[Ljava/lang/String;

    aput-object v0, p2, p1

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7428
    iget v0, v0, Lkl/ime/oh/L;->zt:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->DALTzh:[Ljava/lang/String;

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->DALT:[Ljava/lang/String;

    :goto_0
    aput-object v0, p2, p1

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->DSYM:[Ljava/lang/String;

    .line 7425
    aput-object v0, p2, p1

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private g(Lorg/json/JSONObject;Ljava/lang/String;)B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 7406
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method private g(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 7415
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_0
    return-object p3
.end method

.method private g(Lorg/json/JSONObject;Ljava/lang/String;Z)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 7396
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p3

    :cond_0
    return p3
.end method

.method private gc(IIIC)B
    .locals 3

    shr-int/lit8 v0, p4, 0x8

    const/16 v1, 0xe9

    const/4 v2, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    .line 7611
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lkl/ime/oh/L$JSON;->cbp(IIIC)B

    move-result p1

    return p1

    :pswitch_0
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7573
    invoke-virtual {v0, p4}, Lkl/ime/oh/L;->g4d(C)[C

    move-result-object p4

    .line 7576
    aget-char v0, p4, v2

    invoke-direct {p0, v0}, Lkl/ime/oh/L$JSON;->ild(C)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    invoke-static {p1}, Lkl/ime/oh/L;->access$13200(Lkl/ime/oh/L;)B

    move-result p1

    goto :goto_0

    :cond_0
    aget-char p4, p4, v2

    invoke-direct {p0, p1, p2, p3, p4}, Lkl/ime/oh/L$JSON;->gc(IIIC)B

    move-result p1

    :goto_0
    return p1

    :pswitch_1
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7563
    invoke-virtual {v0, p4}, Lkl/ime/oh/L;->gmc(C)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    const/4 v0, 0x4

    if-ge p4, v0, :cond_2

    const/16 p4, 0x61

    .line 7565
    invoke-direct {p0, p1, p2, p3, p4}, Lkl/ime/oh/L$JSON;->cbp(IIIC)B

    move-result p1

    return p1

    :pswitch_2
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7582
    invoke-virtual {v0, p4}, Lkl/ime/oh/L;->g32(C)[C

    move-result-object p4

    .line 7584
    invoke-direct {p0, p4}, Lkl/ime/oh/L$JSON;->hl([C)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    invoke-static {p1}, Lkl/ime/oh/L;->access$13200(Lkl/ime/oh/L;)B

    move-result p1

    goto :goto_1

    :cond_1
    aget-char p4, p4, v1

    invoke-direct {p0, p1, p2, p3, p4}, Lkl/ime/oh/L$JSON;->gc(IIIC)B

    move-result p1

    :goto_1
    return p1

    :pswitch_3
    const/4 v2, 0x3

    goto :goto_3

    :cond_2
    :pswitch_4
    const/4 v2, 0x2

    goto :goto_3

    :pswitch_5
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7578
    invoke-virtual {v0, p4}, Lkl/ime/oh/L;->gxk(C)[C

    move-result-object p4

    .line 7579
    aget-char v0, p4, v2

    invoke-direct {p0, v0}, Lkl/ime/oh/L$JSON;->ild(C)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    invoke-static {p1}, Lkl/ime/oh/L;->access$13200(Lkl/ime/oh/L;)B

    move-result p1

    goto :goto_2

    :cond_3
    aget-char p4, p4, v2

    invoke-direct {p0, p1, p2, p3, p4}, Lkl/ime/oh/L$JSON;->gc(IIIC)B

    move-result p1

    :goto_2
    return p1

    :pswitch_6
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7598
    invoke-virtual {v0, p4}, Lkl/ime/oh/L;->g(C)Ljava/lang/String;

    move-result-object p4

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Ljava/lang/String;->charAt(I)C

    move-result p4

    .line 7602
    invoke-direct {p0, p1, p2, p3, p4}, Lkl/ime/oh/L$JSON;->gc(IIIC)B

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 7615
    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    goto :goto_4

    :cond_4
    :goto_3
    :pswitch_7
    move v1, v2

    :goto_4
    return v1

    :pswitch_data_0
    .packed-switch 0xe4
        :pswitch_6
        :pswitch_7
        :pswitch_5
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xef
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_2
        :pswitch_1
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_4
        :pswitch_4
        :pswitch_0
    .end packed-switch
.end method

.method private hl([C)Z
    .locals 4

    .line 7686
    array-length v0, p1

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 7689
    aget-char v3, p1, v2

    invoke-direct {p0, v3}, Lkl/ime/oh/L$JSON;->ild(C)Z

    move-result v3

    if-eqz v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private ia(C)Z
    .locals 1

    const/16 v0, 0xaf

    if-eq p1, v0, :cond_0

    const/16 v0, 0x2c6

    if-eq p1, v0, :cond_0

    const/16 v0, 0x2c7

    if-eq p1, v0, :cond_0

    const/16 v0, 0x2d9

    if-eq p1, v0, :cond_0

    const/16 v0, 0x2da

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    .line 7678
    invoke-static {p1}, Ljava/lang/Character;->isLetter(C)Z

    move-result p1

    return p1

    :cond_0
    :pswitch_0
    const/4 p1, 0x0

    return p1

    :pswitch_data_0
    .packed-switch 0x2c9
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private ild(C)Z
    .locals 1

    .line 7705
    invoke-direct {p0, p1}, Lkl/ime/oh/L$JSON;->ia(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Ljava/lang/Character;->isDigit(C)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private p(ILorg/json/JSONObject;Ljava/lang/String;[[Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 7751
    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 7752
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p3

    .line 7754
    new-array v0, p3, [Ljava/lang/String;

    aput-object v0, p4, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    .line 7759
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 7762
    aget-object v2, p4, p1

    aput-object v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private p(Ljava/lang/String;Z)Z
    .locals 1

    const-string v0, "{"

    .line 7170
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 7172
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 7174
    :cond_0
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/L$JSON;->p1(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private p1(Ljava/lang/String;Z)Z
    .locals 0

    .line 7185
    invoke-direct {p0, p1, p2}, Lkl/ime/oh/L$JSON;->p2(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private p2(Ljava/lang/String;Z)Z
    .locals 6

    const-string v0, "topBar"

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7197
    invoke-static {v1, p1}, Lkl/ime/oh/L;->access$11300(Lkl/ime/oh/L;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const/4 v2, 0x0

    .line 7198
    iput-object v2, v1, Lkl/ime/oh/L;->r1:[[[C

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7199
    iput-object v2, v1, Lkl/ime/oh/L;->co:[[[B

    const/4 v1, 0x0

    if-nez p2, :cond_0

    .line 7202
    invoke-static {p1}, Lkl/ime/oh/L;->access$11400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 7203
    invoke-static {p1, v1}, Lkl/ime/oh/L;->f8(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 7206
    :cond_0
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_2

    .line 7208
    invoke-direct {p0, v2, p1}, Lkl/ime/oh/L$JSON;->pTT(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 7209
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-string p2, "Missing: title"

    invoke-static {p1, p2}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return v1

    .line 7213
    :cond_1
    invoke-static {p1}, Lkl/ime/oh/L;->access$11400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 7214
    invoke-static {p1, v1}, Lkl/ime/oh/L;->f8(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 7215
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    const/4 p1, 0x1

    .line 7218
    :try_start_1
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 7219
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 7220
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    .line 7221
    new-array v3, v0, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_3

    .line 7223
    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 7225
    :cond_3
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p2, v3}, Lkl/ime/oh/C;->l([Ljava/lang/String;)V

    .line 7228
    :cond_4
    invoke-direct {p0, v2}, Lkl/ime/oh/L$JSON;->pHK(Lorg/json/JSONObject;)V

    .line 7229
    invoke-direct {p0, v2}, Lkl/ime/oh/L$JSON;->pOS(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 7232
    :try_start_2
    invoke-virtual {p2}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lkl/ime/oh/M;->msg(Ljava/lang/String;)V

    iget-object p2, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7236
    invoke-virtual {p2, p1}, Lkl/ime/oh/L;->snl(I)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    return p1

    :catchall_0
    move-exception p1

    .line 7252
    throw p1

    :catch_1
    move-exception p1

    .line 7242
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 7244
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->msg(Ljava/lang/String;)V

    return v1
.end method

.method private pHK(Lorg/json/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "hardKeyboard"

    .line 7735
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 7736
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    :cond_0
    return-void
.end method

.method private pOS(Lorg/json/JSONObject;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "onScreen"

    .line 7285
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 7287
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "prediction"

    .line 7289
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    .line 7290
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 7291
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v4, v4, Lkl/ime/oh/K;->sm:Z

    const-string v5, "swipe"

    invoke-direct {p0, v0, v5, v4}, Lkl/ime/oh/L$JSON;->g(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v1, Lkl/ime/oh/K;->sm:Z

    .line 7292
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v4, v4, Lkl/ime/oh/I;->p:Z

    const-string v5, "type"

    invoke-direct {p0, v0, v5, v4}, Lkl/ime/oh/L$JSON;->g(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v1, Lkl/ime/oh/I;->p:Z

    .line 7293
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    const-string v4, "T9"

    invoke-direct {p0, v0, v4}, Lkl/ime/oh/L$JSON;->g(Lorg/json/JSONObject;Ljava/lang/String;)B

    move-result v4

    iput-byte v4, v1, Lkl/ime/oh/W;->t9:B

    const-string v1, "NRG"

    .line 7294
    invoke-direct {p0, v0, v1, v3}, Lkl/ime/oh/L$JSON;->g(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lkl/ime/oh/Ko;->nrg:Z

    .line 7297
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    const-string v4, "MT"

    invoke-direct {p0, v0, v4}, Lkl/ime/oh/L$JSON;->g(Lorg/json/JSONObject;Ljava/lang/String;)B

    move-result v4

    iput-byte v4, v1, Lkl/ime/oh/K$MT;->b:B

    const-string v1, "symbol"

    const/4 v4, 0x0

    .line 7299
    invoke-direct {p0, v0, v1, v4}, Lkl/ime/oh/L$JSON;->g(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 7302
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x61

    if-eq v0, v1, :cond_2

    const/16 v1, 0x62

    if-eq v0, v1, :cond_1

    const/16 v1, 0x6e

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 7312
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean v3, v0, Lkl/ime/oh/K;->sh:Z

    goto :goto_0

    .line 7308
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean v2, v0, Lkl/ime/oh/K;->sh:Z

    .line 7309
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean v3, v0, Lkl/ime/oh/K;->sal1:Z

    goto :goto_0

    .line 7305
    :cond_2
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean v2, v1, Lkl/ime/oh/K;->sh:Z

    iput-boolean v2, v0, Lkl/ime/oh/K;->sal1:Z

    :cond_3
    :goto_0
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->LOI:[Ljava/lang/String;

    .line 7333
    array-length v0, v0

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->LOIS:[Ljava/lang/String;

    array-length v1, v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x5

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7334
    new-array v4, v0, [[[C

    iput-object v4, v1, Lkl/ime/oh/L;->r1:[[[C

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7335
    new-array v4, v0, [[[B

    iput-object v4, v1, Lkl/ime/oh/L;->co:[[[B

    .line 7336
    new-array v1, v0, [[Ljava/lang/String;

    const/4 v4, 0x0

    :goto_1
    iget-object v5, p0, Lkl/ime/oh/L$JSON;->LOI:[Ljava/lang/String;

    .line 7338
    array-length v6, v5

    if-ge v4, v6, :cond_7

    .line 7339
    aget-object v5, v5, v4

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, p0, Lkl/ime/oh/L$JSON;->LOI:[Ljava/lang/String;

    .line 7340
    aget-object v5, v5, v4

    invoke-direct {p0, v4, p1, v5, v1}, Lkl/ime/oh/L$JSON;->p(ILorg/json/JSONObject;Ljava/lang/String;[[Ljava/lang/String;)V

    goto :goto_2

    .line 7342
    :cond_4
    invoke-direct {p0, v4, v1}, Lkl/ime/oh/L$JSON;->df(I[[Ljava/lang/String;)V

    :goto_2
    iget-object v5, p0, Lkl/ime/oh/L$JSON;->LOIS:[Ljava/lang/String;

    .line 7343
    aget-object v5, v5, v4

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    iget-object v5, p0, Lkl/ime/oh/L$JSON;->LOI:[Ljava/lang/String;

    .line 7344
    array-length v5, v5

    add-int/2addr v5, v4

    iget-object v6, p0, Lkl/ime/oh/L$JSON;->LOIS:[Ljava/lang/String;

    aget-object v6, v6, v4

    invoke-direct {p0, v5, p1, v6, v1}, Lkl/ime/oh/L$JSON;->p(ILorg/json/JSONObject;Ljava/lang/String;[[Ljava/lang/String;)V

    goto :goto_4

    :cond_5
    iget-object v5, p0, Lkl/ime/oh/L$JSON;->LOI:[Ljava/lang/String;

    .line 7346
    array-length v5, v5

    add-int/2addr v5, v4

    if-nez v4, :cond_6

    const/4 v6, 0x1

    goto :goto_3

    :cond_6
    const/4 v6, 0x0

    :goto_3
    invoke-direct {p0, v1, v5, v4, v6}, Lkl/ime/oh/L$JSON;->tu([[Ljava/lang/String;IIZ)V

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_7
    const/16 v5, 0xd

    .line 7350
    invoke-direct {p0, v5, v1}, Lkl/ime/oh/L$JSON;->df(I[[Ljava/lang/String;)V

    const/16 v5, 0xe

    .line 7352
    invoke-direct {p0, v5, v1}, Lkl/ime/oh/L$JSON;->df(I[[Ljava/lang/String;)V

    const/16 v5, 0xf

    .line 7354
    invoke-direct {p0, v5, v1}, Lkl/ime/oh/L$JSON;->df(I[[Ljava/lang/String;)V

    const/16 v5, 0x10

    .line 7356
    invoke-direct {p0, v5, v1}, Lkl/ime/oh/L$JSON;->df(I[[Ljava/lang/String;)V

    shl-int/2addr v4, v2

    const-string v5, "shiftedAuto"

    .line 7360
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 7361
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 7362
    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_9

    .line 7364
    check-cast v6, Ljava/lang/String;

    .line 7365
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 7366
    invoke-direct {p0, v4, p1, v6, v1}, Lkl/ime/oh/L$JSON;->p(ILorg/json/JSONObject;Ljava/lang/String;[[Ljava/lang/String;)V

    goto :goto_5

    .line 7368
    :cond_8
    invoke-direct {p0, v1, v4, v3, v2}, Lkl/ime/oh/L$JSON;->tu([[Ljava/lang/String;IIZ)V

    goto :goto_5

    .line 7371
    :cond_9
    invoke-direct {p0, v4, p1, v5, v1}, Lkl/ime/oh/L$JSON;->p(ILorg/json/JSONObject;Ljava/lang/String;[[Ljava/lang/String;)V

    goto :goto_5

    .line 7373
    :cond_a
    invoke-direct {p0, v1, v4, v3, v3}, Lkl/ime/oh/L$JSON;->tu([[Ljava/lang/String;IIZ)V

    .line 7379
    :goto_5
    aget-object p1, v1, v3

    array-length v4, p1

    sub-int/2addr v4, v2

    .line 7380
    aget-object v2, p1, v4

    iget-object v5, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    iget-char v5, v5, Lkl/ime/oh/L;->altch:C

    const/16 v6, 0x2c

    invoke-virtual {v2, v6, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v4

    .line 7381
    aget-object p1, v1, v3

    aget-object v2, p1, v4

    iget-object v5, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    iget-char v5, v5, Lkl/ime/oh/L;->symch:C

    const/16 v6, 0x2e

    invoke-virtual {v2, v6, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v4

    :goto_6
    if-ge v3, v0, :cond_b

    .line 7384
    aget-object p1, v1, v3

    invoke-direct {p0, p1, v3}, Lkl/ime/oh/L$JSON;->r1([Ljava/lang/String;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_b
    return-void

    .line 7286
    :cond_c
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Missing: onScreen"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private pTT(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "title"

    .line 7264
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 7265
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 7266
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 7267
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7268
    invoke-static {v0, p1}, Lkl/ime/oh/L;->access$1700(Lkl/ime/oh/L;Ljava/lang/String;)I

    move-result v0

    .line 7269
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v2, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    invoke-static {v2, p1}, Lkl/ime/oh/L;->access$1600(Lkl/ime/oh/L;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p2}, Lkl/ime/oh/S;->s(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    add-int/lit8 v0, v0, 0x64

    .line 7274
    invoke-virtual {p1, v0}, Lkl/ime/oh/L;->snl(I)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private r1([Ljava/lang/String;I)V
    .locals 10

    if-nez p1, :cond_0

    return-void

    .line 7465
    :cond_0
    array-length v7, p1

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7466
    iget-object v0, v0, Lkl/ime/oh/L;->r1:[[[C

    new-array v1, v7, [[C

    aput-object v1, v0, p2

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7467
    iget-object v0, v0, Lkl/ime/oh/L;->co:[[[B

    new-array v1, v7, [[B

    aput-object v1, v0, p2

    const/4 v0, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_1

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7471
    aget-object v1, p1, v8

    const v2, 0xf100

    const-string v3, "[LANG:"

    invoke-static {v0}, Lkl/ime/oh/L;->access$11500(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    add-int/lit8 v9, v8, 0x1

    move-object v5, p1

    move v6, v9

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11600(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xf000

    const-string v3, "[LAYOUT:"

    .line 7472
    invoke-static {v0}, Lkl/ime/oh/L;->access$11700(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11600(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xe900

    const-string v3, "[EMJ:"

    .line 7473
    invoke-static {v0}, Lkl/ime/oh/L;->access$11800(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11600(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xef00

    const-string v3, "[APP:"

    .line 7474
    iget-object v4, v0, Lkl/ime/oh/L;->alsc:Ljava/util/ArrayList;

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xe300

    const-string v3, "[TR:"

    .line 7475
    invoke-static {v0}, Lkl/ime/oh/L;->access$12000(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xf400

    const-string v3, "[MC:"

    .line 7477
    iget-object v4, v0, Lkl/ime/oh/L;->almc:Ljava/util/ArrayList;

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xf600

    const-string v3, "[SYM:"

    .line 7479
    invoke-static {v0}, Lkl/ime/oh/L;->access$12100(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xf500

    const-string v3, "[ALTGR:"

    .line 7481
    invoke-static {v0}, Lkl/ime/oh/L;->access$12200(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xf700

    const-string v3, "[123:"

    .line 7482
    invoke-static {v0}, Lkl/ime/oh/L;->access$12300(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xe400

    const-string v3, "[FN:"

    .line 7483
    invoke-static {v0}, Lkl/ime/oh/L;->access$12400(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xe700

    const-string v3, "[EDIT:"

    .line 7484
    invoke-static {v0}, Lkl/ime/oh/L;->access$12500(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v8

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7487
    invoke-static {v1, v0}, Lkl/ime/oh/L;->access$12600(Lkl/ime/oh/L;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xfa00

    const-string v3, "[4D:"

    .line 7488
    invoke-static {v0}, Lkl/ime/oh/L;->access$12700(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11600(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xe600

    const-string v3, "[XK:"

    .line 7489
    invoke-static {v0}, Lkl/ime/oh/L;->access$12800(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11600(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xe500

    const-string v3, "[MT:"

    .line 7490
    invoke-static {v0}, Lkl/ime/oh/L;->access$12900(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11600(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xf300

    const-string v3, "[3+2:"

    .line 7491
    invoke-static {v0}, Lkl/ime/oh/L;->access$13000(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11600(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v8

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v2, 0xf200

    const-string v3, "[1+4:"

    .line 7492
    invoke-static {v0}, Lkl/ime/oh/L;->access$13100(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static/range {v0 .. v6}, Lkl/ime/oh/L;->access$11600(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v8

    const-string v1, "[Sep:]"

    const-string v2, ""

    .line 7497
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v8

    const v1, 0xf859

    const/16 v2, 0x3a

    .line 7499
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v8

    const v1, 0xf83b

    const/16 v2, 0x5b

    .line 7500
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v8

    const v1, 0xf83c

    const/16 v2, 0x5d

    .line 7501
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v8

    .line 7509
    invoke-direct {p0, v0, v8, p2}, Lkl/ime/oh/L$JSON;->cp(Ljava/lang/String;II)V

    move v8, v9

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method private tl([C)V
    .locals 3

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 8026
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 8027
    aget-char v1, p1, v0

    const v2, 0xf82f

    if-ne v1, v2, :cond_0

    const v1, 0xf82b

    .line 8028
    aput-char v1, p1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private tl([[C)V
    .locals 2

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 8013
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 8014
    aget-object v1, p1, v0

    invoke-direct {p0, v1}, Lkl/ime/oh/L$JSON;->tl([C)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private tu([[Ljava/lang/String;IIZ)V
    .locals 5

    .line 7717
    aget-object v0, p1, p3

    array-length v0, v0

    .line 7718
    new-array v1, v0, [Ljava/lang/String;

    aput-object v1, p1, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7720
    aget-object v3, p1, p3

    aget-object v3, v3, v1

    invoke-static {v2, v3}, Lkl/ime/oh/L;->access$13400(Lkl/ime/oh/L;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz p4, :cond_0

    const v3, 0xf82f

    const v4, 0xf82b

    .line 7726
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    .line 7727
    :cond_0
    aget-object v3, p1, p2

    aput-object v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private xl()V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7793
    iget-object v0, v0, Lkl/ime/oh/L;->rx:[[[C

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    sget-object v3, Lkl/ime/oh/L;->es:[C

    if-ne v0, v3, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7796
    iget-object v0, v0, Lkl/ime/oh/L;->r1:[[[C

    aget-object v0, v0, v1

    iget-object v3, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    iget-object v3, v3, Lkl/ime/oh/L;->rx:[[[C

    aget-object v1, v3, v1

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/L$JSON;->xl([[C[[C)V

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7797
    iget-object v0, v0, Lkl/ime/oh/L;->r1:[[[C

    const/4 v1, 0x6

    aget-object v0, v0, v1

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    iget-object v1, v1, Lkl/ime/oh/L;->rx:[[[C

    aget-object v1, v1, v2

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/L$JSON;->xl([[C[[C)V

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7798
    iget-object v0, v0, Lkl/ime/oh/L;->r1:[[[C

    const/16 v1, 0xc

    aget-object v0, v0, v1

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    iget-object v1, v1, Lkl/ime/oh/L;->rx:[[[C

    aget-object v1, v1, v2

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/L$JSON;->xl([[C[[C)V

    return-void
.end method

.method private xl([[C[[C)V
    .locals 13

    const/4 v0, 0x1

    .line 7808
    aget-object v1, p2, v0

    array-length v1, v1

    const/4 v2, 0x2

    aget-object v3, p2, v2

    array-length v3, v3

    if-ge v1, v3, :cond_0

    const/4 v2, 0x1

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7809
    invoke-static {v1}, Lkl/ime/oh/L;->access$13500(Lkl/ime/oh/L;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\nqwertyuiop\nasdfghjkl\nzxcvbnm\n\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n\n1234567890\u2116\u00a7\n~`@#\u00b1/\\\'\"\u00ab\u00bb\n\u2026<>!;:?,\u2039\u203a\n\u02c9\u02cb\u02c7\u00b4\u00a8\u02d9\u02da\u00b8\ufe50\u02db\u02d8\u02dc\u02c6\n[]{}\\_-=|+\n\u00a3\u00a5\u20ac$%^&*()\u2116\n\u0292\u03a9\u2248\u00e7\u221a\u00fe\u222b\u014b\u00b5\u2264\u2265\u00f7"

    const/4 v4, 0x0

    if-ne v1, v3, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    move v3, v1

    .line 7810
    :goto_1
    array-length v5, p2

    if-ge v3, v5, :cond_5

    sub-int v5, v3, v1

    .line 7811
    aget-object v6, p1, v5

    array-length v7, v6

    .line 7812
    aget-object v8, p2, v3

    array-length v8, v8

    if-ne v1, v0, :cond_2

    if-ne v3, v2, :cond_2

    .line 7813
    aget-object v9, p2, v4

    array-length v9, v9

    goto :goto_2

    :cond_2
    const/4 v9, 0x0

    :goto_2
    add-int/2addr v8, v7

    add-int v10, v8, v9

    .line 7814
    new-array v10, v10, [C

    .line 7815
    invoke-direct {p0, v10, v6, v4}, Lkl/ime/oh/L$JSON;->cp([C[CI)V

    .line 7816
    aget-object v6, p1, v5

    add-int/lit8 v11, v7, -0x1

    aget-char v6, v6, v11

    const v12, 0xf825

    if-ne v6, v12, :cond_3

    .line 7818
    aget-object v6, p2, v3

    invoke-direct {p0, v10, v6, v11}, Lkl/ime/oh/L$JSON;->cp([C[CI)V

    add-int/lit8 v8, v8, -0x1

    .line 7819
    aput-char v12, v10, v8

    goto :goto_3

    .line 7821
    :cond_3
    aget-object v6, p2, v3

    invoke-direct {p0, v10, v6, v7}, Lkl/ime/oh/L$JSON;->cp([C[CI)V

    if-eqz v9, :cond_4

    .line 7822
    aget-object v6, p2, v4

    invoke-direct {p0, v10, v6, v8}, Lkl/ime/oh/L$JSON;->cp([C[CI)V

    .line 7827
    :cond_4
    :goto_3
    aput-object v10, p1, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method


# virtual methods
.method public cc()V
    .locals 10

    iget-object v0, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7964
    iget-object v0, v0, Lkl/ime/oh/L;->r1:[[[C

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    iget-object v3, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7978
    iget-object v3, v3, Lkl/ime/oh/L;->r1:[[[C

    aget-object v3, v3, v2

    if-nez v3, :cond_0

    goto :goto_3

    :cond_0
    iget-object v3, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7983
    iget-object v3, v3, Lkl/ime/oh/L;->r1:[[[C

    aget-object v3, v3, v2

    array-length v3, v3

    iget-object v4, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7984
    iget-object v4, v4, Lkl/ime/oh/L;->co:[[[B

    new-array v5, v3, [[B

    aput-object v5, v4, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_3

    iget-object v5, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7986
    iget-object v5, v5, Lkl/ime/oh/L;->r1:[[[C

    aget-object v5, v5, v2

    aget-object v5, v5, v4

    array-length v5, v5

    iget-object v6, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7987
    iget-object v6, v6, Lkl/ime/oh/L;->co:[[[B

    aget-object v6, v6, v2

    new-array v7, v5, [B

    aput-object v7, v6, v4

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_2

    iget-object v7, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7989
    iget-object v7, v7, Lkl/ime/oh/L;->r1:[[[C

    aget-object v7, v7, v2

    aget-object v7, v7, v4

    aget-char v7, v7, v6

    invoke-direct {p0, v2, v4, v3, v7}, Lkl/ime/oh/L$JSON;->gc(IIIC)B

    move-result v7

    iget-object v8, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7990
    iget-object v8, v8, Lkl/ime/oh/L;->co:[[[B

    aget-object v8, v8, v2

    aget-object v8, v8, v4

    if-nez v7, :cond_1

    iget-object v7, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    iget-object v7, v7, Lkl/ime/oh/L;->co:[[[B

    aget-object v7, v7, v2

    aget-object v7, v7, v4

    add-int/lit8 v9, v6, -0x1

    aget-byte v7, v7, v9

    :cond_1
    aput-byte v7, v8, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    :goto_3
    :pswitch_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public cvt(I)I
    .locals 2

    .line 7774
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v0, v0, Lkl/ime/oh/K;->au:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    if-gt p1, v0, :cond_0

    const/16 p1, 0xc

    return p1

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/L$JSON;->cvt:[B

    .line 7783
    array-length v1, v0

    if-ge p1, v1, :cond_1

    .line 7784
    aget-byte p1, v0, p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public rr1()V
    .locals 25

    move-object/from16 v0, p0

    iget-object v1, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7845
    iget-object v1, v1, Lkl/ime/oh/L;->r1:[[[C

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7849
    invoke-static {v1}, Lkl/ime/oh/L;->access$11500(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7850
    invoke-static {v1}, Lkl/ime/oh/L;->access$11700(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7851
    invoke-static {v1}, Lkl/ime/oh/L;->access$11800(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const-string v1, "{\"title\":\"\u624b\",\"onScreen\":{\"main\":[\"\",\"\",\"\",\"\",\"[Tool][123:\u3001][ALTGR:\uff0c][Space][][][SYM:\u3002][Del][Enter]\"]}}"

    const/4 v2, 0x0

    .line 7852
    invoke-direct {v0, v1, v2}, Lkl/ime/oh/L$JSON;->p2(Ljava/lang/String;Z)Z

    iget-object v1, v0, Lkl/ime/oh/L$JSON;->LOI:[Ljava/lang/String;

    .line 7854
    array-length v1, v1

    iget-object v1, v0, Lkl/ime/oh/L$JSON;->LOIS:[Ljava/lang/String;

    array-length v1, v1

    iget-object v1, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7864
    invoke-static {v1}, Lkl/ime/oh/L;->access$12100(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7865
    invoke-static {v1}, Lkl/ime/oh/L;->access$12200(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 7866
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->skb:Z

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->hbs:Z

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 7867
    :goto_0
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v4}, Lkl/ime/oh/K;->l()Z

    move-result v4

    const/4 v5, 0x0

    :goto_1
    iget-object v6, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7868
    iget-object v6, v6, Lkl/ime/oh/L;->r:[[[C

    array-length v6, v6

    if-ge v5, v6, :cond_a

    iget-object v6, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7869
    iget-object v6, v6, Lkl/ime/oh/L;->r:[[[C

    aget-object v6, v6, v5

    iget-object v7, v0, Lkl/ime/oh/L$JSON;->cvt:[B

    .line 7870
    aget-byte v7, v7, v5

    .line 7872
    aget-object v8, v6, v2

    array-length v8, v8

    const/4 v9, 0x4

    if-nez v8, :cond_2

    const/4 v8, 0x4

    goto :goto_2

    :cond_2
    const/4 v8, 0x5

    :goto_2
    iget-object v10, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7873
    iget-object v10, v10, Lkl/ime/oh/L;->r1:[[[C

    new-array v8, v8, [[C

    aput-object v8, v10, v7

    const/4 v8, 0x0

    const/4 v10, 0x0

    :goto_3
    if-ge v8, v9, :cond_5

    .line 7876
    aget-object v11, v6, v8

    array-length v12, v11

    if-nez v12, :cond_3

    goto :goto_5

    :cond_3
    const/4 v12, 0x3

    if-ne v8, v12, :cond_4

    .line 7878
    sget-object v12, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v12, v12, Lkl/ime/oh/K;->skb:Z

    if-nez v12, :cond_4

    sget-object v12, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v12, v12, Lkl/ime/oh/K;->hbs:Z

    if-nez v12, :cond_4

    const/4 v12, 0x1

    goto :goto_4

    :cond_4
    const/4 v12, 0x0

    :goto_4
    invoke-direct {v0, v7, v10, v11, v12}, Lkl/ime/oh/L$JSON;->cp(II[CZ)V

    add-int/lit8 v10, v10, 0x1

    :goto_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_5
    if-eqz v1, :cond_6

    iget-object v6, v0, Lkl/ime/oh/L$JSON;->BR2:Ljava/lang/String;

    goto :goto_6

    :cond_6
    if-eqz v4, :cond_7

    iget-object v6, v0, Lkl/ime/oh/L$JSON;->BR3:Ljava/lang/String;

    goto :goto_6

    :cond_7
    iget-object v6, v0, Lkl/ime/oh/L$JSON;->BR1:Ljava/lang/String;

    :goto_6
    const/16 v8, 0x2c

    const/16 v9, 0x2e

    if-eqz v5, :cond_8

    iget-object v11, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7903
    iget-object v11, v11, Lkl/ime/oh/L;->sh:[C

    invoke-static {}, Lkl/ime/oh/L;->access$13600()[C

    move-result-object v12

    if-eq v11, v12, :cond_9

    iget-object v11, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7904
    iget-object v11, v11, Lkl/ime/oh/L;->sh:[C

    aget-char v11, v11, v2

    invoke-virtual {v6, v8, v11}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    iget-object v8, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7905
    iget-object v8, v8, Lkl/ime/oh/L;->sh:[C

    aget-char v8, v8, v3

    invoke-virtual {v6, v9, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    goto :goto_7

    :cond_8
    iget-object v11, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7896
    iget-char v11, v11, Lkl/ime/oh/L;->symch:C

    invoke-virtual {v6, v9, v11}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    iget-object v9, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7897
    iget-char v9, v9, Lkl/ime/oh/L;->altch:C

    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    :cond_9
    :goto_7
    move-object v12, v6

    iget-object v11, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v13, 0xf600

    const-string v14, "[SYM:"

    .line 7910
    invoke-static {v11}, Lkl/ime/oh/L;->access$12100(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v19

    iget-object v6, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    const v20, 0xf500

    const-string v21, "[ALTGR:"

    .line 7911
    invoke-static {v6}, Lkl/ime/oh/L;->access$12200(Lkl/ime/oh/L;)Ljava/util/ArrayList;

    move-result-object v22

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v18, v6

    invoke-static/range {v18 .. v24}, Lkl/ime/oh/L;->access$11900(Lkl/ime/oh/L;Ljava/lang/String;CLjava/lang/String;Ljava/util/ArrayList;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    iget-object v8, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7912
    iget-object v8, v8, Lkl/ime/oh/L;->r1:[[[C

    aget-object v7, v8, v7

    invoke-virtual {v6}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    aput-object v6, v7, v10

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_a
    iget-object v1, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7917
    iget-object v1, v1, Lkl/ime/oh/L;->r1:[[[C

    aget-object v1, v1, v2

    array-length v1, v1

    iget-object v3, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7918
    iget-object v3, v3, Lkl/ime/oh/L;->r1:[[[C

    new-array v4, v1, [[C

    const/16 v5, 0xc

    aput-object v4, v3, v5

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_c

    iget-object v4, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7922
    iget-object v4, v4, Lkl/ime/oh/L;->r1:[[[C

    aget-object v4, v4, v2

    aget-object v4, v4, v3

    array-length v4, v4

    iget-object v6, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7923
    iget-object v6, v6, Lkl/ime/oh/L;->r1:[[[C

    aget-object v6, v6, v5

    new-array v7, v4, [C

    aput-object v7, v6, v3

    const/4 v6, 0x0

    :goto_9
    if-ge v6, v4, :cond_b

    iget-object v7, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 7926
    iget-object v7, v7, Lkl/ime/oh/L;->r1:[[[C

    aget-object v7, v7, v5

    aget-object v7, v7, v3

    iget-object v8, v0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    iget-object v8, v8, Lkl/ime/oh/L;->r1:[[[C

    aget-object v8, v8, v2

    aget-object v8, v8, v3

    aget-char v8, v8, v6

    invoke-static {v8}, Lkl/ime/oh/L;->tu(C)C

    move-result v8

    aput-char v8, v7, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    :cond_b
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_c
    return-void
.end method

.method public tl()V
    .locals 2

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0xc

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lkl/ime/oh/L$JSON;->this$0:Lkl/ime/oh/L;

    .line 8004
    iget-object v1, v1, Lkl/ime/oh/L;->r1:[[[C

    aget-object v1, v1, v0

    invoke-direct {p0, v1}, Lkl/ime/oh/L$JSON;->tl([[C)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
