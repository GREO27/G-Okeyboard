.class public Lkl/ime/oh/V;
.super Ljava/lang/Object;
.source "V.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/oh/V$PS;,
        Lkl/ime/oh/V$V1;,
        Lkl/ime/oh/V$PV;,
        Lkl/ime/oh/V$E;
    }
.end annotation


# static fields
.field static final AU:Ljava/lang/String; = "K.au"

.field static final BH:Ljava/lang/String; = "V.bh"

.field static final BM:Ljava/lang/String; = "V.bm"

.field static final BRH:Ljava/lang/String; = "V.brh"

.field static final CO:Ljava/lang/String; = "V.co"

.field static final DS:Ljava/lang/String; = "V.ds"

.field static final FB:Ljava/lang/String; = "V.FB"

.field static final FD:Ljava/lang/String; = "V.fd"

.field static final FS:Ljava/lang/String; = "K.fs"

.field static final FS2:Ljava/lang/String; = "K.fs2"

.field static final GH:Ljava/lang/String; = "K.gh"

.field static final GW:Ljava/lang/String; = "K.gw"

.field static final LS:Ljava/lang/String; = "K.ls"

.field static final PD:Ljava/lang/String; = "K.pd"

.field static final RA:Ljava/lang/String; = "K.ra"

.field static final RX:Ljava/lang/String; = "K.rx"

.field static final SAL:Ljava/lang/String; = "K.sal"

.field private static final SM:Ljava/lang/String; = "V.sm"

.field static final TH:Ljava/lang/String; = "K.th"

.field static final TM:Ljava/lang/String; = "V.tm"

.field static final WP:Ljava/lang/String; = "V.WP"

.field public static ds:Z = false

.field public static fb:Z = false

.field public static fd:Z = false

.field public static m:Ljava/lang/String; = null

.field static final mHps:Ljava/lang/String; = "V.H"

.field static final mWps:Ljava/lang/String; = "V.W"

.field private static final mXps:Ljava/lang/String; = "V.X"

.field private static final mYps:Ljava/lang/String; = "V.Y"

.field static mt:I

.field public static p:Landroid/graphics/Paint;

.field public static p2:Landroid/graphics/Paint;

.field static sd:Z

.field static tlx:Z

.field static tv:Landroid/widget/TextView;

.field static vni:Z


# instance fields
.field public b:I

.field bak:Ljava/lang/String;

.field bakH:I

.field bakW:I

.field public bh:I

.field public bm:I

.field public brh:I

.field cc:Landroid/widget/TextView;

.field public ci:I

