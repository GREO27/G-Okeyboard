.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkl/ime/go/GOKSettingsUI$IntPickCallback;


# instance fields
.field public final synthetic f$0:[Ljava/lang/String;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>([Ljava/lang/String;Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda7;->f$0:[Ljava/lang/String;

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda7;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda7;->f$2:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onPick(I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda7;->f$0:[Ljava/lang/String;

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda7;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda7;->f$2:[Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lkl/ime/go/GOKSettingsUI;->lambda$renderMiscPage$67([Ljava/lang/String;Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method
