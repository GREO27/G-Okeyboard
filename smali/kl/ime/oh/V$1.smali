.class Lkl/ime/oh/V$1;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->cj()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/V;


# direct methods
.method constructor <init>(Lkl/ime/oh/V;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/V$1;->this$0:Lkl/ime/oh/V;

    .line 1124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1127
    sput p2, Lkl/ime/oh/Zh;->cjo:I

    .line 1128
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {p1}, Lkl/ime/oh/S;->s()V

    iget-object p1, p0, Lkl/ime/oh/V$1;->this$0:Lkl/ime/oh/V;

    .line 1129
    invoke-virtual {p1}, Lkl/ime/oh/V;->iv()V

    return-void
.end method
