.class Lkl/ime/oh/V$2;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->hd()V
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

    iput-object p1, p0, Lkl/ime/oh/V$2;->this$0:Lkl/ime/oh/V;

    .line 1140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1143
    sput p2, Lkl/ime/oh/Zh;->hz:I

    .line 1144
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {p1}, Lkl/ime/oh/S;->s()V

    .line 1145
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->p()V

    return-void
.end method
