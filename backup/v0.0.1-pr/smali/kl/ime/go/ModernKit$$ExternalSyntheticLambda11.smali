.class public final synthetic Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/LinearLayout;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:Landroid/widget/ScrollView;

.field public final synthetic f$3:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/widget/ScrollView;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;->f$0:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;->f$2:Landroid/widget/ScrollView;

    iput-object p4, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;->f$3:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;->f$0:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;->f$2:Landroid/widget/ScrollView;

    iget-object v3, p0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;->f$3:Landroid/content/Context;

    invoke-static {v0, v1, v2, v3, p1}, Lkl/ime/go/ModernKit;->lambda$showModernClipboardPopup$23(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/widget/ScrollView;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
