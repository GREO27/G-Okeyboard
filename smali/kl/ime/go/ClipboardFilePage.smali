.class public Lkl/ime/go/ClipboardFilePage;
.super Ljava/lang/Object;
.source "ClipboardFilePage.java"


# static fields
.field public static final CLIP_DELIM:Ljava/lang/String; = "\n\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\n"

.field public static final LEGACY_DELIM:Ljava/lang/String; = "\n---GREO_CLIP---\n"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addClipRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Lkl/ime/go/GOKSettingsUI$Palette;ILjava/lang/String;ZIIF)V
    .locals 4

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, p6, p7, p6, p7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v2, p2, Lkl/ime/go/GOKSettingsUI$Palette;->ripple:I

    invoke-static {v2}, Lkl/ime/go/GOKSettingsUI;->makeRectRipple(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLongClickable(Z)V

    new-instance v1, Lkl/ime/go/ClipboardFilePage$LongPress;

    invoke-direct {v1, p0, p3, p4, p5}, Lkl/ime/go/ClipboardFilePage$LongPress;-><init>(Landroid/app/Activity;ILjava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {p4}, Lkl/ime/go/ClipboardFilePage;->formatPreview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, p2, Lkl/ime/go/GOKSettingsUI$Palette;->txtPrimary:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x2

    const/high16 v3, 0x41780000    # 15.5f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, p8, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, p1, p2}, Lkl/ime/go/ClipboardFilePage;->addDivider(Landroid/app/Activity;Landroid/widget/LinearLayout;Lkl/ime/go/GOKSettingsUI$Palette;)V

    return-void
.end method

.method private static addDivider(Landroid/app/Activity;Landroid/widget/LinearLayout;Lkl/ime/go/GOKSettingsUI$Palette;)V
    .locals 3

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v1, p2, Lkl/ime/go/GOKSettingsUI$Palette;->divider:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p0, -0x1

    invoke-direct {v2, p0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static formatPreview(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-nez p0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/16 v2, 0xa

    :goto_0
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-ltz v3, :cond_2

    add-int/lit8 v0, v0, 0x1

    const/16 v4, 0x9

    if-ne v0, v4, :cond_1

    add-int/lit8 v1, v3, 0x1

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-ltz v4, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n................"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    add-int/lit8 v1, v3, 0x1

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method public static getOrderedPrefs(Landroid/preference/PreferenceGroup;)Ljava/util/ArrayList;
    .locals 11

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Landroid/preference/PreferenceGroup;->getPreferenceCount()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    invoke-virtual {p0, v2}, Landroid/preference/PreferenceGroup;->getPreference(I)Landroid/preference/Preference;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v5}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v6

    const-string v7, "I.as"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move-object v3, v5

    goto :goto_1

    :cond_2
    const-string v7, "I.cc"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    move-object v4, v5

    goto :goto_1

    :cond_3
    const-string v7, "I.ac"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const-string v7, "Force word correction; mismatches may occur"

    invoke-virtual {v5, v7}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    :cond_4
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    if-eqz v3, :cond_9

    const/4 v2, 0x0

    const/4 v5, -0x1

    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v2, v6, :cond_7

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/preference/Preference;

    invoke-virtual {v6}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v6

    const-string v7, "I.P"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    move v5, v2

    goto :goto_3

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_7
    :goto_3
    if-ltz v5, :cond_8

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v0, v5, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_4

    :cond_8
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_4
    if-eqz v4, :cond_d

    const/4 v2, 0x0

    const/4 v5, -0x1

    :goto_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v2, v6, :cond_b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/preference/Preference;

    invoke-virtual {v6}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v6

    const-string v7, "I.ac"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    move v5, v2

    goto :goto_6

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_b
    :goto_6
    if-ltz v5, :cond_c

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v0, v5, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_7

    :cond_c
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    :goto_7
    return-object v0
.end method

.method public static readDeletedClips(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public static readRawFile(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    if-eqz p0, :gok_rr_done

    :try_start_gok_rr
    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokClipboardFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :gok_rr_done

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :gok_rr_done

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int v3, v3

    new-array v3, v3, [B

    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    new-instance v0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v0, v3, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_gok_rr
    .catchall {:try_start_gok_rr .. :try_end_gok_rr} :gok_rr_catch

    :gok_rr_done
    return-object v0

    :gok_rr_catch
    move-exception v1

    const-string v0, ""

    return-object v0
.end method

.method public static render(Landroid/app/Activity;)V
    .locals 15

    invoke-static {p0}, Lkl/ime/go/ModernKit;->isAppDarkMode(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p0, v0}, Lkl/ime/go/GOKSettingsUI$Palette;->of(Landroid/content/Context;Z)Lkl/ime/go/GOKSettingsUI$Palette;

    move-result-object v2

    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->hideActionBar(Landroid/app/Activity;)V

    invoke-static {p0, v2}, Lkl/ime/go/GOKSettingsUI;->applySystemBars(Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$Palette;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v1, v2, Lkl/ime/go/GOKSettingsUI$Palette;->bgPage:I

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    instance-of v1, p0, Landroid/preference/PreferenceActivity;

    const/4 v11, 0x0

    if-eqz v1, :cond_0

    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const v3, 0x102000a

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setId(I)V

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setVisibility(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    new-instance v1, Lkl/ime/go/ClipboardFilePage$Back;

    invoke-direct {v1, p0}, Lkl/ime/go/ClipboardFilePage$Back;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v2, v1}, Lkl/ime/go/GOKSettingsUI;->buildTopAppBar(Landroid/app/Activity;Lkl/ime/go/GOKSettingsUI$Palette;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v12, v0}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    invoke-static {v12}, Lkl/ime/go/GOKSettingsUI;->configureAutoHideScrollBar(Landroid/widget/ScrollView;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x20

    invoke-static {p0, v0}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v11, v11, v11, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "Saved Copy History"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v2, Lkl/ime/go/GOKSettingsUI$Palette;->txtPrimary:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x2

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0x11

    invoke-static {p0, v3}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v3, 0x8

    invoke-static {p0, v3}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x10

    invoke-static {p0, v4}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v6, v3, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v1, v2}, Lkl/ime/go/ClipboardFilePage;->addDivider(Landroid/app/Activity;Landroid/widget/LinearLayout;Lkl/ime/go/GOKSettingsUI$Palette;)V

    const/16 v0, 0xe

    invoke-static {p0, v0}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v7

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v0

    int-to-float v8, v0

    invoke-static {p0}, Lkl/ime/go/ModernKit;->readClipboardTxt(Landroid/content/Context;)Ljava/util/List;

    move-result-object v13

    invoke-static {p0}, Lkl/ime/go/ClipboardFilePage;->readDeletedClips(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v14

    if-eqz v13, :cond_1

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v9

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    :goto_0
    if-gtz v9, :cond_2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_4

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "No entries in clipboard.txt yet."

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v2, Lkl/ime/go/GOKSettingsUI$Palette;->txtSecondary:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x2

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v3, 0x18

    invoke-static {p0, v3}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x30

    invoke-static {p0, v4}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v3, v4, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v9, :cond_4

    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_3

    const-string v4, ""

    :cond_3
    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lkl/ime/go/ClipboardFilePage;->addClipRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Lkl/ime/go/GOKSettingsUI$Palette;ILjava/lang/String;ZIIF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-lez v9, :cond_6

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, ""

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v2, Lkl/ime/go/GOKSettingsUI$Palette;->accent:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x2

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0x14

    invoke-static {p0, v3}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0xa

    invoke-static {p0, v4}, Lkl/ime/go/GOKSettingsUI;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v6, v3, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v1, v2}, Lkl/ime/go/ClipboardFilePage;->addDivider(Landroid/app/Activity;Landroid/widget/LinearLayout;Lkl/ime/go/GOKSettingsUI$Palette;)V

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v9, :cond_6

    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_5

    const-string v4, ""

    :cond_5
    const/4 v5, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lkl/ime/go/ClipboardFilePage;->addClipRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Lkl/ime/go/GOKSettingsUI$Palette;ILjava/lang/String;ZIIF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_6
    :goto_3
    invoke-virtual {v12, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, v10}, Lkl/ime/go/GOKSettingsUI;->applySlideAnimation(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {p0, v10}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public static splitClips(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lkl/ime/go/ClipboardFilePage;->splitSection(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static splitSection(Ljava/lang/String;)[Ljava/lang/String;
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    return-object v1

    :cond_1
    const-string v1, "\n\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v1, "\n---GREO_CLIP---\n"

    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    if-ltz v4, :cond_4

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int v3, v4, v2

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1
.end method

.method public static writeAllClips(Landroid/content/Context;Ljava/util/List;)V
    .locals 1

    invoke-static {p0}, Lkl/ime/go/ClipboardFilePage;->readDeletedClips(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lkl/ime/go/ClipboardFilePage;->writeSections(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private static writeSections(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V
    .locals 0

    # GOK: write active clips back to local clipboard.txt
    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->writeClipboardTxt(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method
