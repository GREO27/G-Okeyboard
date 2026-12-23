.class Lkl/ime/oh/LC$2;
.super Ljava/lang/Object;
.source "LC.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/LC;->m(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/LC;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lkl/ime/oh/LC;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/LC$2;->this$0:Lkl/ime/oh/LC;

    iput p2, p0, Lkl/ime/oh/LC$2;->val$i:I

    .line 655
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 657
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lkl/ime/oh/LC$2;->this$0:Lkl/ime/oh/LC;

    iget v0, p0, Lkl/ime/oh/LC$2;->val$i:I

    .line 658
    invoke-virtual {p1, v0, p2}, Lkl/ime/oh/LC;->m(II)V

    return-void
.end method
