.class public Lkl/ime/oh/Th;
.super Landroid/graphics/drawable/Drawable;
.source "Th.java"


# static fields
.field static co:[[I

.field private static final co0:[I

.field private static final co1:[I


# instance fields
.field private final i:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x13

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lkl/ime/oh/Th;->co0:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lkl/ime/oh/Th;->co1:[I

    const/4 v2, 0x2

    new-array v2, v2, [[I

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object v0, v2, v1

    sput-object v2, Lkl/ime/oh/Th;->co:[[I

    return-void

    :array_0
    .array-data 4
        -0x1ff5e6e2
        0x0
        -0x1
        0xffffff
        -0x9c8a84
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

    :array_1
    .array-data 4
        -0xb171523
        -0x1000000
        -0x1
        -0x1
        -0xa6a4a7
        -0x8b00
        0x0
        0x0
        -0x1000000
        0x0
        -0x8b00
        -0x1
        0xa0000
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput p1, p0, Lkl/ime/oh/Th;->i:I

    return-void
.end method

.method static set(I)V
    .locals 2

    .line 21
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-object v1, Lkl/ime/oh/Th;->co:[[I

    aget-object p0, v1, p0

    invoke-virtual {v0, p0}, Lkl/ime/oh/V;->set([I)V

    .line 22
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->ss()V

    .line 23
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->iv()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 28
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->sve()V

    .line 29
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-object v1, Lkl/ime/oh/Th;->co:[[I

    iget v2, p0, Lkl/ime/oh/Th;->i:I

    aget-object v1, v1, v2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lkl/ime/oh/V;->set([III)V

    .line 30
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    invoke-virtual {v0}, Lkl/ime/oh/K$D1;->rs()V

    .line 31
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0, p1}, Lkl/ime/oh/V;->d(Landroid/graphics/Canvas;)V

    .line 32
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    invoke-virtual {p1}, Lkl/ime/oh/K$D1;->rs()V

    .line 33
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->res()V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/16 v0, 0xff

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
