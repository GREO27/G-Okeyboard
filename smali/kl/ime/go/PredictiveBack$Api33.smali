.class public final Lkl/ime/go/PredictiveBack$Api33;
.super Ljava/lang/Object;
.source "PredictiveBack.java"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# instance fields
.field private final actRef:Ljava/lang/ref/WeakReference;


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lkl/ime/go/PredictiveBack$Api33;->actRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

# Item 6: only ever called on API 33+ (guarded in PredictiveBack).
# Registers at PRIORITY_DEFAULT (0) so the existing onBackPressed()
# logic of SA/SP/M keeps deciding what back does (custom page stack,
# finish animation, list toggle, or super). Because a default-priority
# callback is enabled, the system predictive-back preview animation
# does not run; the back event itself is delivered to onBackInvoked().
.method public static register(Landroid/app/Activity;)V
    .locals 3

    new-instance v0, Lkl/ime/go/PredictiveBack$Api33;

    invoke-direct {v0, p0}, Lkl/ime/go/PredictiveBack$Api33;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    return-void
.end method


# virtual methods
.method public onBackInvoked()V
    .locals 1

    iget-object v0, p0, Lkl/ime/go/PredictiveBack$Api33;->actRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_return

    # Direct virtual call: runs the SA/SP/M override exactly as the
    # legacy back dispatch did. ClipboardFilePage$Back (in-app back
    # button) already calls onBackPressed() the same way, so it needs
    # no change and stays consistent with the system back event.
    invoke-virtual {v0}, Landroid/app/Activity;->onBackPressed()V

    :cond_return
    return-void
.end method
