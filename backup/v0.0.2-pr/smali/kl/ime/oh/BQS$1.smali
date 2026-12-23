.class Lkl/ime/oh/BQS$1;
.super Ljava/lang/Object;
.source "BQS.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/BQS;->sync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/BQS;

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lkl/ime/oh/BQS;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/BQS$1;->this$0:Lkl/ime/oh/BQS;

    iput p2, p0, Lkl/ime/oh/BQS$1;->val$offset:I

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget p1, p0, Lkl/ime/oh/BQS$1;->val$offset:I

    sub-int/2addr p3, p1

    if-eqz p3, :cond_2

    const/4 p1, 0x1

    if-eq p3, p1, :cond_1

    const/4 p1, 0x2

    if-eq p3, p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/BQS$1;->this$0:Lkl/ime/oh/BQS;

    .line 93
    invoke-static {p1}, Lkl/ime/oh/BQS;->sz(Landroid/content/Context;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/BQS$1;->this$0:Lkl/ime/oh/BQS;

    .line 96
    invoke-static {p1}, Lkl/ime/oh/BQS;->thm(Landroid/content/Context;)V

    goto :goto_0

    .line 90
    :cond_2
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p0, Lkl/ime/oh/BQS$1;->this$0:Lkl/ime/oh/BQS;

    invoke-static {p1}, Lkl/ime/oh/V;->ld(Landroid/content/Context;)V

    :goto_0
    return-void
.end method
