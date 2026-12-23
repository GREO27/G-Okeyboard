.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda67;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lkl/ime/go/GOKSettingsUI$GboardSwitch;

.field public final synthetic f$1:Landroid/widget/Switch;


# direct methods
.method public synthetic constructor <init>(Lkl/ime/go/GOKSettingsUI$GboardSwitch;Landroid/widget/Switch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda67;->f$0:Lkl/ime/go/GOKSettingsUI$GboardSwitch;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda67;->f$1:Landroid/widget/Switch;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda67;->f$0:Lkl/ime/go/GOKSettingsUI$GboardSwitch;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda67;->f$1:Landroid/widget/Switch;

    invoke-static {v0, v1, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$replaceNativeSwitchesWithGboardSwitch$17(Lkl/ime/go/GOKSettingsUI$GboardSwitch;Landroid/widget/Switch;Landroid/view/View;)V

    return-void
.end method
