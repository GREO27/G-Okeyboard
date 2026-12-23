.class Lkl/ime/oh/V$8;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->thm(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lkl/ime/oh/V$8;->val$d:Landroid/app/AlertDialog;

    .line 1316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1319
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v0}, Lkl/ime/oh/S;->spe()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1320
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 1321
    sget v1, Lkl/ime/oh/R$id;->i2:I

    if-ne p1, v1, :cond_0

    const/4 p1, 0x1

    .line 1322
    invoke-static {p1}, Lkl/ime/oh/Th;->set(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1324
    invoke-static {p1}, Lkl/ime/oh/Th;->set(I)V

    .line 1330
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Lkl/ime/oh/V$8;->val$d:Landroid/app/AlertDialog;

    .line 1331
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method
