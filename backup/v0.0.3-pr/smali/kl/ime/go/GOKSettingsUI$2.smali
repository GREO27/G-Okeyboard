.class public Lkl/ime/go/GOKSettingsUI$2;
.super Ljava/lang/Object;
.source "GOKSettingsUI.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/go/GOKSettingsUI;->applySlideAnimation(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$root:Landroid/view/View;

.field final synthetic val$vto:Landroid/view/ViewTreeObserver;


# direct methods
.method constructor <init>(Landroid/view/ViewTreeObserver;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1332
    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$2;->val$vto:Landroid/view/ViewTreeObserver;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$2;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onPreDraw$0(Landroid/view/View;)V
    .locals 4

    .line 1344
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1345
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-static {}, Lkl/ime/go/GOKSettingsUI;->-$$Nest$sfgetsCachedTransDur()J

    move-result-wide v2

    .line 1346
    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-static {}, Lkl/ime/go/GOKSettingsUI;->-$$Nest$sfgetsCachedTransInterp()Landroid/view/animation/Interpolator;

    move-result-object v2

    .line 1347
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 1348
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 1349
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1352
    goto :goto_0

    .line 1350
    :catchall_0
    move-exception v1

    .line 1351
    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 1353
    :goto_0
    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 3

    .line 1336
    :try_start_0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$2;->val$vto:Landroid/view/ViewTreeObserver;

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1337
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$2;->val$vto:Landroid/view/ViewTreeObserver;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    goto :goto_0

    .line 1339
    :cond_0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$2;->val$root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1341
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 1342
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$2;->val$root:Landroid/view/View;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$2;->val$root:Landroid/view/View;

    new-instance v2, Lkl/ime/go/GOKSettingsUI$2$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lkl/ime/go/GOKSettingsUI$2$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 1354
    const/4 v0, 0x1

    return v0
.end method
