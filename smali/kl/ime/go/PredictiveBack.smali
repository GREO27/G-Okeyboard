.class public final Lkl/ime/go/PredictiveBack;
.super Ljava/lang/Object;
.source "PredictiveBack.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# Item 6: predictive back entry point. This class deliberately has no
# references to API 33+ types, so loading it on older Android versions
# (minSdk 21) cannot fail verification; the API 33+ implementation in
# PredictiveBack$Api33 is only touched after the SDK guard below.
# On API < 33 the system still dispatches Activity.onBackPressed().
.method public static register(Landroid/app/Activity;)V
    .locals 2

    if-eqz p0, :cond_return

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_return

    invoke-static {p0}, Lkl/ime/go/PredictiveBack$Api33;->register(Landroid/app/Activity;)V

    :cond_return
    return-void
.end method
