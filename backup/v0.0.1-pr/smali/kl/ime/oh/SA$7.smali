.class Lkl/ime/oh/SA$7;
.super Ljava/lang/Object;
.source "SA.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/SA;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/SA;


# direct methods
.method constructor <init>(Lkl/ime/oh/SA;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/SA$7;->this$0:Lkl/ime/oh/SA;

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 2

    iget-object p1, p0, Lkl/ime/oh/SA$7;->this$0:Lkl/ime/oh/SA;

    .line 149
    invoke-virtual {p1}, Lkl/ime/oh/SA;->finish()V

    .line 150
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lkl/ime/oh/SA$7;->this$0:Lkl/ime/oh/SA;

    invoke-virtual {v0}, Lkl/ime/oh/SA;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lkl/ime/oh/SA;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p1}, Lkl/ime/oh/M;->sa(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method
