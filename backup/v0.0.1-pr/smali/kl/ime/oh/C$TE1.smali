.class public Lkl/ime/oh/C$TE1;
.super Lkl/ime/oh/TE;
.source "C.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/C;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TE1"
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/C;


# direct methods
.method constructor <init>(Lkl/ime/oh/C;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1022
    invoke-direct {p0}, Lkl/ime/oh/TE;-><init>()V

    return-void
.end method


# virtual methods
.method public ad()V
    .locals 2

    .line 1030
    invoke-super {p0}, Lkl/ime/oh/TE;->ad()V

    const/4 v0, 0x1

    .line 1031
    iput-byte v0, p0, Lkl/ime/oh/C$TE1;->d:B

    iget-object v1, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1038
    invoke-static {v1, v0}, Lkl/ime/oh/C;->access$002(Lkl/ime/oh/C;Z)Z

    .line 1039
    iget v0, p0, Lkl/ime/oh/C$TE1;->x:I

    iput v0, p0, Lkl/ime/oh/C$TE1;->x1:I

    iput v0, p0, Lkl/ime/oh/C$TE1;->x2:I

    .line 1040
    iget v0, p0, Lkl/ime/oh/C$TE1;->y:I

    iput v0, p0, Lkl/ime/oh/C$TE1;->y1:I

    iput v0, p0, Lkl/ime/oh/C$TE1;->y2:I

    .line 1050
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    return-void
.end method

.method public am()V
    .locals 3

    .line 1058
    iget-byte v0, p0, Lkl/ime/oh/C$TE1;->d:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1060
    iget v0, p0, Lkl/ime/oh/C$TE1;->x:I

    mul-int/lit8 v0, v0, 0x7

    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v2, v2, Lkl/ime/oh/V;->mW:I

    if-le v0, v2, :cond_0

    iget-object v0, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    iget-boolean v0, v0, Lkl/ime/oh/C;->emj:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    iget-boolean v0, v0, Lkl/ime/oh/C;->moved:Z

    if-nez v0, :cond_0

    iget v0, p0, Lkl/ime/oh/C$TE1;->x:I

    iget v2, p0, Lkl/ime/oh/C$TE1;->y:I

    invoke-virtual {p0, v0, v2}, Lkl/ime/oh/C$TE1;->fe(II)I

    move-result v0

    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v2, v2, Lkl/ime/oh/K;->thc:I

    if-le v0, v2, :cond_0

    iget-object v0, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1061
    iput-boolean v1, v0, Lkl/ime/oh/C;->moved:Z

    iget-object v0, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    const/4 v1, 0x0

    .line 1062
    iput-boolean v1, v0, Lkl/ime/oh/C;->emj:Z

    iput-boolean v1, v0, Lkl/ime/oh/C;->emj1:Z

    .line 1065
    :cond_0
    iget v0, p0, Lkl/ime/oh/C$TE1;->x:I

    iput v0, p0, Lkl/ime/oh/C$TE1;->x1:I

    .line 1066
    iget v0, p0, Lkl/ime/oh/C$TE1;->y:I

    iput v0, p0, Lkl/ime/oh/C$TE1;->y1:I

    .line 1068
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    :cond_1
    return-void
.end method

.method public au()V
    .locals 5

    .line 1080
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->osY()I

    move-result v0

    iget-object v1, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1081
    iget-boolean v1, v1, Lkl/ime/oh/C;->sdi:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    iget v1, p0, Lkl/ime/oh/C$TE1;->y:I

    if-ge v1, v0, :cond_2

    iget v1, p0, Lkl/ime/oh/C$TE1;->x:I

    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget v4, v4, Lkl/ime/oh/V;->mW:I

    iget-object v2, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    iget-boolean v2, v2, Lkl/ime/oh/C;->emj:Z

    if-nez v2, :cond_1

    div-int/lit8 v2, v4, 0xa

    if-ge v1, v2, :cond_0

    const/4 v2, 0x1

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    div-int/lit8 v2, v4, 0xa

    sub-int/2addr v4, v2

    const/4 v2, 0x1

    if-le v1, v4, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    sub-int/2addr v4, v0

    const/4 v2, 0x1

    if-le v1, v4, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1082
    iget-boolean v1, v1, Lkl/ime/oh/C;->emj:Z

    if-nez v1, :cond_3

    if-nez v0, :cond_3

    iget-object v1, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1084
    iput-boolean v3, v1, Lkl/ime/oh/C;->moved:Z

    .line 1086
    sget-object v1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v1}, Lkl/ime/oh/K;->sl()V

    .line 1088
    :cond_3
    iget-byte v1, p0, Lkl/ime/oh/C$TE1;->d:B

    if-eqz v1, :cond_5

    .line 1089
    invoke-super {p0}, Lkl/ime/oh/TE;->au()V

    .line 1090
    iput-byte v3, p0, Lkl/ime/oh/C$TE1;->d:B

    if-eqz v0, :cond_4

    iget-object v0, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1093
    iget-boolean v1, v0, Lkl/ime/oh/C;->moved:Z

    xor-int/2addr v1, v2

    iput-boolean v1, v0, Lkl/ime/oh/C;->moved:Z

    goto :goto_1

    .line 1095
    :cond_4
    sget-object v0, Lkl/ime/oh/M;->w:Lkl/ime/oh/W;

    invoke-virtual {v0}, Lkl/ime/oh/W;->bak2()V

    .line 1096
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    invoke-static {v1}, Lkl/ime/oh/C;->access$100(Lkl/ime/oh/C;)Ljava/lang/CharSequence;

    move-result-object v1

    iget-object v4, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    iget v4, v4, Lkl/ime/oh/C;->ci:I

    invoke-virtual {v0, v1, v4, v2}, Lkl/ime/oh/I;->ps(Ljava/lang/CharSequence;IZ)V

    :cond_5
    :goto_1
    iget-object v0, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1106
    invoke-static {v0, v3}, Lkl/ime/oh/C;->access$002(Lkl/ime/oh/C;Z)Z

    .line 1107
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0}, Lkl/ime/oh/K;->ra()V

    .line 1108
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    const/4 v0, -0x1

    .line 1109
    iput v0, p0, Lkl/ime/oh/C$TE1;->y1:I

    iput v0, p0, Lkl/ime/oh/C$TE1;->x1:I

    return-void
