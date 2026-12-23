.class Lkl/ime/oh/V$PV$1;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V$PV;->onAttachedToWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkl/ime/oh/V$PV;


# direct methods
.method constructor <init>(Lkl/ime/oh/V$PV;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/V$PV$1;->this$1:Lkl/ime/oh/V$PV;

    .line 2275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/V$PV$1;->this$1:Lkl/ime/oh/V$PV;

    .line 2278
    iget-object v0, v0, Lkl/ime/oh/V$PV;->this$0:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->s()V

    return-void
.end method
