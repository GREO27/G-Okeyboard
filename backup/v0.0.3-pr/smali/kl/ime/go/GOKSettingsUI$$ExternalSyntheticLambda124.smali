.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda124;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:[Landroid/app/Dialog;

.field public final synthetic f$1:Lkl/ime/go/GOKSettingsUI$IntPickCallback;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>([Landroid/app/Dialog;Lkl/ime/go/GOKSettingsUI$IntPickCallback;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda124;->f$0:[Landroid/app/Dialog;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda124;->f$1:Lkl/ime/go/GOKSettingsUI$IntPickCallback;

    iput p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda124;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda124;->f$0:[Landroid/app/Dialog;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda124;->f$1:Lkl/ime/go/GOKSettingsUI$IntPickCallback;

    iget v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda124;->f$2:I

    invoke-static {v0, v1, v2, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$showAlphaChoiceDialog$77([Landroid/app/Dialog;Lkl/ime/go/GOKSettingsUI$IntPickCallback;ILandroid/view/View;)V

    return-void
.end method
