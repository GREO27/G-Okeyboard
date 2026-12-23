.class Lkl/ime/oh/V$14;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->ad()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/V;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lkl/ime/oh/V;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/V$14;->this$0:Lkl/ime/oh/V;

    iput-object p2, p0, Lkl/ime/oh/V$14;->val$v:Landroid/view/View;

    .line 3168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 3170
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3171
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/V$14;->val$v:Landroid/view/View;

    sget v0, Lkl/ime/oh/R$id;->fp:I

    const-string v1, "I.AP"

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lkl/ime/oh/I;->ap:Z

    .line 3172
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/V$14;->val$v:Landroid/view/View;

    sget v0, Lkl/ime/oh/R$id;->isas:I

    const-string v1, "I.sw"

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lkl/ime/oh/I;->isas:Z

    .line 3173
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean p2, p2, Lkl/ime/oh/I;->isas:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_0

    iget-object p2, p0, Lkl/ime/oh/V$14;->val$v:Landroid/view/View;

    sget v2, Lkl/ime/oh/R$id;->isbs:I

    const-string v3, "I.isbs"

    invoke-static {p2, v2, v3}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p1, Lkl/ime/oh/I;->isbs:Z

    .line 3174
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean p2, p2, Lkl/ime/oh/I;->isbs:Z

    if-nez p2, :cond_1

    iget-object p2, p0, Lkl/ime/oh/V$14;->val$v:Landroid/view/View;

    sget v2, Lkl/ime/oh/R$id;->ps:I

    const-string v3, "I.ps"

    invoke-static {p2, v2, v3}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p1, Lkl/ime/oh/I;->ps:Z

    .line 3175
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/V$14;->val$v:Landroid/view/View;

    sget v0, Lkl/ime/oh/R$id;->i4:I

    const-string v1, "I.ac"

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lkl/ime/oh/I;->ac:Z

    .line 3176
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/V$14;->val$v:Landroid/view/View;

    sget v0, Lkl/ime/oh/R$id;->i6:I

    const-string v1, "I.aA"

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lkl/ime/oh/I;->aA:Z

    .line 3177
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    const/16 p2, 0x7266

    invoke-virtual {p1, p2}, Lkl/ime/oh/LC;->l(I)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/V$14;->val$v:Landroid/view/View;

    sget v0, Lkl/ime/oh/R$id;->i5:I

    const-string v1, "I.APFR"

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lkl/ime/oh/I;->apfr:Z

    .line 3178
    :cond_2
    invoke-static {}, Lkl/ime/oh/BinaryDictionary;->sf()V

    return-void
.end method
