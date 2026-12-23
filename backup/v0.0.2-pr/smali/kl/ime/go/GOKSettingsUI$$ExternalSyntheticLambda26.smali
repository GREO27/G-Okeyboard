.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:J

.field public final synthetic f$2:[Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;J[Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda26;->f$0:Landroid/app/Activity;

    iput-wide p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda26;->f$1:J

    iput-object p4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda26;->f$2:[Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda26;->f$0:Landroid/app/Activity;

    iget-wide v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda26;->f$1:J

    iget-object v3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda26;->f$2:[Landroid/app/Dialog;

    invoke-static {v0, v1, v2, v3, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$showUserDictionaryEntryDialog$45(Landroid/app/Activity;J[Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
