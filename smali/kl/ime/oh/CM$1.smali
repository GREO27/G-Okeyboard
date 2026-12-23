.class Lkl/ime/oh/CM$1;
.super Ljava/lang/Object;
.source "CM.java"

# interfaces
.implements Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/CM;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/CM;


# direct methods
.method constructor <init>(Lkl/ime/oh/CM;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/CM$1;->this$0:Lkl/ime/oh/CM;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrimaryClipChanged()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/CM$1;->this$0:Lkl/ime/oh/CM;

    .line 26
    invoke-static {v0}, Lkl/ime/oh/CM;->access$000(Lkl/ime/oh/CM;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
