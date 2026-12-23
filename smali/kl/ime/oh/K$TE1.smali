.class Lkl/ime/oh/K$TE1;
.super Lkl/ime/oh/TE;
.source "K.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/K;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TE1"
.end annotation


# instance fields
.field i:I

.field j:I

.field final synthetic this$0:Lkl/ime/oh/K;


# direct methods
.method constructor <init>(Lkl/ime/oh/K;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7274
    invoke-direct {p0}, Lkl/ime/oh/TE;-><init>()V

    return-void
.end method

.method private aud0()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7875
    iget-boolean v0, v0, Lkl/ime/oh/K;->sc2:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    .line 7878
    iget v0, p0, Lkl/ime/oh/K$TE1;->x1:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->x:I

    .line 7879
    iget v0, p0, Lkl/ime/oh/K$TE1;->x2:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->x1:I

    .line 7880
    iget v0, p0, Lkl/ime/oh/K$TE1;->x:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->x2:I

    .line 7881
    iget v0, p0, Lkl/ime/oh/K$TE1;->y1:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->y:I

    .line 7882
    iget v0, p0, Lkl/ime/oh/K$TE1;->y2:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->y1:I

    .line 7883
    iget v0, p0, Lkl/ime/oh/K$TE1;->y:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->y2:I

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v1, 0x1

    .line 7884
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$5300(Lkl/ime/oh/K;I)Z

    .line 7887
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {v0}, Lkl/ime/oh/TE$T;->dr()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7891
    invoke-static {v0}, Lkl/ime/oh/K;->access$4400(Lkl/ime/oh/K;)V

    :goto_0
    return-void
.end method

.method private audr(C)V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7904
    invoke-static {v0}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object v1

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$5200(Lkl/ime/oh/K;[C)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7905
    invoke-static {v0}, Lkl/ime/oh/K;->access$900(Lkl/ime/oh/K;)C

    move-result v1

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$3602(Lkl/ime/oh/K;C)C

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7908
    invoke-virtual {v0}, Lkl/ime/oh/K;->ra()V

    .line 7909
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->us()V

    const v0, 0xf825

    if-ne p1, v0, :cond_1

    .line 7915
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    .line 7918
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->fc()V

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7922
    invoke-static {p1}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    .line 7923
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->trf()Z

    .line 7927
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->cc()V

    return-void
.end method

.method private audr2(C)C
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7841
    invoke-static {v0}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7843
    invoke-static {p1}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object p1

    const/4 v0, 0x0

    aget-char p1, p1, v0

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v0, 0x1

    .line 7849
    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$5100(Lkl/ime/oh/K;I)Z

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7851
    invoke-static {p1}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object v0

    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$5200(Lkl/ime/oh/K;[C)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7852
    invoke-static {p1}, Lkl/ime/oh/K;->access$900(Lkl/ime/oh/K;)C

    move-result v0

    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$3602(Lkl/ime/oh/K;C)C

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7855
    invoke-static {p1}, Lkl/ime/oh/K;->access$900(Lkl/ime/oh/K;)C

    move-result p1

    :cond_1
    const v0, 0xf81e

    if-ne p1, v0, :cond_2

    .line 7862
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->cc()V

    :cond_2
    return p1
.end method

.method private aulp()V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7772
    invoke-static {v0}, Lkl/ime/oh/K;->access$900(Lkl/ime/oh/K;)C

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7775
    invoke-static {v0}, Lkl/ime/oh/K;->access$3300(Lkl/ime/oh/K;)I

    move-result v1

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$4900(Lkl/ime/oh/K;I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$3500(Lkl/ime/oh/K;)I

    move-result v0

    sub-int/2addr v0, v1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$3500(Lkl/ime/oh/K;)I

    move-result v0

    :goto_0
    if-ltz v0, :cond_4

    .line 7783
    sget-object v2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v3, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-boolean v3, v3, Lkl/ime/oh/K;->sw:Z

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$2200(Lkl/ime/oh/K;)B

    move-result v1

    :goto_1
    iget-object v3, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7784
    invoke-static {v3}, Lkl/ime/oh/K;->access$3300(Lkl/ime/oh/K;)I

    move-result v3

    .line 7783
    invoke-virtual {v2, v1, v3, v0}, Lkl/ime/oh/L;->g(III)C

    move-result v0

    if-lez v0, :cond_3

    const/16 v1, 0x20

    if-eq v0, v1, :cond_3

    .line 7787
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1, v0}, Lkl/ime/oh/W;->df(C)V

    goto :goto_2

    .line 7789
    :cond_3
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->cc()V

    :cond_4
    :goto_2
    return-void
.end method

.method private aumv()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v1, 0x0

    .line 7797
    iput-object v1, v0, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7802
    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v1, 0x0

    .line 7803
    iput-boolean v1, v0, Lkl/ime/oh/K;->lck:Z

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7805
    invoke-static {v0}, Lkl/ime/oh/K;->access$5000(Lkl/ime/oh/K;)V

    .line 7809
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->isas:Z

    if-nez v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {v0}, Lkl/ime/oh/LC;->nsp()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7811
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    invoke-virtual {v0}, Lkl/ime/oh/K$TE1;->rs()V

    :cond_2
    return-void
.end method

.method private ausb()V
    .locals 4

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7696
    iget v1, p0, Lkl/ime/oh/K$TE1;->x:I

    iget v2, p0, Lkl/ime/oh/K$TE1;->y:I

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Lkl/ime/oh/K;->access$3100(Lkl/ime/oh/K;III)Z

    .line 7697
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->lcb()C

    move-result v0

    const v1, 0xf82b

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7698
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lkl/ime/oh/C;->emj:Z

    iput-boolean v2, v0, Lkl/ime/oh/K;->lck:Z

    .line 7701
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->cc()V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7702
    invoke-static {v0}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    return-void
.end method

.method private auscm()V
    .locals 2

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v1, 0x0

    .line 7934
    iput-object v1, v0, Lkl/ime/oh/K;->scm:Lkl/ime/oh/K$SCM;

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v1, 0x0

    .line 7935
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$602(Lkl/ime/oh/K;I)I

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7936
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$702(Lkl/ime/oh/K;C)C

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7937
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    invoke-virtual {v0}, Lkl/ime/oh/K$TE1;->rs()V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7939
    invoke-static {v0}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    .line 7941
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->us()V

    .line 7942
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->trf()Z

    return-void
.end method

.method private aushf(C)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_5

    const v2, 0xf81e

    if-ne p1, v2, :cond_0

    goto/16 :goto_0

    :cond_0
    const v1, 0xf82f

    if-eq p1, v1, :cond_8

    const v1, 0xf823

    if-eq p1, v1, :cond_8

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7741
    iput-boolean v0, p1, Lkl/ime/oh/K;->stk:Z

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7742
    invoke-static {p1}, Lkl/ime/oh/K;->access$4500(Lkl/ime/oh/K;)B

    move-result p1

    if-lez p1, :cond_2

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7743
    invoke-static {p1}, Lkl/ime/oh/K;->access$4510(Lkl/ime/oh/K;)B

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7744
    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$1102(Lkl/ime/oh/K;C)C

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7745
    iget-object v1, p1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v1, v1, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-object v2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v2, v2, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iput-boolean v0, v2, Lkl/ime/oh/TE$T;->lp:Z

    iput-boolean v0, v1, Lkl/ime/oh/TE$T;->dr:Z

    iput-boolean v0, p1, Lkl/ime/oh/K;->au:Z

    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$4602(Lkl/ime/oh/K;Z)Z

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7749
    iget-object p1, p1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object p1, p1, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {p1, v0}, Lkl/ime/oh/TE$T;->c(I)V

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7750
    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$602(Lkl/ime/oh/K;I)I

    .line 7751
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->ns()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7752
    iget-object p1, p1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    invoke-virtual {p1}, Lkl/ime/oh/K$TE1;->rs()V

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v0, -0x2

    .line 7753
    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$4802(Lkl/ime/oh/K;I)I

    move-result v0

    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$4702(Lkl/ime/oh/K;I)I

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7756
    iget-object p1, p1, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-byte p1, p1, Lkl/ime/oh/K$MT;->c:B

    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7757
    invoke-virtual {p1}, Lkl/ime/oh/K;->ra1()V

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7759
    invoke-virtual {p1}, Lkl/ime/oh/K;->ra()V

    .line 7761
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-char p1, p1, Lkl/ime/oh/I;->pc:C

    const/16 v0, 0x20

    if-eq p1, v0, :cond_4

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-char p1, p1, Lkl/ime/oh/I;->pc:C

    const/16 v0, 0xa

    if-ne p1, v0, :cond_8

    .line 7762
    :cond_4
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->us()V

    goto :goto_2

    :cond_5
    :goto_0
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7715
    iget-byte p1, p1, Lkl/ime/oh/K;->st:B

    const/16 v2, 0x8

    if-eq p1, v2, :cond_8

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7716
    invoke-static {p1}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-byte p1, p1, Lkl/ime/oh/K;->st:B

    if-eq p1, v1, :cond_6

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7722
    invoke-virtual {p1}, Lkl/ime/oh/K;->ra()V

    goto :goto_1

    :cond_6
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7728
    iput-boolean v1, p1, Lkl/ime/oh/K;->stk:Z

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7731
    invoke-virtual {p1}, Lkl/ime/oh/K;->ra()V

    .line 7734
    :goto_1
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-byte v2, v2, Lkl/ime/oh/K;->st:B

    if-ne v2, v1, :cond_7

    const/4 v0, 0x1

    :cond_7
    invoke-virtual {p1, v0}, Lkl/ime/oh/W;->u(Z)V

    .line 7736
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->size()I

    move-result p1

    if-lez p1, :cond_8

    .line 7737
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1, p0}, Lkl/ime/oh/I;->p(Ljava/lang/Object;)V

    :cond_8
    :goto_2
    return-void
.end method

.method private auxk()V
    .locals 2

    .line 7826
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$900(Lkl/ime/oh/K;)C

    move-result v1

    invoke-virtual {v0, v1}, Lkl/ime/oh/W;->df(C)V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7827
    invoke-virtual {v0}, Lkl/ime/oh/K;->p()V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7830
    invoke-virtual {v0}, Lkl/ime/oh/K;->ra()V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7831
    invoke-static {v0}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7832
    invoke-virtual {v0}, Lkl/ime/oh/K;->rnl()V

    .line 7833
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->us()V

    return-void
.end method

.method private rk(CZ)Z
    .locals 7

    const/16 v0, 0x14

    const/4 v1, 0x0

    const v2, 0x77777777

    const/4 v3, 0x1

    sparse-switch p1, :sswitch_data_0

    if-eqz p2, :cond_f

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8269
    invoke-static {p1}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result p1

    if-ne p1, v3, :cond_f

    .line 8272
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-object p2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-boolean p2, p2, Lkl/ime/oh/K;->lp:Z

    if-eqz p2, :cond_e

    sget-object p2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {p2}, Lkl/ime/oh/L;->t9()Z

    move-result p2

    if-nez p2, :cond_e

    const/4 v1, 0x1

    goto/16 :goto_3

    .line 8131
    :sswitch_0
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v2, p1}, Lkl/ime/oh/W;->df(C)V

    iget-object v2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8132
    invoke-static {v2}, Lkl/ime/oh/K;->access$4400(Lkl/ime/oh/K;)V

    .line 8133
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v2, p1}, Lkl/ime/oh/W;->ac(I)V

    .line 8134
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {p1}, Lkl/ime/oh/TE$T;->dr()V

    .line 8139
    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    if-le p1, v0, :cond_0

    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    add-int/lit8 p1, p1, -0xf

    iput p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    .line 8140
    :cond_0
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget v0, p0, Lkl/ime/oh/K$TE1;->to1:I

    int-to-long v4, v0

    invoke-virtual {p1, v4, v5}, Lkl/ime/oh/TE$T;->lp(J)V

    goto/16 :goto_1

    :sswitch_1
    if-nez p2, :cond_7

    return v3

    :sswitch_2
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8210
    invoke-static {v0, p1, v2}, Lkl/ime/oh/K;->access$4100(Lkl/ime/oh/K;CI)Z

    goto/16 :goto_1

    :sswitch_3
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8205
    invoke-static {v0}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v0

    if-ne v0, v3, :cond_b

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8206
    invoke-static {v0, p1, v2}, Lkl/ime/oh/K;->access$4100(Lkl/ime/oh/K;CI)Z

    goto/16 :goto_1

    .line 8154
    :sswitch_4
    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v5, 0x0

    iput-object v5, v4, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8155
    invoke-static {v4}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v4

    if-ne v4, v3, :cond_b

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8156
    iget v4, v4, Lkl/ime/oh/K;->del:I

    if-eq v4, v3, :cond_6

    const/4 v2, 0x2

    if-eq v4, v2, :cond_4

    const/4 v6, 0x3

    if-eq v4, v6, :cond_2

    iget-object v2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8185
    invoke-static {v2}, Lkl/ime/oh/K;->access$4400(Lkl/ime/oh/K;)V

    .line 8186
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v2, p1}, Lkl/ime/oh/W;->ac(I)V

    .line 8187
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iput-object v5, p1, Lkl/ime/oh/I;->prw:Ljava/lang/CharSequence;

    .line 8190
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {p1}, Lkl/ime/oh/TE$T;->dr()V

    .line 8194
    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    if-le p1, v0, :cond_1

    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    add-int/lit8 p1, p1, -0xf

    iput p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    .line 8195
    :cond_1
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget v0, p0, Lkl/ime/oh/K$TE1;->to1:I

    int-to-long v4, v0

    invoke-virtual {p1, v4, v5}, Lkl/ime/oh/TE$T;->lp(J)V

    goto/16 :goto_1

    :cond_2
    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8175
    iput-boolean v3, v4, Lkl/ime/oh/K;->sel:Z

    .line 8176
    sget-object v4, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v5, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-boolean v5, v5, Lkl/ime/oh/K;->sel:Z

    const/16 v6, 0x15

    invoke-virtual {v4, v5, v6}, Lkl/ime/oh/I;->ssdu(ZI)V

    .line 8177
    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v4, p1}, Lkl/ime/oh/W;->ac(I)V

    .line 8178
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {p1}, Lkl/ime/oh/TE$T;->dr()V

    .line 8181
    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    if-le p1, v0, :cond_3

    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    add-int/lit8 p1, p1, -0xf

    iput p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    .line 8182
    :cond_3
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget v0, p0, Lkl/ime/oh/K$TE1;->to1:I

    shr-int/2addr v0, v2

    int-to-long v4, v0

    invoke-virtual {p1, v4, v5}, Lkl/ime/oh/TE$T;->lp(J)V

    goto/16 :goto_1

    .line 8165
    :cond_4
    sget-object v2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v2}, Lkl/ime/oh/I;->dw()V

    .line 8166
    sget-object v2, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v2, p1}, Lkl/ime/oh/W;->ac(I)V

    .line 8167
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {p1}, Lkl/ime/oh/TE$T;->dr()V

    .line 8171
    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    if-le p1, v0, :cond_5

    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    add-int/lit8 p1, p1, -0xf

    iput p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    .line 8172
    :cond_5
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget v0, p0, Lkl/ime/oh/K$TE1;->to1:I

    shl-int/2addr v0, v3

    int-to-long v4, v0

    invoke-virtual {p1, v4, v5}, Lkl/ime/oh/TE$T;->lp(J)V

    goto :goto_1

    :cond_6
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8159
    invoke-static {v0, p1, v2}, Lkl/ime/oh/K;->access$4100(Lkl/ime/oh/K;CI)Z

    .line 8160
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    const-wide/16 v4, 0x0

    invoke-virtual {p1, v4, v5}, Lkl/ime/oh/TE$T;->lp(J)V

    goto :goto_1

    :cond_7
    :sswitch_5
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8240
    invoke-static {v0}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v0

    if-ne v0, v3, :cond_b

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8244
    iget-boolean v0, v0, Lkl/ime/oh/K;->lpl:Z

    if-nez v0, :cond_9

    const v0, 0xf81e

    if-ne v0, p1, :cond_8

    goto :goto_0

    :cond_8
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8261
    invoke-static {v0, p1, v2}, Lkl/ime/oh/K;->access$4100(Lkl/ime/oh/K;CI)Z

    goto :goto_1

    :cond_9
    :goto_0
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8246
    invoke-static {v0, p1, v2}, Lkl/ime/oh/K;->access$4100(Lkl/ime/oh/K;CI)Z

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8248
    iget-byte p1, p1, Lkl/ime/oh/K;->st:B

    const/16 v0, 0xc

    if-ge p1, v0, :cond_b

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8249
    iget-byte p1, p1, Lkl/ime/oh/K;->st:B

    if-nez p1, :cond_a

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iput-byte v3, p1, Lkl/ime/oh/K;->st:B

    :cond_a
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8250
    iput-boolean v3, p1, Lkl/ime/oh/K;->lck:Z

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8252
    iput-boolean v1, p1, Lkl/ime/oh/K;->au:Z

    .line 8254
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->cc()V

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8256
    invoke-static {p1, v1}, Lkl/ime/oh/K;->access$602(Lkl/ime/oh/K;I)I

    :cond_b
    :goto_1
    if-nez p2, :cond_d

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8278
    invoke-static {p1}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result p1

    if-ne p1, v3, :cond_d

    .line 8279
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-object p2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-boolean p2, p2, Lkl/ime/oh/K;->lp:Z

    if-eqz p2, :cond_c

    sget-object p2, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {p2}, Lkl/ime/oh/L;->t9()Z

    move-result p2

    if-nez p2, :cond_c

    goto :goto_2

    :cond_c
    const/4 v3, 0x0

    :goto_2
    iput-boolean v3, p1, Lkl/ime/oh/TE$T;->lp:Z

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8280
    invoke-static {p1}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    :cond_d
    return v1

    .line 8272
    :cond_e
    :goto_3
    iput-boolean v1, p1, Lkl/ime/oh/TE$T;->lp:Z

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8273
    invoke-static {p1}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    :cond_f
    return v3

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_5
        0x2 -> :sswitch_4
        0x3 -> :sswitch_3
        0x5 -> :sswitch_2
        0x7 -> :sswitch_5
        0x20 -> :sswitch_1
        0x2190 -> :sswitch_0
        0x2191 -> :sswitch_0
        0x2192 -> :sswitch_0
        0x2193 -> :sswitch_0
        0xf812 -> :sswitch_0
        0xf813 -> :sswitch_0
        0xf819 -> :sswitch_0
        0xf81e -> :sswitch_5
        0xf81f -> :sswitch_5
        0xf820 -> :sswitch_0
        0xf822 -> :sswitch_5
        0xf825 -> :sswitch_4
        0xf82b -> :sswitch_2
        0xf82f -> :sswitch_3
        0xf831 -> :sswitch_0
        0xf832 -> :sswitch_0
        0xf833 -> :sswitch_0
        0xf834 -> :sswitch_0
        0xf849 -> :sswitch_0
        0xf84a -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public ad()V
    .locals 8

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7290
    iget-byte v1, v0, Lkl/ime/oh/K;->st:B

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$2602(Lkl/ime/oh/K;B)B

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v1, 0x0

    .line 7293
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$2702(Lkl/ime/oh/K;Z)Z

    .line 7296
    invoke-super {p0}, Lkl/ime/oh/TE;->ad()V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7298
    iget-object v0, v0, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    invoke-virtual {v0}, Lkl/ime/oh/K$ST;->rs()V

    .line 7299
    iget-byte v0, p0, Lkl/ime/oh/K$TE1;->d:B

    const/4 v2, 0x2

    if-le v0, v2, :cond_0

    .line 7300
    iput-byte v2, p0, Lkl/ime/oh/K$TE1;->d:B

    .line 7302
    :cond_0
    iget-byte v0, p0, Lkl/ime/oh/K$TE1;->d:B

    const/4 v3, 0x1

    if-le v0, v3, :cond_1

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7307
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$602(Lkl/ime/oh/K;I)I

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7308
    iget v2, p0, Lkl/ime/oh/K$TE1;->x:I

    iget v3, p0, Lkl/ime/oh/K$TE1;->y:I

    invoke-static {v0, v2, v3}, Lkl/ime/oh/K;->access$2800(Lkl/ime/oh/K;II)V

    .line 7309
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {v0, v1}, Lkl/ime/oh/TE$T;->c(I)V

    return-void

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7315
    invoke-static {v0}, Lkl/ime/oh/K;->access$2900(Lkl/ime/oh/K;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v4, 0x0

    .line 7316
    invoke-static {v0, v4}, Lkl/ime/oh/K;->access$302(Lkl/ime/oh/K;[C)[C

    move-result-object v4

    invoke-static {v0, v4}, Lkl/ime/oh/K;->access$802(Lkl/ime/oh/K;[C)[C

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7317
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$902(Lkl/ime/oh/K;C)C

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7322
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$3002(Lkl/ime/oh/K;I)I

    .line 7323
    iget v0, p0, Lkl/ime/oh/K$TE1;->x:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->x1:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->x2:I

    .line 7324
    iget v0, p0, Lkl/ime/oh/K$TE1;->y:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->y1:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->y2:I

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7326
    iget v4, p0, Lkl/ime/oh/K$TE1;->x:I

    iget v5, p0, Lkl/ime/oh/K$TE1;->y:I

    invoke-static {v0, v2, v4, v5}, Lkl/ime/oh/K;->access$3100(Lkl/ime/oh/K;III)Z

    .line 7328
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7329
    invoke-static {v0}, Lkl/ime/oh/K;->access$3200(Lkl/ime/oh/K;)I

    move-result v0

    iget-object v2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v2}, Lkl/ime/oh/K;->access$3300(Lkl/ime/oh/K;)I

    move-result v2

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$3400(Lkl/ime/oh/K;)I

    move-result v0

    iget-object v2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v2}, Lkl/ime/oh/K;->access$3500(Lkl/ime/oh/K;)I

    move-result v2

    if-eq v0, v2, :cond_4

    :cond_3
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7330
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$3602(Lkl/ime/oh/K;C)C

    :cond_4
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7332
    invoke-static {v0}, Lkl/ime/oh/K;->access$3700(Lkl/ime/oh/K;)J

    move-result-wide v0

    sub-long v0, v4, v0

    const-wide/16 v6, 0x12c

    cmp-long v2, v0, v6

    if-gez v2, :cond_5

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$3200(Lkl/ime/oh/K;)I

    move-result v0

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$3300(Lkl/ime/oh/K;)I

    move-result v1

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$3400(Lkl/ime/oh/K;)I

    move-result v0

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$3500(Lkl/ime/oh/K;)I

    move-result v1

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7334
    iget-object v0, v0, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    invoke-virtual {v0}, Lkl/ime/oh/K$MT;->mt()V

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7337
    iget-object v0, v0, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    invoke-virtual {v0}, Lkl/ime/oh/K$MT;->nmt()V

    :goto_0
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7351
    invoke-static {v0}, Lkl/ime/oh/K;->access$3500(Lkl/ime/oh/K;)I

    move-result v1

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$3402(Lkl/ime/oh/K;I)I

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7352
    invoke-static {v0}, Lkl/ime/oh/K;->access$3300(Lkl/ime/oh/K;)I

    move-result v1

    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$3202(Lkl/ime/oh/K;I)I

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7354
    invoke-static {v0, v4, v5}, Lkl/ime/oh/K;->access$3702(Lkl/ime/oh/K;J)J

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7357
    invoke-static {v0, v3}, Lkl/ime/oh/K;->access$676(Lkl/ime/oh/K;I)I

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7358
    iget v1, p0, Lkl/ime/oh/K$TE1;->x:I

    iget v2, p0, Lkl/ime/oh/K$TE1;->y:I

    invoke-static {v0, v1, v2}, Lkl/ime/oh/K;->access$3800(Lkl/ime/oh/K;II)V

    return-void
.end method

.method public am()V
    .locals 3

    .line 7362
    iget-byte v0, p0, Lkl/ime/oh/K$TE1;->d:B

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 7363
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lkl/ime/oh/TE$T;->c(I)V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7364
    iget-boolean v0, v0, Lkl/ime/oh/K;->sc2:Z

    if-eqz v0, :cond_1

    .line 7366
    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->me:Landroid/view/MotionEvent;

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lkl/ime/oh/K$TE1;->x:I

    .line 7367
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->me:Landroid/view/MotionEvent;

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lkl/ime/oh/K$TE1;->y:I

    .line 7368
    iget v0, p0, Lkl/ime/oh/K$TE1;->x:I

    iget v1, p0, Lkl/ime/oh/K$TE1;->y:I

    invoke-virtual {p0, v0, v1}, Lkl/ime/oh/K$TE1;->fe(II)I

    move-result v0

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$3900(Lkl/ime/oh/K;)I

    move-result v1

    const/4 v2, 0x2

    shl-int/2addr v1, v2

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7377
    invoke-static {v0, v2}, Lkl/ime/oh/K;->access$676(Lkl/ime/oh/K;I)I

    .line 7378
    iget v0, p0, Lkl/ime/oh/K$TE1;->x:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->x1:I

    .line 7379
    iget v0, p0, Lkl/ime/oh/K$TE1;->y:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->y1:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 7395
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/K$TE1;->am1()V

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method public am1()V
    .locals 6

    .line 7403
    iget-byte v0, p0, Lkl/ime/oh/K$TE1;->d:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_19

    .line 7405
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v0, v0, Lkl/ime/oh/TE$T;->lp:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$800(Lkl/ime/oh/K;)[C

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7406
    invoke-static {v0}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    return-void

    :cond_0
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7410
    invoke-static {v0}, Lkl/ime/oh/K;->access$3000(Lkl/ime/oh/K;)I

    move-result v0

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7411
    invoke-static {v0}, Lkl/ime/oh/K;->access$3008(Lkl/ime/oh/K;)I

    return-void

    :cond_1
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7415
    iget-object v0, v0, Lkl/ime/oh/K;->scm:Lkl/ime/oh/K$SCM;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7419
    iget-object v0, v0, Lkl/ime/oh/K;->scm:Lkl/ime/oh/K$SCM;

    iget v1, p0, Lkl/ime/oh/K$TE1;->x:I

    iget v2, p0, Lkl/ime/oh/K$TE1;->x2:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lkl/ime/oh/K$SCM;->mv(I)V

    goto/16 :goto_8

    :cond_2
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7420
    invoke-static {v0}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v0

    and-int/lit8 v0, v0, 0x6

    const/4 v2, 0x0

    if-eqz v0, :cond_7

    .line 7422
    iget v0, p0, Lkl/ime/oh/K$TE1;->x:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->x2:I

    .line 7423
    iget v0, p0, Lkl/ime/oh/K$TE1;->y:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->y2:I

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7431
    invoke-static {v0}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    .line 7434
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v0, v0, Lkl/ime/oh/TE$T;->dr:Z

    if-nez v0, :cond_19

    iget-byte v0, p0, Lkl/ime/oh/K$TE1;->d:B

    if-ne v0, v1, :cond_19

    .line 7435
    iget v0, p0, Lkl/ime/oh/K$TE1;->x3:I

    iget v3, p0, Lkl/ime/oh/K$TE1;->y3:I

    invoke-virtual {p0, v0, v3}, Lkl/ime/oh/K$TE1;->fe(II)I

    move-result v0

    .line 7437
    iget-object v3, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget v4, p0, Lkl/ime/oh/K$TE1;->to1:I

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Lkl/ime/oh/TE$T;->lp(J)V

    iget-object v3, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7439
    invoke-static {v3}, Lkl/ime/oh/K;->access$3900(Lkl/ime/oh/K;)I

    move-result v3

    shr-int/lit8 v3, v3, 0x6

    if-le v0, v3, :cond_19

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$2700(Lkl/ime/oh/K;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v0}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object v0

    if-nez v0, :cond_19

    .line 7443
    iget v0, p0, Lkl/ime/oh/K$TE1;->y:I

    if-gez v0, :cond_3

    .line 7445
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->up()V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7448
    iget v3, p0, Lkl/ime/oh/K$TE1;->x3:I

    iget v4, p0, Lkl/ime/oh/K$TE1;->y3:I

    invoke-static {v0, v2, v3, v4}, Lkl/ime/oh/K;->access$3100(Lkl/ime/oh/K;III)Z

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7449
    iget-object v0, v0, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    invoke-virtual {v0}, Lkl/ime/oh/K$ST;->a()V

    .line 7450
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->nr()Z

    move-result v0

    iget-object v2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7452
    iget-object v2, v2, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    invoke-virtual {v2}, Lkl/ime/oh/K$ST;->tn()Z

    move-result v2

    if-eqz v2, :cond_6

    if-eqz v0, :cond_4

    .line 7455
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v1}, Lkl/ime/oh/W;->tn(I)V

    goto :goto_0

    .line 7458
    :cond_4
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->lcs()Z

    move-result v0

    if-nez v0, :cond_5

    .line 7459
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->n()V

    .line 7461
    :cond_5
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0, v1}, Lkl/ime/oh/W;->tn(I)V

    .line 7468
    :cond_6
    :goto_0
    iget v0, p0, Lkl/ime/oh/K$TE1;->x:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->x3:I

    .line 7469
    iget v0, p0, Lkl/ime/oh/K$TE1;->y:I

    iput v0, p0, Lkl/ime/oh/K$TE1;->y3:I

    goto/16 :goto_8

    .line 7475
    :cond_7
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->lcb()C

    move-result v0

    .line 7489
    iget-object v3, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v3, v3, Lkl/ime/oh/TE$T;->dr:Z

    if-nez v3, :cond_19

    iget v3, p0, Lkl/ime/oh/K$TE1;->x:I

    iget v4, p0, Lkl/ime/oh/K$TE1;->y:I

    .line 7491
    invoke-virtual {p0, v3, v4}, Lkl/ime/oh/K$TE1;->fe(II)I

    move-result v3

    iget-byte v4, p0, Lkl/ime/oh/K$TE1;->d:B

    if-le v4, v1, :cond_8

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v4}, Lkl/ime/oh/K;->access$3900(Lkl/ime/oh/K;)I

    move-result v4

    :goto_1
    shl-int/lit8 v4, v4, 0x3

    goto :goto_4

    .line 7492
    :cond_8
    sget-object v4, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    .line 7491
    invoke-virtual {v4}, Lkl/ime/oh/L;->t9()Z

    move-result v4

    if-nez v4, :cond_c

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7492
    invoke-static {v4}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object v4

    if-eqz v4, :cond_9

    goto :goto_3

    .line 7493
    :cond_9
    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 7492
    invoke-virtual {v4}, Lkl/ime/oh/W;->size()I

    move-result v4

    if-le v4, v1, :cond_b

    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 7493
    invoke-virtual {v4}, Lkl/ime/oh/W;->ns()Z

    move-result v4

    if-eqz v4, :cond_b

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-boolean v4, v4, Lkl/ime/oh/K;->sm:Z

    if-nez v4, :cond_a

    goto :goto_2

    :cond_a
    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7494
    invoke-static {v4}, Lkl/ime/oh/K;->access$3900(Lkl/ime/oh/K;)I

    move-result v4

    goto :goto_1

    :cond_b
    :goto_2
    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7493
    invoke-static {v4}, Lkl/ime/oh/K;->access$3900(Lkl/ime/oh/K;)I

    move-result v4

    sget-object v5, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget v5, v5, Lkl/ime/oh/I;->th:I

    mul-int v4, v4, v5

    div-int/lit8 v4, v4, 0x64

    goto :goto_4

    :cond_c
    :goto_3
    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7492
    invoke-static {v4}, Lkl/ime/oh/K;->access$4000(Lkl/ime/oh/K;)I

    move-result v4

    :goto_4
    if-le v3, v4, :cond_19

    .line 7497
    iget-byte v4, p0, Lkl/ime/oh/K$TE1;->d:B

    const/4 v5, 0x2

    if-le v4, v1, :cond_d

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7500
    invoke-static {v0, v5}, Lkl/ime/oh/K;->access$676(Lkl/ime/oh/K;I)I

    .line 7501
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {v0, v2}, Lkl/ime/oh/TE$T;->c(I)V

    goto/16 :goto_8

    .line 7503
    :cond_d
    sget-object v4, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {v4}, Lkl/ime/oh/C;->bu()Z

    move-result v4

    if-nez v4, :cond_19

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v4, v0, v3}, Lkl/ime/oh/K;->access$4100(Lkl/ime/oh/K;CI)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 7505
    iget v3, p0, Lkl/ime/oh/K$TE1;->x:I

    iput v3, p0, Lkl/ime/oh/K$TE1;->x3:I

    .line 7506
    iget v3, p0, Lkl/ime/oh/K$TE1;->y:I

    iput v3, p0, Lkl/ime/oh/K$TE1;->y3:I

    iget-object v3, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7513
    iget-object v3, v3, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    sget-object v4, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    .line 7515
    invoke-virtual {v4}, Lkl/ime/oh/L;->t9()Z

    move-result v4

    if-nez v4, :cond_11

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7518
    invoke-static {v4}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v4

    and-int/2addr v4, v5

    if-eqz v4, :cond_11

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7519
    invoke-static {v4}, Lkl/ime/oh/K;->access$800(Lkl/ime/oh/K;)[C

    move-result-object v4

    if-eqz v4, :cond_e

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v4, v4, Lkl/ime/oh/TE$T;->lp:Z

    if-nez v4, :cond_11

    :cond_e
    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-byte v4, v4, Lkl/ime/oh/K;->st:B

    if-gt v4, v1, :cond_11

    if-eq v0, v1, :cond_f

    const v4, 0xf81e

    if-ne v0, v4, :cond_10

    :cond_f
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-boolean v0, v0, Lkl/ime/oh/K;->sa:Z

    if-nez v0, :cond_11

    :cond_10
    const/4 v0, 0x1

    goto :goto_5

    :cond_11
    const/4 v0, 0x0

    :goto_5
    iput-boolean v0, v3, Lkl/ime/oh/K$ST;->t:Z

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7529
    invoke-static {v0, v2}, Lkl/ime/oh/K;->access$4202(Lkl/ime/oh/K;Z)Z

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7530
    iget-object v0, v0, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    iget-boolean v0, v0, Lkl/ime/oh/K$ST;->t:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7531
    iget-boolean v0, v0, Lkl/ime/oh/K;->sm:Z

    if-nez v0, :cond_13

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7532
    iget-boolean v0, v0, Lkl/ime/oh/K;->csr:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7533
    iget-object v0, v0, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    const/4 v1, 0x0

    invoke-virtual {v0, v2, v1}, Lkl/ime/oh/K$TE1;->dr(I[C)I

    move-result v0

    if-eqz v0, :cond_12

    if-ne v0, v5, :cond_19

    :cond_12
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7536
    invoke-static {v0}, Lkl/ime/oh/K;->access$4300(Lkl/ime/oh/K;)V

    goto/16 :goto_8

    :cond_13
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7540
    iput-boolean v2, v0, Lkl/ime/oh/K;->au:Z

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7542
    sget-object v3, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v3}, Lkl/ime/oh/W;->ns()Z

    move-result v3

    if-eqz v3, :cond_15

    sget-object v3, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v3}, Lkl/ime/oh/W;->size()I

    move-result v3

    if-ge v3, v5, :cond_14

    goto :goto_6

    :cond_14
    const/4 v3, 0x0

    goto :goto_7

    :cond_15
    :goto_6
    const/4 v3, 0x1

    :goto_7
    invoke-static {v0, v3}, Lkl/ime/oh/K;->access$2702(Lkl/ime/oh/K;Z)Z

    .line 7544
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->isbs:Z

    if-eqz v0, :cond_16

    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->size()I

    move-result v0

    if-ne v0, v1, :cond_16

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-char v0, v0, Lkl/ime/oh/I;->pc:C

    const/16 v3, 0x20

    if-ne v0, v3, :cond_17

    :cond_16
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    .line 7545
    invoke-virtual {v0}, Lkl/ime/oh/W;->size()I

    move-result v0

    if-ne v0, v1, :cond_18

    sget-object v0, Lkl/ime/oh/M;->sg:Lkl/ime/oh/Suggest;

    if-eqz v0, :cond_18

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-boolean v0, v0, Lkl/ime/oh/I;->isas:Z

    if-nez v0, :cond_17

    sget-object v0, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    .line 7554
    invoke-virtual {v0}, Lkl/ime/oh/LC;->nsp()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 7555
    :cond_17
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->fctest()V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7556
    invoke-static {v0, v1}, Lkl/ime/oh/K;->access$4202(Lkl/ime/oh/K;Z)Z

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7562
    iget v1, p0, Lkl/ime/oh/K$TE1;->x1:I

    iget v3, p0, Lkl/ime/oh/K$TE1;->y1:I

    invoke-static {v0, v2, v1, v3}, Lkl/ime/oh/K;->access$3100(Lkl/ime/oh/K;III)Z

    :cond_18
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7568
    invoke-virtual {v0}, Lkl/ime/oh/K;->st()V

    .line 7570
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->n()V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7571
    iget v1, p0, Lkl/ime/oh/K$TE1;->x:I

    iget v3, p0, Lkl/ime/oh/K$TE1;->y:I

    invoke-static {v0, v2, v1, v3}, Lkl/ime/oh/K;->access$3100(Lkl/ime/oh/K;III)Z

    .line 7573
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->nr()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7574
    iget-object v0, v0, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    invoke-virtual {v0}, Lkl/ime/oh/K$ST;->a()V

    :cond_19
    :goto_8
    return-void
