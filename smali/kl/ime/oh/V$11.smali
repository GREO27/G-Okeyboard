.class Lkl/ime/oh/V$11;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->co()V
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

    iput-object p1, p0, Lkl/ime/oh/V$11;->this$0:Lkl/ime/oh/V;

    .line 1480
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1482
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1484
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-class v0, Lkl/ime/oh/SP;

    invoke-static {p1, v0}, Lkl/ime/oh/K;->l(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object p1

    add-int/lit8 p2, p2, 0x1

    const-string v0, "co"

    .line 1485
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1486
    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    return-void
.end method
