.class public Lkl/ime/go/GOKSettingsUI$M3SliderView;
.super Landroid/view/View;
.source "GOKSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkl/ime/go/GOKSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "M3SliderView"
.end annotation


# instance fields
.field final max:I

.field final min:I

.field val:I


# direct methods
.method constructor <init>(Landroid/content/Context;III)V
    .locals 0

    .line 3078
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3079
    iput p3, p0, Lkl/ime/go/GOKSettingsUI$M3SliderView;->min:I

    .line 3080
    iput p4, p0, Lkl/ime/go/GOKSettingsUI$M3SliderView;->max:I

    .line 3081
    invoke-static {p4, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lkl/ime/go/GOKSettingsUI$M3SliderView;->val:I

    .line 3082
    return-void
.end method


# virtual methods
.method setValue(I)V
    .locals 2

    .line 3084
    iget v0, p0, Lkl/ime/go/GOKSettingsUI$M3SliderView;->min:I

    iget v1, p0, Lkl/ime/go/GOKSettingsUI$M3SliderView;->max:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 3085
    iget v0, p0, Lkl/ime/go/GOKSettingsUI$M3SliderView;->val:I

    if-eq p1, v0, :cond_0

    .line 3086
    iput p1, p0, Lkl/ime/go/GOKSettingsUI$M3SliderView;->val:I

    .line 3087
    invoke-virtual {p0}, Lkl/ime/go/GOKSettingsUI$M3SliderView;->invalidate()V

    .line 3089
    :cond_0
    return-void
.end method
