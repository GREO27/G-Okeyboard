.class Lkl/ime/oh/L$5;
.super Ljava/lang/Object;
.source "L.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/L;->pcd(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnDismissListener;Landroid/view/View;Landroid/app/AlertDialog$Builder;Lkl/ime/oh/IESet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/L;

.field final synthetic val$pa:Lkl/ime/oh/IESet;

.field final synthetic val$paste:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Lkl/ime/oh/L;Lkl/ime/oh/IESet;Ljava/lang/CharSequence;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/L$5;->this$0:Lkl/ime/oh/L;

    iput-object p2, p0, Lkl/ime/oh/L$5;->val$pa:Lkl/ime/oh/IESet;

    iput-object p3, p0, Lkl/ime/oh/L$5;->val$paste:Ljava/lang/CharSequence;

    .line 2952
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    :try_start_0
    iget-object p1, p0, Lkl/ime/oh/L$5;->val$pa:Lkl/ime/oh/IESet;

    if-eqz p1, :cond_0

    .line 2958
    invoke-virtual {p1}, Lkl/ime/oh/IESet;->finish()V

    :cond_0
    const/4 p1, -0x1

    if-eq p2, p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/L$5;->this$0:Lkl/ime/oh/L;

    iget-object p2, p0, Lkl/ime/oh/L$5;->val$paste:Ljava/lang/CharSequence;

    .line 2962
    invoke-virtual {p1, p2}, Lkl/ime/oh/L;->parse(Ljava/lang/CharSequence;)V

    .line 2963
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz p1, :cond_2

    .line 2964
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->tg()V

    .line 2965
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->sk()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 2972
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method
