.class public Lkl/ime/oh/IEUD;
.super Lkl/ime/oh/IE;
.source "IEUD.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lkl/ime/oh/IE;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-static {p0}, Lkl/ime/go/ModernKit;->exportUserDictionaryFast(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkl/ime/oh/IEUD;->s:Ljava/lang/String;

    invoke-super {p0, p1}, Lkl/ime/oh/IE;->onCreate(Landroid/os/Bundle;)V

    # R5: edge-to-edge system-bar insets (Android 15+)
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->gokApplySystemBarInsets(Landroid/app/Activity;)V

    invoke-virtual {p0}, Lkl/ime/oh/IEUD;->s()V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/IEUD;->s:Ljava/lang/String;

    invoke-static {p0, v0}, Lkl/ime/go/ModernKit;->importUserDictionaryFast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
