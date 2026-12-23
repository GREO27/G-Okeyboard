.class public Lkl/ime/oh/I$MyInputMethodImpl;
.super Landroid/inputmethodservice/InputMethodService$InputMethodImpl;
.source "I.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/oh/I;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyInputMethodImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lkl/ime/oh/I;


# direct methods
.method public constructor <init>(Lkl/ime/oh/I;)V
    .locals 0

    iput-object p1, p0, Lkl/ime/oh/I$MyInputMethodImpl;->this$0:Lkl/ime/oh/I;

    .line 5723
    invoke-direct {p0, p1}, Landroid/inputmethodservice/InputMethodService$InputMethodImpl;-><init>(Landroid/inputmethodservice/InputMethodService;)V

    return-void
.end method


# virtual methods
.method public attachToken(Landroid/os/IBinder;)V
    .locals 1

    .line 5726
    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService$InputMethodImpl;->attachToken(Landroid/os/IBinder;)V

    iget-object v0, p0, Lkl/ime/oh/I$MyInputMethodImpl;->this$0:Lkl/ime/oh/I;

    .line 5727
    iget-object v0, v0, Lkl/ime/oh/I;->mToken:Landroid/os/IBinder;

    if-nez v0, :cond_0

    iget-object v0, p0, Lkl/ime/oh/I$MyInputMethodImpl;->this$0:Lkl/ime/oh/I;

    .line 5728
    iput-object p1, v0, Lkl/ime/oh/I;->mToken:Landroid/os/IBinder;

    :cond_0
    return-void
.end method
