.class public Lkl/ime/go/MenuPerfHelper;
.super Ljava/lang/Object;
.source "MenuPerfHelper.java"


# static fields
.field private static sLastDivider:I

.field private static sLastInputBg:I

.field private static sLastRadius:I

.field private static sTemplate:Landroid/graphics/drawable/Drawable$ConstantState;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static disableAnim(Landroid/app/AlertDialog;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setWindowAnimations(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static getRowBg(Landroid/content/Context;III)Landroid/graphics/drawable/Drawable;
    .locals 4

    sget-object v0, Lkl/ime/go/MenuPerfHelper;->sTemplate:Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v0, :cond_0

    sget v1, Lkl/ime/go/MenuPerfHelper;->sLastInputBg:I

    if-ne v1, p1, :cond_0

    sget v1, Lkl/ime/go/MenuPerfHelper;->sLastDivider:I

    if-ne v1, p2, :cond_0

    sget v1, Lkl/ime/go/MenuPerfHelper;->sLastRadius:I

    if-ne v1, p3, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :cond_0
    int-to-float v0, p3

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v3, 0x10100a7

    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x0

    new-array v2, v2, [I

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0}, Landroid/graphics/drawable/StateListDrawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    if-eqz v1, :cond_1

    sput-object v1, Lkl/ime/go/MenuPerfHelper;->sTemplate:Landroid/graphics/drawable/Drawable$ConstantState;

    sput p1, Lkl/ime/go/MenuPerfHelper;->sLastInputBg:I

    sput p2, Lkl/ime/go/MenuPerfHelper;->sLastDivider:I

    sput p3, Lkl/ime/go/MenuPerfHelper;->sLastRadius:I

    :cond_1
    return-object v0
.end method
