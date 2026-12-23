.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda147;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/preference/PreferenceActivity;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:Lkl/ime/go/GOKSettingsUI$Palette;


# direct methods
.method public synthetic constructor <init>(Landroid/preference/PreferenceActivity;Landroid/content/SharedPreferences;Lkl/ime/go/GOKSettingsUI$Palette;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda147;->f$0:Landroid/preference/PreferenceActivity;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda147;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda147;->f$2:Lkl/ime/go/GOKSettingsUI$Palette;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda147;->f$0:Landroid/preference/PreferenceActivity;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda147;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda147;->f$2:Lkl/ime/go/GOKSettingsUI$Palette;

    invoke-static {v0, v1, v2, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$populateSaGroupItems$125(Landroid/preference/PreferenceActivity;Landroid/content/SharedPreferences;Lkl/ime/go/GOKSettingsUI$Palette;Landroid/view/View;)V

    return-void
.end method
