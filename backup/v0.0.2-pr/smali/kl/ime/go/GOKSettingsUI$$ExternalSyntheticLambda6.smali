.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda6;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda6;->f$1:Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda6;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda6;->f$1:Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;

    invoke-static {v0, v1, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$addStyleSeekRow$114(Landroid/widget/TextView;Lkl/ime/go/GOKSettingsUI$StyleIntConsumer;I)V

    return-void
.end method
