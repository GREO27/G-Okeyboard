.class Lkl/ime/oh/M$DV;
.super Landroid/view/View;
.source "M.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/M;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DV"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1132
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 1146
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 1137
    sget-object p1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {}, Lkl/ime/oh/M;->nbh()I

    move-result p2

    sub-int/2addr p1, p2

    .line 1138
    sget-object p2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget p2, p2, Lkl/ime/oh/V;->mM:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 1139
    sget-object p2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget p2, p2, Lkl/ime/oh/V;->mH:I

    sub-int/2addr p1, p2

    .line 1141
    :cond_0
    sget-object p2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0, p2, p1}, Lkl/ime/oh/M$DV;->setMeasuredDimension(II)V

    return-void
.end method
