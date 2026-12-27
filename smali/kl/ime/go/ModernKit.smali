.class public Lkl/ime/go/ModernKit;
.super Ljava/lang/Object;
.source "ModernKit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkl/ime/go/ModernKit$IntConsumer;
    }
.end annotation


# static fields
.field private static final CLIP_DELIMITER:Ljava/lang/String; = "\n\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\n"

.field private static final DIY_GREO_JSON:Ljava/lang/String; = "{\"title\":\"G\'Okeyboard\",\"onScreen\":{\"main\":[\"[LEFT]1234567890[RIGHT]\",\"qwertyuiop\",\"asdfghjkl\",\"[SHIFT]zxcvbnm[DEL]\",\"[TOOL][ALTGR:,][MC:[CTRL]:\u2328][SPACE][][][][SYM:.][ENTER]\"],\"sym\":[\"\u00a3\u00a5\u20ac$%^&*()\u2116\u00f7\u221a\",\"~`{}\\\\_-=|+\u00a7\u2237\u2020\",\"@[]#\u00b1/\u00f7\'\\\"\u00ab\u00bb\u2014\u2021\",\"\u2026<>!;:?\u2039\u203a.,\",\"[LOCK][EMJ:00] [SPACE][][][SYM:.][DEL][ENTER]\"],\"altGr\":[\"\\\"\u00af`\u02c7\u00b4\u00a8\u02d9\u02da\u00b8\ufe50\u02db\u02d8\u02dc\u02c6\",\"\u00e9\u0259\u03a9\u0153\u00f8\u03c0\u00e6\u00df\u00f0\",\"\u0192\u00aa\u00ba\u0138\u0292\u00e7\u00fe\u014b\u00b5\",\"\u00d7\u2015\u2211\u00ae\u2020\u2022\u00b7\u2202\u00a9\",\"\u2206\u2260\u221e\u2248\u222b\u2264\u2265\u2122\u2120\",\"[LOCK][SHIFT][ALTGR:,][SPACE][][][SYM:.][DEL][ENTER]\"],\"num\":[\"[LEFT] [PASTE][ALL][COPY] [RIGHT]\",\"\u221a=123/[Del]\",\"-*456#(\",\"%+789\u00b1)\",\"[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]\"],\"shifted\":[\"[LEFT]1234567890[RIGHT]\",\"QWERTYUIOP\",\"ASDFGHJKL\",\"[SHIFT]ZXCVBNM[DEL]\",\"[TOOL][ALTGR:,][123][SPACE][][][][SYM:.][ENTER]\"]}}"

.field private static final GBOARD_4ROW_JSON:Ljava/lang/String; = ""

