.class public Lkl/ime/oh/D;
.super Ljava/lang/Object;
.source "D.java"


# instance fields
.field b:Landroid/graphics/Bitmap;

.field c:Landroid/graphics/Canvas;

.field c3:Landroid/graphics/Canvas;

.field cc:B

.field nrd:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    iput-byte v0, p0, Lkl/ime/oh/D;->cc:B

    const/4 v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/D;->nrd:Z

    return-void
.end method


# virtual methods
.method rs()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/D;->nrd:Z

    iget-object v0, p0, Lkl/ime/oh/D;->b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 31
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lkl/ime/oh/D;->b:Landroid/graphics/Bitmap;

    :cond_0
    return-void
.end method

.method public rs1()V
    .locals 1

    const/4 v0, 0x6

    iput-byte v0, p0, Lkl/ime/oh/D;->cc:B

    .line 40
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->dha()V

    .line 41
    invoke-virtual {p0}, Lkl/ime/oh/D;->rs()V

    return-void
.end method
