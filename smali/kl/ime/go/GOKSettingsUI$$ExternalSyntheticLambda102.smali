.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda102;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkl/ime/go/GOKSettingsUI$SwitchCallback;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda102;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda102;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onChanged(Lkl/ime/go/GOKSettingsUI$GboardSwitch;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda102;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda102;->f$1:Landroid/app/Activity;

    invoke-static {v0, v1, p1, p2}, Lkl/ime/go/GOKSettingsUI;->lambda$renderStylePosMainPage$80(Landroid/content/SharedPreferences;Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$GboardSwitch;Z)V

    return-void
.end method