.field private cjo:[Ljava/lang/CharSequence;

.field public co:[I

.field protected coBq:[I

.field protected coNew:[I

.field private ct:J

.field private ct1:I

.field public dt:Z

.field public g1:I

.field private hz:[Ljava/lang/CharSequence;

.field ivc:I

.field mBW:Landroid/widget/PopupWindow;

.field public mH:I

.field public mM:I

.field private mPW:Landroid/widget/PopupWindow;

.field private mPW2:Landroid/widget/PopupWindow;

.field public mPv:Lkl/ime/oh/V$PV;

.field public mW:I

.field public mX:I

.field public mY:I

.field public o:I

.field ps:Lkl/ime/oh/V$PS;

.field public r:I

.field private r2:Landroid/graphics/Rect;

.field ready:Z

.field public sbcl:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field public final sf:Landroid/graphics/Typeface;

.field private td:[Ljava/lang/CharSequence;

.field tf:Landroid/graphics/Typeface;

.field public tm:I

.field public v:Z

.field v1:Lkl/ime/oh/V$V1;

.field public wp:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 111
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    .line 112
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    sput-boolean v1, Lkl/ime/oh/V;->fd:Z

    sput-boolean v1, Lkl/ime/oh/V;->ds:Z

    const/4 v0, 0x0

    sput-boolean v0, Lkl/ime/oh/V;->fb:Z

    sput-boolean v0, Lkl/ime/oh/V;->sd:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x226

    iput v0, p0, Lkl/ime/oh/V;->mW:I

    const/16 v1, 0x190

    iput v1, p0, Lkl/ime/oh/V;->mH:I

    const/16 v1, 0x12c

    iput v1, p0, Lkl/ime/oh/V;->mX:I

    iput v0, p0, Lkl/ime/oh/V;->mY:I

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/V;->mM:I

    iput-boolean v0, p0, Lkl/ime/oh/V;->ready:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lkl/ime/oh/V;->wp:Z

    const/16 v2, 0x13

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    iput-object v3, p0, Lkl/ime/oh/V;->coBq:[I

    new-array v2, v2, [I

    fill-array-data v2, :array_1

    iput-object v2, p0, Lkl/ime/oh/V;->coNew:[I

    iput-object v2, p0, Lkl/ime/oh/V;->co:[I

    iput v0, p0, Lkl/ime/oh/V;->ci:I

    .line 261
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lkl/ime/oh/V;->r2:Landroid/graphics/Rect;

    const-wide/16 v2, 0xa

    iput-wide v2, p0, Lkl/ime/oh/V;->ct:J

    iput v0, p0, Lkl/ime/oh/V;->ct1:I

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/CharSequence;

    const-string v4, "ABC+\u4e2d\u6587"

    .line 1118
    aput-object v4, v3, v0

    const-string v4, "ABC+\u7b26\u865f"

    aput-object v4, v3, v1

    const-string v4, "\u4e2d\u6587+\u7b26\u865f"

    const/4 v5, 0x2

    aput-object v4, v3, v5

    iput-object v3, p0, Lkl/ime/oh/V;->cjo:[Ljava/lang/CharSequence;

    const/4 v3, 0x4

    new-array v4, v3, [Ljava/lang/CharSequence;

    const-string v6, "\u9999\u6e2f\u6f22\u5b57"

    .line 1134
    aput-object v6, v4, v0

    const-string v6, "\u53f0\u7063\u6f22\u5b57"

    aput-object v6, v4, v1

    const-string v6, "\u7b80\u4f53\u6c49\u5b57"

    aput-object v6, v4, v5

    const-string v6, "\u65e5\u672c\u65b0\u5b57"

    aput-object v6, v4, v2

    iput-object v4, p0, Lkl/ime/oh/V;->hz:[Ljava/lang/CharSequence;

    const/16 v4, 0x12

    new-array v4, v4, [Ljava/lang/CharSequence;

    const-string v6, "\u03b5\u03c7\u0e51\u0442\u00ef\u03c2"

    .line 1152
    aput-object v6, v4, v0

    const-string v6, "\uff57\uff49\uff44\uff45"

    aput-object v6, v4, v1

    const-string v1, "\u24d0\u24d1\u24d2"

    aput-object v1, v4, v5

    const-string v1, "\u00e3\u2192a"

    aput-object v1, v4, v2

    const/4 v1, 0x0

    aput-object v1, v4, v3

    const/4 v2, 0x5

    const-string v3, "CAPS"

    aput-object v3, v4, v2

    const/4 v2, 0x6

    const-string v3, "\ud83c\udde7\u200b\ud83c\uddee\u200b\ud83c\uddec"

    aput-object v3, v4, v2

    const/4 v2, 0x7

    const-string v3, "upside-down\n\u2191u\u028dop \u01ddp\u0131sdn\u2193"

    aput-object v3, v4, v2

    const/16 v2, 0x8

    const-string v3, "\ud83c\udd51\ud83c\udd5b\ud83c\udd50\ud83c\udd52\ud83c\udd5a  \ud83c\udd52\ud83c\udd58\ud83c\udd61\ud83c\udd52\ud83c\udd5b\ud83c\udd54"

    aput-object v3, v4, v2

    const/16 v2, 0x9

    const-string v3, "S\u0336t\u0336r\u0336i\u0336k\u0336e\u0336t\u0336h\u0336r\u0336o\u0336u\u0336g\u0336h\u0336"

    aput-object v3, v4, v2

    const/16 v2, 0xa

    const-string v3, "U\u035fn\u035fd\u035fe\u035fr\u035fl\u035fi\u035fn\u035fe\u035f"

    aput-object v3, v4, v2

    const/16 v2, 0xb

    const-string v3, "S\u1d0d\u1d00\u029f\u029f C\u1d00\u1d18s"

    aput-object v3, v4, v2

    const/16 v2, 0xc

    const-string v3, "a|b|c  d|e|f"

    aput-object v3, v4, v2

    const/16 v2, 0xd

    const-string v3, "a.b.c  d.e.f"

    aput-object v3, v4, v2

    const/16 v2, 0xe

    const-string v3, "a~b~c  d~e~f"

    aput-object v3, v4, v2

    const/16 v2, 0xf

    const-string v3, "a_b_c  d_e_f"

    aput-object v3, v4, v2

    const/16 v2, 0x10

    const-string v3, "Do\u0366u\u036eble\u0364 Vi\u0365si\u0365o\u0366n"

    aput-object v3, v4, v2

    const-string v2, "\u1464\u15e9\u144d\u1430\u15ecI\u1555\u1561"

    const/16 v3, 0x11

    aput-object v2, v4, v3

    iput-object v4, p0, Lkl/ime/oh/V;->td:[Ljava/lang/CharSequence;

    iput-object v1, p0, Lkl/ime/oh/V;->bak:Ljava/lang/String;

    .line 2549
    new-instance v1, Lkl/ime/oh/V$PS;

    invoke-direct {v1, p0}, Lkl/ime/oh/V$PS;-><init>(Lkl/ime/oh/V;)V

    iput-object v1, p0, Lkl/ime/oh/V;->ps:Lkl/ime/oh/V$PS;

    const/16 v1, 0x2d

    iput v1, p0, Lkl/ime/oh/V;->bh:I

    const/16 v1, 0x1e

    iput v1, p0, Lkl/ime/oh/V;->bm:I

    const/16 v1, 0x32

    iput v1, p0, Lkl/ime/oh/V;->brh:I

    iput v1, p0, Lkl/ime/oh/V;->tm:I

    .line 2859
    new-instance v1, Lkl/ime/oh/V$13;

    invoke-direct {v1, p0}, Lkl/ime/oh/V$13;-><init>(Lkl/ime/oh/V;)V

    iput-object v1, p0, Lkl/ime/oh/V;->sbcl:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    const/16 v1, 0x2710

    iput v1, p0, Lkl/ime/oh/V;->ivc:I

    .line 271
    new-instance v1, Lkl/ime/oh/V$V1;

    invoke-direct {v1, p0}, Lkl/ime/oh/V$V1;-><init>(Lkl/ime/oh/V;)V

    iput-object v1, p0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    .line 273
    invoke-virtual {p0}, Lkl/ime/oh/V;->ls()V

    .line 274
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "S.ttf"

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, p0, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;

    .line 275
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v1, p0, Lkl/ime/oh/V;->tf:Landroid/graphics/Typeface;

    .line 277
    new-instance v1, Lkl/ime/oh/V$PV;

    invoke-direct {v1, p0, p1}, Lkl/ime/oh/V$PV;-><init>(Lkl/ime/oh/V;Landroid/content/Context;)V

    iput-object v1, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    .line 278
    new-instance v1, Landroid/widget/PopupWindow;

    invoke-direct {v1, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    .line 286
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v1, Lkl/ime/oh/V;->tv:Landroid/widget/TextView;

    .line 287
    invoke-virtual {p0}, Lkl/ime/oh/V;->osX()I

    move-result p1

    div-int/2addr p1, v5

    invoke-virtual {v1, v0, p1, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    sget-object p1, Lkl/ime/oh/V;->tv:Landroid/widget/TextView;

    .line 288
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p1, Lkl/ime/oh/V;->tv:Landroid/widget/TextView;

    .line 291
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    iget-object p1, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    iget-object v0, p0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    .line 307
    invoke-direct {p0, p1, v0}, Lkl/ime/oh/V;->iPW(Landroid/widget/PopupWindow;Landroid/view/View;)V

    return-void

    :array_0
    .array-data 4
        -0x1a1a1b
        0x77ffffff
        -0xcccccd
        0x1a000000
        -0x1000000
        -0xbb0001
        0x0
        0x0
        0x0
        0x0
        -0x55cc9967
        -0x1
        -0xc4c7b5
        -0x1
        -0xaa9989
        -0xbbaa9a
        0x1f000000
        -0x1000000
        0x0
    .end array-data

    :array_1
    .array-data 4
        -0x6c0bbb4
        0x0
        -0x1
        0xffffff
        -0x523b2d
        -0x66292f
        0x0
        0x2000000
        0x0
        0x0
        0x77000000
        -0x1
        0x3d000000    # 0.03125f
        -0x404044
        -0x55523b2d
        0x0
        0x3f96b7c4
        0x0
        0x0
    .end array-data
.end method

.method static synthetic access$000(Lkl/ime/oh/V;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lkl/ime/oh/V;->lbm()V

    return-void
.end method

.method static synthetic access$100(Lkl/ime/oh/V;)Z
    .locals 0

    .line 64
    invoke-direct {p0}, Lkl/ime/oh/V;->pm()Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lkl/ime/oh/V;)Landroid/widget/PopupWindow;
    .locals 0

    .line 64
    iget-object p0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$300(Lkl/ime/oh/V;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lkl/ime/oh/V;->sw()V

    return-void
.end method

.method static synthetic access$400(Lkl/ime/oh/V;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lkl/ime/oh/V;->sc()V

    return-void
.end method

.method static synthetic access$500(Landroid/view/View;ILjava/lang/String;)Z
    .locals 0

    .line 64
    invoke-static {p0, p1, p2}, Lkl/ime/oh/V;->scb(Landroid/view/View;ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static ad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;Landroid/app/AlertDialog$Builder;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    .line 2005
    invoke-virtual {p7, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 2006
    invoke-virtual {p7, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2007
    invoke-virtual {p7, p1, p5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2008
    invoke-virtual {p7, p2, p5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    if-eqz p6, :cond_0

    .line 2010
    invoke-virtual {p7, p6}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    :cond_0
    if-eqz p3, :cond_1

    .line 2012
    invoke-virtual {p7, p3, p5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2013
    :cond_1
    invoke-virtual {p7, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2015
    invoke-virtual {p7}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0, p8}, Lkl/ime/oh/V;->sd(Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method static ad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;Landroid/content/Context;)V
    .locals 9

    .line 1992
    move-object/from16 v0, p7

    invoke-static {v0}, Lkl/ime/go/DialogThemeHelper;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 1993
    invoke-static/range {v0 .. v8}, Lkl/ime/oh/V;->ad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;Landroid/app/AlertDialog$Builder;Landroid/view/View;)V

    return-void
.end method

.method static bqd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;
    .locals 3

    .line 3357
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/go/DialogThemeHelper;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 3358
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 3359
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x104000a

    .line 3360
    invoke-virtual {v0, v1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3361
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3362
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 3363
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 3364
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz p1, :cond_1

    .line 3365
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v2, p1, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    :goto_0
    invoke-static {p0, v2}, Lkl/ime/oh/V;->sd(Landroid/app/AlertDialog;Landroid/view/View;)V

    goto :goto_1

    .line 3367
    :cond_1
    invoke-static {p0}, Lkl/ime/oh/V;->bqsd(Landroid/app/AlertDialog;)V

    :goto_1
    return-object p0
.end method

.method static bqd2(Landroid/view/View;Ljava/lang/String;)Landroid/app/AlertDialog;
    .locals 2

    .line 3378
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/go/DialogThemeHelper;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 3379
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 3382
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3390
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 3392
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 3393
    invoke-static {p0}, Lkl/ime/oh/V;->bqsd(Landroid/app/AlertDialog;)V

    return-object p0
.end method

.method private static bqsd(Landroid/app/AlertDialog;)V
    .locals 0

    .line 3374
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    invoke-static {p0}, Lkl/ime/go/DialogThemeHelper;->styleDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method private cm(I)I
    .locals 4

    .line 667
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    mul-int v0, v0, p1

    mul-int/lit8 v0, v0, 0x2

    int-to-double v0, v0

    const-wide v2, 0x3fd93264c992b77bL    # 0.3937007874

    mul-double v0, v0, v2

    sget-object p1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    float-to-double v2, p1

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4020000000000000L    # 8.0

    div-double/2addr v0, v2

    double-to-int p1, v0

    return p1
.end method

.method private fd()V
    .locals 2

    return-void
.end method

.method public static fe(II)I
    .locals 0

    mul-int p0, p0, p0

    mul-int p1, p1, p1

    add-int/2addr p0, p1

    return p0
.end method

.method private iPW(Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 1

    .line 347
    invoke-virtual {p1, p2}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    const/4 p2, 0x1

    .line 348
    invoke-virtual {p1, p2}, Landroid/widget/PopupWindow;->setClippingEnabled(Z)V

    const/4 p2, 0x0

    .line 349
    invoke-virtual {p1, p2}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget p2, p0, Lkl/ime/oh/V;->mW:I

    .line 358
    invoke-virtual {p1, p2}, Landroid/widget/PopupWindow;->setWidth(I)V

    iget p2, p0, Lkl/ime/oh/V;->mH:I
    invoke-static {}, Lkl/ime/go/ModernKit;->gokHandleHeightPx()I
    move-result v0
    add-int/2addr p2, v0

    .line 359
    invoke-virtual {p1, p2}, Landroid/widget/PopupWindow;->setHeight(I)V

    return-void
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1276
    invoke-static {p0}, Lkl/ime/go/DialogThemeHelper;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1277
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1278
    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/4 p1, 0x0

    .line 1279
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lkl/ime/oh/V$6;

    invoke-direct {p1}, Lkl/ime/oh/V$6;-><init>()V

    const p2, 0x1040013

    .line 1280
    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lkl/ime/oh/V$5;

    invoke-direct {p1}, Lkl/ime/oh/V$5;-><init>()V

    const p2, 0x1040009

    .line 1286
    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const p1, 0x1080027

    .line 1292
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1293
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private lbm()V
    .locals 3

    .line 676
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "S.WPU"

    const/4 v2, 0x0

    .line 678
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 681
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v1, v0, v2}, Lkl/ime/oh/S;->wp(Landroid/net/Uri;Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static ld(Landroid/content/Context;)V
    .locals 4

    .line 3217
    sget v0, Lkl/ime/oh/R$layout;->lg:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 3218
    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    invoke-virtual {v1}, Lkl/ime/oh/BQ;->ls()V

    const/4 v1, 0x0

    .line 3219
    :goto_0
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->id:[I

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 3220
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->id:[I

    aget v2, v2, v1

    sget-object v3, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v3, v3, Lkl/ime/oh/BQ;->lg:[Z

    aget-boolean v3, v3, v1

    invoke-static {v0, v2, v3}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 3230
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lkl/ime/oh/R$string;->lg:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lkl/ime/oh/V$16;

    invoke-direct {v2, v0, p0}, Lkl/ime/oh/V$16;-><init>(Landroid/view/View;Landroid/content/Context;)V

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->bqd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    .line 3252
    sget p0, Lkl/ime/oh/R$id;->i1:I

    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->lgZh:[Z

    invoke-virtual {v1, v2}, Lkl/ime/oh/BQ;->hs([Z)Z

    move-result v1

    new-instance v2, Lkl/ime/oh/V$17;

    invoke-direct {v2}, Lkl/ime/oh/V$17;-><init>()V

    invoke-static {v0, p0, v1, v2}, Lkl/ime/oh/V;->scbq(Landroid/view/View;IZLandroid/view/View$OnClickListener;)V

    .line 3261
    sget p0, Lkl/ime/oh/R$id;->i2:I

    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->lgJa:[Z

    invoke-virtual {v1, v2}, Lkl/ime/oh/BQ;->hs([Z)Z

    move-result v1

    new-instance v2, Lkl/ime/oh/V$18;

    invoke-direct {v2}, Lkl/ime/oh/V$18;-><init>()V

    invoke-static {v0, p0, v1, v2}, Lkl/ime/oh/V;->scbq(Landroid/view/View;IZLandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static ld(Landroid/widget/CheckBox;Ljava/lang/String;I[ZLjava/lang/String;)V
    .locals 3

    .line 3309
    invoke-virtual {p0}, Landroid/widget/CheckBox;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p2, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x0

    .line 3311
    :goto_0
    array-length v1, p3

    if-ge v0, v1, :cond_0

    .line 3312
    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v1, v1, Lkl/ime/oh/BQ;->id:[I

    aget v1, v1, v0

    aget-boolean v2, p3, v0

    invoke-static {p2, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3314
    :cond_0
    new-instance v0, Lkl/ime/oh/V$19;

    invoke-direct {v0, p3, p2, p4, p0}, Lkl/ime/oh/V$19;-><init>([ZLandroid/view/View;Ljava/lang/String;Landroid/widget/CheckBox;)V

    invoke-static {p2, p1, v0}, Lkl/ime/oh/V;->bqd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    return-void
.end method

.method public static ldja(Landroid/widget/CheckBox;)V
    .locals 4

    .line 3304
    sget-boolean v0, Lkl/ime/oh/BQS;->touch:Z

    if-eqz v0, :cond_0

    sget v0, Lkl/ime/oh/R$layout;->bqja:I

    goto :goto_0

    :cond_0
    sget v0, Lkl/ime/oh/R$layout;->bqja2:I

    :goto_0
    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v1, v1, Lkl/ime/oh/BQ;->lgJa:[Z

    const-string v2, "BQ.ja"

    const-string v3, "\u65e5\u672c\u8a9e"

    invoke-static {p0, v3, v0, v1, v2}, Lkl/ime/oh/V;->ld(Landroid/widget/CheckBox;Ljava/lang/String;I[ZLjava/lang/String;)V

    return-void
.end method

.method public static ldzh(Landroid/widget/CheckBox;)V
    .locals 4

    .line 3275
    sget v0, Lkl/ime/oh/R$layout;->bqzh:I

    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v1, v1, Lkl/ime/oh/BQ;->lgZh:[Z

    const-string v2, "BQ.zh"

    const-string v3, "\u4e2d\u6587"

    invoke-static {p0, v3, v0, v1, v2}, Lkl/ime/oh/V;->ld(Landroid/widget/CheckBox;Ljava/lang/String;I[ZLjava/lang/String;)V

    return-void
.end method

.method private osbcl(ILandroid/view/View;I)V
    .locals 0

    mul-int/lit8 p3, p3, 0x64

    .line 1756
    div-int/lit16 p3, p3, 0xff

    invoke-direct {p0, p1, p2, p3}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    return-void
.end method

.method private osbcl1(ILandroid/view/View;I)V
    .locals 0

    .line 1760
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iget-object p2, p0, Lkl/ime/oh/V;->sbcl:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 1761
    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1762
    invoke-virtual {p1, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private pm()Z
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    .line 789
    invoke-virtual {v0}, Lkl/ime/oh/V$PV;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lkl/ime/oh/V;->osY()I

    move-result v1

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private s2pw(Landroid/view/View;IIII)V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 1737
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 1739
    :cond_0
    new-instance v0, Landroid/widget/PopupWindow;

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-direct {v0, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    const/4 v1, 0x0

    .line 1740
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    .line 1741
    invoke-virtual {v0, p2}, Landroid/widget/PopupWindow;->setWidth(I)V

    const/16 p2, 0x12c

    if-ge p3, p2, :cond_1

    const/16 p3, 0x12c

    :cond_1
    iget-object p2, p0, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    .line 1744
    invoke-virtual {p2, p3}, Landroid/widget/PopupWindow;->setHeight(I)V

    iget-object p2, p0, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    .line 1745
    invoke-virtual {p2, p1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    iget-object p2, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    const/4 p3, 0x0

    .line 1751
    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    return-void
.end method

.method private sc()V
    .locals 3

    iget v0, p0, Lkl/ime/oh/V;->o:I

    shl-int/lit8 v0, v0, 0x18

    iget v1, p0, Lkl/ime/oh/V;->r:I

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    iget v1, p0, Lkl/ime/oh/V;->g1:I

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iget v1, p0, Lkl/ime/oh/V;->b:I

    or-int/2addr v0, v1

    iget-object v1, p0, Lkl/ime/oh/V;->co:[I

    iget v2, p0, Lkl/ime/oh/V;->ci:I

    .line 1502
    aput v0, v1, v2

    .line 1507
    invoke-virtual {p0}, Lkl/ime/oh/V;->gc()V

    return-void
.end method

.method private static scb(Landroid/view/View;IZ)V
    .locals 0

    .line 3494
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/CheckBox;

    const/4 p1, 0x0

    .line 3495
    invoke-virtual {p0, p1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3496
    invoke-virtual {p0, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method

.method private static scb(Landroid/view/View;ILjava/lang/String;)Z
    .locals 0

    .line 3515
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/CheckBox;

    .line 3516
    invoke-virtual {p0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p0

    if-eqz p2, :cond_0

    .line 3519
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {p1, p2, p0}, Lkl/ime/oh/S;->s(Ljava/lang/String;Z)V

    :cond_0
    return p0
.end method

.method private static scbq(Landroid/view/View;IZLandroid/view/View$OnClickListener;)V
    .locals 0

    .line 3505
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/CheckBox;

    const/4 p1, 0x0

    .line 3506
    invoke-virtual {p0, p1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3507
    invoke-virtual {p0, p3}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3508
    invoke-virtual {p0, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method

.method private static sd(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 2038
    :try_start_0
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2039
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 2040
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    iput-object p1, v1, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    const/16 p1, 0x3eb

    .line 2043
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    const p1, 0x3e4ccccd    # 0.2f

    .line 2044
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 2047
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const p1, 0x20002

    .line 2048
    invoke-virtual {v0, p1}, Landroid/view/Window;->addFlags(I)V

    const/16 p1, 0x50

    .line 2049
    invoke-virtual {v0, p1}, Landroid/view/Window;->setGravity(I)V

    :cond_0
    sget-boolean p1, Lkl/ime/oh/V;->sd:Z

    if-eqz p1, :cond_1

    .line 2053
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2055
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const v1, 0x55888888

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x4

    .line 2056
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 2059
    :cond_1
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    invoke-static {p0}, Lkl/ime/go/DialogThemeHelper;->styleDialog(Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 2064
    invoke-static {p0}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method static sh(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1461
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v1, "text/plain"

    .line 1467
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p1, :cond_0

    const-string v1, "android.intent.extra.SUBJECT"

    .line 1469
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_0
    const-string p1, "android.intent.extra.TEXT"

    .line 1470
    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1471
    invoke-static {v0, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p0

    .line 1472
    invoke-static {p0}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    return-void
.end method

.method private sw()V
    .locals 3

    .line 1846
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.sm"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lkl/ime/oh/S;->g(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    if-nez v0, :cond_1

    .line 1852
    invoke-virtual {p0}, Lkl/ime/oh/V;->ts()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_1

    .line 1855
    invoke-virtual {p0}, Lkl/ime/oh/V;->ts()V

    .line 1858
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lkl/ime/oh/V;->update()V

    return-void
.end method

.method static thd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;
    .locals 3

    .line 3340
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lkl/ime/go/DialogThemeHelper;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 3341
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 3342
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3343
    sget v1, Lkl/ime/oh/R$string;->mre:I

    invoke-virtual {v0, v1, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3344
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3345
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 3346
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 3347
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz p1, :cond_1

    .line 3348
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v2, p1, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    :goto_0
    invoke-static {p0, v2}, Lkl/ime/oh/V;->sd(Landroid/app/AlertDialog;Landroid/view/View;)V

    goto :goto_1

    .line 3350
    :cond_1
    invoke-static {p0}, Lkl/ime/oh/V;->bqsd(Landroid/app/AlertDialog;)V

    :goto_1
    return-object p0
.end method

.method public static thm(Landroid/content/Context;)V
    .locals 4

    .line 1302
    sget v0, Lkl/ime/oh/R$layout;->bqthm:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 1303
    sget v1, Lkl/ime/oh/R$id;->i1:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 1304
    new-instance v2, Lkl/ime/oh/Th;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lkl/ime/oh/Th;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1305
    sget v1, Lkl/ime/oh/R$id;->i2:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 1306
    new-instance v2, Lkl/ime/oh/Th;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lkl/ime/oh/Th;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1308
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lkl/ime/oh/R$string;->thm:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lkl/ime/oh/V$7;

    invoke-direct {v1}, Lkl/ime/oh/V$7;-><init>()V

    invoke-static {v0, p0, v1}, Lkl/ime/oh/V;->thd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object p0

    .line 1316
    new-instance v1, Lkl/ime/oh/V$8;

    invoke-direct {v1, p0}, Lkl/ime/oh/V$8;-><init>(Landroid/app/AlertDialog;)V

    .line 1335
    sget p0, Lkl/ime/oh/R$id;->i1:I

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1336
    sget p0, Lkl/ime/oh/R$id;->i2:I

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method a(I)V
    .locals 11

    .line 1580
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v1, 0x0

    const-string v2, "layout_inflater"

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eq p1, v4, :cond_2

    const/4 v5, 0x3

    if-eq p1, v5, :cond_0

    .line 1625
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 1626
    sget v0, Lkl/ime/oh/R$layout;->la:I

    invoke-virtual {p1, v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 1628
    sget v0, Lkl/ime/oh/R$id;->sal:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->sal1:Z

    invoke-virtual {p0, p1, v0, v1}, Lkl/ime/oh/V;->cb(Landroid/view/View;IZ)V

    .line 1629
    sget v0, Lkl/ime/oh/R$id;->auc:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->auc:Z

    invoke-virtual {p0, p1, v0, v1}, Lkl/ime/oh/V;->cb(Landroid/view/View;IZ)V

    .line 1631
    sget v0, Lkl/ime/oh/R$id;->wp:I

    iget-boolean v1, p0, Lkl/ime/oh/V;->wp:Z

    invoke-virtual {p0, p1, v0, v1}, Lkl/ime/oh/V;->cb(Landroid/view/View;IZ)V

    .line 1632
    sget v0, Lkl/ime/oh/R$id;->ss1:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->sh:Z

    invoke-virtual {p0, p1, v0, v1}, Lkl/ime/oh/V;->cb(Landroid/view/View;IZ)V

    .line 1633
    sget v0, Lkl/ime/oh/R$id;->fb:I

    sget-boolean v1, Lkl/ime/oh/V;->fb:Z

    invoke-virtual {p0, p1, v0, v1}, Lkl/ime/oh/V;->cb(Landroid/view/View;IZ)V

    .line 1670
    sget v0, Lkl/ime/oh/R$id;->kh:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->gh:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1671
    sget v0, Lkl/ime/oh/R$id;->kw:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->gw:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1672
    sget v0, Lkl/ime/oh/R$id;->bh:I

    iget v1, p0, Lkl/ime/oh/V;->bh:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1673
    sget v0, Lkl/ime/oh/R$id;->bm:I

    iget v1, p0, Lkl/ime/oh/V;->bm:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1674
    sget v0, Lkl/ime/oh/R$id;->tm:I

    iget v1, p0, Lkl/ime/oh/V;->tm:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1675
    sget v0, Lkl/ime/oh/R$id;->brh:I

    iget v1, p0, Lkl/ime/oh/V;->brh:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1678
    sget v0, Lkl/ime/oh/R$id;->kyrd:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->rx:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    const/high16 v2, 0x41f00000    # 30.0f

    div-float/2addr v1, v2

    float-to-int v1, v1

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1679
    sget v0, Lkl/ime/oh/R$id;->fntsz:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->fs:I

    add-int/lit8 v1, v1, -0x32

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1680
    sget v0, Lkl/ime/oh/R$id;->fntsz2:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->fs2:I

    add-int/lit8 v1, v1, -0x32

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    goto/16 :goto_0

    .line 1608
    :cond_0
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 1609
    sget v0, Lkl/ime/oh/R$layout;->co1:I

    invoke-virtual {p1, v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 1610
    sget v0, Lkl/ime/oh/R$id;->cc:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkl/ime/oh/V;->cc:Landroid/widget/TextView;

    .line 1612
    invoke-virtual {p0}, Lkl/ime/oh/V;->gc()V

    .line 1613
    sget v0, Lkl/ime/oh/R$id;->r:I

    iget v1, p0, Lkl/ime/oh/V;->r:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl(ILandroid/view/View;I)V

    .line 1614
    sget v0, Lkl/ime/oh/R$id;->g:I

    iget v1, p0, Lkl/ime/oh/V;->g1:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl(ILandroid/view/View;I)V

    .line 1615
    sget v0, Lkl/ime/oh/R$id;->b:I

    iget v1, p0, Lkl/ime/oh/V;->b:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl(ILandroid/view/View;I)V

    .line 1616
    sget v0, Lkl/ime/oh/R$id;->o:I

    iget v1, p0, Lkl/ime/oh/V;->o:I

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl(ILandroid/view/View;I)V

    iget v0, p0, Lkl/ime/oh/V;->ci:I

    const/4 v1, 0x6

    if-lt v0, v1, :cond_1

    const/16 v2, 0x9

    if-gt v0, v2, :cond_1

    .line 1618
    sget v0, Lkl/ime/oh/R$id;->ra:I

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->ra:[I

    iget v3, p0, Lkl/ime/oh/V;->ci:I

    sub-int/2addr v3, v1

    aget v1, v2, v3

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    goto :goto_0

    .line 1620
    :cond_1
    sget v0, Lkl/ime/oh/R$id;->ra1:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 1585
    :cond_2
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 1586
    sget v0, Lkl/ime/oh/R$layout;->sz:I

    invoke-virtual {p1, v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 1588
    sget v0, Lkl/ime/oh/R$id;->ds:I

    sget-boolean v1, Lkl/ime/oh/V;->ds:Z

    invoke-virtual {p0, p1, v0, v1}, Lkl/ime/oh/V;->cb(Landroid/view/View;IZ)V

    .line 1589
    sget v0, Lkl/ime/oh/R$id;->fd:I

    sget-boolean v1, Lkl/ime/oh/V;->fd:Z

    invoke-virtual {p0, p1, v0, v1}, Lkl/ime/oh/V;->cb(Landroid/view/View;IZ)V

    .line 1591
    sget v0, Lkl/ime/oh/R$id;->x:I

    iget v1, p0, Lkl/ime/oh/V;->mX:I

    mul-int/lit8 v1, v1, 0x64

    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/2addr v1, v2

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1592
    sget v0, Lkl/ime/oh/R$id;->y:I

    iget v1, p0, Lkl/ime/oh/V;->mY:I

    mul-int/lit8 v1, v1, 0x64

    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/2addr v1, v2

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1593
    sget v0, Lkl/ime/oh/R$id;->w:I

    iget v1, p0, Lkl/ime/oh/V;->mW:I

    mul-int/lit8 v1, v1, 0x64

    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/2addr v1, v2

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    .line 1594
    sget v0, Lkl/ime/oh/R$id;->h:I

    iget v1, p0, Lkl/ime/oh/V;->mH:I

    mul-int/lit8 v1, v1, 0x64

    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/2addr v1, v2

    invoke-direct {p0, v0, p1, v1}, Lkl/ime/oh/V;->osbcl1(ILandroid/view/View;I)V

    iget v0, p0, Lkl/ime/oh/V;->mM:I

    if-eqz v0, :cond_3

    iput v3, p0, Lkl/ime/oh/V;->mM:I

    iget-object v0, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    .line 1598
    invoke-virtual {v0}, Lkl/ime/oh/V$PV;->requestLayout()V

    :cond_3
    :goto_0
    move-object v6, p1

    .line 1689
    sget-object p1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    const/4 v1, 0x1

    if-le p1, v0, :cond_4

    goto :goto_1

    :cond_4
    const/4 v1, 0x2

    const/4 v4, 0x1

    :goto_1
    if-nez v6, :cond_5

    return-void

    .line 1696
    :cond_5
    sget-object p1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int v7, p1, v4

    sget-object p1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/2addr p1, v1

    const/16 v0, 0x2bc

    if-ge p1, v0, :cond_6

    const/16 v8, 0x2bc

    goto :goto_2

    :cond_6
    move v8, p1

    :goto_2
    iget-object p1, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_7

    .line 1711
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_7
    const/4 v9, 0x0

    .line 1716
    :try_start_0
    sget-object p1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    neg-int v10, p1

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lkl/ime/oh/V;->s2pw(Landroid/view/View;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    const-string p1, "Something wrong, please try again."

    .line 1719
    invoke-static {p1}, Lkl/ime/oh/M;->msg(Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public abt(Landroid/content/Context;)V
    .locals 4

    const-string v0, "Version "

    .line 1223
    :try_start_0
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v1}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 1224
    invoke-virtual {v2}, Lkl/ime/oh/I;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 1223
    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 1226
    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v2}, Lkl/ime/oh/I;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lkl/ime/oh/R$array;->abt:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 1227
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v3}, Lkl/ime/oh/I;->cm()Z

    .line 1230
    iget-object v0, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v0}, Lkl/ime/go/ModernKit;->formatAboutVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lkl/ime/oh/V$4;

    invoke-direct {v1, p0}, Lkl/ime/oh/V$4;-><init>(Lkl/ime/oh/V;)V

    invoke-virtual {p0, p1, v0, v2, v1}, Lkl/ime/oh/V;->md(Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1269
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public ad()V
    .locals 3

    .line 3157
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v1, Lkl/ime/oh/R$layout;->ac:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 3158
    sget v1, Lkl/ime/oh/R$id;->fp:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->ap:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3159
    sget v1, Lkl/ime/oh/R$id;->isas:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->isas:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3160
    sget v1, Lkl/ime/oh/R$id;->isbs:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->isbs:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3161
    sget v1, Lkl/ime/oh/R$id;->ps:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->ps:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3162
    sget v1, Lkl/ime/oh/R$id;->i4:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->ac:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3163
    sget v1, Lkl/ime/oh/R$id;->i6:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->aA:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3165
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 v2, 0x7266

    invoke-virtual {v1, v2}, Lkl/ime/oh/LC;->l(I)Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Lkl/ime/oh/R$id;->i5:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->apfr:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3168
    :cond_0
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v2, Lkl/ime/oh/R$string;->au:I

    invoke-virtual {v1, v2}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lkl/ime/oh/V$14;

    invoke-direct {v2, p0, v0}, Lkl/ime/oh/V$14;-><init>(Lkl/ime/oh/V;Landroid/view/View;)V

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/V;->cd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method ad(ILjava/lang/String;)V
    .locals 9

    .line 1962
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0, p1}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v2

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const v0, 0x104000a

    invoke-virtual {p1, v0}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    move-object v6, p2

    invoke-virtual/range {v1 .. v8}, Lkl/ime/oh/V;->ad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;)V

    return-void
.end method

.method ad(Ljava/lang/String;)V
    .locals 10

    .line 1957
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v1, Lkl/ime/oh/R$string;->inf:I

    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v3

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const v1, 0x104000a

    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p0

    move-object v7, p1

    invoke-virtual/range {v2 .. v9}, Lkl/ime/oh/V;->ad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;)V

    return-void
.end method

.method ad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;)V
    .locals 10

    .line 1984
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {v0}, Lkl/ime/go/DialogThemeHelper;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    move-object v9, p0

    iget-object v8, v9, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    .line 1985
    invoke-static/range {v0 .. v8}, Lkl/ime/oh/V;->ad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;Landroid/app/AlertDialog$Builder;Landroid/view/View;)V

    return-void
.end method

.method cb(Landroid/view/View;IZ)V
    .locals 0

    .line 1536
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    .line 1537
    invoke-virtual {p1, p3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1538
    new-instance p2, Lkl/ime/oh/V$12;

    invoke-direct {p2, p0}, Lkl/ime/oh/V$12;-><init>(Lkl/ime/oh/V;)V

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method cd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 3

    .line 1914
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {v1}, Lkl/ime/go/DialogThemeHelper;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 1915
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 1916
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x104000a

    .line 1917
    invoke-virtual {v0, v1, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1918
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1926
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1928
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iget-object p2, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-static {p1, p2}, Lkl/ime/oh/V;->sd(Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method cj()V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/V;->cjo:[Ljava/lang/CharSequence;

    .line 1124
    new-instance v1, Lkl/ime/oh/V$1;

    invoke-direct {v1, p0}, Lkl/ime/oh/V$1;-><init>(Lkl/ime/oh/V;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0, v1}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public ck()V
    .locals 3

    .line 2756
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, p0, Lkl/ime/oh/V;->mW:I

    if-le v1, v0, :cond_0

    iput v0, p0, Lkl/ime/oh/V;->mW:I

    move v1, v0

    :cond_0
    sub-int/2addr v0, v1

    iget v1, p0, Lkl/ime/oh/V;->mX:I

    if-le v1, v0, :cond_1

    iput v0, p0, Lkl/ime/oh/V;->mX:I

    .line 2761
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xa

    sget-object v1, Lkl/ime/oh/V;->m:Ljava/lang/String;

    const-string v2, ".L"

    if-eq v1, v2, :cond_2

    mul-int/lit8 v0, v0, 0x5

    .line 2762
    div-int/lit8 v0, v0, 0x6

    :cond_2
    iget v1, p0, Lkl/ime/oh/V;->mH:I

    if-le v1, v0, :cond_3

    iput v0, p0, Lkl/ime/oh/V;->mH:I

    :cond_3
    iget v0, p0, Lkl/ime/oh/V;->mX:I

    const/4 v1, 0x0

    if-gez v0, :cond_4

    iput v1, p0, Lkl/ime/oh/V;->mX:I

    :cond_4
    iget v0, p0, Lkl/ime/oh/V;->mY:I

    if-gez v0, :cond_5

    iput v1, p0, Lkl/ime/oh/V;->mY:I

    .line 2770
    :cond_5
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x2

    .line 2772
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, Lkl/ime/oh/V;->mW:I

    if-ge v2, v0, :cond_6

    iput v0, p0, Lkl/ime/oh/V;->mW:I

    :cond_6
    iget v0, p0, Lkl/ime/oh/V;->mH:I

    if-ge v0, v1, :cond_7

    iput v1, p0, Lkl/ime/oh/V;->mH:I

    :cond_7
    return-void
.end method

.method co()V
    .locals 3

    .line 1479
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lkl/ime/oh/R$array;->comnu:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lkl/ime/oh/V$11;

    invoke-direct {v1, p0}, Lkl/ime/oh/V$11;-><init>(Lkl/ime/oh/V;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0, v1}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method d()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 1780
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/PopupWindow;->update(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    :try_start_1
    iget-object v0, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 1781
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    nop

    :cond_0
    :goto_1
    iget-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_1

    :try_start_2
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1784
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    nop

    :cond_1
    :goto_2
    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    iput-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    .line 1789
    :try_start_3
    invoke-virtual {p0}, Lkl/ime/oh/V;->dbw()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 1794
    invoke-static {v0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :goto_3
    return-void
.end method

.method protected d(Landroid/graphics/Canvas;)V
    .locals 7

    iget v0, p0, Lkl/ime/oh/V;->ivc:I

    add-int/lit8 v0, v0, -0x6

    iput v0, p0, Lkl/ime/oh/V;->ivc:I

    iget v0, p0, Lkl/ime/oh/V;->mM:I

    if-nez v0, :cond_0

    .line 953
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->mH:I

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Lkl/ime/oh/C;->fu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 968
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    iget v1, p0, Lkl/ime/oh/V;->mW:I

    int-to-float v1, v1

    iget v2, p0, Lkl/ime/oh/V;->mH:I

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    .line 972
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    .line 973
    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 974
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 976
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lkl/ime/oh/V;->r2:Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 979
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->r:Landroid/graphics/RectF;

    sget-object v1, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 982
    invoke-virtual {p0}, Lkl/ime/oh/V;->osX()I

    move-result v0

    .line 992
    invoke-virtual {p0}, Lkl/ime/oh/V;->osY()I

    move-result v1

    .line 993
    sget-object v3, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget v4, p0, Lkl/ime/oh/V;->mW:I

    iget-object v5, v3, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-nez v5, :cond_2

    sget-object v5, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean v5, v5, Lkl/ime/oh/C;->moved:Z

    if-eqz v5, :cond_2

    iget v5, p0, Lkl/ime/oh/V;->mH:I

    sget-object v6, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v6}, Lkl/ime/oh/K;->brh()I

    move-result v6

    sub-int/2addr v5, v6

    goto :goto_0

    :cond_2
    iget v5, p0, Lkl/ime/oh/V;->mH:I

    iget v6, p0, Lkl/ime/oh/V;->tm:I

    mul-int v5, v5, v6

    div-int/lit16 v5, v5, 0x5dc

    sub-int v5, v1, v5

    :goto_0
    invoke-static {v3}, Lkl/ime/go/GOKSettingsUI;->saveAndClearCm(Ljava/lang/Object;)V

    invoke-virtual {v3, p1, v4, v5, v0}, Lkl/ime/oh/C;->d(Landroid/graphics/Canvas;III)V

    invoke-static {v3}, Lkl/ime/go/GOKSettingsUI;->restoreCm(Ljava/lang/Object;)V

    iget-object v6, v3, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-eqz v6, :cond_3

    iget v6, p0, Lkl/ime/oh/V;->mH:I

    invoke-static {p1, v4, v6, v5, v3}, Lkl/ime/go/GOKSettingsUI;->drawNonPopupClipboard(Landroid/graphics/Canvas;IIILjava/lang/Object;)V

    return-void

    :cond_3
    int-to-float v0, v0

    int-to-float v3, v1

    .line 995
    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 996
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 999
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0, p1, v1}, Lkl/ime/oh/K;->d1(Landroid/graphics/Canvas;I)V

    invoke-static {}, Lkl/ime/go/CalcEngine;->isActive()Z

    move-result v0

    if-eqz v0, :cond_4

    iget v0, p0, Lkl/ime/oh/V;->mW:I

    invoke-static {p1, v0, v1}, Lkl/ime/go/CalcEngine;->drawTextbox(Landroid/graphics/Canvas;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    goto :goto_1

    :catchall_0
    move-exception p1

    .line 1001
    invoke-static {p1}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    .line 1004
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v3

    .line 1007
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    iget-boolean p1, p1, Lkl/ime/oh/K$D1;->cx:Z

    if-eqz p1, :cond_6

    iget-wide v3, p0, Lkl/ime/oh/V;->ct:J

    cmp-long p1, v0, v3

    if-lez p1, :cond_6

    .line 1009
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    iget-byte p1, p1, Lkl/ime/oh/K$D1;->cc:B

    iget v3, p0, Lkl/ime/oh/V;->ct1:I

    if-le p1, v3, :cond_5

    .line 1010
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    iget-byte v0, p1, Lkl/ime/oh/K$D1;->cc:B

    add-int/lit8 v0, v0, -0x1

    int-to-byte v0, v0

    iput-byte v0, p1, Lkl/ime/oh/K$D1;->cc:B

    const/4 p1, -0x6

    iput p1, p0, Lkl/ime/oh/V;->ct1:I

    goto :goto_2

    .line 1013
    :cond_5
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    iget-byte v3, p1, Lkl/ime/oh/K$D1;->cc:B

    add-int/lit8 v3, v3, 0x1

    int-to-byte v3, v3

    iput-byte v3, p1, Lkl/ime/oh/K$D1;->cc:B

    iput v2, p0, Lkl/ime/oh/V;->ct1:I

    .line 1016
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    iget-byte p1, p1, Lkl/ime/oh/K$D1;->cc:B

    if-nez p1, :cond_6

    iput-wide v0, p0, Lkl/ime/oh/V;->ct:J

    .line 1018
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    const/4 v0, 0x3

    iput-byte v0, p1, Lkl/ime/oh/K$D1;->cc:B

    :cond_6
    :goto_2
    return-void
.end method

.method dbw()Z
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 3027
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    .line 3029
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 3030
    invoke-virtual {p0}, Lkl/ime/oh/V;->snap()V

    .line 3031
    invoke-virtual {p0}, Lkl/ime/oh/V;->ss()V

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/V;->mBW:Landroid/widget/PopupWindow;

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public dha()V
    .locals 6

    const/16 v0, 0xb

    .line 2073
    invoke-static {v0}, Lkl/ime/oh/Old;->api(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2074
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->ra:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-gt v0, v2, :cond_0

    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->ra:[I

    const/4 v3, 0x2

    aget v0, v0, v3

    if-le v0, v2, :cond_1

    :cond_0
    const/4 v3, 0x1

    .line 2075
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->ra:[I

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->ra:[I

    aget v4, v4, v1

    const/16 v5, 0x19

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    aput v4, v0, v1

    .line 2076
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->ra:[I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->ra:[I

    aget v1, v1, v2

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    aput v1, v0, v2

    iget-object v0, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    const/4 v1, 0x0

    .line 2077
    invoke-virtual {v0, v3, v1}, Lkl/ime/oh/V$PV;->setLayerType(ILandroid/graphics/Paint;)V

    iget-object v0, p0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    .line 2078
    invoke-virtual {v0, v3, v1}, Lkl/ime/oh/V$V1;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_2
    return-void
.end method

.method ds()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 3145
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 3147
    invoke-static {v0}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    :cond_0
    return-void
.end method

.method public dt(Landroid/graphics/Canvas;Ljava/lang/CharSequence;Landroid/graphics/RectF;Landroid/graphics/Paint;FFF)V
    .locals 1

    :try_start_0
    sget-object v0, Lkl/ime/oh/V;->tv:Landroid/widget/TextView;

    .line 382
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p2, Lkl/ime/oh/V;->tv:Landroid/widget/TextView;

    .line 383
    invoke-virtual {p4}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object p2, Lkl/ime/oh/V;->tv:Landroid/widget/TextView;

    .line 385
    invoke-virtual {p4}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 387
    invoke-virtual {p4}, Landroid/graphics/Paint;->getTextSize()F

    move-result p2

    mul-float p2, p2, p5

    sget-object p4, Lkl/ime/oh/V;->tv:Landroid/widget/TextView;

    const/4 p5, 0x0

    .line 389
    invoke-virtual {p4, p5, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 393
    iget p2, p3, Landroid/graphics/RectF;->left:F

    add-float/2addr p2, p6

    .line 394
    iget p4, p3, Landroid/graphics/RectF;->top:F

    add-float/2addr p4, p7

    sget-object p5, Lkl/ime/oh/V;->tv:Landroid/widget/TextView;

    float-to-int p6, p2

    float-to-int p7, p4

    .line 395
    iget v0, p3, Landroid/graphics/RectF;->right:F

    float-to-int v0, v0

    iget p3, p3, Landroid/graphics/RectF;->bottom:F

    float-to-int p3, p3

    add-int/lit8 p3, p3, 0x64

    invoke-virtual {p5, p6, p7, v0, p3}, Landroid/widget/TextView;->layout(IIII)V

    .line 396
    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->translate(FF)V

    sget-object p3, Lkl/ime/oh/V;->tv:Landroid/widget/TextView;

    .line 397
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->draw(Landroid/graphics/Canvas;)V

    neg-float p2, p2

    neg-float p3, p4

    .line 398
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 400
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method

.method fsk()Ljava/lang/String;
    .locals 2

    .line 927
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "V.fs"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method gc()V
    .locals 6

    iget-object v0, p0, Lkl/ime/oh/V;->co:[I

    iget v1, p0, Lkl/ime/oh/V;->ci:I

    .line 1514
    aget v0, v0, v1

    iget-object v1, p0, Lkl/ime/oh/V;->cc:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    const-wide v2, -0x100000000L

    int-to-long v4, v0

    or-long/2addr v2, v4

    .line 1515
    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    and-int/lit16 v1, v0, 0xff

    iput v1, p0, Lkl/ime/oh/V;->b:I

    ushr-int/lit8 v1, v0, 0x8

    and-int/lit16 v1, v1, 0xff

    iput v1, p0, Lkl/ime/oh/V;->g1:I

    ushr-int/lit8 v1, v0, 0x10

    and-int/lit16 v1, v1, 0xff

    iput v1, p0, Lkl/ime/oh/V;->r:I

    ushr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lkl/ime/oh/V;->o:I

    return-void
.end method

.method public hb()Z
    .locals 3

    .line 3000
    invoke-virtual {p0}, Lkl/ime/oh/V;->dbw()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p0, Lkl/ime/oh/V;->v:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 3007
    invoke-virtual {p0}, Lkl/ime/oh/V;->d()V

    .line 3008
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0, v2}, Lkl/ime/oh/I;->requestHideSelf(I)V

    iput-boolean v2, p0, Lkl/ime/oh/V;->v:Z

    return v1

    .line 3014
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->scv:Z

    if-eqz v0, :cond_2

    .line 3016
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0, v2}, Lkl/ime/oh/I;->scv(Z)V

    return v1

    :cond_2
    return v2
.end method

.method hd()V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/V;->hz:[Ljava/lang/CharSequence;

    .line 1140
    new-instance v1, Lkl/ime/oh/V$2;

    invoke-direct {v1, p0}, Lkl/ime/oh/V$2;-><init>(Lkl/ime/oh/V;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0, v1}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method ho()V
    .locals 3

    :try_start_0
    const-string v0, "Hangouts Easter Eggs"

    .line 1421
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 1422
    invoke-virtual {v1}, Lkl/ime/oh/I;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lkl/ime/oh/R$array;->ho:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lkl/ime/oh/V$10;

    invoke-direct {v2, p0}, Lkl/ime/oh/V$10;-><init>(Lkl/ime/oh/V;)V

    .line 1421
    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public is()Z
    .locals 1

    iget-boolean v0, p0, Lkl/ime/oh/V;->v:Z

    return v0
.end method

.method public iv()V
    .locals 1

    iget v0, p0, Lkl/ime/oh/V;->ivc:I

    add-int/lit8 v0, v0, 0x5

    iput v0, p0, Lkl/ime/oh/V;->ivc:I

    iget-object v0, p0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    .line 3090
    invoke-virtual {v0}, Lkl/ime/oh/V$V1;->postInvalidate()V

    iget-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 3092
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    .line 3094
    invoke-virtual {v0}, Lkl/ime/oh/V$PV;->postInvalidate()V

    return-void
.end method

.method public ls()V
    .locals 7

    .line 470
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    mul-int/lit16 v0, v0, 0x320

    div-int/lit16 v0, v0, 0xf0

    iput v0, p0, Lkl/ime/oh/V;->mW:I

    mul-int/lit8 v0, v0, 0x7

    .line 478
    div-int/lit8 v0, v0, 0xa

    iput v0, p0, Lkl/ime/oh/V;->mH:I

    .line 482
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, p0, Lkl/ime/oh/V;->mW:I

    sget v2, Lkl/ime/oh/V;->mt:I

    mul-int v1, v1, v2

    div-int/lit16 v1, v1, 0xfa

    iput v1, v0, Lkl/ime/oh/K;->kthw:I

    .line 486
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, p0, Lkl/ime/oh/V;->mH:I

    mul-int v1, v1, v1

    div-int/lit8 v1, v1, 0x50

    iput v1, v0, Lkl/ime/oh/K;->thc:I

    iget v0, p0, Lkl/ime/oh/V;->mW:I

    mul-int/lit8 v0, v0, 0x3

    .line 490
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 v1, v1, 0x2

    if-gt v0, v1, :cond_0

    sget-boolean v0, Lkl/ime/oh/V;->fd:Z

    if-nez v0, :cond_1

    .line 491
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v0, p0, Lkl/ime/oh/V;->mW:I

    mul-int/lit8 v0, v0, 0x7

    .line 492
    div-int/lit8 v0, v0, 0xa

    iput v0, p0, Lkl/ime/oh/V;->mH:I

    :cond_1
    iget v0, p0, Lkl/ime/oh/V;->mH:I

    mul-int/lit8 v0, v0, 0x3

    .line 495
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/lit8 v1, v1, 0x2

    if-le v0, v1, :cond_2

    .line 496
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0x3

    iput v0, p0, Lkl/ime/oh/V;->mH:I

    .line 519
    :cond_2
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const/4 v1, 0x5

    iput v1, v0, Lkl/ime/oh/K;->gw:I

    .line 520
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const/16 v1, 0x1e

    iput v1, v0, Lkl/ime/oh/K;->gh:I

    .line 526
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, p0, Lkl/ime/oh/V;->mW:I

    sub-int/2addr v0, v1

    iput v0, p0, Lkl/ime/oh/V;->mX:I

    .line 529
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v1, p0, Lkl/ime/oh/V;->mH:I

    sub-int/2addr v0, v1

    iput v0, p0, Lkl/ime/oh/V;->mY:I

    iget v1, p0, Lkl/ime/oh/V;->mX:I

    iget v2, p0, Lkl/ime/oh/V;->mW:I

    .line 530
    div-int/lit8 v2, v2, 0x4

    if-le v1, v2, :cond_3

    .line 532
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v1, v1, 0xc

    sub-int/2addr v0, v1

    iput v0, p0, Lkl/ime/oh/V;->mY:I

    .line 557
    :cond_3
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->sp:Landroid/content/SharedPreferences;

    .line 569
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.W"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lkl/ime/oh/V;->mW:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lkl/ime/oh/V;->mW:I

    .line 570
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.H"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lkl/ime/oh/V;->mH:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lkl/ime/oh/V;->mH:I

    .line 571
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.X"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lkl/ime/oh/V;->mX:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lkl/ime/oh/V;->mX:I

    .line 572
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.Y"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lkl/ime/oh/V;->mY:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lkl/ime/oh/V;->mY:I

    iget v1, p0, Lkl/ime/oh/V;->mW:I

    .line 587
    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v1, v2, :cond_5

    .line 588
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lkl/ime/oh/V;->mW:I

    mul-int/lit8 v1, v1, 0x9

    .line 590
    div-int/lit8 v1, v1, 0xa

    .line 591
    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v1, v2, :cond_4

    .line 592
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x3

    :cond_4
    iget v2, p0, Lkl/ime/oh/V;->mY:I

    iget v3, p0, Lkl/ime/oh/V;->mH:I

    sub-int/2addr v3, v1

    add-int/2addr v2, v3

    iput v2, p0, Lkl/ime/oh/V;->mY:I

    iput v1, p0, Lkl/ime/oh/V;->mH:I

    .line 599
    :cond_5
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lkl/ime/oh/V;->mH:I

    if-le v2, v1, :cond_6

    iput v1, p0, Lkl/ime/oh/V;->mH:I

    goto :goto_0

    .line 604
    :cond_6
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v1, v1, 0x9

    if-ge v2, v1, :cond_7

    .line 605
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v1, v1, 0x9

    iput v1, p0, Lkl/ime/oh/V;->mH:I

    .line 613
    :cond_7
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.bh"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lkl/ime/oh/V;->bh:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lkl/ime/oh/V;->bh:I

    .line 614
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.bm"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lkl/ime/oh/V;->bm:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lkl/ime/oh/V;->bm:I

    .line 615
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.brh"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lkl/ime/oh/V;->brh:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lkl/ime/oh/V;->brh:I

    .line 616
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.tm"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lkl/ime/oh/V;->tm:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lkl/ime/oh/V;->tm:I

    .line 618
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "K.th"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x28

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lkl/ime/oh/K;->th1:I

    .line 619
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "K.pd"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lkl/ime/oh/K;->pd:I

    .line 623
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "K.gw"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v4, v4, Lkl/ime/oh/K;->gw:I

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lkl/ime/oh/K;->gw:I

    .line 624
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "K.gh"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v4, v4, Lkl/ime/oh/K;->gh:I

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lkl/ime/oh/K;->gh:I

    .line 628
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v2, v2, Lkl/ime/oh/K;->sal1:Z

    const-string v4, "K.sal"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v1, Lkl/ime/oh/K;->sal1:Z

    .line 629
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v2, v2, Lkl/ime/oh/K;->ls:Z

    const-string v4, "K.ls"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v1, Lkl/ime/oh/K;->ls:Z

    .line 630
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v2, v2, Lkl/ime/oh/K;->auc:Z

    const-string v4, "K.au"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v1, Lkl/ime/oh/K;->auc:Z

    const-string v1, "V.FB"

    sget-boolean v2, Lkl/ime/oh/V;->fb:Z

    .line 631
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lkl/ime/oh/V;->fb:Z

    sget-object v2, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    .line 632
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    sget-object v1, Lkl/ime/oh/V;->p2:Landroid/graphics/Paint;

    .line 633
    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 637
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "K.rx"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v4, v4, Lkl/ime/oh/K;->rx:F

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iput v2, v1, Lkl/ime/oh/K;->rx:F

    .line 638
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->ra:[I

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->ra:[I

    aget v2, v2, v3

    const-string v4, "K.ra"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    aput v2, v1, v3

    const/4 v1, 0x0

    .line 640
    :goto_1
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->ra:[I

    array-length v2, v2

    if-ge v1, v2, :cond_8

    .line 641
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->ra:[I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v6, v6, Lkl/ime/oh/K;->ra:[I

    aget v6, v6, v1

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    aput v5, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 645
    :cond_8
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "K.fs"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v4, v4, Lkl/ime/oh/K;->fs:I

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lkl/ime/oh/K;->fs:I

    .line 646
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "K.fs2"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v4, v4, Lkl/ime/oh/K;->fs2:I

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lkl/ime/oh/K;->fs2:I

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lkl/ime/oh/V;->co:[I

    .line 650
    array-length v4, v2

    if-ge v1, v4, :cond_9

    .line 651
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "V.co"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lkl/ime/oh/V;->co:[I

    aget v5, v5, v1

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    aput v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_9
    iget v1, p0, Lkl/ime/oh/V;->mM:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_a

    const/4 v3, 0x1

    :cond_a
    iput-boolean v3, p0, Lkl/ime/oh/V;->wp:Z

    .line 659
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V.WP"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p0, Lkl/ime/oh/V;->wp:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lkl/ime/oh/V;->wp:Z

    if-eqz v0, :cond_b

    .line 660
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    if-nez v0, :cond_b

    .line 661
    invoke-direct {p0}, Lkl/ime/oh/V;->lbm()V

    :cond_b
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->forceSync(Lkl/ime/oh/V;)V

    return-void
.end method

.method md()I
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    if-nez v0, :cond_0

    const/16 v0, 0xa

    goto :goto_0

    :cond_0
    const/16 v0, 0xc8

    .line 2744
    :goto_0
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    mul-int v0, v0, v1

    div-int/lit16 v0, v0, 0x960

    return v0
.end method

.method md(Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    invoke-static/range {p0 .. p4}, Lkl/ime/go/GOKSettingsUI;->showMaterialKeyboardMenu(Lkl/ime/oh/V;Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    .line 1901
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p0, v0, p1, p2, p3}, Lkl/ime/oh/V;->md(Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public osX()I
    .locals 3

    .line 1035
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v0, v0, Lkl/ime/oh/K;->pd:I

    iget v1, p0, Lkl/ime/oh/V;->mW:I

    mul-int v0, v0, v1

    div-int/lit16 v0, v0, 0x190

    add-int/lit8 v1, v1, 0xa

    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v1, v2, :cond_0

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->gw:I

    shr-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget v1, p0, Lkl/ime/oh/V;->mH:I

    div-int/lit8 v1, v1, 0x1e

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public osY()I
    .locals 2

    iget v0, p0, Lkl/ime/oh/V;->mH:I

    mul-int/lit8 v0, v0, 0x2

    iget v1, p0, Lkl/ime/oh/V;->bh:I

    mul-int v0, v0, v1

    .line 1030
    div-int/lit16 v0, v0, 0x226

    return v0
.end method

.method public pd()V
    .locals 3

    .line 3187
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v1, Lkl/ime/oh/R$layout;->pd:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 3188
    sget v1, Lkl/ime/oh/R$id;->i1:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->p:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3189
    sget v1, Lkl/ime/oh/R$id;->i2:I

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v2, v2, Lkl/ime/oh/K;->sm:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3190
    sget v1, Lkl/ime/oh/R$id;->i3:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->nwp:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3191
    sget v1, Lkl/ime/oh/R$id;->i4:I

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v2, v2, Lkl/ime/oh/I;->clc:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3194
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v2, Lkl/ime/oh/R$string;->tp:I

    invoke-virtual {v1, v2}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lkl/ime/oh/V$15;

    invoke-direct {v2, p0, v0}, Lkl/ime/oh/V$15;-><init>(Lkl/ime/oh/V;Landroid/view/View;)V

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/V;->cd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public res()V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/V;->bak:Ljava/lang/String;

    .line 2122
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkl/ime/oh/IESet;->parse(Ljava/lang/String;Landroid/content/Context;Z)Ljava/lang/String;

    .line 2124
    invoke-virtual {p0}, Lkl/ime/oh/V;->ls()V

    iget v0, p0, Lkl/ime/oh/V;->bakH:I

    iput v0, p0, Lkl/ime/oh/V;->mH:I

    iget v0, p0, Lkl/ime/oh/V;->bakW:I

    iput v0, p0, Lkl/ime/oh/V;->mW:I

    .line 2128
    invoke-virtual {p0}, Lkl/ime/oh/V;->us()V

    return-void
.end method

.method s()V
    .locals 1

    :try_start_0
    iget-boolean v0, p0, Lkl/ime/oh/V;->ready:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lkl/ime/oh/V;->v:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 1827
    :cond_0
    invoke-direct {p0}, Lkl/ime/oh/V;->sw()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    .line 1830
    invoke-static {v0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method public set([I)V
    .locals 3

    .line 2142
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const/16 v1, 0xa

    iput v1, v0, Lkl/ime/oh/K;->gw:I

    .line 2143
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const/16 v1, 0xf

    iput v1, v0, Lkl/ime/oh/K;->gh:I

    .line 2144
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const/high16 v1, 0x41b80000    # 23.0f

    iput v1, v0, Lkl/ime/oh/K;->rx:F

    .line 2145
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    const/4 v0, 0x0

    sput-boolean v0, Lkl/ime/oh/V;->fb:Z

    const/4 v1, 0x0

    .line 2146
    :goto_0
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->ra:[I

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 2147
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->ra:[I

    aput v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget-object v1, p0, Lkl/ime/oh/V;->co:[I

    .line 2149
    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 2150
    aget v2, p1, v0

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->forceSync(Lkl/ime/oh/V;)V

    return-void
.end method

.method public set([III)V
    .locals 0

    .line 2133
    invoke-virtual {p0, p1}, Lkl/ime/oh/V;->set([I)V

    iput p2, p0, Lkl/ime/oh/V;->mH:I

    iput p3, p0, Lkl/ime/oh/V;->mW:I

    .line 2137
    invoke-virtual {p0}, Lkl/ime/oh/V;->us()V

    return-void
.end method

.method public skc()V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 2085
    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/V;->skc(II)V

    const/4 v0, 0x2

    const/4 v1, 0x4

    .line 2086
    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/V;->skc(II)V

    const/4 v0, 0x6

    const/16 v1, 0x8

    .line 2087
    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/V;->skc(II)V

    const/4 v2, 0x7

    const/16 v3, 0x9

    .line 2088
    invoke-virtual {p0, v2, v3}, Lkl/ime/oh/V;->skc(II)V

    .line 2089
    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/V;->skc(II)V

    const/16 v0, 0xe

    const/16 v1, 0xf

    .line 2090
    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/V;->skc(II)V

    .line 2091
    invoke-virtual {p0}, Lkl/ime/oh/V;->ss()V

    .line 2092
    invoke-virtual {p0}, Lkl/ime/oh/V;->iv()V

    return-void
.end method

.method skc(II)V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/V;->co:[I

    .line 2096
    aget v1, v0, p1

    .line 2097
    aget v2, v0, p2

    aput v2, v0, p1

    .line 2098
    aput v1, v0, p2

    return-void
.end method

.method public snap()V
    .locals 6

    .line 902
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    invoke-virtual {v0}, Lkl/ime/oh/K$D1;->rs1()V

    .line 904
    invoke-virtual {p0}, Lkl/ime/oh/V;->snap1()V

    iget v0, p0, Lkl/ime/oh/V;->mM:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 905
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v3, v3, Lkl/ime/oh/V;->mH:I

    sub-int/2addr v0, v3

    mul-int/lit16 v0, v0, 0xf0

    sget-object v3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v3, v3, Landroid/util/DisplayMetrics;->densityDpi:I

    mul-int/lit16 v3, v3, 0xc8

    if-ge v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 910
    :goto_0
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v4, v4, Lkl/ime/oh/I;->wb:Z

    if-nez v4, :cond_1

    sget-object v4, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {p0}, Lkl/ime/oh/V;->fsk()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v0}, Lkl/ime/oh/S;->g(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    iput-boolean v1, v3, Lkl/ime/oh/I;->fs:Z

    .line 912
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->updateFullscreenMode()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 914
    invoke-static {v0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    :goto_1
    iget-object v0, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    .line 918
    invoke-virtual {v0}, Lkl/ime/oh/V$PV;->swp()V

    iget-object v0, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    .line 919
    invoke-virtual {v0}, Lkl/ime/oh/V$PV;->requestLayout()V

    .line 920
    sget-object v0, Lkl/ime/oh/M;->dv:Lkl/ime/oh/M$DV;

    invoke-virtual {v0}, Lkl/ime/oh/M$DV;->requestLayout()V

    return-void
.end method

.method public snap1()V
    .locals 5

    iget v0, p0, Lkl/ime/oh/V;->mH:I

    .line 801
    div-int/lit16 v0, v0, 0x3e8

    iget v1, p0, Lkl/ime/oh/V;->mW:I

    .line 802
    div-int/lit8 v1, v1, 0x32

    const/4 v3, 0x0

    sget-boolean v2, Lkl/ime/oh/V;->fd:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget v2, p0, Lkl/ime/oh/V;->mY:I

    if-ge v2, v0, :cond_1

    iput v3, p0, Lkl/ime/oh/V;->mY:I

    :cond_1
    iget v2, p0, Lkl/ime/oh/V;->mX:I

    .line 805
    div-int/lit8 v4, v1, 0xa

    if-ge v2, v4, :cond_2

    iput v3, p0, Lkl/ime/oh/V;->mX:I

    .line 807
    .line 816
    :cond_2
    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, p0, Lkl/ime/oh/V;->mW:I

    sub-int/2addr v2, v4

    if-lez v2, :cond_3

    if-ge v2, v1, :cond_3

    add-int/2addr v4, v2

    iput v4, p0, Lkl/ime/oh/V;->mW:I

    .line 821
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, p0, Lkl/ime/oh/V;->mW:I

    sub-int v2, v1, v2

    .line 827
    :cond_3
    sget-boolean v1, Lkl/ime/oh/V;->fd:Z

    if-nez v1, :cond_4

    .line 833
    invoke-direct {p0}, Lkl/ime/oh/V;->fd()V

    .line 846
    .line 852
    :cond_4
    :goto_0
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lkl/ime/oh/V;->mY:I

    iget v4, p0, Lkl/ime/oh/V;->mH:I

    add-int/2addr v4, v2

    sub-int/2addr v1, v4

    iput v3, p0, Lkl/ime/oh/V;->mM:I

    if-le v1, v0, :cond_5

    sget-boolean v0, Lkl/ime/oh/V;->fd:Z

    if-nez v0, :cond_6

    :cond_5
    iget-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    if-nez v0, :cond_6

    add-int/2addr v2, v1

    iput v2, p0, Lkl/ime/oh/V;->mY:I

    const/4 v0, 0x1

    iput v0, p0, Lkl/ime/oh/V;->mM:I

    .line 882
    :cond_6
    invoke-virtual {p0}, Lkl/ime/oh/V;->us()V

    return-void
.end method

.method public ss()V
    .locals 19

    move-object/from16 v1, p0

    const-string v0, "K.fs2"

    const-string v2, "K.fs"

    const-string v3, "K.rx"

    const-string v4, "K.gh"

    const-string v5, "K.gw"

    const-string v6, "K.pd"

    const-string v7, "K.th"

    const-string v8, "V.tm"

    const-string v9, "V.brh"

    const-string v10, "V.bm"

    const-string v11, "V.bh"

    const-string v12, "V.WP"

    const-string v13, "V.Y"

    const-string v14, "V.X"

    const-string v15, "V.H"

    move-object/from16 v16, v0

    const-string v0, "V.W"

    .line 412
    :try_start_0
    sget-object v17, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    move-object/from16 v18, v2

    invoke-virtual/range {v17 .. v17}, Lkl/ime/oh/S;->spe()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    move-object/from16 v17, v3

    .line 413
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lkl/ime/oh/V;->mW:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lkl/ime/oh/V;->mH:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 415
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lkl/ime/oh/V;->mX:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 416
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lkl/ime/oh/V;->mY:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "K.sal"

    .line 427
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v3, v3, Lkl/ime/oh/K;->sal1:Z

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, "K.ls"

    .line 428
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v3, v3, Lkl/ime/oh/K;->ls:Z

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, "K.au"

    .line 429
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v3, v3, Lkl/ime/oh/K;->auc:Z

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v3, v1, Lkl/ime/oh/V;->wp:Z

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, "K.ss1"

    .line 431
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v3, v3, Lkl/ime/oh/K;->sh:Z

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, "V.FB"

    sget-boolean v3, Lkl/ime/oh/V;->fb:Z

    .line 432
    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, "V.fd"

    sget-boolean v3, Lkl/ime/oh/V;->fd:Z

    .line 433
    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, "V.ds"

    sget-boolean v3, Lkl/ime/oh/V;->ds:Z

    .line 434
    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 435
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lkl/ime/oh/V;->bh:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lkl/ime/oh/V;->bm:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lkl/ime/oh/V;->brh:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 438
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v3, v1, Lkl/ime/oh/V;->tm:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v3, v3, Lkl/ime/oh/K;->th1:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v3, v3, Lkl/ime/oh/K;->pd:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v3, v3, Lkl/ime/oh/K;->gw:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 442
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v3, v3, Lkl/ime/oh/K;->gh:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v17

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v3, v3, Lkl/ime/oh/K;->rx:F

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 445
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v18

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v3, v3, Lkl/ime/oh/K;->fs:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v16

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v3, v3, Lkl/ime/oh/K;->fs2:I

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_0
    iget-object v4, v1, Lkl/ime/oh/V;->co:[I

    .line 447
    array-length v4, v4

    if-ge v3, v4, :cond_0

    .line 448
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "V.co"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lkl/ime/oh/V;->co:[I

    aget v5, v5, v3

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 451
    :cond_0
    :goto_1
    sget-object v3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v3, v3, Lkl/ime/oh/K;->ra:[I

    array-length v3, v3

    if-ge v0, v3, :cond_1

    .line 452
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "K.ra"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->ra:[I

    aget v4, v4, v0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 455
    :cond_1
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 457
    invoke-static {v0}, Lkl/ime/oh/S;->bdb(Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method

.method public sve()V
    .locals 2

    iget v0, p0, Lkl/ime/oh/V;->mH:I

    iput v0, p0, Lkl/ime/oh/V;->bakH:I

    iget v0, p0, Lkl/ime/oh/V;->mW:I

    iput v0, p0, Lkl/ime/oh/V;->bakW:I

    const/4 v0, 0x1

    .line 2115
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {v0, v1}, Lkl/ime/oh/IESet;->stg(ZLandroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/V;->bak:Ljava/lang/String;

    return-void
.end method

.method public t()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    .line 3046
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3049
    invoke-virtual {p0}, Lkl/ime/oh/V;->d()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/V;->ready:Z

    iput-boolean v0, p0, Lkl/ime/oh/V;->v:Z

    const/4 v0, 0x0

    iput v0, p0, Lkl/ime/oh/V;->mM:I

    .line 3060
    invoke-virtual {p0}, Lkl/ime/oh/V;->s()V

    .line 3062
    invoke-virtual {p0}, Lkl/ime/oh/V;->snap()V

    :goto_0
    return-void
.end method

.method td(II)V
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/V;->td:[Ljava/lang/CharSequence;

    .line 1187
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v2, Lkl/ime/oh/R$string;->tr:I

    invoke-virtual {v1, v2}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 1188
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v1, Lkl/ime/oh/R$string;->tt:I

    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lkl/ime/oh/V;->td:[Ljava/lang/CharSequence;

    new-instance v2, Lkl/ime/oh/V$3;

    invoke-direct {v2, p0, p1, p2}, Lkl/ime/oh/V$3;-><init>(Lkl/ime/oh/V;II)V

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public te(Landroid/view/MotionEvent;ZI)Z
    .locals 6

    .line 1053
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 1054
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 1055
    invoke-virtual {p0}, Lkl/ime/oh/V;->osY()I

    move-result v2

    iget v3, p0, Lkl/ime/oh/V;->mW:I

    .line 1057
    div-int/lit8 v3, v3, 0xa

    if-ge v3, v2, :cond_0

    move v3, v2

    :cond_0
    sget-boolean v4, Lkl/ime/oh/V;->ds:Z

    const/4 v5, 0x1

    if-eqz v4, :cond_3

    if-eqz p2, :cond_3

    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    if-eqz p2, :cond_1

    iget-boolean v4, p2, Lkl/ime/oh/C;->sdi:Z

    if-eqz v4, :cond_1

    iget-boolean v4, p2, Lkl/ime/oh/C;->emj:Z

    if-nez v4, :cond_1

    invoke-virtual {p2}, Lkl/ime/oh/C;->bu()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lkl/ime/oh/V;->ps:Lkl/ime/oh/V$PS;

    iget-byte p2, p2, Lkl/ime/oh/V$PS;->d:B

    if-gtz p2, :cond_1

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lkl/ime/oh/V;->ps:Lkl/ime/oh/V$PS;

    .line 1060
    iget-byte p2, p2, Lkl/ime/oh/V$PS;->d:B

    if-gtz p2, :cond_2

    int-to-float p2, v3

    cmpg-float v3, v0, p2

    if-gez v3, :cond_3

    cmpg-float p2, v1, p2

    if-gez p2, :cond_3

    :cond_2
    iget-object p2, p0, Lkl/ime/oh/V;->ps:Lkl/ime/oh/V$PS;

    .line 1061
    invoke-virtual {p2, p1, p3}, Lkl/ime/oh/V$PS;->te(Landroid/view/MotionEvent;I)Z

    move-result p2

    if-eqz p2, :cond_3

    return v5

    .line 1067
    :cond_3
    :goto_0
    invoke-static {}, Lkl/ime/go/CalcEngine;->isActive()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-static {p1}, Lkl/ime/go/CalcEngine;->handleRow0Touch(Landroid/view/MotionEvent;)Z

    move-result p2

    if-eqz p2, :cond_4

    return v5

    :cond_4
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    if-eqz p2, :cond_5

    iget-object p3, p2, Lkl/ime/oh/C;->cm:Lkl/ime/oh/CM;

    if-eqz p3, :cond_5

    invoke-static {p0, p2, p1}, Lkl/ime/go/GOKSettingsUI;->handleNonPopupClipboardTouch(Ljava/lang/Object;Ljava/lang/Object;Landroid/view/MotionEvent;)Z

    move-result p2

    if-eqz p2, :cond_5

    return v5

    :cond_5
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p2}, Lkl/ime/oh/C;->bu()Z

    move-result p2

    if-eqz p2, :cond_6

    iget p2, p0, Lkl/ime/oh/V;->mH:I

    sget-object p3, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p3}, Lkl/ime/oh/K;->brh()I

    move-result p3

    sub-int/2addr p2, p3

    int-to-float p2, p2

    cmpg-float p2, v0, p2

    if-ltz p2, :cond_7

    :cond_6
    int-to-float p2, v2

    cmpg-float p2, v0, p2

    if-gez p2, :cond_8

    sget-object p2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p2}, Lkl/ime/oh/K;->bu()Z

    move-result p2

    if-nez p2, :cond_8

    .line 1069
    :cond_7
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p2, p1}, Lkl/ime/oh/C;->te(Landroid/view/MotionEvent;)V

    return v5

    .line 1072
    :cond_8
    sget-object p2, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object p2, p2, Lkl/ime/oh/C;->te:Lkl/ime/oh/C$TE1;

    const/4 p3, -0x1

    iput p3, p2, Lkl/ime/oh/C$TE1;->y1:I

    .line 1074
    sget-object p2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p2, p2, Lkl/ime/oh/K;->ks:Lkl/ime/oh/K$KS;

    invoke-virtual {p2}, Lkl/ime/oh/K$KS;->rs()V

    .line 1075
    invoke-virtual {p0}, Lkl/ime/oh/V;->osX()I

    move-result p2

    neg-int p2, p2

    int-to-float p2, p2

    neg-int p3, v2

    int-to-float p3, p3

    invoke-virtual {p1, p2, p3}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 1076
    sget-object p2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p2, p1}, Lkl/ime/oh/K;->te(Landroid/view/MotionEvent;)V

    return v5
.end method

.method thm()V
    .locals 1

    .line 1347
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {v0}, Lkl/ime/oh/V;->thm(Landroid/content/Context;)V

    return-void
.end method

.method thm1()V
    .locals 3

    .line 1358
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v1, Lkl/ime/oh/R$string;->thm:I

    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 1359
    invoke-virtual {v1}, Lkl/ime/oh/I;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lkl/ime/oh/R$array;->thm:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lkl/ime/oh/V$9;

    invoke-direct {v2, p0}, Lkl/ime/oh/V$9;-><init>(Lkl/ime/oh/V;)V

    .line 1358
    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/V;->md(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public ts()V
    .locals 4

    iget v0, p0, Lkl/ime/oh/V;->mM:I

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    iget-object v2, p0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    .line 3114
    iput-boolean v1, v2, Lkl/ime/oh/V$V1;->r:Z

    .line 3115
    new-instance v1, Landroid/widget/PopupWindow;

    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-direct {v1, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    .line 3117
    new-instance v1, Lkl/ime/oh/V$V1;

    invoke-direct {v1, p0}, Lkl/ime/oh/V$V1;-><init>(Lkl/ime/oh/V;)V

    iget-object v2, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    .line 3118
    invoke-direct {p0, v2, v1}, Lkl/ime/oh/V;->iPW(Landroid/widget/PopupWindow;Landroid/view/View;)V

    goto :goto_1

    .line 3126
    :cond_2
    invoke-virtual {p0}, Lkl/ime/oh/V;->ds()V

    iget v2, p0, Lkl/ime/oh/V;->mM:I

    if-ne v2, v1, :cond_3

    iget v1, p0, Lkl/ime/oh/V;->mX:I

    if-nez v1, :cond_3

    .line 3130
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lkl/ime/oh/V;->mW:I

    .line 3131
    invoke-virtual {p0}, Lkl/ime/oh/V;->us()V

    .line 3135
    :cond_3
    :goto_1
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "V.sm"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lkl/ime/oh/S;->s(Ljava/lang/String;Z)V

    .line 3136
    invoke-virtual {p0}, Lkl/ime/oh/V;->update()V

    return-void
.end method

.method public update()V
    .locals 6

    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->sync(Lkl/ime/oh/V;)V

    iget-boolean v0, p0, Lkl/ime/oh/V;->v:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    if-nez v0, :cond_1

    .line 736
    new-instance v0, Landroid/widget/PopupWindow;

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-direct {v0, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    iget-object v1, p0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    .line 738
    invoke-direct {p0, v0, v1}, Lkl/ime/oh/V;->iPW(Landroid/widget/PopupWindow;Landroid/view/View;)V

    :cond_1
    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    .line 745
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    iget-object v2, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {v0, v2, v1, v1, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    :cond_2
    # 0.1.4c: clamp floatable position fully on screen
    sget-boolean v0, Lkl/ime/oh/V;->fd:Z
    if-eqz v0, :gok_clamp_done
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;
    if-eqz v0, :gok_clamp_done
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v2, p0, Lkl/ime/oh/V;->mW:I
    sub-int/2addr v1, v2
    iget v2, p0, Lkl/ime/oh/V;->mX:I
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I
    move-result v2
    const/4 v1, 0x0
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, p0, Lkl/ime/oh/V;->mX:I
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v2, p0, Lkl/ime/oh/V;->mH:I
    sub-int/2addr v1, v2
    invoke-static {}, Lkl/ime/go/ModernKit;->gokHandleHeightPx()I
    move-result v2
    sub-int/2addr v1, v2
    iget v2, p0, Lkl/ime/oh/V;->mY:I
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I
    move-result v2
    const/4 v1, 0x0
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, p0, Lkl/ime/oh/V;->mY:I
    :gok_clamp_done
    iget v0, p0, Lkl/ime/oh/V;->mY:I

    .line 747
    invoke-static {}, Lkl/ime/oh/M;->nbh()I

    move-result v2

    sub-int/2addr v0, v2

    iget-object v2, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    if-nez v2, :cond_5

    iget v1, p0, Lkl/ime/oh/V;->mM:I

    if-eqz v1, :cond_4

    iget-object v1, p0, Lkl/ime/oh/V;->ps:Lkl/ime/oh/V$PS;

    .line 755
    iget-byte v1, v1, Lkl/ime/oh/V$PS;->d:B

    if-gtz v1, :cond_4

    invoke-direct {p0}, Lkl/ime/oh/V;->pm()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    const/4 v2, 0x1

    goto :goto_1

    :cond_4
    :goto_0
    iget v1, p0, Lkl/ime/oh/V;->mW:I

    iget v2, p0, Lkl/ime/oh/V;->mH:I

    .line 760
    sget-object v3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2
    invoke-static {}, Lkl/ime/go/ModernKit;->gokHandleHeightPx()I
    move-result v3
    add-int/2addr v2, v3

    :goto_1
    iget-object v3, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    iget v4, p0, Lkl/ime/oh/V;->mX:I

    .line 764
    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/widget/PopupWindow;->update(IIII)V

    goto :goto_2

    :cond_5
    iget-object v3, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    .line 767
    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    iget v2, p0, Lkl/ime/oh/V;->mW:I

    mul-int/lit8 v2, v2, 0x4

    .line 768
    sget-object v3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 v3, v3, 0x3

    if-le v2, v3, :cond_6

    .line 769
    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 v2, v2, 0x3

    div-int/lit8 v2, v2, 0x4

    iput v2, p0, Lkl/ime/oh/V;->mW:I

    .line 770
    invoke-virtual {p0}, Lkl/ime/oh/V;->us()V

    :cond_6
    iget v2, p0, Lkl/ime/oh/V;->mW:I

    mul-int/lit8 v2, v2, 0x11

    .line 772
    div-int/lit8 v2, v2, 0x1e

    iget-object v3, p0, Lkl/ime/oh/V;->mPW:Landroid/widget/PopupWindow;

    .line 773
    sget-object v4, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v4, v2

    iget v5, p0, Lkl/ime/oh/V;->mH:I

    invoke-virtual {v3, v4, v0, v2, v5}, Landroid/widget/PopupWindow;->update(IIII)V

    iget-object v3, p0, Lkl/ime/oh/V;->mPW2:Landroid/widget/PopupWindow;

    iget v4, p0, Lkl/ime/oh/V;->mH:I

    .line 774
    invoke-virtual {v3, v1, v0, v2, v4}, Landroid/widget/PopupWindow;->update(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 781
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public us()V
    .locals 7

    .line 689
    invoke-virtual {p0}, Lkl/ime/oh/V;->osX()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lkl/ime/oh/V;->r2:Landroid/graphics/Rect;

    .line 691
    invoke-virtual {v1}, Landroid/graphics/Rect;->setEmpty()V

    .line 693
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v1, v1, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 694
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v1, v1, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 695
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v3, v3, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    iget-object v4, p0, Lkl/ime/oh/V;->r2:Landroid/graphics/Rect;

    iget v5, p0, Lkl/ime/oh/V;->mW:I

    .line 696
    iput v5, v4, Landroid/graphics/Rect;->right:I

    iget v4, p0, Lkl/ime/oh/V;->mW:I

    mul-int v3, v3, v4

    .line 697
    div-int/2addr v3, v1

    iget-object v1, p0, Lkl/ime/oh/V;->r2:Landroid/graphics/Rect;

    .line 698
    iput v3, v1, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lkl/ime/oh/V;->mH:I

    sub-int/2addr v1, v3

    .line 700
    div-int/lit8 v3, v1, 0x2

    if-lez v3, :cond_0

    iget-object v3, p0, Lkl/ime/oh/V;->r2:Landroid/graphics/Rect;

    .line 702
    iget v4, v3, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v1

    iput v4, v3, Landroid/graphics/Rect;->left:I

    iget-object v3, p0, Lkl/ime/oh/V;->r2:Landroid/graphics/Rect;

    .line 703
    iget v4, v3, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v1

    iput v4, v3, Landroid/graphics/Rect;->right:I

    iget-object v3, p0, Lkl/ime/oh/V;->r2:Landroid/graphics/Rect;

    .line 705
    iget v4, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v4, v1

    iput v4, v3, Landroid/graphics/Rect;->bottom:I

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/V;->r2:Landroid/graphics/Rect;

    .line 707
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Rect;->offset(II)V

    .line 717
    :cond_1
    :goto_0
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v3, p0, Lkl/ime/oh/V;->mH:I

    div-int/lit8 v3, v3, 0x3

    iput v3, v1, Lkl/ime/oh/K;->po:I

    .line 719
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v3, p0, Lkl/ime/oh/V;->mW:I

    sub-int/2addr v3, v0

    iget v0, p0, Lkl/ime/oh/V;->mH:I

    invoke-virtual {p0}, Lkl/ime/oh/V;->osY()I

    move-result v4

    sub-int/2addr v0, v4

    iget v4, p0, Lkl/ime/oh/V;->bm:I

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x23

    if-lt v5, v6, :cond_2

    const/16 v2, 0x1e

    :cond_2
    add-int/2addr v4, v2

    mul-int/lit8 v4, v4, 0x50

    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    mul-int v4, v4, v2

    div-int/lit16 v4, v4, 0x5dc0

    # 0.1.3f: the navigation IME is ignored entirely. No insets are
    # read and no window lift is subtracted; the bottom gap is the
    # Bottom Margin value plus the landscape offset, from the bottom
    # of the IME window as placed by the system (pre-nav-IME style).
    # 0.1.3c: read orientation directly from DisplayMetrics here, not
    # from the cached V.m suffix. The 0.1.3b 56dp floor sat above the
    # whole Bottom Margin slider range (max 100 -> about 53dp), so the
    # slider did nothing in landscape. A constant offset instead
    # (56dp total at the default V.bm.L=63) keeps the slider moving
    # the bottom gap one-to-one. SDK 35+ already adds 30 to V.bm
    # above, so its offset is smaller.
    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    if-eqz v2, :cond_gok_min_done

    iget v5, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v6, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, v6, :cond_gok_min_done

    iget v2, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v5, 0x16

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x23

    if-lt v6, v2, :cond_gok_offset_dpi

    const/4 v5, 0x6

    :cond_gok_offset_dpi
    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    :cond_gok_offset
    mul-int v5, v5, v2

    div-int/lit16 v5, v5, 0xa0

    add-int/2addr v4, v5

    :cond_gok_min_done
    invoke-virtual {v1, v3, v0, v4}, Lkl/ime/oh/K;->us(III)V

    return-void
.end method

.method public vd()V
    .locals 4

    .line 3437
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget v1, Lkl/ime/oh/R$layout;->vi:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 3438
    sget v1, Lkl/ime/oh/R$id;->i1:I

    sget-boolean v3, Lkl/ime/oh/V;->tlx:Z

    invoke-static {v0, v1, v3}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3439
    sget v1, Lkl/ime/oh/R$id;->i2:I

    sget-boolean v3, Lkl/ime/oh/V;->vni:Z

    invoke-static {v0, v1, v3}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3445
    new-instance v1, Lkl/ime/oh/V$21;

    invoke-direct {v1, p0, v0}, Lkl/ime/oh/V$21;-><init>(Lkl/ime/oh/V;Landroid/view/View;)V

    invoke-virtual {p0, v0, v2, v1}, Lkl/ime/oh/V;->cd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public zhpyd()V
    .locals 3

    .line 3403
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v1, v1, Lkl/ime/oh/L;->zt:I

    const/16 v2, 0x59

    if-ne v1, v2, :cond_0

    sget v1, Lkl/ime/oh/R$layout;->jyp:I

    goto :goto_0

    .line 3404
    :cond_0
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v1, v1, Lkl/ime/oh/L;->zt:I

    const/16 v2, 0x5a

    if-ne v1, v2, :cond_1

    sget v1, Lkl/ime/oh/R$layout;->zhmh:I

    goto :goto_0

    :cond_1
    sget v1, Lkl/ime/oh/R$layout;->pymh:I

    :goto_0
    const/4 v2, 0x0

    .line 3403
    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 3405
    sget v1, Lkl/ime/oh/R$id;->i1:I

    sget-boolean v2, Lkl/ime/oh/Zh;->mh:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3406
    sget v1, Lkl/ime/oh/R$id;->i2:I

    sget-boolean v2, Lkl/ime/oh/Zh;->mhNL:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3407
    sget v1, Lkl/ime/oh/R$id;->i3:I

    sget-boolean v2, Lkl/ime/oh/Zh;->mhHuF:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3408
    sget v1, Lkl/ime/oh/R$id;->i4:I

    sget-boolean v2, Lkl/ime/oh/Zh;->mhNgN:Z

    invoke-static {v0, v1, v2}, Lkl/ime/oh/V;->scb(Landroid/view/View;IZ)V

    .line 3411
    new-instance v1, Lkl/ime/oh/V$20;

    invoke-direct {v1, p0, v0}, Lkl/ime/oh/V$20;-><init>(Lkl/ime/oh/V;Landroid/view/View;)V

    const-string v2, "\u6a21\u7cca\u97f3"

    invoke-virtual {p0, v0, v2, v1}, Lkl/ime/oh/V;->cd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method
