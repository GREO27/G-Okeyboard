.class public Lkl/ime/oh/SP;
.super Landroid/app/Activity;
.source "SP.java"


# instance fields
.field private ocl:Landroid/view/View$OnClickListener;

.field private sbotl:Landroid/view/View$OnTouchListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 19
    new-instance v0, Lkl/ime/oh/SP$1;

    invoke-direct {v0, p0}, Lkl/ime/oh/SP$1;-><init>(Lkl/ime/oh/SP;)V

    iput-object v0, p0, Lkl/ime/oh/SP;->sbotl:Landroid/view/View$OnTouchListener;

    .line 30
    new-instance v0, Lkl/ime/oh/SP$2;

    invoke-direct {v0, p0}, Lkl/ime/oh/SP$2;-><init>(Lkl/ime/oh/SP;)V

    iput-object v0, p0, Lkl/ime/oh/SP;->ocl:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lkl/ime/oh/SP;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lkl/ime/oh/SP;->ci()V

    return-void
.end method

.method private ci()V
    .locals 4

    .line 114
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->gc()V

    .line 115
    sget v0, Lkl/ime/oh/R$id;->r:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->r:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl(II)V

    .line 116
    sget v0, Lkl/ime/oh/R$id;->g:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->g1:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl(II)V

    .line 117
    sget v0, Lkl/ime/oh/R$id;->b:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->b:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl(II)V

    .line 118
    sget v0, Lkl/ime/oh/R$id;->o:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->o:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl(II)V

    .line 119
    sget v0, Lkl/ime/oh/R$id;->i2:I

    invoke-direct {p0, v0}, Lkl/ime/oh/SP;->ib(I)Landroid/widget/Button;

    .line 120
    sget v0, Lkl/ime/oh/R$id;->i3:I

    invoke-direct {p0, v0}, Lkl/ime/oh/SP;->ib(I)Landroid/widget/Button;

    .line 121
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->ci:I

    const/4 v1, 0x6

    if-lt v0, v1, :cond_0

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->ci:I

    const/16 v2, 0x9

    if-gt v0, v2, :cond_0

    .line 122
    sget v0, Lkl/ime/oh/R$id;->ra:I

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->ra:[I

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v3, v3, Lkl/ime/oh/V;->ci:I

    sub-int/2addr v3, v1

    aget v1, v2, v3

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    goto :goto_0

    .line 124
    :cond_0
    sget v0, Lkl/ime/oh/R$id;->ra1:I

    invoke-virtual {p0, v0}, Lkl/ime/oh/SP;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private ib(I)Landroid/widget/Button;
    .locals 1

    .line 131
    invoke-virtual {p0, p1}, Lkl/ime/oh/SP;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iget-object v0, p0, Lkl/ime/oh/SP;->ocl:Landroid/view/View$OnClickListener;

    .line 132
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private osbcl(II)V
    .locals 0

    mul-int/lit8 p2, p2, 0x64

    .line 145
    div-int/lit16 p2, p2, 0xff

    invoke-direct {p0, p1, p2}, Lkl/ime/oh/SP;->osbcl1(II)V

    return-void
.end method

.method private osbcl1(II)V
    .locals 1

    .line 149
    invoke-virtual {p0, p1}, Lkl/ime/oh/SP;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    if-nez p1, :cond_0

    return-void

    .line 151
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->sbcl:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    iget-object v0, p0, Lkl/ime/oh/SP;->sbotl:Landroid/view/View$OnTouchListener;

    .line 152
    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 153
    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private stl()V
    .locals 3

    .line 94
    sget v0, Lkl/ime/oh/R$id;->sal:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->sal1:Z

    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/SP;->cb(IZ)V

    .line 95
    sget v0, Lkl/ime/oh/R$id;->auc:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->auc:Z

    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/SP;->cb(IZ)V

    .line 96
    sget v0, Lkl/ime/oh/R$id;->wp:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-boolean v1, v1, Lkl/ime/oh/V;->wp:Z

    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/SP;->cb(IZ)V

    .line 97
    sget v0, Lkl/ime/oh/R$id;->ss1:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-boolean v1, v1, Lkl/ime/oh/K;->sh:Z

    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/SP;->cb(IZ)V

    .line 98
    sget v0, Lkl/ime/oh/R$id;->fb:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-boolean v1, Lkl/ime/oh/V;->fb:Z

    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/SP;->cb(IZ)V

    .line 99
    sget v0, Lkl/ime/oh/R$id;->kh:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->gh:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 100
    sget v0, Lkl/ime/oh/R$id;->kw:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->gw:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 101
    sget v0, Lkl/ime/oh/R$id;->pd:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->pd:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 102
    sget v0, Lkl/ime/oh/R$id;->th:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->th1:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 103
    sget v0, Lkl/ime/oh/R$id;->bh:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->bh:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 104
    sget v0, Lkl/ime/oh/R$id;->bm:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->bm:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 105
    sget v0, Lkl/ime/oh/R$id;->tm:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->tm:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 106
    sget v0, Lkl/ime/oh/R$id;->brh:I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->brh:I

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 107
    sget v0, Lkl/ime/oh/R$id;->kyrd:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->rx:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    const/high16 v2, 0x41f00000    # 30.0f

    div-float/2addr v1, v2

    float-to-int v1, v1

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 108
    sget v0, Lkl/ime/oh/R$id;->fntsz:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->fs:I

    add-int/lit8 v1, v1, -0x32

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 109
    sget v0, Lkl/ime/oh/R$id;->fntsz2:I

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v1, v1, Lkl/ime/oh/K;->fs2:I

    add-int/lit8 v1, v1, -0x32

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/SP;->osbcl1(II)V

    return-void
.end method


# virtual methods
.method cb(IZ)V
    .locals 0

    .line 163
    invoke-virtual {p0, p1}, Lkl/ime/oh/SP;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    .line 164
    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 165
    new-instance p2, Lkl/ime/oh/SP$3;

    invoke-direct {p2, p0}, Lkl/ime/oh/SP$3;-><init>(Lkl/ime/oh/SP;)V

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->finishWithFastSlide(Landroid/app/Activity;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    # R5: edge-to-edge system-bar insets (Android 15+)
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->gokApplySystemBarInsets(Landroid/app/Activity;)V

    # Item 6: predictive back (API 33+ callback, guarded inside)
    invoke-static {p0}, Lkl/ime/go/PredictiveBack;->register(Landroid/app/Activity;)V

    invoke-static {p0}, Lkl/ime/go/ModernKit;->handleCustomColorActivity(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 55
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lkl/ime/oh/SP;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 56
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v0, "co"

    .line 58
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_1

    .line 60
    sget v0, Lkl/ime/oh/R$layout;->co:I

    invoke-virtual {p0, v0}, Lkl/ime/oh/SP;->setContentView(I)V

    .line 61
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    add-int/lit8 p1, p1, -0x1

    iput p1, v0, Lkl/ime/oh/V;->ci:I

    .line 62
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget v0, Lkl/ime/oh/R$id;->cc:I

    invoke-virtual {p0, v0}, Lkl/ime/oh/SP;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lkl/ime/oh/V;->cc:Landroid/widget/TextView;

    .line 63
    invoke-direct {p0}, Lkl/ime/oh/SP;->ci()V

    invoke-static {p0}, Lkl/ime/go/ModernKit;->setupModernColorPicker(Landroid/app/Activity;)V

    goto :goto_0

    .line 65
    :cond_1
    sget p1, Lkl/ime/oh/R$layout;->la1:I

    invoke-virtual {p0, p1}, Lkl/ime/oh/SP;->setContentView(I)V

    .line 66
    invoke-direct {p0}, Lkl/ime/oh/SP;->stl()V

    goto :goto_0

    .line 69
    :cond_2
    sget p1, Lkl/ime/oh/R$layout;->sz1:I

    invoke-virtual {p0, p1}, Lkl/ime/oh/SP;->setContentView(I)V

    .line 70
    invoke-direct {p0}, Lkl/ime/oh/SP;->stl()V

    .line 71
    sget p1, Lkl/ime/oh/R$id;->ds:I

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-boolean v0, Lkl/ime/oh/V;->ds:Z

    invoke-virtual {p0, p1, v0}, Lkl/ime/oh/SP;->cb(IZ)V

    .line 72
    sget p1, Lkl/ime/oh/R$id;->fd:I

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-boolean v0, Lkl/ime/oh/V;->fd:Z

    invoke-virtual {p0, p1, v0}, Lkl/ime/oh/SP;->cb(IZ)V

    .line 73
    sget p1, Lkl/ime/oh/R$id;->x:I

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mX:I

    mul-int/lit8 v0, v0, 0x64

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 74
    sget p1, Lkl/ime/oh/R$id;->y:I

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mY:I

    mul-int/lit8 v0, v0, 0x64

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 75
    sget p1, Lkl/ime/oh/R$id;->w:I

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mW:I

    mul-int/lit8 v0, v0, 0x64

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 76
    sget p1, Lkl/ime/oh/R$id;->h:I

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v0, v0, Lkl/ime/oh/V;->mH:I

    mul-int/lit8 v0, v0, 0x64

    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lkl/ime/oh/SP;->osbcl1(II)V

    .line 78
    :goto_0
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->sk()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 85
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_3

    .line 86
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    .line 88
    :cond_3
    invoke-virtual {p0}, Lkl/ime/oh/SP;->finish()V

    :goto_1
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 139
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 140
    # P1-3: IME view may not exist yet
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_p13_sp

    invoke-virtual {v0}, Lkl/ime/oh/V;->ss()V

    :cond_p13_sp

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->applyResumeSlideIfNeeded(Landroid/app/Activity;)V

    return-void
.end method
