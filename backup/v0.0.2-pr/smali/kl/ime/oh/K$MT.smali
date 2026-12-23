.class Lkl/ime/oh/K$MT;
.super Ljava/lang/Object;
.source "K.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/K;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MT"
.end annotation


# instance fields
.field public b:B

.field c:B

.field private pc:[C

.field final synthetic this$0:Lkl/ime/oh/K;


# direct methods
.method constructor <init>(Lkl/ime/oh/K;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/K$MT;->this$0:Lkl/ime/oh/K;

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    iput-byte p1, p0, Lkl/ime/oh/K$MT;->c:B

    return-void
.end method

.method private ok()Z
    .locals 7

    iget-object v0, p0, Lkl/ime/oh/K$MT;->pc:[C

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-byte v2, p0, Lkl/ime/oh/K$MT;->b:B

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    if-nez v2, :cond_1

    .line 420
    aget-char v2, v0, v1

    const/16 v4, 0xe5

    if-ne v2, v4, :cond_1

    goto :goto_0

    :cond_1
    return v1

    .line 421
    :cond_2
    :goto_0
    array-length v0, v0

    const/4 v2, 0x1

    :goto_1
    if-ge v2, v0, :cond_4

    iget-object v4, p0, Lkl/ime/oh/K$MT;->pc:[C

    .line 423
    aget-char v4, v4, v2

    const v5, 0xe300

    const v6, 0xfa00

    invoke-static {v4, v5, v6}, Lkl/ime/oh/UR;->ir(III)Z

    move-result v4

    if-eqz v4, :cond_3

    return v1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    return v3
.end method


# virtual methods
.method public b()V
    .locals 2

    iget-byte v0, p0, Lkl/ime/oh/K$MT;->b:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v1, 0x2

    :cond_0
    int-to-byte v0, v1

    iput-byte v0, p0, Lkl/ime/oh/K$MT;->b:B

    return-void
.end method

.method public mt()V
    .locals 3

    .line 404
    invoke-direct {p0}, Lkl/ime/oh/K$MT;->ok()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 405
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->size()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    .line 406
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->cs()V

    goto :goto_0

    .line 408
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    :goto_0
    iget-byte v0, p0, Lkl/ime/oh/K$MT;->c:B

    add-int/2addr v0, v1

    int-to-byte v0, v0

    iput-byte v0, p0, Lkl/ime/oh/K$MT;->c:B

    :cond_1
    return-void
.end method

.method nmt()V
    .locals 2

    iget-byte v0, p0, Lkl/ime/oh/K$MT;->c:B

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lkl/ime/oh/K$MT;->this$0:Lkl/ime/oh/K;

    .line 389
    invoke-virtual {v0}, Lkl/ime/oh/K;->rshf()V

    :cond_0
    iput-byte v1, p0, Lkl/ime/oh/K$MT;->c:B

    iget-object v0, p0, Lkl/ime/oh/K$MT;->this$0:Lkl/ime/oh/K;

    .line 391
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v0, v0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lkl/ime/oh/TE$T;->c(I)V

    return-void
.end method

.method public to()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/K$MT;->this$0:Lkl/ime/oh/K;

    .line 442
    invoke-virtual {v0}, Lkl/ime/oh/K;->rshf()V

    return-void
.end method

.method tr([C)V
    .locals 1

    iput-object p1, p0, Lkl/ime/oh/K$MT;->pc:[C

    iget-byte p1, p0, Lkl/ime/oh/K$MT;->c:B

    if-lez p1, :cond_1

    iget-object p1, p0, Lkl/ime/oh/K$MT;->this$0:Lkl/ime/oh/K;

    .line 365
    invoke-static {p1}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, -0x1

    iput-byte p1, p0, Lkl/ime/oh/K$MT;->c:B

    goto :goto_0

    .line 369
    :cond_0
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-byte v0, p0, Lkl/ime/oh/K$MT;->c:B

    invoke-virtual {p1, v0}, Lkl/ime/oh/W;->df(I)V

    iget-object p1, p0, Lkl/ime/oh/K$MT;->this$0:Lkl/ime/oh/K;

    .line 370
    iget-object p1, p1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object p1, p1, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-object v0, p0, Lkl/ime/oh/K$MT;->this$0:Lkl/ime/oh/K;

    iget v0, v0, Lkl/ime/oh/K;->mtt:I

    add-int/lit16 v0, v0, 0xfa

    invoke-virtual {p1, v0}, Lkl/ime/oh/TE$T;->mt(I)V

    goto :goto_0

    .line 373
    :cond_1
    invoke-direct {p0}, Lkl/ime/oh/K$MT;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    iput-byte p1, p0, Lkl/ime/oh/K$MT;->c:B

    iget-object p1, p0, Lkl/ime/oh/K$MT;->this$0:Lkl/ime/oh/K;

    .line 375
    iget-object p1, p1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object p1, p1, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-object v0, p0, Lkl/ime/oh/K$MT;->this$0:Lkl/ime/oh/K;

    iget v0, v0, Lkl/ime/oh/K;->mtt:I

    add-int/lit16 v0, v0, 0xfa

    invoke-virtual {p1, v0}, Lkl/ime/oh/TE$T;->mt(I)V

    :cond_2
    :goto_0
    return-void
.end method
