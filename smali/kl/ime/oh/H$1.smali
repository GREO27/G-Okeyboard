.class Lkl/ime/oh/H$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "H.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/H;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/H;


# direct methods
.method constructor <init>(Lkl/ime/oh/H;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/H$1;->this$0:Lkl/ime/oh/H;

    .line 652
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    iget-object p1, p0, Lkl/ime/oh/H$1;->this$0:Lkl/ime/oh/H;

    .line 656
    invoke-static {p1, p3}, Lkl/ime/oh/H;->access$1416(Lkl/ime/oh/H;F)I

    iget-object p1, p0, Lkl/ime/oh/H$1;->this$0:Lkl/ime/oh/H;

    .line 657
    invoke-static {p1, p4}, Lkl/ime/oh/H;->access$916(Lkl/ime/oh/H;F)I

    iget-object p1, p0, Lkl/ime/oh/H$1;->this$0:Lkl/ime/oh/H;

    .line 674
    invoke-static {p1}, Lkl/ime/oh/H;->access$900(Lkl/ime/oh/H;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 p2, 0xd

    if-le p1, p2, :cond_0

    iget-object p1, p0, Lkl/ime/oh/H$1;->this$0:Lkl/ime/oh/H;

    .line 675
    invoke-virtual {p1}, Lkl/ime/oh/H;->invalidate()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
