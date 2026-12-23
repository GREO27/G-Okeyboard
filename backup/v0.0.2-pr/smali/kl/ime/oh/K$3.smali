.class Lkl/ime/oh/K$3;
.super Ljava/lang/Object;
.source "K.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/K;->tr(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnDismissListener;Landroid/view/View;Landroid/app/AlertDialog$Builder;Lkl/ime/oh/IESet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/K;

.field final synthetic val$pa:Lkl/ime/oh/IESet;

.field final synthetic val$paste:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Lkl/ime/oh/K;Lkl/ime/oh/IESet;Ljava/lang/CharSequence;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/K$3;->this$0:Lkl/ime/oh/K;

    iput-object p2, p0, Lkl/ime/oh/K$3;->val$pa:Lkl/ime/oh/IESet;

    iput-object p3, p0, Lkl/ime/oh/K$3;->val$paste:Ljava/lang/CharSequence;

    .line 4378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p0, Lkl/ime/oh/K$3;->val$pa:Lkl/ime/oh/IESet;

    if-eqz p1, :cond_0

    .line 4383
    invoke-virtual {p1}, Lkl/ime/oh/IESet;->finish()V

    :cond_0
    const/4 p1, -0x1

    if-eq p2, p1, :cond_1

    goto :goto_0

    .line 4386
    :cond_1
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/K$3;->val$paste:Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->tr(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
