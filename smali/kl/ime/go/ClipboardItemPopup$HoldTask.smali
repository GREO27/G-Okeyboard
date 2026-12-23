.class Lkl/ime/go/ClipboardItemPopup$HoldTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final val$cm:Lkl/ime/oh/CM;

.field final val$idx:I

.field final val$v:Lkl/ime/oh/V;


# direct methods
.method constructor <init>(Lkl/ime/oh/CM;Lkl/ime/oh/V;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ClipboardItemPopup$HoldTask;->val$cm:Lkl/ime/oh/CM;

    iput-object p2, p0, Lkl/ime/go/ClipboardItemPopup$HoldTask;->val$v:Lkl/ime/oh/V;

    iput p3, p0, Lkl/ime/go/ClipboardItemPopup$HoldTask;->val$idx:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lkl/ime/go/ClipboardItemPopup$HoldTask;->val$cm:Lkl/ime/oh/CM;

    iget-object v1, p0, Lkl/ime/go/ClipboardItemPopup$HoldTask;->val$v:Lkl/ime/oh/V;

    iget v2, p0, Lkl/ime/go/ClipboardItemPopup$HoldTask;->val$idx:I

    invoke-static {v0, v1, v2}, Lkl/ime/go/ClipboardItemPopup;->onHoldFired(Lkl/ime/oh/CM;Lkl/ime/oh/V;I)V

    return-void
.end method
