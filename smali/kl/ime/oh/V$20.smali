.class Lkl/ime/oh/V$20;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->zhpyd()V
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

    iput-object p1, p0, Lkl/ime/oh/V$20;->this$0:Lkl/ime/oh/V;

    iput-object p2, p0, Lkl/ime/oh/V$20;->val$v:Landroid/view/View;

    .line 3411
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 3413
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3414
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget p1, p1, Lkl/ime/oh/L;->zt:I

    const/16 p2, 0x59

    if-ne p1, p2, :cond_0

    const-string p1, "Y"

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    iget-object p2, p0, Lkl/ime/oh/V$20;->val$v:Landroid/view/View;

    .line 3415
    sget v0, Lkl/ime/oh/R$id;->i1:I

    const-string v1, "Zh.mh"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    sput-boolean p2, Lkl/ime/oh/Zh;->mh:Z

    iget-object p2, p0, Lkl/ime/oh/V$20;->val$v:Landroid/view/View;

    .line 3416
    sget v0, Lkl/ime/oh/R$id;->i2:I

    const-string v1, "Zh.mh2"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    sput-boolean p2, Lkl/ime/oh/Zh;->mhNL:Z

    iget-object p2, p0, Lkl/ime/oh/V$20;->val$v:Landroid/view/View;

    .line 3417
    sget v0, Lkl/ime/oh/R$id;->i3:I

    const-string v1, "Zh.mh3"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p2

    sput-boolean p2, Lkl/ime/oh/Zh;->mhHuF:Z

    iget-object p2, p0, Lkl/ime/oh/V$20;->val$v:Landroid/view/View;

    .line 3418
    sget v0, Lkl/ime/oh/R$id;->i4:I

    const-string v1, "Zh.mh4"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, v0, p1}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p1

    sput-boolean p1, Lkl/ime/oh/Zh;->mhNgN:Z

    .line 3419
    sget-object p1, Lkl/ime/oh/M;->h:Lkl/ime/oh/H;

    invoke-virtual {p1}, Lkl/ime/oh/H;->zhFlag()V

    .line 3421
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->p()V

    return-void
.end method
