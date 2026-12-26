.class public Lkl/ime/oh/V$PV;
.super Landroid/view/View;
.source "V.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/V;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PV"
.end annotation


# instance fields
.field private a11yProvider:Landroid/view/accessibility/AccessibilityNodeProvider;

.field final synthetic this$0:Lkl/ime/oh/V;


# direct methods
.method public constructor <init>(Lkl/ime/oh/V;Landroid/content/Context;)V
    .locals 2

    iput-object p1, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2163
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    :try_start_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setImportantForAccessibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :goto_0
    return-void
.end method


# virtual methods
.method public getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 2

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/V$PV;->a11yProvider:Landroid/view/accessibility/AccessibilityNodeProvider;

    if-nez v0, :cond_0

    invoke-static {p0}, Lkl/ime/go/KeyAccessibility;->create(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/V$PV;->a11yProvider:Landroid/view/accessibility/AccessibilityNodeProvider;

    :cond_0
    return-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v1

    const/4 v0, 0x0

    return-object v0
.end method

.method public onAttachedToWindow()V
    .locals 2

    .line 2269
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    const/4 v1, 0x1

    .line 2271
    iput-boolean v1, v0, Lkl/ime/oh/V;->ready:Z

    .line 2275
    new-instance v0, Lkl/ime/oh/V$PV$1;

    invoke-direct {v0, p0}, Lkl/ime/oh/V$PV$1;-><init>(Lkl/ime/oh/V$PV;)V

    invoke-virtual {p0, v0}, Lkl/ime/oh/V$PV;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2230
    invoke-static {v0}, Lkl/ime/oh/V;->access$100(Lkl/ime/oh/V;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2233
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 2235
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    sget-object v2, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v3, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    invoke-virtual {v3}, Lkl/ime/oh/V;->osY()I

    move-result v3

    invoke-virtual {v0, p1, v2, v3, v1}, Lkl/ime/oh/C;->d(Landroid/graphics/Canvas;III)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2237
    invoke-static {v0}, Lkl/ime/oh/V;->access$200(Lkl/ime/oh/V;)Landroid/widget/PopupWindow;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->ps:Lkl/ime/oh/V$PS;

    iget-boolean v0, v0, Lkl/ime/oh/V$PS;->m:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2238
    iget v0, v0, Lkl/ime/oh/V;->mX:I

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2239
    invoke-virtual {v0, p1}, Lkl/ime/oh/V;->d(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 2243
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    invoke-static {}, Lkl/ime/go/ModernKit;->gokSyncOrientation()V

    .line 2286
    sget-object p1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean p2, p2, Lkl/ime/oh/I;->hko:Z

    if-eqz p2, :cond_1

    iget-object p2, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    iget p2, p2, Lkl/ime/oh/V;->mM:I

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    iget p2, p2, Lkl/ime/oh/V;->mH:I

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    invoke-virtual {p2}, Lkl/ime/oh/V;->osY()I

    move-result p2

    :goto_0
    invoke-virtual {p0, p1, p2}, Lkl/ime/oh/V$PV;->setMeasuredDimension(II)V

    .line 2289
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean p1, p1, Lkl/ime/oh/I;->hko:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2290
    invoke-static {p1}, Lkl/ime/oh/V;->access$300(Lkl/ime/oh/V;)V

    :cond_2
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2255
    invoke-static {v1}, Lkl/ime/oh/V;->access$100(Lkl/ime/oh/V;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2256
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v1, p1}, Lkl/ime/oh/C;->te(Landroid/view/MotionEvent;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2258
    iget v1, v1, Lkl/ime/oh/V;->mX:I

    neg-int v1, v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    iget-object v1, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2259
    invoke-virtual {v1, p1, v0, v0}, Lkl/ime/oh/V;->te(Landroid/view/MotionEvent;ZI)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 2262
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_0
    return v0
.end method

.method public swp()V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2180
    iget-boolean v0, v0, Lkl/ime/oh/V;->wp:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->hko:Z

    if-eqz v0, :cond_3

    .line 2181
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    invoke-static {v0}, Lkl/ime/oh/V;->access$000(Lkl/ime/oh/V;)V

    .line 2182
    :cond_0
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    if-nez v0, :cond_2

    .line 2188
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 2189
    invoke-static {v0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v0

    .line 2190
    invoke-virtual {v0}, Landroid/app/WallpaperManager;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v2, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2193
    iget v2, v2, Lkl/ime/oh/V;->mM:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 2194
    invoke-virtual {p0, v0}, Lkl/ime/oh/V$PV;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2195
    iget-object v0, v0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    invoke-virtual {v0, v1}, Lkl/ime/oh/V$V1;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2198
    iget-object v1, v1, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    invoke-virtual {v1, v0}, Lkl/ime/oh/V$V1;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2205
    iget-object v0, v0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    invoke-virtual {v0, v1}, Lkl/ime/oh/V$V1;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 2208
    :cond_3
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    .line 2209
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 2210
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iput-object v1, v0, Lkl/ime/oh/S;->bm:Landroid/graphics/Bitmap;

    .line 2212
    :cond_4
    invoke-virtual {p0, v1}, Lkl/ime/oh/V$PV;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2216
    iget-object v0, v0, Lkl/ime/oh/V;->v1:Lkl/ime/oh/V$V1;

    invoke-virtual {v0, v1}, Lkl/ime/oh/V$V1;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2218
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    invoke-virtual {v0}, Lkl/ime/oh/K$D1;->rs()V

    :catchall_0
    :goto_0
    iget-object v0, p0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    .line 2220
    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    return-void
.end method
