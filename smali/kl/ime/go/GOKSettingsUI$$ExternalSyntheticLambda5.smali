.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lkl/ime/go/GOKSettingsUI$Palette;

.field public final synthetic f$2:J

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$Palette;JLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$1:Lkl/ime/go/GOKSettingsUI$Palette;

    iput-wide p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$2:J

    iput-object p5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iput-object p6, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$1:Lkl/ime/go/GOKSettingsUI$Palette;

    iget-wide v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$2:J

    iget-object v4, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iget-object v5, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda5;->f$4:Ljava/lang/String;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lkl/ime/go/GOKSettingsUI;->lambda$renderUserDictionaryPage$54(Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$Palette;JLjava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method
