.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/preference/PreferenceActivity;

.field public final synthetic f$1:Lkl/ime/go/GOKSettingsUI$Palette;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/preference/PreferenceGroup;


# direct methods
.method public synthetic constructor <init>(Landroid/preference/PreferenceActivity;Lkl/ime/go/GOKSettingsUI$Palette;ILandroid/preference/PreferenceGroup;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda41;->f$0:Landroid/preference/PreferenceActivity;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda41;->f$1:Lkl/ime/go/GOKSettingsUI$Palette;

    iput p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda41;->f$2:I

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda41;->f$3:Landroid/preference/PreferenceGroup;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda41;->f$0:Landroid/preference/PreferenceActivity;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda41;->f$1:Lkl/ime/go/GOKSettingsUI$Palette;

    iget v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda41;->f$2:I

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda41;->f$3:Landroid/preference/PreferenceGroup;

    invoke-static {v0, v1, v2, v3, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$buildThemeTopSection$122(Landroid/preference/PreferenceActivity;Lkl/ime/go/GOKSettingsUI$Palette;ILandroid/preference/PreferenceGroup;Landroid/view/View;)V

    return-void
.end method
