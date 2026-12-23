.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda72;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Landroid/content/DialogInterface$OnClickListener;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Landroid/content/DialogInterface$OnClickListener;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda72;->f$0:Landroid/app/AlertDialog;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda72;->f$1:Landroid/content/DialogInterface$OnClickListener;

    iput p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda72;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda72;->f$0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda72;->f$1:Landroid/content/DialogInterface$OnClickListener;

    iget v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda72;->f$2:I

    invoke-static {v0, v1, v2, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$showMaterialKeyboardMenu$139(Landroid/app/AlertDialog;Landroid/content/DialogInterface$OnClickListener;ILandroid/view/View;)V

    return-void
.end method
