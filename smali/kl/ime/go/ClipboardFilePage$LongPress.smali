.class Lkl/ime/go/ClipboardFilePage$LongPress;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field final activity:Landroid/app/Activity;

.field final index:I

.field final isDeleted:Z

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;ILjava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkl/ime/go/ClipboardFilePage$LongPress;->activity:Landroid/app/Activity;

    iput p2, p0, Lkl/ime/go/ClipboardFilePage$LongPress;->index:I

    iput-object p3, p0, Lkl/ime/go/ClipboardFilePage$LongPress;->text:Ljava/lang/String;

    iput-boolean p4, p0, Lkl/ime/go/ClipboardFilePage$LongPress;->isDeleted:Z

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 6

    iget-object v0, p0, Lkl/ime/go/ClipboardFilePage$LongPress;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lkl/ime/go/DialogThemeHelper;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const-string v4, "Copy again"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-boolean v5, p0, Lkl/ime/go/ClipboardFilePage$LongPress;->isDeleted:Z

    if-eqz v5, :cond_0

    const-string v4, "Delete permanently"

    goto :goto_0

    :cond_0
    const-string v4, "Delete"

    :goto_0
    aput-object v4, v2, v3

    new-instance v3, Lkl/ime/go/ClipboardFilePage$Action;

    iget v4, p0, Lkl/ime/go/ClipboardFilePage$LongPress;->index:I

    iget-object p1, p0, Lkl/ime/go/ClipboardFilePage$LongPress;->text:Ljava/lang/String;

    invoke-direct {v3, v0, v4, p1, v5}, Lkl/ime/go/ClipboardFilePage$Action;-><init>(Landroid/app/Activity;ILjava/lang/String;Z)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-static {v0}, Lkl/ime/go/DialogThemeHelper;->styleDialog(Landroid/app/AlertDialog;)V

    const/4 v0, 0x1

    return v0
.end method
