.class Lkl/ime/oh/LC$3;
.super Ljava/lang/Object;
.source "LC.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/LC;->m(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/LC;


# direct methods
.method constructor <init>(Lkl/ime/oh/LC;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/LC$3;->this$0:Lkl/ime/oh/LC;

    .line 670
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 672
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lkl/ime/oh/LC$3;->this$0:Lkl/ime/oh/LC;

    .line 673
    sget-object v0, Lkl/ime/oh/X;->catzh:[I

    aget p2, v0, p2

    invoke-virtual {p1, p2}, Lkl/ime/oh/LC;->snl(I)V

    .line 674
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    return-void
.end method
