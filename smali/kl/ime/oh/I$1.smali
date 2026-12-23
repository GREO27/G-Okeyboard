.class Lkl/ime/oh/I$1;
.super Landroid/content/BroadcastReceiver;
.source "I.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/I;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/I;


# direct methods
.method constructor <init>(Lkl/ime/oh/I;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/I$1;->this$0:Lkl/ime/oh/I;

    .line 377
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    iget-object p1, p0, Lkl/ime/oh/I$1;->this$0:Lkl/ime/oh/I;

    .line 380
    invoke-static {p1}, Lkl/ime/oh/I;->access$000(Lkl/ime/oh/I;)V

    return-void
.end method
