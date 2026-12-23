.class Lkl/ime/oh/BQS$2;
.super Ljava/lang/Object;
.source "BQS.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/BQS;->sz(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/BQS$2;->val$v:Landroid/view/View;

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 175
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lkl/ime/oh/BQS$2;->val$v:Landroid/view/View;

    .line 176
    sget p2, Lkl/ime/oh/R$id;->sz:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    .line 177
    invoke-virtual {p1}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p2

    sget v0, Lkl/ime/oh/R$id;->sm:I

    const-string v1, "V.W.L"

    const-string v2, "V.H.L"

    if-ne p2, v0, :cond_0

    .line 178
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    sget p2, Lkl/ime/oh/BQS;->minH:I

    invoke-virtual {p1, v2, p2}, Lkl/ime/oh/S;->s(Ljava/lang/String;I)V

    .line 179
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    sget p2, Lkl/ime/oh/BQS;->minW:I

    invoke-virtual {p1, v1, p2}, Lkl/ime/oh/S;->s(Ljava/lang/String;I)V

    goto :goto_0

    .line 181
    :cond_0
    invoke-virtual {p1}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p1

    sget p2, Lkl/ime/oh/R$id;->bg:I

    if-ne p1, p2, :cond_1

    .line 182
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    sget p2, Lkl/ime/oh/BQS;->bigH:I

    invoke-virtual {p1, v2, p2}, Lkl/ime/oh/S;->s(Ljava/lang/String;I)V

    .line 183
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    sget p2, Lkl/ime/oh/BQS;->bigW:I

    invoke-virtual {p1, v1, p2}, Lkl/ime/oh/S;->s(Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method
