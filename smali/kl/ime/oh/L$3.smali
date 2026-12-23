.class Lkl/ime/oh/L$3;
.super Ljava/lang/Object;
.source "L.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/L;->cd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/L;


# direct methods
.method constructor <init>(Lkl/ime/oh/L;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/L$3;->this$0:Lkl/ime/oh/L;

    .line 2848
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const/4 p1, -0x1

    if-eq p2, p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object p2, p0, Lkl/ime/oh/L$3;->this$0:Lkl/ime/oh/L;

    .line 2853
    iget-object p2, p2, Lkl/ime/oh/L;->dl:[Ljava/lang/String;

    array-length p2, p2

    const/4 v0, 0x0

    if-ge p1, p2, :cond_1

    .line 2855
    sget-object p2, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v1, p0, Lkl/ime/oh/L$3;->this$0:Lkl/ime/oh/L;

    iget-object v2, v1, Lkl/ime/oh/L;->dl:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-static {v1, v2}, Lkl/ime/oh/L;->access$1600(Lkl/ime/oh/L;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, v0}, Lkl/ime/oh/S;->s(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lkl/ime/oh/L$3;->this$0:Lkl/ime/oh/L;

    .line 2856
    iget-object p2, p2, Lkl/ime/oh/L;->dl:[Ljava/lang/String;

    aput-object v0, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lkl/ime/oh/L$3;->this$0:Lkl/ime/oh/L;

    .line 2859
    invoke-static {p1, v0}, Lkl/ime/oh/L;->access$1700(Lkl/ime/oh/L;Ljava/lang/String;)I

    :goto_1
    return-void
.end method
