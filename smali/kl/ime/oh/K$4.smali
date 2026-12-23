.class Lkl/ime/oh/K$4;
.super Ljava/lang/Object;
.source "K.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/K;->rs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/K;


# direct methods
.method constructor <init>(Lkl/ime/oh/K;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/K$4;->this$0:Lkl/ime/oh/K;

    .line 4479
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, -0x1

    if-eq p2, p1, :cond_0

    goto :goto_0

    .line 4484
    :cond_0
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p1, p1, Lkl/ime/oh/I;->t:Lkl/ime/oh/I$T;

    invoke-virtual {p1}, Lkl/ime/oh/I$T;->ex()V

    :goto_0
    return-void
.end method
