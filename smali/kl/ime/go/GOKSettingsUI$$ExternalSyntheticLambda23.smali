.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:[Z

.field public final synthetic f$4:Ljava/lang/Runnable;

.field public final synthetic f$5:Lkl/ime/go/GOKSettingsUI$M3SliderView;

.field public final synthetic f$6:Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;


# direct methods
.method public synthetic constructor <init>(FII[ZLjava/lang/Runnable;Lkl/ime/go/GOKSettingsUI$M3SliderView;Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$0:F

    iput p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$1:I

    iput p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$2:I

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$3:[Z

    iput-object p5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$4:Ljava/lang/Runnable;

    iput-object p6, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$5:Lkl/ime/go/GOKSettingsUI$M3SliderView;

    iput-object p7, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$6:Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    .line 0
    iget v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$0:F

    iget v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$1:I

    iget v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$2:I

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$3:[Z

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$4:Ljava/lang/Runnable;

    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$5:Lkl/ime/go/GOKSettingsUI$M3SliderView;

    iget-object v6, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda23;->f$6:Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;

    move-object v7, p1

    move-object v8, p2

    invoke-static/range {v0 .. v8}, Lkl/ime/go/GOKSettingsUI;->lambda$createM3Slider$115(FII[ZLjava/lang/Runnable;Lkl/ime/go/GOKSettingsUI$M3SliderView;Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
