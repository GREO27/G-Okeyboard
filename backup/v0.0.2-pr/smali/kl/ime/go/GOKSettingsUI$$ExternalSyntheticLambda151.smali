.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda151;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/preference/PreferenceActivity;

.field public final synthetic f$1:Landroid/preference/Preference;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/preference/PreferenceActivity;Landroid/preference/Preference;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda151;->f$0:Landroid/preference/PreferenceActivity;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda151;->f$1:Landroid/preference/Preference;

    iput-boolean p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda151;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda151;->f$0:Landroid/preference/PreferenceActivity;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda151;->f$1:Landroid/preference/Preference;

    iget-boolean v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda151;->f$2:Z

    invoke-static {v0, v1, v2, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$populateSaGroupItems$129(Landroid/preference/PreferenceActivity;Landroid/preference/Preference;ZLandroid/view/View;)V

    return-void
.end method
