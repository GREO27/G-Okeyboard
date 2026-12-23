.class public final synthetic Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:[I

.field public final synthetic f$2:[Landroid/widget/SeekBar;


# direct methods
.method public synthetic constructor <init>([Z[I[Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda46;->f$0:[Z

    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda46;->f$1:[I

    iput-object p3, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda46;->f$2:[Landroid/widget/SeekBar;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda46;->f$0:[Z

    iget-object v1, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda46;->f$1:[I

    iget-object v2, p0, Lkl/ime/go/GOKSettingsUI$$ExternalSyntheticLambda46;->f$2:[Landroid/widget/SeekBar;

    invoke-static {v0, v1, v2}, Lkl/ime/go/GOKSettingsUI;->lambda$setupModernColorPicker$145([Z[I[Landroid/widget/SeekBar;)V

    return-void
.end method
