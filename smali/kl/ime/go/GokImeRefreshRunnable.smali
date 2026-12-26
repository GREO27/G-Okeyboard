.class public final Lkl/ime/go/GokImeRefreshRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;


.field private final tries:I


.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lkl/ime/go/GokImeRefreshRunnable;->tries:I

    return-void
.end method


.method public run()V
    .locals 4

    :try_start_gok_run
    invoke-static {}, Lkl/ime/go/ModernKit;->gokApplyImePositionNow()V

    iget v0, p0, Lkl/ime/go/GokImeRefreshRunnable;->tries:I

    const/4 v1, 0x2

    if-ge v0, v1, :gok_run_done

    sget-object v2, Lkl/ime/go/ModernKit;->sInputWrapper:Landroid/view/View;

    if-eqz v2, :gok_run_done

    new-instance v3, Lkl/ime/go/GokImeRefreshRunnable;

    add-int/lit8 v0, v0, 0x1

    invoke-direct {v3, v0}, Lkl/ime/go/GokImeRefreshRunnable;-><init>(I)V

    const-wide/16 v0, 0x78

    invoke-virtual {v2, v3, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_gok_run
    .catchall {:try_start_gok_run .. :try_end_gok_run} :gok_run_catch

    :gok_run_done
    return-void

    :gok_run_catch
    move-exception v0

    return-void
.end method
