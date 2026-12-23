.class public final Lkl/ime/go/ImeNavColor;
.super Ljava/lang/Object;
.source "ImeNavColor.java"


# static fields
.field private static sHasLast:Z

.field private static sLastColor:I

.field private static sLastWindow:Landroid/view/Window;

.field private static final sShortcutLock:Ljava/lang/Object;

.field private static final sShortcuts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile sShortcutsLoaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lkl/ime/go/ImeNavColor;->sShortcutLock:Ljava/lang/Object;

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lkl/ime/go/ImeNavColor;->sShortcuts:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 32
    sput-boolean v0, Lkl/ime/go/ImeNavColor;->sShortcutsLoaded:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lkl/ime/oh/V;Landroid/view/Window;IZ)V
    .locals 0

    .line 25
    invoke-static {p0, p1, p2, p3}, Lkl/ime/go/ImeNavColor;->applyNow(Lkl/ime/oh/V;Landroid/view/Window;IZ)V

    return-void
.end method

.method public static addShortcutFromCursor(Landroid/database/Cursor;Ljava/lang/String;)V
    .locals 3

    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto :goto_0

    .line 233
    :cond_0
    :try_start_0
    const-string v0, "shortcut"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_1

    return-void

    .line 235
    :cond_1
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    return-void

    .line 237
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 238
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 239
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 240
    :cond_3
    sget-object v0, Lkl/ime/go/ImeNavColor;->sShortcutLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 241
    :try_start_1
    sget-object v1, Lkl/ime/go/ImeNavColor;->sShortcuts:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    if-nez v2, :cond_4

    .line 243
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 244
    invoke-virtual {v1, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    :cond_4
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    .line 247
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 249
    :cond_5
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_6
    :goto_0
    return-void
.end method

.method private static applyNow(Lkl/ime/oh/V;Landroid/view/Window;IZ)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 93
    :cond_0
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    .line 94
    invoke-virtual {p1, v2}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    :cond_1
    const/high16 v0, -0x80000000

    .line 96
    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const/high16 v0, 0x8000000

    .line 97
    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 98
    invoke-virtual {p1, p2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 100
    if-nez p2, :cond_2

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_a

    if-nez p2, :cond_4

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    const v0, 0x102001c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_3
    const v0, 0x102001d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_4
    const v0, 0x1020030

    .line 102
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 104
    invoke-virtual {v0, p2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_5
    const v0, 0x102001e

    .line 106
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 108
    invoke-virtual {v0, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 111
    :cond_6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/16 v3, 0x10

    if-lt v0, v1, :cond_8

    .line 112
    invoke-virtual {p1}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    if-eqz p1, :cond_a

    if-eqz p3, :cond_7

    const/16 v2, 0x10

    .line 115
    :cond_7
    invoke-interface {p1, v2, v3}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    goto :goto_1

    .line 117
    :cond_8
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_a

    .line 118
    invoke-virtual {p1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    if-eqz p3, :cond_9

    or-int/lit8 p3, v0, 0x10

    goto :goto_0

    :cond_9
    and-int/lit8 p3, v0, -0x11

    .line 124
    :goto_0
    invoke-virtual {p1, p3}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_a
    :goto_1
    if-eqz p0, :cond_b

    .line 128
    iget-object p1, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    if-eqz p1, :cond_b

    .line 129
    iget-object p0, p0, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {p0}, Lkl/ime/oh/V$PV;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 130
    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_b

    .line 131
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, p2}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_b
    return-void
.end method

.method public static clearShortcuts()V
    .locals 2

    .line 224
    sget-object v0, Lkl/ime/go/ImeNavColor;->sShortcutLock:Ljava/lang/Object;

    monitor-enter v0

    .line 225
    :try_start_0
    sget-object v1, Lkl/ime/go/ImeNavColor;->sShortcuts:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    const/4 v1, 0x1

    .line 226
    sput-boolean v1, Lkl/ime/go/ImeNavColor;->sShortcutsLoaded:Z

    .line 227
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static drawResetIcon(Landroid/graphics/Canvas;FLandroid/graphics/Paint;)V
    .locals 12

    if-eqz p0, :cond_1

    if-nez p2, :cond_0

    goto/16 :goto_0

    :cond_0
    const/high16 v0, 0x41400000    # 12.0f

    mul-float v0, v0, p1

    const/high16 v1, 0x40e00000    # 7.0f

    mul-float v1, v1, p1

    .line 175
    new-instance v3, Landroid/graphics/RectF;

    sub-float v2, v0, v1

    add-float v4, v0, v1

    invoke-direct {v3, v2, v2, v4, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v5, 0x43910000    # 290.0f

    const/4 v6, 0x0

    const/high16 v8, -0x3dcc0000    # -45.0f

    move-object v2, p0

    move v4, v8

    move-object v7, p2

    .line 179
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    float-to-double v2, v8

    .line 183
    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 184
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v4, v4, v1

    add-float/2addr v4, v0

    .line 185
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v2, v2, v1

    add-float/2addr v2, v0

    const/high16 v3, 0x43750000    # 245.0f

    float-to-double v5, v3

    .line 189
    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    .line 190
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v3, v7

    mul-float v3, v3, v1

    add-float/2addr v3, v0

    .line 191
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float v1, v1, v7

    add-float/2addr v0, v1

    .line 194
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    neg-double v7, v7

    double-to-float v1, v7

    .line 195
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    const v6, 0x404ccccd    # 3.2f

    mul-float p1, p1, v6

    const-wide/high16 v6, 0x4043000000000000L    # 38.0

    .line 199
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    .line 200
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    .line 201
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    neg-float v1, v1

    neg-float v5, v5

    mul-float v7, v1, v8

    mul-float v9, v5, v6

    sub-float v10, v7, v9

    mul-float v10, v10, p1

    add-float/2addr v10, v3

    mul-float v11, v1, v6

    mul-float v5, v5, v8

    add-float/2addr v11, v5

    mul-float v11, v11, p1

    add-float/2addr v11, v0

    add-float/2addr v7, v9

    mul-float v7, v7, p1

    add-float/2addr v7, v3

    neg-float v1, v1

    mul-float v1, v1, v6

    add-float/2addr v1, v5

    mul-float p1, p1, v1

    add-float/2addr p1, v0

    .line 210
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 211
    invoke-virtual {v1, v10, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 212
    invoke-virtual {v1, v3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 213
    invoke-virtual {v1, v7, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 214
    invoke-virtual {p0, v1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const p1, -0x39e3c400    # -9999.0f

    cmpg-float v0, v4, p1

    if-gez v0, :cond_1

    cmpg-float p1, v2, p1

    if-gez p1, :cond_1

    .line 218
    invoke-virtual {p0, v4, v2, p2}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static forceSync(Lkl/ime/oh/V;)V
    .locals 1

    const/4 v0, 0x0

    .line 138
    sput-boolean v0, Lkl/ime/go/ImeNavColor;->sHasLast:Z

    const/4 v0, 0x0

    .line 139
    sput-object v0, Lkl/ime/go/ImeNavColor;->sLastWindow:Landroid/view/Window;

    .line 140
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->sync(Lkl/ime/oh/V;)V

    return-void
.end method

.method public static injectUserShortcuts(Lkl/ime/oh/W;Lkl/ime/oh/Suggest;)V
    .locals 3

    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto :goto_2

    .line 305
    :cond_0
    :try_start_0
    sget-boolean v0, Lkl/ime/go/ImeNavColor;->sShortcutsLoaded:Z

    if-nez v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_1

    .line 306
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {v0}, Lkl/ime/go/ImeNavColor;->reloadShortcuts(Landroid/content/Context;)V

    .line 308
    :cond_1
    invoke-virtual {p0}, Lkl/ime/oh/W;->ot()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    return-void

    .line 310
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 311
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 313
    :cond_3
    sget-object v0, Lkl/ime/go/ImeNavColor;->sShortcutLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 314
    :try_start_1
    sget-object v1, Lkl/ime/go/ImeNavColor;->sShortcuts:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    if-eqz p0, :cond_4

    .line 315
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 316
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    .line 318
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_5

    return-void

    .line 320
    :cond_5
    :try_start_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    :goto_1
    if-ltz p0, :cond_6

    .line 321
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const v2, 0xc350

    sub-int/2addr v2, p0

    invoke-virtual {p1, v0, v2}, Lkl/ime/oh/Suggest;->addWord(Ljava/lang/String;I)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    add-int/lit8 p0, p0, -0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 318
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_6
    :goto_2
    return-void
.end method

.method public static injectUserShortcutsIntoList(Lkl/ime/oh/W;Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkl/ime/oh/W;",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    return-object p1

    .line 335
    :cond_0
    :try_start_0
    sget-boolean v0, Lkl/ime/go/ImeNavColor;->sShortcutsLoaded:Z

    if-nez v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_1

    .line 336
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {v0}, Lkl/ime/go/ImeNavColor;->reloadShortcuts(Landroid/content/Context;)V

    .line 338
    :cond_1
    invoke-virtual {p0}, Lkl/ime/oh/W;->ot()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    return-object p1

    .line 340
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 341
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3

    return-object p1

    .line 343
    :cond_3
    sget-object v0, Lkl/ime/go/ImeNavColor;->sShortcutLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 344
    :try_start_1
    sget-object v1, Lkl/ime/go/ImeNavColor;->sShortcuts:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    if-eqz p0, :cond_4

    .line 345
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 346
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    .line 348
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_b

    .line 349
    :try_start_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_4

    :cond_5
    if-nez p1, :cond_6

    .line 352
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    goto :goto_1

    .line 353
    :cond_6
    instance-of p0, p1, Ljava/util/ArrayList;

    if-eqz p0, :cond_7

    .line 354
    move-object p0, p1

    check-cast p0, Ljava/util/ArrayList;

    goto :goto_1

    .line 356
    :cond_7
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 358
    :goto_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_2
    if-ltz v0, :cond_a

    .line 359
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 360
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_3
    if-ltz v3, :cond_9

    .line 361
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_8

    .line 362
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 363
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_8
    add-int/lit8 v3, v3, -0x1

    goto :goto_3

    :cond_9
    const/4 v3, 0x0

    .line 366
    invoke-virtual {p0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_a
    return-object p0

    :cond_b
    :goto_4
    return-object p1

    :catchall_0
    move-exception p0

    .line 348
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    return-object p1
.end method

.method public static invalidateShortcuts()V
    .locals 2

    .line 327
    sget-object v0, Lkl/ime/go/ImeNavColor;->sShortcutLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 328
    :try_start_0
    sput-boolean v1, Lkl/ime/go/ImeNavColor;->sShortcutsLoaded:Z

    .line 329
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static reloadShortcuts(Landroid/content/Context;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 257
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    const/4 p0, 0x2

    new-array v3, p0, [Ljava/lang/String;

    const-string p0, "word"

    const/4 v4, 0x0

    aput-object p0, v3, v4

    const-string p0, "shortcut"

    const/4 v7, 0x1

    aput-object p0, v3, v7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 264
    sget-object p0, Lkl/ime/go/ImeNavColor;->sShortcutLock:Ljava/lang/Object;

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 265
    :try_start_1
    sget-object v1, Lkl/ime/go/ImeNavColor;->sShortcuts:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    if-eqz v0, :cond_3

    .line 266
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 267
    const-string v1, "word"

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 268
    const-string v2, "shortcut"

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    if-ltz v1, :cond_3

    if-ltz v2, :cond_3

    .line 270
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v3

    if-nez v3, :cond_3

    .line 271
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 272
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_2

    if-eqz v4, :cond_2

    .line 274
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 275
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 276
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    .line 277
    sget-object v5, Lkl/ime/go/ImeNavColor;->sShortcuts:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    if-nez v6, :cond_1

    .line 279
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 280
    invoke-virtual {v5, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    :cond_1
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 283
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 287
    :cond_2
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 291
    :cond_3
    sput-boolean v7, Lkl/ime/go/ImeNavColor;->sShortcutsLoaded:Z

    .line 292
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_4

    .line 297
    :goto_1
    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception v1

    .line 292
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    nop

    if-eqz v0, :cond_4

    goto :goto_1

    :catchall_2
    :cond_4
    :goto_2
    return-void
.end method

.method public static restartApp(Landroid/app/Activity;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 155
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    const v1, 0x10008000

    .line 157
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 158
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 160
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 164
    :catchall_0
    :cond_1
    :try_start_1
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method public static restartClickListener(Landroid/app/Activity;)Landroid/view/View$OnClickListener;
    .locals 1

    .line 144
    new-instance v0, Lkl/ime/go/ImeNavColor$2;

    invoke-direct {v0, p0}, Lkl/ime/go/ImeNavColor$2;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method

.method public static sync(Lkl/ime/oh/V;)V
    .locals 12

    if-eqz p0, :cond_9

    .line 37
    iget-object v0, p0, Lkl/ime/oh/V;->co:[I

    if-eqz v0, :cond_9

    iget-object v0, p0, Lkl/ime/oh/V;->co:[I

    array-length v0, v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 38
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-nez v0, :cond_1

    return-void

    .line 41
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Lkl/ime/oh/I;->getWindow()Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    .line 43
    :cond_2
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_3

    return-void

    .line 46
    :cond_3
    iget-object v1, p0, Lkl/ime/oh/V;->co:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    .line 47
    invoke-static {v1}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    .line 51
    iget v4, p0, Lkl/ime/oh/V;->mM:I

    const/4 v5, 0x1

    if-eqz v4, :cond_7

    if-nez v3, :cond_4

    goto :goto_0

    :cond_4
    const/16 v4, 0x80

    if-lt v3, v4, :cond_6

    .line 57
    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v3

    .line 58
    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v4

    .line 59
    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    const-wide v7, 0x3fd322d0e5604189L    # 0.299

    int-to-double v9, v3

    mul-double v9, v9, v7

    const-wide v7, 0x3fe2c8b439581062L    # 0.587

    int-to-double v3, v4

    mul-double v3, v3, v7

    add-double/2addr v9, v3

    const-wide v3, 0x3fbd2f1a9fbe76c9L    # 0.114

    int-to-double v6, v6

    mul-double v6, v6, v3

    add-double/2addr v9, v6

    const-wide v3, 0x4062c00000000000L    # 150.0

    cmpl-double v6, v9, v3

    if-ltz v6, :cond_5

    const/4 v2, 0x1

    :cond_5
    move v11, v2

    move v2, v1

    move v1, v11

    goto :goto_1

    :cond_6
    move v2, v1

    :cond_7
    :goto_0
    const/4 v1, 0x0

    .line 67
    :goto_1
    sget-boolean v3, Lkl/ime/go/ImeNavColor;->sHasLast:Z

    if-eqz v3, :cond_8

    sget v3, Lkl/ime/go/ImeNavColor;->sLastColor:I

    if-ne v3, v2, :cond_8

    sget-object v3, Lkl/ime/go/ImeNavColor;->sLastWindow:Landroid/view/Window;

    if-ne v3, v0, :cond_8

    return-void

    .line 70
    :cond_8
    sput-boolean v5, Lkl/ime/go/ImeNavColor;->sHasLast:Z

    .line 71
    sput v2, Lkl/ime/go/ImeNavColor;->sLastColor:I

    .line 72
    sput-object v0, Lkl/ime/go/ImeNavColor;->sLastWindow:Landroid/view/Window;

    .line 74
    invoke-static {p0, v0, v2, v1}, Lkl/ime/go/ImeNavColor;->applyNow(Lkl/ime/oh/V;Landroid/view/Window;IZ)V

    .line 76
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 78
    new-instance v3, Lkl/ime/go/ImeNavColor$1;

    invoke-direct {v3, v0, v2, v1}, Lkl/ime/go/ImeNavColor$1;-><init>(Landroid/view/Window;IZ)V

    invoke-virtual {p0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_9
    :goto_2
    return-void
.end method


.method public static gokApplySystemBarInsets(Landroid/app/Activity;)V
    .locals 3

    # R5: only needed where edge-to-edge is enforced (Android 15+ with
    # targetSdk 35); older versions already inset the decor view.
    if-eqz p0, :r5_done

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :r5_done

    :try_start_r5h
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :r5_done

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lkl/ime/go/GokInsetsListener;

    invoke-direct {v1}, Lkl/ime/go/GokInsetsListener;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    invoke-virtual {v0}, Landroid/view/View;->requestApplyInsets()V
    :try_end_r5h
    .catchall {:try_start_r5h .. :try_end_r5h} :r5h_catch

    :r5_done
    return-void

    :r5h_catch
    move-exception v0

    return-void
.end method
