.class public abstract Lkl/ime/oh/IE;
.super Landroid/app/Activity;
.source "IE.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# instance fields
.field public et:Landroid/widget/TextView;

.field public s:Ljava/lang/String;

.field protected t:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected ct()Z
    .locals 1

    iget-object v0, p0, Lkl/ime/oh/IE;->t:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 33
    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Please wait..."

    .line 34
    invoke-static {p0, v0}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected fn()Ljava/lang/String;
    .locals 4

    .line 109
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 110
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "YYYYMMDD"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 111
    new-instance v3, Ljava/sql/Date;

    invoke-direct {v3, v0, v1}, Ljava/sql/Date;-><init>(J)V

    .line 112
    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 70
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lkl/ime/oh/IE;->ct()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v0, "clipboard"

    .line 75
    invoke-virtual {p0, v0}, Lkl/ime/oh/IE;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/ClipboardManager;

    if-nez v0, :cond_1

    const-string p1, "Error: Can\'t open clipboard service"

    .line 78
    invoke-static {p0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 82
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    sget v2, Lkl/ime/oh/R$id;->share:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v1, v2, :cond_2

    :try_start_1
    iget-object p1, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lkl/ime/oh/IE;->fn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".mok.txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkl/ime/oh/V;->sh(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    :try_start_2
    iget-object p1, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    const/4 v0, 0x0

    .line 87
    invoke-static {p1, v0}, Lkl/ime/oh/V;->sh(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 89
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    sget v2, Lkl/ime/oh/R$id;->copy:I

    if-ne v1, v2, :cond_3

    iget-object p1, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 90
    invoke-virtual {v0, p1}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "Copied"

    .line 91
    invoke-static {p0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 92
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    sget v2, Lkl/ime/oh/R$id;->paste:I

    if-ne v1, v2, :cond_4

    .line 93
    invoke-virtual {v0}, Landroid/text/ClipboardManager;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 95
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    iget-object v0, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    .line 96
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "Pasted"

    .line 97
    invoke-static {p0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 99
    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lkl/ime/oh/R$id;->save:I

    if-ne p1, v0, :cond_7

    .line 100
    instance-of p1, p0, Lkl/ime/oh/IESet;

    if-nez p1, :cond_5

    sget p1, Lkl/ime/oh/R$string;->ie2:I

    invoke-static {p0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;I)V

    .line 101
    :cond_5
    invoke-virtual {p0}, Lkl/ime/oh/IE;->onSave()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :cond_6
    :goto_0
    return-void

    :catchall_1
    move-exception p1

    .line 104
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :cond_7
    :goto_1
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 42
    invoke-virtual {p0}, Lkl/ime/oh/IE;->ct()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lkl/ime/oh/IE;->t:Ljava/lang/Thread;

    .line 44
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 47
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 49
    :cond_0
    :goto_0
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onSave()V
    .locals 2

    .line 118
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lkl/ime/oh/IE;->t:Ljava/lang/Thread;

    .line 119
    invoke-virtual {v0}, Ljava/lang/Thread;->run()V

    .line 120
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_0

    .line 121
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v1, 0x0

    iput-object v1, v0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public run()V
    .locals 0

    return-void
.end method

.method public s()V
    .locals 3

    .line 55
    invoke-virtual {p0}, Lkl/ime/oh/IE;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lkl/ime/oh/R$layout;->ie:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 56
    invoke-virtual {p0, v0}, Lkl/ime/oh/IE;->setContentView(Landroid/view/View;)V

    .line 57
    sget v1, Lkl/ime/oh/R$id;->ebox:I

    invoke-virtual {p0, v1}, Lkl/ime/oh/IE;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    iget-object v2, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 58
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    sget v1, Lkl/ime/oh/R$id;->share:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    sget v1, Lkl/ime/oh/R$id;->copy:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    sget v1, Lkl/ime/oh/R$id;->paste:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    sget v1, Lkl/ime/oh/R$id;->save:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0}, Lkl/ime/go/ModernKit;->setupIEActivity(Lkl/ime/oh/IE;)V

    return-void
.end method
