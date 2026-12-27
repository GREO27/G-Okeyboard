.class public Lkl/ime/oh/IESet;
.super Lkl/ime/oh/IE;
.source "IESet.java"


# static fields
.field private static final d1:Ljava/lang/String; = "__"

.field private static final d2:Ljava/lang/String; = "::"


# instance fields
.field private ext:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lkl/ime/oh/IE;-><init>()V

    return-void
.end method

.method private hi(Landroid/content/Intent;)Z
    .locals 9

    .line 88
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    .line 104
    :try_start_0
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    const-string v4, "content"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    if-eqz p1, :cond_1

    .line 106
    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    const-string v4, "text/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 107
    # item10: confirm before applying imported settings file
    invoke-direct {p0, v0, v2}, Lkl/ime/oh/IESet;->showImportConfirm(Landroid/net/Uri;Z)V

    return v2

    .line 108
    :cond_1
    sget-object v3, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v3, :cond_5

    .line 110
    sget-object v3, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v3}, Lkl/ime/oh/S;->spe()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "S.WPU"

    .line 111
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 112
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const-string v4, "V.WP"

    and-int/lit8 v5, p1, 0x1

    if-ne v5, v2, :cond_2

    const/4 v5, 0x1

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    .line 113
    :goto_0
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v4, "V.WP.L"

    const/4 v5, 0x2

    and-int/2addr p1, v5

    if-ne p1, v5, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    .line 114
    :goto_1
    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 117
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->co:[I

    aget p1, p1, v1

    const/high16 v4, -0x78000000

    if-le p1, v4, :cond_4

    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->co:[I

    aget p1, p1, v1

    if-gez p1, :cond_4

    .line 118
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->co:[I

    sget-object v5, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v5, v5, Lkl/ime/oh/V;->co:[I

    aget v5, v5, v1

    const v6, 0xffffff

    and-int/2addr v5, v6

    or-int/2addr v4, v5

    aput v4, p1, v1

    const-string p1, "V.co0"

    .line 120
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v4, Lkl/ime/oh/V;->co:[I

    aget v1, v4, v1

    invoke-interface {v3, p1, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 122
    :cond_4
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 124
    sget-object p1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {p1, v0, p0}, Lkl/ime/oh/S;->wp(Landroid/net/Uri;Landroid/content/Context;)V

    .line 126
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {p1}, Lkl/ime/oh/V$PV;->swp()V

    .line 127
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->tg()V

    .line 128
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->sk()V

    goto :goto_2

    :cond_5
    const-string p1, "Please use keyboard before setting its wallpaper"

    .line 130
    invoke-static {p0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    .line 132
    :goto_2
    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :catchall_0
    move-exception p1

    .line 137
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    .line 140
    :cond_6
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_8

    const-string v1, ".mok.txt"

    .line 141
    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/16 p1, 0x17

    .line 142
    invoke-static {p1}, Lkl/ime/oh/Old;->api(I)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 146
    invoke-virtual {p0}, Lkl/ime/oh/IESet;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lkl/ime/oh/R$layout;->ie:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 147
    invoke-virtual {p0, p1}, Lkl/ime/oh/IESet;->setContentView(Landroid/view/View;)V

    .line 148
    sget v0, Lkl/ime/oh/R$id;->ebox:I

    invoke-virtual {p0, v0}, Lkl/ime/oh/IESet;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkl/ime/oh/IESet;->et:Landroid/widget/TextView;

    .line 149
    iget-object v0, p0, Lkl/ime/oh/IESet;->et:Landroid/widget/TextView;

    iget-object v1, p0, Lkl/ime/oh/IESet;->s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    sget v0, Lkl/ime/oh/R$id;->share:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    sget v0, Lkl/ime/oh/R$id;->copy:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    sget v0, Lkl/ime/oh/R$id;->paste:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    sget v0, Lkl/ime/oh/R$id;->save:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    :cond_7
    const-string p1, "Sorry import from external file only available for Android 6 or above"

    .line 173
    invoke-static {p1}, Lkl/ime/oh/M;->msg(Ljava/lang/String;)V

    .line 174
    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V

    :goto_3
    return v2

    .line 180
    :cond_8
    new-instance v5, Lkl/ime/oh/IESet$1;

    invoke-direct {v5, p0}, Lkl/ime/oh/IESet$1;-><init>(Lkl/ime/oh/IESet;)V

    .line 188
    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    const-string v0, "//okbdtheme.appspot.com/e.html?"

    .line 190
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 v0, 0x1f

    .line 191
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_9
    move-object v4, p1

    # P0-3: length/null guard before charAt(3)
    if-nez v4, :p03_nn

    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V

    return v2

    :p03_nn
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x4

    if-ge p1, v0, :p03_len_ok

    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V

    return v2

    :p03_len_ok
    const/4 p1, 0x3

    .line 193
    invoke-virtual {v4, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x53

    if-ne p1, v0, :cond_a

    .line 196
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 198
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 201
    new-instance v0, Lkl/ime/oh/IESet$2;

    invoke-direct {v0, p0, v4}, Lkl/ime/oh/IESet$2;-><init>(Lkl/ime/oh/IESet;Ljava/lang/String;)V

    const v1, 0x104000a

    .line 223
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 224
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 226
    invoke-virtual {p1, v5}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    .line 227
    sget v0, Lkl/ime/oh/R$string;->rpl:I

    invoke-virtual {p0, v0}, Lkl/ime/oh/IESet;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 229
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_4

    .line 231
    :cond_a
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz p1, :cond_b

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object p1, p1, Lkl/ime/oh/I;->ic:Landroid/view/inputmethod/InputConnection;

    if-eqz p1, :cond_b

    .line 232
    sget-object v3, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    const/4 v6, 0x0

    new-instance v7, Landroid/app/AlertDialog$Builder;

    invoke-direct {v7, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move-object v8, p0

    invoke-virtual/range {v3 .. v8}, Lkl/ime/oh/L;->pcd(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnDismissListener;Landroid/view/View;Landroid/app/AlertDialog$Builder;Lkl/ime/oh/IESet;)V

    .line 233
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz p1, :cond_c

    .line 234
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->tg()V

    .line 235
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {p1}, Lkl/ime/oh/I;->sk()V

    goto :goto_4

    .line 239
    :cond_b
    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V

    :cond_c
    :goto_4
    return v2
.end method

.method private imc(Landroid/net/Uri;)V
    .locals 3

    .line 282
    :try_start_0
    invoke-virtual {p0}, Lkl/ime/oh/IESet;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 283
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 286
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    const-string v1, "OK_Settings_Begin"

    .line 288
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 289
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 290
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_0

    const-string v2, "__"

    .line 291
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    .line 293
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 294
    invoke-direct {p0, v1, p1}, Lkl/ime/oh/IESet;->pi(Ljava/lang/String;Landroid/content/SharedPreferences$Editor;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 297
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkl/ime/oh/M;->msg(Ljava/lang/String;)V

    return-void

    .line 300
    :goto_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 302
    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 318
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz p1, :cond_1

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v1, 0x0

    iput-object v1, p1, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    :cond_1
    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->onSettingsImported(Landroid/content/Context;)V

    const-string p1, "Done"

    .line 319
    invoke-static {p1}, Lkl/ime/oh/M;->msg(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const-string p1, "Unknown file"

    .line 315
    invoke-static {p1}, Lkl/ime/oh/M;->msg(Ljava/lang/String;)V

    return-void

    .line 321
    :cond_3
    :goto_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_4

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 327
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :cond_4
    return-void
.end method

.method static parse(Ljava/lang/String;Landroid/content/Context;Z)Ljava/lang/String;
    .locals 12

    move-object/from16 v11, p1

    .line 374
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_0

    .line 375
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v1, 0x0

    iput-object v1, v0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 378
    :cond_0
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    const-string v1, "V.co10"

    const/high16 v2, 0x77000000

    .line 380
    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "V.co11"

    const/4 v2, -0x1

    .line 381
    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "V.co12"

    .line 382
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "V.co13"

    .line 383
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "V.co14"

    .line 384
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "V.co15"

    .line 385
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_1
    const-string v1, "OK_Settings_"

    .line 388
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 389
    array-length v1, p0

    const/4 v2, 0x3

    if-ne v1, v2, :cond_d

    const/4 v1, 0x1

    .line 390
    aget-object p0, p0, v1

    const-string v3, "__"

    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x1

    .line 391
    :goto_0
    array-length v5, p0

    if-ge v4, v5, :cond_c

    .line 393
    aget-object v5, p0, v4

    const-string v6, "::"

    const/4 v7, -0x1

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 395
    array-length v7, v5

    if-ne v7, v2, :cond_b

    # item10: drop unknown/foreign keys, skip empty type
    aget-object v8, v5, v0

    invoke-static {v8}, Lkl/ime/oh/IESet;->isAllowedImportKey(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a

    const/4 v8, 0x2

    aget-object v8, v5, v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_a

    const/4 v7, 0x2

    .line 396
    aget-object v7, v5, v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x42

    if-eq v7, v8, :cond_7

    const/16 v8, 0x46

    if-eq v7, v8, :cond_6

    const/16 v8, 0x49

    if-eq v7, v8, :cond_5

    const/16 v8, 0x4c

    if-eq v7, v8, :cond_4

    const/16 v8, 0x53

    if-eq v7, v8, :cond_3

    const/16 v6, 0x58

    if-eq v7, v6, :cond_2

    .line 425
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "unknown type: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p0, p0, v4

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 414
    :cond_2
    aget-object v6, v5, v0

    aget-object v5, v5, v1

    const/16 v7, 0x10

    invoke-static {v5, v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    long-to-int v5, v7

    invoke-interface {p1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_2

    .line 402
    :cond_3
    aget-object v7, v5, v0

    aget-object v5, v5, v1

    const-string v8, " "

    const-string v9, ""

    .line 404
    invoke-virtual {v5, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v10, "\n"

    invoke-virtual {v5, v10, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v9, "%0A"

    .line 405
    invoke-virtual {v5, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v9, "%20"

    .line 406
    invoke-virtual {v5, v9, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "%5F%5F"

    .line 407
    invoke-virtual {v5, v8, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "%3A%3A"

    .line 408
    invoke-virtual {v5, v8, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 402
    invoke-interface {p1, v7, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 420
    :cond_4
    aget-object v6, v5, v0

    aget-object v5, v5, v1

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-interface {p1, v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 411
    :cond_5
    aget-object v6, v5, v0

    aget-object v5, v5, v1

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 417
    :cond_6
    aget-object v6, v5, v0

    aget-object v5, v5, v1

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    invoke-interface {p1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    :cond_7
    if-eqz p2, :cond_8

    .line 398
    aget-object v6, v5, v0

    const-string v7, "V.WP"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    .line 399
    :cond_8
    aget-object v6, v5, v0

    aget-object v5, v5, v1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :item10_bool

    const/4 v5, 0x0

    goto :goto_1

    :item10_bool
    invoke-virtual {v5, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v7, 0x74

    if-ne v5, v7, :cond_9

    const/4 v5, 0x1

    goto :goto_1

    :cond_9
    const/4 v5, 0x0

    :goto_1
    invoke-interface {p1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_a
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 430
    :cond_b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "error: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p0, p0, v4

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 433
    :cond_c
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {v11}, Lkl/ime/go/GOKSettingsUI;->onSettingsImported(Landroid/content/Context;)V

    const-string p0, "Saved"

    return-object p0

    :cond_d
    const-string p0, "Invalid data / error"

    return-object p0
.end method

.method private parse()V
    .locals 2

    .line 452
    iget-object v0, p0, Lkl/ime/oh/IESet;->s:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 453
    invoke-static {v0, p0, v1}, Lkl/ime/oh/IESet;->parse(Ljava/lang/String;Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private pi(Ljava/lang/String;Landroid/content/SharedPreferences$Editor;)Ljava/lang/String;
    .locals 5

    const-string v0, "::"

    const/4 v1, -0x1

    .line 332
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 334
    array-length v1, p1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_7

    # item10: drop unknown/foreign keys
    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-static {v1}, Lkl/ime/oh/IESet;->isAllowedImportKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :item10_pi_ok

    const/4 p1, 0x0

    return-object p1

    :item10_pi_ok
    const/4 v1, 0x2

    .line 335
    aget-object v1, p1, v1

    const/4 v2, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :item10_pi_type

    const/4 p1, 0x0

    return-object p1

    :item10_pi_type
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x42

    const/4 v4, 0x1

    if-eq v1, v3, :cond_5

    const/16 v3, 0x46

    if-eq v1, v3, :cond_4

    const/16 v3, 0x49

    if-eq v1, v3, :cond_3

    const/16 v3, 0x4c

    if-eq v1, v3, :cond_2

    const/16 v3, 0x53

    if-eq v1, v3, :cond_1

    const/16 v0, 0x58

    if-eq v1, v0, :cond_0

    const-string p1, "unknown type: "

    return-object p1

    .line 352
    :cond_0
    aget-object v0, p1, v2

    aget-object p1, p1, v4

    const/16 v1, 0x10

    invoke-static {p1, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v1

    long-to-int p1, v1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 340
    :cond_1
    aget-object v1, p1, v2

    aget-object p1, p1, v4

    const-string v2, " "

    const-string v3, ""

    .line 342
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v4, "\n"

    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "%0A"

    .line 343
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "%20"

    .line 344
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "%5F%5F"

    const-string v3, "__"

    .line 345
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "%3A%3A"

    .line 346
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 340
    invoke-interface {p2, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 358
    :cond_2
    aget-object v0, p1, v2

    aget-object p1, p1, v4

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-interface {p2, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 349
    :cond_3
    aget-object v0, p1, v2

    aget-object p1, p1, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 355
    :cond_4
    aget-object v0, p1, v2

    aget-object p1, p1, v4

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 337
    :cond_5
    aget-object v0, p1, v2

    aget-object p1, p1, v4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v1, 0x74

    if-ne p1, v1, :cond_6

    const/4 v2, 0x1

    :cond_6
    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :goto_0
    const/4 p1, 0x0

    return-object p1

    :cond_7
    const-string p1, "error: "

    return-object p1
.end method

.method static stg(ZLandroid/content/Context;)Ljava/lang/String;
    .locals 8

    .line 45
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 46
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    .line 49
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-string v0, "OK_Settings_Begin"

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "\n"

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 50
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "Sy1"

    .line 51
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "kmj"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "V.co"

    if-eqz p0, :cond_1

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "K.ra"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "V.FB"

    .line 53
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "K.fs"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "K.rx"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "K.gh"

    .line 54
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "K.gw"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 55
    :cond_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 57
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x0

    .line 58
    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 60
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 62
    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x58

    goto :goto_1

    .line 64
    :cond_2
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v7, v4

    move v4, v1

    move-object v1, v7

    .line 66
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n__"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "::"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    const-string v6, "%20"

    .line 70
    invoke-virtual {v1, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "%0A"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "__"

    const-string v3, "%5F%5F"

    .line 71
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "%3A%3A"

    .line 72
    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 76
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nOK_Settings_End\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    if-nez p0, :cond_4

    .line 78
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lkl/ime/oh/M;->info()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_4
    :goto_2
    return-object p1
.end method


# item10: explicit allowlist of known preference keys for settings import.
# Exact keys harvested from DefaultSettings, res/xml preference keys and
# known key constants in code. Deliberately excluded: Sy1/Sy2 and kmj*
# (never exported), modern_clipboard_history_v1, modern_notes_text,
# modern_init_greo_v4, ver, S.WPU, V.WP, V.WP.L (wallpaper URI/flags).
# Bounded families cover indexed keys (colors, emoji rows, gestures,
# saved inversions) and per-language layout keys (lo<lang>, DIYs.<lang>).
.method public static isAllowedImportKey(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_no

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_no

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "|AP.seq|BQ.ja|BQ.lg|BQ.zh|C.be|C.p|C.sdi|CM.pp|CM.sz|CN|DIY123.d|DIYs..Lin|DIYs.ain|E.ine1|E.ine2|EMJ.ios|HW.ar|HW.pt|I.AP|I.APFR|I.P|I.P.en|I.P.in|I.P.ja|I.P.jv|I.P.ko|I.TLX|I.VNI|I.aA|I.ac|I.acr|I.acx|I.acx2|I.adel|I.as|I.asp|I.asw|I.awd|I.bk|I.calc|I.cc|I.crc|I.es|I.gml|I.gs|I.hok|I.hsb|I.isbs|I.nwp|I.obc|I.pr|I.ps|I.pw|I.pwlm|I.shk|I.shs|I.sp2|I.sw|I.t9a|I.t9t|I.tr|I.trn|I.ttc|I.updn|I.vo|Ja|Ja.as|K.2abc|K.MT|K.asw|K.au|K.del|K.el|K.fs|K.fs.L|K.fs2|K.fs2.L|K.gh|K.gh.L|K.ghl|K.gi|K.gkd|K.gs00|K.gs01|K.gs02|K.gs03|K.gs1|K.gs10|K.gs11|K.gs12|K.gs13|K.gs2|K.gs20|K.gs21|K.gs22|K.gs23|K.gw|K.gw.L|K.gwl|K.lp|K.lpl|K.ls|K.mtt|K.pd|K.pd.L|K.pp|K.ra0|K.ra1|K.ra2|K.ra3|K.rx|K.rx.L|K.rxL|K.rxl|K.sa|K.sal|K.sbl|K.sc1|K.sc2|K.sc3|K.scm|K.sfs|K.skb|K.snd|K.ss1|K.th|K.th.L|K.vb|L.123|L.FN|L.d123|L.ed1|L.emj|L.lang|L.ncb|L.t9b|MDFR|Main|NW.mt|PK.agk|PK.lk|PK.pk|PK.rk|PK.stk|PK.t9|PK.tk|PK.tl|PK.vk|S.at|S.dk|S.dm|S.emj0|S.emj1|S.emj10|S.emj11|S.emj12|S.emj13|S.emj14|S.emj15|S.emj16|S.emj17|S.emj18|S.emj19|S.emj2|S.emj20|S.emj21|S.emj22|S.emj23|S.emj24|S.emj25|S.emj26|S.emj27|S.emj28|S.emj29|S.emj3|S.emj30|S.emj31|S.emj32|S.emj33|S.emj34|S.emj35|S.emj36|S.emj37|S.emj38|S.emj39|S.emj4|S.emj40|S.emj41|S.emj42|S.emj43|S.emj44|S.emj45|S.emj46|S.emj47|S.emj48|S.emj49|S.emj5|S.emj50|S.emj51|S.emj52|S.emj53|S.emj54|S.emj55|S.emj56|S.emj57|S.emj58|S.emj59|S.emj6|S.emj7|S.emj8|S.emj9|S.sh|TE.rt|TE.to|UD.sz|V.FB|V.H|V.H.L|V.W|V.W.L|V.X|V.X.L|V.Y|V.Y.L|V.bh|V.bh.L|V.bm|V.bm.L|V.brh|V.brh.L|V.co0|V.co1|V.co10|V.co11|V.co12|V.co13|V.co14|V.co15|V.co16|V.co17|V.co18|V.co2|V.co3|V.co4|V.co5|V.co6|V.co7|V.co8|V.co9|V.ds|V.dt|V.fd|V.fs|V.fs.L|V.mt|V.sm|V.sm.L|V.tm|V.tm.L|Zh|Zh.cj|Zh.fws|Zh.gl|Zh.hw|Zh.hz|Zh.hz1|Zh.jl|Zh.jt|Zh.mh|Zh.sy|Zh.ty|abt|koh|lay|lc|lg|lo|lo.Lin|loain|loin|mbs|modern_app_lang|modern_cb_keep_permanent|modern_cb_limit|modern_cb_unlimited|modern_gboard_layout|modern_hide_change_popup|modern_inv_active|modern_inv_saved_0|modern_inv_saved_1|modern_inv_saved_10|modern_inv_saved_11|modern_inv_saved_12|modern_inv_saved_13|modern_inv_saved_14|modern_inv_saved_15|modern_inv_saved_16|modern_inv_saved_17|modern_inv_saved_18|modern_inv_saved_2|modern_inv_saved_4|modern_inv_saved_5|modern_inv_saved_6|modern_inv_saved_8|modern_keep_open_autofill|modern_key_shape|modern_log_crash_only|modern_save_clip_to_ud|modern_theme_idx|myzw|sh|wp|modern_custom_color|V.fd.L|gok_fd_split|"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_yes

    const-string v1, "(V\\.co|S\\.emj|K\\.gs|modern_inv_saved_)[0-9]{1,2}|(K\\.ra|K\\.sc|E\\.ine|Zh\\.mh)[0-9]|lo[a-z]{2,3}|lo\\.L[a-z]{2,3}|DIYs\\.[a-z]{2,3}|DIYs\\.\\.L[a-z]{2,3}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_no

    :cond_yes
    const/4 v0, 0x1

    :cond_no
    return v0
.end method

# item10: confirmation dialog before any imported settings are applied.
# Cancel/dismiss applies nothing. Fail closed if the dialog cannot show.
.method private showImportConfirm(Landroid/net/Uri;Z)V
    .locals 4

    invoke-virtual {p0}, Lkl/ime/oh/IESet;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_ret0

    invoke-virtual {p0}, Lkl/ime/oh/IESet;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_ok

    :cond_ret0
    return-void

    :cond_ok
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Import settings"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    if-eqz p2, :cond_msg_editor

    const-string v2, "Apply settings from this file? Current settings will be overwritten. Unknown keys will be ignored."

    goto :goto_msg

    :cond_msg_editor
    const-string v2, "Apply these settings? Current settings will be overwritten. Unknown keys will be ignored."

    :goto_msg
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lkl/ime/oh/IESet$3;

    invoke-direct {v1, p0, p1, p2}, Lkl/ime/oh/IESet$3;-><init>(Lkl/ime/oh/IESet;Landroid/net/Uri;Z)V

    const v2, 0x104000a

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v2, 0x1040000

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    if-eqz p2, :cond_show

    new-instance v1, Lkl/ime/oh/IESet$1;

    invoke-direct {v1, p0}, Lkl/ime/oh/IESet$1;-><init>(Lkl/ime/oh/IESet;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    :cond_show
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v2}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    if-eqz p2, :cond_ret

    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V

    :cond_ret
    return-void
.end method

.method confirmImportFile(Landroid/net/Uri;)V
    .locals 0

    if-eqz p1, :cond_fin

    invoke-direct {p0, p1}, Lkl/ime/oh/IESet;->imc(Landroid/net/Uri;)V

    :cond_fin
    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V

    return-void
.end method

.method confirmEditorSave()V
    .locals 2

    :try_start_0
    invoke-direct {p0}, Lkl/ime/oh/IESet;->parse()V

    invoke-virtual {p0}, Lkl/ime/oh/IESet;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "Invalid settings"

    invoke-static {p0, v1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lkl/ime/oh/M;->l(Ljava/lang/Throwable;)V

    return-void
.end method

# virtual methods
.method protected fn()Ljava/lang/String;
    .locals 2

    .line 512
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lkl/ime/oh/IE;->fn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lkl/ime/oh/IESet;->ext:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 31
    invoke-super {p0, p1}, Lkl/ime/oh/IE;->onCreate(Landroid/os/Bundle;)V

    # R5: edge-to-edge system-bar insets (Android 15+)
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->gokApplySystemBarInsets(Landroid/app/Activity;)V

    .line 32
    invoke-virtual {p0}, Lkl/ime/oh/IESet;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 33
    invoke-direct {p0, p1}, Lkl/ime/oh/IESet;->hi(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 36
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v0, "thm"

    .line 37
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    const-string v0, ".theme"

    goto :goto_1

    :cond_2
    const-string v0, ".settings"

    :goto_1
    iput-object v0, p0, Lkl/ime/oh/IESet;->ext:Ljava/lang/String;

    .line 39
    invoke-static {p1, p0}, Lkl/ime/oh/IESet;->stg(ZLandroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkl/ime/oh/IESet;->s:Ljava/lang/String;

    .line 40
    invoke-virtual {p0}, Lkl/ime/oh/IESet;->s()V

    return-void
.end method

.method public onSave()V
    .locals 2

    # item10: confirm before applying editor/pasted settings
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lkl/ime/oh/IESet;->showImportConfirm(Landroid/net/Uri;Z)V

    return-void
.end method
