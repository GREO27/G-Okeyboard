.class public final synthetic Lkl/ime/go/GOKSettingsUI$GboardSwitch$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lkl/ime/go/GOKSettingsUI$GboardSwitch;


# direct methods
.method public synthetic constructor <init>(Lkl/ime/go/GOKSettingsUI$GboardSwitch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch$$ExternalSyntheticLambda0;->f$0:Lkl/ime/go/GOKSettingsUI$GboardSwitch;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$GboardSwitch$$ExternalSyntheticLambda0;->f$0:Lkl/ime/go/GOKSettingsUI$GboardSwitch;

    invoke-virtual {v0, p1}, Lkl/ime/go/GOKSettingsUI$GboardSwitch;->lambda$setChecked$0$kl-ime-oh-AlphaSettingsUI$GboardSwitch(Landroid/animation/ValueAnimator;)V

    return-void
.end method
