.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda64;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>([ILandroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda64;->f$0:[I

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda64;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda64;->f$0:[I

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda64;->f$1:Landroid/widget/TextView;

    invoke-static {v0, v1, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$showAlphaPercentDialog$75([ILandroid/widget/TextView;I)V

    return-void
.end method
