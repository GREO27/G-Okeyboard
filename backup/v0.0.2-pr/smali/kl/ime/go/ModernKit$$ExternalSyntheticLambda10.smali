.class public final synthetic Lkl/ime/go/ModernKit$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/LinearLayout;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda10;->f$0:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda10;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda10;->f$2:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda10;->f$0:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda10;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda10;->f$2:Landroid/content/DialogInterface$OnClickListener;

    invoke-static {v0, v1, v2, p1}, Lkl/ime/go/ModernKit;->lambda$showModernClipboardPopup$22(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;Landroid/view/View;)V

    return-void
.end method
