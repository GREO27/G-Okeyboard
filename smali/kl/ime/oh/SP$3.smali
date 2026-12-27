.class Lkl/ime/oh/SP$3;
.super Ljava/lang/Object;
.source "SP.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/SP;->cb(IZ)V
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

    iput-object p1, p0, Lkl/ime/oh/SP$3;->this$0:Lkl/ime/oh/SP;

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 170
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getId()I

    move-result p1

    .line 171
    sget v0, Lkl/ime/oh/R$id;->ds:I

    if-ne p1, v0, :cond_0

    .line 172
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sput-boolean p2, Lkl/ime/oh/V;->ds:Z

    goto :goto_0

    .line 173
    :cond_0
    sget v0, Lkl/ime/oh/R$id;->fd:I

    if-ne p1, v0, :cond_1

    .line 174
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sput-boolean p2, Lkl/ime/oh/V;->fd:Z

    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/go/ModernKit;->gokApplyFloatableLandscape(Ljava/lang/String;)V


    goto :goto_0

    .line 175
    :cond_1
    sget v0, Lkl/ime/oh/R$id;->wp:I

    if-ne p1, v0, :cond_2

    .line 176
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iput-boolean p2, p1, Lkl/ime/oh/V;->wp:Z

    .line 177
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {p1}, Lkl/ime/oh/V$PV;->swp()V

    goto :goto_0

    .line 178
    :cond_2
    sget v0, Lkl/ime/oh/R$id;->ss1:I

    if-ne p1, v0, :cond_3

    .line 179
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean p2, p1, Lkl/ime/oh/K;->sh:Z

    .line 180
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    goto :goto_0

    .line 181
    :cond_3
    sget v0, Lkl/ime/oh/R$id;->fb:I

    if-ne p1, v0, :cond_4

    .line 182
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sput-boolean p2, Lkl/ime/oh/V;->fb:Z

    .line 183
    sget-object p1, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-object p2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    sget-boolean p2, Lkl/ime/oh/V;->fb:Z

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 184
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    goto :goto_0

    .line 185
    :cond_4
    sget v0, Lkl/ime/oh/R$id;->auc:I

    if-ne p1, v0, :cond_5

    .line 186
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean p2, p1, Lkl/ime/oh/K;->auc:Z

    .line 187
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    goto :goto_0

    .line 188
    :cond_5
    sget v0, Lkl/ime/oh/R$id;->sal:I

    if-ne p1, v0, :cond_6

    .line 189
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput-boolean p2, p1, Lkl/ime/oh/K;->sal1:Z

    .line 190
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    .line 192
    :cond_6
    :goto_0
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->ss()V

    return-void
.end method
