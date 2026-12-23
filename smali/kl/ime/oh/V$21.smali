.class Lkl/ime/oh/V$21;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->vd()V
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

    iput-object p1, p0, Lkl/ime/oh/V$21;->this$0:Lkl/ime/oh/V;

    iput-object p2, p0, Lkl/ime/oh/V$21;->val$v:Landroid/view/View;

    .line 3445
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 3447
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3448
    sget-object p1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget p1, p1, Lkl/ime/oh/L;->zt:I

    iget-object p1, p0, Lkl/ime/oh/V$21;->val$v:Landroid/view/View;

    .line 3449
    sget p2, Lkl/ime/oh/R$id;->i1:I

    const-string v0, "I.TLX"

    invoke-static {p1, p2, v0}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p1

    sput-boolean p1, Lkl/ime/oh/V;->tlx:Z

    iget-object p1, p0, Lkl/ime/oh/V$21;->val$v:Landroid/view/View;

    .line 3450
    sget p2, Lkl/ime/oh/R$id;->i2:I

    const-string v0, "I.VNI"

    invoke-static {p1, p2, v0}, Lkl/ime/oh/V;->access$500(Landroid/view/View;ILjava/lang/String;)Z

    move-result p1

    sput-boolean p1, Lkl/ime/oh/V;->vni:Z

    .line 3455
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->osi1()V

    .line 3456
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->p()V

    return-void
.end method
