.class Lkl/ime/oh/L$4;
.super Ljava/lang/Object;
.source "L.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/L;->d()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/L;

.field final synthetic val$diy2:Ljava/lang/String;


# direct methods
.method constructor <init>(Lkl/ime/oh/L;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/L$4;->this$0:Lkl/ime/oh/L;

    iput-object p2, p0, Lkl/ime/oh/L$4;->val$diy2:Ljava/lang/String;

    .line 2899
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, -0x3

    if-eq p2, p1, :cond_1

    const/4 p1, -0x2

    if-eq p2, p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/L$4;->this$0:Lkl/ime/oh/L;

    iget-object p2, p0, Lkl/ime/oh/L$4;->val$diy2:Ljava/lang/String;

    .line 2919
    invoke-virtual {p1, p2}, Lkl/ime/oh/L;->cp(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/L$4;->this$0:Lkl/ime/oh/L;

    .line 2913
    invoke-virtual {p1}, Lkl/ime/oh/L;->pcd()V

    :goto_0
    return-void
.end method
