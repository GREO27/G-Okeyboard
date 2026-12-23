.class public Lkl/ime/oh/BQS;
.super Landroid/app/Activity;
.source "BQS.java"


# static fields
.field static bigH:I = 0x0

.field static bigW:I = 0x0

.field static mH:I = 0x0

.field static mW:I = 0x0

.field static minH:I = 0x0

.field static minW:I = 0x0

.field static touch:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static dsz()V
    .locals 7

    const/16 v0, 0x1e5

    :try_start_0
    sput v0, Lkl/ime/oh/BQS;->minW:I

    const/16 v0, 0x105

    sput v0, Lkl/ime/oh/BQS;->minH:I

    const/16 v0, 0x249

    sput v0, Lkl/ime/oh/BQS;->bigW:I

    const/16 v0, 0x169

    sput v0, Lkl/ime/oh/BQS;->bigH:I

    .line 130
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/system/etc/okeyboard"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 134
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    const-string v2, ":"

    .line 135
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 136
    aget-object v3, v1, v2

    const-string v4, "size"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "x"

    const/4 v5, 0x1

    if-eqz v3, :cond_1

    .line 137
    :try_start_1
    aget-object v1, v1, v5

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 138
    aget-object v2, v1, v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sput v2, Lkl/ime/oh/BQS;->minW:I

    .line 139
    aget-object v1, v1, v5

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    sput v1, Lkl/ime/oh/BQS;->minH:I

    goto :goto_0

    .line 140
    :cond_1
    aget-object v3, v1, v2

    const-string v6, "sizeBig"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 141
    aget-object v1, v1, v5

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 142
    aget-object v2, v1, v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sput v2, Lkl/ime/oh/BQS;->bigW:I

    .line 143
    aget-object v1, v1, v5

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    sput v1, Lkl/ime/oh/BQS;->bigH:I

    goto :goto_0

    .line 144
    :cond_2
    aget-object v2, v1, v2

    const-string v3, "touch"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 145
    aget-object v1, v1, v5

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    sput-boolean v1, Lkl/ime/oh/BQS;->touch:Z

    goto :goto_0

    :cond_3
    sget-boolean v0, Lkl/ime/oh/BQS;->touch:Z

    if-nez v0, :cond_4

    .line 149
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v0, Lkl/ime/oh/BQS;->minW:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 154
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_1
    return-void
.end method

.method static lsz()V
    .locals 3

    .line 108
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    iget-object v0, v0, Lkl/ime/oh/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "V.W.L"

    const/4 v2, 0x0

    .line 109
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lkl/ime/oh/BQS;->mW:I

    const-string v1, "V.H.L"

    .line 110
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lkl/ime/oh/BQS;->mH:I

    return-void
.end method

.method public static sz(Landroid/content/Context;)V
    .locals 3

    .line 166
    sget v0, Lkl/ime/oh/R$layout;->bqsz:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 167
    invoke-static {}, Lkl/ime/oh/BQS;->lsz()V

    .line 168
    invoke-static {}, Lkl/ime/oh/BQS;->dsz()V

    sget v1, Lkl/ime/oh/BQS;->minH:I

    sget v2, Lkl/ime/oh/BQS;->mH:I

    if-ne v1, v2, :cond_0

    .line 169
    sget v1, Lkl/ime/oh/R$id;->sm:I

    goto :goto_0

    :cond_0
    sget v1, Lkl/ime/oh/BQS;->bigH:I

    if-ne v2, v1, :cond_1

    sget v1, Lkl/ime/oh/R$id;->bg:I

    goto :goto_0

    :cond_1
    sget v1, Lkl/ime/oh/R$id;->any:I

    .line 170
    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    const/4 v2, 0x1

    .line 171
    invoke-virtual {v1, v2}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 173
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lkl/ime/oh/R$string;->sz:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lkl/ime/oh/BQS$2;

    invoke-direct {v1, v0}, Lkl/ime/oh/BQS$2;-><init>(Landroid/view/View;)V

    invoke-static {v0, p0, v1}, Lkl/ime/oh/V;->bqd(Landroid/view/View;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    return-void
.end method

.method public static thm(Landroid/content/Context;)V
    .locals 4

    .line 204
    sget v0, Lkl/ime/oh/R$layout;->bqthm:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 205
    sget v1, Lkl/ime/oh/R$id;->i1:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 206
    new-instance v2, Lkl/ime/oh/Th;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lkl/ime/oh/Th;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 207
    sget v1, Lkl/ime/oh/R$id;->i2:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 208
    new-instance v2, Lkl/ime/oh/Th;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lkl/ime/oh/Th;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 209
    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    invoke-virtual {v1}, Lkl/ime/oh/BQ;->ls()V

    .line 210
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lkl/ime/oh/R$string;->thm:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lkl/ime/oh/V;->bqd2(Landroid/view/View;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object p0

    .line 212
    new-instance v1, Lkl/ime/oh/BQS$3;

    invoke-direct {v1, p0}, Lkl/ime/oh/BQS$3;-><init>(Landroid/app/AlertDialog;)V

    .line 241
    sget p0, Lkl/ime/oh/R$id;->i1:I

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 242
    sget p0, Lkl/ime/oh/R$id;->i2:I

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 42
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    # R5: edge-to-edge system-bar insets (Android 15+)
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->gokApplySystemBarInsets(Landroid/app/Activity;)V

    const p1, 0x103012b

    .line 43
    invoke-virtual {p0, p1}, Lkl/ime/oh/BQS;->setTheme(I)V

    .line 45
    sget p1, Lkl/ime/oh/R$layout;->m:I

    invoke-virtual {p0, p1}, Lkl/ime/oh/BQS;->setContentView(I)V

    .line 46
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    if-nez p1, :cond_0

    new-instance p1, Lkl/ime/oh/S;

    invoke-direct {p1, p0}, Lkl/ime/oh/S;-><init>(Landroid/content/Context;)V

    sput-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    .line 48
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/BQS;->sync()V

    return-void
.end method

.method sync()V
    .locals 5

    .line 53
    sget v0, Lkl/ime/oh/R$id;->lv:I

    invoke-virtual {p0, v0}, Lkl/ime/oh/BQS;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 54
    sget-object v1, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    invoke-virtual {v1}, Lkl/ime/oh/BQ;->ls()V

    .line 57
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 58
    sget-object v2, Lkl/ime/oh/M;->bq:Lkl/ime/oh/BQ;

    invoke-virtual {v2, v1}, Lkl/ime/oh/BQ;->gl(Ljava/util/List;)I

    move-result v2

    .line 59
    sget v3, Lkl/ime/oh/R$string;->aim:I

    invoke-virtual {p0, v3}, Lkl/ime/oh/BQS;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    sget v3, Lkl/ime/oh/R$string;->thm:I

    invoke-virtual {p0, v3}, Lkl/ime/oh/BQS;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-boolean v3, Lkl/ime/oh/BQS;->touch:Z

    if-eqz v3, :cond_0

    .line 61
    sget v3, Lkl/ime/oh/R$string;->sz:I

    invoke-virtual {p0, v3}, Lkl/ime/oh/BQS;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    :cond_0
    new-instance v3, Landroid/widget/ArrayAdapter;

    const v4, 0x1090003

    invoke-direct {v3, p0, v4, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 81
    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 83
    new-instance v1, Lkl/ime/oh/BQS$1;

    invoke-direct {v1, p0, v2}, Lkl/ime/oh/BQS$1;-><init>(Lkl/ime/oh/BQS;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method
