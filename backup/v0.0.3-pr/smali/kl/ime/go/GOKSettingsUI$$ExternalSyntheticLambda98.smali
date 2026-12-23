.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/preference/PreferenceActivity;

.field public final synthetic f$4:Landroid/preference/PreferenceGroup;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/preference/PreferenceActivity;Landroid/preference/PreferenceGroup;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$3:Landroid/preference/PreferenceActivity;

    iput-object p5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$4:Landroid/preference/PreferenceGroup;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$3:Landroid/preference/PreferenceActivity;

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda98;->f$4:Landroid/preference/PreferenceGroup;

    invoke-static {v0, v1, v2, v3, v4}, Lkl/ime/go/GOKSettingsUI;->lambda$showDiyLayoutEditorDialog$37(Landroid/widget/EditText;Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/preference/PreferenceActivity;Landroid/preference/PreferenceGroup;)V

    return-void
.end method
