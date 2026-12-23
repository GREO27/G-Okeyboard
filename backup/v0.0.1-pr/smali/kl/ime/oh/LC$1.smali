.class Lkl/ime/oh/LC$1;
.super Ljava/lang/Object;
.source "LC.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/LC;->m()V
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

    iput-object p1, p0, Lkl/ime/oh/LC$1;->this$0:Lkl/ime/oh/LC;

    .line 630
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 632
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lkl/ime/oh/LC$1;->this$0:Lkl/ime/oh/LC;

    .line 633
    invoke-virtual {p1, p2}, Lkl/ime/oh/LC;->m(I)V

    return-void
.end method
