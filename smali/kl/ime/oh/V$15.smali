.class Lkl/ime/oh/V$15;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->pd()V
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

    iput-object p1, p0, Lkl/ime/oh/V$15;->this$0:Lkl/ime/oh/V;

    iput-object p2, p0, Lkl/ime/oh/V$15;->val$v:Landroid/view/View;

    .line 3194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 3196
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3197
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/V$15;->val$v:Landroid/view/View;

    sget v0, Lkl/ime/oh/R$id;->i1:I

    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v1}, Lkl/ime/oh/S;->kip()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lkl/ime/oh/I;->p:Z

    .line 3199
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean p1, p1, Lkl/ime/oh/I;->p:Z

    if-eqz p1, :cond_0

    .line 3200
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string p2, "I.P"

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lkl/ime/oh/S;->s(Ljava/lang/String;Z)V

    .line 3201
    :cond_0
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->osi1()V

    .line 3202
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object p2, p0, Lkl/ime/oh/V$15;->val$v:Landroid/view/View;

    sget v0, Lkl/ime/oh/R$id;->i2:I

    const-string v1, "I.gs"

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lkl/ime/oh/K;->sm:Z

    .line 3203
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/V$15;->val$v:Landroid/view/View;

    sget v0, Lkl/ime/oh/R$id;->i3:I

    const-string v1, "I.nwp"

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lkl/ime/oh/I;->nwp:Z

    .line 3204
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->nwp()V

    .line 3205
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/V$15;->val$v:Landroid/view/View;

    sget v0, Lkl/ime/oh/R$id;->i4:I

    const-string v1, "I.calc"

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lkl/ime/oh/I;->clc:Z

    .line 3206
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->p(Ljava/lang/Object;)V

    return-void
.end method