.field private static final GBOARD_THEMES:[[I

.field private static final GREO_THEME_COLORS:[I

.field private static final LOG_LOCK:Ljava/lang/Object;

.field private static final MAX_LOG_BYTES:J = 0x80000L

.field public static final PREF_APP_LANG:Ljava/lang/String; = "modern_app_lang"

.field public static final PREF_CLIPBOARD_DATA:Ljava/lang/String; = "modern_clipboard_history_v1"

.field public static final PREF_CLIPBOARD_KEEP:Ljava/lang/String; = "modern_cb_keep_permanent"

.field public static final PREF_CLIPBOARD_LIMIT:Ljava/lang/String; = "modern_cb_limit"

.field private static final PREF_CLIPBOARD_STORE:Ljava/lang/String; = "greo_clipboard_store"

.field public static final PREF_CLIPBOARD_UNLIMITED:Ljava/lang/String; = "modern_cb_unlimited"

.field public static final PREF_HIDE_CHANGE_POPUP:Ljava/lang/String; = "modern_hide_change_popup"

.field public static final PREF_INIT:Ljava/lang/String; = "modern_init_greo_v4"

.field public static final PREF_KEEP_OPEN_AUTOFILL:Ljava/lang/String; = "modern_keep_open_autofill"

.field public static final PREF_KEY_SHAPE:Ljava/lang/String; = "modern_key_shape"

.field public static final PREF_LAYOUT:Ljava/lang/String; = "modern_gboard_layout"

.field public static final PREF_SAVE_CLIP_TO_UD:Ljava/lang/String; = "modern_save_clip_to_ud"

.field public static final PREF_THEME:Ljava/lang/String; = "modern_theme_idx"

.field public static final THEME_AMOLED:I = 0x3

.field public static final THEME_GBOARD_BLUE:I = 0x2

.field public static final THEME_GBOARD_DARK:I = 0x1

.field public static final THEME_GBOARD_LIGHT:I = 0x0

.field public static final THEME_GREO_DEFAULT:I = 0x5

.field public static final THEME_MATERIAL_YOU:I = 0x4

.field public static final THEME_MATERIAL_YOU_DARK:I = 0x7

.field public static final THEME_MATERIAL_YOU_LIGHT:I = 0x6

.field private static final TRIM_LOG_BYTES:J = 0x40000L

.field private static sAppContext:Landroid/content/Context;

.field private static volatile sApplyingCustomLayout:Z

.field private static sAutofillRequestSeq:I

.field private static sAutofillRow:Landroid/widget/LinearLayout;

.field private static sAutofillScroll:Landroid/widget/HorizontalScrollView;

.field private static final sClearAutofillRunnable:Ljava/lang/Runnable;

.field private static sCrashHandlerInstalled:Z

.field private static volatile sIgnoreNextClipText:Ljava/lang/String;

.field private static volatile sIgnoreNextClipUntil:J

.field private static sLastHomeDarkMode:Ljava/lang/Boolean;

.field private static sLastClipboardJson:Ljava/lang/String;





.field public static sInputWrapper:Landroid/view/View;

.field private static sHandleDrag:Z

.field private static sHandleLastX:F

.field private static sHandleLastY:F

.field private static final sMainHandler:Landroid/os/Handler;

.field private static final sShadowPaint:Landroid/graphics/Paint;

.field private static sStorageDir:Ljava/io/File;

.field private static final sTmpRect:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 117
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lkl/ime/go/ModernKit;->LOG_LOCK:Ljava/lang/Object;

    .line 118
    const-wide/16 v0, 0x0

    sput-wide v0, Lkl/ime/go/ModernKit;->sIgnoreNextClipUntil:J

    .line 119
    const/4 v0, 0x0

    sput-object v0, Lkl/ime/go/ModernKit;->sIgnoreNextClipText:Ljava/lang/String;

    .line 125
    const/4 v1, 0x0

    sput-boolean v1, Lkl/ime/go/ModernKit;->sCrashHandlerInstalled:Z

    .line 126
    sput-object v0, Lkl/ime/go/ModernKit;->sLastHomeDarkMode:Ljava/lang/Boolean;

    .line 130
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lkl/ime/go/ModernKit;->sMainHandler:Landroid/os/Handler;

    .line 131
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkl/ime/go/ModernKit;->sShadowPaint:Landroid/graphics/Paint;

    .line 132
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lkl/ime/go/ModernKit;->sTmpRect:Landroid/graphics/RectF;

    .line 133
    sput v1, Lkl/ime/go/ModernKit;->sAutofillRequestSeq:I

    .line 135
    new-instance v0, Lkl/ime/go/ModernKit$1;

    invoke-direct {v0}, Lkl/ime/go/ModernKit$1;-><init>()V

    sput-object v0, Lkl/ime/go/ModernKit;->sClearAutofillRunnable:Ljava/lang/Runnable;

    .line 143
    const/16 v0, 0x13

    new-array v3, v0, [I

    fill-array-data v3, :array_0

    sput-object v3, Lkl/ime/go/ModernKit;->GREO_THEME_COLORS:[I

    .line 166
    new-array v3, v0, [I

    fill-array-data v3, :array_1

    new-array v4, v0, [I

    fill-array-data v4, :array_2

    new-array v5, v0, [I

    fill-array-data v5, :array_3

    new-array v0, v0, [I

    fill-array-data v0, :array_4

    const/4 v6, 0x4

    new-array v6, v6, [[I

    aput-object v3, v6, v1

    aput-object v4, v6, v2

    const/4 v2, 0x2

    aput-object v5, v6, v2

    const/4 v2, 0x3

    aput-object v0, v6, v2

    sput-object v6, Lkl/ime/go/ModernKit;->GBOARD_THEMES:[[I

    .line 1084
    sput-boolean v1, Lkl/ime/go/ModernKit;->sApplyingCustomLayout:Z

    return-void

    nop

    :array_0
    .array-data 4
        0x72000000
        -0x33cacacb    # -4.7502548E7f
        -0x101011
        -0x33cacacb    # -4.7502548E7f
        -0xff0001
        0x7f00ffff
        0xffffff
        0xffffff
        -0x1
        0x0
        0x70000000
        -0x1
        0x111111
        -0xff0001
        -0xff0001
        -0x1
        -0xeeffec
        -0x368f8f90    # -984839.0f
        -0x5a5a58
    .end array-data

    :array_1
    .array-data 4
        -0x13100c
        -0x1
        -0xe0e0e1
        -0x2c1c03
        -0xe0e0e1
        -0xf4a830
        0x26000000
        0x0
        0x22000000
        0x0
        -0x1
        -0xe0e0e1
        -0x13100c
        -0xe0e0e1
        -0xa09c98
        -0xa09c98
        -0x1
        -0xa09c98
        -0xf4a830
    .end array-data

    :array_2
    .array-data 4
        -0xdbdad8
        -0xc4c2bf
        -0x1c1c1d
        -0xd0cecb
        -0x3b383b
        -0x573806
        0x45000000    # 2048.0f
        0x0
        0x35000000
        0x0
        -0xb3b0ac
        -0x1
        -0xdbdad8
        -0x1c1c1d
        -0x463f39
        -0x463f39
        -0xc4c2bf
        -0x655f5a
        -0x573806
    .end array-data

    :array_3
    .array-data 4
        -0x170f02
        -0x1
        -0xe8b15a
        -0x2d1c04
        -0xe8b15a
        -0xe58c18
        0x241a73e8
        0x0
        0x201a73e8
        0x0
        -0x1
        -0xe58c18
        -0x170f02
        -0xe8b15a
        -0xa09c98
        -0xa09c98
        -0x1
        -0xe58c18
        -0xe58c18
    .end array-data

    :array_4
    .array-data 4
        -0x1000000
        -0xe1e0de
        -0x1
        -0xedecea
        -0x423e3a
        -0x754b08
        0x40000000    # 2.0f
        0x0
        0x30000000
        0x0
        -0xd7d5d2
        -0x1
        -0x1000000
        -0x1
        -0x463f39
        -0x463f39
        -0xe1e0de
        -0x655f5a
        -0x754b08
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyGboardLayout(Landroid/content/Context;Z)V
    .locals 2

    .line 1073
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 1074
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    const-string v1, "modern_gboard_layout"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1075
    sget-object p0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    if-eqz p0, :cond_1

    .line 1076
    invoke-static {p1}, Lkl/ime/go/ModernKit;->applyGboardLayoutInternal(Z)V

    .line 1077
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz p0, :cond_1

    .line 1078
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->iv()V

    .line 1081
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applyGboardLayout diy="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LAYOUT"

    invoke-static {p1, p0}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 1082
    return-void
.end method

.method public static applyGboardLayoutInternal(Z)V
    .locals 3

    .line 1087
    sget-object v0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    if-nez v0, :cond_0

    return-void

    .line 1088
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lkl/ime/go/ModernKit;->sApplyingCustomLayout:Z

    .line 1090
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    :try_start_0
    const-string p0, "{\"title\":\"G\'Okeyboard\",\"onScreen\":{\"main\":[\"[LEFT]1234567890[RIGHT]\",\"qwertyuiop\",\"asdfghjkl\",\"[SHIFT]zxcvbnm[DEL]\",\"[TOOL][ALTGR:,][MC:[CTRL]:\u2328][SPACE][][][][SYM:.][ENTER]\"],\"sym\":[\"\u00a3\u00a5\u20ac$%^&*()\u2116\u00f7\u221a\",\"~`{}\\\\_-=|+\u00a7\u2237\u2020\",\"@[]#\u00b1/\u00f7\'\\\"\u00ab\u00bb\u2014\u2021\",\"\u2026<>!;:?\u2039\u203a.,\",\"[LOCK][EMJ:00] [SPACE][][][SYM:.][DEL][ENTER]\"],\"altGr\":[\"\\\"\u00af`\u02c7\u00b4\u00a8\u02d9\u02da\u00b8\ufe50\u02db\u02d8\u02dc\u02c6\",\"\u00e9\u0259\u03a9\u0153\u00f8\u03c0\u00e6\u00df\u00f0\",\"\u0192\u00aa\u00ba\u0138\u0292\u00e7\u00fe\u014b\u00b5\",\"\u00d7\u2015\u2211\u00ae\u2020\u2022\u00b7\u2202\u00a9\",\"\u2206\u2260\u221e\u2248\u222b\u2264\u2265\u2122\u2120\",\"[LOCK][SHIFT][ALTGR:,][SPACE][][][SYM:.][DEL][ENTER]\"],\"num\":[\"[LEFT] [PASTE][ALL][COPY] [RIGHT]\",\"\u221a=123/[Del]\",\"-*456#(\",\"%+789\u00b1)\",\"[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]\"],\"shifted\":[\"[LEFT]1234567890[RIGHT]\",\"QWERTYUIOP\",\"ASDFGHJKL\",\"[SHIFT]ZXCVBNM[DEL]\",\"[TOOL][ALTGR:,][123][SPACE][][][][SYM:.][ENTER]\"]}}"

    goto :goto_0

    :cond_1
    const-string p0, ""

    .line 1091
    :goto_0
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {v1, p0}, Lkl/ime/oh/L;->parse(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1095
    :goto_1
    sput-boolean v0, Lkl/ime/go/ModernKit;->sApplyingCustomLayout:Z

    .line 1096
    goto :goto_2

    .line 1092
    :catchall_0
    move-exception p0

    .line 1093
    :try_start_1
    const-string v1, "LAYOUT"

    const-string v2, "applyGboardLayoutInternal error"

    invoke-static {v1, v2, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 1097
    :goto_2
    return-void

    .line 1095
    :catchall_1
    move-exception p0

    sput-boolean v0, Lkl/ime/go/ModernKit;->sApplyingCustomLayout:Z

    .line 1096
    throw p0
.end method

.method public static applyKeyShape(Landroid/content/Context;Z)V
    .locals 5

    .line 1042
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 1043
    const/high16 v0, 0x41280000    # 10.5f

    if-eqz p1, :cond_0

    const/high16 v1, 0x41280000    # 10.5f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x40900000    # 4.5f

    .line 1044
    :goto_0
    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const v0, 0x40900000    # 4.5f

    .line 1045
    :goto_1
    if-eqz p1, :cond_2

    const/16 v2, 0xc

    goto :goto_2

    :cond_2
    const/16 v2, 0xa

    .line 1046
    :goto_2
    if-eqz p1, :cond_3

    const/16 v3, 0x18

    goto :goto_3

    :cond_3
    const/16 v3, 0x11

    .line 1048
    :goto_3
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 1049
    const-string v4, "modern_key_shape"

    invoke-interface {p0, v4, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1050
    const-string v4, "K.rx"

    invoke-interface {p0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 1051
    const-string v4, "K.rxl"

    invoke-interface {p0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 1052
    const-string v4, "K.rxL"

    invoke-interface {p0, v4, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 1053
    const-string v4, "K.rx.L"

    invoke-interface {p0, v4, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 1054
    .line 1058
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1060
    sget-object p0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz p0, :cond_4

    .line 1061
    sget-object p0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iput v1, p0, Lkl/ime/oh/K;->rx:F

    .line 1062
    .line 1065
    :cond_4
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz p0, :cond_5

    .line 1066
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->us()V

    .line 1068
    :cond_5
    invoke-static {}, Lkl/ime/go/ModernKit;->liveRefresh()V

    .line 1069
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applyKeyShape rounded="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LAYOUT"

    invoke-static {p1, p0}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 1070
    return-void
.end method

.method public static applyTheme(Landroid/content/Context;I)V
    .locals 7

    .line 998
    const/4 v0, 0x7

    const/4 v1, 0x5

    if-ltz p1, :cond_0

    if-le p1, v0, :cond_1

    :cond_0
    const/4 p1, 0x5

    .line 999
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, 0x30

    const/16 v3, 0x20

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v2, v3, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 1004
    :goto_0
    if-ne p1, v1, :cond_3

    .line 1005
    nop

    .line 1006
    sget-object v0, Lkl/ime/go/ModernKit;->GREO_THEME_COLORS:[I

    goto :goto_2

    .line 1007
    :cond_3
    const/4 v1, 0x4

    if-ne p1, v1, :cond_4

    .line 1008
    nop

    .line 1009
    invoke-static {p0, v2}, Lkl/ime/go/ModernKit;->resolveMaterialYouColors(Landroid/content/Context;Z)[I

    move-result-object v0

    move v4, v2

    goto :goto_2

    .line 1010
    :cond_4
    const/4 v1, 0x6

    if-ne p1, v1, :cond_5

    .line 1011
    nop

    .line 1012
    invoke-static {p0, v5}, Lkl/ime/go/ModernKit;->resolveMaterialYouColors(Landroid/content/Context;Z)[I

    move-result-object v0

    const/4 v4, 0x0

    goto :goto_2

    .line 1013
    :cond_5
    if-ne p1, v0, :cond_6

    .line 1014
    nop

    .line 1015
    invoke-static {p0, v4}, Lkl/ime/go/ModernKit;->resolveMaterialYouColors(Landroid/content/Context;Z)[I

    move-result-object v0

    goto :goto_2

    .line 1017
    :cond_6
    if-eq p1, v4, :cond_8

    const/4 v0, 0x3

    if-ne p1, v0, :cond_7

    goto :goto_1

    :cond_7
    const/4 v4, 0x0

    .line 1018
    :cond_8
    :goto_1
    sget-object v0, Lkl/ime/go/ModernKit;->GBOARD_THEMES:[[I

    aget-object v0, v0, p1

    .line 1021
    :goto_2
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1022
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1023
    const/4 v2, 0x0

    :goto_3
    array-length v3, v0

    if-ge v2, v3, :cond_9

    .line 1024
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "V.co"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aget v6, v0, v2

    invoke-interface {v1, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1023
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1026
    :cond_9
    const-string v2, "modern_theme_idx"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "modern_custom_color"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1027
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1029
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v1, :cond_b

    .line 1030
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    if-eqz v1, :cond_a

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    array-length v1, v1

    array-length v2, v0

    if-lt v1, v2, :cond_a

    .line 1031
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    array-length v2, v0

    invoke-static {v0, v5, v1, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_4

    .line 1033
    :cond_a
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, v1, Lkl/ime/oh/V;->co:[I

    .line 1035
    :goto_4
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    .line 1037
    :cond_b
    invoke-static {p0}, Lkl/ime/go/ModernKit;->updateAutofillBarColors(Landroid/content/Context;)V

    .line 1038
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applyTheme idx="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " isDark="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " (colors only)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "THEME"

    invoke-static {p1, p0}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 1039
    return-void
.end method

.method public static applyWindowSystemBars(Landroid/app/Activity;Z)V
    .locals 2

    .line 1388
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 1390
    :cond_0
    nop

    .line 1391
    :try_start_0
    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->getAppBgPage(Landroid/content/Context;Z)I

    move-result v0

    .line 1392
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 1393
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 1395
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_2

    .line 1396
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 1397
    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    .line 1398
    if-eqz p1, :cond_1

    .line 1399
    and-int/lit16 p1, v0, -0x2001

    goto :goto_0

    .line 1401
    :cond_1
    or-int/lit16 p1, v0, 0x2000

    .line 1403
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 1405
    :catchall_0
    move-exception p0

    :cond_2
    :goto_1
    nop

    .line 1406
    return-void

    .line 1388
    :cond_3
    :goto_2
    return-void
.end method

.method public static brightenRgb20(I)I
    .locals 4

    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    ushr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    mul-int/lit8 v1, v1, 0x78

    add-int/lit8 v1, v1, 0x32

    div-int/lit8 v1, v1, 0x64

    const/16 v2, 0xff

    if-le v1, v2, :cond_0

    const/16 v1, 0xff

    :cond_0
    ushr-int/lit8 v3, p0, 0x8

    and-int/lit16 v3, v3, 0xff

    mul-int/lit8 v3, v3, 0x78

    add-int/lit8 v3, v3, 0x32

    div-int/lit8 v3, v3, 0x64

    if-le v3, v2, :cond_1

    const/16 v3, 0xff

    :cond_1
    and-int/lit16 p0, p0, 0xff

    mul-int/lit8 p0, p0, 0x78

    add-int/lit8 p0, p0, 0x32

    div-int/lit8 p0, p0, 0x64

    if-le p0, v2, :cond_2

    const/16 p0, 0xff

    :cond_2
    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v0, v3

    or-int/2addr v0, p0

    return v0
.end method

.method public static clearAutofillBar()V
    .locals 2

    .line 1230
    sget-object v0, Lkl/ime/go/ModernKit;->sMainHandler:Landroid/os/Handler;

    sget-object v1, Lkl/ime/go/ModernKit;->sClearAutofillRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1231
    sget-object v0, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_0

    .line 1232
    sget-object v0, Lkl/ime/go/ModernKit;->sMainHandler:Landroid/os/Handler;

    new-instance v1, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda26;

    invoke-direct {v1}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda26;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1239
    :cond_0
    return-void
.end method

.method public static clearClipboardHistory()V
    .locals 3

    # item15: clear invalidates the persist cache, so copying the same
    # text again after a clear is written again
    const/4 v0, 0x0

    sput-object v0, Lkl/ime/go/ModernKit;->sLastClipboardJson:Ljava/lang/String;

    .line 907
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    goto :goto_0

    :cond_0
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 908
    :goto_0
    if-eqz v0, :cond_1

    .line 909
    invoke-static {v0}, Lkl/ime/go/ModernKit;->getClipboardPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 910
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 911
    const-string v2, "modern_clipboard_history_v1"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 912
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 913
    # 0.1.3: permanent clipboard on -> clear only the keyboard history,
    # keep the local clipboard.txt file untouched
    invoke-static {v0}, Lkl/ime/go/ModernKit;->gokIsClipboardUnlimited(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :gok013_keep_txt

    invoke-static {v0}, Lkl/ime/go/ModernKit;->gokDeleteClipboardTxt(Landroid/content/Context;)V

    :gok013_keep_txt

    .line 915
    :cond_1
    const-string v0, "CLIPBOARD"

    const-string v1, "clearClipboardHistory"

    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 916
    return-void
.end method

.method private static clearLogsFile(Landroid/content/Context;)V
    .locals 3

    .line 411
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getLogDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 412
    if-nez p0, :cond_0

    return-void

    .line 413
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "logs.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 414
    sget-object p0, Lkl/ime/go/ModernKit;->LOG_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 416
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 417
    new-array v0, v2, [B

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 418
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 419
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 420
    :try_start_1
    monitor-exit p0

    .line 421
    return-void

    .line 420
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0
.end method

.method public static createGoogleSearchIntent(Ljava/lang/CharSequence;)Landroid/content/Intent;
    .locals 8

    .line 484
    const-string v0, "query"

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    .line 485
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 486
    const-string v1, "Multiling+O+Keyboard"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 487
    const-string v1, "Multiling O Keyboard"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v1, 0x1

    .line 489
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "createGoogleSearchIntent default="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SEARCH"

    invoke-static {v4, v3}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    const-string v3, "android.intent.action.VIEW"

    const-string v5, "com.google.android.googlequicksearchbox"

    const-string v6, "android.intent.action.WEB_SEARCH"

    const/high16 v7, 0x10000000

    if-eqz v1, :cond_5

    .line 493
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_3

    .line 494
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 495
    if-eqz v0, :cond_3

    .line 496
    invoke-virtual {v0, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 497
    return-object v0

    .line 500
    :cond_3
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 501
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 502
    invoke-virtual {v0, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 503
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v1, :cond_4

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v1}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 504
    return-object v0

    .line 506
    :cond_4
    new-instance v0, Landroid/content/Intent;

    const-string v1, "https://www.google.com"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 507
    invoke-virtual {v0, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 508
    return-object v0

    .line 511
    :cond_5
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 512
    invoke-virtual {v1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 513
    invoke-virtual {v1, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 514
    invoke-virtual {v1, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 515
    sget-object v5, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v5, :cond_6

    sget-object v5, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v5}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 516
    return-object v1

    .line 518
    :cond_6
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 519
    invoke-virtual {v1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 520
    invoke-virtual {v1, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 521
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_7

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-virtual {v0}, Lkl/ime/oh/I;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_7

    .line 522
    return-object v1

    .line 526
    :cond_7
    goto :goto_3

    .line 524
    :catchall_0
    move-exception v0

    .line 525
    const-string v1, "Error creating Google Search intent"

    invoke-static {v4, v1, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 528
    :goto_3
    nop

    .line 530
    :try_start_1
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    .line 531
    :catchall_1
    move-exception v0

    :goto_4
    nop

    .line 532
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.google.com/search?q="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {v0, v3, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 533
    invoke-virtual {v0, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 534
    return-object v0
.end method

.method public static createInlineSuggestionsRequest(Landroid/content/Context;Landroid/os/Bundle;)Landroid/view/inputmethod/InlineSuggestionsRequest;
    .locals 5

    .line 1242
    const-string p1, "AUTOFILL"

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    invoke-static {p0}, Lkl/ime/go/ModernKit;->isKeepOpenOnAutofill(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1244
    :cond_0
    :try_start_0
    sget-object v0, Lkl/ime/go/ModernKit;->sMainHandler:Landroid/os/Handler;

    sget-object v1, Lkl/ime/go/ModernKit;->sClearAutofillRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1245
    new-instance v0, Landroid/util/Size;

    const/16 v1, 0x50

    invoke-static {p0, v1}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v3, 0x20

    invoke-static {p0, v3}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v0, v1, v3}, Landroid/util/Size;-><init>(II)V

    .line 1246
    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x118

    invoke-static {p0, v3}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x28

    invoke-static {p0, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {v1, v3, p0}, Landroid/util/Size;-><init>(II)V

    .line 1247
    new-instance p0, Landroid/widget/inline/InlinePresentationSpec$Builder;

    invoke-direct {p0, v0, v1}, Landroid/widget/inline/InlinePresentationSpec$Builder;-><init>(Landroid/util/Size;Landroid/util/Size;)V

    invoke-virtual {p0}, Landroid/widget/inline/InlinePresentationSpec$Builder;->build()Landroid/widget/inline/InlinePresentationSpec;

    move-result-object p0

    .line 1248
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1249
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1250
    const-string p0, "createInlineSuggestionsRequest"

    invoke-static {p1, p0}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 1251
    new-instance p0, Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;

    invoke-direct {p0, v0}, Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;-><init>(Ljava/util/List;)V

    .line 1252
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;->setMaxSuggestionCount(I)Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;

    move-result-object p0

    .line 1253
    invoke-virtual {p0}, Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;->build()Landroid/view/inputmethod/InlineSuggestionsRequest;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1251
    return-object p0

    .line 1254
    :catchall_0
    move-exception p0

    .line 1255
    const-string v0, "createInlineSuggestionsRequest error"

    invoke-static {p1, v0, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1256
    return-object v2

    .line 1242
    :cond_1
    :goto_0
    return-object v2
.end method

.method public static deleteLastClipboardItem()Z
    .locals 4

    .line 920
    const-string v0, "CLIPBOARD"

    :try_start_0
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;

    if-eqz v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;

    iget-object v1, v1, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-eqz v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;

    iget-object v1, v1, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 921
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;

    iget-object v1, v1, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 922
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;

    invoke-static {v1}, Lkl/ime/go/ModernKit;->persistClipboardList(Lkl/ime/oh/CM;)V

    .line 923
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v1, v1, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;

    iget-object v1, v1, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deleteLastClipboardItem remaining="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 924
    const/4 v0, 0x1

    return v0

    .line 928
    :cond_0
    goto :goto_0

    .line 926
    :catchall_0
    move-exception v1

    .line 927
    const-string v2, "deleteLastClipboardItem error"

    invoke-static {v0, v2, v1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 929
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public static dp(Landroid/content/Context;I)I
    .locals 1

    .line 2533
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static drawModernKey(Lkl/ime/oh/K;ILandroid/graphics/Canvas;FII)Z
    .locals 6

    .line 1151
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    iget-object v1, p0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    if-eqz v1, :cond_5

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 1152
    :cond_0
    const/high16 v1, -0x1000000

    and-int/2addr v1, p5

    if-nez v1, :cond_1

    return v0

    .line 1154
    :cond_1
    iget-object v0, p0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v1, p3

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 1156
    nop

    .line 1157
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    if-eqz v0, :cond_2

    .line 1158
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float v0, v0, v1

    goto :goto_0

    .line 1157
    :cond_2
    const/high16 v0, 0x40400000    # 3.0f

    .line 1160
    :goto_0
    sget-object v1, Lkl/ime/go/ModernKit;->sTmpRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v0

    iget-object v4, p0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v5, v0

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1161
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_3

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-boolean v0, v0, Lkl/ime/oh/V;->dt:Z

    if-eqz v0, :cond_3

    const/high16 v0, 0x55000000

    goto :goto_1

    :cond_3
    const/high16 v0, 0x24000000

    .line 1162
    :goto_1
    sget-object v1, Lkl/ime/go/ModernKit;->sShadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1163
    sget-object v0, Lkl/ime/go/ModernKit;->sTmpRect:Landroid/graphics/RectF;

    sget-object v1, Lkl/ime/go/ModernKit;->sShadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p2, v0, v1}, Lkl/ime/oh/K;->drr(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1165
    nop

    .line 1166
    const/16 v0, 0xa

    if-ne p4, v0, :cond_4

    sget-object p4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz p4, :cond_4

    sget-object p4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p4, p4, Lkl/ime/oh/V;->co:[I

    if-eqz p4, :cond_4

    sget-object p4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p4, p4, Lkl/ime/oh/V;->co:[I

    array-length p4, p4

    const/4 v0, 0x5

    if-le p4, v0, :cond_4

    const/4 p4, 0x2

    if-ne p1, p4, :cond_4

    .line 1167
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p1, p1, Lkl/ime/oh/V;->co:[I

    aget p5, p1, v0

    .line 1170
    :cond_4
    iget-object p1, p0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1171
    iget-object p1, p0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1172
    iget-object p1, p0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget-object p4, p0, Lkl/ime/oh/K;->p:Landroid/graphics/Paint;

    invoke-virtual {p0, p2, p1, p4}, Lkl/ime/oh/K;->drr(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1173
    iget-object p0, p0, Lkl/ime/oh/K;->r1:Landroid/graphics/RectF;

    iget p1, p0, Landroid/graphics/RectF;->right:F

    sub-float/2addr p1, p3

    iput p1, p0, Landroid/graphics/RectF;->right:F

    .line 1174
    const/4 p0, 0x1

    return p0

    .line 1151
    :cond_5
    :goto_2
    return v0
.end method

.method public static ensureFirstTimeDefaults(Landroid/content/Context;)V
    .locals 5

    .line 538
    invoke-static {p0}, Lkl/ime/go/ModernKit;->initContext(Landroid/content/Context;)V

    .line 539
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 540
    const-string v1, "modern_init_greo_v4"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 541
    # crash-guard ensureFirstTimeDefaults: a throw here kills the process
    :try_start_cg_ensure
    invoke-static {p0}, Lkl/ime/go/ModernKit;->resetAllToDefaults(Landroid/content/Context;)V

    # GOK: first install must actually apply Material You auto (idx 4),
    # not just store it while legacy V.co colors from defaults stay live.
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lkl/ime/go/ModernKit;->applyTheme(Landroid/content/Context;I)V
    :try_end_cg_ensure
    .catchall {:try_start_cg_ensure .. :try_end_cg_ensure} :cg_ensure_catch
    goto :cg_ensure_done
    :cg_ensure_catch
    move-exception v1
    const-string v2, "CONFIG"
    const-string v0, "ensureFirstTimeDefaults error"
    invoke-static {v2, v0, v1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :cg_ensure_done

    goto :goto_0

    .line 542
    :cond_0
    const-string v1, "modern_theme_idx"

    const/4 v2, 0x5

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    # 0.1.4d root cause: this re-applied Material You on every
    # entry and overwrote V.co0..18, so custom colors reverted
    # to default. Custom colors now win until a theme is picked.
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "modern_custom_color"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 543
    invoke-static {p0, v1}, Lkl/ime/go/ModernKit;->applyTheme(Landroid/content/Context;I)V

    .line 545
    :cond_1
    :goto_0
    # 0.1.4 R: the 0.1.4 migration aligned landscape Bottom Margin
    # 63 to the portrait value. Bottom margin feeds the keyboard
    # height (h = view height - margin), so that changed the bottom
    # row size and clipped it in the test page. Restore the previous
    # landscape values once: bm.L back to 63 when it still equals the
    # portrait value the migration wrote, brh.L back to 36 when the
    # dual-write slider overwrote it with the portrait value.
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "modern_bm_l_restore_014r"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :gok_bm_done

    const-string v1, "modern_bm_l_fix_014"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :gok_bm_mark

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v1, "V.bm.L"

    const/16 v3, 0x3f

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "V.bm"

    const/16 v4, 0x13

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v1, v3, :gok_brh_check

    const-string v1, "V.bm.L"

    const/16 v3, 0x3f

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    :gok_brh_check
    const-string v1, "V.brh.L"

    const/16 v3, 0x24

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "V.brh"

    const/16 v4, 0x28

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v1, v3, :gok_bm_apply

    const/16 v3, 0x24

    if-eq v1, v3, :gok_bm_apply

    const-string v1, "V.brh.L"

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    :gok_bm_apply
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :gok_bm_mark
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "modern_bm_l_restore_014r"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :gok_bm_done
    return-void
.end method

.method public static ensureStorageFiles(Landroid/content/Context;)V
    .locals 2

    .line 314
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getLogDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 315
    if-nez p0, :cond_0

    return-void

    .line 317
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "logs.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 322
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_2

    .line 323
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 325
    :catchall_0
    move-exception p0

    :cond_2
    :goto_0
    nop

    .line 326
    return-void
.end method

.method public static exportUserDictionaryFast(Landroid/content/Context;)Ljava/lang/String;
    .locals 12

    .line 2799
    const-string v0, "::"

    if-nez p0, :cond_0

    const-string p0, "MLK_UDic_Begin\nMLK_UDic_End\n"

    return-object p0

    .line 2800
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x1000

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 2801
    const-string v2, "MLK_UDic_Begin\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2802
    nop

    .line 2804
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    const/4 p0, 0x3

    new-array v5, p0, [Ljava/lang/String;

    const-string p0, "word"

    const/4 v9, 0x0

    aput-object p0, v5, v9

    const-string p0, "frequency"

    const/4 v10, 0x1

    aput-object p0, v5, v10

    const-string p0, "locale"

    const/4 v11, 0x2

    aput-object p0, v5, v11

    const-string v8, "_id ASC"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 2809
    if-eqz v2, :cond_6

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 2811
    :cond_1
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 2812
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 2813
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 2814
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_2

    .line 2815
    :cond_2
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 2816
    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    const-string v3, "100"

    :goto_0
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 2817
    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    const-string v4, ""

    :goto_1
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "\n"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2818
    :cond_5
    :goto_2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p0, :cond_1

    .line 2823
    :cond_6
    if-eqz v2, :cond_7

    .line 2824
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_3

    .line 2820
    :catchall_1
    move-exception p0

    .line 2821
    :try_start_2
    const-string v0, "UD"

    const-string v3, "exportUserDictionaryFast error"

    invoke-static {v0, v3, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 2823
    if-eqz v2, :cond_7

    .line 2824
    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2827
    :cond_7
    :goto_3
    const-string p0, "MLK_UDic_End\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2828
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2823
    :catchall_2
    move-exception p0

    if-eqz v2, :cond_8

    .line 2824
    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    .line 2826
    :cond_8
    :goto_4
    throw p0
.end method

.method public static formatAboutVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 2763
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2766
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2767
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "alpha"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 2768
    const-string v1, "G'Okeyboard \u2014 Version "

    if-ltz v0, :cond_1

    .line 2769
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2771
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2764
    :cond_2
    :goto_0
    const-string p0, "G'Okeyboard \u2014 Version 0.1.4d"

    return-object p0
.end method

.method public static getAppAccent(Landroid/content/Context;Z)I
    .locals 2

    .line 1457
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1458
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 1460
    if-eqz p1, :cond_0

    const v0, 0x106003b

    goto :goto_0

    :cond_0
    const v0, 0x106003f

    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1461
    :catchall_0
    move-exception p0

    .line 1463
    :cond_1
    if-eqz p1, :cond_2

    const p0, -0x754b08

    goto :goto_1

    :cond_2
    const p0, -0xe58c18

    :goto_1
    return p0

    .line 1465
    :cond_3
    if-eqz p1, :cond_4

    const p0, -0x1f1f20

    goto :goto_2

    :cond_4
    const p0, -0x9e9e9f

    :goto_2
    return p0
.end method

.method public static getAppAccentText(Landroid/content/Context;Z)I
    .locals 3

    .line 1469
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    .line 1470
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_1

    .line 1472
    if-eqz p1, :cond_0

    const v0, 0x1060042

    goto :goto_0

    :cond_0
    const v0, 0x106001d

    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1473
    :catchall_0
    move-exception p0

    .line 1475
    :cond_1
    if-eqz p1, :cond_2

    const v1, -0xffd09b

    :cond_2
    return v1

    .line 1477
    :cond_3
    if-eqz p1, :cond_4

    const v1, -0xdbdad8

    :cond_4
    return v1
.end method

.method public static getAppBgCard(Landroid/content/Context;Z)I
    .locals 3

    .line 1493
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    .line 1494
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_1

    .line 1496
    if-eqz p1, :cond_0

    const v0, 0x1060034

    goto :goto_0

    :cond_0
    const v0, 0x1060046

    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1497
    :catchall_0
    move-exception p0

    .line 1499
    :cond_1
    if-eqz p1, :cond_2

    const v1, -0xd3d1ce

    return v1

    :cond_2
    const v1, -0xf0c07

    return v1

    .line 1501
    :cond_3
    if-eqz p1, :cond_4

    const v1, -0xe1e1e2

    :cond_4
    return v1
.end method

.method public static getAppBgPage(Landroid/content/Context;Z)I
    .locals 2

    .line 1481
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1482
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 1484
    if-eqz p1, :cond_0

    const v0, 0x1060028

    goto :goto_0

    :cond_0
    const v0, 0x106002b

    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1485
    :catchall_0
    move-exception p0

    .line 1487
    :cond_1
    if-eqz p1, :cond_2

    const p0, -0xedecea

    goto :goto_1

    :cond_2
    const p0, -0xb0906

    :goto_1
    return p0

    .line 1489
    :cond_3
    if-eqz p1, :cond_4

    const p0, -0xededee

    goto :goto_2

    :cond_4
    const p0, -0xa0a0b

    :goto_2
    return p0
.end method

.method public static getAppDivider(Landroid/content/Context;Z)I
    .locals 0

    .line 1565
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 1566
    if-eqz p1, :cond_0

    const p0, -0xd2d0ca

    goto :goto_0

    :cond_0
    const p0, -0x1a1712

    :goto_0
    return p0

    .line 1568
    :cond_1
    if-eqz p1, :cond_2

    const p0, -0xd1d1d2

    goto :goto_1

    :cond_2
    const p0, -0x1f1f20

    :goto_1
    return p0
.end method

.method public static getAppInputBg(Landroid/content/Context;Z)I
    .locals 2

    .line 1505
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1506
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 1508
    if-eqz p1, :cond_0

    const v0, 0x1060033

    goto :goto_0

    :cond_0
    const v0, 0x1060047

    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1509
    :catchall_0
    move-exception p0

    .line 1511
    :cond_1
    if-eqz p1, :cond_2

    const p0, -0xd2cdc2

    goto :goto_1

    :cond_2
    const p0, -0x17130c

    :goto_1
    return p0

    .line 1513
    :cond_3
    if-eqz p1, :cond_4

    const p0, -0xd4d4d5

    goto :goto_2

    :cond_4
    const p0, -0x131314

    :goto_2
    return p0
.end method

.method private static getAppLangDisplayName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 1374
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getAppLangIndex(Landroid/content/Context;)I

    move-result v0

    .line 1375
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string p0, "Bahasa Indonesia"

    return-object p0

    .line 1376
    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const-string p0, "English"

    return-object p0

    .line 1377
    :cond_1
    const-string v0, "Automatic (Phone Language)"

    const-string v1, "Auto (Phone Language)"

    invoke-static {p0, v0, v1}, Lkl/ime/go/ModernKit;->t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getAppLangIndex(Landroid/content/Context;)I
    .locals 3

    .line 1366
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1367
    :cond_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "modern_app_lang"

    const-string v2, "auto"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1368
    const-string v1, "id"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    .line 1369
    :cond_1
    const-string v1, "en"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x2

    return p0

    .line 1370
    :cond_2
    return v0
.end method

.method public static getAppPillBg(Landroid/content/Context;Z)I
    .locals 0

    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->getAppInputBg(Landroid/content/Context;Z)I

    move-result p0

    return p0
.end method

.method public static getAppPillFg(Landroid/content/Context;Z)I
    .locals 0

    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->getAppTxtPrimary(Landroid/content/Context;Z)I

    move-result p0

    return p0
.end method

.method public static getAppSelectedPillBg(Landroid/content/Context;Z)I
    .locals 2

    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    if-eqz p1, :cond_0

    const v0, 0x106004d

    goto :goto_0

    :cond_0
    const v0, 0x106003b

    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    :cond_1
    if-eqz p1, :cond_2

    const p0, -0xcbbbaa

    goto :goto_1

    :cond_2
    const p0, -0x3d1801

    :goto_1
    return p0

    :cond_3
    if-eqz p1, :cond_4

    const p0, -0xb5b5b6

    goto :goto_2

    :cond_4
    const p0, -0x373738

    :goto_2
    return p0
.end method

.method public static getAppSelectedPillFg(Landroid/content/Context;Z)I
    .locals 2

    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    if-eqz p1, :cond_0

    const v0, 0x1060047

    goto :goto_0

    :cond_0
    const v0, 0x1060042

    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    :cond_1
    if-eqz p1, :cond_2

    const p0, -0x2d1c04

    goto :goto_1

    :cond_2
    const p0, -0xffe2cb

    :goto_1
    return p0

    :cond_3
    if-eqz p1, :cond_4

    const/4 p0, -0x1

    goto :goto_2

    :cond_4
    const p0, -0xeeeeef

    :goto_2
    return p0
.end method

.method public static getAppStorageDir(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    .line 287
    sget-object v0, Lkl/ime/go/ModernKit;->sStorageDir:Ljava/io/File;

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/go/ModernKit;->sStorageDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/go/ModernKit;->sStorageDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 288
    sget-object p0, Lkl/ime/go/ModernKit;->sStorageDir:Ljava/io/File;

    return-object p0

    .line 290
    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_1
    sget-object p0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 291
    :goto_0
    if-nez p0, :cond_2

    sget-object p0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 293
    :cond_2
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 295
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 296
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 297
    :cond_3
    sput-object v1, Lkl/ime/go/ModernKit;->sStorageDir:Ljava/io/File;

    .line 298
    sget-object p0, Lkl/ime/go/ModernKit;->sStorageDir:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 300
    :catchall_0
    move-exception v1

    :cond_4
    nop

    .line 303
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    .line 304
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 305
    :cond_5
    sput-object p0, Lkl/ime/go/ModernKit;->sStorageDir:Ljava/io/File;

    .line 306
    sget-object p0, Lkl/ime/go/ModernKit;->sStorageDir:Ljava/io/File;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 308
    :catchall_1
    move-exception p0

    :cond_6
    nop

    .line 310
    :cond_7
    return-object v0
.end method

.method public static getLogDir(Landroid/content/Context;)Ljava/io/File;
    .locals 5

    if-eqz p0, :gok_log_ctx

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :gok_log_have

    :gok_log_ctx
    sget-object p0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    :gok_log_have
    if-nez p0, :gok_log_go

    sget-object p0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    :gok_log_go
    const/4 v0, 0x0

    if-eqz p0, :gok_log_null

    :try_start_gok_log
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :gok_log_fallback

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :gok_log_migrate

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :gok_log_fallback

    :gok_log_migrate
    new-instance v2, Ljava/io/File;

    const-string v3, "logs.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :gok_log_done

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :gok_log_done

    new-instance v4, Ljava/io/File;

    const-string v0, "logs.txt"

    invoke-direct {v4, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :gok_log_done

    invoke-virtual {v4, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :gok_log_done
    return-object v1
    :try_end_gok_log
    .catchall {:try_start_gok_log .. :try_end_gok_log} :catchall_gok_log

    :catchall_gok_log
    move-exception v1

    :gok_log_fallback
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getAppStorageDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    return-object p0

    :gok_log_null
    return-object v0
.end method


.method public static getAppTxtPrimary(Landroid/content/Context;Z)I
    .locals 2

    .line 1517
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1518
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 1520
    if-eqz p1, :cond_0

    const v0, 0x106001f

    goto :goto_0

    :cond_0
    const v0, 0x1060028

    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1521
    :catchall_0
    move-exception p0

    .line 1523
    :cond_1
    if-eqz p1, :cond_2

    const p0, -0x1c1c1d

    goto :goto_1

    :cond_2
    const p0, -0xe0e0e1

    :goto_1
    return p0

    .line 1525
    :cond_3
    if-eqz p1, :cond_4

    const p0, -0x111112

    goto :goto_2

    :cond_4
    const p0, -0xdededf

    :goto_2
    return p0
.end method

.method public static getAppTxtSecondary(Landroid/content/Context;Z)I
    .locals 2

    .line 1529
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isNewColorBehavior(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1530
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 1532
    if-eqz p1, :cond_0

    const v0, 0x106002f

    goto :goto_0

    :cond_0
    const v0, 0x1060032

    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1533
    :catchall_0
    move-exception p0

    .line 1535
    :cond_1
    if-eqz p1, :cond_2

    const p0, -0x655f5a

    goto :goto_1

    :cond_2
    const p0, -0xa09c98

    :goto_1
    return p0

    .line 1537
    :cond_3
    if-eqz p1, :cond_4

    const p0, -0x616162

    goto :goto_2

    :cond_4
    const p0, -0x8a8a8b

    :goto_2
    return p0
.end method

.method public static getCenterDy(Landroid/graphics/RectF;Landroid/graphics/Paint;Ljava/lang/String;IF)F
    .locals 2

    .line 2748
    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 2749
    :cond_0
    nop

    .line 2750
    const/high16 v0, 0x3f000000    # 0.5f

    if-eqz p2, :cond_2

    .line 2751
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    .line 2752
    const/4 v1, 0x5

    if-le p2, v1, :cond_1

    mul-float p4, p4, v0

    goto :goto_0

    .line 2753
    :cond_1
    const/4 v1, 0x1

    if-le p2, v1, :cond_2

    const p2, 0x3f2aaaab

    mul-float p4, p4, p2

    .line 2755
    :cond_2
    :goto_0
    int-to-float p2, p3

    mul-float p2, p2, p4

    const/high16 p3, 0x42b40000    # 90.0f

    div-float/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2756
    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    .line 2757
    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    neg-float p0, p0

    mul-float p0, p0, v0

    iget p2, p1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr p2, p1

    mul-float p2, p2, v0

    sub-float/2addr p0, p2

    return p0

    .line 2748
    :cond_3
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private static getClipboardPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 4

    .line 755
    const-string v0, "greo_clipboard_store"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 756
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 757
    const-string v1, "modern_clipboard_history_v1"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 758
    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 759
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 760
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 762
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 764
    :cond_1
    return-object v0
.end method

.method public static getHeaderRowHeightForC(Lkl/ime/oh/C;III)I
    .locals 0

    .line 1115
    if-nez p1, :cond_0

    if-eqz p0, :cond_0

    iget-boolean p1, p0, Lkl/ime/oh/C;->emj:Z

    if-eqz p1, :cond_0

    iget-boolean p0, p0, Lkl/ime/oh/C;->moved:Z

    if-eqz p0, :cond_0

    .line 1116
    return p2

    .line 1118
    :cond_0
    return p3
.end method

.method public static getHeaderTextSizeForC(Lkl/ime/oh/C;IIF)F
    .locals 0

    .line 1122
    if-nez p1, :cond_1

    if-eqz p0, :cond_1

    iget-boolean p1, p0, Lkl/ime/oh/C;->emj:Z

    if-eqz p1, :cond_1

    iget-boolean p0, p0, Lkl/ime/oh/C;->moved:Z

    if-eqz p0, :cond_1

    .line 1123
    mul-int/lit8 p2, p2, 0x3

    int-to-float p0, p2

    const/high16 p1, 0x40e00000    # 7.0f

    div-float/2addr p0, p1

    .line 1124
    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz p1, :cond_0

    sget-object p1, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p1, p0}, Lkl/ime/oh/K;->sts(F)V

    .line 1125
    :cond_0
    return p0

    .line 1127
    :cond_1
    return p3
.end method

.method public static getSavedSettingsTxtFile(Landroid/content/Context;)Ljava/io/File;
    .locals 6

    .line 548
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getAppStorageDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 549
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 550
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "settings.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 551
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_1

    return-object v1

    .line 552
    :cond_1
    return-object v0
.end method

.method public static handleCustomColorActivity(Landroid/app/Activity;)Z
    .locals 35

    .line 1856
    move-object/from16 v1, p0

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "custom_color"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 1859
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    const/4 v4, 0x1

    if-lt v0, v3, :cond_1

    .line 1861
    :try_start_0
    invoke-virtual {v1, v2, v2, v2}, Landroid/app/Activity;->overrideActivityTransition(III)V

    .line 1862
    invoke-virtual {v1, v4, v2, v2}, Landroid/app/Activity;->overrideActivityTransition(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1863
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 1865
    :cond_1
    invoke-static/range {p0 .. p0}, Lkl/ime/go/ModernKit;->initContext(Landroid/content/Context;)V

    .line 1866
    invoke-static/range {p0 .. p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 1867
    invoke-static/range {p0 .. p0}, Lkl/ime/go/ModernKit;->isAppDarkMode(Landroid/content/Context;)Z

    move-result v3

    .line 1868
    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->getAppBgPage(Landroid/content/Context;Z)I

    move-result v5

    .line 1869
    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->getAppDivider(Landroid/content/Context;Z)I

    move-result v6

    .line 1870
    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->getAppPillBg(Landroid/content/Context;Z)I

    move-result v8

    .line 1871
    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->getAppPillFg(Landroid/content/Context;Z)I

    move-result v9

    .line 1872
    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->getAppTxtPrimary(Landroid/content/Context;Z)I

    move-result v10

    .line 1873
    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->getAppTxtSecondary(Landroid/content/Context;Z)I

    move-result v11

    .line 1876
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 1877
    :catchall_1
    move-exception v0

    :cond_2
    :goto_1
    nop

    .line 1879
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1880
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1881
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1882
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 1883
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 1884
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 1887
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1888
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1889
    const/16 v13, 0x10

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1890
    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1891
    const/4 v14, 0x6

    invoke-static {v1, v14}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v15

    const/4 v4, 0x4

    invoke-static {v1, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    const/16 v14, 0xe

    invoke-static {v1, v14}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v1, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v12, v15, v13, v2, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1892
    const/16 v2, 0x38

    invoke-static {v1, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 1894
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1895
    const/16 v13, 0x18

    invoke-static {v1, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    .line 1896
    new-instance v14, Lkl/ime/go/ModernKit$3;

    invoke-direct {v14, v13, v10}, Lkl/ime/go/ModernKit$3;-><init>(II)V

    invoke-virtual {v2, v14}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1922
    sget-object v13, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1923
    new-instance v13, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda3;

    invoke-direct {v13, v1}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1924
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x30

    invoke-static {v1, v14}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v1, v14}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1926
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1927
    const-string v13, "Custom Color"

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1928
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1929
    const/high16 v13, 0x41a00000    # 20.0f

    const/4 v14, 0x2

    invoke-virtual {v2, v14, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1930
    const-string v13, "sans-serif-medium"

    const/4 v15, 0x0

    invoke-static {v13, v15}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1931
    const/4 v13, 0x6

    invoke-static {v1, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v1, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v2, v4, v15, v13, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1932
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v4, v15, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1933
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1935
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1936
    const-string v4, "Tap a color box to open the color picker, or edit the ARGB hex code:"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1937
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1938
    const/high16 v4, 0x41400000    # 12.0f

    const/4 v11, 0x2

    invoke-virtual {v2, v11, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1939
    const/16 v11, 0x10

    invoke-static {v1, v11}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v12

    const/4 v15, 0x4

    invoke-static {v1, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v1, v11}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v15

    const/16 v11, 0x8

    invoke-static {v1, v11}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v2, v12, v4, v15, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1940
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1942
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1943
    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 1944
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1946
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1947
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1948
    const/16 v4, 0x10

    invoke-static {v1, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    const/4 v15, 0x4

    invoke-static {v1, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v1, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v11

    const/16 v4, 0xc

    invoke-static {v1, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v12, v13, v15, v11, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1950
    const-string v33, "Space bar text (V.co17)"

    const-string v34, "Suggestion Highlight (V.co18)"

    const-string v16, "Background (V.co0)"

    const-string v17, "Key1 (V.co1)"

    const-string v18, "Text1 (V.co2)"

    const-string v19, "Key2 (V.co3)"

    const-string v20, "Text2 (V.co4)"

    const-string v21, "Highlight (V.co5)"

    const-string v22, "Key1 Shadow (V.co6)"

    const-string v23, "Text1 Shadow (V.co7)"

    const-string v24, "Key2 Shadow (V.co8)"

    const-string v25, "Text2 Shadow (V.co9)"

    const-string v26, "Popup (V.co10)"

    const-string v27, "Popup Text (V.co11)"

    const-string v28, "Suggestion Bar (V.co12)"

    const-string v29, "Suggestion Bar Text (V.co13)"

    const-string v30, "Sub-text1 (V.co14)"

    const-string v31, "Sub-text2 (V.co15)"

    const-string v32, "Space bar (V.co16)"

    filled-new-array/range {v16 .. v34}, [Ljava/lang/String;

    move-result-object v11

    .line 1972
    const/16 v13, 0x13

    new-array v14, v13, [Landroid/widget/EditText;

    .line 1973
    new-array v15, v13, [Landroid/view/View;

    .line 1974
    new-array v4, v13, [Landroid/graphics/drawable/GradientDrawable;

    .line 1976
    move/from16 v17, v3

    const/4 v3, 0x0

    :goto_2
    move/from16 v18, v8

    if-ge v3, v13, :cond_3

    .line 1977
    nop

    .line 1978
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "V.co"

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v13, Lkl/ime/go/ModernKit;->GREO_THEME_COLORS:[I

    aget v13, v13, v3

    invoke-interface {v7, v8, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 1980
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1981
    move-object/from16 v22, v7

    const/4 v7, 0x0

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1982
    const/16 v7, 0x10

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1983
    const/4 v7, 0x5

    move/from16 v23, v9

    invoke-static {v1, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v1, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    move/from16 v24, v5

    const/4 v5, 0x0

    invoke-virtual {v13, v5, v9, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1985
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1986
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1987
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1988
    const/16 v9, 0x14

    invoke-static {v1, v9}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v7, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1989
    move-object/from16 v25, v2

    const/4 v9, 0x1

    invoke-static {v1, v9}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v7, v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1990
    invoke-virtual {v5, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1991
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x54

    invoke-static {v1, v9}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v9

    move/from16 v26, v6

    const/16 v6, 0x28

    invoke-static {v1, v6}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-direct {v2, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1992
    const/16 v6, 0xc

    invoke-static {v1, v6}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v9

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v6, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1993
    invoke-virtual {v5, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1994
    aput-object v5, v15, v3

    .line 1995
    aput-object v7, v4, v3

    .line 1996
    new-instance v2, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1, v0, v3}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2016
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2018
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2019
    aget-object v5, v11, v3

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2020
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2021
    const/high16 v5, 0x41480000    # 12.5f

    const/4 v6, 0x2

    invoke-virtual {v2, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2022
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    const/4 v9, 0x0

    invoke-direct {v5, v9, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2023
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2025
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2026
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v5, v7, v9

    const-string v5, "%08X"

    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2027
    invoke-virtual {v2, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2028
    const/high16 v5, 0x41400000    # 12.0f

    const/4 v6, 0x2

    invoke-virtual {v2, v6, v5}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 2029
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2030
    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2031
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x5c

    invoke-static {v1, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2032
    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2033
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2034
    aput-object v2, v14, v3

    .line 2036
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1976
    add-int/lit8 v3, v3, 0x1

    move/from16 v8, v18

    move-object/from16 v7, v22

    move/from16 v9, v23

    move/from16 v5, v24

    move-object/from16 v2, v25

    move/from16 v6, v26

    const/16 v13, 0x13

    goto/16 :goto_2

    .line 2039
    :cond_3
    move-object/from16 v25, v2

    move/from16 v24, v5

    move-object/from16 v22, v7

    move/from16 v23, v9

    invoke-virtual {v2, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2040
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-direct {v3, v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2043
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2044
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2045
    const v3, 0x800015

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2046
    move/from16 v3, v24

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 2047
    const/16 v5, 0x10

    invoke-static {v1, v5}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v7, 0xa

    invoke-static {v1, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v1, v5}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v8

    const/16 v5, 0xe

    invoke-static {v1, v5}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v6, v7, v8, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2049
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2050
    const-string v6, "Close"

    const-string v7, "Close"

    invoke-static {v1, v6, v7}, Lkl/ime/go/ModernKit;->t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2051
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 2052
    invoke-virtual {v5, v10}, Landroid/widget/Button;->setTextColor(I)V

    .line 2053
    const/high16 v7, 0x41600000    # 14.0f

    const/4 v8, 0x2

    invoke-virtual {v5, v8, v7}, Landroid/widget/Button;->setTextSize(IF)V

    .line 2054
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 2055
    const/16 v6, 0x10

    invoke-static {v1, v6}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v8

    const/16 v9, 0x8

    invoke-static {v1, v9}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v1, v6}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v1, v9}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v5, v8, v10, v6, v12}, Landroid/widget/Button;->setPadding(IIII)V

    .line 2056
    new-instance v6, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda5;

    invoke-direct {v6, v1}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2057
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2059
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2060
    const-string v6, "Save"

    const-string v8, "Save"

    invoke-static {v1, v6, v8}, Lkl/ime/go/ModernKit;->t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2061
    move/from16 v6, v18

    move/from16 v8, v23

    invoke-static {v1, v5, v6, v8}, Lkl/ime/go/ModernKit;->styleMiniPillButton(Landroid/content/Context;Landroid/widget/Button;II)V

    .line 2062
    const/4 v6, 0x2

    invoke-virtual {v5, v6, v7}, Landroid/widget/Button;->setTextSize(IF)V

    .line 2063
    const/16 v6, 0x54

    invoke-static {v1, v6}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setMinWidth(I)V

    .line 2064
    invoke-static {v1, v6}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 2065
    const/16 v6, 0x12

    invoke-static {v1, v6}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0x8

    invoke-static {v1, v8}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v1, v6}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v1, v8}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v5, v7, v9, v6, v10}, Landroid/widget/Button;->setPadding(IIII)V

    .line 2066
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2067
    const/16 v7, 0x28

    invoke-static {v1, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    const/4 v9, -0x2

    invoke-direct {v6, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2068
    invoke-static {v1, v8}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2069
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2070
    new-instance v6, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda6;

    move-object/from16 v7, v22

    invoke-direct {v6, v7, v11, v14, v1}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda6;-><init>(Landroid/content/SharedPreferences;[Ljava/lang/String;[Landroid/widget/EditText;Landroid/app/Activity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2093
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2094
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2096
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2097
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 2098
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 2099
    invoke-virtual {v1, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 2101
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2102
    if-eqz v0, :cond_7

    .line 2103
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2104
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 2105
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2107
    :cond_4
    const/16 v1, 0x33

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 2111
    nop

    .line 2112
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 2113
    invoke-virtual {v0, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 2114
    invoke-virtual {v0, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 2116
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_6

    .line 2117
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 2118
    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    .line 2119
    if-nez v17, :cond_5

    .line 2120
    or-int/lit16 v2, v2, 0x2000

    goto :goto_3

    .line 2122
    :cond_5
    and-int/lit16 v2, v2, -0x2001

    .line 2124
    :goto_3
    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 2126
    :cond_6
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;

    move-object v5, v1

    move-object v6, v11

    move-object v8, v4

    move-object v9, v15

    move-object v10, v14

    invoke-direct/range {v5 .. v10}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda7;-><init>([Ljava/lang/String;Landroid/content/SharedPreferences;[Landroid/graphics/drawable/GradientDrawable;[Landroid/view/View;[Landroid/widget/EditText;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 2146
    :cond_7
    goto :goto_4

    .line 2144
    :catchall_2
    move-exception v0

    .line 2145
    const-string v1, "UI"

    const-string v2, "handleCustomColorActivity error"

    invoke-static {v1, v2, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2147
    :goto_4
    const/4 v1, 0x1

    return v1

    .line 1857
    :cond_8
    :goto_5
    const/4 v1, 0x0

    return v1
.end method

.method public static handleInlineSuggestionsResponse(Landroid/content/Context;Landroid/view/inputmethod/InlineSuggestionsResponse;)Z
    .locals 17

    .line 1261
    move-object/from16 v0, p0

    const-string v7, "AUTOFILL"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/4 v8, 0x0

    if-lt v1, v2, :cond_6

    if-eqz p1, :cond_6

    invoke-static/range {p0 .. p0}, Lkl/ime/go/ModernKit;->isKeepOpenOnAutofill(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto/16 :goto_3

    .line 1262
    :cond_0
    sget-object v1, Lkl/ime/go/ModernKit;->sMainHandler:Landroid/os/Handler;

    sget-object v2, Lkl/ime/go/ModernKit;->sClearAutofillRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1264
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/inputmethod/InlineSuggestionsResponse;->getInlineSuggestions()Ljava/util/List;

    move-result-object v1

    .line 1265
    const/4 v9, 0x1

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    .line 1269
    :cond_1
    sget-object v2, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_4

    sget-object v2, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    if-nez v2, :cond_2

    goto :goto_1

    .line 1271
    :cond_2
    sget v2, Lkl/ime/go/ModernKit;->sAutofillRequestSeq:I

    add-int/lit8 v10, v2, 0x1

    sput v10, Lkl/ime/go/ModernKit;->sAutofillRequestSeq:I

    .line 1272
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v11

    .line 1273
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 1274
    filled-new-array {v8}, [I

    move-result-object v13

    .line 1276
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleInlineSuggestionsResponse count="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 1278
    new-instance v14, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda24;

    invoke-direct {v14}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda24;-><init>()V

    .line 1279
    new-instance v15, Landroid/util/Size;

    const/16 v2, 0x24

    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, -0x2

    invoke-direct {v15, v3, v2}, Landroid/util/Size;-><init>(II)V

    .line 1280
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/view/inputmethod/InlineSuggestion;

    .line 1281
    new-instance v5, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;

    move-object v1, v5

    move v2, v10

    move-object v3, v13

    move-object v4, v12

    move-object v8, v5

    move v5, v11

    move-object v9, v6

    move-object/from16 v6, p0

    invoke-direct/range {v1 .. v6}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda25;-><init>(I[ILjava/util/List;ILandroid/content/Context;)V

    invoke-virtual {v9, v0, v15, v14, v8}, Landroid/view/inputmethod/InlineSuggestion;->inflate(Landroid/content/Context;Landroid/util/Size;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 1306
    const/4 v8, 0x0

    const/4 v9, 0x1

    goto :goto_0

    .line 1307
    :cond_3
    const/4 v0, 0x1

    return v0

    .line 1269
    :cond_4
    :goto_1
    const/4 v1, 0x0

    return v1

    .line 1266
    :cond_5
    :goto_2
    invoke-static {}, Lkl/ime/go/ModernKit;->scheduleClearAutofillBar()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1267
    const/4 v0, 0x1

    return v0

    .line 1308
    :catchall_0
    move-exception v0

    .line 1309
    const-string v1, "handleInlineSuggestionsResponse error"

    invoke-static {v7, v1, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1310
    const/4 v1, 0x0

    return v1

    .line 1261
    :cond_6
    const/4 v1, 0x0

    :goto_3
    return v1
.end method

.method public static handleModernPreferenceClick(Landroid/app/Activity;Landroid/preference/Preference;Landroid/widget/Button;ZIIIIIII)V
    .locals 13

    .line 1580
    move-object v7, p0

    move-object v1, p1

    const-string v2, "UI"

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 1582
    :try_start_0
    invoke-virtual {p1}, Landroid/preference/Preference;->getOnPreferenceClickListener()Landroid/preference/Preference$OnPreferenceClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1583
    invoke-virtual {p1}, Landroid/preference/Preference;->getOnPreferenceClickListener()Landroid/preference/Preference$OnPreferenceClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/preference/Preference$OnPreferenceClickListener;->onPreferenceClick(Landroid/preference/Preference;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1584
    if-eqz v0, :cond_0

    return-void

    .line 1588
    :cond_0
    goto :goto_0

    .line 1586
    :catchall_0
    move-exception v0

    .line 1587
    const-string v3, "onPreferenceClick error"

    invoke-static {v2, v3, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1590
    :goto_0
    invoke-virtual {p1}, Landroid/preference/Preference;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v9, 0x0

    if-eqz v0, :cond_1

    .line 1592
    :try_start_1
    invoke-virtual {p1}, Landroid/preference/Preference;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1596
    goto :goto_1

    .line 1593
    :catchall_1
    move-exception v0

    .line 1594
    const-string v1, "Preference intent error"

    invoke-static {v2, v1, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1595
    const-string v0, "Cannot open this menu"

    invoke-static {p0, v0, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1597
    :goto_1
    return-void

    .line 1600
    :cond_1
    instance-of v0, v1, Landroid/preference/EditTextPreference;

    const-string v2, ""

    if-eqz v0, :cond_5

    .line 1601
    move-object v0, v1

    check-cast v0, Landroid/preference/EditTextPreference;

    .line 1602
    invoke-virtual {v0}, Landroid/preference/EditTextPreference;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/preference/EditTextPreference;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    goto :goto_2

    :cond_2
    move-object v10, v2

    .line 1603
    :goto_2
    invoke-virtual {v0}, Landroid/preference/EditTextPreference;->getText()Ljava/lang/String;

    move-result-object v1

    .line 1604
    if-nez v1, :cond_3

    invoke-virtual {v0}, Landroid/preference/EditTextPreference;->getKey()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Landroid/preference/EditTextPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v8, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v11, v1

    goto :goto_3

    .line 1606
    :cond_3
    move-object v11, v1

    :goto_3
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1607
    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1608
    const/16 v1, 0x10

    invoke-static {p0, v1}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 1609
    const/16 v2, 0x8

    invoke-static {p0, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v12, v1, v1, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1610
    const v3, 0x20001

    move-object v1, p0

    move-object v2, v10

    move/from16 v4, p3

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-static/range {v1 .. v6}, Lkl/ime/go/ModernKit;->makeEditText(Landroid/content/Context;Ljava/lang/String;IZII)Landroid/widget/EditText;

    move-result-object v1

    .line 1618
    invoke-virtual {v1, v9}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1619
    invoke-virtual {v1, v9}, Landroid/widget/EditText;->setHorizontallyScrolling(Z)V

    .line 1620
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMinLines(I)V

    .line 1621
    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 1622
    const v2, 0x800033

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 1623
    if-eqz v11, :cond_4

    invoke-virtual {v1, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1624
    :cond_4
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1626
    const-string v2, "Save"

    const-string v3, "Save"

    invoke-static {p0, v2, v3}, Lkl/ime/go/ModernKit;->t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda27;

    invoke-direct {v3, v1, v0, v8}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda27;-><init>(Landroid/widget/EditText;Landroid/preference/EditTextPreference;Landroid/content/SharedPreferences;)V

    .line 1637
    const-string v0, "Cancel"

    const-string v1, "Cancel"

    invoke-static {p0, v0, v1}, Lkl/ime/go/ModernKit;->t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1626
    move-object/from16 p4, p0

    move-object/from16 p5, v10

    move-object/from16 p6, v12

    move/from16 p7, p3

    move-object/from16 p8, v2

    move-object/from16 p9, v3

    move-object/from16 p10, v0

    invoke-static/range {p4 .. p10}, Lkl/ime/go/ModernKit;->showUnifiedOptionDialog(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;ZLjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/app/Dialog;

    .line 1638
    return-void

    .line 1641
    :cond_5
    instance-of v0, v1, Landroid/preference/ListPreference;

    if-eqz v0, :cond_b

    .line 1642
    move-object v0, v1

    check-cast v0, Landroid/preference/ListPreference;

    .line 1643
    invoke-virtual {v0}, Landroid/preference/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v1

    .line 1644
    invoke-virtual {v0}, Landroid/preference/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v3

    .line 1645
    if-eqz v1, :cond_a

    if-nez v3, :cond_6

    goto :goto_6

    .line 1646
    :cond_6
    invoke-virtual {v0}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v4

    .line 1647
    nop

    .line 1648
    nop

    :goto_4
    array-length v5, v3

    if-ge v9, v5, :cond_8

    .line 1649
    if-eqz v4, :cond_7

    aget-object v5, v3, v9

    invoke-virtual {v4, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 1650
    nop

    .line 1651
    goto :goto_5

    .line 1648
    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_8
    const/4 v4, -0x1

    const/4 v9, -0x1

    .line 1654
    :goto_5
    invoke-virtual {v0}, Landroid/preference/ListPreference;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_9

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1655
    :cond_9
    new-instance v4, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;

    move-object/from16 p4, v4

    move-object/from16 p5, v3

    move-object/from16 p6, v0

    move-object/from16 p7, v8

    move-object/from16 p8, p2

    move-object/from16 p9, v2

    move-object/from16 p10, v1

    invoke-direct/range {p4 .. p10}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda28;-><init>([Ljava/lang/CharSequence;Landroid/preference/ListPreference;Landroid/content/SharedPreferences;Landroid/widget/Button;Ljava/lang/String;[Ljava/lang/CharSequence;)V

    move-object/from16 p4, p0

    move-object/from16 p5, v2

    move-object/from16 p6, v1

    move/from16 p7, v9

    move/from16 p8, p3

    move-object/from16 p9, v4

    invoke-static/range {p4 .. p9}, Lkl/ime/go/ModernKit;->showUnifiedChoiceDialog(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/CharSequence;IZLkl/ime/go/ModernKit$IntConsumer;)V

    .line 1670
    return-void

    .line 1645
    :cond_a
    :goto_6
    return-void

    .line 1672
    :cond_b
    return-void
.end method

.method public static importUserDictionaryFast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 2832
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lkl/ime/go/ModernKit;->importUserDictionaryFast(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 2833
    return-void
.end method

.method public static importUserDictionaryFast(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3

    .line 2836
    if-nez p0, :cond_0

    return-void

    .line 2837
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2838
    if-eqz p1, :cond_2

    const-string v1, "MLK_UDic_Begin"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 2842
    :cond_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, p0, v0, p2}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2911
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2912
    return-void

    .line 2839
    :cond_2
    :goto_0
    new-instance p1, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2840
    return-void
.end method

.method private static importVerbatimSettingsAsset(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .locals 5

    move-object v4, p0

    .line 675
    nop

    .line 677
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lkl/ime/go/DefaultSettings;->getReader()Ljava/io/BufferedReader;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 678
    :try_start_1
    invoke-static {v1, p1}, Lkl/ime/go/ModernKit;->importVerbatimSettingsFromReader(Ljava/io/BufferedReader;Landroid/content/SharedPreferences;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 682
    nop

    .line 683
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 679
    :catchall_1
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :catchall_2
    move-exception p0

    .line 680
    :goto_0
    :try_start_3
    const-string p1, "CONFIG"

    const-string v1, "Failed importing DefaultSettings"

    invoke-static {p1, v1, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 682
    if-eqz v0, :cond_0

    .line 683
    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 686
    :cond_0
    :goto_1
    return-void

    .line 682
    :catchall_3
    move-exception p0

    if-eqz v0, :cond_1

    .line 683
    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_2

    :catchall_4
    move-exception p1

    .line 685
    :cond_1
    :goto_2
    throw p0
.end method

.method private static importVerbatimSettingsFile(Ljava/io/File;Landroid/content/SharedPreferences;)Z
    .locals 4

    .line 660
    nop

    .line 662
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string p0, "UTF-8"

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 663
    :try_start_1
    invoke-static {v1, p1}, Lkl/ime/go/ModernKit;->importVerbatimSettingsFromReader(Ljava/io/BufferedReader;Landroid/content/SharedPreferences;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 668
    nop

    .line 669
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 663
    :goto_0
    return p0

    .line 664
    :catchall_1
    move-exception p0

    move-object v0, v1

    goto :goto_1

    :catchall_2
    move-exception p0

    .line 665
    :goto_1
    :try_start_3
    const-string p1, "CONFIG"

    const-string v1, "Failed importing settings.txt"

    invoke-static {p1, v1, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 666
    nop

    .line 668
    if-eqz v0, :cond_0

    .line 669
    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    .line 666
    :cond_0
    :goto_2
    const/4 p0, 0x0

    return p0

    .line 668
    :catchall_4
    move-exception p0

    if-eqz v0, :cond_1

    .line 669
    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception p1

    .line 671
    :cond_1
    :goto_3
    throw p0
.end method

.method private static importVerbatimSettingsFromReader(Ljava/io/BufferedReader;Landroid/content/SharedPreferences;)Z
    .locals 13

    .line 689
    const-string v0, "\n"

    const-string v1, ""

    const-string v2, " "

    const-string v3, "::"

    const-string v4, "__"

    const-string v5, "CONFIG"

    .line 691
    const/4 v6, 0x1

    const/4 v7, 0x0

    :try_start_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v8, 0x0

    .line 693
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_b

    .line 694
    invoke-virtual {v9, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_1

    goto :goto_0

    .line 695
    :cond_1
    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 696
    const/4 v11, -0x1

    invoke-virtual {v9, v3, v11}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v9

    .line 697
    array-length v11, v9

    const/4 v12, 0x3

    if-ne v11, v12, :cond_0

    aget-object v11, v9, v10

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_0

    .line 698
    :cond_2
    aget-object v11, v9, v7

    .line 699
    const-string v12, "modern_clipboard_history_v1"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    goto :goto_0

    .line 700
    :cond_3
    aget-object v12, v9, v6

    .line 701
    aget-object v9, v9, v10

    invoke-virtual {v9, v7}, Ljava/lang/String;->charAt(I)C

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 703
    const/16 v10, 0x42

    if-ne v9, v10, :cond_5

    .line 704
    :try_start_2
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_4

    invoke-virtual {v12, v7}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x74

    if-ne v9, v10, :cond_4

    const/4 v9, 0x1

    goto :goto_1

    :cond_4
    const/4 v9, 0x0

    :goto_1
    invoke-interface {p1, v11, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_3

    .line 724
    :catchall_0
    move-exception v9

    goto :goto_2

    .line 705
    :cond_5
    const/16 v10, 0x46

    if-ne v9, v10, :cond_6

    .line 706
    invoke-static {v12}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v9

    invoke-interface {p1, v11, v9}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 707
    :cond_6
    const/16 v10, 0x49

    if-ne v9, v10, :cond_7

    .line 708
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-interface {p1, v11, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 709
    :cond_7
    const/16 v10, 0x4c

    if-ne v9, v10, :cond_8

    .line 710
    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    invoke-interface {p1, v11, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 711
    :cond_8
    const/16 v10, 0x58

    if-ne v9, v10, :cond_9

    .line 712
    const/16 v9, 0x10

    invoke-static {v12, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v9

    long-to-int v10, v9

    invoke-interface {p1, v11, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 713
    :cond_9
    const/16 v10, 0x53

    if-ne v9, v10, :cond_a

    .line 714
    nop

    .line 715
    invoke-virtual {v12, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    .line 716
    invoke-virtual {v9, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "%0A"

    .line 717
    invoke-virtual {v9, v10, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "%20"

    .line 718
    invoke-virtual {v9, v10, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "%5F%5F"

    .line 719
    invoke-virtual {v9, v10, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "%3A%3A"

    .line 720
    invoke-virtual {v9, v10, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    .line 721
    invoke-interface {p1, v11, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 725
    :goto_2
    :try_start_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Error parsing key="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10, v9}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    .line 723
    :cond_a
    :goto_3
    add-int/lit8 v8, v8, 0x1

    .line 726
    nop

    .line 727
    :goto_4
    goto/16 :goto_0

    .line 728
    :cond_b
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 731
    goto :goto_6

    .line 729
    :catchall_1
    move-exception p0

    goto :goto_5

    :catchall_2
    move-exception p0

    const/4 v8, 0x0

    .line 730
    :goto_5
    const-string p1, "Failed parsing settings stream"

    invoke-static {v5, p1, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 732
    :goto_6
    if-lez v8, :cond_c

    goto :goto_7

    :cond_c
    const/4 v6, 0x0

    :goto_7
    return v6
.end method

.method public static initClipboard(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;)V
    .locals 11

    .line 768
    if-nez p0, :cond_0

    return-void

    .line 769
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    invoke-static {v0}, Lkl/ime/go/ModernKit;->initContext(Landroid/content/Context;)V

    .line 770
    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    .line 771
    :cond_1
    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 772
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_2

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    goto :goto_0

    :cond_2
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 773
    :goto_0
    const/16 v1, 0x10

    const-string v2, "CLIPBOARD"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v0}, Lkl/ime/go/ModernKit;->gokNormalizeClipboardPrefs(Landroid/content/Context;)V

    nop    # GOK: clipboard.txt kept (local file history)

    if-eqz v0, :cond_8

    .line 774
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 775
    invoke-static {v0}, Lkl/ime/go/ModernKit;->getClipboardPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 776
    const-string v8, "modern_clipboard_history_v1"

    invoke-interface {v7, v8, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lkl/ime/go/ModernKit;->gokDecryptClipboard(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 777
    const-string v8, "clip"

    if-eqz v7, :cond_5

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    .line 779
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v7}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 780
    const/4 v7, 0x0

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_4

    .line 781
    invoke-virtual {v0, v7, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 782
    if-eqz v9, :cond_3

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3

    .line 783
    iget-object v10, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-static {v8, v9}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 780
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 786
    :catchall_0
    move-exception v0

    .line 787
    const-string v7, "Failed parsing stored clipboard"

    invoke-static {v2, v7, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 788
    :cond_4
    goto :goto_3

    .line 790
    :cond_5
    :cond_6
    :goto_3
    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokTrimClipboard(Lkl/ime/oh/CM;)V

    const-string v0, "modern_cb_unlimited"

    const/4 v7, 0x0

    invoke-interface {v6, v0, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 796
    const-string v7, "modern_cb_limit"

    const/16 v8, 0x14

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 797
    if-eqz v0, :cond_7

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    add-int/2addr v0, v5

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    :cond_7
    invoke-static {}, Lkl/ime/go/ModernKit;->gokEffectiveClipboardLimit()I

    move-result v6

    iput v6, p0, Lkl/ime/oh/CM;->sz:I

    goto :goto_4

    .line 798
    :cond_8
    iget v0, p0, Lkl/ime/oh/CM;->sz:I

    if-gtz v0, :cond_9

    .line 799
    iput v1, p0, Lkl/ime/oh/CM;->sz:I

    goto :goto_5

    .line 798
    :cond_9
    :goto_4
    nop

    .line 802
    :goto_5
    if-eqz p1, :cond_a

    :try_start_1
    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v3

    goto :goto_6

    .line 818
    :catchall_1
    move-exception p1

    goto :goto_7

    .line 803
    :cond_a
    :goto_6
    if-eqz v3, :cond_c

    invoke-static {v3}, Lkl/ime/go/ModernKit;->gokIsSensitiveClip(Landroid/content/ClipData;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result p1

    if-lez p1, :cond_c

    .line 804
    invoke-virtual {v3, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    .line 805
    if-eqz p1, :cond_c

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_c

    .line 806
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 807
    nop

    .line 808
    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipData;

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v0

    if-lez v0, :cond_b

    .line 809
    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipData;

    invoke-virtual {v0, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 810
    if-eqz v0, :cond_b

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    const/4 v4, 0x1

    .line 812
    :cond_b
    if-nez v4, :cond_c

    .line 813
    iget-object p1, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {p1, v3}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 814
    invoke-static {p0}, Lkl/ime/go/ModernKit;->persistClipboardList(Lkl/ime/oh/CM;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_8

    .line 819
    :goto_7
    const-string v0, "initClipboard error"

    invoke-static {v2, v0, p1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9

    .line 820
    :cond_c
    :goto_8
    # GOK: keep clipboard.txt in sync from the start; the Saved Copy
    # History page reads that file.
    invoke-static {p0}, Lkl/ime/go/ModernKit;->persistClipboardList(Lkl/ime/oh/CM;)V

    .line 821
    :goto_9
    iget-object p0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "initClipboard items="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 822
    return-void
.end method

.method public static initContext(Landroid/content/Context;)V
    .locals 1

    .line 278
    if-eqz p0, :cond_0

    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 279
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 280
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    if-nez v0, :cond_0

    sput-object p0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 282
    :cond_0
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    goto :goto_0

    :cond_1
    move-object v0, p0

    :goto_0
    invoke-static {v0}, Lkl/ime/go/ModernKit;->installCrashHandler(Landroid/content/Context;)V

    .line 283
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_2

    sget-object p0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    :cond_2
    invoke-static {p0}, Lkl/ime/go/ModernKit;->ensureStorageFiles(Landroid/content/Context;)V

    .line 284
    return-void
.end method

.method public static installCrashHandler(Landroid/content/Context;)V
    .locals 2

    .line 329
    sget-boolean p0, Lkl/ime/go/ModernKit;->sCrashHandlerInstalled:Z

    if-eqz p0, :cond_0

    return-void

    .line 330
    :cond_0
    const/4 p0, 0x1

    sput-boolean p0, Lkl/ime/go/ModernKit;->sCrashHandlerInstalled:Z

    .line 331
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p0

    .line 332
    new-instance v0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda15;-><init>(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 340
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Crash handler installed (sdk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LOG"

    invoke-static {v0, p0}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    return-void
.end method

.method public static isAppDarkMode(Landroid/content/Context;)Z
    .locals 3

    .line 1381
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 1382
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1384
    :goto_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "V.dt"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static isIEContentMatchingOption(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 2168
    const-string v0, "Autotext"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    const-string v0, "Next Word"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 2169
    :goto_1
    if-eqz p1, :cond_d

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    .line 2170
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2171
    const-string v3, "Theme"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "OK_Settings_Begin"

    if-eqz v3, :cond_5

    .line 2172
    const-string p0, "V.co"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "K.rx"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "K.fs"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    return v1

    .line 2173
    :cond_5
    const-string v3, "Settings"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 2174
    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "__"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_7

    :cond_6
    const/4 v1, 0x1

    :cond_7
    return v1

    .line 2175
    :cond_8
    const-string v3, "User Dictionary"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 2176
    const-string p0, "MLK_UDic_Begin"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_a

    :cond_9
    const/4 v1, 0x1

    :cond_a
    return v1

    .line 2177
    :cond_b
    if-eqz v0, :cond_c

    .line 2178
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    .line 2180
    :cond_c
    return v2

    .line 2169
    :cond_d
    :goto_2
    return v0
.end method

.method public static isImeEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 2484
    :try_start_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 2485
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 2486
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->getEnabledInputMethodList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodInfo;

    .line 2487
    invoke-virtual {v1}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 2488
    :cond_0
    goto :goto_0

    .line 2489
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 2490
    const/4 p0, 0x0

    return p0
.end method

.method public static isIndonesian(Landroid/content/Context;)Z
    .locals 3

    .line 1345
    nop

    .line 1346
    const-string v0, "auto"

    if-eqz p0, :cond_0

    .line 1348
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "modern_app_lang"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1349
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 1351
    :cond_0
    :goto_1
    const-string p0, "id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    .line 1352
    :cond_1
    const-string v1, "en"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    return v1

    .line 1354
    :cond_2
    :try_start_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 1355
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "in"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :cond_4
    :goto_2
    return v2

    .line 1356
    :catchall_1
    move-exception p0

    .line 1357
    return v1
.end method

.method public static isKeepOpenOnAutofill(Landroid/content/Context;)Z
    .locals 2

    .line 747
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 748
    :cond_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 749
    const-string v1, "modern_keep_open_autofill"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    .line 748
    return p0
.end method

.method public static isKeepPermanentClipboard(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "modern_cb_keep_permanent"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return v0
.end method

.method public static gokIsClipboardUnlimited(Landroid/content/Context;)Z
    .locals 3

    # 0.1.3 R: the permanent option the user sees is "Save Clipboard
    # Permanently" (modern_cb_keep_permanent, default on). The first
    # 0.1.3 build wrongly gated only on modern_cb_unlimited ("Limit
    # Clipboard Tak Terbatas"), so clipboard.txt was still deleted.
    # Preserve the file when either permanent option is on.
    const/4 v0, 0x1

    if-nez p0, :gok_unlim_check

    return v0

    :gok_unlim_check
    :try_start_gok_unlim
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "modern_cb_keep_permanent"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :gok_unlim_done

    const-string v2, "modern_cb_unlimited"

    const/4 v0, 0x0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_gok_unlim
    .catchall {:try_start_gok_unlim .. :try_end_gok_unlim} :gok_unlim_catch

    :gok_unlim_catch
    :gok_unlim_done
    return v0
.end method

.method private static isNewColorBehavior(Landroid/content/Context;)Z
    .locals 2

    .line 1450
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "L.ncb"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1451
    :catchall_0
    move-exception p0

    .line 1452
    return v0
.end method

.method static synthetic lambda$clearAutofillBar$1()V
    .locals 2

    .line 1233
    sget-object v0, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1234
    :cond_0
    sget-object v0, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    .line 1235
    sget-object v0, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 1237
    :cond_1
    return-void
.end method

.method static synthetic lambda$handleCustomColorActivity$10(Landroid/app/Activity;Landroid/widget/LinearLayout;ILandroid/view/View;)V
    .locals 1

    .line 1998
    const/4 p3, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    .line 1999
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    .line 2000
    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 2001
    const-string v0, "input_method"

    .line 2002
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 2003
    if-eqz v0, :cond_1

    .line 2004
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {v0, p1, p3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2006
    :catchall_0
    move-exception p1

    :cond_1
    :goto_0
    nop

    .line 2007
    sget-object p1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz p1, :cond_2

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz p1, :cond_2

    .line 2008
    new-instance p1, Landroid/content/Intent;

    const-class p3, Lkl/ime/oh/SP;

    invoke-direct {p1, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2009
    add-int/lit8 p2, p2, 0x1

    const-string p3, "co"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2010
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 2011
    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->applyMainOptionOpenTransition(Landroid/app/Activity;)V

    .line 2012
    goto :goto_1

    .line 2013
    :cond_2
    const-string p1, "Tap the test typing field first to activate the keyboard"

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 2015
    :goto_1
    return-void
.end method

.method static synthetic lambda$handleCustomColorActivity$11(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 2056
    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->finishWithFastSlide(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$handleCustomColorActivity$12(Landroid/content/SharedPreferences;[Ljava/lang/String;[Landroid/widget/EditText;Landroid/app/Activity;Landroid/view/View;)V
    .locals 3

    .line 2071
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 2072
    const/4 p4, 0x0

    :goto_0
    array-length v0, p1

    if-ge p4, v0, :cond_2

    .line 2073
    aget-object v0, p2, p4

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "#"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 2075
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FF"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2076
    :cond_0
    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    long-to-int v1, v0

    .line 2077
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "V.co"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 2078
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    array-length v0, v0

    if-ge p4, v0, :cond_1

    .line 2079
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    aput v1, v0, p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 2081
    :catchall_0
    move-exception v0

    :cond_1
    :goto_1
    nop

    .line 2072
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 2083
    :cond_2
    const-string v0, "modern_custom_color"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2084
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz p0, :cond_3

    .line 2085
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->ss()V

    .line 2086
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->iv()V

    .line 2088
    :cond_3
    invoke-static {p3}, Lkl/ime/go/ModernKit;->updateAutofillBarColors(Landroid/content/Context;)V

    .line 2089
    const-string p0, "THEME"

    const-string p1, "Saved custom colors via Custom Color page"

    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 2090
    const-string p0, "Theme colors saved"

    invoke-static {p3, p0}, Lkl/ime/go/ModernKit;->showChangeToast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2091
    invoke-static {p3}, Lkl/ime/go/GOKSettingsUI;->finishWithFastSlide(Landroid/app/Activity;)V

    .line 2092
    return-void
.end method

.method static synthetic lambda$handleCustomColorActivity$13([Ljava/lang/String;Landroid/content/SharedPreferences;[Landroid/graphics/drawable/GradientDrawable;[Landroid/view/View;[Landroid/widget/EditText;Z)V
    .locals 3

    .line 2127
    if-eqz p5, :cond_3

    .line 2128
    const/4 p5, 0x0

    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_3

    .line 2129
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    if-eqz v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 2130
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v1, v1, Lkl/ime/oh/V;->co:[I

    aget v1, v1, v0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "V.co"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lkl/ime/go/ModernKit;->GREO_THEME_COLORS:[I

    aget v2, v2, v0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 2131
    :goto_1
    aget-object v2, p2, v0

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2132
    aget-object v2, p3, v0

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    .line 2133
    aget-object v2, p4, v0

    invoke-virtual {v2}, Landroid/widget/EditText;->isFocused()Z

    move-result v2

    if-nez v2, :cond_2

    .line 2134
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, p5

    const-string v1, "%08X"

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 2135
    aget-object v2, p4, v0

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 2136
    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 2137
    :cond_1
    aget-object v2, p4, v0

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2128
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2142
    :cond_3
    return-void
.end method

.method static synthetic lambda$handleCustomColorActivity$9(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 1923
    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->finishWithFastSlide(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$handleInlineSuggestionsResponse$2(Ljava/lang/Runnable;)V
    .locals 1

    .line 1278
    sget-object v0, Lkl/ime/go/ModernKit;->sMainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$handleInlineSuggestionsResponse$3(I[ILjava/util/List;ILandroid/content/Context;Landroid/widget/inline/InlineContentView;)V
    .locals 2

    .line 1282
    sget v0, Lkl/ime/go/ModernKit;->sAutofillRequestSeq:I

    if-eq p0, v0, :cond_0

    return-void

    .line 1283
    :cond_0
    const/4 p0, 0x0

    aget v0, p1, p0

    add-int/lit8 v0, v0, 0x1

    aput v0, p1, p0

    .line 1284
    if-eqz p5, :cond_1

    .line 1285
    invoke-interface {p2, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1287
    :cond_1
    aget p1, p1, p0

    if-lt p1, p3, :cond_4

    sget-object p1, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_4

    sget-object p1, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    if-eqz p1, :cond_4

    .line 1288
    sget-object p1, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1289
    invoke-static {p4}, Lkl/ime/go/ModernKit;->updateAutofillBarColors(Landroid/content/Context;)V

    .line 1290
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/widget/inline/InlineContentView;

    .line 1291
    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    .line 1293
    const/16 v0, 0x24

    invoke-static {p4, v0}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v0

    const/4 v1, -0x2

    invoke-direct {p5, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1295
    const/4 v0, 0x4

    invoke-static {p4, v0}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p4, v0}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p5, v1, p0, v0, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1296
    invoke-virtual {p3, p5}, Landroid/widget/inline/InlineContentView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1297
    sget-object p5, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    invoke-virtual {p5, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1298
    goto :goto_0

    .line 1299
    :cond_2
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    sget-object p1, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_3

    .line 1300
    sget-object p1, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p1, p0}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    goto :goto_1

    .line 1301
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result p0

    const/16 p1, 0x8

    if-eq p0, p1, :cond_4

    .line 1302
    sget-object p0, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p0, p1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 1305
    :cond_4
    :goto_1
    return-void
.end method

.method static synthetic lambda$handleModernPreferenceClick$4(Landroid/widget/EditText;Landroid/preference/EditTextPreference;Landroid/content/SharedPreferences;)V
    .locals 1

    .line 1627
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1628
    invoke-virtual {p1, p0}, Landroid/preference/EditTextPreference;->setText(Ljava/lang/String;)V

    .line 1629
    invoke-virtual {p1}, Landroid/preference/EditTextPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1630
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-virtual {p1}, Landroid/preference/EditTextPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1632
    :cond_0
    invoke-virtual {p1}, Landroid/preference/EditTextPreference;->getOnPreferenceChangeListener()Landroid/preference/Preference$OnPreferenceChangeListener;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1633
    invoke-virtual {p1}, Landroid/preference/EditTextPreference;->getOnPreferenceChangeListener()Landroid/preference/Preference$OnPreferenceChangeListener;

    move-result-object p2

    invoke-interface {p2, p1, p0}, Landroid/preference/Preference$OnPreferenceChangeListener;->onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z

    .line 1635
    :cond_1
    sget-object p0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    if-eqz p0, :cond_2

    sget-object p0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {p0}, Lkl/ime/oh/S;->l()V

    .line 1636
    :cond_2
    invoke-static {}, Lkl/ime/go/ModernKit;->liveRefresh()V

    .line 1637
    return-void
.end method

.method static synthetic lambda$handleModernPreferenceClick$5([Ljava/lang/CharSequence;Landroid/preference/ListPreference;Landroid/content/SharedPreferences;Landroid/widget/Button;Ljava/lang/String;[Ljava/lang/CharSequence;I)V
    .locals 1

    .line 1656
    aget-object p0, p0, p6

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1657
    invoke-virtual {p1, p0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 1658
    invoke-virtual {p1}, Landroid/preference/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1659
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-virtual {p1}, Landroid/preference/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1661
    :cond_0
    invoke-virtual {p1}, Landroid/preference/ListPreference;->getOnPreferenceChangeListener()Landroid/preference/Preference$OnPreferenceChangeListener;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1662
    invoke-virtual {p1}, Landroid/preference/ListPreference;->getOnPreferenceChangeListener()Landroid/preference/Preference$OnPreferenceChangeListener;

    move-result-object p2

    invoke-interface {p2, p1, p0}, Landroid/preference/Preference$OnPreferenceChangeListener;->onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z

    .line 1664
    :cond_1
    if-eqz p3, :cond_2

    .line 1665
    aget-object p0, p5, p6

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1667
    :cond_2
    sget-object p0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    if-eqz p0, :cond_3

    sget-object p0, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {p0}, Lkl/ime/oh/S;->l()V

    .line 1668
    :cond_3
    invoke-static {}, Lkl/ime/go/ModernKit;->liveRefresh()V

    .line 1669
    return-void
.end method

.method static synthetic lambda$importUserDictionaryFast$25(Landroid/content/Context;)V
    .locals 2

    .line 2839
    const-string v0, "Invalid format (Missing MLK_UDic_Begin)"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$importUserDictionaryFast$26(Landroid/content/Context;ILjava/lang/Runnable;)V
    .locals 2

    .line 2904
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Successfully imported ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " entri)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 2905
    if-eqz p2, :cond_0

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 2906
    :cond_0
    return-void
.end method

.method static synthetic lambda$importUserDictionaryFast$27(Landroid/content/Context;Ljava/lang/Throwable;)V
    .locals 2

    .line 2909
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to save: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$importUserDictionaryFast$28(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 19

    .line 2844
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "MLK_UDic_Begin"

    :try_start_0
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 2845
    const-string v5, "MLK_UDic_End"

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    .line 2846
    if-le v5, v4, :cond_0

    .line 2847
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v4, v3

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 2848
    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v4, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 2849
    :goto_0
    const-string v3, "\n"

    const/4 v4, -0x1

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 2850
    const-string v0, "^(.*)::(-?\\d+)::([^:\\r\\n]*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    .line 2851
    new-instance v5, Ljava/util/ArrayList;

    const/16 v0, 0x100

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 2852
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 2853
    sget-object v7, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;

    .line 2854
    const/4 v0, 0x0

    invoke-virtual {v6, v7, v0, v0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 2855
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 2856
    nop

    .line 2857
    array-length v9, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_1
    const-string v13, "appid"

    const-string v14, "locale"

    const-string v15, "frequency"

    const-string v10, "word"

    const-string v2, "user_dictionary"

    if-ge v11, v9, :cond_b

    :try_start_1
    aget-object v0, v3, v11

    .line 2858
    if-nez v0, :cond_1

    move-object/from16 v16, v3

    move-object/from16 v18, v4

    move/from16 v17, v9

    goto/16 :goto_3

    .line 2859
    :cond_1
    move-object/from16 v16, v3

    const-string v3, "\r"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    move/from16 v17, v9

    const/4 v9, 0x1

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v9

    const/4 v9, 0x0

    invoke-virtual {v0, v9, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 2860
    :cond_2
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v9, "MLK_UDic_"

    invoke-virtual {v3, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2861
    move-object/from16 v18, v4

    goto/16 :goto_3

    .line 2860
    :cond_3
    move-object/from16 v18, v4

    goto/16 :goto_3

    .line 2863
    :cond_4
    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 2864
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    move-object/from16 v18, v4

    const/16 v4, 0xa

    if-eqz v9, :cond_9

    .line 2865
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_5

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2866
    :cond_5
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2867
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2868
    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 2869
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_6

    goto :goto_3

    .line 2870
    :cond_6
    nop

    .line 2871
    const/4 v0, 0x2

    :try_start_2
    invoke-virtual {v3, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    const/16 v0, 0x64

    .line 2872
    :goto_2
    const/4 v9, 0x3

    :try_start_3
    invoke-virtual {v3, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 2873
    const-string v9, "null"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v3, ""

    .line 2874
    :cond_7
    invoke-static {v7}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v9

    .line 2875
    invoke-virtual {v9, v10, v4}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    .line 2876
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v15, v0}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 2877
    invoke-virtual {v0, v14, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 2878
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v13, v4}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 2879
    invoke-virtual {v0}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v0

    .line 2874
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2880
    add-int/lit8 v12, v12, 0x1

    .line 2881
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v3, 0xc8

    if-lt v0, v3, :cond_8

    .line 2882
    invoke-virtual {v6, v2, v5}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    .line 2883
    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 2885
    :cond_8
    goto :goto_3

    .line 2886
    :cond_9
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_a

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2887
    :cond_a
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2857
    :goto_3
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, p2

    move-object/from16 v3, v16

    move/from16 v9, v17

    move-object/from16 v4, v18

    goto/16 :goto_1

    .line 2890
    :cond_b
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_c

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    .line 2891
    invoke-static {v7}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 2892
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v10, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 2893
    const/16 v3, 0x64

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v15, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 2894
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v14, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 2895
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v13, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 2896
    invoke-virtual {v0}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v0

    .line 2891
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2897
    add-int/lit8 v12, v12, 0x1

    .line 2899
    :cond_c
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    .line 2900
    invoke-virtual {v6, v2, v5}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    .line 2902
    :cond_d
    nop

    .line 2903
    new-instance v0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda8;

    move-object/from16 v2, p3

    invoke-direct {v0, v1, v12, v2}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda8;-><init>(Landroid/content/Context;ILjava/lang/Runnable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v2, p2

    :try_start_4
    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 2910
    goto :goto_5

    .line 2907
    :catchall_1
    move-exception v0

    move-object/from16 v2, p2

    goto :goto_4

    :catchall_2
    move-exception v0

    .line 2908
    :goto_4
    const-string v3, "UD"

    const-string v4, "importUserDictionaryFast error"

    invoke-static {v3, v4, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2909
    new-instance v3, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda9;

    invoke-direct {v3, v1, v0}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda9;-><init>(Landroid/content/Context;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2911
    :goto_5
    return-void
.end method

.method static synthetic lambda$installCrashHandler$0(Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 4

    .line 334
    :try_start_0
    const-string v0, "CRASH"

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "unknown"

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Uncaught exception on thread "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 335
    :catchall_0
    move-exception v0

    :goto_1
    nop

    .line 336
    if-eqz p0, :cond_1

    .line 337
    invoke-interface {p0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 339
    :cond_1
    return-void
.end method

.method static synthetic lambda$setupIEActivity$14(Lkl/ime/oh/IE;Landroid/view/View;)V
    .locals 2

    .line 2274
    :try_start_0
    iget-object p1, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string p1, ""

    .line 2275
    :goto_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lkl/ime/oh/IE;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 2276
    if-eqz v0, :cond_2

    .line 2277
    const-string v1, "greo_ie"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 2278
    const-string p1, "Copied"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2282
    :cond_2
    goto :goto_1

    .line 2280
    :catchall_0
    move-exception p0

    .line 2281
    const-string p1, "IE"

    const-string v0, "Copy error"

    invoke-static {p1, v0, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2283
    :goto_1
    return-void
.end method

.method static synthetic lambda$setupIEActivity$15(Lkl/ime/oh/IE;Landroid/view/View;)V
    .locals 2

    .line 2291
    :try_start_0
    const-string p1, "clipboard"

    invoke-virtual {p0, p1}, Lkl/ime/oh/IE;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 2292
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 2293
    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 2294
    if-eqz p1, :cond_1

    .line 2295
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2296
    iput-object p1, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 2297
    iget-object v1, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2298
    :cond_0
    const-string p1, "Pasted"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2303
    :cond_1
    goto :goto_0

    .line 2301
    :catchall_0
    move-exception p0

    .line 2302
    const-string p1, "IE"

    const-string v0, "Paste error"

    invoke-static {p1, v0, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2304
    :goto_0
    return-void
.end method

.method static synthetic lambda$setupIEActivity$16(Lkl/ime/oh/IE;)V
    .locals 1

    .line 2325
    const/4 v0, 0x1

    sput-boolean v0, Lkl/ime/go/GOKSettingsUI;->sPendingUserDictReload:Z

    .line 2326
    invoke-virtual {p0}, Lkl/ime/oh/IE;->finish()V

    .line 2327
    return-void
.end method

.method static synthetic lambda$setupIEActivity$17(Lkl/ime/oh/IE;ZLjava/lang/String;ZLandroid/view/View;)V
    .locals 1

    .line 2316
    :try_start_0
    iget-object p4, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    if-eqz p4, :cond_0

    iget-object p4, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {p4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p4

    if-eqz p4, :cond_0

    iget-object p4, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {p4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p4

    invoke-interface {p4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p4

    goto :goto_0

    :cond_0
    iget-object p4, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    if-eqz p4, :cond_1

    iget-object p4, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string p4, ""

    .line 2317
    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2318
    iput-object p2, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 2319
    iget-object p4, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    if-eqz p4, :cond_3

    iget-object p4, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 2321
    :cond_2
    iput-object p4, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 2323
    :cond_3
    :goto_1
    if-eqz p3, :cond_4

    .line 2324
    iget-object p1, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    new-instance p2, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda13;

    invoke-direct {p2, p0}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda13;-><init>(Lkl/ime/oh/IE;)V

    invoke-static {p0, p1, p2}, Lkl/ime/go/ModernKit;->importUserDictionaryFast(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_2

    .line 2329
    :cond_4
    invoke-virtual {p0}, Lkl/ime/oh/IE;->onSave()V

    .line 2330
    if-eqz p1, :cond_5

    .line 2331
    invoke-virtual {p0}, Lkl/ime/oh/IE;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2337
    :cond_5
    :goto_2
    goto :goto_3

    .line 2334
    :catchall_0
    move-exception p1

    .line 2335
    const-string p2, "IE"

    const-string p3, "Apply/Save error"

    invoke-static {p2, p3, p1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2336
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Failed to apply: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 2338
    :goto_3
    return-void
.end method

.method static synthetic lambda$setupIEActivity$18(Lkl/ime/oh/IE;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 6

    .line 2346
    const-string p3, "EXPORT"

    invoke-static {p0}, Lkl/ime/go/ModernKit;->getAppStorageDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 2347
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2348
    const-string p1, "Storage folder unavailable"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 2349
    return-void

    .line 2351
    :cond_0
    iget-object v2, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string v2, ""

    .line 2352
    :goto_0
    iput-object v2, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 2353
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2355
    const/4 v4, 0x1

    :try_start_0
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 2356
    const-string v1, "UTF-8"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 2357
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 2358
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Saved "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " to "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 2359
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Saved to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2363
    goto :goto_1

    .line 2360
    :catchall_0
    move-exception p2

    .line 2361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed saving "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0, p2}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2362
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Failed to save "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ": "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 2364
    :goto_1
    return-void
.end method

.method static synthetic lambda$setupIEActivity$19(Lkl/ime/oh/IE;)V
    .locals 1

    .line 2429
    const/4 v0, 0x1

    sput-boolean v0, Lkl/ime/go/GOKSettingsUI;->sPendingUserDictReload:Z

    .line 2430
    invoke-virtual {p0}, Lkl/ime/oh/IE;->finish()V

    .line 2431
    return-void
.end method

.method static synthetic lambda$setupIEActivity$20(Lkl/ime/oh/IE;Ljava/lang/String;ZLjava/lang/String;IZLjava/lang/String;ZLandroid/view/View;)V
    .locals 19

    .line 2388
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v0, p3

    move/from16 v1, p4

    const-string v10, "IMPORT"

    invoke-static/range {p0 .. p0}, Lkl/ime/go/ModernKit;->getAppStorageDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 2389
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 2390
    const-string v0, "Storage folder unavailable"

    invoke-static {v8, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2391
    return-void

    .line 2393
    :cond_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2394
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    const/16 v7, 0xc

    const/16 v13, 0x14

    if-eqz v5, :cond_7

    const-wide/16 v14, 0x0

    if-nez p2, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v16

    cmp-long v5, v16, v14

    if-nez v5, :cond_1

    goto/16 :goto_4

    .line 2404
    :cond_1
    nop

    .line 2405
    :try_start_0
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v16
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v2, ""

    cmp-long v18, v16, v14

    if-lez v18, :cond_2

    .line 2406
    :try_start_1
    new-instance v14, Ljava/io/FileInputStream;

    invoke-direct {v14, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 2407
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/32 v11, 0x400000

    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v6, v5

    new-array v5, v6, [B

    .line 2408
    invoke-virtual {v14, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    .line 2409
    invoke-virtual {v14}, Ljava/io/FileInputStream;->close()V

    .line 2410
    if-lez v6, :cond_2

    new-instance v2, Ljava/lang/String;

    const-string v11, "UTF-8"

    invoke-direct {v2, v5, v3, v6, v11}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 2412
    :cond_2
    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->isIEContentMatchingOption(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 2413
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2414
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Isi file "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " does not match option "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2415
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2416
    const/high16 v0, 0x41600000    # 14.0f

    const/4 v1, 0x2

    invoke-virtual {v3, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2417
    invoke-static {v8, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {v8, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v8, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v4, 0x8

    invoke-static {v8, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v0, v1, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2418
    const-string v2, "File Mismatch"

    const-string v5, "OK"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move/from16 v4, p5

    const/4 v11, 0x1

    :try_start_2
    invoke-static/range {v1 .. v7}, Lkl/ime/go/ModernKit;->showUnifiedOptionDialog(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;ZLjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/app/Dialog;

    .line 2419
    return-void

    .line 2421
    :cond_3
    const/4 v11, 0x1

    if-eqz p2, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    move-object/from16 v2, p6

    goto :goto_0

    .line 2437
    :catchall_0
    move-exception v0

    goto/16 :goto_2

    .line 2422
    :cond_4
    :goto_0
    iput-object v2, v8, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 2423
    iget-object v1, v8, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    if-eqz v1, :cond_5

    .line 2424
    iget-object v1, v8, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2426
    :cond_5
    const-string v1, " from "

    const-string v3, "Imported "

    if-eqz p7, :cond_6

    .line 2427
    :try_start_3
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 2428
    new-instance v0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda2;

    invoke-direct {v0, v8}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda2;-><init>(Lkl/ime/oh/IE;)V

    invoke-static {v8, v2, v0}, Lkl/ime/go/ModernKit;->importUserDictionaryFast(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 2433
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->onSave()V

    .line 2434
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 2435
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Successfully imported "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2440
    :goto_1
    goto :goto_3

    .line 2437
    :catchall_1
    move-exception v0

    const/4 v11, 0x1

    .line 2438
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed importing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2439
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to import "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2441
    :goto_3
    return-void

    .line 2395
    :cond_7
    :goto_4
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2396
    const-string v4, "File "

    new-instance v5, Ljava/lang/StringBuilder;

    if-eqz p2, :cond_8

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " does not exist at:\n"

    goto :goto_5

    :cond_8
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " does not exist or is empty at:\n"

    :goto_5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n\nMake sure option ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") and filename ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") match, or tap Save first."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2397
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2398
    const/high16 v0, 0x41600000    # 14.0f

    const/4 v1, 0x2

    invoke-virtual {v3, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2399
    invoke-static {v8, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {v8, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v8, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v4, 0x8

    invoke-static {v8, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v0, v1, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2400
    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v2, "File Not Found"

    const-string v5, "OK"

    move-object/from16 v1, p0

    move/from16 v4, p5

    invoke-static/range {v1 .. v7}, Lkl/ime/go/ModernKit;->showUnifiedOptionDialog(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;ZLjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/app/Dialog;

    .line 2401
    return-void
.end method

.method static synthetic lambda$setupIEActivity$21(Lkl/ime/oh/IE;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 3

    .line 2458
    const-string p4, "RESET"

    :try_start_0
    iput-object p1, p0, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 2459
    iget-object v0, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 2460
    iget-object v0, p0, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2462
    :cond_0
    invoke-virtual {p0}, Lkl/ime/oh/IE;->onSave()V

    .line 2463
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getAppStorageDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 2464
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 2465
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2466
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 2467
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 2468
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 2470
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Cleared "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " entries (kept header/footer)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 2471
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Isi "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " cleared successfully"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2475
    goto :goto_0

    .line 2472
    :catchall_0
    move-exception p1

    .line 2473
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Failed resetting "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p4, p2, p1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2474
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Failed to reset "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ": "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 2476
    :goto_0
    return-void
.end method

.method static synthetic lambda$showModernClipboardPopup$22(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;Landroid/view/View;)V
    .locals 0

    .line 2666
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p0

    .line 2668
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2669
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p3

    goto :goto_0

    .line 2670
    :goto_1
    if-eqz p2, :cond_0

    if-ltz p0, :cond_0

    .line 2671
    invoke-interface {p2, p1, p0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 2673
    :cond_0
    return-void
.end method

.method static synthetic lambda$showModernClipboardPopup$23(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/widget/ScrollView;Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    .line 2684
    invoke-static {}, Lkl/ime/go/ModernKit;->deleteLastClipboardItem()Z

    move-result p4

    if-eqz p4, :cond_3

    .line 2685
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p4

    if-lez p4, :cond_0

    .line 2686
    const/4 p4, 0x0

    invoke-virtual {p0, p4}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 2688
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p4

    if-nez p4, :cond_1

    .line 2689
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 2690
    :cond_1
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    const/4 p1, 0x5

    if-gt p0, p1, :cond_2

    .line 2691
    invoke-virtual {p2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 2692
    const/4 p1, -0x2

    iput p1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 2693
    invoke-virtual {p2, p0}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2695
    :cond_2
    :goto_0
    const-string p0, "Last clipboard item deleted"

    const-string p1, "Last clipboard item deleted"

    invoke-static {p3, p0, p1}, Lkl/ime/go/ModernKit;->t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lkl/ime/go/ModernKit;->showChangeToast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2697
    :cond_3
    return-void
.end method

.method static synthetic lambda$showModernClipboardPopup$24(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 2717
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 2718
    :goto_0
    return-void
.end method

.method static synthetic lambda$showUnifiedChoiceDialog$6([Landroid/app/Dialog;Lkl/ime/go/ModernKit$IntConsumer;ILandroid/view/View;)V
    .locals 1

    .line 1710
    const/4 p3, 0x0

    aget-object v0, p0, p3

    if-eqz v0, :cond_0

    aget-object v0, p0, p3

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    aget-object p0, p0, p3

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 1711
    :cond_0
    if-eqz p1, :cond_1

    invoke-interface {p1, p2}, Lkl/ime/go/ModernKit$IntConsumer;->accept(I)V

    .line 1712
    :cond_1
    return-void
.end method

.method static synthetic lambda$showUnifiedOptionDialog$7(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 1786
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showUnifiedOptionDialog$8(Ljava/lang/Runnable;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 1801
    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 1802
    :cond_0
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1803
    return-void
.end method

.method public static liveRefresh()V
    .locals 1

    .line 1319
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    if-eqz v0, :cond_0

    .line 1320
    :try_start_0
    sget-object v0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v0, v0, Lkl/ime/oh/K;->d1:Lkl/ime/oh/K$D1;

    invoke-virtual {v0}, Lkl/ime/oh/K$D1;->rs1()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1322
    :cond_0
    :goto_0
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_1

    .line 1324
    :try_start_1
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->ss()V

    .line 1325
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 1326
    :catchall_1
    move-exception v0

    :goto_1
    nop

    .line 1328
    :cond_1
    return-void
.end method

.method public static logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 348
    nop

    .line 349
    if-eqz p2, :cond_0

    .line 350
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 352
    :cond_0
    const-string p2, "ERROR"

    invoke-static {p2, p0, p1}, Lkl/ime/go/ModernKit;->writeLogLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    return-void
.end method

.method public static logEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 344
    const-string v0, "INFO"

    invoke-static {v0, p0, p1}, Lkl/ime/go/ModernKit;->writeLogLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    return-void
.end method

.method public static makeEditText(Landroid/content/Context;Ljava/lang/String;IZII)Landroid/widget/EditText;
    .locals 1

    .line 2510
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2511
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2512
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 2513
    invoke-virtual {v0, p4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2514
    invoke-virtual {v0, p5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 2515
    const/4 p1, 0x2

    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, p2}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 2516
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2517
    invoke-static {p0, p3}, Lkl/ime/go/ModernKit;->getAppInputBg(Landroid/content/Context;Z)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2518
    const/4 p2, 0x1

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-static {p0, p3}, Lkl/ime/go/ModernKit;->getAppDivider(Landroid/content/Context;Z)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2519
    const/16 p2, 0xc

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2520
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2521
    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 2522
    const/16 p2, 0xa

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {v0, p1, p3, p1, p2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2523
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2527
    const/16 p2, 0x8

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2528
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2529
    return-object v0
.end method

.method private static makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;
    .locals 1

    .line 2494
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2495
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2496
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 2497
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setTextColor(I)V

    .line 2498
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2499
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2500
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2501
    const/16 p2, 0xe

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2502
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2503
    nop

    .line 2504
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 2506
    return-object v0
.end method

.method public static onClipboardPicked(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;I)Landroid/content/ClipData;
    .locals 6

    .line 878
    if-eqz p0, :cond_6

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-eqz v0, :cond_6

    if-ltz p2, :cond_6

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lt p2, v0, :cond_0

    goto/16 :goto_3

    .line 879
    :cond_0
    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v0, p2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipData;

    .line 881
    const-string v1, "CLIPBOARD"

    if-eqz p1, :cond_2

    if-eqz v0, :cond_2

    .line 882
    :try_start_0
    invoke-static {v0}, Lkl/ime/go/GOKSettingsUI;->markClipboardPicked(Landroid/content/ClipData;)V

    .line 883
    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-lez v2, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 884
    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lkl/ime/go/ModernKit;->sIgnoreNextClipText:Ljava/lang/String;

    .line 885
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xbb8

    add-long/2addr v2, v4

    sput-wide v2, Lkl/ime/go/ModernKit;->sIgnoreNextClipUntil:J

    .line 887
    :cond_1
    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 889
    :catchall_0
    move-exception p1

    .line 890
    const-string v2, "onClipboardPicked setPrimaryClip error"

    invoke-static {v1, v2, p1}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 891
    :cond_2
    :goto_0
    nop

    .line 893
    :goto_1
    nop

    .line 894
    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz p1, :cond_3

    sget-object p1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    goto :goto_2

    :cond_3
    sget-object p1, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 895
    :goto_2
    const/4 v2, 0x1

    if-eqz p1, :cond_4

    .line 896
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v3, "modern_cb_keep_permanent"

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 898
    :cond_4
    if-nez v2, :cond_5

    .line 899
    iget-object p1, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {p1, p2}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    .line 900
    invoke-static {p0}, Lkl/ime/go/ModernKit;->persistClipboardList(Lkl/ime/oh/CM;)V

    .line 902
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "onClipboardPicked idx="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " keep="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 903
    return-object v0

    .line 878
    :cond_6
    :goto_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static onClipboardUpdated(Lkl/ime/oh/CM;Landroid/content/ClipboardManager;)V
    .locals 13

    .line 825
    const-string v0, "CLIPBOARD"

    if-eqz p0, :cond_12

    if-nez p1, :cond_0

    goto/16 :goto_b

    .line 826
    :cond_0
    iget-object v1, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-nez v1, :cond_1

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    .line 827
    :cond_1
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v1, :cond_2

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    goto :goto_0

    :cond_2
    sget-object v1, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 828
    :goto_0
    if-eqz v1, :cond_3

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 829
    :goto_1
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    const-string v5, "modern_cb_unlimited"

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    const/4 v5, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v5, 0x0

    .line 830
    :goto_3
    if-eqz v2, :cond_6

    const-string v6, "modern_cb_limit"

    const/16 v7, 0x14

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    goto :goto_4

    :cond_6
    iget v6, p0, Lkl/ime/oh/CM;->sz:I

    :goto_4
    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-eqz v5, :gok_upd_capped

    const/16 v3, 0x270f

    goto :gok_upd_max_done

    :gok_upd_capped
    const/16 v6, 0x14

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    :gok_upd_max_done

    .line 832
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 834
    :try_start_0
    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p1

    .line 835
    if-eqz p1, :cond_11

    invoke-static {p1}, Lkl/ime/go/ModernKit;->gokIsSensitiveClip(Landroid/content/ClipData;)Z

    move-result v8

    if-nez v8, :cond_11

    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result v8

    if-nez v8, :cond_7

    goto/16 :goto_9

    .line 836
    :cond_7
    invoke-virtual {p1, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    .line 837
    if-eqz v8, :cond_10

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_8

    goto/16 :goto_8

    .line 838
    :cond_8
    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    .line 839
    invoke-static {v8}, Lkl/ime/go/GOKSettingsUI;->shouldSkipClipboardUpdate(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 840
    return-void

    .line 842
    :cond_9
    sget-wide v9, Lkl/ime/go/ModernKit;->sIgnoreNextClipUntil:J

    cmp-long v11, v6, v9

    if-gtz v11, :cond_a

    sget-object v9, Lkl/ime/go/ModernKit;->sIgnoreNextClipText:Ljava/lang/String;

    if-eqz v9, :cond_a

    sget-object v9, Lkl/ime/go/ModernKit;->sIgnoreNextClipText:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 843
    return-void

    .line 846
    :cond_a
    iget-wide v9, p0, Lkl/ime/oh/CM;->pt:J

    const-wide/16 v11, 0x320

    add-long/2addr v9, v11

    cmp-long v11, v6, v9

    if-gtz v11, :cond_b

    iget-object v9, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v9}, Ljava/util/LinkedList;->size()I

    move-result v9

    if-lez v9, :cond_b

    .line 847
    iget-object v9, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v9, v4, p1}, Ljava/util/LinkedList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 849
    :cond_b
    iget-object v9, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v9}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_c

    iget-object v9, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v9}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_c

    iget-object v9, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v9}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/ClipData;

    invoke-virtual {v9}, Landroid/content/ClipData;->getItemCount()I

    move-result v9

    if-lez v9, :cond_c

    .line 850
    iget-object v9, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v9}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/ClipData;

    invoke-virtual {v9, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    .line 851
    if-eqz v9, :cond_c

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 852
    iput-wide v6, p0, Lkl/ime/oh/CM;->pt:J

    .line 853
    return-void

    .line 856
    :cond_c
    iget-object v9, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {v9, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 858
    :goto_5
    if-nez v5, :cond_e

    .line 859
    :goto_6
    iget-object p1, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    if-le p1, v3, :cond_d

    .line 860
    iget-object p1, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :goto_6

    .line 862
    :cond_d
    iput v3, p0, Lkl/ime/oh/CM;->sz:I

    goto :goto_7

    .line 864
    :cond_e
    iget-object p1, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    const/16 v3, 0x10

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lkl/ime/oh/CM;->sz:I

    .line 866
    :goto_7
    iput-wide v6, p0, Lkl/ime/oh/CM;->pt:J

    .line 867
    invoke-static {p0}, Lkl/ime/go/ModernKit;->persistClipboardList(Lkl/ime/oh/CM;)V

    .line 868
    if-eqz v2, :cond_f

    const-string p1, "modern_save_clip_to_ud"

    invoke-interface {v2, p1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 869
    invoke-static {v1, v8}, Lkl/ime/go/ModernKit;->saveTextToUserDictionary(Landroid/content/Context;Ljava/lang/String;)Z

    .line 871
    :cond_f
    iget-object p0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onClipboardUpdated total="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 874
    goto :goto_a

    .line 837
    :cond_10
    :goto_8
    return-void

    .line 835
    :cond_11
    :goto_9
    return-void

    .line 872
    :catchall_0
    move-exception p0

    .line 873
    const-string p1, "onClipboardUpdated error"

    invoke-static {v0, p1, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 875
    :goto_a
    return-void

    .line 825
    :cond_12
    :goto_b
    return-void
.end method

.method public static onImeInitialized(Landroid/content/Context;)V
    .locals 3

    .line 736
    invoke-static {p0}, Lkl/ime/go/ModernKit;->initContext(Landroid/content/Context;)V

    .line 737
    const-string v0, "IME"

    const-string v1, "onImeInitialized"

    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 738
    invoke-static {p0}, Lkl/ime/go/ModernKit;->ensureFirstTimeDefaults(Landroid/content/Context;)V

    .line 739
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 740
    const-string v0, "modern_gboard_layout"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 741
    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 v2, 0x2

    const/4 v1, 0x1

    if-ne p0, v2, :cond_2

    .line 742
    :cond_0
    if-ne p0, v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-static {v1}, Lkl/ime/go/ModernKit;->applyGboardLayoutInternal(Z)V

    .line 744
    :cond_2
    return-void
.end method

.method public static onLayoutLoaded()V
    .locals 4

    .line 1100
    sget-boolean v0, Lkl/ime/go/ModernKit;->sApplyingCustomLayout:Z

    if-eqz v0, :cond_0

    return-void

    .line 1101
    :cond_0
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    goto :goto_0

    :cond_1
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 1102
    :goto_0
    if-eqz v0, :cond_6

    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    if-nez v1, :cond_2

    goto :goto_2

    .line 1104
    :cond_2
    :try_start_0
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1105
    const-string v1, "modern_gboard_layout"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 1106
    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v3, 0x2

    const/4 v2, 0x1

    if-ne v0, v3, :cond_5

    .line 1107
    :cond_3
    if-ne v0, v1, :cond_4

    const/4 v2, 0x1

    :cond_4
    invoke-static {v2}, Lkl/ime/go/ModernKit;->applyGboardLayoutInternal(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1111
    :cond_5
    goto :goto_1

    .line 1109
    :catchall_0
    move-exception v0

    .line 1110
    const-string v1, "LAYOUT"

    const-string v2, "onLayoutLoaded error"

    invoke-static {v1, v2, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1112
    :goto_1
    return-void

    .line 1102
    :cond_6
    :goto_2
    return-void
.end method

.method public static onNativeLayoutSelected()V
    .locals 4

    .line 1137
    const-string v0, "modern_gboard_layout"

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v1, :cond_0

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    goto :goto_0

    :cond_0
    sget-object v1, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 1138
    :goto_0
    if-nez v1, :cond_1

    return-void

    .line 1140
    :cond_1
    :try_start_0
    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1141
    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_2

    .line 1142
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1146
    :cond_2
    goto :goto_1

    .line 1144
    :catchall_0
    move-exception v0

    .line 1145
    const-string v1, "LAYOUT"

    const-string v2, "onNativeLayoutSelected error"

    invoke-static {v1, v2, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1147
    :goto_1
    return-void
.end method

.method private static gokClipboardKey()Ljavax/crypto/SecretKey;
    .locals 6
    :try_start_0
    const-string v0, "AndroidKeyStore"
    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;
    move-result-object v0
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V
    const-string v1, "gok_clipboard_key"
    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :cond_gen
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;
    move-result-object v0
    check-cast v0, Ljava/security/KeyStore$SecretKeyEntry;
    invoke-virtual {v0}, Ljava/security/KeyStore$SecretKeyEntry;->getSecretKey()Ljavax/crypto/SecretKey;
    move-result-object v0
    return-object v0
    :cond_gen
    new-instance v0, Landroid/security/keystore/KeyGenParameterSpec$Builder;
    const/4 v2, 0x3
    invoke-direct {v0, v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V
    const-string v1, "GCM"
    const/4 v2, 0x1
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0x0
    aput-object v1, v2, v3
    invoke-virtual {v0, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    move-result-object v0
    const-string v1, "NoPadding"
    const/4 v2, 0x1
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0x0
    aput-object v1, v2, v3
    invoke-virtual {v0, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    move-result-object v0
    const/16 v1, 0x100
    invoke-virtual {v0, v1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    move-result-object v0
    invoke-virtual {v0}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;
    move-result-object v0
    const-string v1, "AES"
    const-string v2, "AndroidKeyStore"
    invoke-static {v1, v2}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V
    invoke-virtual {v1}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    return-object v0
    :catchall_0
    move-exception v0
    const/4 v0, 0x0
    return-object v0
.end method

.method public static gokEncryptClipboard(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    if-nez p0, :cond_0
    return-object p0
    :cond_0
    :try_start_0
    invoke-static {}, Lkl/ime/go/ModernKit;->gokClipboardKey()Ljavax/crypto/SecretKey;
    move-result-object v0
    if-nez v0, :cond_1
    const-string p0, "[]"
    return-object p0
    :cond_1
    const-string v1, "AES/GCM/NoPadding"
    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object v1
    const/4 v2, 0x1
    invoke-virtual {v1, v2, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
    invoke-virtual {v1}, Ljavax/crypto/Cipher;->getIV()[B
    move-result-object v0
    const-string v2, "UTF-8"
    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p0
    invoke-virtual {v1, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object p0
    array-length v1, v0
    array-length v2, p0
    add-int/2addr v1, v2
    new-array v1, v1, [B
    const/4 v2, 0x0
    array-length v3, v0
    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    array-length v0, v0
    array-length v2, p0
    const/4 v3, 0x0
    invoke-static {p0, v3, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    const/4 p0, 0x2
    invoke-static {v1, p0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object p0
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "enc1:"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    return-object p0
    :catchall_0
    move-exception p0
    const-string p0, "[]"
    return-object p0
.end method

.method public static gokDecryptClipboard(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    if-nez p0, :cond_0
    return-object p0
    :cond_0
    const-string v0, "enc1:"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_1
    return-object p0
    :cond_1
    :try_start_0
    const/4 v0, 0x5
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    const/4 v0, 0x2
    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object p0
    invoke-static {}, Lkl/ime/go/ModernKit;->gokClipboardKey()Ljavax/crypto/SecretKey;
    move-result-object v0
    if-nez v0, :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;
    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V
    throw p0
    :cond_2
    const/16 v1, 0xc
    new-array v2, v1, [B
    const/4 v3, 0x0
    invoke-static {p0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    array-length v3, p0
    sub-int/2addr v3, v1
    const-string v4, "AES/GCM/NoPadding"
    invoke-static {v4}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object v4
    new-instance v5, Ljavax/crypto/spec/GCMParameterSpec;
    const/16 v6, 0x80
    invoke-direct {v5, v6, v2}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V
    const/4 v2, 0x2
    invoke-virtual {v4, v2, v0, v5}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    invoke-virtual {v4, p0, v1, v3}, Ljavax/crypto/Cipher;->doFinal([BII)[B
    move-result-object p0
    new-instance v0, Ljava/lang/String;
    const-string v1, "UTF-8"
    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    move-object p0, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    return-object p0
    :catchall_0
    move-exception p0
    const-string p0, "[]"
    return-object p0
.end method

.method public static persistClipboardList(Lkl/ime/oh/CM;)V
    .locals 5

    .line 933
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    goto :goto_0

    :cond_0
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    .line 934
    :goto_0
    if-eqz v0, :cond_4

    if-eqz p0, :cond_4

    iget-object v1, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-nez v1, :cond_1

    goto :goto_3

    .line 936
    :cond_1
    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokTrimClipboard(Lkl/ime/oh/CM;)V

    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 937
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 938
    iget-object p0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ClipData;

    .line 939
    if-eqz v3, :cond_2

    invoke-static {v3}, Lkl/ime/go/ModernKit;->gokIsSensitiveClip(Landroid/content/ClipData;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-lez v4, :cond_2

    .line 940
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    .line 941
    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_2

    .line 942
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 943
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 944
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 947
    :cond_2
    goto :goto_1

    .line 948
    :cond_3
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    # item15: skip the disk writes when the history JSON is unchanged
    # since the last successful persist in this process. A new copy,
    # a delete, or a trim changes the JSON and is written as before.
    sget-object v3, Lkl/ime/go/ModernKit;->sLastClipboardJson:Ljava/lang/String;

    if-eqz v3, :gok15_write

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :gok15_skip

    :gok15_write
    invoke-static {v0}, Lkl/ime/go/ModernKit;->getClipboardPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "modern_clipboard_history_v1"

    invoke-static {v1}, Lkl/ime/go/ModernKit;->gokEncryptClipboard(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    # GOK: clipboard file restored - mirror history to local clipboard.txt
    # 0.1.3: permanent clipboard on -> merge instead of mirror, so items
    # deleted from the keyboard stay in clipboard.txt and new copies are
    # still added to the file
    invoke-static {v0}, Lkl/ime/go/ModernKit;->gokIsClipboardUnlimited(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :gok013_mirror_txt

    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->writeClipboardTxtPreserving(Landroid/content/Context;Ljava/util/List;)V

    goto :gok013_txt_written

    :gok013_mirror_txt
    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->writeClipboardTxt(Landroid/content/Context;Ljava/util/List;)V

    :gok013_txt_written

    sput-object v1, Lkl/ime/go/ModernKit;->sLastClipboardJson:Ljava/lang/String;

    :gok15_skip
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 955
    goto :goto_2

    .line 953
    :catchall_0
    move-exception p0

    .line 954
    const-string v0, "CLIPBOARD"

    const-string v1, "persistClipboardList error"

    invoke-static {v0, v1, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 956
    :goto_2
    return-void

    .line 934
    :cond_4
    :goto_3
    return-void
.end method

.method public static playKeySound(Landroid/media/AudioManager;ZIF)V
    .locals 2

    .line 1417
    if-nez p1, :cond_5

    if-nez p0, :cond_0

    goto :goto_4

    .line 1418
    :cond_0
    const/4 p1, 0x0

    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float p1, p3, p1

    if-gtz p1, :cond_1

    cmpl-float v1, p3, v0

    if-eqz v1, :cond_1

    return-void

    .line 1420
    :cond_1
    nop

    .line 1421
    const/4 v1, 0x5

    if-ne p2, v1, :cond_2

    .line 1422
    const/4 p2, 0x0

    .line 1424
    :cond_2
    const/high16 v1, 0x42c80000    # 100.0f

    cmpl-float v1, p3, v1

    if-eqz v1, :cond_4

    if-gez p1, :cond_3

    goto :goto_0

    .line 1426
    :cond_3
    const/high16 p1, 0x3f800000    # 1.0f

    :try_start_0
    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const p3, 0x3e19999a    # 0.15f

    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_1

    .line 1425
    :cond_4
    :goto_0
    nop

    .line 1427
    :goto_1
    invoke-virtual {p0, p2, v0}, Landroid/media/AudioManager;->playSoundEffect(IF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1428
    :goto_2
    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_2

    .line 1429
    :goto_3
    return-void

    .line 1417
    :cond_5
    :goto_4
    return-void
.end method

.method public static prefSuffix()Ljava/lang/String;
    .locals 1

    .line 1315
    sget-object v0, Lkl/ime/oh/V;->m:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lkl/ime/oh/V;->m:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method


.method public static expandedSuggestionLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    if-eqz p0, :gok_el_done
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 0x1
    if-ne v0, v1, :gok_el_done
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C
    move-result v0
    shr-int/lit8 v1, v0, 0x8
    const/16 v2, 0xf8
    if-ne v1, v2, :gok_el_done
    sget-object v1, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;
    if-eqz v1, :gok_el_done
    invoke-virtual {v1, v0}, Lkl/ime/oh/L;->f8s(C)Ljava/lang/String;
    move-result-object p0
    :gok_el_done
    return-object p0
.end method

.method public static applyExpandedSuggestionPaint(Landroid/graphics/Paint;Ljava/lang/String;)V
    .locals 3
    if-eqz p0, :gok_ep_done
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;
    if-eqz p1, :gok_ep_set
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v1
    const/4 v2, 0x1
    if-ne v1, v2, :gok_ep_set
    const/4 v1, 0x0
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C
    move-result v1
    const v2, 0x2713
    if-eq v1, v2, :gok_ep_set
    const v2, 0x2714
    if-eq v1, v2, :gok_ep_set
    const/16 v2, 0xe000
    if-lt v1, v2, :gok_ep_check2
    const v2, 0xf8ff
    if-gt v1, v2, :gok_ep_check2
    goto :gok_ep_icon
    :gok_ep_check2
    const v2, 0x2398
    if-eq v1, v2, :gok_ep_icon
    const v2, 0x2702
    if-eq v1, v2, :gok_ep_icon
    const v2, 0x23f1
    if-ne v1, v2, :gok_ep_set
    :gok_ep_icon
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    if-eqz v0, :gok_ep_default
    iget-object v0, v0, Lkl/ime/oh/V;->sf:Landroid/graphics/Typeface;
    if-nez v0, :gok_ep_set
    :gok_ep_default
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;
    :gok_ep_set
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    :gok_ep_done
    return-void
.end method

.method public static readClipboardTxt(Landroid/content/Context;)Ljava/util/List;
    .locals 6

    # GOK: Saved Copy History reads the local clipboard.txt file itself.
    # Copies are written to that file automatically on every clipboard
    # change (onClipboardUpdated -> persistClipboardList ->
    # writeClipboardTxt). No prefs fallback, no cloud.
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :gok_rc_done

    :try_start_gok_rc
    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokClipboardFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :gok_rc_done

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :gok_rc_done

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :gok_rc_done

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int v3, v3

    new-array v3, v3, [B

    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, v3, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v2, "\\n(?:\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014|---GREO_CLIP---)\\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :gok_rc_loop
    if-ge v3, v2, :gok_rc_done

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :gok_rc_next

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :gok_rc_next
    add-int/lit8 v3, v3, 0x1

    goto :gok_rc_loop

    :try_end_gok_rc
    .catchall {:try_start_gok_rc .. :try_end_gok_rc} :gok_rc_catch

    :gok_rc_done
    return-object v0

    :gok_rc_catch
    move-exception v1

    return-object v0
.end method

.method public static readIntPref(Landroid/content/SharedPreferences;Ljava/lang/String;I)I
    .locals 1

    .line 1332
    :try_start_0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 1333
    :catch_0
    move-exception v0

    .line 1335
    :try_start_1
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return p0

    .line 1336
    :catchall_0
    move-exception p0

    .line 1337
    return p2
.end method

.method private static readLogsText(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    .line 398
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getLogDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 399
    if-nez p0, :cond_0

    const-string p0, "(Folder unavailable)"

    return-object p0

    .line 400
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "logs.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 401
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-nez p0, :cond_1

    goto :goto_0

    .line 402
    :cond_1
    const p0, 0x8000

    invoke-static {v0, p0}, Lkl/ime/go/ModernKit;->readTailBytes(Ljava/io/File;I)[B

    move-result-object p0

    .line 404
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 405
    :catchall_0
    move-exception p0

    .line 406
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(Failed to read logs.txt: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 401
    :cond_2
    :goto_0
    const-string p0, "(No logs recorded yet)"

    return-object p0
.end method

.method private static readTailBytes(Ljava/io/File;I)[B
    .locals 9

    .line 379
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 380
    int-to-long v3, p1

    sub-long v5, v1, v3

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 381
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 382
    cmp-long p0, v5, v7

    if-lez p0, :cond_0

    invoke-virtual {p1, v5, v6}, Ljava/io/FileInputStream;->skip(J)J

    .line 383
    :cond_0
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int p0, v1

    new-array v1, p0, [B

    .line 384
    invoke-virtual {p1, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    .line 385
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V

    .line 386
    if-lez v2, :cond_1

    if-ge v2, p0, :cond_1

    .line 387
    new-array p0, v2, [B

    .line 388
    invoke-static {v1, v0, p0, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 389
    return-object p0

    .line 391
    :cond_1
    if-lez v2, :cond_2

    goto :goto_0

    :cond_2
    new-array v1, v0, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-object v1

    .line 392
    :catchall_0
    move-exception p0

    .line 393
    new-array p0, v0, [B

    return-object p0
.end method

.method public static refreshHomeIfThemeChanged(Landroid/app/Activity;)V
    .locals 2

    .line 1409
    if-nez p0, :cond_0

    return-void

    .line 1410
    :cond_0
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isAppDarkMode(Landroid/content/Context;)Z

    move-result v0

    .line 1411
    sget-object v1, Lkl/ime/go/ModernKit;->sLastHomeDarkMode:Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    sget-object v1, Lkl/ime/go/ModernKit;->sLastHomeDarkMode:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eq v1, v0, :cond_2

    .line 1412
    :cond_1
    invoke-static {p0}, Lkl/ime/go/ModernKit;->setupModernHome(Landroid/app/Activity;)V

    .line 1414
    :cond_2
    return-void
.end method

.method public static resetAllToDefaults(Landroid/content/Context;)V
    .locals 11

    .line 556
    invoke-static {p0}, Lkl/ime/go/ModernKit;->initContext(Landroid/content/Context;)V

    .line 557
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getClipboardPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 558
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 559
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 561
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getSavedSettingsTxtFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 562
    nop

    .line 563
    const-string v2, "CONFIG"

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 564
    invoke-static {v1, v0}, Lkl/ime/go/ModernKit;->importVerbatimSettingsFile(Ljava/io/File;Landroid/content/SharedPreferences;)Z

    move-result v1

    .line 565
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "resetAllToDefaults from settings.txt="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 563
    :cond_0
    const/4 v1, 0x0

    .line 567
    :goto_0
    if-nez v1, :cond_1

    .line 568
    invoke-static {p0, v0}, Lkl/ime/go/ModernKit;->importVerbatimSettingsAsset(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 569
    const-string v4, "resetAllToDefaults from built-in DefaultSettings"

    invoke-static {v2, v4}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 573
    const-string v5, "modern_init_greo_v4"

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 574
    const-string v5, "modern_gboard_layout"

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 575
    :cond_2
    const-string v7, "modern_key_shape"

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    invoke-interface {v4, v7, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 576
    :cond_3
    const-string v7, "modern_keep_open_autofill"

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-interface {v4, v7, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 577
    :cond_4
    const-string v7, "modern_hide_change_popup"

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5

    invoke-interface {v4, v7, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 578
    :cond_5
    const-string v7, "modern_cb_unlimited"

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-interface {v4, v7, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 579
    :cond_6
    const-string v7, "modern_cb_limit"

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_7

    const/16 v8, 0x14

    invoke-interface {v4, v7, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 580
    :cond_7
    const-string v7, "modern_cb_keep_permanent"

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_8

    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 582
    :cond_8
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    # R8: neutral per-device geometry/ver after importing defaults
    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokApplyNeutralDefaults(Landroid/content/Context;)V

    .line 584
    sget-object v4, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    if-eqz v4, :cond_9

    .line 585
    :try_start_0
    sget-object v4, Lkl/ime/oh/S;->s:Lkl/ime/oh/S;

    invoke-virtual {v4}, Lkl/ime/oh/S;->l()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    const-string v7, "S.s.l error"

    invoke-static {v2, v7, v4}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 587
    :cond_9
    :goto_1
    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;

    move-result-object v2

    .line 588
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    const-string v7, ".L"

    if-eqz v4, :cond_12

    .line 589
    :try_start_1
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v4}, Lkl/ime/oh/V;->ls()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v4

    .line 590
    :goto_2
    const-string v4, "V.FB"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lkl/ime/oh/V;->fb:Z

    .line 591
    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lkl/ime/go/ModernKit;->gokIsFloatable(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v4

    sput-boolean v4, Lkl/ime/oh/V;->fd:Z

    .line 592
    const-string v4, "V.ds"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lkl/ime/oh/V;->ds:Z

    .line 593
    sget-object v4, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    if-eqz v4, :cond_a

    .line 594
    :try_start_2
    sget-object v4, Lkl/ime/oh/V;->p:Landroid/graphics/Paint;

    sget-boolean v8, Lkl/ime/oh/V;->fb:Z

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setFakeBoldText(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v4

    .line 596
    :cond_a
    :goto_3
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V.bh"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    const/16 v9, 0x18

    goto :goto_4

    :cond_b
    const/16 v9, 0x1f

    :goto_4
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/V;->bh:I

    .line 597
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V.bm"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/16 v10, 0xf

    if-eqz v9, :cond_c

    const/16 v9, 0xf

    goto :goto_5

    :cond_c
    const/16 v9, 0x13

    :goto_5
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/V;->bm:I

    .line 598
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V.tm"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/V;->tm:I

    .line 599
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V.brh"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d

    const/16 v9, 0x24

    goto :goto_6

    :cond_d
    const/16 v9, 0x27

    :goto_6
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/V;->brh:I

    .line 600
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V.WP"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    iput-boolean v8, v4, Lkl/ime/oh/V;->wp:Z

    .line 601
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v4, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    if-eqz v4, :cond_e

    .line 602
    :try_start_3
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v4, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {v4}, Lkl/ime/oh/V$PV;->swp()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v4

    .line 604
    :cond_e
    :goto_7
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V.X"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/V;->mX:I

    .line 605
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V.Y"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f

    const/16 v9, 0x172

    goto :goto_8

    :cond_f
    const/16 v9, 0x68b

    :goto_8
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/V;->mY:I

    .line 606
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V.W"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10

    const/16 v9, 0x44b

    goto :goto_9

    :cond_10
    const/16 v9, 0x438

    :goto_9
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/V;->mW:I

    .line 607
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V.H"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11

    const/16 v9, 0x1fd

    goto :goto_a

    :cond_11
    const/16 v9, 0x2f0

    :goto_a
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/V;->mH:I

    .line 609
    :cond_12
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz v4, :cond_19

    .line 610
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "K.rx"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_13

    const v9, 0x4019999a    # 2.4f

    goto :goto_b

    :cond_13
    const/high16 v9, 0x40900000    # 4.5f

    :goto_b
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v8

    iput v8, v4, Lkl/ime/oh/K;->rx:F

    .line 611
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "K.gw"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_14

    const/4 v9, 0x7

    goto :goto_c

    :cond_14
    const/16 v9, 0xa

    :goto_c
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/K;->gw:I

    .line 612
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "K.gh"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_15

    const/16 v9, 0x12

    goto :goto_d

    :cond_15
    const/16 v9, 0x11

    :goto_d
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/K;->gh:I

    .line 613
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "K.pd"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/K;->pd:I

    .line 614
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "K.th"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_16

    const/16 v9, 0x22

    goto :goto_e

    :cond_16
    const/16 v9, 0x20

    :goto_e
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/K;->th1:I

    .line 615
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "K.fs"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_17

    const/16 v9, 0x62

    goto :goto_f

    :cond_17
    const/16 v9, 0x5e

    :goto_f
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iput v8, v4, Lkl/ime/oh/K;->fs:I

    .line 616
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "K.fs2"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    const/16 v2, 0x3a

    goto :goto_10

    :cond_18
    const/16 v2, 0x3f

    :goto_10
    invoke-interface {v0, v8, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v4, Lkl/ime/oh/K;->fs2:I

    .line 617
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const-string v4, "K.sal"

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v2, Lkl/ime/oh/K;->sal1:Z

    .line 618
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const-string v4, "K.au"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v2, Lkl/ime/oh/K;->auc:Z

    .line 619
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    const-string v4, "K.ss1"

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v2, Lkl/ime/oh/K;->sh:Z

    .line 620
    sget-object v2, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v2, v2, Lkl/ime/oh/K;->ra:[I

    if-eqz v2, :cond_19

    .line 621
    const/4 v2, 0x0

    :goto_11
    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->ra:[I

    array-length v4, v4

    if-ge v2, v4, :cond_19

    sget-object v4, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    iget-object v4, v4, Lkl/ime/oh/K;->ra:[I

    aput v3, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 624
    :cond_19
    if-eqz v1, :cond_1d

    const-string v1, "V.co0"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 625
    sget-object v1, Lkl/ime/go/ModernKit;->GREO_THEME_COLORS:[I

    array-length v1, v1

    new-array v2, v1, [I

    .line 626
    const/4 v4, 0x0

    :goto_12
    if-ge v4, v1, :cond_1a

    .line 627
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "V.co"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lkl/ime/go/ModernKit;->GREO_THEME_COLORS:[I

    aget v8, v8, v4

    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    aput v7, v2, v4

    .line 626
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 629
    :cond_1a
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v4, :cond_1c

    .line 630
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    const-string v7, "V.dt"

    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    iput-boolean v7, v4, Lkl/ime/oh/V;->dt:Z

    .line 631
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v4, Lkl/ime/oh/V;->co:[I

    if-eqz v4, :cond_1b

    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v4, Lkl/ime/oh/V;->co:[I

    array-length v4, v4

    if-lt v4, v1, :cond_1b

    .line 632
    sget-object v4, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v4, v4, Lkl/ime/oh/V;->co:[I

    invoke-static {v2, v3, v4, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_13

    .line 634
    :cond_1b
    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iput-object v2, v1, Lkl/ime/oh/V;->co:[I

    .line 637
    :cond_1c
    :goto_13
    invoke-static {p0}, Lkl/ime/go/ModernKit;->updateAutofillBarColors(Landroid/content/Context;)V

    .line 638
    goto :goto_14

    .line 639
    :cond_1d
    const/4 v1, 0x5

    invoke-static {p0, v1}, Lkl/ime/go/ModernKit;->applyTheme(Landroid/content/Context;I)V

    .line 641
    :goto_14
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz p0, :cond_1e

    .line 642
    :try_start_4
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->us()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_15

    :catchall_4
    move-exception p0

    .line 643
    :goto_15
    :try_start_5
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->snap()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_16

    :catchall_5
    move-exception p0

    .line 644
    :goto_16
    :try_start_6
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->update()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_17

    :catchall_6
    move-exception p0

    .line 645
    :goto_17
    :try_start_7
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->ss()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_18

    :catchall_7
    move-exception p0

    .line 646
    :goto_18
    :try_start_8
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {p0}, Lkl/ime/oh/V;->iv()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_19

    :catchall_8
    move-exception p0

    .line 648
    :cond_1e
    :goto_19
    sget-object p0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    if-eqz p0, :cond_22

    .line 649
    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 650
    if-eq p0, v6, :cond_20

    const/4 v0, 0x2

    if-ne p0, v0, :cond_1f

    goto :goto_1a

    .line 653
    :cond_1f
    :try_start_9
    sget-object p0, Lkl/ime/oh/M;->l:Lkl/ime/oh/L;

    invoke-virtual {p0}, Lkl/ime/oh/L;->ul()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    goto :goto_1b

    :catchall_9
    move-exception p0

    goto :goto_1b

    .line 651
    :cond_20
    :goto_1a
    if-ne p0, v6, :cond_21

    const/4 v3, 0x1

    :cond_21
    invoke-static {v3}, Lkl/ime/go/ModernKit;->applyGboardLayoutInternal(Z)V

    .line 656
    :cond_22
    :goto_1b
    invoke-static {}, Lkl/ime/go/ModernKit;->liveRefresh()V

    .line 657
    return-void
.end method

.method private static resolveIEOptionAndFile(Lkl/ime/oh/IE;)[Ljava/lang/String;
    .locals 2

    .line 2154
    instance-of v0, p0, Lkl/ime/oh/IESet;

    if-eqz v0, :cond_2

    .line 2155
    invoke-virtual {p0}, Lkl/ime/oh/IE;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lkl/ime/oh/IE;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string v0, "thm"

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    .line 2156
    :cond_0
    if-eqz v1, :cond_1

    const-string p0, "Theme"

    const-string v0, "theme.txt"

    goto :goto_0

    :cond_1
    const-string p0, "Settings"

    const-string v0, "settings.txt"

    :goto_0
    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2157
    :cond_2
    instance-of v0, p0, Lkl/ime/oh/IEUD;

    if-eqz v0, :cond_3

    .line 2158
    const-string p0, "User Dictionary"

    const-string v0, "user_dictionary.txt"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2159
    :cond_3
    instance-of v0, p0, Lkl/ime/oh/IEAT;

    if-eqz v0, :cond_4

    .line 2160
    const-string p0, "Autotext"

    const-string v0, "autotext.txt"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2161
    :cond_4
    instance-of p0, p0, Lkl/ime/oh/IENW;

    if-eqz p0, :cond_5

    .line 2162
    const-string p0, "Next Word"

    const-string v0, "next_word.txt"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2164
    :cond_5
    const-string p0, "Export"

    const-string v0, "export.txt"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static resolveMaterialYouColors(Landroid/content/Context;Z)[I
    .locals 23

    .line 961
    move-object/from16 v0, p0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_1

    .line 963
    const v1, 0x106003a

    const v2, 0x1060028

    if-nez p1, :cond_0

    .line 964
    const v3, 0x106002c

    :try_start_0
    invoke-virtual {v0, v3}, Landroid/content/Context;->getColor(I)I

    move-result v16

    .line 965
    const v3, 0x106001d

    invoke-virtual {v0, v3}, Landroid/content/Context;->getColor(I)I

    move-result v20

    .line 966
    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v17

    .line 967
    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v7

    .line 968
    const v1, 0x1060042

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v8

    .line 969
    const v1, 0x106003f

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v22

    .line 970
    const v1, 0x1060032

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v21

    .line 971
    const/high16 v10, 0x24000000

    const/4 v11, 0x0

    const/high16 v12, 0x20000000

    const/4 v13, 0x0

    move/from16 v4, v16

    move/from16 v5, v20

    move/from16 v6, v17

    move/from16 v9, v22

    move/from16 v14, v20

    move/from16 v15, v17

    move/from16 v18, v21

    move/from16 v19, v21

    filled-new-array/range {v4 .. v22}, [I

    move-result-object v0

    return-object v0

    .line 978
    :cond_0
    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v13

    .line 979
    const v2, 0x1060034

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v17

    .line 980
    const v2, 0x106001f

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v14

    .line 981
    const v2, 0x1060033

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v11

    .line 982
    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v5

    .line 983
    const v1, 0x106003b

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v19

    .line 984
    const v1, 0x106002f

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v18

    invoke-static/range {v18 .. v18}, Lkl/ime/go/ModernKit;->brightenRgb20(I)I

    move-result v18

    .line 985
    const/high16 v7, 0x45000000    # 2048.0f

    const/4 v8, 0x0

    const/high16 v9, 0x35000000

    const/4 v10, 0x0

    move v1, v13

    move/from16 v2, v17

    move v3, v14

    move v4, v11

    move/from16 v6, v19

    move v12, v14

    move/from16 v15, v18

    move/from16 v16, v18

    filled-new-array/range {v1 .. v19}, [I

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 992
    :catchall_0
    move-exception v0

    .line 994
    :cond_1
    sget-object v0, Lkl/ime/go/ModernKit;->GBOARD_THEMES:[[I

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    aget-object v0, v0, v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    aget-object v0, v0, v1

    :goto_0
    return-object v0
.end method

.method public static restoreItemTextSizeForC(Lkl/ime/oh/C;IF)V
    .locals 0

    .line 1131
    if-nez p1, :cond_0

    if-eqz p0, :cond_0

    iget-boolean p1, p0, Lkl/ime/oh/C;->emj:Z

    if-eqz p1, :cond_0

    iget-boolean p0, p0, Lkl/ime/oh/C;->moved:Z

    if-eqz p0, :cond_0

    sget-object p0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    if-eqz p0, :cond_0

    .line 1132
    sget-object p0, Lkl/ime/oh/M;->k:Lkl/ime/oh/K;

    invoke-virtual {p0, p2}, Lkl/ime/oh/K;->sts(F)V

    .line 1134
    :cond_0
    return-void
.end method

.method public static saveTextToUserDictionary(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    .line 2775
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 2776
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2777
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 2779
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 2780
    sget-object v1, Landroid/provider/UserDictionary$Words;->CONTENT_URI:Landroid/net/Uri;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2782
    :try_start_1
    const-string v2, "word=?"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2783
    :catchall_0
    move-exception v2

    :goto_0
    nop

    .line 2784
    :try_start_2
    new-instance v2, Landroid/content/ContentValues;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Landroid/content/ContentValues;-><init>(I)V

    .line 2785
    const-string v3, "word"

    invoke-virtual {v2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2786
    const-string p1, "frequency"

    const/16 v3, 0xfa

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2787
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2788
    const-string v3, "locale"

    invoke-virtual {v2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2789
    const-string p1, "appid"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2790
    invoke-virtual {p0, v1, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2791
    if-eqz p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    .line 2792
    :catchall_1
    move-exception p0

    .line 2793
    const-string p1, "UD"

    const-string v1, "saveTextToUserDictionary error"

    invoke-static {p1, v1, p0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2794
    return v0

    .line 2775
    :cond_3
    :goto_1
    return v0
.end method

.method public static scheduleClearAutofillBar()V
    .locals 4

    .line 1225
    sget-object v0, Lkl/ime/go/ModernKit;->sMainHandler:Landroid/os/Handler;

    sget-object v1, Lkl/ime/go/ModernKit;->sClearAutofillRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1226
    sget-object v0, Lkl/ime/go/ModernKit;->sMainHandler:Landroid/os/Handler;

    sget-object v1, Lkl/ime/go/ModernKit;->sClearAutofillRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1227
    return-void
.end method

.method public static setupIEActivity(Lkl/ime/oh/IE;)V
    .locals 23

    .line 2184
    move-object/from16 v10, p0

    const-string v1, "ebox"

    const-string v2, "id"

    if-nez v10, :cond_0

    return-void

    .line 2185
    :cond_0
    invoke-static/range {p0 .. p0}, Lkl/ime/go/ModernKit;->initContext(Landroid/content/Context;)V

    .line 2186
    invoke-static/range {p0 .. p0}, Lkl/ime/go/ModernKit;->resolveIEOptionAndFile(Lkl/ime/oh/IE;)[Ljava/lang/String;

    move-result-object v0

    .line 2187
    const/4 v11, 0x0

    aget-object v12, v0, v11

    .line 2188
    const/4 v3, 0x1

    aget-object v13, v0, v3

    .line 2189
    const-string v0, "Autotext"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "Next Word"

    if-nez v4, :cond_2

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v14, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v14, 0x1

    .line 2190
    :goto_1
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, ""

    if-eqz v0, :cond_3

    .line 2191
    const-string v0, "MLK_AText_Begin\nMLK_AText_End\n"

    move-object v15, v0

    goto :goto_2

    .line 2192
    :cond_3
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "MLK_Bigram_Begin\nMLK_Bigram_End\n"

    move-object v15, v0

    goto :goto_2

    :cond_4
    move-object v15, v4

    .line 2193
    :goto_2
    if-eqz v14, :cond_6

    iget-object v0, v10, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    if-eqz v0, :cond_5

    iget-object v0, v10, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2194
    :cond_5
    iput-object v15, v10, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 2196
    :cond_6
    invoke-static/range {p0 .. p0}, Lkl/ime/go/ModernKit;->isAppDarkMode(Landroid/content/Context;)Z

    move-result v9

    .line 2197
    invoke-static {v10, v9}, Lkl/ime/go/ModernKit;->applyWindowSystemBars(Landroid/app/Activity;Z)V

    .line 2198
    invoke-static {v10, v9}, Lkl/ime/go/ModernKit;->getAppBgPage(Landroid/content/Context;Z)I

    move-result v0

    .line 2199
    invoke-static {v10, v9}, Lkl/ime/go/ModernKit;->getAppBgCard(Landroid/content/Context;Z)I

    move-result v5

    .line 2200
    invoke-static {v10, v9}, Lkl/ime/go/ModernKit;->getAppTxtPrimary(Landroid/content/Context;Z)I

    move-result v6

    .line 2202
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getWindow()Landroid/view/Window;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    .line 2203
    if-eqz v3, :cond_7

    invoke-virtual {v3, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2204
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v8, "scroll"

    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v8, v2, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 2205
    if-eqz v3, :cond_8

    invoke-virtual {v10, v3}, Lkl/ime/oh/IE;->findViewById(I)Landroid/view/View;

    move-result-object v3

    goto :goto_3

    :cond_8
    const/4 v3, 0x0

    .line 2206
    :goto_3
    if-eqz v3, :cond_9

    invoke-virtual {v3, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2207
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 2208
    if-eqz v0, :cond_a

    invoke-virtual {v10, v0}, Lkl/ime/oh/IE;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_4

    :cond_a
    const/4 v0, 0x0

    .line 2209
    :goto_4
    instance-of v3, v0, Landroid/widget/TextView;

    if-eqz v3, :cond_10

    instance-of v3, v0, Landroid/widget/EditText;

    if-nez v3, :cond_10

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_10

    .line 2210
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 2211
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v7

    .line 2212
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    .line 2213
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, v10}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2214
    move-object/from16 v19, v4

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v4

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setId(I)V

    .line 2215
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 2216
    if-eqz v0, :cond_b

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_c

    :cond_b
    iget-object v4, v10, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    if-eqz v4, :cond_c

    iget-object v0, v10, Lkl/ime/oh/IE;->s:Ljava/lang/String;

    .line 2217
    :cond_c
    if-eqz v14, :cond_e

    if-eqz v0, :cond_d

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_e

    :cond_d
    move-object v0, v15

    .line 2218
    :cond_e
    if-eqz v0, :cond_f

    move-object v4, v0

    goto :goto_5

    :cond_f
    move-object/from16 v4, v19

    :goto_5
    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2219
    const v0, 0x20001

    invoke-virtual {v11, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 2220
    const/4 v4, 0x0

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2221
    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setHorizontallyScrolling(Z)V

    .line 2222
    const v0, 0x800033

    invoke-virtual {v11, v0}, Landroid/widget/EditText;->setGravity(I)V

    .line 2223
    const/high16 v0, 0x41500000    # 13.0f

    const/4 v4, 0x2

    invoke-virtual {v11, v4, v0}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 2224
    const/16 v4, 0xc

    invoke-static {v10, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object/from16 v19, v1

    :try_start_1
    invoke-static {v10, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v20, v13

    :try_start_2
    invoke-static {v10, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v21, v12

    :try_start_3
    invoke-static {v10, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v11, v0, v1, v13, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2225
    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 2226
    invoke-virtual {v11, v0}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 2227
    invoke-virtual {v11, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 2228
    invoke-virtual {v11, v0}, Landroid/widget/EditText;->setCursorVisible(Z)V

    .line 2229
    invoke-virtual {v3, v7}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 2230
    invoke-virtual {v3, v11, v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2231
    iput-object v11, v10, Lkl/ime/oh/IE;->et:Landroid/widget/TextView;

    .line 2232
    move-object v0, v11

    goto :goto_6

    .line 2244
    :catchall_0
    move-exception v0

    move-object/from16 v21, v12

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_7

    .line 2209
    :cond_10
    move-object/from16 v19, v1

    move-object/from16 v21, v12

    move-object/from16 v20, v13

    .line 2234
    :goto_6
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_13

    .line 2235
    if-eqz v14, :cond_12

    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_11

    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 2236
    :cond_11
    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2238
    :cond_12
    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2239
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2240
    invoke-virtual {v1, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2241
    const/16 v3, 0xe

    invoke-static {v10, v3}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2242
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_8

    .line 2244
    :catchall_2
    move-exception v0

    goto :goto_8

    :catchall_3
    move-exception v0

    move-object/from16 v19, v1

    :goto_7
    move-object/from16 v21, v12

    move-object/from16 v20, v13

    :cond_13
    :goto_8
    nop

    .line 2246
    invoke-static {v10, v9}, Lkl/ime/go/ModernKit;->getAppPillBg(Landroid/content/Context;Z)I

    move-result v0

    .line 2247
    invoke-static {v10, v9}, Lkl/ime/go/ModernKit;->getAppPillFg(Landroid/content/Context;Z)I

    move-result v1

    .line 2248
    const-string v3, "share"

    const-string v4, "copy"

    const-string v5, "paste"

    const-string v7, "save"

    filled-new-array {v3, v4, v5, v7}, [Ljava/lang/String;

    move-result-object v8

    .line 2249
    const/4 v11, 0x0

    :goto_9
    const/4 v12, 0x4

    if-ge v11, v12, :cond_17

    aget-object v12, v8, v11

    .line 2250
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    move-object/from16 v16, v8

    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v12, v2, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 2251
    if-eqz v8, :cond_14

    invoke-virtual {v10, v8}, Lkl/ime/oh/IE;->findViewById(I)Landroid/view/View;

    move-result-object v8

    goto :goto_a

    :cond_14
    const/4 v8, 0x0

    .line 2252
    :goto_a
    instance-of v12, v8, Landroid/widget/Button;

    if-eqz v12, :cond_16

    .line 2253
    check-cast v8, Landroid/widget/Button;

    .line 2254
    const/4 v12, 0x0

    invoke-virtual {v8, v12}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 2255
    invoke-virtual {v8, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 2256
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v12}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2257
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2258
    invoke-virtual {v12, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2259
    const/16 v13, 0x14

    invoke-static {v10, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2260
    invoke-virtual {v8, v12}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2261
    const/4 v13, 0x0

    invoke-virtual {v8, v13}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 2262
    invoke-virtual {v8}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    instance-of v12, v12, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v12, :cond_15

    .line 2263
    invoke-virtual {v8}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 2264
    const/4 v12, 0x3

    invoke-static {v10, v12}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v10, v12}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v12

    move/from16 v22, v1

    const/4 v1, 0x0

    invoke-virtual {v8, v13, v1, v12, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_b

    .line 2262
    :cond_15
    move/from16 v22, v1

    goto :goto_b

    .line 2252
    :cond_16
    move/from16 v22, v1

    .line 2249
    :goto_b
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v8, v16

    move/from16 v1, v22

    goto :goto_9

    .line 2269
    :cond_17
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 2270
    if-eqz v0, :cond_18

    invoke-virtual {v10, v0}, Lkl/ime/oh/IE;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_c

    :cond_18
    const/4 v0, 0x0

    .line 2271
    :goto_c
    instance-of v1, v0, Landroid/widget/Button;

    if-eqz v1, :cond_19

    .line 2272
    new-instance v1, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda16;

    invoke-direct {v1, v10}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda16;-><init>(Lkl/ime/oh/IE;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2286
    :cond_19
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 2287
    if-eqz v0, :cond_1a

    invoke-virtual {v10, v0}, Lkl/ime/oh/IE;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_d

    :cond_1a
    const/4 v0, 0x0

    .line 2288
    :goto_d
    instance-of v1, v0, Landroid/widget/Button;

    if-eqz v1, :cond_1b

    .line 2289
    new-instance v1, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda17;

    invoke-direct {v1, v10}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda17;-><init>(Lkl/ime/oh/IE;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2307
    :cond_1b
    const-string v0, "User Dictionary"

    move-object/from16 v11, v21

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 2308
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v7, v2, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 2309
    if-eqz v1, :cond_1c

    invoke-virtual {v10, v1}, Lkl/ime/oh/IE;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_e

    :cond_1c
    const/4 v1, 0x0

    .line 2310
    :goto_e
    instance-of v4, v1, Landroid/widget/Button;

    if-eqz v4, :cond_1e

    .line 2311
    if-eqz v0, :cond_1d

    .line 2312
    move-object v4, v1

    check-cast v4, Landroid/widget/Button;

    const-string v5, "Oke"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2314
    :cond_1d
    new-instance v4, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda18;

    invoke-direct {v4, v10, v14, v15, v0}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda18;-><init>(Lkl/ime/oh/IE;ZLjava/lang/String;Z)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2341
    :cond_1e
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v2, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 2342
    if-eqz v1, :cond_1f

    invoke-virtual {v10, v1}, Lkl/ime/oh/IE;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_f

    :cond_1f
    const/4 v1, 0x0

    .line 2343
    :goto_f
    instance-of v3, v1, Landroid/widget/Button;

    if-eqz v3, :cond_20

    .line 2344
    move-object v3, v1

    check-cast v3, Landroid/widget/Button;

    const-string v4, "Save"

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2345
    new-instance v3, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda19;

    move-object/from16 v13, v20

    invoke-direct {v3, v10, v13, v11}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda19;-><init>(Lkl/ime/oh/IE;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_10

    .line 2343
    :cond_20
    move-object/from16 v13, v20

    .line 2367
    :goto_10
    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lkl/ime/oh/IE;->getPackageName()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, v19

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 2368
    if-eqz v1, :cond_21

    invoke-virtual {v10, v1}, Lkl/ime/oh/IE;->findViewById(I)Landroid/view/View;

    move-result-object v3

    goto :goto_11

    :cond_21
    const/4 v3, 0x0

    .line 2369
    :goto_11
    if-eqz v3, :cond_25

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_25

    .line 2370
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/LinearLayout;

    .line 2372
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2373
    invoke-static/range {p0 .. p0}, Lkl/ime/go/ModernKit;->getAppStorageDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 2374
    if-eqz v2, :cond_22

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_12

    :cond_22
    move-object v2, v13

    :goto_12
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "File "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2375
    const/high16 v2, 0x41300000    # 11.0f

    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2376
    const v2, -0x655f5a

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2377
    const/16 v2, 0xc

    invoke-static {v10, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x6

    invoke-static {v10, v3}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2378
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2380
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Import from .txt File ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v9}, Lkl/ime/go/ModernKit;->getAppAccent(Landroid/content/Context;Z)I

    move-result v2

    invoke-static {v10, v9}, Lkl/ime/go/ModernKit;->getAppAccentText(Landroid/content/Context;Z)I

    move-result v3

    invoke-static {v10, v1, v2, v3}, Lkl/ime/go/ModernKit;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v7

    .line 2381
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 2383
    const/16 v5, 0x2c

    invoke-static {v10, v5}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2385
    invoke-static {v10, v12}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v12, 0x8

    invoke-static {v10, v12}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2386
    invoke-virtual {v7, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2387
    new-instance v4, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;

    move-object v1, v4

    move-object/from16 v2, p0

    move-object v3, v13

    move-object v12, v4

    move-object/from16 v20, v13

    const/4 v13, -0x1

    move v4, v14

    const/16 v13, 0x2c

    move-object v5, v11

    move-object v13, v7

    move v7, v9

    move-object v10, v8

    move-object v8, v15

    move/from16 v18, v9

    move v9, v0

    invoke-direct/range {v1 .. v9}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda20;-><init>(Lkl/ime/oh/IE;Ljava/lang/String;ZLjava/lang/String;IZLjava/lang/String;Z)V

    invoke-virtual {v13, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2442
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2443
    if-eqz v14, :cond_25

    .line 2444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Reset "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (Kosongkan Isi)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2447
    const/16 v1, -0x252a

    if-eqz v18, :cond_23

    const v2, -0xa3d4d7

    goto :goto_13

    :cond_23
    const/16 v2, -0x252a

    .line 2448
    :goto_13
    if-eqz v18, :cond_24

    goto :goto_14

    :cond_24
    const v1, -0xbefffe

    .line 2444
    :goto_14
    move-object/from16 v3, p0

    invoke-static {v3, v0, v2, v1}, Lkl/ime/go/ModernKit;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v0

    .line 2450
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 2452
    const/16 v2, 0x2c

    invoke-static {v3, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2454
    const/16 v2, 0x8

    invoke-static {v3, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2455
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2456
    new-instance v1, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda21;

    move-object/from16 v2, v20

    invoke-direct {v1, v3, v15, v2, v11}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda21;-><init>(Lkl/ime/oh/IE;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2477
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2480
    :cond_25
    return-void
.end method

.method public static setupModernColorPicker(Landroid/app/Activity;)V
    .locals 0

    .line 2537
    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->setupModernColorPicker(Landroid/app/Activity;)V

    .line 2538
    return-void
.end method

.method public static setupModernHome(Landroid/app/Activity;)V
    .locals 1

    .line 1830
    if-nez p0, :cond_0

    return-void

    .line 1831
    :cond_0
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isAppDarkMode(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lkl/ime/go/ModernKit;->sLastHomeDarkMode:Ljava/lang/Boolean;

    .line 1832
    # crash-guard setupHome: log instead of force-close on open
    :try_start_cg_home
    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->setupHome(Landroid/app/Activity;)V
    :try_end_cg_home
    .catchall {:try_start_cg_home .. :try_end_cg_home} :cg_home_catch
    goto :cg_home_done
    :cg_home_catch
    move-exception v0
    const-string p0, "UI"
    const-string v0, "setupHome error"
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :cg_home_done

    .line 1833
    return-void
.end method

.method public static showChangeToast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 472
    if-nez p0, :cond_0

    return-void

    .line 474
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "modern_hide_change_popup"

    .line 475
    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 476
    if-nez v0, :cond_1

    .line 477
    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 479
    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 480
    return-void
.end method

.method public static showModernClipboardPopup(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 20

    .line 2560
    move-object/from16 v0, p1

    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    .line 2561
    if-nez v1, :cond_0

    return-void

    .line 2562
    :cond_0
    if-eqz v0, :cond_13

    array-length v2, v0

    if-nez v2, :cond_1

    goto/16 :goto_f

    .line 2564
    :cond_1
    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 2565
    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->co:[I

    if-eqz v3, :cond_2

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->co:[I

    array-length v3, v3

    if-lez v3, :cond_2

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->co:[I

    aget v3, v3, v4

    if-eqz v3, :cond_2

    .line 2566
    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->co:[I

    aget v3, v3, v4

    goto :goto_0

    :cond_2
    const-string v3, "V.co0"

    const v5, -0xdbdad8

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2567
    :goto_0
    const v5, 0xffffff

    and-int/2addr v3, v5

    const/high16 v6, -0x1000000

    or-int/2addr v3, v6

    .line 2568
    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v7

    int-to-double v7, v7

    const-wide v9, 0x3fd322d0e5604189L    # 0.299

    mul-double v7, v7, v9

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v9

    int-to-double v9, v9

    const-wide v11, 0x3fe2c8b439581062L    # 0.587

    mul-double v9, v9, v11

    add-double/2addr v7, v9

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v9

    int-to-double v9, v9

    const-wide v11, 0x3fbd2f1a9fbe76c9L    # 0.114

    mul-double v9, v9, v11

    add-double/2addr v7, v9

    const-wide v9, 0x4061800000000000L    # 140.0

    const/4 v11, 0x1

    cmpl-double v12, v7, v9

    if-lez v12, :cond_3

    const/4 v7, 0x1

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    .line 2569
    :goto_1
    nop

    .line 2571
    xor-int/lit8 v8, v7, 0x1

    sget-object v9, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    const/4 v10, -0x1

    if-eqz v9, :cond_4

    sget-object v9, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v9, v9, Lkl/ime/oh/V;->co:[I

    if-eqz v9, :cond_4

    sget-object v9, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v9, v9, Lkl/ime/oh/V;->co:[I

    array-length v9, v9

    if-le v9, v11, :cond_4

    .line 2572
    sget-object v9, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v9, v9, Lkl/ime/oh/V;->co:[I

    aget v9, v9, v11

    goto :goto_3

    :cond_4
    if-eqz v7, :cond_5

    const/4 v9, -0x1

    goto :goto_2

    :cond_5
    const v9, -0xd4d2d0

    :goto_2
    const-string v12, "V.co1"

    invoke-interface {v2, v12, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 2573
    :goto_3
    ushr-int/lit8 v12, v9, 0x18

    const/16 v13, 0x20

    if-ge v12, v13, :cond_6

    move v9, v3

    goto :goto_4

    :cond_6
    and-int/2addr v9, v5

    or-int/2addr v9, v6

    .line 2574
    :goto_4
    const/16 v12, 0x14

    if-ne v9, v3, :cond_8

    .line 2575
    if-eqz v7, :cond_7

    const/16 v9, -0x10

    goto :goto_5

    :cond_7
    const/16 v9, 0x14

    .line 2576
    :goto_5
    nop

    .line 2577
    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v14

    add-int/2addr v14, v9

    const/16 v15, 0xff

    invoke-static {v15, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v4, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 2578
    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v16

    add-int v13, v16, v9

    invoke-static {v15, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {v4, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 2579
    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v16

    add-int v9, v16, v9

    invoke-static {v15, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v4, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 2576
    invoke-static {v14, v13, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    .line 2582
    :cond_8
    nop

    .line 2584
    sget-object v13, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    const/4 v14, 0x2

    if-eqz v13, :cond_9

    sget-object v13, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v13, v13, Lkl/ime/oh/V;->co:[I

    if-eqz v13, :cond_9

    sget-object v13, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v13, v13, Lkl/ime/oh/V;->co:[I

    array-length v13, v13

    if-le v13, v14, :cond_9

    sget-object v13, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v13, v13, Lkl/ime/oh/V;->co:[I

    aget v13, v13, v14

    if-eqz v13, :cond_9

    .line 2585
    sget-object v2, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v2, v2, Lkl/ime/oh/V;->co:[I

    aget v2, v2, v14

    goto :goto_7

    :cond_9
    if-eqz v7, :cond_a

    const v7, -0xe0e0e1

    goto :goto_6

    :cond_a
    const v7, -0x1c1c1d

    :goto_6
    const-string v13, "V.co2"

    invoke-interface {v2, v13, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 2586
    :goto_7
    and-int/2addr v2, v5

    or-int/2addr v2, v6

    .line 2587
    and-int/2addr v5, v2

    const/high16 v6, 0x26000000

    or-int/2addr v5, v6

    .line 2588
    if-eqz v8, :cond_b

    const v6, -0xc3dfde

    goto :goto_8

    :cond_b
    const v6, -0x3171a

    .line 2589
    :goto_8
    if-eqz v8, :cond_c

    const v7, -0xd747e

    goto :goto_9

    :cond_c
    const v7, -0x3adde1

    .line 2591
    :goto_9
    new-instance v8, Landroid/app/Dialog;

    invoke-direct {v8, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 2592
    invoke-virtual {v8, v11}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 2593
    invoke-virtual {v8, v11}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 2594
    invoke-virtual {v8, v11}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 2596
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2597
    invoke-virtual {v13, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2598
    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v15}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2599
    invoke-virtual {v15, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2600
    invoke-static {v1, v12}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v15, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2602
    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2603
    const/16 v3, 0x10

    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v15

    const/16 v11, 0xe

    invoke-static {v1, v11}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v13, v5, v12, v15, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2606
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2607
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2608
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2609
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2611
    const/16 v15, 0xc

    invoke-static {v1, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v11, v4, v4, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2612
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2614
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2615
    if-eqz p0, :cond_d

    invoke-interface/range {p0 .. p0}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_d

    invoke-interface/range {p0 .. p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_a

    :cond_d
    const-string v11, "Clipboard"

    :goto_a
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2616
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2617
    const/high16 v11, 0x41900000    # 18.0f

    invoke-virtual {v3, v14, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2618
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2619
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v11, v4, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2620
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2622
    const-string v3, "Delete Last"

    const-string v10, "Delete Last"

    invoke-static {v1, v3, v10}, Lkl/ime/go/ModernKit;->t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v6, v7}, Lkl/ime/go/ModernKit;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v3

    .line 2623
    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v3, v14, v10}, Landroid/widget/Button;->setTextSize(IF)V

    .line 2624
    invoke-static {v1, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v10

    const/4 v11, 0x6

    invoke-static {v1, v11}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v1, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v1, v11}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v3, v10, v14, v12, v11}, Landroid/widget/Button;->setPadding(IIII)V

    .line 2625
    const/16 v10, 0x20

    invoke-static {v1, v10}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 2626
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 2627
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2629
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2632
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2633
    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2634
    invoke-virtual {v5, v4}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 2636
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2637
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2638
    const/4 v10, 0x4

    invoke-static {v1, v10}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v11, v4, v4, v10, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2639
    invoke-virtual {v5, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2641
    const/4 v10, 0x0

    :goto_b
    array-length v12, v0

    if-ge v10, v12, :cond_f

    .line 2642
    aget-object v12, v0, v10

    .line 2643
    if-nez v12, :cond_e

    move/from16 v18, v6

    move/from16 v19, v7

    move/from16 v17, v9

    move-object/from16 v6, p2

    goto/16 :goto_c

    .line 2645
    :cond_e
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2646
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2647
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2648
    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2649
    move/from16 v17, v9

    invoke-static {v1, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2650
    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2651
    invoke-static {v1, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v4

    move/from16 v18, v6

    const/16 v9, 0xa

    invoke-static {v1, v9}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v6

    move/from16 v19, v7

    invoke-static {v1, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v1, v9}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v14, v4, v6, v7, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2652
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2654
    const/16 v6, 0x8

    invoke-static {v1, v6}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v7, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2655
    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2657
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2658
    invoke-interface {v12}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2659
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2660
    const/high16 v6, 0x41600000    # 14.0f

    const/4 v7, 0x2

    invoke-virtual {v4, v7, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2661
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2662
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2663
    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2665
    new-instance v4, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda10;

    move-object/from16 v6, p2

    invoke-direct {v4, v11, v8, v6}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda10;-><init>(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2674
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2641
    :goto_c
    add-int/lit8 v10, v10, 0x1

    move/from16 v9, v17

    move/from16 v6, v18

    move/from16 v7, v19

    const/4 v4, 0x0

    goto/16 :goto_b

    .line 2677
    :cond_f
    move/from16 v18, v6

    move/from16 v19, v7

    array-length v0, v0

    const/4 v2, 0x5

    if-le v0, v2, :cond_10

    const/16 v0, 0x122

    invoke-static {v1, v0}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v0

    goto :goto_d

    :cond_10
    const/4 v0, -0x2

    .line 2678
    :goto_d
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2680
    invoke-virtual {v5, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2681
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2683
    new-instance v0, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;

    invoke-direct {v0, v11, v8, v5, v1}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda11;-><init>(Landroid/widget/LinearLayout;Landroid/app/Dialog;Landroid/widget/ScrollView;Landroid/content/Context;)V

    invoke-virtual {v3, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2700
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2701
    const-string v2, "Close Clipboard"

    const-string v3, "Exit Clipboard"

    invoke-static {v1, v2, v3}, Lkl/ime/go/ModernKit;->t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2702
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 2703
    move/from16 v7, v19

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setTextColor(I)V

    .line 2704
    const/high16 v2, 0x41600000    # 14.0f

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v2}, Landroid/widget/Button;->setTextSize(IF)V

    .line 2705
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2706
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2707
    move/from16 v6, v18

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2708
    const/16 v3, 0x12

    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2709
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2710
    const/16 v2, 0x10

    invoke-static {v1, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v1, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v1, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 2711
    const/16 v2, 0x2a

    invoke-static {v1, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 2712
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2714
    const/16 v3, 0x8

    invoke-static {v1, v3}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2715
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2716
    new-instance v2, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda12;

    invoke-direct {v2, v8}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda12;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2719
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2721
    invoke-virtual {v8, v13}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2724
    :try_start_0
    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2725
    if-eqz v0, :cond_12

    .line 2726
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2727
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 2728
    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v3, :cond_11

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    if-eqz v3, :cond_11

    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {v3}, Lkl/ime/oh/V$PV;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    if-eqz v3, :cond_11

    .line 2729
    sget-object v3, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v3, v3, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    invoke-virtual {v3}, Lkl/ime/oh/V$PV;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    iput-object v3, v2, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    .line 2730
    const/16 v3, 0x3eb

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 2732
    :cond_11
    const v3, 0x3ee66666    # 0.45f

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 2733
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 2734
    const/16 v4, 0x168

    invoke-static {v1, v4}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v3, v3

    const v4, 0x3f6147ae    # 0.88f

    mul-float v3, v3, v4

    float-to-int v3, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 2735
    const/4 v1, -0x2

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 2736
    const/16 v1, 0x11

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 2737
    invoke-virtual {v0, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 2738
    const v1, 0x20002

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 2740
    :cond_12
    invoke-virtual {v8}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2743
    goto :goto_e

    .line 2741
    :catchall_0
    move-exception v0

    .line 2742
    const-string v1, "CLIPBOARD"

    const-string v2, "Failed to show modern clipboard popup"

    invoke-static {v1, v2, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2744
    :goto_e
    return-void

    .line 2562
    :cond_13
    :goto_f
    return-void
.end method

.method public static showThemeColorDialog(Landroid/app/Activity;Landroid/content/SharedPreferences;ZIII)V
    .locals 0

    .line 1839
    const-string p1, "UI"

    const-string p2, "showThemeColorDialog -> SP custom_color"

    invoke-static {p1, p2}, Lkl/ime/go/ModernKit;->logEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 1841
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object p1

    .line 1842
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    .line 1843
    :cond_0
    const-string p1, "input_method"

    .line 1844
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 1845
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1846
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1848
    :catchall_0
    move-exception p1

    :cond_1
    :goto_0
    nop

    .line 1849
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lkl/ime/oh/SP;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1850
    const-string p2, "custom_color"

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1851
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 1852
    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->applyMainOptionOpenTransition(Landroid/app/Activity;)V

    .line 1853
    return-void
.end method

.method public static showUnifiedChoiceDialog(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/CharSequence;IZLkl/ime/go/ModernKit$IntConsumer;)V
    .locals 16

    .line 1686
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v3, p4

    if-eqz v1, :cond_6

    array-length v2, v1

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 1687
    :cond_0
    invoke-static {v0, v3}, Lkl/ime/go/ModernKit;->getAppPillBg(Landroid/content/Context;Z)I

    move-result v2

    .line 1688
    invoke-static {v0, v3}, Lkl/ime/go/ModernKit;->getAppPillFg(Landroid/content/Context;Z)I

    move-result v4

    .line 1689
    invoke-static {v0, v3}, Lkl/ime/go/ModernKit;->getAppSelectedPillBg(Landroid/content/Context;Z)I

    move-result v5

    .line 1690
    invoke-static {v0, v3}, Lkl/ime/go/ModernKit;->getAppSelectedPillFg(Landroid/content/Context;Z)I

    move-result v6

    .line 1692
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1693
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1694
    const/16 v9, 0x10

    invoke-static {v0, v9}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v10

    const/4 v11, 0x4

    invoke-static {v0, v11}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v9}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v9

    const/16 v13, 0x8

    invoke-static {v0, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v7, v10, v12, v9, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1696
    new-array v9, v8, [Landroid/app/Dialog;

    .line 1697
    const/4 v12, 0x0

    :goto_0
    array-length v13, v1

    if-ge v12, v13, :cond_5

    .line 1698
    nop

    .line 1699
    move/from16 v13, p3

    if-ne v12, v13, :cond_1

    const/4 v14, 0x1

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    .line 1700
    :goto_1
    aget-object v15, v1, v12

    if-eqz v15, :cond_2

    aget-object v15, v1, v12

    invoke-interface {v15}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v15

    goto :goto_2

    :cond_2
    const-string v15, ""

    :goto_2
    if-eqz v14, :cond_3

    move v8, v5

    goto :goto_3

    :cond_3
    move v8, v2

    :goto_3
    if-eqz v14, :cond_4

    move v14, v6

    goto :goto_4

    :cond_4
    move v14, v4

    :goto_4
    invoke-static {v0, v15, v8, v14}, Lkl/ime/go/ModernKit;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v8

    .line 1701
    const/4 v14, 0x2

    const/high16 v15, 0x41500000    # 13.0f

    invoke-virtual {v8, v14, v15}, Landroid/widget/Button;->setTextSize(IF)V

    .line 1702
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x1

    const/4 v10, -0x2

    invoke-direct {v14, v15, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1705
    const/16 v10, 0x2c

    invoke-static {v0, v10}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 1706
    const/16 v10, 0xe

    invoke-static {v0, v10}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v15

    const/16 v11, 0xa

    invoke-static {v0, v11}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v0, v10}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0, v11}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v8, v15, v1, v10, v11}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1707
    const/4 v1, 0x4

    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v11

    const/4 v15, 0x0

    invoke-virtual {v14, v15, v10, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1708
    invoke-virtual {v8, v14}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1709
    new-instance v10, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda14;

    move-object/from16 v11, p5

    invoke-direct {v10, v9, v11, v12}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda14;-><init>([Landroid/app/Dialog;Lkl/ime/go/ModernKit$IntConsumer;I)V

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1713
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1697
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p2

    const/4 v8, 0x1

    const/4 v11, 0x4

    goto :goto_0

    .line 1715
    :cond_5
    const-string v1, "Cancel"

    const-string v2, "Cancel"

    invoke-static {v0, v1, v2}, Lkl/ime/go/ModernKit;->t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v7

    move/from16 v3, p4

    invoke-static/range {v0 .. v6}, Lkl/ime/go/ModernKit;->showUnifiedOptionDialog(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;ZLjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v9, v1

    .line 1716
    return-void

    .line 1686
    :cond_6
    :goto_5
    return-void
.end method

.method public static showUnifiedOptionDialog(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;ZLjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/app/Dialog;
    .locals 16

    .line 1727
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p6

    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->getAppBgCard(Landroid/content/Context;Z)I

    move-result v5

    .line 1728
    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->getAppTxtPrimary(Landroid/content/Context;Z)I

    move-result v6

    .line 1729
    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->getAppDivider(Landroid/content/Context;Z)I

    move-result v7

    .line 1730
    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->getAppPillBg(Landroid/content/Context;Z)I

    move-result v8

    .line 1731
    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->getAppPillFg(Landroid/content/Context;Z)I

    move-result v2

    .line 1733
    new-instance v9, Landroid/app/Dialog;

    invoke-direct {v9, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1734
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1735
    invoke-virtual {v9, v10}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1736
    invoke-virtual {v9, v10}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 1738
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1739
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1740
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1741
    invoke-virtual {v12, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1742
    const/16 v5, 0x16

    invoke-static {v0, v5}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v12, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1744
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1746
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1747
    if-eqz p1, :cond_0

    move-object/from16 v7, p1

    goto :goto_0

    :cond_0
    const-string v7, ""

    :goto_0
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1748
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1749
    const/high16 v7, 0x41980000    # 19.0f

    const/4 v10, 0x2

    invoke-virtual {v5, v10, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1750
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1751
    const/16 v7, 0x14

    invoke-static {v0, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v12

    const/16 v13, 0x12

    invoke-static {v0, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v0, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v15, 0xa

    invoke-static {v0, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v5, v12, v14, v7, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1752
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1754
    const/4 v5, 0x0

    if-eqz v1, :cond_1

    .line 1755
    invoke-virtual {v1, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1756
    new-instance v7, Lkl/ime/go/ModernKit$2;

    invoke-direct {v7, v0, v0}, Lkl/ime/go/ModernKit$2;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    .line 1768
    invoke-virtual {v7, v5}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 1769
    invoke-virtual {v7, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1770
    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1773
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1774
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1775
    const v7, 0x800015

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1776
    const/16 v7, 0x10

    invoke-static {v0, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v0, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v14

    const/16 v15, 0xe

    invoke-static {v0, v15}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-virtual {v1, v12, v13, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1778
    const/high16 v12, 0x41600000    # 14.0f

    const/16 v13, 0x8

    if-eqz v4, :cond_2

    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_2

    .line 1779
    new-instance v14, Landroid/widget/Button;

    invoke-direct {v14, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1780
    invoke-virtual {v14, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1781
    invoke-virtual {v14, v5}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 1782
    invoke-virtual {v14, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 1783
    invoke-virtual {v14, v10, v12}, Landroid/widget/Button;->setTextSize(IF)V

    .line 1784
    invoke-virtual {v14, v5}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 1785
    invoke-static {v0, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v0, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v0, v7}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v0, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-virtual {v14, v4, v6, v7, v15}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1786
    new-instance v4, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda22;

    invoke-direct {v4, v9}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda22;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v14, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1787
    invoke-virtual {v1, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1790
    :cond_2
    const/4 v4, -0x2

    if-eqz v3, :cond_3

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    .line 1791
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1792
    invoke-virtual {v6, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1793
    invoke-static {v0, v6, v8, v2}, Lkl/ime/go/ModernKit;->styleMiniPillButton(Landroid/content/Context;Landroid/widget/Button;II)V

    .line 1794
    invoke-virtual {v6, v10, v12}, Landroid/widget/Button;->setTextSize(IF)V

    .line 1795
    const/16 v2, 0x12

    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v0, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v6, v3, v7, v2, v8}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1796
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1798
    invoke-static {v0, v13}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3, v5, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1799
    invoke-virtual {v6, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1800
    new-instance v2, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda23;

    move-object/from16 v3, p5

    invoke-direct {v2, v3, v9}, Lkl/ime/go/ModernKit$$ExternalSyntheticLambda23;-><init>(Ljava/lang/Runnable;Landroid/app/Dialog;)V

    invoke-virtual {v6, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1804
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1806
    :cond_3
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1808
    invoke-virtual {v9, v11}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1810
    :try_start_0
    invoke-virtual {v9}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 1811
    if-eqz v1, :cond_4

    .line 1812
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1813
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 1814
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 1815
    const/16 v5, 0x190

    invoke-static {v0, v5}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v0

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v5, 0x3f666666    # 0.9f

    mul-float v3, v3, v5

    float-to-int v3, v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 1816
    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1817
    const/16 v0, 0x11

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1818
    const v0, 0x3f0ccccd    # 0.55f

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 1819
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1820
    invoke-virtual {v1, v10}, Landroid/view/Window;->addFlags(I)V

    .line 1822
    :cond_4
    invoke-virtual {v9}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1825
    goto :goto_1

    .line 1823
    :catchall_0
    move-exception v0

    .line 1824
    const-string v1, "UI"

    const-string v2, "showUnifiedOptionDialog error"

    invoke-static {v1, v2, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1826
    :goto_1
    return-object v9
.end method

.method public static styleBasePreferenceActivity(Landroid/preference/PreferenceActivity;)V
    .locals 0

    .line 1572
    invoke-static {p0}, Lkl/ime/go/GOKSettingsUI;->stylePreferenceActivity(Landroid/preference/PreferenceActivity;)V

    .line 1573
    return-void
.end method

.method private static styleMiniPillButton(Landroid/content/Context;Landroid/widget/Button;II)V
    .locals 3

    .line 2541
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 2542
    invoke-virtual {p1, p3}, Landroid/widget/Button;->setTextColor(I)V

    .line 2543
    const/4 p3, 0x2

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p1, p3, v1}, Landroid/widget/Button;->setTextSize(IF)V

    .line 2544
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2545
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2546
    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2547
    const/16 p2, 0x12

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2548
    invoke-virtual {p1, p3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2549
    const/16 p2, 0xe

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p3

    const/4 v1, 0x7

    invoke-static {p0, v1}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-static {p0, v1}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, p3, v2, p2, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 2550
    const/16 p2, 0x22

    invoke-static {p0, p2}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 2551
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinWidth(I)V

    .line 2552
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 2553
    return-void
.end method

.method private static t(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1362
    invoke-static {p0}, Lkl/ime/go/ModernKit;->isIndonesian(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p2

    :goto_0
    return-object p1
.end method

.method public static updateAutofillBarColors(Landroid/content/Context;)V
    .locals 2

    .line 1213
    sget-object v0, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    if-nez v0, :cond_0

    return-void

    .line 1214
    :cond_0
    nop

    .line 1215
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object v0, v0, Lkl/ime/oh/V;->co:[I

    array-length v0, v0

    if-lez v0, :cond_1

    .line 1216
    sget-object p0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    iget-object p0, p0, Lkl/ime/oh/V;->co:[I

    const/4 v0, 0x0

    aget p0, p0, v0

    goto :goto_0

    .line 1218
    :cond_1
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 1219
    const-string v0, "V.co0"

    const/high16 v1, 0x72000000

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 1221
    :goto_0
    sget-object v0, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, p0}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 1222
    return-void
.end method

.method public static vibrateKey(Landroid/os/Vibrator;J)V
    .locals 3

    .line 1432
    if-eqz p0, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    goto :goto_1

    .line 1434
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/os/Vibrator;->cancel()V

    .line 1435
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_2

    .line 1436
    const-wide/16 v0, 0xf

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    invoke-virtual {p0}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1437
    const-wide/16 v0, 0xff

    mul-long p1, p1, v0

    const-wide/16 v0, 0x64

    div-long/2addr p1, v0

    long-to-int p2, p1

    const/4 p1, 0x1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 p2, 0xff

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1438
    const-wide/16 v0, 0xc

    invoke-static {v0, v1, p1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    .line 1439
    goto :goto_0

    .line 1440
    :cond_1
    const/4 v0, -0x1

    invoke-static {p1, p2, v0}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    goto :goto_0

    .line 1443
    :cond_2
    invoke-virtual {p0, p1, p2}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1445
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 1446
    return-void

    .line 1432
    :cond_3
    :goto_1
    return-void
.end method





.method private static gokScaleInt(II)I
    .locals 0
    mul-int p0, p0, p1
    add-int/lit8 p0, p0, 0x32
    div-int/lit8 p0, p0, 0x64
    return p0
.end method

.method private static gokScaleFloat(FI)F
    .locals 1
    int-to-float v0, p1
    mul-float p0, p0, v0
    const/high16 v0, 0x42c80000    # 100.0f
    div-float/2addr p0, v0
    return p0
.end method


.method public static gokSuffixForContext(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    if-eqz p0, :gok_sfx_pref
    :try_start_gok_sfx
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    iget p0, p0, Landroid/content/res/Configuration;->orientation:I
    const/4 v0, 0x2
    if-ne p0, v0, :gok_sfx_portrait
    const-string p0, ".L"
    return-object p0
    :gok_sfx_portrait
    const-string p0, ""
    return-object p0
    :try_end_gok_sfx
    .catchall {:try_start_gok_sfx .. :try_end_gok_sfx} :gok_sfx_pref
    :gok_sfx_pref
    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static gokFloatableKeyForSuffix(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    const-string v0, ".L"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :gok_fk_portrait
    const-string p0, "V.fd.L"
    return-object p0
    :gok_fk_portrait
    const-string p0, "V.fd"
    return-object p0
.end method

.method public static gokFloatableKey()Ljava/lang/String;
    .locals 1
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;
    if-eqz v0, :gok_fk_done
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-static {v0}, Lkl/ime/go/ModernKit;->gokMigrateFloatable(Landroid/content/SharedPreferences;)V
    :gok_fk_done
    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lkl/ime/go/ModernKit;->gokFloatableKeyForSuffix(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static gokMigrateFloatable(Landroid/content/SharedPreferences;)V
    .locals 3
    # 0.1.4d: floatable is per orientation. Portrait key is the
    # legacy "V.fd", landscape key is "V.fd.L". One-time migration:
    # an existing V.fd=true becomes landscape-only (the floatable
    # seed/scale are landscape features), portrait starts off and
    # can be enabled separately in portrait. V.fd=false stays off
    # in both. Runs once, guarded by gok_fd_split.
    if-eqz p0, :gok_mig_done
    const-string v0, "gok_fd_split"
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :gok_mig_done
    const-string v0, "V.fd"
    const/4 v1, 0x0
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    const-string v0, "V.fd.L"
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v0, "V.fd"
    const/4 v1, 0x0
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const-string v0, "gok_fd_split"
    const/4 v1, 0x1
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :gok_mig_done
    return-void
.end method

.method public static gokIsFloatable(Landroid/content/SharedPreferences;Ljava/lang/String;)Z
    .locals 1
    if-eqz p0, :gok_is_live
    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokMigrateFloatable(Landroid/content/SharedPreferences;)V
    invoke-static {p1}, Lkl/ime/go/ModernKit;->gokFloatableKeyForSuffix(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    const/4 v0, 0x0
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p0
    return p0
    :gok_is_live
    sget-boolean p0, Lkl/ime/oh/V;->fd:Z
    return p0
.end method

.method public static gokSetFloatable(Landroid/content/SharedPreferences;Ljava/lang/String;Z)V
    .locals 2
    if-eqz p0, :gok_set_done
    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokMigrateFloatable(Landroid/content/SharedPreferences;)V
    if-nez p1, :gok_set_suffix
    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;
    move-result-object p1
    :gok_set_suffix
    invoke-static {p1}, Lkl/ime/go/ModernKit;->gokFloatableKeyForSuffix(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface {p0, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :gok_set_done
    sput-boolean p2, Lkl/ime/oh/V;->fd:Z
    :gok_set_done
    return-void
.end method

.method public static gokSetFloatableScale(I)V
    .locals 3
    const/16 v0, 0x32
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I
    move-result p0
    const/16 v0, 0x96
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I
    move-result p0
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;
    if-eqz v0, :gok_scale_done
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "gok_float_scale"
    const/16 v2, 0x64
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    const/16 v1, 0x32
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I
    move-result v2
    const/16 v1, 0x96
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "gok_float_scale"
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    # 0.1.4d: scale applies only while landscape floatable is on
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;
    if-eqz v0, :gok_scale_done
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, ".L"
    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->gokIsFloatable(Landroid/content/SharedPreferences;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :gok_scale_done
    # 0.1.4b: rescale from the current position/size, never reseed
    # the default right-side basis when the slider moves.
    invoke-static {v2, p0}, Lkl/ime/go/ModernKit;->gokRescaleFloatableLandscape(II)V
    :gok_scale_done
    return-void
.end method


.method private static gokRescaleFloatableLandscape(II)V
    .locals 13
    # p0 = old scale, p1 = new scale. Scale the CURRENT landscape
    # size by new/old around the CURRENT centre (gok_cur_cx/cy), so
    # a keyboard moved to the middle stays in the middle. X/Y are
    # clamped so the whole keyboard stays on screen.
    :try_start_gok_rescale
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;
    if-eqz v0, :gok_rescale_done
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, ".L"
    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->gokIsFloatable(Landroid/content/SharedPreferences;Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :gok_rescale_done
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "V.W.L"
    const/16 v3, 0x513
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v5
    const-string v2, "V.H.L"
    const/16 v3, 0x284
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v6
    const-string v2, "V.X.L"
    const/16 v3, 0x418
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v7
    const-string v2, "V.Y.L"
    const/16 v3, 0x144
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v8
    if-gtz v5, :gok_cur_w_ok
    const/16 v5, 0x513
    :gok_cur_w_ok
    if-gtz v6, :gok_cur_h_ok
    const/16 v6, 0x284
    :gok_cur_h_ok
    div-int/lit8 v9, v5, 0x2
    add-int/2addr v9, v7
    div-int/lit8 v10, v6, 0x2
    add-int/2addr v10, v8
    # desired centre survives clamping at large scales
    const-string v2, "gok_float_cx"
    invoke-interface {v0, v2, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v9
    const-string v2, "gok_float_cy"
    invoke-interface {v0, v2, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v10
    # absolute basis size at new scale: no rounding drift when the
    # slider moves 1% at a time (review kritis 0.1.4b)
    const/16 v5, 0x513
    invoke-static {v5, p1}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I
    move-result v5
    const/16 v6, 0x284
    invoke-static {v6, p1}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I
    move-result v6
    # landscape screen size
    sget-object v2, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v11, v2, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v12, v2, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I
    move-result v12
    move v11, v3
    # cap size to screen, then clamp X/Y fully on screen
    invoke-static {v11, v5}, Ljava/lang/Math;->min(II)I
    move-result v5
    invoke-static {v12, v6}, Ljava/lang/Math;->min(II)I
    move-result v6
    div-int/lit8 v7, v5, 0x2
    sub-int v7, v9, v7
    sub-int v3, v11, v5
    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I
    move-result v7
    const/4 v3, 0x0
    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I
    move-result v7
    div-int/lit8 v8, v6, 0x2
    sub-int v8, v10, v8
    sub-int v3, v12, v6
    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I
    move-result v8
    const/4 v3, 0x0
    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I
    move-result v8
    const-string v2, "V.W.L"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v2, "V.H.L"
    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v2, "V.X.L"
    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v2, "V.Y.L"
    invoke-interface {v1, v2, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v2, "gok_float_cx"
    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v2, "gok_float_cy"
    invoke-interface {v1, v2, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    # gaps / top height from basis at new scale
    const-string v2, "K.gw.L"
    const/16 v3, 0xa
    invoke-static {v3, p1}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I
    move-result v3
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v2, "K.gh.L"
    const/16 v3, 0x14
    invoke-static {v3, p1}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I
    move-result v3
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v2, "K.th.L"
    const/16 v3, 0x24
    invoke-static {v3, p1}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I
    move-result v3
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v2, "K.rx.L"
    const/high16 v3, 0x41280000
    invoke-static {v3, p1}, Lkl/ime/go/ModernKit;->gokScaleFloat(FI)F
    move-result v3
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    const-string v2, "K.rxL"
    const/high16 v3, 0x41280000
    invoke-static {v3, p1}, Lkl/ime/go/ModernKit;->gokScaleFloat(FI)F
    move-result v3
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {}, Lkl/ime/go/ModernKit;->gokSyncOrientation()V
    sget-object v0, Lkl/ime/oh/V;->m:Ljava/lang/String;
    const-string v1, ".L"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :gok_rescale_done
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    if-eqz v0, :gok_rescale_done
    invoke-virtual {v0}, Lkl/ime/oh/V;->ls()V
    # gok_clamp_live: ls() clamps size but not X/Y; clamp live
    # position against the real display and persist it.
    sget-object v1, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;
    if-eqz v1, :gok_rescale_us
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v3, v0, Lkl/ime/oh/V;->mW:I
    sub-int/2addr v2, v3
    iget v3, v0, Lkl/ime/oh/V;->mX:I
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I
    move-result v3
    const/4 v2, 0x0
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I
    move-result v3
    iput v3, v0, Lkl/ime/oh/V;->mX:I
    iget v2, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v4, v0, Lkl/ime/oh/V;->mH:I
    sub-int/2addr v2, v4
    iget v4, v0, Lkl/ime/oh/V;->mY:I
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I
    move-result v4
    const/4 v2, 0x0
    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I
    move-result v4
    iput v4, v0, Lkl/ime/oh/V;->mY:I
    sget-object v1, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;
    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "V.X.L"
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v2, "V.Y.L"
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :gok_rescale_us
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    invoke-virtual {v0}, Lkl/ime/oh/V;->us()V
    # 0.1.4c: resize/reposition the popup NOW. Without update()
    # the popup kept its old size, so a bigger keyboard was
    # clipped on the right and a smaller one left a wide strip.
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    invoke-virtual {v0}, Lkl/ime/oh/V;->update()V
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V
    :gok_rescale_done
    return-void
    :try_end_gok_rescale
    :catchall_gok_rescale
    move-exception v0
    return-void
    .catchall {:try_start_gok_rescale .. :try_end_gok_rescale} :catchall_gok_rescale
.end method


.method public static gokSaveFloatPosition()V
    .locals 6
    :try_start_gok_savepos
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    if-eqz v0, :gok_savepos_done
    sget-object v1, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;
    if-eqz v1, :gok_savepos_done
    sget-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;
    if-eqz v2, :gok_savepos_done
    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "V.X"
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    iget v4, v0, Lkl/ime/oh/V;->mX:I
    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "V.Y"
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    iget v4, v0, Lkl/ime/oh/V;->mY:I
    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v3, ".L"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :gok_savepos_apply
    iget v3, v0, Lkl/ime/oh/V;->mW:I
    div-int/lit8 v3, v3, 0x2
    iget v4, v0, Lkl/ime/oh/V;->mX:I
    add-int/2addr v3, v4
    const-string v4, "gok_float_cx"
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    iget v3, v0, Lkl/ime/oh/V;->mH:I
    div-int/lit8 v3, v3, 0x2
    iget v4, v0, Lkl/ime/oh/V;->mY:I
    add-int/2addr v3, v4
    const-string v4, "gok_float_cy"
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    :gok_savepos_apply
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :gok_savepos_done
    return-void
    :try_end_gok_savepos
    :catchall_gok_savepos
    move-exception v0
    return-void
    .catchall {:try_start_gok_savepos .. :try_end_gok_savepos} :catchall_gok_savepos
.end method

.method public static gokHandleHeightPx()I
    .locals 2
    sget-boolean v0, Lkl/ime/oh/V;->fd:Z
    if-eqz v0, :gok_hh_zero
    sget-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;
    if-eqz v0, :gok_hh_zero
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I
    mul-int/lit8 v0, v0, 0x1c
    div-int/lit16 v0, v0, 0xa0
    return v0
    :gok_hh_zero
    const/4 v0, 0x0
    return v0
.end method


.method public static gokDrawFloatHandle(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 9
    # 0.1.4d: pill inside the layout, in the empty space below
    # the space bar (gok_pill_inside). No strip below mH and no
    # background: popup height is exactly mH. Centre is
    # mH - handle/2, centred on mW.
    :try_start_gok_drawh
    sget-boolean v0, Lkl/ime/oh/V;->fd:Z
    if-eqz v0, :gok_drawh_done
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    if-eqz v0, :gok_drawh_done
    # split view is narrower than mW: no pill there
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v1
    iget v2, v0, Lkl/ime/oh/V;->mW:I
    if-lt v1, v2, :gok_drawh_done
    invoke-static {}, Lkl/ime/go/ModernKit;->gokHandleHeightPx()I
    move-result v1
    if-lez v1, :gok_drawh_done
    iget v2, v0, Lkl/ime/oh/V;->mH:I
    new-instance v4, Landroid/graphics/Paint;
    const/4 v5, 0x1
    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V
    const v3, -0x616161
    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;
    iget v3, v3, Landroid/util/DisplayMetrics;->densityDpi:I
    mul-int/lit8 v5, v3, 0x20
    div-int/lit16 v5, v5, 0xa0
    mul-int/lit8 v6, v3, 0x3
    div-int/lit16 v6, v6, 0xa0
    iget v3, v0, Lkl/ime/oh/V;->mW:I
    div-int/lit8 v3, v3, 0x2
    sub-int v7, v3, v5
    int-to-float v7, v7
    add-int/2addr v3, v5
    int-to-float v3, v3
    # gok_pill_inside centre: mH - handle/2
    div-int/lit8 v1, v1, 0x2
    sub-int v1, v2, v1
    sub-int v2, v1, v6
    int-to-float v2, v2
    add-int/2addr v1, v6
    int-to-float v1, v1
    new-instance v5, Landroid/graphics/RectF;
    invoke-direct {v5, v7, v2, v3, v1}, Landroid/graphics/RectF;-><init>(FFFF)V
    int-to-float v6, v6
    invoke-virtual {p1, v5, v6, v6, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    :gok_drawh_done
    return-void
    :try_end_gok_drawh
    :catchall_gok_drawh
    move-exception v0
    return-void
    .catchall {:try_start_gok_drawh .. :try_end_gok_drawh} :catchall_gok_drawh
.end method

.method public static gokFloatHandleTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8
    :try_start_gok_touchh
    sget-boolean v0, Lkl/ime/oh/V;->fd:Z
    if-eqz v0, :gok_touchh_no
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    if-eqz v0, :gok_touchh_no
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    sget-boolean v2, Lkl/ime/go/ModernKit;->sHandleDrag:Z
    if-nez v2, :gok_touchh_dragging
    if-nez v1, :gok_touchh_no
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v2
    iget v3, v0, Lkl/ime/oh/V;->mW:I
    if-lt v2, v3, :gok_touchh_no
    # gok_touch_inside: bottom handle zone inside the layout,
    # x within 48dp of the pill centre, so space-bar taps
    # outside the pill still reach the keys.
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iget v3, v0, Lkl/ime/oh/V;->mH:I
    invoke-static {}, Lkl/ime/go/ModernKit;->gokHandleHeightPx()I
    move-result v4
    sub-int/2addr v3, v4
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-ltz v2, :gok_touchh_no
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v2
    iget v3, v0, Lkl/ime/oh/V;->mW:I
    div-int/lit8 v3, v3, 0x2
    int-to-float v3, v3
    sub-float/2addr v2, v3
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F
    move-result v2
    sget-object v3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;
    iget v3, v3, Landroid/util/DisplayMetrics;->densityDpi:I
    mul-int/lit8 v3, v3, 0x30
    div-int/lit16 v3, v3, 0xa0
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-gtz v2, :gok_touchh_no
    const/4 v2, 0x1
    sput-boolean v2, Lkl/ime/go/ModernKit;->sHandleDrag:Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    sput v2, Lkl/ime/go/ModernKit;->sHandleLastX:F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    sput v2, Lkl/ime/go/ModernKit;->sHandleLastY:F
    const/4 v0, 0x1
    return v0
    :gok_touchh_dragging
    const/4 v2, 0x2
    if-ne v1, v2, :gok_touchh_up
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    sget v3, Lkl/ime/go/ModernKit;->sHandleLastX:F
    sub-float v4, v2, v3
    sput v2, Lkl/ime/go/ModernKit;->sHandleLastX:F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    sget v3, Lkl/ime/go/ModernKit;->sHandleLastY:F
    sub-float v5, v2, v3
    sput v2, Lkl/ime/go/ModernKit;->sHandleLastY:F
    float-to-int v4, v4
    float-to-int v5, v5
    iget v2, v0, Lkl/ime/oh/V;->mX:I
    add-int/2addr v2, v4
    sget-object v3, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;
    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v6, v0, Lkl/ime/oh/V;->mW:I
    sub-int/2addr v4, v6
    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I
    move-result v2
    const/4 v4, 0x0
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v0, Lkl/ime/oh/V;->mX:I
    iget v2, v0, Lkl/ime/oh/V;->mY:I
    add-int/2addr v2, v5
    iget v4, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v6, v0, Lkl/ime/oh/V;->mH:I
    sub-int/2addr v4, v6
    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I
    move-result v2
    const/4 v4, 0x0
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v0, Lkl/ime/oh/V;->mY:I
    invoke-virtual {v0}, Lkl/ime/oh/V;->update()V
    const/4 v0, 0x1
    return v0
    :gok_touchh_up
    const/4 v2, 0x0
    sput-boolean v2, Lkl/ime/go/ModernKit;->sHandleDrag:Z
    invoke-static {}, Lkl/ime/go/ModernKit;->gokSaveFloatPosition()V
    const/4 v0, 0x1
    return v0
    :gok_touchh_no
    const/4 v0, 0x0
    return v0
    :try_end_gok_touchh
    :catchall_gok_touchh
    move-exception v0
    const/4 v0, 0x0
    return v0
    .catchall {:try_start_gok_touchh .. :try_end_gok_touchh} :catchall_gok_touchh
.end method

.method public static gokApplyFloatableLandscape(Ljava/lang/String;)V
    .locals 12

    # 0.1.4d: p0 is the orientation suffix that was toggled.
    # Landscape toggle seeds/restores the landscape rows as
    # before (0.1.3g/0.1.3h). Portrait toggle only flips the
    # portrait key: no landscape seed, no landscape restore, so
    # the two orientations stay independent. The caller has
    # already set V.fd to the toggled value; persist it under
    # p0's key, then set V.fd to the current orientation value.
    :try_start_gok_float
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    if-eqz v0, :gok_float_done

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez p0, :gok_float_suffix

    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;

    move-result-object p0

    :gok_float_suffix
    sget-boolean v1, Lkl/ime/oh/V;->fd:Z

    invoke-static {v0, p0, v1}, Lkl/ime/go/ModernKit;->gokSetFloatable(Landroid/content/SharedPreferences;Ljava/lang/String;Z)V

    invoke-static {}, Lkl/ime/go/ModernKit;->prefSuffix()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkl/ime/go/ModernKit;->gokIsFloatable(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lkl/ime/oh/V;->fd:Z

    const-string v1, ".L"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :gok_float_portrait

    invoke-static {v0, p0}, Lkl/ime/go/ModernKit;->gokIsFloatable(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :gok_float_restore

    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    if-eqz v0, :gok_float_done

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    # 0.1.3h: save the pre-floatable landscape rows once, so
    # switching floatable off restores them exactly.
    const-string v2, "gok_float_backup_saved"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :gok_float_seed

    const-string v2, "V.W.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_1

    const-string v2, "V.W.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_V.W.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_1

    :gok_save_absent_1
    const-string v2, "gok_float_backup_V.W.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_1
    const-string v2, "V.H.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_2

    const-string v2, "V.H.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_V.H.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_2

    :gok_save_absent_2
    const-string v2, "gok_float_backup_V.H.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_2
    const-string v2, "V.X.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_3

    const-string v2, "V.X.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_V.X.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_3

    :gok_save_absent_3
    const-string v2, "gok_float_backup_V.X.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_3
    const-string v2, "V.Y.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_4

    const-string v2, "V.Y.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_V.Y.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_4

    :gok_save_absent_4
    const-string v2, "gok_float_backup_V.Y.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_4
    const-string v2, "V.bm.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_5

    const-string v2, "V.bm.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_V.bm.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_5

    :gok_save_absent_5
    const-string v2, "gok_float_backup_V.bm.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_5
    const-string v2, "V.bh.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_6

    const-string v2, "V.bh.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_V.bh.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_6

    :gok_save_absent_6
    const-string v2, "gok_float_backup_V.bh.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_6
    const-string v2, "V.brh.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_7

    const-string v2, "V.brh.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_V.brh.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_7

    :gok_save_absent_7
    const-string v2, "gok_float_backup_V.brh.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_7
    const-string v2, "V.tm.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_8

    const-string v2, "V.tm.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_V.tm.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_8

    :gok_save_absent_8
    const-string v2, "gok_float_backup_V.tm.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_8
    const-string v2, "K.pd.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_9

    const-string v2, "K.pd.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_K.pd.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_9

    :gok_save_absent_9
    const-string v2, "gok_float_backup_K.pd.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_9
    const-string v2, "K.gw.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_10

    const-string v2, "K.gw.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_K.gw.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_10

    :gok_save_absent_10
    const-string v2, "gok_float_backup_K.gw.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_10
    const-string v2, "K.gh.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_11

    const-string v2, "K.gh.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_K.gh.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_11

    :gok_save_absent_11
    const-string v2, "gok_float_backup_K.gh.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_11
    const-string v2, "K.th.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_12

    const-string v2, "K.th.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_K.th.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_12

    :gok_save_absent_12
    const-string v2, "gok_float_backup_K.th.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_12
    const-string v2, "K.fs.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_13

    const-string v2, "K.fs.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_K.fs.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_13

    :gok_save_absent_13
    const-string v2, "gok_float_backup_K.fs.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_13
    const-string v2, "K.fs2.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_14

    const-string v2, "K.fs2.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "gok_float_backup_K.fs2.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_14

    :gok_save_absent_14
    const-string v2, "gok_float_backup_K.fs2.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_14
    const-string v2, "K.rx.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_15

    const-string v2, "K.rx.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    const-string v2, "gok_float_backup_K.rx.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_15

    :gok_save_absent_15
    const-string v2, "gok_float_backup_K.rx.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_15
    const-string v2, "K.rxL"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_16

    const-string v2, "K.rxL"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    const-string v2, "gok_float_backup_K.rxL"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_16

    :gok_save_absent_16
    const-string v2, "gok_float_backup_K.rxL"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_16
    const-string v2, "V.WP.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_17

    const-string v2, "V.WP.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v2, "gok_float_backup_V.WP.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_17

    :gok_save_absent_17
    const-string v2, "gok_float_backup_V.WP.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_17
    const-string v2, "V.fs.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_18

    const-string v2, "V.fs.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v2, "gok_float_backup_V.fs.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_18

    :gok_save_absent_18
    const-string v2, "gok_float_backup_V.fs.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_18
    const-string v2, "V.sm.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_save_absent_19

    const-string v2, "V.sm.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v2, "gok_float_backup_V.sm.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :gok_save_next_19

    :gok_save_absent_19
    const-string v2, "gok_float_backup_V.sm.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_save_next_19
    const-string v2, "gok_float_backup_saved"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :gok_float_seed

    # 0.1.4a: overall floatable landscape scale, 50-150%, default
    # 100. Basis is the floatable.txt rows; centre is kept and X/Y
    # are clamped inside the landscape screen.
    const-string v2, "gok_float_scale"

    const/16 v3, 0x64

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/16 v2, 0x32

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/16 v2, 0x96

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/16 v3, 0x513

    invoke-static {v3, v4}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I

    move-result v5

    const/16 v3, 0x284

    invoke-static {v3, v4}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I

    move-result v6

    sget-object v9, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v10, v9, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v11, v9, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    move v11, v9

    invoke-static {v10, v5}, Ljava/lang/Math;->min(II)I
    move-result v5
    invoke-static {v11, v6}, Ljava/lang/Math;->min(II)I
    move-result v6

    div-int/lit8 v7, v5, 0x2

    const/16 v3, 0x6a1

    sub-int v7, v3, v7

    sub-int v3, v10, v5

    if-gez v3, :gok_scale_maxx

    const/4 v3, 0x0

    :gok_scale_maxx
    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v3, 0x0

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    div-int/lit8 v8, v6, 0x2

    const/16 v3, 0x286

    sub-int v8, v3, v8

    sub-int v3, v11, v6

    if-gez v3, :gok_scale_maxy

    const/4 v3, 0x0

    :gok_scale_maxy
    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v3, 0x0

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    const-string v2, "V.W.L"

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.H.L"

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.X.L"

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.Y.L"

    invoke-interface {v1, v2, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.bm.L"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.bh.L"

    const/16 v3, 0x1e

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.brh.L"

    const/16 v3, 0x24

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.tm.L"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "K.pd.L"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "K.gw.L"

    const/16 v3, 0xa

    invoke-static {v3, v4}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "K.gh.L"

    const/16 v3, 0x14

    invoke-static {v3, v4}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "K.th.L"

    const/16 v3, 0x24

    invoke-static {v3, v4}, Lkl/ime/go/ModernKit;->gokScaleInt(II)I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "K.fs.L"

    const/16 v3, 0x64

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "K.fs2.L"

    const/16 v3, 0x5a

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "K.rx.L"

    const/high16 v3, 0x41280000    # 10.5f

    invoke-static {v3, v4}, Lkl/ime/go/ModernKit;->gokScaleFloat(FI)F

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    const-string v2, "K.rxL"

    const/high16 v3, 0x41280000    # 10.5f

    invoke-static {v3, v4}, Lkl/ime/go/ModernKit;->gokScaleFloat(FI)F

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.WP.L"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.fs.L"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.sm.L"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    # Sync V.m with the real orientation first (it can be stale or
    # null when toggled from settings), then, if already in
    # landscape, reload the seeded rows into the live fields now.
    # In portrait nothing live changes; the rows are picked up by
    # V.ls() when landscape is entered.
    invoke-static {}, Lkl/ime/go/ModernKit;->gokSyncOrientation()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    if-eqz v0, :gok_float_noupd1
    invoke-virtual {v0}, Lkl/ime/oh/V;->update()V
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V
    :gok_float_noupd1
    sget-object v0, Lkl/ime/oh/V;->m:Ljava/lang/String;

    const-string v1, ".L"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :gok_float_done

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :gok_float_done

    invoke-virtual {v0}, Lkl/ime/oh/V;->ls()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->us()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->update()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V
    goto :gok_float_done

    # Portrait toggle: live refresh only, landscape rows and
    # their backup are untouched.
    :gok_float_portrait
    invoke-static {}, Lkl/ime/go/ModernKit;->gokSyncOrientation()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    if-eqz v0, :gok_float_done
    invoke-virtual {v0}, Lkl/ime/oh/V;->snap()V
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    invoke-virtual {v0}, Lkl/ime/oh/V;->update()V
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V
    goto :gok_float_done

    # 0.1.3h: floatable switched off; restore the saved rows.
    :gok_float_restore
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    if-eqz v0, :gok_float_done

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "gok_float_backup_saved"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :gok_float_done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "gok_float_backup_V.W.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_1

    const-string v2, "gok_float_backup_V.W.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "V.W.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_1

    :gok_restore_absent_1
    const-string v2, "V.W.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_1
    const-string v2, "gok_float_backup_V.H.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_2

    const-string v2, "gok_float_backup_V.H.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "V.H.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_2

    :gok_restore_absent_2
    const-string v2, "V.H.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_2
    const-string v2, "gok_float_backup_V.X.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_3

    const-string v2, "gok_float_backup_V.X.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "V.X.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_3

    :gok_restore_absent_3
    const-string v2, "V.X.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_3
    const-string v2, "gok_float_backup_V.Y.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_4

    const-string v2, "gok_float_backup_V.Y.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "V.Y.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_4

    :gok_restore_absent_4
    const-string v2, "V.Y.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_4
    const-string v2, "gok_float_backup_V.bm.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_5

    const-string v2, "gok_float_backup_V.bm.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "V.bm.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_5

    :gok_restore_absent_5
    const-string v2, "V.bm.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_5
    const-string v2, "gok_float_backup_V.bh.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_6

    const-string v2, "gok_float_backup_V.bh.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "V.bh.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_6

    :gok_restore_absent_6
    const-string v2, "V.bh.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_6
    const-string v2, "gok_float_backup_V.brh.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_7

    const-string v2, "gok_float_backup_V.brh.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "V.brh.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_7

    :gok_restore_absent_7
    const-string v2, "V.brh.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_7
    const-string v2, "gok_float_backup_V.tm.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_8

    const-string v2, "gok_float_backup_V.tm.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "V.tm.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_8

    :gok_restore_absent_8
    const-string v2, "V.tm.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_8
    const-string v2, "gok_float_backup_K.pd.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_9

    const-string v2, "gok_float_backup_K.pd.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "K.pd.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_9

    :gok_restore_absent_9
    const-string v2, "K.pd.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_9
    const-string v2, "gok_float_backup_K.gw.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_10

    const-string v2, "gok_float_backup_K.gw.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "K.gw.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_10

    :gok_restore_absent_10
    const-string v2, "K.gw.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_10
    const-string v2, "gok_float_backup_K.gh.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_11

    const-string v2, "gok_float_backup_K.gh.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "K.gh.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_11

    :gok_restore_absent_11
    const-string v2, "K.gh.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_11
    const-string v2, "gok_float_backup_K.th.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_12

    const-string v2, "gok_float_backup_K.th.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "K.th.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_12

    :gok_restore_absent_12
    const-string v2, "K.th.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_12
    const-string v2, "gok_float_backup_K.fs.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_13

    const-string v2, "gok_float_backup_K.fs.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "K.fs.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_13

    :gok_restore_absent_13
    const-string v2, "K.fs.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_13
    const-string v2, "gok_float_backup_K.fs2.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_14

    const-string v2, "gok_float_backup_K.fs2.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v2, "K.fs2.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_14

    :gok_restore_absent_14
    const-string v2, "K.fs2.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_14
    const-string v2, "gok_float_backup_K.rx.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_15

    const-string v2, "gok_float_backup_K.rx.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    const-string v2, "K.rx.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_15

    :gok_restore_absent_15
    const-string v2, "K.rx.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_15
    const-string v2, "gok_float_backup_K.rxL"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_16

    const-string v2, "gok_float_backup_K.rxL"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    const-string v2, "K.rxL"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_16

    :gok_restore_absent_16
    const-string v2, "K.rxL"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_16
    const-string v2, "gok_float_backup_V.WP.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_17

    const-string v2, "gok_float_backup_V.WP.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v2, "V.WP.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_17

    :gok_restore_absent_17
    const-string v2, "V.WP.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_17
    const-string v2, "gok_float_backup_V.fs.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_18

    const-string v2, "gok_float_backup_V.fs.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v2, "V.fs.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_18

    :gok_restore_absent_18
    const-string v2, "V.fs.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_18
    const-string v2, "gok_float_backup_V.sm.L"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :gok_restore_absent_19

    const-string v2, "gok_float_backup_V.sm.L"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v2, "V.sm.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :gok_restore_next_19

    :gok_restore_absent_19
    const-string v2, "V.sm.L"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :gok_restore_next_19
    const-string v2, "gok_float_backup_saved"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {}, Lkl/ime/go/ModernKit;->gokSyncOrientation()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    if-eqz v0, :gok_float_noupd2
    invoke-virtual {v0}, Lkl/ime/oh/V;->update()V
    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;
    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V
    :gok_float_noupd2
    sget-object v0, Lkl/ime/oh/V;->m:Ljava/lang/String;

    const-string v1, ".L"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :gok_float_done

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v0, :gok_float_done

    invoke-virtual {v0}, Lkl/ime/oh/V;->ls()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->us()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->update()V

    sget-object v0, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    invoke-virtual {v0}, Lkl/ime/oh/V;->iv()V

    :try_end_gok_float
    .catchall {:try_start_gok_float .. :try_end_gok_float} :gok_float_catch

    :gok_float_done
    return-void

    :gok_float_catch
    move-exception v0

    return-void
.end method

.method public static gokSyncOrientation()V
    .locals 4

    # Root cause of the floating keyboard in landscape games: the
    # landscape size set (V.H.L / V.bm.L / ...) is only loaded in
    # onStartInputView when restarting is false, and
    # onConfigurationChanged never reloads it. Entering a landscape
    # app therefore measures the input view with the portrait height
    # (V$PV.onMeasure -> V.osY() from V.mH), leaving empty space
    # below the keys until the app is left and re-entered.
    # Sync the orientation suffix here on every show/measure.
    :try_start_gok_sync
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :gok_sync_done

    sget-object v1, Lkl/ime/oh/M;->v:Lkl/ime/oh/V;

    if-eqz v1, :gok_sync_done

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    sput-object v0, Lkl/ime/oh/M;->dm:Landroid/util/DisplayMetrics;

    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v2, v3, :gok_sync_portrait

    const-string v2, ".L"

    goto :gok_sync_cmp

    :gok_sync_portrait
    const-string v2, ""

    :gok_sync_cmp
    # 0.1.4d: V.fd is the effective floatable for the current
    # orientation only; refresh it on every sync, even when the
    # suffix did not change (first show after process start).
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;
    if-eqz v0, :gok_sync_fd_done
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-static {v0, v2}, Lkl/ime/go/ModernKit;->gokIsFloatable(Landroid/content/SharedPreferences;Ljava/lang/String;)Z
    move-result v0
    sput-boolean v0, Lkl/ime/oh/V;->fd:Z
    :gok_sync_fd_done
    sget-object v3, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :gok_sync_done

    sput-object v2, Lkl/ime/oh/V;->m:Ljava/lang/String;

    invoke-virtual {v1}, Lkl/ime/oh/V;->ls()V

    invoke-virtual {v1}, Lkl/ime/oh/V;->us()V

    invoke-virtual {v1}, Lkl/ime/oh/V;->update()V

    invoke-virtual {v1}, Lkl/ime/oh/V;->iv()V

    iget-object v0, v1, Lkl/ime/oh/V;->mPv:Lkl/ime/oh/V$PV;

    if-eqz v0, :gok_sync_wrap

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :gok_sync_wrap
    sget-object v0, Lkl/ime/go/ModernKit;->sInputWrapper:Landroid/view/View;

    if-eqz v0, :gok_sync_done

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V
    :try_end_gok_sync
    .catchall {:try_start_gok_sync .. :try_end_gok_sync} :gok_sync_catch

    :gok_sync_done
    return-void

    :gok_sync_catch
    move-exception v0

    return-void
.end method







.method public static wrapInputView(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;
    .locals 7

    .line 1180
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1181
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1182
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1187
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    sput-object v1, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    .line 1188
    sget-object v1, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 1189
    sget-object v1, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 1190
    const/4 v1, 0x6

    invoke-static {p0, v1}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 1191
    sget-object v4, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    const/4 v5, 0x4

    invoke-static {p0, v5}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v5}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v1, v6, v1, v5}, Landroid/widget/HorizontalScrollView;->setPadding(IIII)V

    .line 1192
    sget-object v1, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 1194
    const/16 v5, 0x2c

    invoke-static {p0, v5}, Lkl/ime/go/ModernKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1192
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1197
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v1, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    .line 1198
    sget-object v1, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1199
    sget-object v1, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1200
    sget-object v1, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    sget-object v2, Lkl/ime/go/ModernKit;->sAutofillRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1202
    invoke-static {p0}, Lkl/ime/go/ModernKit;->updateAutofillBarColors(Landroid/content/Context;)V

    .line 1204
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/ViewGroup;

    if-eqz p0, :cond_0

    .line 1205
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1207
    :cond_0
    sget-object p0, Lkl/ime/go/ModernKit;->sAutofillScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1208
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sput-object v0, Lkl/ime/go/ModernKit;->sInputWrapper:Landroid/view/View;

    .line 1209
    return-object v0
.end method

.method public static gokClipboardFile(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    # Local file only: Android/data/<pkg>/files/clipboard.txt, fallback
    # internal files dir. Never cloud.
    if-eqz p0, :gok_cf_null

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :gok_cf_make

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :gok_cf_null

    :gok_cf_make
    new-instance v1, Ljava/io/File;

    const-string v2, "clipboard.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    :gok_cf_null
    const/4 v0, 0x0

    return-object v0
.end method

.method public static writeClipboardTxt(Landroid/content/Context;Ljava/util/List;)V
    .locals 6

    if-eqz p0, :gok_wc_done

    :try_start_gok_wc
    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokClipboardFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :gok_wc_done

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :gok_wc_write

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x1

    :gok_wc_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :gok_wc_write

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :gok_wc_loop

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :gok_wc_loop

    if-nez v3, :gok_wc_first

    const-string v5, "\n\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\n"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :gok_wc_first
    const/4 v3, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :gok_wc_loop

    :gok_wc_write
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_gok_wc
    .catchall {:try_start_gok_wc .. :try_end_gok_wc} :gok_wc_catch

    :gok_wc_done
    return-void

    :gok_wc_catch
    move-exception v0

    return-void
.end method

.method private static writeClipboardTxtPreserving(Landroid/content/Context;Ljava/util/List;)V
    .locals 5

    # 0.1.4: permanent clipboard merge that keeps clipboard.txt order.
    # Existing file entries stay exactly where they are, so an item
    # deleted from the keyboard keeps its position in the file instead
    # of moving to the bottom. Only history entries that are not in
    # the file yet (new copies) are added, newest first, on top.
    invoke-static {p0}, Lkl/ime/go/ModernKit;->readClipboardTxt(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :gok_pres_file

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :gok_pres_hist_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :gok_pres_file

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :gok_pres_hist_loop

    if-eqz v1, :gok_pres_hist_add

    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :gok_pres_hist_loop

    :gok_pres_hist_add
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :gok_pres_hist_loop

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :gok_pres_hist_loop

    :gok_pres_file
    if-eqz v1, :gok_pres_write

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :gok_pres_file_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :gok_pres_write

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :gok_pres_file_loop

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :gok_pres_file_loop

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :gok_pres_file_loop

    :gok_pres_write
    invoke-static {p0, v0}, Lkl/ime/go/ModernKit;->writeClipboardTxt(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public static gokDeleteClipboardForever(Landroid/content/Context;ILjava/lang/String;)Z
    .locals 6

    # 0.1.4: deleting from Clipboard History removes the copy forever,
    # including clipboard.txt, even when permanent clipboard is on.
    # The matching keyboard-memory entry is removed too, so a later
    # persist cannot resurrect it into the file.
    if-eqz p0, :gok_del_done

    invoke-static {p0}, Lkl/ime/go/ModernKit;->readClipboardTxt(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :gok_del_done

    if-ltz p1, :gok_del_done

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :gok_del_done

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz p2, :gok_del_remove

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :gok_del_remove

    # Stale index: fall back to removing the first matching text.
    invoke-interface {v0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :gok_del_done

    :gok_del_remove
    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p0, v0}, Lkl/ime/go/ModernKit;->writeClipboardTxt(Landroid/content/Context;Ljava/util/List;)V

    # Remove every matching entry from keyboard memory.
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-eqz v0, :gok_del_prefs

    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    iget-object v0, v0, Lkl/ime/oh/I;->cm:Lkl/ime/oh/CM;

    if-eqz v0, :gok_del_prefs

    iget-object v2, v0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-eqz v2, :gok_del_prefs

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :gok_del_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :gok_del_persist

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ClipData;

    if-eqz v3, :gok_del_loop

    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-lez v4, :gok_del_loop

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :gok_del_loop

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :gok_del_loop

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :gok_del_loop

    :gok_del_persist
    # Permanent off: persist would mirror history over the file and
    # drop other file-only entries, so only update stored history.
    invoke-static {p0}, Lkl/ime/go/ModernKit;->gokIsClipboardUnlimited(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :gok_del_prefs

    const/4 v2, 0x0

    sput-object v2, Lkl/ime/go/ModernKit;->sLastClipboardJson:Ljava/lang/String;

    invoke-static {v0}, Lkl/ime/go/ModernKit;->persistClipboardList(Lkl/ime/oh/CM;)V

    const/4 v0, 0x1

    return v0

    :gok_del_prefs
    # No live keyboard: drop the text from the stored history JSON so
    # initClipboard cannot bring it back on the next start.
    :try_start_gok_del
    invoke-static {p0}, Lkl/ime/go/ModernKit;->getClipboardPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "modern_clipboard_history_v1"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkl/ime/go/ModernKit;->gokDecryptClipboard(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :gok_del_ok

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    const/4 v5, 0x0

    :gok_del_json_loop
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v5, v2, :gok_del_json_write

    const/4 v2, 0x0

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :gok_del_json_next

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :gok_del_json_next

    const/4 v2, 0x0

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :gok_del_json_next
    add-int/lit8 v5, v5, 0x1

    goto :gok_del_json_loop

    :gok_del_json_write
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "modern_clipboard_history_v1"

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkl/ime/go/ModernKit;->gokEncryptClipboard(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    sput-object v0, Lkl/ime/go/ModernKit;->sLastClipboardJson:Ljava/lang/String;
    :try_end_gok_del
    .catchall {:try_start_gok_del .. :try_end_gok_del} :gok_del_catch

    goto :gok_del_ok

    :gok_del_catch
    move-exception v0

    :gok_del_ok
    const/4 v0, 0x1

    return v0

    :gok_del_done
    const/4 v0, 0x0

    return v0
.end method

.method private static writeLogLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    # P1-5: file logging off the caller (IME) thread
    invoke-static {p0, p1, p2}, Lkl/ime/go/GOKSettingsUI;->runAsyncLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static writeLogLineSync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 356
    invoke-static {p0, p1}, Lkl/ime/go/GOKSettingsUI;->shouldRecordLog(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 357
    :cond_0
    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    sget-object v0, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    goto :goto_0

    :cond_1
    sget-object v0, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    :goto_0
    invoke-static {v0}, Lkl/ime/go/ModernKit;->getLogDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 358
    if-nez v0, :cond_2

    return-void

    .line 359
    :cond_2
    new-instance v1, Ljava/io/File;

    const-string v2, "logs.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 360
    sget-object v0, Lkl/ime/go/ModernKit;->LOG_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 362
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x80000

    cmp-long v6, v2, v4

    if-lez v6, :cond_3

    .line 363
    const/high16 v2, 0x40000

    invoke-static {v1, v2}, Lkl/ime/go/ModernKit;->readTailBytes(Ljava/io/File;I)[B

    move-result-object v2

    .line 364
    new-instance v3, Ljava/io/FileOutputStream;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 365
    invoke-virtual {v3, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 366
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 368
    :cond_3
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd HH:mm:ss.SSS"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 369
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "] "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 370
    new-instance p1, Ljava/io/FileOutputStream;

    const/4 p2, 0x1

    invoke-direct {p1, v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 371
    const-string p2, "UTF-8"

    invoke-virtual {p0, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 372
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 373
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 374
    :try_start_1
    monitor-exit v0

    .line 375
    return-void

    .line 374
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0
.end method


.method private static gokIsSensitiveClip(Landroid/content/ClipData;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :gok_sens_done

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :gok_sens_done

    :try_start_gok_sens
    invoke-virtual {p0}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v1

    if-eqz v1, :gok_sens_done

    invoke-virtual {v1}, Landroid/content/ClipDescription;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v1

    if-eqz v1, :gok_sens_done

    const-string v2, "android.content.extra.IS_SENSITIVE"

    invoke-virtual {v1, v2, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_gok_sens
    .catchall {:try_start_gok_sens .. :try_end_gok_sens} :gok_sens_catch

    :gok_sens_done
    return v0

    :gok_sens_catch
    move-exception v1

    const/4 v0, 0x0

    return v0
.end method

.method private static gokEffectiveClipboardLimit()I
    .locals 4

    # Default (unlimited off): hard cap 20. Only an explicit user choice of
    # "Limit Clipboard Tak Terbatas" (modern_cb_unlimited=true) lifts the cap,
    # to the app's own original 9999 ceiling. Never inferred from absence:
    # a missing key means off.
    const/16 v0, 0x14

    :try_start_gok_eff
    sget-object v1, Lkl/ime/oh/M;->i:Lkl/ime/oh/I;

    if-nez v1, :gok_eff_ctx

    sget-object v1, Lkl/ime/go/ModernKit;->sAppContext:Landroid/content/Context;

    :gok_eff_ctx
    if-eqz v1, :gok_eff_done

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "modern_cb_unlimited"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :gok_eff_limited

    const/16 v0, 0x270f

    goto :gok_eff_done

    :gok_eff_limited
    const-string v2, "modern_cb_limit"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :gok_eff_done

    if-le v1, v0, :gok_eff_use

    goto :gok_eff_done

    :gok_eff_use
    move v0, v1
    :try_end_gok_eff
    .catchall {:try_start_gok_eff .. :try_end_gok_eff} :gok_eff_catch

    :gok_eff_done
    return v0

    :gok_eff_catch
    move-exception v1

    const/16 v0, 0x14

    return v0
.end method

.method private static gokTrimClipboard(Lkl/ime/oh/CM;)V
    .locals 3

    if-eqz p0, :gok_trim_done

    iget-object v0, p0, Lkl/ime/oh/CM;->l:Ljava/util/LinkedList;

    if-eqz v0, :gok_trim_done

    invoke-static {}, Lkl/ime/go/ModernKit;->gokEffectiveClipboardLimit()I

    move-result v2

    :gok_trim_loop
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-le v1, v2, :gok_trim_sz

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :gok_trim_loop

    :gok_trim_sz
    iget v1, p0, Lkl/ime/oh/CM;->sz:I

    if-le v1, v2, :gok_trim_done

    iput v2, p0, Lkl/ime/oh/CM;->sz:I

    :gok_trim_done
    return-void
.end method

.method public static gokDeleteClipboardTxt(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :gok_del_done

    :try_start_gok_del
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :gok_del_internal

    new-instance v1, Ljava/io/File;

    const-string v2, "clipboard.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :gok_del_internal
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :gok_del_done

    new-instance v1, Ljava/io/File;

    const-string v2, "clipboard.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_gok_del
    .catchall {:try_start_gok_del .. :try_end_gok_del} :gok_del_catch

    :gok_del_done
    return-void

    :gok_del_catch
    move-exception v0

    return-void
.end method

.method private static gokNormalizeClipboardPrefs(Landroid/content/Context;)V
    .locals 5

    # Seed safe defaults ONLY when a key is absent. An explicit user choice
    # (modern_cb_unlimited=true) must survive restart: the previous version
    # of this method rewrote it to false on every initClipboard, which made
    # the "Limit Clipboard Tak Terbatas" toggle impossible to keep on.
    if-eqz p0, :gok_norm_done

    :try_start_gok_norm
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "modern_cb_unlimited"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    const-string v1, "modern_cb_limit"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v2, :gok_norm_fix

    if-eqz v3, :gok_norm_fix

    goto :gok_norm_done

    :gok_norm_fix
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez v2, :gok_norm_limit

    const-string v1, "modern_cb_unlimited"

    const/4 v4, 0x0

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :gok_norm_limit
    if-nez v3, :gok_norm_commit

    const-string v1, "modern_cb_limit"

    const/16 v4, 0x14

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :gok_norm_commit
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_gok_norm
    .catchall {:try_start_gok_norm .. :try_end_gok_norm} :gok_norm_catch

    :gok_norm_done
    return-void

    :gok_norm_catch
    move-exception v0

    return-void
.end method


.method public static gokApplyNeutralDefaults(Landroid/content/Context;)V
    .locals 8

    # R8: neutral per-device geometry defaults, computed from the actual
    # display instead of the developer dump (1080x1599/2352, ver 243).
    # Only called from reset/first-time paths; existing user settings are
    # never touched here.
    if-eqz p0, :r8_done

    const/16 v7, 0xcb

    :try_start_r8_ver
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget v7, v2, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_r8_ver
    .catchall {:try_start_r8_ver .. :try_end_r8_ver} :r8_ver_catch

    goto :r8_ver_done

    :r8_ver_catch
    move-exception v2

    :r8_ver_done
    :try_start_r8
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v6

    # Portrait: full short-side width, height 33% of long side
    # (settings.txt: 777 of 2352), rounded up so the slider reads
    # 33, not 31. Docked bottom.
    const-string v2, "V.W"

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    mul-int/lit16 v3, v6, 0x21

    add-int/lit16 v3, v3, 0x63

    const/16 v4, 0x64

    div-int/2addr v3, v4

    const-string v2, "V.H"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    sub-int v3, v6, v3

    const-string v2, "V.Y"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.X"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    # Landscape: full long-side width, height half of short side, docked bottom.
    const-string v2, "V.W.L"

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    div-int/lit8 v3, v5, 0x2

    const-string v2, "V.H.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    sub-int v3, v5, v3

    const-string v2, "V.Y.L"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "V.X.L"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    # ver: real versionCode computed above, not the dump value 243.
    const-string v2, "ver"

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_r8
    .catchall {:try_start_r8 .. :try_end_r8} :r8_catch

    :r8_done
    return-void

    :r8_catch
    move-exception v0

    return-void
.end method

.method public static crashFileIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2
    new-instance v0, Landroid/content/Intent;
    const-string v1, "kl.ime.go.CRASH_FILE"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    if-eqz p0, :gok_cf_nopkg
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;
    const-class v1, Lkl/ime/go/CrashFileReceiver;
    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;
    :gok_cf_nopkg
    const-string v1, "gok_crash_subject"
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "gok_crash_body"
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    return-object v0
.end method

.method public static writeCrashTxtToDownloads(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    if-eqz p0, :gok_wc_done
    if-nez p1, :gok_wc_body
    const-string p1, ""
    :gok_wc_body
    :try_start_gok_wc
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1d
    if-lt v0, v1, :gok_wc_legacy
    invoke-static {p0, p1}, Lkl/ime/go/ModernKit;->writeCrashTxtMediaStore(Landroid/content/Context;Ljava/lang/String;)V
    goto :gok_wc_toast
    :gok_wc_legacy
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;
    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z
    new-instance v1, Ljava/io/File;
    const-string v2, "crash.txt"
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v0, Ljava/io/FileOutputStream;
    const/4 v2, 0x0
    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    const-string v1, "UTF-8"
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :gok_wc_toast
    const-string v0, "crash.txt saved to Download"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_gok_wc
    .catchall {:try_start_gok_wc .. :try_end_gok_wc} :gok_wc_catch
    goto :gok_wc_done
    :gok_wc_catch
    move-exception v0
    const-string v1, "CRASH"
    const-string v2, "writeCrashTxtToDownloads error"
    invoke-static {v1, v2, v0}, Lkl/ime/go/ModernKit;->logError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :gok_wc_done
    return-void
.end method

.method private static writeCrashTxtMediaStore(Landroid/content/Context;Ljava/lang/String;)V
    .locals 8
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    # delete our previous crash.txt so the new one keeps the exact name
    const/4 v2, 0x1
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0x0
    const-string v4, "_id"
    aput-object v4, v2, v3
    const-string v3, "_display_name=? AND relative_path=?"
    const/4 v4, 0x2
    new-array v4, v4, [Ljava/lang/String;
    const/4 v5, 0x0
    const-string v6, "crash.txt"
    aput-object v6, v4, v5
    const/4 v5, 0x1
    const-string v6, "Download/"
    aput-object v6, v4, v5
    const/4 v5, 0x0
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v2
    if-eqz v2, :gok_ms_insert
    :gok_ms_loop
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z
    move-result v3
    if-eqz v3, :gok_ms_close
    const/4 v3, 0x0
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v3
    invoke-static {v1, v3, v4}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;
    move-result-object v3
    const/4 v4, 0x0
    const/4 v5, 0x0
    invoke-virtual {v0, v3, v4, v5}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    goto :gok_ms_loop
    :gok_ms_close
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :gok_ms_insert
    new-instance v2, Landroid/content/ContentValues;
    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V
    const-string v3, "_display_name"
    const-string v4, "crash.txt"
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v3, "mime_type"
    const-string v4, "text/plain"
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v3, "relative_path"
    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v3, "is_pending"
    const/4 v4, 0x1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object v3
    if-eqz v3, :gok_ms_done
    const-string v4, "w"
    invoke-virtual {v0, v3, v4}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;
    move-result-object v4
    if-eqz v4, :gok_ms_done
    const-string v5, "UTF-8"
    invoke-virtual {p1, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v5
    invoke-virtual {v4, v5}, Ljava/io/OutputStream;->write([B)V
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    invoke-virtual {v2}, Landroid/content/ContentValues;->clear()V
    const-string v4, "is_pending"
    const/4 v5, 0x0
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual {v2, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    const/4 v4, 0x0
    const/4 v5, 0x0
    invoke-virtual {v0, v3, v2, v4, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :gok_ms_done
    return-void
.end method
