.class Lkl/ime/oh/L$2;
.super Ljava/lang/Object;
.source "L.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/L;->diys(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/L;

.field final synthetic val$j:I

.field final synthetic val$nm:Ljava/lang/String;


# direct methods
.method constructor <init>(Lkl/ime/oh/L;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/L$2;->this$0:Lkl/ime/oh/L;

    iput-object p2, p0, Lkl/ime/oh/L$2;->val$nm:Ljava/lang/String;

    iput p3, p0, Lkl/ime/oh/L$2;->val$j:I

    .line 2774
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    const-string p1, "\nOK_Layout_End\n"

    const-string v0, "\n"

    const-string v1, "OK_Layout_Begin\nName:"

    const-string v2, "onScreen"

    const-string v3, ""

    if-eqz p2, :cond_5

    const/4 v4, 0x1

    if-eq p2, v4, :cond_3

    const/4 p1, 0x2

    if-eq p2, p1, :cond_2

    const/4 p1, 0x3

    if-eq p2, p1, :cond_1

    const/4 p1, 0x4

    if-eq p2, p1, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/L$2;->this$0:Lkl/ime/oh/L;

    iget p2, p0, Lkl/ime/oh/L$2;->val$j:I

    add-int/lit8 p2, p2, 0x64

    .line 2804
    invoke-virtual {p1, p2}, Lkl/ime/oh/L;->snl(I)V

    goto/16 :goto_0

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/L$2;->this$0:Lkl/ime/oh/L;

    iget p2, p0, Lkl/ime/oh/L$2;->val$j:I

    iget-object v0, p0, Lkl/ime/oh/L$2;->val$nm:Ljava/lang/String;

    .line 2801
    invoke-virtual {p1, p2, v0}, Lkl/ime/oh/L;->rmv(ILjava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lkl/ime/oh/L$2;->this$0:Lkl/ime/oh/L;

    iget p2, p0, Lkl/ime/oh/L$2;->val$j:I

    iget-object v0, p0, Lkl/ime/oh/L$2;->val$nm:Ljava/lang/String;

    .line 2797
    invoke-virtual {p1, p2, v0}, Lkl/ime/oh/L;->rmv(ILjava/lang/String;)V

    iget-object p1, p0, Lkl/ime/oh/L$2;->this$0:Lkl/ime/oh/L;

    .line 2798
    invoke-virtual {p1}, Lkl/ime/oh/L;->pcd()V

    goto :goto_0

    .line 2789
    :cond_3
    sget-object p2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v4, p0, Lkl/ime/oh/L$2;->this$0:Lkl/ime/oh/L;

    iget-object v5, p0, Lkl/ime/oh/L$2;->val$nm:Ljava/lang/String;

    invoke-static {v4, v5}, Lkl/ime/oh/L;->access$1600(Lkl/ime/oh/L;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4, v3}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2790
    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 2791
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lkl/ime/oh/L$2;->val$nm:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_4
    iget-object p1, p0, Lkl/ime/oh/L$2;->this$0:Lkl/ime/oh/L;

    .line 2794
    invoke-virtual {p1, p2}, Lkl/ime/oh/L;->cp(Ljava/lang/String;)V

    goto :goto_0

    .line 2780
    :cond_5
    sget-object p2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v4, p0, Lkl/ime/oh/L$2;->this$0:Lkl/ime/oh/L;

    iget-object v5, p0, Lkl/ime/oh/L$2;->val$nm:Ljava/lang/String;

    invoke-static {v4, v5}, Lkl/ime/oh/L;->access$1600(Lkl/ime/oh/L;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4, v3}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2782
    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 2783
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lkl/ime/oh/L$2;->val$nm:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2786
    :cond_6
    invoke-static {p2}, Lkl/ime/oh/M;->le(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
