.class Lkl/ime/oh/I$T;
.super Landroid/os/Handler;
.source "I.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/I;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "T"
.end annotation


# static fields
.field private static final C:I = 0x6

.field private static final CA:I = 0x8

.field private static final EX:I = 0x4

.field private static final OFV:I = 0xa

.field private static final OSI:I = 0x2

.field private static final OUS:I = 0x3

.field private static final P:I = 0x0

.field private static final S:I = 0x7

.field private static final SC:I = 0x9

.field private static final VO:I = 0x5


# instance fields
.field final synthetic this$0:Lkl/ime/oh/I;


# direct methods
.method constructor <init>(Lkl/ime/oh/I;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5794
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public c(I)V
    .locals 0

    .line 5991
    invoke-virtual {p0, p1}, Lkl/ime/oh/I$T;->removeMessages(I)V

    return-void
.end method

.method public c1()V
    .locals 3

    const/4 v0, 0x6

    .line 5940
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    .line 5941
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0xa

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/I$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public ca1()V
    .locals 3

    const/16 v0, 0x8

    .line 5903
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    .line 5904
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/I$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public cmw1(C)V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5946
    iget-boolean v0, v0, Lkl/ime/oh/I;->p1:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 5948
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    iget-object v1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5949
    iput-boolean v0, v1, Lkl/ime/oh/I;->p1:Z

    iget-object v0, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5950
    invoke-virtual {v0}, Lkl/ime/oh/I;->p()V

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5953
    invoke-virtual {v0, p1}, Lkl/ime/oh/I;->cmw(C)V

    return-void
.end method

.method public ex()V
    .locals 3

    const/4 v0, 0x4

    .line 5869
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    .line 5870
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v1}, Lkl/ime/oh/V;->hb()Z

    .line 5871
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/I$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 5806
    :try_start_0
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v1, :cond_0

    const v1, 0x102001f

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5857
    invoke-virtual {p1}, Lkl/ime/oh/I;->ofv()V

    goto :goto_0

    :pswitch_1
    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5815
    invoke-virtual {p1, v1}, Lkl/ime/oh/I;->pcma(I)V

    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    const v0, 0x1020020

    .line 5816
    invoke-virtual {p1, v0}, Lkl/ime/oh/I;->pcma(I)V

    goto :goto_0

    :pswitch_2
    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5811
    invoke-virtual {p1, v1}, Lkl/ime/oh/I;->pcma(I)V

    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    const v0, 0x1020021

    .line 5812
    invoke-virtual {p1, v0}, Lkl/ime/oh/I;->pcma(I)V

    goto :goto_0

    :pswitch_3
    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5808
    invoke-virtual {p1, v1}, Lkl/ime/oh/I;->pcma(I)V

    goto :goto_0

    :pswitch_4
    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5819
    invoke-virtual {p1, v2}, Lkl/ime/oh/I;->rct(Z)V

    goto :goto_0

    .line 5834
    :pswitch_5
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    iget v0, v0, Lkl/ime/oh/I;->shk:I

    invoke-virtual {p1, v0}, Lkl/ime/oh/K;->gk(I)V

    goto :goto_0

    .line 5854
    :pswitch_6
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5826
    invoke-static {p1, v2}, Lkl/ime/oh/I;->access$100(Lkl/ime/oh/I;Z)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5822
    iput-boolean v0, p1, Lkl/ime/oh/I;->p1:Z

    iget-object p1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5823
    invoke-virtual {p1}, Lkl/ime/oh/I;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 5861
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public ofv1()V
    .locals 3

    .line 5978
    invoke-virtual {p0}, Lkl/ime/oh/I$T;->ofvc()V

    const/16 v0, 0xa

    .line 5979
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/I$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public ofvc()V
    .locals 1

    const/16 v0, 0xa

    .line 5970
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    return-void
.end method

.method public osi1()V
    .locals 3

    .line 5958
    invoke-virtual {p0}, Lkl/ime/oh/I$T;->ofvc()V

    const/4 v0, 0x2

    .line 5959
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    .line 5960
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/I$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public p1()V
    .locals 3

    const/4 v0, 0x0

    .line 5923
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    .line 5924
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->ns()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5925
    iput-boolean v2, v1, Lkl/ime/oh/I;->p1:Z

    .line 5926
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v1, v1, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    iget-byte v1, v1, Lkl/ime/oh/K$D1;->cc:B

    if-gtz v1, :cond_0

    const-wide/16 v1, 0x32

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0xa

    :goto_0
    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/I$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/I$T;->this$0:Lkl/ime/oh/I;

    .line 5928
    invoke-virtual {v0}, Lkl/ime/oh/I;->p()V

    :goto_1
    return-void
.end method

.method public sa1()V
    .locals 3

    const/4 v0, 0x7

    .line 5895
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    .line 5896
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0xa

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/I$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public sc1()V
    .locals 3

    const/16 v0, 0x9

    .line 5911
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    .line 5912
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/I$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public vo()V
    .locals 3

    const/4 v0, 0x5

    .line 5983
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->c(I)V

    .line 5984
    invoke-virtual {p0, v0}, Lkl/ime/oh/I$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x190

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/I$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method
