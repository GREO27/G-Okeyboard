.class Lkl/ime/oh/IESet$1;
.super Ljava/lang/Object;
.source "IESet.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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


# direct methods
.method constructor <init>(Lkl/ime/oh/IESet;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/IESet$1;->this$0:Lkl/ime/oh/IESet;

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    iget-object p1, p0, Lkl/ime/oh/IESet$1;->this$0:Lkl/ime/oh/IESet;

    .line 184
    invoke-virtual {p1}, Lkl/ime/oh/IESet;->finish()V

    return-void
.end method
