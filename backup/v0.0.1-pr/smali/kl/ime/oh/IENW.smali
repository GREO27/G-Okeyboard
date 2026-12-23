.class public Lkl/ime/oh/IENW;
.super Lkl/ime/oh/IE;
.source "IENW.java"


# static fields
.field private static final d1:Ljava/lang/String; = "__"

.field private static final d2:Ljava/lang/String; = "::"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lkl/ime/oh/IE;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 24
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    if-nez v0, :cond_0

    .line 27
    invoke-virtual {p0}, Lkl/ime/oh/IENW;->finish()V

    goto :goto_0

    .line 29
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    invoke-virtual {v0}, Lkl/ime/oh/NW;->exp()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/IENW;->s:Ljava/lang/String;

    .line 32
    :goto_0
    invoke-super {p0, p1}, Lkl/ime/oh/IE;->onCreate(Landroid/os/Bundle;)V

    # R5: edge-to-edge system-bar insets (Android 15+)
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->gokApplySystemBarInsets(Landroid/app/Activity;)V

    .line 33
    invoke-virtual {p0}, Lkl/ime/oh/IENW;->s()V

    return-void
.end method

.method public run()V
    .locals 3

    .line 39
    sget-object v0, Lkl/ime/oh/M;->c:Lkl/ime/oh/C;

    iget-object v0, v0, Lkl/ime/oh/C;->nw:Lkl/ime/oh/NW;

    iget-object v1, p0, Lkl/ime/oh/IENW;->s:Ljava/lang/String;

    invoke-virtual {p0}, Lkl/ime/oh/IENW;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lkl/ime/oh/NW;->imp(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method
