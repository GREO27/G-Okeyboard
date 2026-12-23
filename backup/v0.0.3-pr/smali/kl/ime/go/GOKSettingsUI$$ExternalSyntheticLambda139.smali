.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda139;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/preference/EditTextPreference;

.field public final synthetic f$2:Landroid/content/SharedPreferences;

.field public final synthetic f$3:Landroid/preference/PreferenceActivity;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/preference/EditTextPreference;Landroid/content/SharedPreferences;Landroid/preference/PreferenceActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda139;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda139;->f$1:Landroid/preference/EditTextPreference;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda139;->f$2:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda139;->f$3:Landroid/preference/PreferenceActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda139;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda139;->f$1:Landroid/preference/EditTextPreference;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda139;->f$2:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda139;->f$3:Landroid/preference/PreferenceActivity;

    invoke-static {v0, v1, v2, v3}, Lkl/ime/go/GOKSettingsUI;->lambda$delegatePrefClick$131(Landroid/widget/EditText;Landroid/preference/EditTextPreference;Landroid/content/SharedPreferences;Landroid/preference/PreferenceActivity;)V

    return-void
.end method
