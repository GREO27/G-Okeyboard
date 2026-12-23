.class Lkl/ime/oh/IESet$3;
.super Ljava/lang/Object;
.source "IESet.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/IESet;->showImportConfirm(Landroid/net/Uri;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/IESet;

.field final synthetic val$fromFile:Z

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lkl/ime/oh/IESet;Landroid/net/Uri;Z)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/IESet$3;->this$0:Lkl/ime/oh/IESet;

    iput-object p2, p0, Lkl/ime/oh/IESet$3;->val$uri:Landroid/net/Uri;

    iput-boolean p3, p0, Lkl/ime/oh/IESet$3;->val$fromFile:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    # item10: only the positive button applies the import
    const/4 v0, -0x1

    if-ne p2, v0, :cond_ret

    iget-boolean p2, p0, Lkl/ime/oh/IESet$3;->val$fromFile:Z

    if-eqz p2, :cond_editor

    iget-object p1, p0, Lkl/ime/oh/IESet$3;->this$0:Lkl/ime/oh/IESet;

    iget-object p2, p0, Lkl/ime/oh/IESet$3;->val$uri:Landroid/net/Uri;

    invoke-virtual {p1, p2}, Lkl/ime/oh/IESet;->confirmImportFile(Landroid/net/Uri;)V

    return-void

    :cond_editor
    iget-object p1, p0, Lkl/ime/oh/IESet$3;->this$0:Lkl/ime/oh/IESet;

    invoke-virtual {p1}, Lkl/ime/oh/IESet;->confirmEditorSave()V

    :cond_ret
    return-void
.end method
