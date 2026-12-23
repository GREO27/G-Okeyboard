.class Lkl/ime/oh/I$2;
.super Ljava/lang/Object;
.source "I.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/I;->lp(Ljava/lang/CharSequence;)B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/I;

.field final synthetic val$s:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Lkl/ime/oh/I;Ljava/lang/CharSequence;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/I$2;->this$0:Lkl/ime/oh/I;

    iput-object p2, p0, Lkl/ime/oh/I$2;->val$s:Ljava/lang/CharSequence;

    .line 3299
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 3301
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lkl/ime/oh/I$2;->this$0:Lkl/ime/oh/I;

    iget-object v0, p0, Lkl/ime/oh/I$2;->val$s:Ljava/lang/CharSequence;

    const/4 v1, 0x1

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 3303
    :goto_0
    invoke-virtual {p1, v0, p2}, Lkl/ime/oh/I;->addWordToDictionary(Ljava/lang/CharSequence;Z)V

    iget-object p1, p0, Lkl/ime/oh/I$2;->this$0:Lkl/ime/oh/I;

    .line 3309
    iget p1, p1, Lkl/ime/oh/I;->awd:I

    if-lez p1, :cond_1

    .line 3310
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/I$2;->this$0:Lkl/ime/oh/I;

    sget v0, Lkl/ime/oh/R$string;->dn:I

    invoke-virtual {p2, v0}, Lkl/ime/oh/I;->gs(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p1, p0, Lkl/ime/oh/I$2;->this$0:Lkl/ime/oh/I;

    .line 3311
    iget p2, p1, Lkl/ime/oh/I;->awd:I

    sub-int/2addr p2, v1

    iput p2, p1, Lkl/ime/oh/I;->awd:I

    .line 3312
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object p2, p0, Lkl/ime/oh/I$2;->this$0:Lkl/ime/oh/I;

    iget p2, p2, Lkl/ime/oh/I;->awd:I

    const-string v0, "I.awd"

    invoke-virtual {p1, v0, p2}, Lkl/ime/oh/S;->s(Ljava/lang/String;I)V

    :cond_1
    return-void
.end method
