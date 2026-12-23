.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/app/Activity;

.field public final synthetic f$3:J


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda27;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda27;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda27;->f$2:Landroid/app/Activity;

    iput-wide p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda27;->f$3:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda27;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda27;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda27;->f$2:Landroid/app/Activity;

    iget-wide v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda27;->f$3:J

    invoke-static {v0, v1, v2, v3, v4}, Lkl/ime/go/GOKSettingsUI;->lambda$showUserDictionaryEntryDialog$46(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;J)V

    return-void
.end method
