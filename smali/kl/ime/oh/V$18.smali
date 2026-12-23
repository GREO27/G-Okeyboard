.class Lkl/ime/oh/V$18;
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

    .line 3261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 3264
    check-cast p1, Landroid/widget/CheckBox;

    .line 3265
    sget-object v0, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    iget-object v1, v1, Lkl/ime/oh/BQ;->lgJa:[Z

    invoke-virtual {v0, v1}, Lkl/ime/oh/BQ;->hs([Z)Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3266
    invoke-static {p1}, Lkl/ime/oh/V;->ldja(Landroid/widget/CheckBox;)V

    return-void
.end method
