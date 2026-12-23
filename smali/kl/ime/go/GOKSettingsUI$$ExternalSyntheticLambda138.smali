.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda138;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkl/ime/go/GOKSettingsUI$IntPickCallback;


# instance fields
.field public final synthetic f$0:[Ljava/lang/CharSequence;

.field public final synthetic f$1:Landroid/preference/ListPreference;

.field public final synthetic f$2:Landroid/content/SharedPreferences;

.field public final synthetic f$3:Landroid/preference/PreferenceActivity;


# direct methods
.method public synthetic constructor <init>([Ljava/lang/CharSequence;Landroid/preference/ListPreference;Landroid/content/SharedPreferences;Landroid/preference/PreferenceActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda138;->f$0:[Ljava/lang/CharSequence;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda138;->f$1:Landroid/preference/ListPreference;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda138;->f$2:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda138;->f$3:Landroid/preference/PreferenceActivity;

    return-void
.end method


# virtual methods
.method public final onPick(I)V
    .locals 4

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda138;->f$0:[Ljava/lang/CharSequence;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda138;->f$1:Landroid/preference/ListPreference;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda138;->f$2:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda138;->f$3:Landroid/preference/PreferenceActivity;

    invoke-static {v0, v1, v2, v3, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$delegatePrefClick$130([Ljava/lang/CharSequence;Landroid/preference/ListPreference;Landroid/content/SharedPreferences;Landroid/preference/PreferenceActivity;I)V

    return-void
.end method
