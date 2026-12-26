.class public final Lkl/ime/go/GokImeInsetsListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnApplyWindowInsetsListener;


.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->gokOnImeInsets(Landroid/view/View;Landroid/view/WindowInsets;)V

    invoke-static {}, Lkl/ime/go/ModernKit;->gokScheduleImeRemeasure()V

    return-object p2
.end method
