.class Lkl/ime/oh/V$17;
.super Ljava/lang/Object;
.source "V.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/oh/V;->ld(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 3252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 3255
    check-cast p1, Landroid/widget/CheckBox;

    .line 3256
    sget-object v0, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v1, v1, Lkl/ime/oh/BQ;->lgZh:[Z

    invoke-virtual {v0, v1}, Lkl/ime/oh/BQ;->hs([Z)Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3257
    invoke-static {p1}, Lkl/ime/oh/V;->ldzh(Landroid/widget/CheckBox;)V

    return-void
.end method
