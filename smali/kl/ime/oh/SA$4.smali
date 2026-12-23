.class Lkl/ime/oh/SA$4;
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

    iput-object p1, p0, Lkl/ime/oh/SA$4;->this$0:Lkl/ime/oh/SA;

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 0

    .line 118
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p1}, Lkl/ime/oh/K;->wp()V

    const/4 p1, 0x0

    return p1
.end method
