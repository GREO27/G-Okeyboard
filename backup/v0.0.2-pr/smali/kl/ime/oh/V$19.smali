.class Lkl/ime/oh/V$19;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->ld(Landroid/widget/CheckBox;Ljava/lang/String;I[ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Landroid/widget/CheckBox;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$lg:[Z

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>([ZLandroid/view/View;Ljava/lang/String;Landroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/V$19;->val$lg:[Z

    iput-object p2, p0, Lkl/ime/oh/V$19;->val$v:Landroid/view/View;

    iput-object p3, p0, Lkl/ime/oh/V$19;->val$key:Ljava/lang/String;

    iput-object p4, p0, Lkl/ime/oh/V$19;->val$cb:Landroid/widget/CheckBox;

    .line 3314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 3316
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3317
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 p2, 0x0

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lkl/ime/oh/V$19;->val$lg:[Z

    .line 3320
    array-length v1, v1

    if-ge p2, v1, :cond_1

    iget-object v1, p0, Lkl/ime/oh/V$19;->val$v:Landroid/view/View;

    .line 3321
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v2, v2, Lkl/ime/oh/BQ;->id:[I

    aget v2, v2, p2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3322
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    or-int/2addr v0, v1

    if-eqz v1, :cond_0

    const-string v1, "1"

    goto :goto_1

    :cond_0
    const-string v1, "-"

    .line 3325
    :goto_1
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 3328
    :cond_1
    sget-object p2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v1, p0, Lkl/ime/oh/V$19;->val$key:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lkl/ime/oh/V$19;->val$lg:[Z

    invoke-virtual {p2, v1, p1, v2}, Lkl/ime/oh/BQ;->ssLg(Ljava/lang/String;Ljava/lang/String;[Z)V

    iget-object p1, p0, Lkl/ime/oh/V$19;->val$cb:Landroid/widget/CheckBox;

    .line 3329
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
