.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda127;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/preference/PreferenceActivity;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:[Landroid/app/Dialog;

.field public final synthetic f$3:Landroid/preference/PreferenceGroup;


# direct methods
.method public synthetic constructor <init>(Landroid/preference/PreferenceActivity;Landroid/content/SharedPreferences;[Landroid/app/Dialog;Landroid/preference/PreferenceGroup;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda127;->f$0:Landroid/preference/PreferenceActivity;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda127;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda127;->f$2:[Landroid/app/Dialog;

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda127;->f$3:Landroid/preference/PreferenceGroup;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda127;->f$0:Landroid/preference/PreferenceActivity;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda127;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda127;->f$2:[Landroid/app/Dialog;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda127;->f$3:Landroid/preference/PreferenceGroup;

    invoke-static {v0, v1, v2, v3, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$buildLayoutsTopSection$34(Landroid/preference/PreferenceActivity;Landroid/content/SharedPreferences;[Landroid/app/Dialog;Landroid/preference/PreferenceGroup;Landroid/view/View;)V

    return-void
.end method
