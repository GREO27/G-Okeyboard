.class Lkl/ime/oh/V$V1;
.super Landroid/view/View;
.source "V.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/V;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "V1"
.end annotation


# instance fields
.field r:Z


.field final synthetic this$0:Lkl/ime/oh/V;


# direct methods
.method public constructor <init>(Lkl/ime/oh/V;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/V$V1;->this$0:Lkl/ime/oh/V;

    .line 2454
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lkl/ime/oh/V$V1;->r:Z

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 2473
    :gok_draw_try
    const/4 v2, -0x1
    invoke-virtual {p0}, Lkl/ime/oh/V$V1;->getWidth()I

    move-result v0

    iget-object v1, p0, Lkl/ime/oh/V$V1;->this$0:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->mW:I

    div-int/lit8 v1, v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I
    move-result v2
    iget-boolean v0, p0, Lkl/ime/oh/V$V1;->r:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/V$V1;->this$0:Lkl/ime/oh/V;

    .line 2475
    invoke-static {v0}, Lkl/ime/oh/V;->access$200(Lkl/ime/oh/V;)Landroid/widget/PopupWindow;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/V$V1;->this$0:Lkl/ime/oh/V;

    .line 2476
    iget v0, v0, Lkl/ime/oh/V;->mW:I

    neg-int v0, v0

    mul-int/lit8 v0, v0, 0xd

    div-int/lit8 v0, v0, 0x1e

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/V$V1;->this$0:Lkl/ime/oh/V;

    .line 2477
    invoke-virtual {v0, p1}, Lkl/ime/oh/V;->d(Landroid/graphics/Canvas;)V
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V
    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->gokDrawFloatHandle(Landroid/view/View;Landroid/graphics/Canvas;)V
    :gok_draw_try_end
    .catchall {:gok_draw_try .. :gok_draw_try_end} :gok_draw_catch

    goto :goto_0

    :gok_draw_catch
    move-exception v0
    if-ltz v2, :gok_no_restore
    :gok_restore_try
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :gok_restore_try_end
    .catchall {:gok_restore_try .. :gok_restore_try_end} :gok_no_restore
    :gok_no_restore

    .line 2479
    invoke-static {v0}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->gokFloatHandleTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v1
    if-eqz v1, :gok_not_handle
    return v0
    :gok_not_handle
    iget-boolean v1, p0, Lkl/ime/oh/V$V1;->r:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lkl/ime/oh/V$V1;->this$0:Lkl/ime/oh/V;

    .line 2494
    invoke-static {v1}, Lkl/ime/oh/V;->access$200(Lkl/ime/oh/V;)Landroid/widget/PopupWindow;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lkl/ime/oh/V$V1;->this$0:Lkl/ime/oh/V;

    .line 2495
    iget v1, v1, Lkl/ime/oh/V;->mW:I

    mul-int/lit8 v1, v1, 0xd

    div-int/lit8 v1, v1, 0x1e

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/V$V1;->this$0:Lkl/ime/oh/V;

    const/4 v2, 0x2

    .line 2496
    invoke-virtual {v1, p1, v0, v2}, Lkl/ime/oh/V;->te(Landroid/view/MotionEvent;ZI)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 2498
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    return v0
.end method