.end method

.method public au()V
    .locals 4

    .line 7592
    invoke-super {p0}, Lkl/ime/oh/TE;->au()V

    .line 7593
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->lcb()C

    move-result v0

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7598
    iget-object v1, v1, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    iget-object v2, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v2}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object v2

    invoke-virtual {v1, v2}, Lkl/ime/oh/K$MT;->tr([C)V

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7600
    iget-object v1, v1, Lkl/ime/oh/K;->scm:Lkl/ime/oh/K$SCM;

    if-eqz v1, :cond_0

    .line 7601
    invoke-direct {p0}, Lkl/ime/oh/K$TE1;->auscm()V

    return-void

    .line 7605
    :cond_0
    iget-object v1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v1, v1, Lkl/ime/oh/TE$T;->dr:Z

    if-eqz v1, :cond_1

    .line 7606
    invoke-direct {p0, v0}, Lkl/ime/oh/K$TE1;->audr(C)V

    return-void

    .line 7609
    :cond_1
    iget-byte v1, p0, Lkl/ime/oh/K$TE1;->d:B

    if-lez v1, :cond_2

    .line 7610
    invoke-direct {p0}, Lkl/ime/oh/K$TE1;->aud0()V

    return-void

    :cond_2
    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7613
    invoke-static {v1}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v1

    and-int/lit8 v1, v1, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 7614
    invoke-direct {p0, v0}, Lkl/ime/oh/K$TE1;->audr2(C)C

    move-result v0

    goto/16 :goto_0

    .line 7617
    :cond_3
    iget-object v1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v1, v1, Lkl/ime/oh/TE$T;->lp:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v1}, Lkl/ime/oh/K;->access$800(Lkl/ime/oh/K;)[C

    move-result-object v1

    if-eqz v1, :cond_4

    .line 7618
    invoke-direct {p0}, Lkl/ime/oh/K$TE1;->auxk()V

    return-void

    :cond_4
    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7620
    invoke-static {v1}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v1

    const/4 v3, 0x2

    and-int/2addr v1, v3

    if-eqz v1, :cond_8

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7622
    iget-object v1, v1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v1, v1, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v1, v1, Lkl/ime/oh/TE$T;->lp:Z

    if-nez v1, :cond_5

    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->size()I

    move-result v1

    if-gt v1, v3, :cond_6

    :cond_5
    iget v1, p0, Lkl/ime/oh/K$TE1;->x1:I

    iget v3, p0, Lkl/ime/oh/K$TE1;->y1:I

    invoke-virtual {p0, v1, v3}, Lkl/ime/oh/K$TE1;->fe(II)I

    move-result v1

    const/4 v3, -0x1

    if-le v1, v3, :cond_7

    .line 7623
    :cond_6
    invoke-direct {p0}, Lkl/ime/oh/K$TE1;->aumv()V

    return-void

    .line 7626
    :cond_7
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->cs()V

    .line 7627
    sget-object v1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v1}, Lkl/ime/oh/W;->cs()V

    goto :goto_0

    :cond_8
    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7630
    iget-object v1, v1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget-object v1, v1, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget-boolean v1, v1, Lkl/ime/oh/TE$T;->lp:Z

    const/4 v3, 0x1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-byte v1, v1, Lkl/ime/oh/K;->st:B

    if-gt v1, v3, :cond_9

    .line 7632
    invoke-direct {p0}, Lkl/ime/oh/K$TE1;->aulp()V

    :cond_9
    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7634
    invoke-static {v1}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v1

    and-int/2addr v1, v3

    if-eqz v1, :cond_b

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7653
    iget-object v1, v1, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    if-eqz v1, :cond_a

    const/16 v1, 0x20

    if-ne v0, v1, :cond_a

    .line 7654
    invoke-static {}, Lkl/ime/oh/M;->np()V

    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7655
    iput-object v2, v1, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    goto :goto_0

    :cond_a
    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7659
    invoke-static {v1}, Lkl/ime/oh/K;->access$4400(Lkl/ime/oh/K;)V

    goto :goto_0

    .line 7665
    :cond_b
    sget-object v1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-boolean v1, v1, Lkl/ime/oh/C;->moved:Z

    if-eqz v1, :cond_c

    .line 7666
    invoke-direct {p0}, Lkl/ime/oh/K$TE1;->ausb()V

    return-void

    :cond_c
    :goto_0
    iget-object v1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7677
    iput-object v2, v1, Lkl/ime/oh/K;->hl:Ljava/lang/String;

    .line 7680
    invoke-direct {p0, v0}, Lkl/ime/oh/K$TE1;->aushf(C)V

    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7684
    invoke-static {v0}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    return-void
