.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda116;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda116;->f$0:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda116;->f$0:Landroid/content/SharedPreferences;

    invoke-static {v0, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$renderClipboardPage$39(Landroid/content/SharedPreferences;I)V

    return-void
.end method
