.class Lkl/ime/oh/UD$I;
.super Ljava/lang/Object;
.source "UD.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/UD;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "I"
.end annotation


# instance fields
.field a:B

.field p1:I

.field p2:I

.field s:Ljava/lang/CharSequence;

.field final synthetic this$0:Lkl/ime/oh/UD;


# direct methods
.method constructor <init>(Lkl/ime/oh/UD;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/UD$I;->this$0:Lkl/ime/oh/UD;

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