.end method

.method hm(Landroid/os/Message;)V
    .locals 8

    .line 7953
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-boolean v0, v0, Lkl/ime/oh/V;->v:Z

    if-eqz v0, :cond_13

    .line 7954
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x2

    if-eqz p1, :cond_1

    if-eq p1, v0, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8093
    iget-object p1, p1, Lkl/ime/oh/K;->mt:Lkl/ime/oh/K$MT;

    invoke-virtual {p1}, Lkl/ime/oh/K$MT;->to()V

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8102
    invoke-static {p1}, Lkl/ime/oh/K;->access$100(Lkl/ime/oh/K;)V

    goto/16 :goto_5

    .line 7957
    :cond_1
    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    sget v1, Lkl/ime/oh/K$TE1;->rt:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v1, :cond_3

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {p1}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result p1

    if-ne p1, v3, :cond_3

    .line 7959
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget p1, p1, Lkl/ime/oh/S;->snd:F

    const/4 v1, 0x0

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 7960
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget v1, v1, Lkl/ime/oh/S;->snd:F

    invoke-virtual {p1, v2, v1}, Lkl/ime/oh/I;->sef(IF)V

    .line 7962
    :cond_2
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {p1}, Lkl/ime/oh/S;->vb()V

    :cond_3
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7964
    invoke-static {p1}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_9

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-byte p1, p1, Lkl/ime/oh/K;->st:B

    const/16 v1, 0xc

    if-ge p1, v1, :cond_9

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7966
    iget-boolean p1, p1, Lkl/ime/oh/K;->sc3:Z

    const/16 v1, 0xa

    const/16 v4, 0x50

    if-eqz p1, :cond_5

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {p1}, Lkl/ime/oh/K;->access$4600(Lkl/ime/oh/K;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7968
    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$5300(Lkl/ime/oh/K;I)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 7969
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    .line 7971
    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    iget v0, p0, Lkl/ime/oh/K$TE1;->to1:I

    if-le v0, v4, :cond_4

    const/16 v3, 0xa

    :cond_4
    sub-int/2addr p1, v3

    iput p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    .line 7972
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget v0, p0, Lkl/ime/oh/K$TE1;->to1:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Lkl/ime/oh/TE$T;->lp(J)V

    .line 7973
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {p1}, Lkl/ime/oh/TE$T;->dr()V

    goto/16 :goto_5

    :cond_5
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7976
    iget-object v5, p1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v5, v5, Lkl/ime/oh/K$TE1;->x2:I

    iget-object v6, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-object v6, v6, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget v6, v6, Lkl/ime/oh/K$TE1;->y2:I

    invoke-static {p1, v0, v5, v6}, Lkl/ime/oh/K;->access$3100(Lkl/ime/oh/K;III)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {p1}, Lkl/ime/oh/K;->access$4700(Lkl/ime/oh/K;)I

    move-result p1

    iget v0, p0, Lkl/ime/oh/K$TE1;->i:I

    if-ne p1, v0, :cond_8

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {p1}, Lkl/ime/oh/K;->access$4800(Lkl/ime/oh/K;)I

    move-result p1

    iget v0, p0, Lkl/ime/oh/K$TE1;->j:I

    if-ne p1, v0, :cond_8

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7977
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v5, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-byte v5, v5, Lkl/ime/oh/K;->st:B

    iget-object v6, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v6}, Lkl/ime/oh/K;->access$4700(Lkl/ime/oh/K;)I

    move-result v6

    iget-object v7, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v7}, Lkl/ime/oh/K;->access$4800(Lkl/ime/oh/K;)I

    move-result v7

    invoke-virtual {v0, v5, v6, v7}, Lkl/ime/oh/L;->g(III)C

    move-result v0

    invoke-virtual {p1, v3, v0, v2}, Lkl/ime/oh/K;->ed(ZCI)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 7979
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iput-boolean v3, p1, Lkl/ime/oh/TE$T;->dr:Z

    .line 7982
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->fg()V

    .line 7983
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->rs()V

    .line 7984
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->fc()V

    goto :goto_0

    .line 7988
    :cond_6
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iput-boolean v2, p1, Lkl/ime/oh/TE$T;->dr:Z

    .line 7991
    :goto_0
    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    iget v0, p0, Lkl/ime/oh/K$TE1;->to1:I

    if-le v0, v4, :cond_7

    const/16 v3, 0xa

    :cond_7
    sub-int/2addr p1, v3

    iput p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    .line 7992
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    iget v0, p0, Lkl/ime/oh/K$TE1;->to1:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Lkl/ime/oh/TE$T;->lp(J)V

    goto/16 :goto_5

    :cond_8
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7995
    invoke-static {p1}, Lkl/ime/oh/K;->access$4700(Lkl/ime/oh/K;)I

    move-result p1

    iput p1, p0, Lkl/ime/oh/K$TE1;->i:I

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 7996
    invoke-static {p1}, Lkl/ime/oh/K;->access$4800(Lkl/ime/oh/K;)I

    move-result p1

    iput p1, p0, Lkl/ime/oh/K$TE1;->j:I

    .line 7997
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    sget v0, Lkl/ime/oh/K$TE1;->to:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Lkl/ime/oh/TE$T;->lp(J)V

    goto/16 :goto_5

    .line 8001
    :cond_9
    sget-object p1, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {p1}, Lkl/ime/oh/W;->lcb()C

    move-result p1

    shr-int/lit8 v1, p1, 0x8

    const/16 v4, 0xe4

    if-eq v1, v4, :cond_a

    const/16 v4, 0xe7

    if-eq v1, v4, :cond_a

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :cond_a
    :pswitch_0
    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8031
    invoke-static {v4}, Lkl/ime/oh/K;->access$600(Lkl/ime/oh/K;)I

    move-result v4

    if-ne v4, v3, :cond_c

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8035
    iget-boolean v4, v4, Lkl/ime/oh/K;->lpl:Z

    const v5, 0x77777777

    if-eqz v4, :cond_b

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8036
    iput-boolean v3, v4, Lkl/ime/oh/K;->lck:Z

    .line 8037
    sget-object v4, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v4}, Lkl/ime/oh/W;->cc()V

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8039
    invoke-static {v4, p1, v5}, Lkl/ime/oh/K;->access$4100(Lkl/ime/oh/K;CI)Z

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8040
    invoke-static {v4, v2}, Lkl/ime/oh/K;->access$602(Lkl/ime/oh/K;I)I

    goto :goto_1

    :cond_b
    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8043
    invoke-static {v4, p1, v5}, Lkl/ime/oh/K;->access$4100(Lkl/ime/oh/K;CI)Z

    :cond_c
    :goto_1
    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8052
    invoke-static {v4}, Lkl/ime/oh/K;->access$300(Lkl/ime/oh/K;)[C

    move-result-object v4

    if-eqz v4, :cond_e

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v4}, Lkl/ime/oh/K;->access$800(Lkl/ime/oh/K;)[C

    move-result-object v4

    if-nez v4, :cond_e

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8054
    invoke-static {v4, v0}, Lkl/ime/oh/K;->access$5100(Lkl/ime/oh/K;I)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 8055
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget p1, p1, Lkl/ime/oh/V;->mH:I

    mul-int/lit16 p1, p1, 0x1770

    div-int/lit16 p1, p1, 0x320

    int-to-long v0, p1

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8056
    iget-object p1, p1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget p1, p1, Lkl/ime/oh/K$TE1;->dxy2:I

    int-to-long v3, p1

    cmp-long p1, v3, v0

    if-lez p1, :cond_d

    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    int-to-long v3, p1

    mul-long v3, v3, v0

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-object p1, p1, Lkl/ime/oh/K;->te:Lkl/ime/oh/K$TE1;

    iget p1, p1, Lkl/ime/oh/K$TE1;->dxy2:I

    int-to-long v0, p1

    div-long/2addr v3, v0

    goto :goto_2

    .line 8057
    :cond_d
    iget p1, p0, Lkl/ime/oh/K$TE1;->to1:I

    int-to-long v3, p1

    .line 8060
    :goto_2
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    const-wide/16 v0, 0x4

    mul-long v3, v3, v0

    invoke-virtual {p1, v3, v4}, Lkl/ime/oh/TE$T;->lp(J)V

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8062
    iget-object p1, p1, Lkl/ime/oh/K;->ts:Lkl/ime/oh/K$ST;

    iput-boolean v2, p1, Lkl/ime/oh/K$ST;->t:Z

    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    const/4 v0, 0x4

    .line 8067
    invoke-static {p1, v0}, Lkl/ime/oh/K;->access$676(Lkl/ime/oh/K;I)I

    .line 8068
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->t:Lkl/ime/oh/TE$T;

    invoke-virtual {p1}, Lkl/ime/oh/TE$T;->dr()V

    return-void

    :cond_e
    iget-object v0, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8074
    iget-byte v0, v0, Lkl/ime/oh/K;->st:B

    if-gt v0, v3, :cond_11

    .line 8076
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    iget-boolean v4, v4, Lkl/ime/oh/K;->sw:Z

    if-eqz v4, :cond_f

    const/4 v4, 0x1

    goto :goto_3

    :cond_f
    iget-object v4, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v4}, Lkl/ime/oh/K;->access$2200(Lkl/ime/oh/K;)B

    move-result v4

    :goto_3
    iget-object v5, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8077
    invoke-static {v5}, Lkl/ime/oh/K;->access$3200(Lkl/ime/oh/K;)I

    move-result v5

    iget-object v6, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    invoke-static {v6}, Lkl/ime/oh/K;->access$3400(Lkl/ime/oh/K;)I

    move-result v6

    .line 8076
    invoke-virtual {v0, v4, v5, v6}, Lkl/ime/oh/L;->g(III)C

    move-result v0

    const/16 v4, 0xf8

    if-eq v1, v4, :cond_10

    .line 8078
    invoke-direct {p0, v0, v2}, Lkl/ime/oh/K$TE1;->rk(CZ)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 8080
    :cond_10
    invoke-direct {p0, p1, v3}, Lkl/ime/oh/K$TE1;->rk(CZ)Z

    goto :goto_4

    .line 8082
    :cond_11
    invoke-direct {p0, p1, v3}, Lkl/ime/oh/K$TE1;->rk(CZ)Z

    :cond_12
    :goto_4
    iget-object p1, p0, Lkl/ime/oh/K$TE1;->this$0:Lkl/ime/oh/K;

    .line 8083
    invoke-virtual {p1}, Lkl/ime/oh/K;->sl()V

    :cond_13
    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0xf5
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
