.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/preference/PreferenceActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lkl/ime/go/GOKSettingsUI$Palette;

.field public final synthetic f$4:Landroid/content/SharedPreferences;

.field public final synthetic f$5:Landroid/preference/PreferenceGroup;


# direct methods
.method public synthetic constructor <init>(Landroid/preference/PreferenceActivity;ILjava/lang/String;Lkl/ime/go/GOKSettingsUI$Palette;Landroid/content/SharedPreferences;Landroid/preference/PreferenceGroup;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$0:Landroid/preference/PreferenceActivity;

    iput p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$1:I

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$3:Lkl/ime/go/GOKSettingsUI$Palette;

    iput-object p5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$4:Landroid/content/SharedPreferences;

    iput-object p6, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$5:Landroid/preference/PreferenceGroup;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$0:Landroid/preference/PreferenceActivity;

    iget v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$1:I

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$3:Lkl/ime/go/GOKSettingsUI$Palette;

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$4:Landroid/content/SharedPreferences;

    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda31;->f$5:Landroid/preference/PreferenceGroup;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lkl/ime/go/GOKSettingsUI;->lambda$buildLayoutsTopSection$36(Landroid/preference/PreferenceActivity;ILjava/lang/String;Lkl/ime/go/GOKSettingsUI$Palette;Landroid/content/SharedPreferences;Landroid/preference/PreferenceGroup;Landroid/view/View;)V

    return-void
.end method
