.class Lkl/ime/oh/V$16;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->ld(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/V$16;->val$v:Landroid/view/View;

    iput-object p2, p0, Lkl/ime/oh/V$16;->val$c:Landroid/content/Context;

    .line 3230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 3232
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3233
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 p2, 0x0

    const/4 v0, 0x0

    .line 3234
    :goto_0
    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v1, v1, Lkl/ime/oh/BQ;->id:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lkl/ime/oh/V$16;->val$v:Landroid/view/View;

    .line 3235
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->id:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3236
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "1"

    goto :goto_1

    :cond_0
    const-string v1, "-"

    :goto_1
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3239
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lkl/ime/oh/BQ;->ss(Ljava/lang/String;)V

    .line 3240
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    if-eqz p1, :cond_2

    .line 3241
    sget-object p1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    invoke-virtual {p1}, Lkl/ime/oh/BQ;->ex()V

    .line 3242
    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1, p2}, Lkl/ime/oh/LC;->s(I)V

    :cond_2
    iget-object p1, p0, Lkl/ime/oh/V$16;->val$c:Landroid/content/Context;

    .line 3244
    instance-of p2, p1, Lkl/ime/oh/BQS;

    if-eqz p2, :cond_3

    .line 3245
    check-cast p1, Lkl/ime/oh/BQS;

    .line 3246
    invoke-virtual {p1}, Lkl/ime/oh/BQS;->sync()V

    :cond_3
    return-void
.end method
