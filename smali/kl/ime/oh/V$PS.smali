.class Lkl/ime/oh/V$PS;
.super Ljava/lang/Object;
.source "V.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/V;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PS"
.end annotation


# instance fields
.field d:B

.field private d2f:Z

.field m:Z

.field private ox:I

.field private ox2:I

.field private oy:I

.field private oy2:I

.field final synthetic this$0:Lkl/ime/oh/V;


# direct methods
.method constructor <init>(Lkl/ime/oh/V;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2573
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private mv(II)V
    .locals 4

    iget v0, p0, Lkl/ime/oh/V$PS;->ox:I

    sub-int v0, p1, v0

    iget v1, p0, Lkl/ime/oh/V$PS;->oy:I

    sub-int v1, p2, v1

    iget-boolean v2, p0, Lkl/ime/oh/V$PS;->m:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2722
    iget v3, v2, Lkl/ime/oh/V;->mX:I

    add-int/2addr v3, v0

    iput v3, v2, Lkl/ime/oh/V;->mX:I

    iget-object v0, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2723
    iget v2, v0, Lkl/ime/oh/V;->mY:I

    add-int/2addr v2, v1

    iput v2, v0, Lkl/ime/oh/V;->mY:I

    iget-object v0, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2724
    invoke-virtual {v0}, Lkl/ime/oh/V;->ck()V

    iput p1, p0, Lkl/ime/oh/V$PS;->ox:I

    iput p2, p0, Lkl/ime/oh/V$PS;->oy:I

    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2727
    invoke-virtual {p1}, Lkl/ime/oh/V;->us()V

    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2728
    invoke-virtual {p1}, Lkl/ime/oh/V;->update()V

    goto :goto_0

    .line 2731
    :cond_0
    invoke-static {v0, v1}, Lkl/ime/oh/V;->fe(II)I

    move-result p1

    sget-object p2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget p2, p2, Lkl/ime/oh/K;->thc:I

    div-int/lit8 p2, p2, 0x14

    if-le p1, p2, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lkl/ime/oh/V$PS;->m:Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method te(Landroid/view/MotionEvent;I)Z
    .locals 6

    .line 2591
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 2592
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    .line 2593
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_c

    if-eq v0, v4, :cond_9

    const/4 v5, 0x2

    if-eq v0, v5, :cond_2

    const/4 p2, 0x5

    if-eq v0, p2, :cond_1

    const/4 p1, 0x6

    if-eq v0, p1, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-byte p1, p0, Lkl/ime/oh/V$PS;->d:B

    if-le p1, v4, :cond_f

    sub-int/2addr p1, v4

    int-to-byte p1, p1

    iput-byte p1, p0, Lkl/ime/oh/V$PS;->d:B

    goto/16 :goto_2

    :cond_1
    iget-byte p2, p0, Lkl/ime/oh/V$PS;->d:B

    if-ne p2, v4, :cond_f

    add-int/2addr p2, v4

    int-to-byte p2, p2

    iput-byte p2, p0, Lkl/ime/oh/V$PS;->d:B

    .line 2635
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lkl/ime/oh/V$PS;->ox2:I

    .line 2636
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lkl/ime/oh/V$PS;->oy2:I

    goto/16 :goto_2

    :cond_2
    iget-boolean v0, p0, Lkl/ime/oh/V$PS;->d2f:Z

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-byte p2, p0, Lkl/ime/oh/V$PS;->d:B

    :goto_0
    if-eq p2, v4, :cond_8

    if-eq p2, v5, :cond_4

    goto/16 :goto_2

    :cond_4
    iput-boolean v4, p0, Lkl/ime/oh/V$PS;->m:Z

    iget-object p2, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2665
    iget p2, p2, Lkl/ime/oh/V;->mM:I

    if-eqz p2, :cond_5

    iget-object p2, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2666
    iput v3, p2, Lkl/ime/oh/V;->mM:I

    :cond_5
    iget-boolean p2, p0, Lkl/ime/oh/V$PS;->d2f:Z

    if-nez p2, :cond_6

    .line 2677
    invoke-direct {p0, v1, v2}, Lkl/ime/oh/V$PS;->mv(II)V

    :cond_6
    :try_start_0
    iget-boolean p2, p0, Lkl/ime/oh/V$PS;->d2f:Z

    if-nez p2, :cond_7

    .line 2681
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result p2

    float-to-int v1, p2

    .line 2682
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    float-to-int v2, p1

    :cond_7
    iget p1, p0, Lkl/ime/oh/V$PS;->ox2:I

    sub-int p1, v1, p1

    iget p2, p0, Lkl/ime/oh/V$PS;->oy2:I

    sub-int p2, v2, p2

    iget-object v0, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2688
    iget v3, v0, Lkl/ime/oh/V;->mW:I

    add-int/2addr v3, p1

    iput v3, v0, Lkl/ime/oh/V;->mW:I

    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2689
    iget v0, p1, Lkl/ime/oh/V;->mH:I

    add-int/2addr v0, p2

    iput v0, p1, Lkl/ime/oh/V;->mH:I

    iput v1, p0, Lkl/ime/oh/V$PS;->ox2:I

    iput v2, p0, Lkl/ime/oh/V$PS;->oy2:I

    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->ck()V

    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2695
    invoke-virtual {p1}, Lkl/ime/oh/V;->update()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    iput-byte v4, p0, Lkl/ime/oh/V$PS;->d:B

    goto :goto_2

    .line 2648
    :cond_8
    invoke-direct {p0, v1, v2}, Lkl/ime/oh/V$PS;->mv(II)V

    goto :goto_2

    :cond_9
    iget-byte p1, p0, Lkl/ime/oh/V$PS;->d:B

    if-le p1, v4, :cond_a

    sub-int/2addr p1, v4

    int-to-byte p1, p1

    iput-byte p1, p0, Lkl/ime/oh/V$PS;->d:B

    goto :goto_2

    :cond_a
    iput-byte v3, p0, Lkl/ime/oh/V$PS;->d:B

    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2617
    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    iget-boolean p1, p0, Lkl/ime/oh/V$PS;->m:Z

    if-eqz p1, :cond_b

    iput-boolean v3, p0, Lkl/ime/oh/V$PS;->m:Z

    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2620
    invoke-virtual {p1}, Lkl/ime/oh/V;->snap()V

    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2621
    invoke-virtual {p1}, Lkl/ime/oh/V;->ss()V

    .line 2622
    sget-object p1, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    invoke-virtual {p1}, Lkl/ime/oh/C;->mrs1()V

    .line 2624
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p1}, Lkl/ime/oh/K;->ra()V

    return v4

    :cond_b
    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2627
    invoke-virtual {p1}, Lkl/ime/oh/V;->update()V

    goto :goto_2

    :cond_c
    iget-byte p1, p0, Lkl/ime/oh/V$PS;->d:B

    if-ne p1, v4, :cond_d

    add-int/2addr p1, v4

    int-to-byte p1, p1

    iput-byte p1, p0, Lkl/ime/oh/V$PS;->d:B

    iput v1, p0, Lkl/ime/oh/V$PS;->ox2:I

    iput v2, p0, Lkl/ime/oh/V$PS;->oy2:I

    goto :goto_2

    :cond_d
    if-ne p2, v4, :cond_e

    const/4 p2, 0x1

    goto :goto_1

    :cond_e
    const/4 p2, 0x0

    :goto_1
    iput-boolean p2, p0, Lkl/ime/oh/V$PS;->d2f:Z

    add-int/2addr p1, v4

    int-to-byte p1, p1

    iput-byte p1, p0, Lkl/ime/oh/V$PS;->d:B

    iput v1, p0, Lkl/ime/oh/V$PS;->ox:I

    iput v2, p0, Lkl/ime/oh/V$PS;->oy:I

    iput-boolean v3, p0, Lkl/ime/oh/V$PS;->m:Z

    iget-object p1, p0, Lkl/ime/oh/V$PS;->this$0:Lkl/ime/oh/V;

    .line 2609
    invoke-virtual {p1}, Lkl/ime/oh/V;->update()V

    :cond_f
    :goto_2
    iget-boolean p1, p0, Lkl/ime/oh/V$PS;->m:Z

    return p1
.end method
