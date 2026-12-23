.class Lkl/ime/oh/K$SCM;
.super Ljava/lang/Object;
.source "K.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/K;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SCM"
.end annotation


# static fields
.field private static in:Lkl/ime/oh/K$SCM;


# instance fields
.field private ci:I

.field private se:I

.field private sel:Z

.field private ss:I

.field private w:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 303
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static gi()Lkl/ime/oh/K$SCM;
    .locals 3

    sget-object v0, Lkl/ime/oh/K$SCM;->in:Lkl/ime/oh/K$SCM;

    if-nez v0, :cond_0

    .line 309
    new-instance v0, Lkl/ime/oh/K$SCM;

    invoke-direct {v0}, Lkl/ime/oh/K$SCM;-><init>()V

    sput-object v0, Lkl/ime/oh/K$SCM;->in:Lkl/ime/oh/K$SCM;

    :cond_0
    sget-object v0, Lkl/ime/oh/K$SCM;->in:Lkl/ime/oh/K$SCM;

    .line 310
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v1}, Lkl/ime/oh/K;->s1()Z

    move-result v1

    iput-boolean v1, v0, Lkl/ime/oh/K$SCM;->sel:Z

    sget-object v0, Lkl/ime/oh/K$SCM;->in:Lkl/ime/oh/K$SCM;

    .line 311
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    iget v1, v1, Lkl/ime/oh/UD;->nss:I

    iput v1, v0, Lkl/ime/oh/K$SCM;->ss:I

    sget-object v0, Lkl/ime/oh/K$SCM;->in:Lkl/ime/oh/K$SCM;

    .line 312
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->ud:Lkl/ime/oh/UD;

    iget v1, v1, Lkl/ime/oh/UD;->nse:I

    iput v1, v0, Lkl/ime/oh/K$SCM;->se:I

    sget-object v0, Lkl/ime/oh/K$SCM;->in:Lkl/ime/oh/K$SCM;

    .line 313
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v1

    const/high16 v2, 0x41e00000    # 28.0f

    div-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lkl/ime/oh/K$SCM;->w:I

    sget-object v0, Lkl/ime/oh/K$SCM;->in:Lkl/ime/oh/K$SCM;

    return-object v0
.end method


# virtual methods
.method public mv(I)V
    .locals 2

    iget v0, p0, Lkl/ime/oh/K$SCM;->w:I

    .line 320
    div-int/2addr p1, v0

    iget v0, p0, Lkl/ime/oh/K$SCM;->ci:I

    if-eq v0, p1, :cond_1

    iput p1, p0, Lkl/ime/oh/K$SCM;->ci:I

    .line 324
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lkl/ime/oh/I;->ous(I)V

    iget-boolean v0, p0, Lkl/ime/oh/K$SCM;->sel:Z

    if-nez v0, :cond_0

    iget v0, p0, Lkl/ime/oh/K$SCM;->ss:I

    add-int/2addr v0, p1

    if-ltz v0, :cond_1

    .line 328
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p1, p1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    invoke-interface {p1, v0, v0}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    goto :goto_0

    :cond_0
    iget v0, p0, Lkl/ime/oh/K$SCM;->se:I

    add-int/2addr v0, p1

    if-ltz v0, :cond_1

    .line 334
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p1, p1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    iget v1, p0, Lkl/ime/oh/K$SCM;->ss:I

    invoke-interface {p1, v1, v0}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    :cond_1
    :goto_0
    return-void
.end method
