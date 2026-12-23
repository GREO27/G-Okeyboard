.class public Lkl/ime/oh/IEAT;
.super Lkl/ime/oh/IE;
.source "IEAT.java"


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
    .locals 3

    .line 24
    sget-object v0, Lkl/ime/oh/Old;->dicUt:Lkl/ime/oh/UText;

    invoke-virtual {v0}, Lkl/ime/oh/UText;->exp()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/IEAT;->s:Ljava/lang/String;

    .line 26
    iget-object v0, p0, Lkl/ime/oh/IEAT;->s:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 27
    sget v0, Lkl/ime/oh/R$string;->era:I

    invoke-virtual {p0, v0}, Lkl/ime/oh/IEAT;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "dlat.html"

    .line 28
    invoke-static {v1}, Lkl/ime/oh/M;->hp(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p0, v0, v1, v2}, Lkl/ime/oh/M;->noti(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Z)V

    .line 29
    invoke-virtual {p0}, Lkl/ime/oh/IEAT;->finish()V

    .line 31
    :cond_0
    invoke-super {p0, p1}, Lkl/ime/oh/IE;->onCreate(Landroid/os/Bundle;)V

    # R5: edge-to-edge system-bar insets (Android 15+)
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->gokApplySystemBarInsets(Landroid/app/Activity;)V

    .line 32
    invoke-virtual {p0}, Lkl/ime/oh/IEAT;->s()V

    return-void
.end method

.method public run()V
    .locals 3

    .line 38
    sget-object v0, Lkl/ime/oh/Old;->dicUt:Lkl/ime/oh/UText;

    iget-object v1, p0, Lkl/ime/oh/IEAT;->s:Ljava/lang/String;

    invoke-virtual {p0}, Lkl/ime/oh/IEAT;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lkl/ime/oh/UText;->imp(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method
