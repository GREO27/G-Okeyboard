.class Lkl/ime/oh/IESet$2;
.super Ljava/lang/Object;
.source "IESet.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/IESet;->hi(Landroid/content/Intent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/IESet;

.field final synthetic val$finalH:Ljava/lang/String;


# direct methods
.method constructor <init>(Lkl/ime/oh/IESet;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/IESet$2;->this$0:Lkl/ime/oh/IESet;

    iput-object p2, p0, Lkl/ime/oh/IESet$2;->val$finalH:Ljava/lang/String;

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    iget-object p1, p0, Lkl/ime/oh/IESet$2;->val$finalH:Ljava/lang/String;

    iget-object p2, p0, Lkl/ime/oh/IESet$2;->this$0:Lkl/ime/oh/IESet;

    .line 207
    invoke-virtual {p2}, Lkl/ime/oh/IESet;->getBaseContext()Landroid/content/Context;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lkl/ime/oh/IESet;->parse(Ljava/lang/String;Landroid/content/Context;Z)Ljava/lang/String;

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/IESet$2;->this$0:Lkl/ime/oh/IESet;

    .line 213
    invoke-virtual {p1}, Lkl/ime/oh/IESet;->finish()V

    .line 214
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz p1, :cond_1

    .line 215
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 p2, 0x0

    iput-object p2, p1, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 217
    :cond_1
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz p1, :cond_2

    .line 218
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->tg()V

    .line 219
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->sk()V

    :cond_2
    return-void
.end method
