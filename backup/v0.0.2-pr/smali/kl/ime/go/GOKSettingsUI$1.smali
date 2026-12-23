.class public Lkl/ime/go/GOKSettingsUI$1;
.super Landroid/widget/ScrollView;
.source "GOKSettingsUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkl/ime/go/GOKSettingsUI;->showCompactModalDialog(Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$Palette;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 0

    .line 976
    iput-object p2, p0, Lkl/ime/go/GOKSettingsUI$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 3

    .line 979
    iget-object v0, p0, Lkl/ime/go/GOKSettingsUI$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    const v1, 0x3f2e147b    # 0.68f

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 980
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 981
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    .line 982
    if-eqz v1, :cond_0

    if-le v2, v0, :cond_1

    .line 983
    :cond_0
    const/high16 p2, -0x80000000

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 985
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    .line 986
    return-void
.end method
