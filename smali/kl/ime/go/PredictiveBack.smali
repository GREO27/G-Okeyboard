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

    # Crash fix 0.0.5: registration must never kill the activity.
    # Catch Throwable so VerifyError/NoClassDefFoundError while loading
    # the API 33+ helper on OEM Android 14 builds is also contained;
    # back then falls back to the system default dispatch.
    :try_start_pb
    invoke-static {p0}, Lkl/ime/go/PredictiveBack$Api33;->register(Landroid/app/Activity;)V
    :try_end_pb
    .catchall {:try_start_pb .. :try_end_pb} :catchall_pb

    :cond_return
    return-void

    :catchall_pb
    move-exception v0

    const-string v1, "PREDICTIVE_BACK"

    invoke-static {v1, v1, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
