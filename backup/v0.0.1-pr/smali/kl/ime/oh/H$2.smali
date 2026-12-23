.class Lkl/ime/oh/H$2;
.super Landroid/os/Handler;
.source "H.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/H;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/H;


# direct methods
.method constructor <init>(Lkl/ime/oh/H;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/H$2;->this$0:Lkl/ime/oh/H;

    .line 692
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 695
    iget p1, p1, Landroid/os/Message;->what:I

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/H$2;->this$0:Lkl/ime/oh/H;

    .line 698
    invoke-static {p1}, Lkl/ime/oh/H;->access$1500(Lkl/ime/oh/H;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lkl/ime/oh/H$2;->this$0:Lkl/ime/oh/H;

    invoke-static {p1}, Lkl/ime/oh/H;->access$1500(Lkl/ime/oh/H;)[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    if-lez p1, :cond_1

    .line 700
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, p0, Lkl/ime/oh/H$2;->this$0:Lkl/ime/oh/H;

    invoke-static {v0}, Lkl/ime/oh/H;->access$1500(Lkl/ime/oh/H;)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lkl/ime/oh/C;->s([Ljava/lang/CharSequence;)V

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/H$2;->this$0:Lkl/ime/oh/H;

    .line 708
    iget-object p1, p1, Lkl/ime/oh/H;->candy:Lkl/ime/oh/H$Candy;

    const/4 v0, 0x0

    iput v0, p1, Lkl/ime/oh/H$Candy;->pg:I

    iget-object p1, p0, Lkl/ime/oh/H$2;->this$0:Lkl/ime/oh/H;

    .line 710
    invoke-virtual {p1}, Lkl/ime/oh/H;->invalidate()V

    iget-object p1, p0, Lkl/ime/oh/H$2;->this$0:Lkl/ime/oh/H;

    .line 711
    sget-object v0, Lkl/ime/oh/H$EMode;->eNull:Lkl/ime/oh/H$EMode;

    invoke-static {p1, v0}, Lkl/ime/oh/H;->access$1602(Lkl/ime/oh/H;Lkl/ime/oh/H$EMode;)Lkl/ime/oh/H$EMode;

    :goto_0
    return-void
.end method
