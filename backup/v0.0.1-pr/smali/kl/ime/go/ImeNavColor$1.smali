.class public Lkl/ime/go/ImeNavColor$1;
.super Ljava/lang/Object;
.source "ImeNavColor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/go/ImeNavColor;->sync(Lkl/ime/oh/V;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$isLight:Z

.field final synthetic val$targetColor:I

.field final synthetic val$w:Landroid/view/Window;


# direct methods
.method constructor <init>(Landroid/view/Window;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lkl/ime/go/ImeNavColor$1;->val$w:Landroid/view/Window;

    iput p2, p0, Lkl/ime/go/ImeNavColor$1;->val$targetColor:I

    iput-boolean p3, p0, Lkl/ime/go/ImeNavColor$1;->val$isLight:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 82
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, p0, Lkl/ime/go/ImeNavColor$1;->val$w:Landroid/view/Window;

    iget v2, p0, Lkl/ime/go/ImeNavColor$1;->val$targetColor:I

    iget-boolean v3, p0, Lkl/ime/go/ImeNavColor$1;->val$isLight:Z

    invoke-static {v0, v1, v2, v3}, Lkl/ime/go/ImeNavColor;->access$000(Lkl/ime/oh/V;Landroid/view/Window;IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
