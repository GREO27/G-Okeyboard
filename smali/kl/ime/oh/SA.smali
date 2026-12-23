.class public final Lkl/ime/oh/SA;
.super Landroid/preference/PreferenceActivity;
.source "SA.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lkl/ime/oh/SA;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lkl/ime/oh/SA;->tr()V

    return-void
.end method

.method private rm(Ljava/lang/String;Landroid/preference/PreferenceGroup;)V
    .locals 0

    .line 285
    invoke-virtual {p0, p1}, Lkl/ime/oh/SA;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    .line 286
    invoke-virtual {p2, p1}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    return-void
.end method

.method private ss()V
    .locals 9

    .line 232
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    if-eqz v0, :cond_4

    .line 233
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_0

    .line 234
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    const/4 v1, 0x0

    iput-object v1, v0, Lkl/ime/oh/I;->pn:Ljava/lang/String;

    .line 236
    :cond_0
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v0}, Lkl/ime/oh/S;->gsd()Ljava/lang/String;

    move-result-object v0

    .line 238
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    const/16 v3, 0x20

    .line 239
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const-string v4, "C.p"

    .line 237
    invoke-direct {p0, v4, v0}, Lkl/ime/oh/SA;->ss(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v4, "[W.LEFT][REDO][\u00e3\u2192a][UNDO][W.RIGHT]\n[TRANSLATE][PASTE][UP][COPY][CUT]\n[TAB][LEFT][ALL][RIGHT][WDEL]\n[SHIFT][HOME][DOWN][END][DEL]\n[LOCK][PGUP][SPACE][PGDN][ENTER]"

    const-string v5, "L.ed1"

    invoke-virtual {v0, v5, v4}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v5, v0}, Lkl/ime/oh/SA;->ss(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v4, "=123/[4D:$    \u00a3\u00a5\u20ac\u20b9][Del]\n*456#[4D:%     \u2030 \u2031](\n+789[4D:- [MC:am] [MC:pm]][4D::    @\u2109;\u2103])\n[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]"

    const-string v5, "L.123"

    invoke-virtual {v0, v5, v4}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v5, v0}, Lkl/ime/oh/SA;->ss(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v4, "v+\u00b4=\u01d8\n:+.=\ud83d\ude36\ne+\u02dc=\u1ebd\ny+\u02dc=\u1ef9"

    const-string v5, "MDFR"

    invoke-virtual {v0, v5, v4}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v5, v0}, Lkl/ime/oh/SA;->ss(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v4, "[ESC][F1][F2][F3][INFO][APP:com.android.settings]\n[TAB][F4][F5][F6][MC:[CTRL]c:^C][MC:{{dd MMMM yyyy}} :date]\n[CAPS][F7][F8][F9][SYSRQ][MC:{{HH.mm}} :time]\n[INSERT][F10][F11][F12][SCRLCK][MC:find -iname :find]\n[Lock][CTRL][SPACE][ALT][NUMLCK][ENTER]"

    const-string v5, "L.FN"

    invoke-virtual {v0, v5, v4}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v5, v0}, Lkl/ime/oh/SA;->ss(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v4, "[LANGS][IME][LAYOUTS]\n[LANG:04][LANG:en][LAYOUT:04]\n[LANG:03][LANG:06][LAYOUT:03]\n[LANG:02][LANG:05][LAYOUT:02]\n[LANG:01][LANG:00][LAYOUT:01]"

    const-string v5, "L.lang"

    invoke-virtual {v0, v5, v4}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v5, v0}, Lkl/ime/oh/SA;->ss(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    sget-object v0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const-string v4, "[EMJ:36][EMJ:01][EMJ:02][EMJ:03][EMJ:04][EMJ:05][EMJ:06][EMJ:07][EMJ:08]\n[EMJ:09][EMJ:10][EMJ:11][EMJ:12][EMJ:13][EMJ:14][EMJ:15][EMJ:16][EMJ:17]\n[EMJ:18][EMJ:19][EMJ:20][EMJ:21][EMJ:22][EMJ:23][EMJ:24][EMJ:25][EMJ:26]\n[EMJ:27][EMJ:28][EMJ:29][EMJ:30][EMJ:31][EMJ:32][EMJ:33][EMJ:34][EMJ:35]\n[LOCK][EMJ:00][SPACE][][DEL][ENTER]"

    const-string v5, "L.emj"

    invoke-virtual {v0, v5, v4}, Lkl/ime/oh/S;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v5, v0}, Lkl/ime/oh/SA;->ss(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    invoke-static {}, Lkl/ime/oh/M;->jb()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/oh/E;->e1:[[Ljava/lang/String;

    array-length v0, v0

    goto :goto_0

    :cond_1
    const/16 v0, 0x9

    :goto_0
    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_4

    .line 249
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "S.emj"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 251
    sget-object v6, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v6, v5}, Lkl/ime/oh/S;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3

    const/16 v7, 0x32

    .line 253
    invoke-virtual {v6, v1, v7}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    if-lez v7, :cond_2

    .line 255
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "..."

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 256
    :cond_2
    invoke-virtual {v6, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    .line 257
    invoke-direct {p0, v5, v6}, Lkl/ime/oh/SA;->ss(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const-string v6, ""

    .line 259
    invoke-direct {p0, v5, v6}, Lkl/ime/oh/SA;->ss(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method private ss(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 271
    :try_start_0
    invoke-virtual {p0, p1}, Lkl/ime/oh/SA;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 272
    invoke-virtual {v0, p2}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 274
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ss s="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " s2="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lkl/ime/oh/M;->lw:Ljava/lang/String;

    .line 275
    invoke-static {v0}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private tr()V
    .locals 1

    .line 173
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {v0, p0}, Lkl/ime/oh/K;->tr(Landroid/content/Context;)V

    return-void
.end method

.method private us1(Ljava/lang/String;I)V
    .locals 1

    .line 369
    :try_start_0
    invoke-virtual {p0, p1}, Lkl/ime/oh/SA;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/ListPreference;

    .line 370
    invoke-virtual {p0}, Lkl/ime/oh/SA;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    .line 371
    invoke-virtual {p1}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 370
    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v0

    aget-object p2, p2, v0

    invoke-virtual {p1, p2}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->handleBackPressed(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "V.dt"

    .line 46
    :try_start_0
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    if-nez v1, :cond_0

    new-instance v1, Lkl/ime/oh/S;

    invoke-direct {v1, p0}, Lkl/ime/oh/S;-><init>(Landroid/content/Context;)V

    sput-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    .line 47
    :cond_0
    sget-object v1, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lkl/ime/oh/S;->g(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    const v1, 0x103012b

    goto :goto_0

    :cond_1
    const v1, 0x1030128

    :goto_0
    invoke-virtual {p0, v1}, Lkl/ime/oh/SA;->setTheme(I)V

    .line 50
    invoke-virtual {p0}, Lkl/ime/oh/SA;->getListView()Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setLayoutDirection(I)V

    .line 53
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    # R5: edge-to-edge system-bar insets (Android 15+)
    invoke-static {p0}, Lkl/ime/go/ImeNavColor;->gokApplySystemBarInsets(Landroid/app/Activity;)V

    # Item 6: predictive back (API 33+ callback, guarded inside)
    invoke-static {p0}, Lkl/ime/go/PredictiveBack;->register(Landroid/app/Activity;)V

    .line 54
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-nez p1, :cond_2

    .line 55
    sget p1, Lkl/ime/oh/R$string;->se:I

    invoke-static {p0, p1}, Lkl/ime/oh/M;->msg(Landroid/content/Context;I)V

    .line 57
    invoke-static {p0}, Lkl/ime/oh/M;->en(Landroid/content/Context;)V

    .line 59
    invoke-virtual {p0}, Lkl/ime/oh/SA;->finish()V

    return-void

    .line 62
    :cond_2
    sget p1, Lkl/ime/oh/R$xml;->prefs:I

    invoke-virtual {p0, p1}, Lkl/ime/oh/SA;->addPreferencesFromResource(I)V

    const-string p1, "Main"

    .line 63
    invoke-virtual {p0, p1}, Lkl/ime/oh/SA;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/PreferenceScreen;

    const-string v1, "lg"

    .line 64
    invoke-virtual {p1, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 66
    new-instance v2, Lkl/ime/oh/SA$1;

    invoke-direct {v2, p0}, Lkl/ime/oh/SA$1;-><init>(Lkl/ime/oh/SA;)V

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    const-string v1, "lo"

    .line 76
    invoke-virtual {p1, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 77
    new-instance v2, Lkl/ime/oh/SA$2;

    invoke-direct {v2, p0}, Lkl/ime/oh/SA$2;-><init>(Lkl/ime/oh/SA;)V

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 93
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    if-eqz v1, :cond_3

    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    iget v1, v1, Lkl/ime/oh/L;->zt:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_4

    :cond_3
    const-string v1, "Zh"

    .line 94
    invoke-direct {p0, v1, p1}, Lkl/ime/oh/SA;->rm(Ljava/lang/String;Landroid/preference/PreferenceGroup;)V

    .line 96
    :cond_4
    sget-object v1, Lkl/ime/oh/M;->lc:Lkl/ime/oh/LC;

    if-eqz v1, :cond_5

    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    sget-object v1, Lkl/ime/oh/L;->s:[Ljava/lang/CharSequence;

    sget-object v2, Lkl/ime/oh/L;->sJa:[Ljava/lang/CharSequence;

    if-eq v1, v2, :cond_6

    :cond_5
    const-string v1, "Ja"

    .line 97
    invoke-direct {p0, v1, p1}, Lkl/ime/oh/SA;->rm(Ljava/lang/String;Landroid/preference/PreferenceGroup;)V

    .line 99
    :cond_6
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v1, :cond_7

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v1}, Lkl/ime/oh/I;->cm()Z

    move-result v1

    if-eqz v1, :cond_8

    :cond_7
    const-string v1, "mbs"

    .line 101
    invoke-direct {p0, v1, p1}, Lkl/ime/oh/SA;->rm(Ljava/lang/String;Landroid/preference/PreferenceGroup;)V

    .line 104
    :cond_8
    invoke-static {}, Lkl/ime/oh/M;->jb()Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v1, "Sy2"

    goto :goto_1

    :cond_9
    const-string v1, "Sy1"

    :goto_1
    const-string v2, "lay"

    invoke-virtual {p1, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    check-cast v2, Landroid/preference/PreferenceGroup;

    invoke-direct {p0, v1, v2}, Lkl/ime/oh/SA;->rm(Ljava/lang/String;Landroid/preference/PreferenceGroup;)V

    .line 106
    invoke-direct {p0}, Lkl/ime/oh/SA;->ss()V

    const-string v1, "abt"

    .line 108
    invoke-virtual {p1, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 109
    new-instance v2, Lkl/ime/oh/SA$3;

    invoke-direct {v2, p0}, Lkl/ime/oh/SA$3;-><init>(Lkl/ime/oh/SA;)V

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    const-string v1, "wp"

    .line 115
    invoke-virtual {p1, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 116
    new-instance v2, Lkl/ime/oh/SA$4;

    invoke-direct {v2, p0}, Lkl/ime/oh/SA$4;-><init>(Lkl/ime/oh/SA;)V

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    const-string v1, "sh"

    .line 122
    invoke-virtual {p1, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 123
    new-instance v2, Lkl/ime/oh/SA$5;

    invoke-direct {v2, p0}, Lkl/ime/oh/SA$5;-><init>(Lkl/ime/oh/SA;)V

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    const-string v1, "I.trn"

    .line 138
    invoke-virtual {p1, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/PreferenceScreen;

    .line 139
    new-instance v2, Lkl/ime/oh/SA$6;

    invoke-direct {v2, p0}, Lkl/ime/oh/SA$6;-><init>(Lkl/ime/oh/SA;)V

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 145
    invoke-virtual {p1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    .line 146
    new-instance v0, Lkl/ime/oh/SA$7;

    invoke-direct {v0, p0}, Lkl/ime/oh/SA$7;-><init>(Lkl/ime/oh/SA;)V

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 157
    invoke-virtual {p0}, Lkl/ime/oh/SA;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/preference/PreferenceManager;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p1

    .line 158
    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const/4 p1, 0x2

    .line 160
    invoke-virtual {p0, p1}, Lkl/ime/oh/SA;->setSelection(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 165
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 166
    invoke-static {p1}, Lkl/ime/oh/M;->err(Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 318
    invoke-virtual {p0}, Lkl/ime/oh/SA;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/preference/PreferenceManager;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 319
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 320
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 291
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    invoke-static {p0}, Lkl/ime/go/ModernKit;->styleBasePreferenceActivity(Landroid/preference/PreferenceActivity;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 324
    invoke-direct {p0}, Lkl/ime/oh/SA;->ss()V

    return-void
.end method
