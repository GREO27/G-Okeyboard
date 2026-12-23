.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkl/ime/go/GOKSettingsUI$SwitchCallback;


# instance fields
.field public final synthetic f$0:Landroid/preference/CheckBoxPreference;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/SharedPreferences;

.field public final synthetic f$3:Landroid/preference/PreferenceActivity;

.field public final synthetic f$4:Landroid/preference/PreferenceGroup;


# direct methods
.method public synthetic constructor <init>(Landroid/preference/CheckBoxPreference;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/preference/PreferenceActivity;Landroid/preference/PreferenceGroup;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$0:Landroid/preference/CheckBoxPreference;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$2:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$3:Landroid/preference/PreferenceActivity;

    iput-object p5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$4:Landroid/preference/PreferenceGroup;

    return-void
.end method


# virtual methods
.method public final onChanged(Lkl/ime/go/GOKSettingsUI$GboardSwitch;Z)V
    .locals 7

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$0:Landroid/preference/CheckBoxPreference;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$2:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$3:Landroid/preference/PreferenceActivity;

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda149;->f$4:Landroid/preference/PreferenceGroup;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lkl/ime/go/GOKSettingsUI;->lambda$populateSaGroupItems$127(Landroid/preference/CheckBoxPreference;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/preference/PreferenceActivity;Landroid/preference/PreferenceGroup;Lkl/ime/go/GOKSettingsUI$GboardSwitch;Z)V

    return-void
.end method
