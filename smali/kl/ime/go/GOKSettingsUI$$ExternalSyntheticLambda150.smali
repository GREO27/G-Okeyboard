.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroid/preference/PreferenceActivity;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:Landroid/preference/PreferenceGroup;

.field public final synthetic f$5:Landroid/preference/Preference;

.field public final synthetic f$6:Z


# direct methods
.method public synthetic constructor <init>(ZLandroid/preference/PreferenceActivity;ZZLandroid/preference/PreferenceGroup;Landroid/preference/Preference;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$0:Z

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$1:Landroid/preference/PreferenceActivity;

    iput-boolean p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$2:Z

    iput-boolean p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$3:Z

    iput-object p5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$4:Landroid/preference/PreferenceGroup;

    iput-object p6, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$5:Landroid/preference/Preference;

    iput-boolean p7, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$6:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    .line 0
    iget-boolean v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$0:Z

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$1:Landroid/preference/PreferenceActivity;

    iget-boolean v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$2:Z

    iget-boolean v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$3:Z

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$4:Landroid/preference/PreferenceGroup;

    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$5:Landroid/preference/Preference;

    iget-boolean v6, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda150;->f$6:Z

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lkl/ime/go/GOKSettingsUI;->lambda$populateSaGroupItems$128(ZLandroid/preference/PreferenceActivity;ZZLandroid/preference/PreferenceGroup;Landroid/preference/Preference;ZLandroid/view/View;)V

    return-void
.end method
