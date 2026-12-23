.class public Lkl/ime/go/DialogThemeHelper;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyCardStyle(Landroid/view/View;I)V
    .locals 5

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0xe

    invoke-static {v0, p1, v1}, Lkl/ime/go/DialogThemeHelper;->makeCardBg(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xe

    invoke-static {v0, v1}, Lkl/ime/go/DialogThemeHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkl/ime/go/DialogThemeHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p0, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-static {v0, v3}, Lkl/ime/go/DialogThemeHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v2, v2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 2

    :try_start_0
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isAppDarkMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x1030226

    goto :goto_0

    :cond_0
    const v0, 0x1030237

    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int v0, p1

    return v0
.end method

.method private static makeCardBg(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {p0, p2}, Lkl/ime/go/DialogThemeHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public static styleDialog(Landroid/app/AlertDialog;)V
    .locals 7

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lkl/ime/go/ModernKit;->isAppDarkMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v2, -0xd4cfc6

    const v3, -0xe0c0a

    const v6, -0xc5bfb4

    goto :goto_0

    :cond_1
    const v2, -0xb0906

    const v3, -0xe4e1dc

    const v6, -0x17130d

    :goto_0
    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->getAppAccent(Landroid/content/Context;Z)I

    move-result v1

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    if-eqz v4, :cond_2

    const/16 v5, 0x16

    invoke-static {v0, v2, v5}, Lkl/ime/go/DialogThemeHelper;->makeCardBg(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-static {v4, v3, v1, v6}, Lkl/ime/go/DialogThemeHelper;->styleRowTree(Landroid/view/View;III)V

    :cond_2
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v4

    if-eqz v4, :cond_3

    new-instance v5, Lkl/ime/go/DialogThemeHelper$RowStyler;

    invoke-direct {v5, v3, v1, v6}, Lkl/ime/go/DialogThemeHelper$RowStyler;-><init>(III)V

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setCacheColorHint(I)V

    invoke-static {v4, v3, v1, v6}, Lkl/ime/go/DialogThemeHelper;->styleRowTree(Landroid/view/View;III)V

    :cond_3
    const/4 v4, -0x1

    invoke-virtual {p0, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setAllCaps(Z)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_4
    const/4 v4, -0x2

    invoke-virtual {p0, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setAllCaps(Z)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_5
    const/4 v4, -0x3

    invoke-virtual {p0, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setAllCaps(Z)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_6
    return-void
.end method

.method public static styleRowTree(Landroid/view/View;III)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    instance-of v0, p0, Landroid/widget/CheckedTextView;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/widget/CheckedTextView;

    invoke-virtual {p0, p1}, Landroid/widget/CheckedTextView;->setTextColor(I)V

    :try_start_0
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/CheckedTextView;->setCheckMarkTintList(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-static {p0, p3}, Lkl/ime/go/DialogThemeHelper;->applyCardStyle(Landroid/view/View;I)V

    return-void

    :cond_1
    instance-of v0, p0, Landroid/widget/CompoundButton;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/widget/CompoundButton;

    invoke-virtual {p0, p1}, Landroid/widget/CompoundButton;->setTextColor(I)V

    :try_start_1
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    invoke-static {p0, p3}, Lkl/ime/go/DialogThemeHelper;->applyCardStyle(Landroid/view/View;I)V

    return-void

    :cond_2
    instance-of v0, p0, Landroid/widget/Button;

    if-eqz v0, :cond_3

    return-void

    :cond_3
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_4

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :cond_4
    instance-of v0, p0, Landroid/widget/AbsListView;

    if-eqz v0, :cond_5

    move-object v0, p0

    check-cast v0, Landroid/widget/AbsListView;

    new-instance v1, Lkl/ime/go/DialogThemeHelper$RowStyler;

    invoke-direct {v1, p1, p2, p3}, Lkl/ime/go/DialogThemeHelper$RowStyler;-><init>(III)V

    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    instance-of v1, p0, Landroid/widget/ListView;

    if-eqz v1, :cond_5

    :try_start_2
    move-object v1, p0

    check-cast v1, Landroid/widget/ListView;

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lkl/ime/go/DialogThemeHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDividerHeight(I)V

    const/16 v2, 0xc

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lkl/ime/go/DialogThemeHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Lkl/ime/go/DialogThemeHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/ListView;->setPadding(IIII)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setClipToPadding(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_5
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_6

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1, p2, p3}, Lkl/ime/go/DialogThemeHelper;->styleRowTree(Landroid/view/View;III)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method
