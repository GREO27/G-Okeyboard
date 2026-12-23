.class Lkl/ime/oh/L$1;
.super Ljava/lang/Object;
.source "L.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/L;->m()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/L;

.field final synthetic val$al:Ljava/util/List;

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lkl/ime/oh/L;Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/L$1;->this$0:Lkl/ime/oh/L;

    iput-object p2, p0, Lkl/ime/oh/L$1;->val$al:Ljava/util/List;

    iput p3, p0, Lkl/ime/oh/L$1;->val$n:I

    .line 2731
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2733
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    add-int/lit8 p1, p2, 0x1

    iget v0, p0, Lkl/ime/oh/L$1;->val$n:I

    if-ge p2, v0, :cond_0

    iget-object p1, p0, Lkl/ime/oh/L$1;->this$0:Lkl/ime/oh/L;

    .line 2743
    invoke-virtual {p1, p2}, Lkl/ime/oh/L;->diys(I)V

    goto :goto_0

    :cond_0
    if-lez v0, :cond_1

    sub-int p1, p2, v0

    :cond_1
    if-nez p1, :cond_2

    iget-object p1, p0, Lkl/ime/oh/L$1;->this$0:Lkl/ime/oh/L;

    .line 2751
    invoke-virtual {p1}, Lkl/ime/oh/L;->cd()V

    goto :goto_0

    :cond_2
    const/4 p2, 0x1

    if-ne p1, p2, :cond_3

    iget-object p1, p0, Lkl/ime/oh/L$1;->this$0:Lkl/ime/oh/L;

    .line 2753
    invoke-static {p1}, Lkl/ime/oh/L;->access$1500(Lkl/ime/oh/L;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lkl/ime/oh/L$1;->this$0:Lkl/ime/oh/L;

    sub-int/2addr p1, p2

    .line 2756
    invoke-virtual {v0, p1}, Lkl/ime/oh/L;->snl(I)V

    :goto_0
    return-void
.end method