.end method

.method hm(Landroid/os/Message;)V
    .locals 2

    .line 1125
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-boolean v0, v0, Lkl/ime/oh/V;->v:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    iget-boolean v0, v0, Lkl/ime/oh/C;->moved:Z

    if-nez v0, :cond_2

    .line 1126
    iget p1, p1, Landroid/os/Message;->what:I

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1136
    invoke-virtual {p1}, Lkl/ime/oh/C;->pe()Z

    move-result p1

    if-nez p1, :cond_2

    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->ps:Lkl/ime/oh/V$PS;

    iget-boolean p1, p1, Lkl/ime/oh/V$PS;->m:Z

    if-nez p1, :cond_2

    sget-object p1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    invoke-virtual {p1}, Lkl/ime/oh/LC;->udx()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1137
    invoke-static {p1}, Lkl/ime/oh/C;->access$100(Lkl/ime/oh/C;)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1138
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkl/ime/oh/UR;->f8(C)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1141
    :cond_1
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0, p1}, Lkl/ime/oh/I;->lp(Ljava/lang/CharSequence;)B

    move-result p1

    iput-byte p1, p0, Lkl/ime/oh/C$TE1;->d:B

    :cond_2
    :goto_0
    return-void
.end method

.method public mau(I)V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    .line 1116
    iput p1, v0, Lkl/ime/oh/C;->ci:I

    const/4 p1, 0x1

    .line 1117
    iput-byte p1, p0, Lkl/ime/oh/C$TE1;->d:B

    .line 1118
    invoke-virtual {p0}, Lkl/ime/oh/C$TE1;->au()V

    iget-object p1, p0, Lkl/ime/oh/C$TE1;->this$0:Lkl/ime/oh/C;

    const/4 v0, 0x0

    .line 1119
    iput-byte v0, p0, Lkl/ime/oh/C$TE1;->d:B

    iput v0, p1, Lkl/ime/oh/C;->ci:I

    return-void
.end method
