.class Lkl/ime/oh/TT$1;
.super Ljava/lang/Object;
.source "TT.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/TT;->sd(Ljava/lang/StringBuilder;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$b:I

.field final synthetic val$e:I

.field final synthetic val$s4:Ljava/lang/String;


# direct methods
.method constructor <init>(IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lkl/ime/oh/TT$1;->val$b:I

    iput p2, p0, Lkl/ime/oh/TT$1;->val$e:I

    iput-object p3, p0, Lkl/ime/oh/TT$1;->val$s4:Ljava/lang/String;

    .line 295
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 300
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget p2, p0, Lkl/ime/oh/TT$1;->val$b:I

    iget v0, p0, Lkl/ime/oh/TT$1;->val$e:I

    invoke-virtual {p1, p2, v0}, Lkl/ime/oh/K;->sa1(II)Ljava/lang/CharSequence;

    .line 301
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p2, p0, Lkl/ime/oh/TT$1;->val$s4:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lkl/ime/oh/I;->cm2(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
