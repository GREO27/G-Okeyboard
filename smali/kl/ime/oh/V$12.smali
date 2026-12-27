.class Lkl/ime/oh/V$12;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->cb(Landroid/view/View;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/V;


# direct methods
.method constructor <init>(Lkl/ime/oh/V;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/V$12;->this$0:Lkl/ime/oh/V;

    .line 1538
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 1543
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getId()I

    move-result p1

    .line 1544
    sget v0, Lkl/ime/oh/R$id;->ds:I

    if-ne p1, v0, :cond_0

    .line 1545
    sput-boolean p2, Lkl/ime/oh/V;->ds:Z

    goto :goto_0

    .line 1546
    :cond_0
    sget v0, Lkl/ime/oh/R$id;->fd:I

    if-ne p1, v0, :cond_1

    .line 1547
    sput-boolean p2, Lkl/ime/oh/V;->fd:Z

    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/go/ModernKit;->gokApplyFloatableLandscape(Ljava/lang/String;)V


    goto :goto_0

    .line 1548
    :cond_1
    sget v0, Lkl/ime/oh/R$id;->wp:I

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lkl/ime/oh/V$12;->this$0:Lkl/ime/oh/V;

    .line 1549
    iput-boolean p2, p1, Lkl/ime/oh/V;->wp:Z

    iget-object p1, p0, Lkl/ime/oh/V$12;->this$0:Lkl/ime/oh/V;

    .line 1550
    iget-object p1, p1, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {p1}, Lkl/ime/oh/V$PV;->swp()V

    goto :goto_0

    .line 1551
    :cond_2
    sget v0, Lkl/ime/oh/R$id;->ss1:I

    if-ne p1, v0, :cond_3

    .line 1552
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean p2, p1, Lkl/ime/oh/K;->sh:Z

    iget-object p1, p0, Lkl/ime/oh/V$12;->this$0:Lkl/ime/oh/V;

    .line 1553
    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    goto :goto_0

    .line 1554
    :cond_3
    sget v0, Lkl/ime/oh/R$id;->fb:I

    if-ne p1, v0, :cond_4

    .line 1555
    sput-boolean p2, Lkl/ime/oh/V;->fb:Z

    .line 1556
    sget-object p1, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-boolean p2, Lkl/ime/oh/V;->fb:Z

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    iget-object p1, p0, Lkl/ime/oh/V$12;->this$0:Lkl/ime/oh/V;

    .line 1557
    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    goto :goto_0

    .line 1558
    :cond_4
    sget v0, Lkl/ime/oh/R$id;->auc:I

    if-ne p1, v0, :cond_5

    .line 1559
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean p2, p1, Lkl/ime/oh/K;->auc:Z

    iget-object p1, p0, Lkl/ime/oh/V$12;->this$0:Lkl/ime/oh/V;

    .line 1560
    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    goto :goto_0

    .line 1561
    :cond_5
    sget v0, Lkl/ime/oh/R$id;->sal:I

    if-ne p1, v0, :cond_6

    .line 1562
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean p2, p1, Lkl/ime/oh/K;->sal1:Z

    iget-object p1, p0, Lkl/ime/oh/V$12;->this$0:Lkl/ime/oh/V;

    .line 1563
    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    :cond_6
    :goto_0
    return-void
.end method
