.class Lkl/ime/oh/TE$T;
.super Landroid/os/Handler;
.source "TE.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/TE;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "T"
.end annotation


# static fields
.field static final LP:I = 0x0

.field static final MT:I = 0x2


# instance fields
.field dr:Z

.field lp:Z

.field public mt:Z

.field final synthetic this$0:Lkl/ime/oh/TE;


# direct methods
.method constructor <init>(Lkl/ime/oh/TE;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/TE$T;->this$0:Lkl/ime/oh/TE;

    .line 172
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public c(I)V
    .locals 0

    .line 239
    invoke-virtual {p0, p1}, Lkl/ime/oh/TE$T;->removeMessages(I)V

    return-void
.end method

.method public dr()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lkl/ime/oh/TE$T;->dr:Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/TE$T;->this$0:Lkl/ime/oh/TE;

    .line 189
    invoke-virtual {v0, p1}, Lkl/ime/oh/TE;->hm(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 191
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public lp(J)V
    .locals 1

    const/4 v0, 0x0

    .line 203
    invoke-virtual {p0, v0}, Lkl/ime/oh/TE$T;->c(I)V

    .line 205
    invoke-virtual {p0, v0}, Lkl/ime/oh/TE$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2}, Lkl/ime/oh/TE$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public mt(I)V
    .locals 3

    const/4 v0, 0x2

    .line 224
    invoke-virtual {p0, v0}, Lkl/ime/oh/TE$T;->c(I)V

    .line 225
    invoke-virtual {p0, v0}, Lkl/ime/oh/TE$T;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    mul-int/lit16 p1, p1, 0x190

    div-int/lit8 p1, p1, 0x64

    add-int/lit16 p1, p1, 0xc8

    int-to-long v1, p1

    invoke-virtual {p0, v0, v1, v2}, Lkl/ime/oh/TE$T;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method
