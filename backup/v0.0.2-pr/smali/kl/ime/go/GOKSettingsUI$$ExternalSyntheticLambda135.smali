.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda135;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/preference/PreferenceActivity;

.field public final synthetic f$2:[Landroid/app/Dialog;

.field public final synthetic f$3:Landroid/preference/PreferenceGroup;


# direct methods
.method public synthetic constructor <init>(ILandroid/preference/PreferenceActivity;[Landroid/app/Dialog;Landroid/preference/PreferenceGroup;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda135;->f$0:I

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda135;->f$1:Landroid/preference/PreferenceActivity;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda135;->f$2:[Landroid/app/Dialog;

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda135;->f$3:Landroid/preference/PreferenceGroup;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 0
    iget v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda135;->f$0:I

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda135;->f$1:Landroid/preference/PreferenceActivity;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda135;->f$2:[Landroid/app/Dialog;

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda135;->f$3:Landroid/preference/PreferenceGroup;

    invoke-static {v0, v1, v2, v3, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$buildThemeTopSection$121(ILandroid/preference/PreferenceActivity;[Landroid/app/Dialog;Landroid/preference/PreferenceGroup;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
