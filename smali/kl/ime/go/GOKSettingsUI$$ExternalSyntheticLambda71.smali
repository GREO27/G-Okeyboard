.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/ImageView;

.field public final synthetic f$3:Landroid/app/Activity;

.field public final synthetic f$4:Lkl/ime/go/GOKSettingsUI$Palette;


# direct methods
.method public synthetic constructor <init>([ZLandroid/widget/EditText;Landroid/widget/ImageView;Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$Palette;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$0:[Z

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$2:Landroid/widget/ImageView;

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$3:Landroid/app/Activity;

    iput-object p5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$4:Lkl/ime/go/GOKSettingsUI$Palette;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$0:[Z

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$2:Landroid/widget/ImageView;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$3:Landroid/app/Activity;

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda71;->f$4:Lkl/ime/go/GOKSettingsUI$Palette;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lkl/ime/go/GOKSettingsUI;->lambda$buildFullKeyboardTestCard$28([ZLandroid/widget/EditText;Landroid/widget/ImageView;Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$Palette;Landroid/view/View;)V

    return-void
.end method
