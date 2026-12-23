.class Lkl/ime/oh/V$9;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->thm1()V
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

    iput-object p1, p0, Lkl/ime/oh/V$9;->this$0:Lkl/ime/oh/V;

    .line 1360
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    if-eqz p2, :cond_5

    const/4 p1, 0x1

    const/4 v0, 0x0

    if-eq p2, p1, :cond_4

    const/4 v1, 0x2

    if-eq p2, v1, :cond_3

    const/4 v1, 0x3

    if-eq p2, v1, :cond_2

    const/4 v1, 0x5

    if-eq p2, v1, :cond_1

    const/4 p1, 0x6

    if-eq p2, p1, :cond_0

    goto :goto_0

    .line 1400
    :cond_0
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p1}, Lkl/ime/oh/K;->wp()V

    goto :goto_0

    .line 1395
    :cond_1
    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-class v1, Lkl/ime/oh/IESet;

    invoke-static {p2, v1}, Lkl/ime/oh/K;->l(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object p2

    const-string v1, "thm"

    .line 1396
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1397
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {p1, p2, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0

    .line 1380
    :cond_2
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-class v1, Lkl/ime/oh/SP;

    invoke-static {p2, v1}, Lkl/ime/oh/K;->l(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object p2

    invoke-static {p1, p2, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0

    .line 1375
    :cond_3
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->co()V

    goto :goto_0

    .line 1367
    :cond_4
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const-class p2, Lkl/ime/oh/SP;

    invoke-static {p1, p2}, Lkl/ime/oh/K;->l(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "stl"

    const/4 v1, 0x0

    .line 1368
    invoke-virtual {p1, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1369
    sget-object p2, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {p2, p1, v0}, Lkl/ime/oh/M;->sa(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0

    :cond_5
    const-string p1, "http://hanwriting.blogspot.com/search/label/theme"

    .line 1388
    invoke-static {p1}, Lkl/ime/oh/M;->wp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
