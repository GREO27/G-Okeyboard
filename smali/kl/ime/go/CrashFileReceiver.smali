.class public Lkl/ime/go/CrashFileReceiver;
.super Landroid/content/BroadcastReceiver;
.source "CrashFileReceiver.java"

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    if-eqz p2, :done
    const-string v0, "gok_crash_body"
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {p1, v0}, Lkl/ime/go/ModernKit;->writeCrashTxtToDownloads(Landroid/content/Context;Ljava/lang/String;)V
    const-string v0, "notification"
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    if-eqz v0, :done
    const/16 v1, 0xb
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :done
    return-void
.end method
