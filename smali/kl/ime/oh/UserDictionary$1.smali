.class Lkl/ime/oh/UserDictionary$1;
.super Landroid/database/ContentObserver;
.source "UserDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/UserDictionary;-><init>(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/UserDictionary;


# direct methods
.method constructor <init>(Lkl/ime/oh/UserDictionary;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/UserDictionary$1;->this$0:Lkl/ime/oh/UserDictionary;

    .line 53
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    iget-object p1, p0, Lkl/ime/oh/UserDictionary$1;->this$0:Lkl/ime/oh/UserDictionary;

    const/4 v0, 0x1

    .line 56
    invoke-virtual {p1, v0}, Lkl/ime/oh/UserDictionary;->setRequiresReload(Z)V

    return-void
.end method
