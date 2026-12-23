.class public Lkl/ime/oh/K$KS;
.super Ljava/lang/Object;
.source "K.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/K;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "KS"
.end annotation


# instance fields
.field hr:F

.field final synthetic this$0:Lkl/ime/oh/K;

.field vr:F

.field x:F

.field y:F


# direct methods
.method constructor <init>(Lkl/ime/oh/K;)V
    .locals 1

    iput-object p1, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 p1, 0x40a00000    # 5.0f

    iput p1, p0, Lkl/ime/oh/K$KS;->x:F

    const/high16 v0, -0x3f600000    # -5.0f

    iput v0, p0, Lkl/ime/oh/K$KS;->y:F

    iput p1, p0, Lkl/ime/oh/K$KS;->hr:F

    iput p1, p0, Lkl/ime/oh/K$KS;->vr:F

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 2

    iget v0, p0, Lkl/ime/oh/K$KS;->y:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hit(Landroid/graphics/RectF;)Z
    .locals 3

    iget v0, p0, Lkl/ime/oh/K$KS;->x:F

    iget v1, p0, Lkl/ime/oh/K$KS;->y:F

    .line 263
    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 264
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    add-float/2addr v0, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    iput v0, p0, Lkl/ime/oh/K$KS;->hr:F

    .line 265
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v0

    add-float/2addr v0, v1

    div-float/2addr v0, v2

    iput v0, p0, Lkl/ime/oh/K$KS;->vr:F

    .line 266
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iput v0, p0, Lkl/ime/oh/K$KS;->x:F

    .line 267
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    iput p1, p0, Lkl/ime/oh/K$KS;->y:F

    iget p1, p0, Lkl/ime/oh/K$KS;->x:F

    mul-float p1, p1, v2

    iget-object v0, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 268
    invoke-static {v0}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    iget p1, p0, Lkl/ime/oh/K$KS;->x:F

    sub-float/2addr p1, v1

    goto :goto_0

    :cond_0
    iget p1, p0, Lkl/ime/oh/K$KS;->x:F

    add-float/2addr p1, v1

    :goto_0
    iput p1, p0, Lkl/ime/oh/K$KS;->x:F

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public kd()Z
    .locals 4

    iget v0, p0, Lkl/ime/oh/K$KS;->y:F

    const/4 v1, 0x0

    const/4 v2, 0x1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    .line 278
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v0}, Lkl/ime/oh/C;->ps()V

    return v2

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 281
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v1, p0, Lkl/ime/oh/K$KS;->x:F

    iget v3, p0, Lkl/ime/oh/K$KS;->y:F

    invoke-virtual {v0, v1, v3}, Lkl/ime/oh/K$TE1;->ad(FF)V

    iget-object v0, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 282
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    invoke-virtual {v0}, Lkl/ime/oh/K$TE1;->au()V

    iget-object v0, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 283
    invoke-static {v0}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    return v2
.end method

.method public ku()Z
    .locals 2

    iget v0, p0, Lkl/ime/oh/K$KS;->y:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 289
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    invoke-virtual {v0}, Lkl/ime/oh/K$TE1;->au()V

    iget-object v0, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 290
    invoke-static {v0}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    const/4 v0, 0x1

    return v0
.end method

.method public mh(Z)Z
    .locals 3

    iget-object v0, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 251
    invoke-static {v0}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    iget v0, p0, Lkl/ime/oh/K$KS;->y:F

    const/4 v1, 0x1

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_1

    if-nez p1, :cond_0

    .line 253
    sget-object p1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    iput-boolean v1, p1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    iget v0, p0, Lkl/ime/oh/K$KS;->x:F

    if-eqz p1, :cond_2

    iget p1, p0, Lkl/ime/oh/K$KS;->hr:F

    goto :goto_0

    :cond_2
    iget p1, p0, Lkl/ime/oh/K$KS;->hr:F

    neg-float p1, p1

    :goto_0
    add-float/2addr v0, p1

    iput v0, p0, Lkl/ime/oh/K$KS;->x:F

    const/high16 p1, 0x40000000    # 2.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_3

    iget v0, p0, Lkl/ime/oh/K$KS;->hr:F

    div-float/2addr v0, p1

    iput v0, p0, Lkl/ime/oh/K$KS;->x:F

    :cond_3
    iget v0, p0, Lkl/ime/oh/K$KS;->x:F

    iget-object v2, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 258
    invoke-static {v2}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_4

    iget-object v0, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$200(Lkl/ime/oh/K;)F

    move-result v0

    iget v2, p0, Lkl/ime/oh/K$KS;->hr:F

    div-float/2addr v2, p1

    sub-float/2addr v0, v2

    iput v0, p0, Lkl/ime/oh/K$KS;->x:F

    :cond_4
    return v1
.end method

.method public mv(Z)V
    .locals 2

    iget v0, p0, Lkl/ime/oh/K$KS;->y:F

    if-eqz p1, :cond_0

    iget p1, p0, Lkl/ime/oh/K$KS;->vr:F

    goto :goto_0

    :cond_0
    iget p1, p0, Lkl/ime/oh/K$KS;->vr:F

    neg-float p1, p1

    :goto_0
    add-float/2addr v0, p1

    iput v0, p0, Lkl/ime/oh/K$KS;->y:F

    const/4 p1, 0x0

    cmpg-float p1, v0, p1

    if-gez p1, :cond_1

    iget p1, p0, Lkl/ime/oh/K$KS;->vr:F

    neg-float p1, p1

    iput p1, p0, Lkl/ime/oh/K$KS;->y:F

    .line 242
    sget-object p1, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lkl/ime/oh/Suggest;->ivw:Z

    :cond_1
    iget p1, p0, Lkl/ime/oh/K$KS;->y:F

    iget-object v0, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 244
    invoke-static {v0}, Lkl/ime/oh/K;->access$000(Lkl/ime/oh/K;)F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    iget-object p1, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    invoke-static {p1}, Lkl/ime/oh/K;->access$000(Lkl/ime/oh/K;)F

    move-result p1

    iget v0, p0, Lkl/ime/oh/K$KS;->vr:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p1, v0

    iput p1, p0, Lkl/ime/oh/K$KS;->y:F

    :cond_2
    iget-object p1, p0, Lkl/ime/oh/K$KS;->this$0:Lkl/ime/oh/K;

    .line 246
    invoke-static {p1}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    return-void
.end method

.method public rs()V
    .locals 1

    const/high16 v0, 0x40a00000    # 5.0f

    iput v0, p0, Lkl/ime/oh/K$KS;->x:F

    const/high16 v0, -0x3f600000    # -5.0f

    iput v0, p0, Lkl/ime/oh/K$KS;->y:F

    return-void
.end method
