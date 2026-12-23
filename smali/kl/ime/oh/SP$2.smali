.class Lkl/ime/oh/SP$2;
.super Ljava/lang/Object;
.source "SP.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/SP;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/SP;


# direct methods
.method constructor <init>(Lkl/ime/oh/SP;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/SP$2;->this$0:Lkl/ime/oh/SP;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/SP$2;->this$0:Lkl/ime/oh/SP;

    const-string v1, "clipboard"

    .line 34
    invoke-virtual {v0, v1}, Lkl/ime/oh/SP;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/ClipboardManager;

    .line 35
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 36
    sget v1, Lkl/ime/oh/R$id;->i2:I

    if-ne p1, v1, :cond_0

    .line 37
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->cc:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 38
    :cond_0
    sget v1, Lkl/ime/oh/R$id;->i3:I

    if-ne p1, v1, :cond_1

    .line 40
    invoke-virtual {v0}, Landroid/text/ClipboardManager;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x10

    invoke-static {p1, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    long-to-int p1, v0

    .line 41
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v1, v1, Lkl/ime/oh/V;->ci:I

    aput p1, v0, v1

    iget-object p1, p0, Lkl/ime/oh/SP$2;->this$0:Lkl/ime/oh/SP;

    .line 42
    invoke-static {p1}, Lkl/ime/oh/SP;->access$000(Lkl/ime/oh/SP;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method
