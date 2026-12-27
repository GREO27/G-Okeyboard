.class Lkl/ime/oh/BQS$3;
.super Ljava/lang/Object;
.source "BQS.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/BQS;->thm(Landroid/content/Context;)V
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

    iput-object p1, p0, Lkl/ime/oh/BQS$3;->val$d:Landroid/app/AlertDialog;

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 215
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v0}, Lkl/ime/oh/S;->spe()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/16 v1, 0x13

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    .line 221
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 222
    sget v3, Lkl/ime/oh/R$id;->i2:I

    const/4 v4, 0x0

    if-eq p1, v3, :cond_1

    sget v3, Lkl/ime/oh/R$id;->i3:I

    if-eq p1, v3, :cond_1

    sget v3, Lkl/ime/oh/R$id;->i4:I

    if-ne p1, v3, :cond_0

    goto :goto_0

    :cond_0
    const p1, -0x1a1a1b

    aput p1, v2, v4

    goto :goto_1

    :cond_1
    :goto_0
    const p1, -0xd8d8d9

    aput p1, v2, v4

    const p1, -0xeeeeef

    const/4 v3, 0x1

    aput p1, v2, v3

    const/4 p1, 0x2

    const/4 v3, -0x1

    aput v3, v2, p1

    const/4 p1, 0x3

    const v5, -0x9f9fa0

    aput v5, v2, p1

    const/4 p1, 0x4

    aput v3, v2, p1

    :goto_1
    if-ge v4, v1, :cond_2

    .line 233
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "V.co"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aget v3, v2, v4

    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 236
    :cond_2
    const-string p1, "modern_custom_color"

    const/4 v3, 0x0

    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Lkl/ime/oh/BQS$3;->val$d:Landroid/app/AlertDialog;

    .line 237
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void

    :array_0
    .array-data 4
        -0x502218
        0x77ffffff
        -0xcccccd
        0x1a000000
        -0x1000000
        -0xbb0001
        0x0
        0x0
        0x0
        0x0
        -0x55cc9967
        -0x1
        -0xc4c7b5
        -0x1
        -0xaa9989
        -0xbbaa9a
        0x0
        0x0
        0x0
    .end array-data
.end method
