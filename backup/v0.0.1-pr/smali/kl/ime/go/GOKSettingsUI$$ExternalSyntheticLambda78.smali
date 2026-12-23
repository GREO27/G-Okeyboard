.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda78;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ILandroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda78;->f$0:I

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda78;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda78;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 3

    .line 0
    iget v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda78;->f$0:I

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda78;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda78;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$renderStylePos4Page$111(ILandroid/content/SharedPreferences;Ljava/lang/String;I)V

    return-void
.end method
