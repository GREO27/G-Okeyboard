.class public final Lkl/ime/go/ClipboardItemPopup;
.super Ljava/lang/Object;


# static fields
.field private static sFired:Z

.field private static final sHandler:Landroid/os/Handler;

.field private static sPending:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lkl/ime/go/ClipboardItemPopup;->sHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancel()V
    .locals 2

    sget-object v0, Lkl/ime/go/ClipboardItemPopup;->sPending:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v1, Lkl/ime/go/ClipboardItemPopup;->sHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    sput-object v0, Lkl/ime/go/ClipboardItemPopup;->sPending:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method public static consumeLongPress()Z
    .locals 2

    invoke-static {}, Lkl/ime/go/ClipboardItemPopup;->cancel()V

    sget-boolean v0, Lkl/ime/go/ClipboardItemPopup;->sFired:Z

    const/4 v1, 0x0

    sput-boolean v1, Lkl/ime/go/ClipboardItemPopup;->sFired:Z

    return v0
.end method

.method public static onDown(Lkl/ime/oh/CM;Lkl/ime/oh/V;I)V
    .locals 3

    invoke-static {}, Lkl/ime/go/ClipboardItemPopup;->cancel()V

    const/4 v0, 0x0

    sput-boolean v0, Lkl/ime/go/ClipboardItemPopup;->sFired:Z

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-ltz p2, :cond_0

    new-instance v0, Lkl/ime/go/ClipboardItemPopup$HoldTask;

    invoke-direct {v0, p0, p1, p2}, Lkl/ime/go/ClipboardItemPopup$HoldTask;-><init>(Lkl/ime/oh/CM;Lkl/ime/oh/V;I)V

    sput-object v0, Lkl/ime/go/ClipboardItemPopup;->sPending:Ljava/lang/Runnable;

    sget-object v1, Lkl/ime/go/ClipboardItemPopup;->sHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x1c2

    invoke-virtual {v1, v0, v2, p0}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static onHoldFired(Lkl/ime/oh/CM;Lkl/ime/oh/V;I)V
    .locals 2

    const/4 v0, 0x0

    sput-object v0, Lkl/ime/go/ClipboardItemPopup;->sPending:Ljava/lang/Runnable;

    const/4 v0, 0x1

    sput-boolean v0, Lkl/ime/go/ClipboardItemPopup;->sFired:Z

    :try_start_0
    if-eqz p0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-eqz v0, :cond_0

    if-ltz p2, :cond_0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-ge p2, v1, :cond_0

    invoke-virtual {v0, p2}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    invoke-static {p0}, Lkl/ime/go/ModernKit;->persistClipboardList(Lkl/ime/oh/CM;)V

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
