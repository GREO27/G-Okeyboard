.class Lkl/ime/oh/V$3;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->td(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/V;

.field final synthetic val$b:I

.field final synthetic val$e:I


# direct methods
.method constructor <init>(Lkl/ime/oh/V;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/V$3;->this$0:Lkl/ime/oh/V;

    iput p2, p0, Lkl/ime/oh/V$3;->val$b:I

    iput p3, p0, Lkl/ime/oh/V$3;->val$e:I

    .line 1188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1191
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget v0, p0, Lkl/ime/oh/V$3;->val$b:I

    iget v1, p0, Lkl/ime/oh/V$3;->val$e:I

    invoke-virtual {p1, p2, v0, v1}, Lkl/ime/oh/K;->tr(III)V

    return-void
.end method
