.class Lkl/ime/go/ClipboardFilePage$Action;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final activity:Landroid/app/Activity;

.field final index:I

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;ILjava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ClipboardFilePage$Action;->activity:Landroid/app/Activity;

    iput p2, p0, Lkl/ime/go/ClipboardFilePage$Action;->index:I

    iput-object p3, p0, Lkl/ime/go/ClipboardFilePage$Action;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    iget-object v0, p0, Lkl/ime/go/ClipboardFilePage$Action;->activity:Landroid/app/Activity;

    if-nez p2, :cond_1

    :try_start_0
    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    if-eqz v1, :cond_0

    const-string v2, "clip"

    iget-object v3, p0, Lkl/ime/go/ClipboardFilePage$Action;->text:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    :cond_0
    const-string v1, "Copied"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void

    :cond_1
    # 0.1.4: deleting from Clipboard History deletes forever,
    # including clipboard.txt, even when permanent clipboard is on.
    iget v1, p0, Lkl/ime/go/ClipboardFilePage$Action;->index:I

    iget-object v2, p0, Lkl/ime/go/ClipboardFilePage$Action;->text:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lkl/ime/go/ModernKit;->gokDeleteClipboardForever(Landroid/content/Context;ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "Deleted"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    invoke-static {v0}, Lkl/ime/go/ClipboardFilePage;->render(Landroid/app/Activity;)V

    :cond_2
    return-void
.end method
