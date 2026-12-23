package kl.ime.go;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentProviderOperation;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.preference.EditTextPreference;
import android.preference.ListPreference;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceManager;
import android.provider.UserDictionary;
import android.text.Editable;
import android.text.TextUtils;
import android.util.Log;
import android.util.Size;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.InlineSuggestion;
import android.view.inputmethod.InlineSuggestionsRequest;
import android.view.inputmethod.InlineSuggestionsResponse;
import android.view.inputmethod.InputMethodInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import android.widget.inline.InlineContentView;
import android.widget.inline.InlinePresentationSpec;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.net.URLEncoder;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.Executor;
import java.util.function.Consumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kl.ime.oh.C;
import kl.ime.oh.CM;
import kl.ime.oh.I;
import kl.ime.oh.IE;
import kl.ime.oh.IEAT;
import kl.ime.oh.IENW;
import kl.ime.oh.IESet;
import kl.ime.oh.IEUD;
import kl.ime.oh.K;
import kl.ime.oh.M;
import kl.ime.oh.S;
import kl.ime.oh.SP;
import kl.ime.oh.V;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes.dex */
public class ModernKit {
    private static final String CLIP_DELIMITER = "\n——————————————————————————\n";
    private static final String DIY_GREO_JSON = "{\"title\":\"G'Okeyboard\",\"onScreen\":{\"main\":[\"[LEFT]1234567890[RIGHT]\",\"qwertyuiop\",\"asdfghjkl\",\"[SHIFT]zxcvbnm[DEL]\",\"[TOOL][ALTGR:,][MC:[CTRL]:⌨][SPACE][][][][SYM:.][ENTER]\"],\"sym\":[\"£¥€$%^&*()№÷√\",\"~`{}\\\\_-=|+§∷†\",\"@[]#±/÷'\\\"«»—‡\",\"…<>!;:?‹›.,\",\"[LOCK][EMJ:00] [SPACE][][][SYM:.][DEL][ENTER]\"],\"altGr\":[\"\\\"¯`ˇ´¨˙˚¸﹐˛˘˜ˆ\",\"éəΩœøπæßð\",\"ƒªºĸʒçþŋµ\",\"×―∑®†•·∂©\",\"∆≠∞≈∫≤≥™℠\",\"[LOCK][SHIFT][ALTGR:,][SPACE][][][SYM:.][DEL][ENTER]\"],\"num\":[\"[LEFT] [PASTE][ALL][COPY] [RIGHT]\",\"√=123/[Del]\",\"-*456#(\",\"%+789±)\",\"[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]\"],\"shifted\":[\"[LEFT]1234567890[RIGHT]\",\"QWERTYUIOP\",\"ASDFGHJKL\",\"[SHIFT]ZXCVBNM[DEL]\",\"[TOOL][ALTGR:,][123][SPACE][][][][SYM:.][ENTER]\"]}}";
    private static final String GBOARD_4ROW_JSON = "";
    private static final long MAX_LOG_BYTES = 524288;
    public static final String PREF_APP_LANG = "modern_app_lang";
    public static final String PREF_CLIPBOARD_DATA = "modern_clipboard_history_v1";
    public static final String PREF_CLIPBOARD_KEEP = "modern_cb_keep_permanent";
    public static final String PREF_CLIPBOARD_LIMIT = "modern_cb_limit";
    private static final String PREF_CLIPBOARD_STORE = "greo_clipboard_store";
    public static final String PREF_CLIPBOARD_UNLIMITED = "modern_cb_unlimited";
    public static final String PREF_HIDE_CHANGE_POPUP = "modern_hide_change_popup";
    public static final String PREF_INIT = "modern_init_greo_v4";
    public static final String PREF_KEEP_OPEN_AUTOFILL = "modern_keep_open_autofill";
    public static final String PREF_KEY_SHAPE = "modern_key_shape";
    public static final String PREF_LAYOUT = "modern_gboard_layout";
    public static final String PREF_SAVE_CLIP_TO_UD = "modern_save_clip_to_ud";
    public static final String PREF_THEME = "modern_theme_idx";
    public static final int THEME_AMOLED = 3;
    public static final int THEME_GBOARD_BLUE = 2;
    public static final int THEME_GBOARD_DARK = 1;
    public static final int THEME_GBOARD_LIGHT = 0;
    public static final int THEME_GREO_DEFAULT = 5;
    public static final int THEME_MATERIAL_YOU = 4;
    public static final int THEME_MATERIAL_YOU_DARK = 7;
    public static final int THEME_MATERIAL_YOU_LIGHT = 6;
    private static final long TRIM_LOG_BYTES = 262144;
    private static Context sAppContext;
    private static LinearLayout sAutofillRow;
    private static HorizontalScrollView sAutofillScroll;
    private static File sStorageDir;
    private static final Object LOG_LOCK = new Object();
    private static volatile long sIgnoreNextClipUntil = 0;
    private static volatile String sIgnoreNextClipText = null;
    private static boolean sCrashHandlerInstalled = false;
    private static Boolean sLastHomeDarkMode = null;
    private static final Handler sMainHandler = new Handler(Looper.getMainLooper());
    private static final Paint sShadowPaint = new Paint(1);
    private static final RectF sTmpRect = new RectF();
    private static int sAutofillRequestSeq = 0;
    private static final Runnable sClearAutofillRunnable = new Runnable() { // from class: kl.ime.go.ModernKit.1
        @Override // java.lang.Runnable
        public void run() {
            ModernKit.clearAutofillBar();
        }
    };
    private static final int[] GREO_THEME_COLORS = {1912602624, -868928203, -1052689, -868928203, -16711681, 2130771967, 16777215, 16777215, -1, 0, 1879048192, -1, 1118481, -16711681, -16711681, -1, -15663084, -915378064, -5921368};
    private static final int[][] GBOARD_THEMES = {new int[]{-1249292, -1, -14737633, -2890755, -14737633, -16033840, 637534208, 0, 570425344, 0, -1, -14737633, -1249292, -14737633, -10525848, -10525848, -1, -10525848, -16033840}, new int[]{-14408408, -12894911, -1842205, -13684427, -3881019, -5715974, 1157627904, 0, 889192448, 0, -11776172, -1, -14408408, -1842205, -4603705, -4603705, -12894911, -6643546, -5715974}, new int[]{-1511170, -1, -15249754, -2956292, -15249754, -15043608, 605713384, 0, 538604520, 0, -1, -15043608, -1511170, -15249754, -10525848, -10525848, -1, -15043608, -15043608}, new int[]{-16777216, -14803166, -1, -15592682, -4341306, -7686920, 1073741824, 0, 805306368, 0, -14144978, -1, -16777216, -1, -4603705, -4603705, -14803166, -6643546, -7686920}};
    private static volatile boolean sApplyingCustomLayout = false;

    interface IntConsumer {
        void accept(int i);
    }

    public static void applyGboardLayout(Context context, boolean z) {
        PreferenceManager.getDefaultSharedPreferences(context).edit().putInt(PREF_LAYOUT, z ? 1 : 2).commit();
        if (M.l != null) {
            applyGboardLayoutInternal(z);
            if (M.v != null) {
                M.v.iv();
            }
        }
        logEvent("LAYOUT", "applyGboardLayout diy=" + z);
    }

    public static void applyGboardLayoutInternal(boolean z) {
        if (M.l == null) {
            return;
        }
        sApplyingCustomLayout = true;
        try {
            M.l.parse(z ? DIY_GREO_JSON : "");
        } catch (Throwable th) {
            try {
                logError("LAYOUT", "applyGboardLayoutInternal error", th);
            } finally {
                sApplyingCustomLayout = false;
            }
        }
    }

    public static void applyKeyShape(Context context, boolean z) {
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        float f = z ? 10.5f : 4.5f;
        float f2 = z ? 10.5f : 4.5f;
        if (z) {
        }
        if (z) {
        }
        SharedPreferences.Editor editorEdit = defaultSharedPreferences.edit();
        editorEdit.putInt(PREF_KEY_SHAPE, z ? 1 : 0);
        editorEdit.putFloat("K.rx", f);
        editorEdit.putFloat("K.rxl", f);
        editorEdit.putFloat("K.rxL", f2);
        editorEdit.putFloat("K.rx.L", f2);
        editorEdit.commit();
        if (M.k != null) {
            M.k.rx = f;
        }
        if (M.v != null) {
            M.v.us();
        }
        liveRefresh();
        logEvent("LAYOUT", "applyKeyShape rounded=" + z);
    }

    public static void applyTheme(Context context, int i) {
        int[] iArrResolveMaterialYouColors;
        if (i < 0 || i > 7) {
            i = 5;
        }
        boolean z = true;
        boolean z2 = (context.getResources().getConfiguration().uiMode & 48) == 32;
        if (i == 5) {
            iArrResolveMaterialYouColors = GREO_THEME_COLORS;
        } else if (i == 4) {
            iArrResolveMaterialYouColors = resolveMaterialYouColors(context, z2);
            z = z2;
        } else if (i == 6) {
            iArrResolveMaterialYouColors = resolveMaterialYouColors(context, false);
            z = false;
        } else if (i == 7) {
            iArrResolveMaterialYouColors = resolveMaterialYouColors(context, true);
        } else {
            if (i != 1 && i != 3) {
                z = false;
            }
            iArrResolveMaterialYouColors = GBOARD_THEMES[i];
        }
        SharedPreferences.Editor editorEdit = PreferenceManager.getDefaultSharedPreferences(context).edit();
        for (int i2 = 0; i2 < iArrResolveMaterialYouColors.length; i2++) {
            editorEdit.putInt("V.co" + i2, iArrResolveMaterialYouColors[i2]);
        }
        editorEdit.putInt(PREF_THEME, i);
        editorEdit.commit();
        if (M.v != null) {
            if (M.v.co == null || M.v.co.length < iArrResolveMaterialYouColors.length) {
                M.v.co = (int[]) iArrResolveMaterialYouColors.clone();
            } else {
                System.arraycopy(iArrResolveMaterialYouColors, 0, M.v.co, 0, iArrResolveMaterialYouColors.length);
            }
            M.v.iv();
        }
        updateAutofillBarColors(context);
        logEvent("THEME", "applyTheme idx=" + i + " isDark=" + z + " (colors only)");
    }

    public static void applyWindowSystemBars(Activity activity, boolean z) {
        if (activity == null || activity.getWindow() == null) {
            return;
        }
        try {
            int appBgPage = getAppBgPage(activity, z);
            activity.getWindow().setStatusBarColor(appBgPage);
            activity.getWindow().setNavigationBarColor(appBgPage);
            if (Build.VERSION.SDK_INT >= 23) {
                View decorView = activity.getWindow().getDecorView();
                int systemUiVisibility = decorView.getSystemUiVisibility();
                decorView.setSystemUiVisibility(z ? systemUiVisibility & (-8193) : systemUiVisibility | 8192);
            }
        } catch (Throwable th) {
        }
    }

    public static int brightenRgb20(int i) {
        int i2 = (i >>> 24) & 255;
        int i3 = ((((i >>> 16) & 255) * 120) + 50) / 100;
        if (i3 > 255) {
            i3 = 255;
        }
        int i4 = ((((i >>> 8) & 255) * 120) + 50) / 100;
        if (i4 > 255) {
            i4 = 255;
        }
        int i5 = (((i & 255) * 120) + 50) / 100;
        if (i5 > 255) {
            i5 = 255;
        }
        return (i2 << 24) | (i3 << 16) | (i4 << 8) | i5;
    }

    public static void clearAutofillBar() {
        sMainHandler.removeCallbacks(sClearAutofillRunnable);
        if (sAutofillScroll != null) {
            sMainHandler.post(new Runnable() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda26
                @Override // java.lang.Runnable
                public final void run() {
                    ModernKit.lambda$clearAutofillBar$1();
                }
            });
        }
    }

    public static void clearClipboardHistory() {
        Context context = M.i != null ? M.i : sAppContext;
        if (context != null) {
            getClipboardPrefs(context).edit().remove(PREF_CLIPBOARD_DATA).commit();
            if (!isKeepPermanentClipboard(context)) {
                writeClipboardTxt(context, new ArrayList());
            }
        }
        logEvent("CLIPBOARD", "clearClipboardHistory");
    }

    private static void clearLogsFile(Context context) {
        File appStorageDir = getAppStorageDir(context);
        if (appStorageDir == null) {
            return;
        }
        File file = new File(appStorageDir, "logs.txt");
        synchronized (LOG_LOCK) {
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file, false);
                fileOutputStream.write(new byte[0]);
                fileOutputStream.close();
            } catch (Throwable th) {
            }
        }
    }

    public static Intent createGoogleSearchIntent(CharSequence charSequence) {
        Intent launchIntentForPackage;
        String strTrim = charSequence != null ? charSequence.toString().trim() : "";
        boolean z = strTrim.isEmpty() || "Multiling+O+Keyboard".equalsIgnoreCase(strTrim) || "Multiling O Keyboard".equalsIgnoreCase(strTrim);
        logEvent("SEARCH", "createGoogleSearchIntent default=" + z);
        try {
            if (z) {
                if (M.i != null && (launchIntentForPackage = M.i.getPackageManager().getLaunchIntentForPackage("com.google.android.googlequicksearchbox")) != null) {
                    launchIntentForPackage.addFlags(268435456);
                    return launchIntentForPackage;
                }
                Intent intent = new Intent("android.intent.action.WEB_SEARCH");
                intent.setPackage("com.google.android.googlequicksearchbox");
                intent.addFlags(268435456);
                if (M.i != null && M.i.getPackageManager().resolveActivity(intent, 0) != null) {
                    return intent;
                }
                Intent intent2 = new Intent("android.intent.action.VIEW", Uri.parse("https://www.google.com"));
                intent2.addFlags(268435456);
                return intent2;
            }
            Intent intent3 = new Intent("android.intent.action.WEB_SEARCH");
            intent3.putExtra("query", strTrim);
            intent3.setPackage("com.google.android.googlequicksearchbox");
            intent3.addFlags(268435456);
            if (M.i != null && M.i.getPackageManager().resolveActivity(intent3, 0) != null) {
                return intent3;
            }
            Intent intent4 = new Intent("android.intent.action.WEB_SEARCH");
            intent4.putExtra("query", strTrim);
            intent4.addFlags(268435456);
            if (M.i != null && M.i.getPackageManager().resolveActivity(intent4, 0) != null) {
                return intent4;
            }
            try {
                strTrim = URLEncoder.encode(strTrim, "UTF-8");
            } catch (Throwable th) {
            }
            Intent intent5 = new Intent("android.intent.action.VIEW", Uri.parse("https://www.google.com/search?q=" + strTrim));
            intent5.addFlags(268435456);
            return intent5;
        } catch (Throwable th2) {
            logError("SEARCH", "Error creating Google Search intent", th2);
        }
    }

    public static InlineSuggestionsRequest createInlineSuggestionsRequest(Context context, Bundle bundle) {
        if (Build.VERSION.SDK_INT < 30 || !isKeepOpenOnAutofill(context)) {
            return null;
        }
        try {
            sMainHandler.removeCallbacks(sClearAutofillRunnable);
            InlinePresentationSpec inlinePresentationSpecBuild = new InlinePresentationSpec.Builder(new Size(dp(context, 80), dp(context, 32)), new Size(dp(context, 280), dp(context, 40))).build();
            ArrayList arrayList = new ArrayList();
            arrayList.add(inlinePresentationSpecBuild);
            logEvent("AUTOFILL", "createInlineSuggestionsRequest");
            return new InlineSuggestionsRequest.Builder(arrayList).setMaxSuggestionCount(6).build();
        } catch (Throwable th) {
            logError("AUTOFILL", "createInlineSuggestionsRequest error", th);
            return null;
        }
    }

    public static boolean deleteLastClipboardItem() {
        try {
            if (M.i == null || M.i.cm == null || M.i.cm.l == null || M.i.cm.l.isEmpty()) {
                return false;
            }
            M.i.cm.l.removeFirst();
            persistClipboardList(M.i.cm);
            logEvent("CLIPBOARD", "deleteLastClipboardItem remaining=" + M.i.cm.l.size());
            return true;
        } catch (Throwable th) {
            logError("CLIPBOARD", "deleteLastClipboardItem error", th);
            return false;
        }
    }

    public static int dp(Context context, int i) {
        return Math.round(TypedValue.applyDimension(1, i, context.getResources().getDisplayMetrics()));
    }

    public static boolean drawModernKey(K k, int i, Canvas canvas, float f, int i2, int i3) {
        if (k == null || k.r1 == null || canvas == null || ((-16777216) & i3) == 0) {
            return false;
        }
        k.r1.right += f;
        float f2 = M.dm != null ? M.dm.density * 1.5f : 3.0f;
        sTmpRect.set(k.r1.left, k.r1.top + f2, k.r1.right, k.r1.bottom + f2);
        sShadowPaint.setColor((M.v == null || !M.v.dt) ? 603979776 : 1426063360);
        k.drr(canvas, sTmpRect, sShadowPaint);
        if (i2 == 10 && M.v != null && M.v.co != null && M.v.co.length > 5 && i == 2) {
            i3 = M.v.co[5];
        }
        k.p.setColor(i3);
        k.p.clearShadowLayer();
        k.drr(canvas, k.r1, k.p);
        k.r1.right -= f;
        return true;
    }

    public static void ensureFirstTimeDefaults(Context context) {
        initContext(context);
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        if (!defaultSharedPreferences.getBoolean(PREF_INIT, false)) {
            resetAllToDefaults(context);
        } else if (defaultSharedPreferences.getInt(PREF_THEME, 5) == 4) {
            applyTheme(context, 4);
        }
    }

    public static void ensureStorageFiles(Context context) {
        File appStorageDir = getAppStorageDir(context);
        if (appStorageDir == null) {
            return;
        }
        try {
            File file = new File(appStorageDir, "clipboard.txt");
            if (!file.exists()) {
                file.createNewFile();
            }
            File file2 = new File(appStorageDir, "logs.txt");
            if (file2.exists()) {
                return;
            }
            file2.createNewFile();
        } catch (Throwable th) {
        }
    }

    public static String exportUserDictionaryFast(Context context) {
        if (context == null) {
            return "MLK_UDic_Begin\nMLK_UDic_End\n";
        }
        StringBuilder sb = new StringBuilder(4096);
        sb.append("MLK_UDic_Begin\n");
        Cursor cursorQuery = null;
        try {
            try {
                cursorQuery = context.getContentResolver().query(UserDictionary.Words.CONTENT_URI, new String[]{"word", "frequency", "locale"}, null, null, "_id ASC");
                if (cursorQuery != null && cursorQuery.moveToFirst()) {
                    do {
                        String string = cursorQuery.getString(0);
                        String string2 = cursorQuery.getString(1);
                        String string3 = cursorQuery.getString(2);
                        if (string != null && !string.isEmpty()) {
                            StringBuilder sbAppend = sb.append(string).append("::");
                            if (string2 == null) {
                                string2 = "100";
                            }
                            StringBuilder sbAppend2 = sbAppend.append(string2).append("::");
                            if (string3 == null) {
                                string3 = "";
                            }
                            sbAppend2.append(string3).append("\n");
                        }
                    } while (cursorQuery.moveToNext());
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            } catch (Throwable th) {
                try {
                    logError("UD", "exportUserDictionaryFast error", th);
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                } catch (Throwable th2) {
                    if (cursorQuery != null) {
                        try {
                            cursorQuery.close();
                        } catch (Throwable th3) {
                        }
                    }
                    throw th2;
                }
            }
        } catch (Throwable th4) {
        }
        sb.append("MLK_UDic_End\n");
        return sb.toString();
    }

    public static String formatAboutVersion(String str) {
        if (str == null || str.trim().isEmpty()) {
            return "Version 2.0.1-v166";
        }
        String strTrim = str.trim();
        int iIndexOf = strTrim.toLowerCase(Locale.US).indexOf("alpha");
        if (iIndexOf < 0) {
            return "Version " + strTrim + "-v166";
        }
        return "Version " + strTrim.substring(0, iIndexOf) + "v166";
    }

    public static int getAppAccent(Context context, boolean z) {
        if (!isNewColorBehavior(context)) {
            return z ? -2039584 : -10395295;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                return context.getColor(z ? R.color.system_accent1_200 : R.color.system_accent1_600);
            } catch (Throwable th) {
            }
        }
        return z ? -7686920 : -15043608;
    }

    public static int getAppAccentText(Context context, boolean z) {
        if (!isNewColorBehavior(context)) {
            return z ? -14408408 : -1;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                return context.getColor(z ? R.color.system_accent1_900 : R.color.system_neutral1_0);
            } catch (Throwable th) {
            }
        }
        return z ? -16765083 : -1;
    }

    public static int getAppBgCard(Context context, boolean z) {
        if (!isNewColorBehavior(context)) {
            return z ? -14803426 : -1;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                return context.getColor(z ? R.color.system_neutral2_800 : R.color.system_accent2_50);
            } catch (Throwable th) {
            }
        }
        return z ? -13881806 : -986119;
    }

    public static int getAppBgPage(Context context, boolean z) {
        if (!isNewColorBehavior(context)) {
            return z ? -15592942 : -657931;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                return context.getColor(z ? R.color.system_neutral1_900 : R.color.system_neutral2_10);
            } catch (Throwable th) {
            }
        }
        return z ? -15592682 : -723206;
    }

    public static int getAppDivider(Context context, boolean z) {
        if (isNewColorBehavior(context)) {
            return z ? -13816010 : -1709842;
        }
        return z ? -13750738 : -2039584;
    }

    public static int getAppInputBg(Context context, boolean z) {
        if (!isNewColorBehavior(context)) {
            return z ? -13948117 : -1250068;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                return context.getColor(z ? R.color.system_neutral2_700 : R.color.system_accent2_100);
            } catch (Throwable th) {
            }
        }
        return z ? -13815234 : -1512204;
    }

    private static String getAppLangDisplayName(Context context) {
        int appLangIndex = getAppLangIndex(context);
        if (appLangIndex == 1) {
            return "Bahasa Indonesia";
        }
        return appLangIndex == 2 ? "English" : t(context, "Automatic (Phone Language)", "Auto (Phone Language)");
    }

    private static int getAppLangIndex(Context context) {
        if (context == null) {
            return 0;
        }
        String string = PreferenceManager.getDefaultSharedPreferences(context).getString(PREF_APP_LANG, "auto");
        if ("id".equals(string)) {
            return 1;
        }
        return "en".equals(string) ? 2 : 0;
    }

    public static int getAppPillBg(Context context, boolean z) {
        return getAppInputBg(context, z);
    }

    public static int getAppPillFg(Context context, boolean z) {
        return getAppTxtPrimary(context, z);
    }

    public static int getAppSelectedPillBg(Context context, boolean z) {
        if (!isNewColorBehavior(context)) {
            return z ? -11908534 : -3618616;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                return context.getColor(z ? R.color.system_accent2_700 : R.color.system_accent1_200);
            } catch (Throwable th) {
            }
        }
        return z ? -13351850 : -4003841;
    }

    public static int getAppSelectedPillFg(Context context, boolean z) {
        if (!isNewColorBehavior(context)) {
            return z ? -1 : -15658735;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                return context.getColor(z ? R.color.system_accent2_100 : R.color.system_accent1_900);
            } catch (Throwable th) {
            }
        }
        return z ? -2956292 : -16769739;
    }

    public static File getAppStorageDir(Context context) {
        if (sStorageDir != null && sStorageDir.exists() && sStorageDir.canWrite()) {
            return sStorageDir;
        }
        Context applicationContext = context != null ? context.getApplicationContext() : sAppContext;
        if (applicationContext == null) {
            applicationContext = M.i;
        }
        if (applicationContext != null) {
            File externalFilesDir = applicationContext.getExternalFilesDir(null);
            if (externalFilesDir != null && (externalFilesDir.exists() || externalFilesDir.mkdirs())) {
                sStorageDir = externalFilesDir;
                return sStorageDir;
            }
            try {
                File filesDir = applicationContext.getFilesDir();
                if (filesDir != null && (filesDir.exists() || filesDir.mkdirs())) {
                    sStorageDir = filesDir;
                    return sStorageDir;
                }
            } catch (Throwable th) {
            }
        }
        return null;
    }

    public static int getAppTxtPrimary(Context context, boolean z) {
        if (!isNewColorBehavior(context)) {
            return z ? -1118482 : -14606047;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                return context.getColor(z ? R.color.system_neutral1_50 : R.color.system_neutral1_900);
            } catch (Throwable th) {
            }
        }
        return z ? -1842205 : -14737633;
    }

    public static int getAppTxtSecondary(Context context, boolean z) {
        if (!isNewColorBehavior(context)) {
            return z ? -6381922 : -9079435;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                return context.getColor(z ? R.color.system_neutral2_300 : R.color.system_neutral2_600);
            } catch (Throwable th) {
            }
        }
        return z ? -6643546 : -10525848;
    }

    public static float getCenterDy(RectF rectF, Paint paint, String str, int i, float f) {
        if (rectF == null || paint == null) {
            return 0.0f;
        }
        if (str != null) {
            int length = str.length();
            if (length > 5) {
                f *= 0.5f;
            } else if (length > 1) {
                f *= 0.6666667f;
            }
        }
        paint.setTextSize((i * f) / 90.0f);
        Paint.FontMetrics fontMetrics = paint.getFontMetrics();
        return ((-rectF.height()) * 0.5f) - ((fontMetrics.ascent + fontMetrics.descent) * 0.5f);
    }

    private static SharedPreferences getClipboardPrefs(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREF_CLIPBOARD_STORE, 0);
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        if (defaultSharedPreferences.contains(PREF_CLIPBOARD_DATA)) {
            String string = defaultSharedPreferences.getString(PREF_CLIPBOARD_DATA, null);
            if (string != null && !string.isEmpty() && !sharedPreferences.contains(PREF_CLIPBOARD_DATA)) {
                sharedPreferences.edit().putString(PREF_CLIPBOARD_DATA, string).commit();
            }
            defaultSharedPreferences.edit().remove(PREF_CLIPBOARD_DATA).commit();
        }
        return sharedPreferences;
    }

    public static int getHeaderRowHeightForC(C c, int i, int i2, int i3) {
        return (i == 0 && c != null && c.emj && c.moved) ? i2 : i3;
    }

    public static float getHeaderTextSizeForC(C c, int i, int i2, float f) {
        if (i != 0 || c == null || !c.emj || !c.moved) {
            return f;
        }
        float f2 = (i2 * 3) / 7.0f;
        if (M.k != null) {
            M.k.sts(f2);
        }
        return f2;
    }

    public static File getSavedSettingsTxtFile(Context context) {
        File appStorageDir = getAppStorageDir(context);
        if (appStorageDir == null) {
            return null;
        }
        File file = new File(appStorageDir, "settings.txt");
        if (!file.exists() || file.length() <= 0) {
            return null;
        }
        return file;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v6, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r12v2, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r25v1 */
    /* JADX WARN: Type inference failed for: r25v2 */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v8, types: [android.view.View, android.widget.ScrollView] */
    /* JADX WARN: Type inference failed for: r2v9, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r35v0, types: [android.app.Activity, android.content.Context] */
    public static boolean handleCustomColorActivity(final Activity activity) {
        final ?? linearLayout;
        ?? linearLayout2;
        final String[] strArr;
        int i;
        final EditText[] editTextArr;
        final View[] viewArr;
        final GradientDrawable[] gradientDrawableArr;
        final int i2;
        ?? r2;
        int i3;
        if (activity == 0 || activity.getIntent() == null || !activity.getIntent().getBooleanExtra("custom_color", false)) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 34) {
            try {
                activity.overrideActivityTransition(0, 0, 0);
                activity.overrideActivityTransition(1, 0, 0);
            } catch (Throwable th) {
            }
        }
        initContext(activity);
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        boolean zIsAppDarkMode = isAppDarkMode(activity);
        int appBgPage = getAppBgPage(activity, zIsAppDarkMode);
        int appDivider = getAppDivider(activity, zIsAppDarkMode);
        int appPillBg = getAppPillBg(activity, zIsAppDarkMode);
        int appPillFg = getAppPillFg(activity, zIsAppDarkMode);
        final int appTxtPrimary = getAppTxtPrimary(activity, zIsAppDarkMode);
        int appTxtSecondary = getAppTxtSecondary(activity, zIsAppDarkMode);
        try {
            if (activity.getActionBar() != null) {
                activity.getActionBar().hide();
            }
            while (true) {
                i3 = appPillBg;
                if (i2 >= i) {
                    break;
                }
                int i4 = defaultSharedPreferences.getInt("V.co" + i2, GREO_THEME_COLORS[i2]);
                LinearLayout linearLayout3 = new LinearLayout(activity);
                SharedPreferences sharedPreferences = defaultSharedPreferences;
                linearLayout3.setOrientation(0);
                linearLayout3.setGravity(16);
                int i5 = appBgPage;
                linearLayout3.setPadding(0, dp(activity, 5), 0, dp(activity, 5));
                View view = new View(activity);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(i4);
                gradientDrawable.setCornerRadius(dp(activity, 20));
                ?? r25 = r2;
                gradientDrawable.setStroke(dp(activity, 1), appDivider);
                view.setBackground(gradientDrawable);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(activity, 84), dp(activity, 40));
                layoutParams.setMargins(0, 0, dp(activity, 12), 0);
                view.setLayoutParams(layoutParams);
                viewArr[i2] = view;
                gradientDrawableArr[i2] = gradientDrawable;
                view.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda4
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        ModernKit.lambda$handleCustomColorActivity$10(activity, linearLayout, i2, view2);
                    }
                });
                linearLayout3.addView(view);
                TextView textView = new TextView(activity);
                textView.setText(strArr[i2]);
                textView.setTextColor(appTxtPrimary);
                textView.setTextSize(2, 12.5f);
                textView.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout3.addView(textView);
                EditText editText = new EditText(activity);
                editText.setText(String.format("%08X", Integer.valueOf(i4)));
                editText.setTextColor(appTxtPrimary);
                editText.setTextSize(2, 12.0f);
                editText.setTypeface(Typeface.MONOSPACE);
                editText.setSingleLine(true);
                editText.setLayoutParams(new LinearLayout.LayoutParams(dp(activity, 92), -2));
                linearLayout3.addView(editText);
                editTextArr[i2] = editText;
                linearLayout2.addView(linearLayout3);
                i2++;
                appPillBg = i3;
                defaultSharedPreferences = sharedPreferences;
                appPillFg = appPillFg;
                appBgPage = i5;
                r2 = r25;
                appDivider = appDivider;
                i = 19;
            }
        } catch (Throwable th2) {
        }
        linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(appBgPage);
        linearLayout.setFocusable(true);
        linearLayout.setFocusableInTouchMode(true);
        linearLayout.requestFocus();
        LinearLayout linearLayout4 = new LinearLayout(activity);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setBackgroundColor(appBgPage);
        linearLayout4.setPadding(dp(activity, 6), dp(activity, 4), dp(activity, 14), dp(activity, 4));
        linearLayout4.setMinimumHeight(dp(activity, 56));
        ImageView imageView = new ImageView(activity);
        final int iDp = dp(activity, 24);
        imageView.setImageDrawable(new Drawable() { // from class: kl.ime.go.ModernKit.3
            private final Paint p = new Paint(1);
            private final Path path = new Path();

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                Rect bounds = getBounds();
                float fWidth = bounds.width();
                float fHeight = bounds.height();
                float f = bounds.left + (fWidth / 2.0f);
                float f2 = bounds.top + (fHeight / 2.0f);
                float fMin = Math.min(fWidth, fHeight) / 24.0f;
                this.p.setColor(appTxtPrimary);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(2.0f * fMin);
                this.p.setStrokeCap(Paint.Cap.ROUND);
                this.p.setStrokeJoin(Paint.Join.ROUND);
                this.path.reset();
                float f3 = 7.0f * fMin;
                this.path.moveTo(f + f3, f2);
                float f4 = f - f3;
                this.path.lineTo(f4, f2);
                float f5 = f - (1.0f * fMin);
                float f6 = fMin * 6.0f;
                this.path.moveTo(f5, f2 - f6);
                this.path.lineTo(f4, f2);
                this.path.lineTo(f5, f2 + f6);
                canvas.drawPath(this.path, this.p);
            }

            @Override // android.graphics.drawable.Drawable
            public int getIntrinsicHeight() {
                return iDp;
            }

            @Override // android.graphics.drawable.Drawable
            public int getIntrinsicWidth() {
                return iDp;
            }

            @Override // android.graphics.drawable.Drawable
            public int getOpacity() {
                return -3;
            }

            @Override // android.graphics.drawable.Drawable
            public void setAlpha(int i6) {
            }

            @Override // android.graphics.drawable.Drawable
            public void setColorFilter(ColorFilter colorFilter) {
            }
        });
        imageView.setScaleType(ImageView.ScaleType.CENTER);
        imageView.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.finishWithFastSlide(activity);
            }
        });
        linearLayout4.addView(imageView, new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48)));
        TextView textView2 = new TextView(activity);
        textView2.setText("Custom Color");
        textView2.setTextColor(appTxtPrimary);
        textView2.setTextSize(2, 20.0f);
        textView2.setTypeface(Typeface.create("sans-serif-medium", 0));
        textView2.setPadding(dp(activity, 6), 0, dp(activity, 6), 0);
        linearLayout4.addView(textView2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout4);
        TextView textView3 = new TextView(activity);
        textView3.setText("Tap a color box to open the color picker, or edit the ARGB hex code:");
        textView3.setTextColor(appTxtSecondary);
        textView3.setTextSize(2, 12.0f);
        textView3.setPadding(dp(activity, 16), dp(activity, 4), dp(activity, 16), dp(activity, 8));
        linearLayout.addView(textView3);
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setBackgroundColor(appBgPage);
        scrollView.setFillViewport(true);
        linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(activity, 16), dp(activity, 4), dp(activity, 16), dp(activity, 12));
        strArr = new String[]{"Background (V.co0)", "Key1 (V.co1)", "Text1 (V.co2)", "Key2 (V.co3)", "Text2 (V.co4)", "Highlight (V.co5)", "Key1 Shadow (V.co6)", "Text1 Shadow (V.co7)", "Key2 Shadow (V.co8)", "Text2 Shadow (V.co9)", "Popup (V.co10)", "Popup Text (V.co11)", "Suggestion Bar (V.co12)", "Suggestion Bar Text (V.co13)", "Sub-text1 (V.co14)", "Sub-text2 (V.co15)", "Space bar (V.co16)", "Space bar text (V.co17)", "Suggestion Highlight (V.co18)"};
        i = 19;
        editTextArr = new EditText[19];
        viewArr = new View[19];
        gradientDrawableArr = new GradientDrawable[19];
        i2 = 0;
        r2 = scrollView;
        int i6 = appBgPage;
        final SharedPreferences sharedPreferences2 = defaultSharedPreferences;
        r2.addView(linearLayout2);
        linearLayout.addView(r2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        ?? linearLayout5 = new LinearLayout(activity);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(8388629);
        linearLayout5.setBackgroundColor(i6);
        linearLayout5.setPadding(dp(activity, 16), dp(activity, 10), dp(activity, 16), dp(activity, 14));
        Button button = new Button(activity);
        button.setText(t(activity, "Close", "Close"));
        button.setAllCaps(false);
        button.setTextColor(appTxtPrimary);
        button.setTextSize(2, 14.0f);
        button.setBackgroundColor(0);
        button.setPadding(dp(activity, 16), dp(activity, 8), dp(activity, 16), dp(activity, 8));
        button.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.finishWithFastSlide(activity);
            }
        });
        linearLayout5.addView(button);
        Button button2 = new Button(activity);
        button2.setText(t(activity, "Save", "Save"));
        styleMiniPillButton(activity, button2, i3, appPillFg);
        button2.setTextSize(2, 14.0f);
        button2.setMinWidth(dp(activity, 84));
        button2.setMinimumWidth(dp(activity, 84));
        button2.setPadding(dp(activity, 18), dp(activity, 8), dp(activity, 18), dp(activity, 8));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, dp(activity, 40));
        layoutParams2.setMargins(dp(activity, 8), 0, 0, 0);
        button2.setLayoutParams(layoutParams2);
        button2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModernKit.lambda$handleCustomColorActivity$12(sharedPreferences2, strArr, editTextArr, activity, view2);
            }
        });
        linearLayout5.addView(button2);
        linearLayout.addView(linearLayout5);
        linearLayout.setFocusable(true);
        linearLayout.setFocusableInTouchMode(true);
        linearLayout.requestFocus();
        activity.setContentView(linearLayout);
        try {
            Window window = activity.getWindow();
            if (window == null) {
                return true;
            }
            window.setBackgroundDrawable(new ColorDrawable(i6));
            if (window.getDecorView() != null) {
                window.getDecorView().setBackgroundColor(i6);
            }
            window.setSoftInputMode(51);
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(i6);
            window.setNavigationBarColor(i6);
            if (Build.VERSION.SDK_INT >= 23) {
                View decorView = window.getDecorView();
                int systemUiVisibility = decorView.getSystemUiVisibility();
                decorView.setSystemUiVisibility(!zIsAppDarkMode ? systemUiVisibility | 8192 : systemUiVisibility & (-8193));
            }
            window.getDecorView().getViewTreeObserver().addOnWindowFocusChangeListener(new ViewTreeObserver.OnWindowFocusChangeListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda7
                @Override // android.view.ViewTreeObserver.OnWindowFocusChangeListener
                public final void onWindowFocusChanged(boolean z) {
                    ModernKit.lambda$handleCustomColorActivity$13(strArr, sharedPreferences2, gradientDrawableArr, viewArr, editTextArr, z);
                }
            });
            return true;
        } catch (Throwable th3) {
            logError("UI", "handleCustomColorActivity error", th3);
            return true;
        }
    }

    public static boolean handleInlineSuggestionsResponse(final Context context, InlineSuggestionsResponse inlineSuggestionsResponse) {
        if (Build.VERSION.SDK_INT < 30 || inlineSuggestionsResponse == null || !isKeepOpenOnAutofill(context)) {
            return false;
        }
        sMainHandler.removeCallbacks(sClearAutofillRunnable);
        try {
            List<InlineSuggestion> inlineSuggestions = inlineSuggestionsResponse.getInlineSuggestions();
            if (inlineSuggestions != null && !inlineSuggestions.isEmpty()) {
                if (sAutofillRow != null && sAutofillScroll != null) {
                    final int i = sAutofillRequestSeq + 1;
                    sAutofillRequestSeq = i;
                    final int size = inlineSuggestions.size();
                    final ArrayList arrayList = new ArrayList();
                    final int[] iArr = {0};
                    logEvent("AUTOFILL", "handleInlineSuggestionsResponse count=" + size);
                    Executor executor = new Executor() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda24
                        @Override // java.util.concurrent.Executor
                        public final void execute(Runnable runnable) {
                            ModernKit.sMainHandler.post(runnable);
                        }
                    };
                    Size size2 = new Size(-2, dp(context, 36));
                    Iterator<InlineSuggestion> it = inlineSuggestions.iterator();
                    while (it.hasNext()) {
                        it.next().inflate(context, size2, executor, new Consumer() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda25
                            @Override // java.util.function.Consumer
                            public final void accept(Object obj) {
                                ModernKit.lambda$handleInlineSuggestionsResponse$3(i, iArr, arrayList, size, context, (InlineContentView) obj);
                            }
                        });
                    }
                    return true;
                }
                return false;
            }
            scheduleClearAutofillBar();
            return true;
        } catch (Throwable th) {
            logError("AUTOFILL", "handleInlineSuggestionsResponse error", th);
            return false;
        }
    }

    public static void handleModernPreferenceClick(Activity activity, Preference preference, final Button button, boolean z, int i, int i2, int i3, int i4, int i5, int i6, int i7) {
        final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        try {
            if (preference.getOnPreferenceClickListener() != null && preference.getOnPreferenceClickListener().onPreferenceClick(preference)) {
                return;
            }
        } catch (Throwable th) {
            logError("UI", "onPreferenceClick error", th);
        }
        int i8 = 0;
        if (preference.getIntent() != null) {
            try {
                activity.startActivity(preference.getIntent());
                return;
            } catch (Throwable th2) {
                logError("UI", "Preference intent error", th2);
                Toast.makeText(activity, "Cannot open this menu", 0).show();
                return;
            }
        }
        if (preference instanceof EditTextPreference) {
            final EditTextPreference editTextPreference = (EditTextPreference) preference;
            String string = editTextPreference.getTitle() != null ? editTextPreference.getTitle().toString() : "";
            String text = editTextPreference.getText();
            String string2 = (text != null || editTextPreference.getKey() == null) ? text : defaultSharedPreferences.getString(editTextPreference.getKey(), "");
            LinearLayout linearLayout = new LinearLayout(activity);
            linearLayout.setOrientation(1);
            int iDp = dp(activity, 16);
            linearLayout.setPadding(iDp, iDp, iDp, dp(activity, 8));
            final EditText editTextMakeEditText = makeEditText(activity, string, 131073, z, i3, i4);
            editTextMakeEditText.setSingleLine(false);
            editTextMakeEditText.setHorizontallyScrolling(false);
            editTextMakeEditText.setMinLines(4);
            editTextMakeEditText.setMaxLines(12);
            editTextMakeEditText.setGravity(8388659);
            if (string2 != null) {
                editTextMakeEditText.setText(string2);
            }
            linearLayout.addView(editTextMakeEditText);
            showUnifiedOptionDialog(activity, string, linearLayout, z, t(activity, "Save", "Save"), new Runnable() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda27
                @Override // java.lang.Runnable
                public final void run() {
                    ModernKit.lambda$handleModernPreferenceClick$4(editTextMakeEditText, editTextPreference, defaultSharedPreferences);
                }
            }, t(activity, "Cancel", "Cancel"));
            return;
        }
        if (preference instanceof ListPreference) {
            final ListPreference listPreference = (ListPreference) preference;
            final CharSequence[] entries = listPreference.getEntries();
            final CharSequence[] entryValues = listPreference.getEntryValues();
            if (entries == null || entryValues == null) {
                return;
            }
            String value = listPreference.getValue();
            while (true) {
                if (i8 >= entryValues.length) {
                    i8 = -1;
                    break;
                } else if (value != null && value.contentEquals(entryValues[i8])) {
                    break;
                } else {
                    i8++;
                }
            }
            String string3 = listPreference.getTitle() != null ? listPreference.getTitle().toString() : "";
            final String str = string3;
            showUnifiedChoiceDialog(activity, string3, entries, i8, z, new IntConsumer() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda28
                @Override // kl.ime.go.ModernKit.IntConsumer
                public final void accept(int i9) {
                    ModernKit.lambda$handleModernPreferenceClick$5(entryValues, listPreference, defaultSharedPreferences, button, str, entries, i9);
                }
            });
        }
    }

    public static void importUserDictionaryFast(Context context, String str) {
        importUserDictionaryFast(context, str, null);
    }

    public static void importUserDictionaryFast(final Context context, final String str, final Runnable runnable) {
        if (context == null) {
            return;
        }
        final Handler handler = new Handler(Looper.getMainLooper());
        if (str == null || !str.contains("MLK_UDic_Begin")) {
            handler.post(new Runnable() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    Toast.makeText(context, "Invalid format (Missing MLK_UDic_Begin)", 0).show();
                }
            });
        } else {
            new Thread(new Runnable() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ModernKit.lambda$importUserDictionaryFast$28(str, context, handler, runnable);
                }
            }).start();
        }
    }

    private static void importVerbatimSettingsAsset(Context context, SharedPreferences sharedPreferences) {
        BufferedReader bufferedReader = null;
        try {
            try {
                BufferedReader reader = DefaultSettings.getReader();
                try {
                    importVerbatimSettingsFromReader(reader, sharedPreferences);
                    reader.close();
                } catch (Throwable th) {
                    th = th;
                    bufferedReader = reader;
                    try {
                        logError("CONFIG", "Failed importing DefaultSettings", th);
                        if (bufferedReader == null) {
                        } else {
                            bufferedReader.close();
                        }
                    } catch (Throwable th2) {
                        if (bufferedReader != null) {
                            try {
                                bufferedReader.close();
                            } catch (Throwable th3) {
                            }
                        }
                        throw th2;
                    }
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (Throwable th5) {
        }
    }

    private static boolean importVerbatimSettingsFile(File file, SharedPreferences sharedPreferences) {
        BufferedReader bufferedReader = null;
        try {
            BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(new FileInputStream(file), "UTF-8"));
            try {
                boolean zImportVerbatimSettingsFromReader = importVerbatimSettingsFromReader(bufferedReader2, sharedPreferences);
                try {
                    bufferedReader2.close();
                } catch (Throwable th) {
                }
                return zImportVerbatimSettingsFromReader;
            } catch (Throwable th2) {
                th = th2;
                bufferedReader = bufferedReader2;
                try {
                    logError("CONFIG", "Failed importing settings.txt", th);
                    if (bufferedReader == null) {
                        return false;
                    }
                    try {
                        return false;
                    } catch (Throwable th3) {
                        return false;
                    }
                } finally {
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (Throwable th4) {
                        }
                    }
                }
            }
        } catch (Throwable th5) {
            th = th5;
        }
    }

    /* JADX WARN: Code duplicated, block: B:58:0x00ee A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:80:? A[RETURN, SYNTHETIC] */
    private static boolean importVerbatimSettingsFromReader(BufferedReader bufferedReader, SharedPreferences sharedPreferences) {
        int i;
        try {
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            i = 0;
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    if (line.startsWith("__")) {
                        String[] strArrSplit = line.substring(2).split("::", -1);
                        if (strArrSplit.length == 3 && !strArrSplit[2].isEmpty()) {
                            String str = strArrSplit[0];
                            if (!PREF_CLIPBOARD_DATA.equals(str)) {
                                String str2 = strArrSplit[1];
                                char cCharAt = strArrSplit[2].charAt(0);
                                if (cCharAt == 'B') {
                                    try {
                                        editorEdit.putBoolean(str, str2.length() > 0 && str2.charAt(0) == 't');
                                    } catch (Throwable th) {
                                        logError("CONFIG", "Error parsing key=" + str, th);
                                    }
                                } else if (cCharAt == 'F') {
                                    editorEdit.putFloat(str, Float.parseFloat(str2));
                                } else if (cCharAt == 'I') {
                                    editorEdit.putInt(str, Integer.parseInt(str2));
                                } else if (cCharAt == 'L') {
                                    editorEdit.putLong(str, Long.parseLong(str2));
                                } else if (cCharAt == 'X') {
                                    editorEdit.putInt(str, (int) Long.parseLong(str2, 16));
                                } else if (cCharAt == 'S') {
                                    editorEdit.putString(str, str2.replace(" ", "").replace("\n", "").replace("%0A", "\n").replace("%20", " ").replace("%5F%5F", "__").replace("%3A%3A", "::"));
                                }
                                i++;
                            }
                        }
                    }
                } catch (Throwable th2) {
                    th = th2;
                    logError("CONFIG", "Failed parsing settings stream", th);
                }
                th = th2;
                logError("CONFIG", "Failed parsing settings stream", th);
                if (i > 0) {
                    return true;
                }
                return false;
            }
            editorEdit.commit();
        } catch (Throwable th3) {
            th = th3;
            i = 0;
        }
        if (i > 0) {
            return true;
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0118 A[Catch: all -> 0x00bc, TRY_LEAVE, TryCatch #1 {all -> 0x00bc, blocks: (B:42:0x00b7, B:46:0x00c0, B:48:0x00c6, B:50:0x00d0, B:52:0x00d6, B:54:0x00e3, B:56:0x00eb, B:58:0x00f9, B:60:0x010b, B:64:0x0118), top: B:72:0x00b7 }] */
    public static void initClipboard(CM cm, ClipboardManager clipboardManager) {
        CharSequence text;
        CharSequence text2;
        if (cm == null) {
            return;
        }
        initContext(M.i);
        if (cm.l == null) {
            cm.l = new LinkedList<>();
        }
        cm.l.clear();
        Context context = M.i != null ? M.i : sAppContext;
        ClipData primaryClip = null;
        boolean z = false;
        if (context != null) {
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
            String string = getClipboardPrefs(context).getString(PREF_CLIPBOARD_DATA, null);
            if (string == null || string.isEmpty()) {
                Iterator<String> it = readClipboardTxt(context).iterator();
                while (it.hasNext()) {
                    cm.l.addLast(ClipData.newPlainText("clip", it.next()));
                }
            } else {
                try {
                    JSONArray jSONArray = new JSONArray(string);
                    for (int i = 0; i < jSONArray.length(); i++) {
                        String strOptString = jSONArray.optString(i, null);
                        if (strOptString != null && !strOptString.isEmpty()) {
                            cm.l.addLast(ClipData.newPlainText("clip", strOptString));
                        }
                    }
                } catch (Throwable th) {
                    logError("CLIPBOARD", "Failed parsing stored clipboard", th);
                }
            }
            boolean z2 = defaultSharedPreferences.getBoolean(PREF_CLIPBOARD_UNLIMITED, true);
            int iMax = Math.max(1, defaultSharedPreferences.getInt(PREF_CLIPBOARD_LIMIT, 100));
            if (z2) {
                iMax = Math.max(16, cm.l.size() + 1);
            }
            cm.sz = iMax;
        } else if (cm.sz <= 0) {
            cm.sz = 16;
        }
        if (clipboardManager != null) {
            try {
                primaryClip = clipboardManager.getPrimaryClip();
                if (primaryClip != null && primaryClip.getItemCount() > 0 && (text = primaryClip.getItemAt(0).getText()) != null && text.length() > 0) {
                    String string2 = text.toString();
                    if (!cm.l.isEmpty() && cm.l.getFirst() != null && cm.l.getFirst().getItemCount() > 0 && (text2 = cm.l.getFirst().getItemAt(0).getText()) != null && string2.equals(text2.toString())) {
                        z = true;
                    }
                    if (!z) {
                        cm.l.addFirst(primaryClip);
                        persistClipboardList(cm);
                    }
                }
            } catch (Throwable th2) {
                logError("CLIPBOARD", "initClipboard error", th2);
            }
        } else if (primaryClip != null) {
            String string3 = text.toString();
            if (!cm.l.isEmpty()) {
                z = true;
            }
            if (!z) {
                cm.l.addFirst(primaryClip);
                persistClipboardList(cm);
            }
        }
        logEvent("CLIPBOARD", "initClipboard items=" + cm.l.size());
    }

    public static void initContext(Context context) {
        if (context != null && sAppContext == null) {
            sAppContext = context.getApplicationContext();
            if (sAppContext == null) {
                sAppContext = context;
            }
        }
        installCrashHandler(sAppContext != null ? sAppContext : context);
        if (sAppContext != null) {
            context = sAppContext;
        }
        ensureStorageFiles(context);
    }

    public static void installCrashHandler(Context context) {
        if (sCrashHandlerInstalled) {
            return;
        }
        sCrashHandlerInstalled = true;
        final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda15
            @Override // java.lang.Thread.UncaughtExceptionHandler
            public final void uncaughtException(Thread thread, Throwable th) {
                ModernKit.lambda$installCrashHandler$0(defaultUncaughtExceptionHandler, thread, th);
            }
        });
        logEvent("LOG", "Crash handler installed (sdk=" + Build.VERSION.SDK_INT + ")");
    }

    public static boolean isAppDarkMode(Context context) {
        if (context == null) {
            return true;
        }
        return PreferenceManager.getDefaultSharedPreferences(context).getBoolean("V.dt", (context.getResources().getConfiguration().uiMode & 48) == 32);
    }

    private static boolean isIEContentMatchingOption(String str, String str2) {
        boolean z = "Autotext".equals(str) || "Next Word".equals(str);
        if (str2 == null || str2.trim().isEmpty()) {
            return z;
        }
        String strTrim = str2.trim();
        if ("Theme".equals(str)) {
            return strTrim.contains("V.co") || strTrim.contains("K.rx") || strTrim.contains("K.fs") || strTrim.contains("OK_Settings_Begin");
        }
        if ("Settings".equals(str)) {
            return strTrim.contains("OK_Settings_Begin") || strTrim.contains("__");
        }
        if ("User Dictionary".equals(str)) {
            return strTrim.contains("MLK_UDic_Begin") || strTrim.isEmpty();
        }
        if (z) {
            return !strTrim.startsWith("OK_Settings_Begin");
        }
        return true;
    }

    public static boolean isImeEnabled(Context context) {
        try {
            InputMethodManager inputMethodManager = (InputMethodManager) context.getSystemService("input_method");
            String packageName = context.getPackageName();
            Iterator<InputMethodInfo> it = inputMethodManager.getEnabledInputMethodList().iterator();
            while (it.hasNext()) {
                if (packageName.equalsIgnoreCase(it.next().getPackageName())) {
                    return true;
                }
            }
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    public static boolean isIndonesian(Context context) {
        String string = "auto";
        if (context != null) {
            try {
                string = PreferenceManager.getDefaultSharedPreferences(context).getString(PREF_APP_LANG, "auto");
            } catch (Throwable th) {
            }
        }
        if ("id".equals(string)) {
            return true;
        }
        if ("en".equals(string)) {
            return false;
        }
        try {
            String language = Locale.getDefault().getLanguage();
            return "id".equalsIgnoreCase(language) || "in".equalsIgnoreCase(language);
        } catch (Throwable th2) {
            return false;
        }
    }

    public static boolean isKeepOpenOnAutofill(Context context) {
        if (context == null) {
            return false;
        }
        return PreferenceManager.getDefaultSharedPreferences(context).getBoolean(PREF_KEEP_OPEN_AUTOFILL, false);
    }

    public static boolean isKeepPermanentClipboard(Context context) {
        if (context == null) {
            return true;
        }
        try {
            return PreferenceManager.getDefaultSharedPreferences(context).getBoolean(PREF_CLIPBOARD_KEEP, true);
        } catch (Throwable unused) {
            return true;
        }
    }

    private static boolean isNewColorBehavior(Context context) {
        try {
            return PreferenceManager.getDefaultSharedPreferences(context).getBoolean("L.ncb", true);
        } catch (Throwable th) {
            return true;
        }
    }

    static /* synthetic */ void lambda$clearAutofillBar$1() {
        if (sAutofillRow != null) {
            sAutofillRow.removeAllViews();
        }
        if (sAutofillScroll == null || sAutofillScroll.getVisibility() == 8) {
            return;
        }
        sAutofillScroll.setVisibility(8);
    }

    static /* synthetic */ void lambda$handleCustomColorActivity$10(Activity activity, LinearLayout linearLayout, int i, View view) {
        try {
            View currentFocus = activity.getCurrentFocus();
            if (currentFocus != null) {
                currentFocus.clearFocus();
            }
            linearLayout.requestFocus();
            InputMethodManager inputMethodManager = (InputMethodManager) activity.getSystemService("input_method");
            if (inputMethodManager != null) {
                inputMethodManager.hideSoftInputFromWindow(linearLayout.getWindowToken(), 0);
            }
        } catch (Throwable th) {
        }
        if (M.v == null || M.i == null) {
            Toast.makeText(activity, "Tap the test typing field first to activate the keyboard", 0).show();
            return;
        }
        Intent intent = new Intent(activity, (Class<?>) SP.class);
        intent.putExtra("co", i + 1);
        activity.startActivity(intent);
        GOKSettingsUI.applyMainOptionOpenTransition(activity);
    }

    static /* synthetic */ void lambda$handleCustomColorActivity$12(SharedPreferences sharedPreferences, String[] strArr, EditText[] editTextArr, Activity activity, View view) {
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        for (int i = 0; i < strArr.length; i++) {
            String strReplace = editTextArr[i].getText().toString().trim().replace("#", "");
            try {
                if (strReplace.length() == 6) {
                    strReplace = "FF" + strReplace;
                }
                int i2 = (int) Long.parseLong(strReplace, 16);
                editorEdit.putInt("V.co" + i, i2);
                if (M.v != null && M.v.co != null && i < M.v.co.length) {
                    M.v.co[i] = i2;
                }
            } catch (Throwable th) {
            }
        }
        editorEdit.commit();
        if (M.v != null) {
            M.v.ss();
            M.v.iv();
        }
        updateAutofillBarColors(activity);
        logEvent("THEME", "Saved custom colors via Custom Color page");
        showChangeToast(activity, "Theme colors saved");
        GOKSettingsUI.finishWithFastSlide(activity);
    }

    static /* synthetic */ void lambda$handleCustomColorActivity$13(String[] strArr, SharedPreferences sharedPreferences, GradientDrawable[] gradientDrawableArr, View[] viewArr, EditText[] editTextArr, boolean z) {
        if (z) {
            int i = 0;
            while (i < strArr.length) {
                int i2 = (M.v == null || M.v.co == null || i >= M.v.co.length) ? sharedPreferences.getInt("V.co" + i, GREO_THEME_COLORS[i]) : M.v.co[i];
                gradientDrawableArr[i].setColor(i2);
                viewArr[i].invalidate();
                if (!editTextArr[i].isFocused()) {
                    String str = String.format("%08X", Integer.valueOf(i2));
                    Editable text = editTextArr[i].getText();
                    if (text == null || !str.equals(text.toString())) {
                        editTextArr[i].setText(str);
                    }
                }
                i++;
            }
        }
    }

    static /* synthetic */ void lambda$handleInlineSuggestionsResponse$3(int i, int[] iArr, List list, int i2, Context context, InlineContentView inlineContentView) {
        if (i != sAutofillRequestSeq) {
            return;
        }
        iArr[0] = iArr[0] + 1;
        if (inlineContentView != null) {
            list.add(inlineContentView);
        }
        if (iArr[0] < i2 || sAutofillRow == null || sAutofillScroll == null) {
            return;
        }
        sAutofillRow.removeAllViews();
        updateAutofillBarColors(context);
        Iterator it = list.iterator();
        while (it.hasNext()) {
            InlineContentView inlineContentView2 = (InlineContentView) it.next();
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(context, 36));
            layoutParams.setMargins(dp(context, 4), 0, dp(context, 4), 0);
            inlineContentView2.setLayoutParams(layoutParams);
            sAutofillRow.addView(inlineContentView2);
        }
        if (!list.isEmpty() && sAutofillScroll.getVisibility() != 0) {
            sAutofillScroll.setVisibility(0);
        } else {
            if (!list.isEmpty() || sAutofillScroll.getVisibility() == 8) {
                return;
            }
            sAutofillScroll.setVisibility(8);
        }
    }

    static /* synthetic */ void lambda$handleModernPreferenceClick$4(EditText editText, EditTextPreference editTextPreference, SharedPreferences sharedPreferences) {
        String string = editText.getText().toString();
        editTextPreference.setText(string);
        if (editTextPreference.getKey() != null) {
            sharedPreferences.edit().putString(editTextPreference.getKey(), string).commit();
        }
        if (editTextPreference.getOnPreferenceChangeListener() != null) {
            editTextPreference.getOnPreferenceChangeListener().onPreferenceChange(editTextPreference, string);
        }
        if (S.s != null) {
            S.s.l();
        }
        liveRefresh();
    }

    static /* synthetic */ void lambda$handleModernPreferenceClick$5(CharSequence[] charSequenceArr, ListPreference listPreference, SharedPreferences sharedPreferences, Button button, String str, CharSequence[] charSequenceArr2, int i) {
        String string = charSequenceArr[i].toString();
        listPreference.setValue(string);
        if (listPreference.getKey() != null) {
            sharedPreferences.edit().putString(listPreference.getKey(), string).commit();
        }
        if (listPreference.getOnPreferenceChangeListener() != null) {
            listPreference.getOnPreferenceChangeListener().onPreferenceChange(listPreference, string);
        }
        if (button != null) {
            button.setText(str + ": " + String.valueOf(charSequenceArr2[i]));
        }
        if (S.s != null) {
            S.s.l();
        }
        liveRefresh();
    }

    static /* synthetic */ void lambda$importUserDictionaryFast$26(Context context, int i, Runnable runnable) {
        Toast.makeText(context, "Successfully imported (" + i + " entri)", 0).show();
        if (runnable != null) {
            runnable.run();
        }
    }

    /* JADX WARN: Code duplicated, block: B:25:0x00a1 A[Catch: all -> 0x01a0, TryCatch #0 {all -> 0x01a0, blocks: (B:11:0x005a, B:50:0x0135, B:14:0x0066, B:16:0x0073, B:17:0x007d, B:19:0x0083, B:21:0x008d, B:25:0x00a1, B:27:0x00af, B:29:0x00b5, B:30:0x00b8, B:39:0x00e2, B:42:0x00f4, B:44:0x0122, B:46:0x0129, B:48:0x012f, B:49:0x0132, B:51:0x0141, B:53:0x0147, B:55:0x0155, B:56:0x0189, B:58:0x018f, B:59:0x0192), top: B:68:0x005a }] */
    /* JADX WARN: Code duplicated, block: B:27:0x00af A[Catch: all -> 0x01a0, TryCatch #0 {all -> 0x01a0, blocks: (B:11:0x005a, B:50:0x0135, B:14:0x0066, B:16:0x0073, B:17:0x007d, B:19:0x0083, B:21:0x008d, B:25:0x00a1, B:27:0x00af, B:29:0x00b5, B:30:0x00b8, B:39:0x00e2, B:42:0x00f4, B:44:0x0122, B:46:0x0129, B:48:0x012f, B:49:0x0132, B:51:0x0141, B:53:0x0147, B:55:0x0155, B:56:0x0189, B:58:0x018f, B:59:0x0192), top: B:68:0x005a }] */
    /* JADX WARN: Code duplicated, block: B:29:0x00b5 A[Catch: all -> 0x01a0, TryCatch #0 {all -> 0x01a0, blocks: (B:11:0x005a, B:50:0x0135, B:14:0x0066, B:16:0x0073, B:17:0x007d, B:19:0x0083, B:21:0x008d, B:25:0x00a1, B:27:0x00af, B:29:0x00b5, B:30:0x00b8, B:39:0x00e2, B:42:0x00f4, B:44:0x0122, B:46:0x0129, B:48:0x012f, B:49:0x0132, B:51:0x0141, B:53:0x0147, B:55:0x0155, B:56:0x0189, B:58:0x018f, B:59:0x0192), top: B:68:0x005a }] */
    /* JADX WARN: Code duplicated, block: B:33:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:41:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:44:0x0122 A[Catch: all -> 0x01a0, TryCatch #0 {all -> 0x01a0, blocks: (B:11:0x005a, B:50:0x0135, B:14:0x0066, B:16:0x0073, B:17:0x007d, B:19:0x0083, B:21:0x008d, B:25:0x00a1, B:27:0x00af, B:29:0x00b5, B:30:0x00b8, B:39:0x00e2, B:42:0x00f4, B:44:0x0122, B:46:0x0129, B:48:0x012f, B:49:0x0132, B:51:0x0141, B:53:0x0147, B:55:0x0155, B:56:0x0189, B:58:0x018f, B:59:0x0192), top: B:68:0x005a }] */
    /* JADX WARN: Code duplicated, block: B:46:0x0129 A[Catch: all -> 0x01a0, TryCatch #0 {all -> 0x01a0, blocks: (B:11:0x005a, B:50:0x0135, B:14:0x0066, B:16:0x0073, B:17:0x007d, B:19:0x0083, B:21:0x008d, B:25:0x00a1, B:27:0x00af, B:29:0x00b5, B:30:0x00b8, B:39:0x00e2, B:42:0x00f4, B:44:0x0122, B:46:0x0129, B:48:0x012f, B:49:0x0132, B:51:0x0141, B:53:0x0147, B:55:0x0155, B:56:0x0189, B:58:0x018f, B:59:0x0192), top: B:68:0x005a }] */
    /* JADX WARN: Code duplicated, block: B:48:0x012f A[Catch: all -> 0x01a0, TryCatch #0 {all -> 0x01a0, blocks: (B:11:0x005a, B:50:0x0135, B:14:0x0066, B:16:0x0073, B:17:0x007d, B:19:0x0083, B:21:0x008d, B:25:0x00a1, B:27:0x00af, B:29:0x00b5, B:30:0x00b8, B:39:0x00e2, B:42:0x00f4, B:44:0x0122, B:46:0x0129, B:48:0x012f, B:49:0x0132, B:51:0x0141, B:53:0x0147, B:55:0x0155, B:56:0x0189, B:58:0x018f, B:59:0x0192), top: B:68:0x005a }] */
    /* JADX WARN: Code duplicated, block: B:80:0x0135 A[SYNTHETIC] */
    static /* synthetic */ void lambda$importUserDictionaryFast$28(String str, final Context context, Handler handler, final Runnable runnable) {
        String[] strArr;
        int i;
        Matcher matcher;
        Pattern pattern;
        String string;
        int i2;
        String strTrim;
        Handler handler2 = handler;
        try {
            int iIndexOf = str.indexOf("MLK_UDic_Begin");
            int iIndexOf2 = str.indexOf("MLK_UDic_End", iIndexOf);
            String[] strArrSplit = (iIndexOf2 > iIndexOf ? str.substring(iIndexOf + "MLK_UDic_Begin".length(), iIndexOf2) : str.substring(iIndexOf + "MLK_UDic_Begin".length())).split("\n", -1);
            Pattern patternCompile = Pattern.compile("^(.*)::(-?\\d+)::([^:\\r\\n]*)$");
            ArrayList<ContentProviderOperation> arrayList = new ArrayList<>(256);
            ContentResolver contentResolver = context.getContentResolver();
            Uri uri = UserDictionary.Words.CONTENT_URI;
            contentResolver.delete(uri, null, null);
            StringBuilder sb = new StringBuilder();
            int length = strArrSplit.length;
            int i3 = 0;
            final int i4 = 0;
            while (i3 < length) {
                try {
                    String strSubstring = strArrSplit[i3];
                    if (strSubstring == null) {
                        strArr = strArrSplit;
                        pattern = patternCompile;
                        i = length;
                    } else {
                        strArr = strArrSplit;
                        i = length;
                        if (strSubstring.endsWith("\r")) {
                            strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
                        }
                        if (sb.length() != 0) {
                            matcher = patternCompile.matcher(strSubstring);
                            pattern = patternCompile;
                            if (matcher.matches()) {
                                if (sb.length() > 0) {
                                    sb.append('\n');
                                }
                                sb.append(matcher.group(1));
                                string = sb.toString();
                                sb.setLength(0);
                                if (string.trim().isEmpty()) {
                                    try {
                                        i2 = Integer.parseInt(matcher.group(2));
                                    } catch (Throwable th) {
                                        i2 = 100;
                                    }
                                    strTrim = matcher.group(3).trim();
                                    if ("null".equalsIgnoreCase(strTrim)) {
                                        strTrim = "";
                                    }
                                    arrayList.add(ContentProviderOperation.newInsert(uri).withValue("word", string).withValue("frequency", Integer.valueOf(i2)).withValue("locale", strTrim).withValue("appid", 0).build());
                                    i4++;
                                    if (arrayList.size() >= 200) {
                                        contentResolver.applyBatch("user_dictionary", arrayList);
                                        arrayList.clear();
                                    }
                                }
                            } else {
                                if (sb.length() > 0) {
                                    sb.append('\n');
                                }
                                sb.append(strSubstring);
                            }
                        } else if (strSubstring.trim().isEmpty()) {
                            pattern = patternCompile;
                        } else if (strSubstring.trim().startsWith("MLK_UDic_")) {
                            pattern = patternCompile;
                        } else {
                            matcher = patternCompile.matcher(strSubstring);
                            pattern = patternCompile;
                            if (matcher.matches()) {
                                if (sb.length() > 0) {
                                    sb.append('\n');
                                }
                                sb.append(matcher.group(1));
                                string = sb.toString();
                                sb.setLength(0);
                                if (string.trim().isEmpty()) {
                                    i2 = Integer.parseInt(matcher.group(2));
                                    strTrim = matcher.group(3).trim();
                                    if ("null".equalsIgnoreCase(strTrim)) {
                                        strTrim = "";
                                    }
                                    arrayList.add(ContentProviderOperation.newInsert(uri).withValue("word", string).withValue("frequency", Integer.valueOf(i2)).withValue("locale", strTrim).withValue("appid", 0).build());
                                    i4++;
                                    if (arrayList.size() >= 200) {
                                        contentResolver.applyBatch("user_dictionary", arrayList);
                                        arrayList.clear();
                                    }
                                }
                            } else {
                                if (sb.length() > 0) {
                                    sb.append('\n');
                                }
                                sb.append(strSubstring);
                            }
                        }
                    }
                    i3++;
                    strArrSplit = strArr;
                    length = i;
                    patternCompile = pattern;
                } catch (Throwable th2) {
                    th = th2;
                    handler2 = handler;
                    logError("UD", "importUserDictionaryFast error", th);
                    handler2.post(new Runnable() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda9
                        @Override // java.lang.Runnable
                        public final void run() {
                            Toast.makeText(context, "Failed to save: " + th.getMessage(), 1).show();
                        }
                    });
                    return;
                }
            }
            if (sb.length() > 0 && !sb.toString().trim().isEmpty()) {
                arrayList.add(ContentProviderOperation.newInsert(uri).withValue("word", sb.toString()).withValue("frequency", 100).withValue("locale", Locale.getDefault().toString()).withValue("appid", 0).build());
                i4++;
            }
            if (!arrayList.isEmpty()) {
                contentResolver.applyBatch("user_dictionary", arrayList);
            }
            handler2 = handler;
            handler2.post(new Runnable() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    ModernKit.lambda$importUserDictionaryFast$26(context, i4, runnable);
                }
            });
        } catch (Throwable th3) {
            th = th3;
        }
    }

    static /* synthetic */ void lambda$installCrashHandler$0(Thread.UncaughtExceptionHandler uncaughtExceptionHandler, Thread thread, Throwable th) {
        String name;
        if (thread != null) {
            try {
                name = thread.getName();
            } catch (Throwable th2) {
            }
        } else {
            name = "unknown";
        }
        logError("CRASH", "Uncaught exception on thread " + name, th);
        if (uncaughtExceptionHandler != null) {
            uncaughtExceptionHandler.uncaughtException(thread, th);
        }
    }

    static /* synthetic */ void lambda$setupIEActivity$14(IE ie, View view) {
        String string;
        try {
            if (ie.et == null || ie.et.getText() == null) {
                string = ie.s != null ? ie.s : "";
            } else {
                string = ie.et.getText().toString();
            }
            ClipboardManager clipboardManager = (ClipboardManager) ie.getSystemService("clipboard");
            if (clipboardManager != null) {
                clipboardManager.setPrimaryClip(ClipData.newPlainText("greo_ie", string));
                Toast.makeText(ie, "Copied", 0).show();
            }
        } catch (Throwable th) {
            logError("IE", "Copy error", th);
        }
    }

    static /* synthetic */ void lambda$setupIEActivity$15(IE ie, View view) {
        CharSequence charSequenceCoerceToText;
        try {
            ClipboardManager clipboardManager = (ClipboardManager) ie.getSystemService("clipboard");
            if (clipboardManager == null || !clipboardManager.hasPrimaryClip() || clipboardManager.getPrimaryClip() == null || clipboardManager.getPrimaryClip().getItemCount() <= 0 || (charSequenceCoerceToText = clipboardManager.getPrimaryClip().getItemAt(0).coerceToText(ie)) == null) {
                return;
            }
            String string = charSequenceCoerceToText.toString();
            ie.s = string;
            if (ie.et != null) {
                ie.et.setText(string);
            }
            Toast.makeText(ie, "Pasted", 0).show();
        } catch (Throwable th) {
            logError("IE", "Paste error", th);
        }
    }

    static /* synthetic */ void lambda$setupIEActivity$16(IE ie) {
        GOKSettingsUI.sPendingUserDictReload = true;
        ie.finish();
    }

    static /* synthetic */ void lambda$setupIEActivity$17(final IE ie, boolean z, String str, boolean z2, View view) {
        String string;
        try {
            if (ie.et == null || ie.et.getText() == null) {
                string = ie.s != null ? ie.s : "";
            } else {
                string = ie.et.getText().toString();
            }
            if (z && string.trim().isEmpty()) {
                ie.s = str;
                if (ie.et != null) {
                    ie.et.setText(str);
                }
            } else {
                ie.s = string;
            }
            if (z2) {
                importUserDictionaryFast(ie, ie.s, new Runnable() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda13
                    @Override // java.lang.Runnable
                    public final void run() {
                        ModernKit.lambda$setupIEActivity$16(ie);
                    }
                });
                return;
            }
            ie.onSave();
            if (z) {
                ie.finish();
            }
        } catch (Throwable th) {
            logError("IE", "Apply/Save error", th);
            Toast.makeText(ie, "Failed to apply: " + th.getMessage(), 1).show();
        }
    }

    static /* synthetic */ void lambda$setupIEActivity$18(IE ie, String str, String str2, View view) {
        String string;
        File appStorageDir = getAppStorageDir(ie);
        if (appStorageDir == null) {
            Toast.makeText(ie, "Storage folder unavailable", 0).show();
            return;
        }
        if (ie.et == null || ie.et.getText() == null) {
            string = ie.s != null ? ie.s : "";
        } else {
            string = ie.et.getText().toString();
        }
        ie.s = string;
        File file = new File(appStorageDir, str);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file, false);
            fileOutputStream.write(string.getBytes("UTF-8"));
            fileOutputStream.close();
            logEvent("EXPORT", "Saved " + str2 + " to " + file.getAbsolutePath());
            Toast.makeText(ie, "Saved to " + appStorageDir.getName() + "/" + str, 1).show();
        } catch (Throwable th) {
            logError("EXPORT", "Failed saving " + str, th);
            Toast.makeText(ie, "Failed to save " + str + ": " + th.getMessage(), 1).show();
        }
    }

    static /* synthetic */ void lambda$setupIEActivity$19(IE ie) {
        GOKSettingsUI.sPendingUserDictReload = true;
        ie.finish();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v1, types: [int] */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v5 */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r11v8 */
    static /* synthetic */ void lambda$setupIEActivity$20(final IE ie, String str, boolean z, String str2, int i, boolean z2, String str3, boolean z3, View view) {
        StringBuilder sb;
        StringBuilder sbAppend;
        String str4;
        ?? r11;
        ?? r12;
        File appStorageDir = getAppStorageDir(ie);
        if (appStorageDir == null) {
            Toast.makeText(ie, "Storage folder unavailable", 0).show();
            return;
        }
        File file = new File(appStorageDir, str);
        if (!file.exists() || (!z && file.length() == 0)) {
            TextView textView = new TextView(ie);
            if (z) {
                sb = new StringBuilder();
                sbAppend = sb.append("File ").append(str);
                str4 = " does not exist at:\n";
            } else {
                sb = new StringBuilder();
                sbAppend = sb.append("File ").append(str);
                str4 = " does not exist or is empty at:\n";
            }
            textView.setText(sbAppend.append(str4).toString() + appStorageDir.getAbsolutePath() + "\n\nMake sure option (" + str2 + ") and filename (" + str + ") match, or tap Save first.");
            textView.setTextColor(i);
            textView.setTextSize(2, 14.0f);
            textView.setPadding(dp(ie, 20), dp(ie, 12), dp(ie, 20), dp(ie, 8));
            showUnifiedOptionDialog(ie, "File Not Found", textView, z2, "OK", null, null);
            return;
        }
        try {
            String str5 = "";
            if (file.length() > 0) {
                FileInputStream fileInputStream = new FileInputStream(file);
                r12 = 4194304;
                byte[] bArr = new byte[(int) Math.min(file.length(), 4194304L)];
                int i2 = fileInputStream.read(bArr);
                fileInputStream.close();
                if (i2 > 0) {
                    str5 = new String(bArr, 0, i2, "UTF-8");
                    r12 = "UTF-8";
                }
            }
            try {
                if (!isIEContentMatchingOption(str2, str5)) {
                    TextView textView2 = new TextView(ie);
                    textView2.setText("Isi file " + str + " does not match option " + str2 + ".");
                    textView2.setTextColor(i);
                    textView2.setTextSize(2, 14.0f);
                    textView2.setPadding(dp(ie, 20), dp(ie, 12), dp(ie, 20), dp(ie, 8));
                    showUnifiedOptionDialog(ie, "File Mismatch", textView2, z2, "OK", null, null);
                    return;
                }
                if (z && str5.trim().isEmpty()) {
                    str5 = str3;
                }
                ie.s = str5;
                if (ie.et != null) {
                    ie.et.setText(str5);
                }
                if (z3) {
                    logEvent("IMPORT", "Imported " + str2 + " from " + file.getAbsolutePath());
                    importUserDictionaryFast(ie, str5, new Runnable() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda2
                        @Override // java.lang.Runnable
                        public final void run() {
                            ModernKit.lambda$setupIEActivity$19(ie);
                        }
                    });
                    return;
                } else {
                    ie.onSave();
                    logEvent("IMPORT", "Imported " + str2 + " from " + file.getAbsolutePath());
                    Toast.makeText(ie, "Successfully imported " + str2 + " from " + str, 1).show();
                    return;
                }
            } catch (Throwable th) {
                th = th;
                r11 = r12;
            }
        } catch (Throwable th2) {
            th = th2;
            r11 = 1;
        }
        logError("IMPORT", "Failed importing " + str, th);
        Toast.makeText(ie, "Failed to import " + str + ": " + th.getMessage(), (int) r11).show();
    }

    static /* synthetic */ void lambda$setupIEActivity$21(IE ie, String str, String str2, String str3, View view) {
        try {
            ie.s = str;
            if (ie.et != null) {
                ie.et.setText(str);
            }
            ie.onSave();
            File appStorageDir = getAppStorageDir(ie);
            if (appStorageDir != null) {
                FileOutputStream fileOutputStream = new FileOutputStream(new File(appStorageDir, str2), false);
                fileOutputStream.write(str.getBytes("UTF-8"));
                fileOutputStream.close();
            }
            logEvent("RESET", "Cleared " + str3 + " entries (kept header/footer)");
            Toast.makeText(ie, "Isi " + str3 + " cleared successfully", 0).show();
        } catch (Throwable th) {
            logError("RESET", "Failed resetting " + str3, th);
            Toast.makeText(ie, "Failed to reset " + str3 + ": " + th.getMessage(), 1).show();
        }
    }

    static /* synthetic */ void lambda$showModernClipboardPopup$22(LinearLayout linearLayout, Dialog dialog, DialogInterface.OnClickListener onClickListener, View view) {
        int iIndexOfChild = linearLayout.indexOfChild(view);
        try {
            dialog.dismiss();
        } catch (Throwable th) {
        }
        if (onClickListener == null || iIndexOfChild < 0) {
            return;
        }
        onClickListener.onClick(dialog, iIndexOfChild);
    }

    static /* synthetic */ void lambda$showModernClipboardPopup$23(LinearLayout linearLayout, Dialog dialog, ScrollView scrollView, Context context, View view) {
        if (deleteLastClipboardItem()) {
            if (linearLayout.getChildCount() > 0) {
                linearLayout.removeViewAt(0);
            }
            if (linearLayout.getChildCount() == 0) {
                try {
                    dialog.dismiss();
                } catch (Throwable th) {
                }
            } else if (linearLayout.getChildCount() <= 5) {
                ViewGroup.LayoutParams layoutParams = scrollView.getLayoutParams();
                layoutParams.height = -2;
                scrollView.setLayoutParams(layoutParams);
            }
            showChangeToast(context, t(context, "Last clipboard item deleted", "Last clipboard item deleted"));
        }
    }

    static /* synthetic */ void lambda$showUnifiedChoiceDialog$6(Dialog[] dialogArr, IntConsumer intConsumer, int i, View view) {
        if (dialogArr[0] != null && dialogArr[0].isShowing()) {
            dialogArr[0].dismiss();
        }
        if (intConsumer != null) {
            intConsumer.accept(i);
        }
    }

    static /* synthetic */ void lambda$showUnifiedOptionDialog$8(Runnable runnable, Dialog dialog, View view) {
        if (runnable != null) {
            runnable.run();
        }
        dialog.dismiss();
    }

    public static void liveRefresh() {
        if (M.k != null && M.k.d1 != null) {
            try {
                M.k.d1.rs1();
            } catch (Throwable th) {
            }
        }
        if (M.v != null) {
            try {
                M.v.ss();
                M.v.iv();
            } catch (Throwable th2) {
            }
        }
    }

    public static void logError(String str, String str2, Throwable th) {
        if (th != null) {
            str2 = str2 + "\n" + Log.getStackTraceString(th);
        }
        writeLogLine("ERROR", str, str2);
    }

    public static void logEvent(String str, String str2) {
        writeLogLine("INFO", str, str2);
    }

    public static EditText makeEditText(Context context, String str, int i, boolean z, int i2, int i3) {
        EditText editText = new EditText(context);
        editText.setHint(str);
        editText.setInputType(i);
        editText.setTextColor(i2);
        editText.setHintTextColor(i3);
        editText.setTextSize(2, 14.0f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(getAppInputBg(context, z));
        gradientDrawable.setStroke(dp(context, 1), getAppDivider(context, z));
        gradientDrawable.setCornerRadius(dp(context, 12));
        editText.setBackground(gradientDrawable);
        int iDp = dp(context, 12);
        editText.setPadding(iDp, dp(context, 10), iDp, dp(context, 10));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, 0, 0, dp(context, 8));
        editText.setLayoutParams(layoutParams);
        return editText;
    }

    private static Button makePillButton(Context context, String str, int i, int i2) {
        Button button = new Button(context);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextColor(i2);
        button.setTypeface(Typeface.DEFAULT_BOLD);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(context, 14));
        button.setBackground(gradientDrawable);
        button.setStateListAnimator(null);
        return button;
    }

    public static ClipData onClipboardPicked(CM cm, ClipboardManager clipboardManager, int i) {
        if (cm == null || cm.l == null || i < 0 || i >= cm.l.size()) {
            return null;
        }
        ClipData clipData = cm.l.get(i);
        if (clipboardManager != null && clipData != null) {
            try {
                GOKSettingsUI.markClipboardPicked(clipData);
                if (clipData.getItemCount() > 0 && clipData.getItemAt(0).getText() != null) {
                    sIgnoreNextClipText = clipData.getItemAt(0).getText().toString();
                    sIgnoreNextClipUntil = SystemClock.uptimeMillis() + 3000;
                }
                clipboardManager.setPrimaryClip(clipData);
            } catch (Throwable th) {
                logError("CLIPBOARD", "onClipboardPicked setPrimaryClip error", th);
            }
        }
        Context context = M.i != null ? M.i : sAppContext;
        boolean z = context != null ? PreferenceManager.getDefaultSharedPreferences(context).getBoolean(PREF_CLIPBOARD_KEEP, true) : true;
        if (!z) {
            cm.l.remove(i);
            persistClipboardList(cm);
        }
        logEvent("CLIPBOARD", "onClipboardPicked idx=" + i + " keep=" + z);
        return clipData;
    }

    public static void onClipboardUpdated(CM cm, ClipboardManager clipboardManager) {
        CharSequence text;
        CharSequence text2;
        if (cm == null || clipboardManager == null) {
            return;
        }
        if (cm.l == null) {
            cm.l = new LinkedList<>();
        }
        Context context = M.i != null ? M.i : sAppContext;
        SharedPreferences defaultSharedPreferences = context != null ? PreferenceManager.getDefaultSharedPreferences(context) : null;
        boolean z = defaultSharedPreferences == null || defaultSharedPreferences.getBoolean(PREF_CLIPBOARD_UNLIMITED, true);
        int iMax = Math.max(1, defaultSharedPreferences != null ? defaultSharedPreferences.getInt(PREF_CLIPBOARD_LIMIT, 100) : cm.sz);
        long jUptimeMillis = SystemClock.uptimeMillis();
        try {
            ClipData primaryClip = clipboardManager.getPrimaryClip();
            if (primaryClip != null && primaryClip.getItemCount() != 0 && (text = primaryClip.getItemAt(0).getText()) != null && text.length() != 0) {
                String string = text.toString();
                if (GOKSettingsUI.shouldSkipClipboardUpdate(string)) {
                    return;
                }
                if (jUptimeMillis > sIgnoreNextClipUntil || sIgnoreNextClipText == null || !sIgnoreNextClipText.equals(string)) {
                    if (jUptimeMillis <= cm.pt + 800 && cm.l.size() > 0) {
                        cm.l.set(0, primaryClip);
                    } else {
                        if (!cm.l.isEmpty() && cm.l.getFirst() != null && cm.l.getFirst().getItemCount() > 0 && (text2 = cm.l.getFirst().getItemAt(0).getText()) != null && string.equals(text2.toString())) {
                            cm.pt = jUptimeMillis;
                            return;
                        }
                        cm.l.addFirst(primaryClip);
                    }
                    if (z) {
                        cm.sz = Math.max(16, cm.l.size());
                    } else {
                        while (cm.l.size() > iMax) {
                            cm.l.removeLast();
                        }
                        cm.sz = iMax;
                    }
                    cm.pt = jUptimeMillis;
                    persistClipboardList(cm);
                    if (defaultSharedPreferences != null && defaultSharedPreferences.getBoolean(PREF_SAVE_CLIP_TO_UD, false)) {
                        saveTextToUserDictionary(context, string);
                    }
                    logEvent("CLIPBOARD", "onClipboardUpdated total=" + cm.l.size());
                }
            }
        } catch (Throwable th) {
            logError("CLIPBOARD", "onClipboardUpdated error", th);
        }
    }

    public static void onImeInitialized(Context context) {
        initContext(context);
        logEvent("IME", "onImeInitialized");
        ensureFirstTimeDefaults(context);
        boolean z = false;
        int i = PreferenceManager.getDefaultSharedPreferences(context).getInt(PREF_LAYOUT, 0);
        if (i != 1) {
            z = true;
            if (i != 2) {
                return;
            }
        }
        if (i == 1) {
            z = true;
        }
        applyGboardLayoutInternal(z);
    }

    public static void onLayoutLoaded() {
        if (sApplyingCustomLayout) {
            return;
        }
        Context context = M.i != null ? M.i : sAppContext;
        if (context == null || M.l == null) {
            return;
        }
        try {
            boolean z = false;
            int i = PreferenceManager.getDefaultSharedPreferences(context).getInt(PREF_LAYOUT, 0);
            if (i != 1) {
                z = true;
                if (i != 2) {
                    return;
                }
            }
            if (i == 1) {
                z = true;
            }
            applyGboardLayoutInternal(z);
        } catch (Throwable th) {
            logError("LAYOUT", "onLayoutLoaded error", th);
        }
    }

    public static void onNativeLayoutSelected() {
        Context context = M.i != null ? M.i : sAppContext;
        if (context == null) {
            return;
        }
        try {
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
            if (defaultSharedPreferences.getInt(PREF_LAYOUT, 0) != 0) {
                defaultSharedPreferences.edit().putInt(PREF_LAYOUT, 0).commit();
            }
        } catch (Throwable th) {
            logError("LAYOUT", "onNativeLayoutSelected error", th);
        }
    }

    public static void persistClipboardList(CM cm) {
        CharSequence text;
        Context context = M.i != null ? M.i : sAppContext;
        if (context == null || cm == null || cm.l == null) {
            return;
        }
        try {
            JSONArray jSONArray = new JSONArray();
            ArrayList arrayList = new ArrayList();
            for (ClipData clipData : cm.l) {
                if (clipData != null && clipData.getItemCount() > 0 && (text = clipData.getItemAt(0).getText()) != null && text.length() > 0) {
                    String string = text.toString();
                    jSONArray.put(string);
                    arrayList.add(string);
                }
            }
            getClipboardPrefs(context).edit().putString(PREF_CLIPBOARD_DATA, jSONArray.toString()).commit();
            writeClipboardTxtPreserving(context, arrayList);
        } catch (Throwable th) {
            logError("CLIPBOARD", "persistClipboardList error", th);
        }
    }

    public static void playKeySound(AudioManager audioManager, boolean z, int i, float f) {
        if (z || audioManager == null) {
            return;
        }
        float fMax = -1.0f;
        if (f > 0.0f || f == -1.0f) {
            if (i == 5) {
                i = 0;
            }
            if (f != 100.0f && f >= 0.0f) {
                try {
                    fMax = Math.max(0.15f, Math.min(1.0f, f));
                } catch (Throwable th) {
                    return;
                }
            }
            audioManager.playSoundEffect(i, fMax);
        }
    }

    public static String prefSuffix() {
        return V.m != null ? V.m : "";
    }

    public static List<String> readClipboardTxt(Context context) {
        ArrayList arrayList = new ArrayList();
        File appStorageDir = getAppStorageDir(context);
        if (appStorageDir == null) {
            return arrayList;
        }
        File file = new File(appStorageDir, "clipboard.txt");
        if (!file.exists() || file.length() == 0) {
            return arrayList;
        }
        synchronized (LOG_LOCK) {
            try {
                FileInputStream fileInputStream = new FileInputStream(file);
                byte[] bArr = new byte[(int) Math.min(file.length(), 2097152L)];
                int i = fileInputStream.read(bArr);
                fileInputStream.close();
                if (i > 0) {
                    String str = new String(bArr, 0, i, "UTF-8");
                    if (!str.isEmpty()) {
                        for (String str2 : ClipboardFilePage.splitClips(str)) {
                            if (str2 != null && !str2.isEmpty()) {
                                arrayList.add(str2);
                            }
                        }
                    }
                }
            } catch (Throwable th) {
                logError("CLIPBOARD", "Failed to read clipboard.txt", th);
            }
        }
        return arrayList;
    }

    public static int readIntPref(SharedPreferences sharedPreferences, String str, int i) {
        try {
            return sharedPreferences.getInt(str, i);
        } catch (ClassCastException e) {
            try {
                return Integer.parseInt(sharedPreferences.getString(str, String.valueOf(i)));
            } catch (Throwable th) {
                return i;
            }
        }
    }

    private static String readLogsText(Context context) {
        File appStorageDir = getAppStorageDir(context);
        if (appStorageDir == null) {
            return "(Folder unavailable)";
        }
        File file = new File(appStorageDir, "logs.txt");
        if (!file.exists() || file.length() == 0) {
            return "(No logs recorded yet)";
        }
        try {
            return new String(readTailBytes(file, 32768), "UTF-8");
        } catch (Throwable th) {
            return "(Failed to read logs.txt: " + th.getMessage() + ")";
        }
    }

    private static byte[] readTailBytes(File file, int i) {
        try {
            long length = file.length();
            long j = i;
            long jMax = Math.max(0L, length - j);
            FileInputStream fileInputStream = new FileInputStream(file);
            if (jMax > 0) {
                fileInputStream.skip(jMax);
            }
            int iMin = (int) Math.min(length, j);
            byte[] bArr = new byte[iMin];
            int i2 = fileInputStream.read(bArr);
            fileInputStream.close();
            if (i2 <= 0 || i2 >= iMin) {
                return i2 > 0 ? bArr : new byte[0];
            }
            byte[] bArr2 = new byte[i2];
            System.arraycopy(bArr, 0, bArr2, 0, i2);
            return bArr2;
        } catch (Throwable th) {
            return new byte[0];
        }
    }

    public static void refreshHomeIfThemeChanged(Activity activity) {
        if (activity == null) {
            return;
        }
        boolean zIsAppDarkMode = isAppDarkMode(activity);
        if (sLastHomeDarkMode == null || sLastHomeDarkMode.booleanValue() != zIsAppDarkMode) {
            setupModernHome(activity);
        }
    }

    public static void resetAllToDefaults(Context context) {
        boolean zImportVerbatimSettingsFile;
        initContext(context);
        getClipboardPrefs(context);
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        defaultSharedPreferences.edit().clear().commit();
        File savedSettingsTxtFile = getSavedSettingsTxtFile(context);
        if (savedSettingsTxtFile != null) {
            zImportVerbatimSettingsFile = importVerbatimSettingsFile(savedSettingsTxtFile, defaultSharedPreferences);
            logEvent("CONFIG", "resetAllToDefaults from settings.txt=" + zImportVerbatimSettingsFile);
        } else {
            zImportVerbatimSettingsFile = false;
        }
        if (!zImportVerbatimSettingsFile) {
            importVerbatimSettingsAsset(context, defaultSharedPreferences);
            logEvent("CONFIG", "resetAllToDefaults from built-in DefaultSettings");
        }
        SharedPreferences.Editor editorEdit = defaultSharedPreferences.edit();
        editorEdit.putBoolean(PREF_INIT, true);
        if (!defaultSharedPreferences.contains(PREF_LAYOUT)) {
            editorEdit.putInt(PREF_LAYOUT, 0);
        }
        if (!defaultSharedPreferences.contains(PREF_KEY_SHAPE)) {
            editorEdit.putInt(PREF_KEY_SHAPE, 0);
        }
        if (!defaultSharedPreferences.contains(PREF_KEEP_OPEN_AUTOFILL)) {
            editorEdit.putBoolean(PREF_KEEP_OPEN_AUTOFILL, false);
        }
        if (!defaultSharedPreferences.contains(PREF_HIDE_CHANGE_POPUP)) {
            editorEdit.putBoolean(PREF_HIDE_CHANGE_POPUP, false);
        }
        if (!defaultSharedPreferences.contains(PREF_CLIPBOARD_UNLIMITED)) {
            editorEdit.putBoolean(PREF_CLIPBOARD_UNLIMITED, true);
        }
        if (!defaultSharedPreferences.contains(PREF_CLIPBOARD_LIMIT)) {
            editorEdit.putInt(PREF_CLIPBOARD_LIMIT, 100);
        }
        if (!defaultSharedPreferences.contains(PREF_CLIPBOARD_KEEP)) {
            editorEdit.putBoolean(PREF_CLIPBOARD_KEEP, true);
        }
        editorEdit.commit();
        if (S.s != null) {
            try {
                S.s.l();
            } catch (Throwable th) {
                logError("CONFIG", "S.s.l error", th);
            }
        }
        String strPrefSuffix = prefSuffix();
        if (M.v != null) {
            try {
                M.v.ls();
            } catch (Throwable th2) {
            }
            V.fb = defaultSharedPreferences.getBoolean("V.FB", false);
            V.fd = defaultSharedPreferences.getBoolean("V.fd", true);
            V.ds = defaultSharedPreferences.getBoolean("V.ds", false);
            if (V.p != null) {
                try {
                    V.p.setFakeBoldText(V.fb);
                } catch (Throwable th3) {
                }
            }
            M.v.bh = defaultSharedPreferences.getInt("V.bh" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 24 : 31);
            M.v.bm = defaultSharedPreferences.getInt("V.bm" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 15 : 19);
            M.v.tm = defaultSharedPreferences.getInt("V.tm" + strPrefSuffix, 15);
            M.v.brh = defaultSharedPreferences.getInt("V.brh" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 36 : 39);
            M.v.wp = defaultSharedPreferences.getBoolean("V.WP" + strPrefSuffix, false);
            if (M.v.mPv != null) {
                try {
                    M.v.mPv.swp();
                } catch (Throwable th4) {
                }
            }
            M.v.mX = defaultSharedPreferences.getInt("V.X" + strPrefSuffix, 0);
            M.v.mY = defaultSharedPreferences.getInt("V.Y" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 370 : 1675);
            M.v.mW = defaultSharedPreferences.getInt("V.W" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 1099 : 1080);
            M.v.mH = defaultSharedPreferences.getInt("V.H" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 509 : 752);
        }
        if (M.k != null) {
            M.k.rx = defaultSharedPreferences.getFloat("K.rx" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 2.4f : 4.5f);
            M.k.gw = defaultSharedPreferences.getInt("K.gw" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 7 : 10);
            M.k.gh = defaultSharedPreferences.getInt("K.gh" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 18 : 17);
            M.k.pd = defaultSharedPreferences.getInt("K.pd" + strPrefSuffix, 0);
            M.k.th1 = defaultSharedPreferences.getInt("K.th" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 34 : 32);
            M.k.fs = defaultSharedPreferences.getInt("K.fs" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 98 : 94);
            M.k.fs2 = defaultSharedPreferences.getInt("K.fs2" + strPrefSuffix, ".L".equals(strPrefSuffix) ? 58 : 63);
            M.k.sal1 = defaultSharedPreferences.getBoolean("K.sal", true);
            M.k.auc = defaultSharedPreferences.getBoolean("K.au", false);
            M.k.sh = defaultSharedPreferences.getBoolean("K.ss1", true);
            if (M.k.ra != null) {
                for (int i = 0; i < M.k.ra.length; i++) {
                    M.k.ra[i] = 0;
                }
            }
        }
        if (zImportVerbatimSettingsFile && defaultSharedPreferences.contains("V.co0")) {
            int length = GREO_THEME_COLORS.length;
            int[] iArr = new int[length];
            for (int i2 = 0; i2 < length; i2++) {
                iArr[i2] = defaultSharedPreferences.getInt("V.co" + i2, GREO_THEME_COLORS[i2]);
            }
            if (M.v != null) {
                M.v.dt = defaultSharedPreferences.getBoolean("V.dt", true);
                if (M.v.co == null || M.v.co.length < length) {
                    M.v.co = iArr;
                } else {
                    System.arraycopy(iArr, 0, M.v.co, 0, length);
                }
            }
            updateAutofillBarColors(context);
        } else {
            applyTheme(context, 5);
        }
        if (M.v != null) {
            try {
                M.v.us();
            } catch (Throwable th5) {
            }
            try {
                M.v.snap();
            } catch (Throwable th6) {
            }
            try {
                M.v.update();
            } catch (Throwable th7) {
            }
            try {
                M.v.ss();
            } catch (Throwable th8) {
            }
            try {
                M.v.iv();
            } catch (Throwable th9) {
            }
        }
        if (M.l != null) {
            int i3 = defaultSharedPreferences.getInt(PREF_LAYOUT, 0);
            if (i3 == 1 || i3 == 2) {
                applyGboardLayoutInternal(i3 == 1);
            } else {
                try {
                    M.l.ul();
                } catch (Throwable th10) {
                }
            }
        }
        liveRefresh();
    }

    private static String[] resolveIEOptionAndFile(IE ie) {
        String str;
        String str2;
        if (!(ie instanceof IESet)) {
            if (ie instanceof IEUD) {
                return new String[]{"User Dictionary", "user_dictionary.txt"};
            }
            if (ie instanceof IEAT) {
                return new String[]{"Autotext", "autotext.txt"};
            }
            return ie instanceof IENW ? new String[]{"Next Word", "next_word.txt"} : new String[]{"Export", "export.txt"};
        }
        boolean z = false;
        if (ie.getIntent() != null && ie.getIntent().getBooleanExtra("thm", false)) {
            z = true;
        }
        if (z) {
            str = "Theme";
            str2 = "theme.txt";
        } else {
            str = "Settings";
            str2 = "settings.txt";
        }
        return new String[]{str, str2};
    }

    public static int[] resolveMaterialYouColors(Context context, boolean z) {
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                if (z) {
                    int color = context.getColor(R.color.system_neutral1_900);
                    int color2 = context.getColor(R.color.system_neutral2_800);
                    int color3 = context.getColor(R.color.system_neutral1_50);
                    int color4 = context.getColor(R.color.system_neutral2_700);
                    int color5 = context.getColor(R.color.system_accent1_100);
                    int color6 = context.getColor(R.color.system_accent1_200);
                    int iBrightenRgb20 = brightenRgb20(context.getColor(R.color.system_neutral2_300));
                    return new int[]{color, color2, color3, color4, color5, color6, 1157627904, 0, 889192448, 0, color4, color3, color, color3, iBrightenRgb20, iBrightenRgb20, color2, iBrightenRgb20, color6};
                }
                int color7 = context.getColor(R.color.system_neutral2_50);
                int color8 = context.getColor(R.color.system_neutral1_0);
                int color9 = context.getColor(R.color.system_neutral1_900);
                int color10 = context.getColor(R.color.system_accent1_100);
                int color11 = context.getColor(R.color.system_accent1_900);
                int color12 = context.getColor(R.color.system_accent1_600);
                int color13 = context.getColor(R.color.system_neutral2_600);
                return new int[]{color7, color8, color9, color10, color11, color12, 603979776, 0, 536870912, 0, color8, color9, color7, color9, color13, color13, color8, color13, color12};
            } catch (Throwable th) {
            }
        }
        int[][] iArr = GBOARD_THEMES;
        return z ? iArr[1] : iArr[0];
    }

    public static void restoreItemTextSizeForC(C c, int i, float f) {
        if (i == 0 && c != null && c.emj && c.moved && M.k != null) {
            M.k.sts(f);
        }
    }

    public static boolean saveTextToUserDictionary(Context context, String str) {
        if (context == null || str == null) {
            return false;
        }
        String strTrim = str.trim();
        if (strTrim.isEmpty()) {
            return false;
        }
        try {
            ContentResolver contentResolver = context.getContentResolver();
            Uri uri = UserDictionary.Words.CONTENT_URI;
            try {
                contentResolver.delete(uri, "word=?", new String[]{strTrim});
            } catch (Throwable th) {
            }
            ContentValues contentValues = new ContentValues(4);
            contentValues.put("word", strTrim);
            contentValues.put("frequency", (Integer) 250);
            contentValues.put("locale", Locale.getDefault().toString());
            contentValues.put("appid", (Integer) 0);
            return contentResolver.insert(uri, contentValues) != null;
        } catch (Throwable th2) {
            logError("UD", "saveTextToUserDictionary error", th2);
            return false;
        }
    }

    public static void scheduleClearAutofillBar() {
        sMainHandler.removeCallbacks(sClearAutofillRunnable);
        sMainHandler.postDelayed(sClearAutofillRunnable, 350L);
    }

    public static void setupIEActivity(final IE ie) {
        final String str;
        String str2;
        String str3;
        String str4;
        final String str5;
        String str6;
        if (ie == null) {
            return;
        }
        initContext(ie);
        String[] strArrResolveIEOptionAndFile = resolveIEOptionAndFile(ie);
        String str7 = strArrResolveIEOptionAndFile[0];
        String str8 = strArrResolveIEOptionAndFile[1];
        final boolean z = "Autotext".equals(str7) || "Next Word".equals(str7);
        if ("Autotext".equals(str7)) {
            str = "MLK_AText_Begin\nMLK_AText_End\n";
        } else {
            str = "Next Word".equals(str7) ? "MLK_Bigram_Begin\nMLK_Bigram_End\n" : "";
        }
        if (z && (ie.s == null || ie.s.trim().isEmpty())) {
            ie.s = str;
        }
        final boolean zIsAppDarkMode = isAppDarkMode(ie);
        applyWindowSystemBars(ie, zIsAppDarkMode);
        int appBgPage = getAppBgPage(ie, zIsAppDarkMode);
        int appBgCard = getAppBgCard(ie, zIsAppDarkMode);
        final int appTxtPrimary = getAppTxtPrimary(ie, zIsAppDarkMode);
        try {
            View decorView = ie.getWindow().getDecorView();
            if (decorView != null) {
                decorView.setBackgroundColor(appBgPage);
            }
            int identifier = ie.getResources().getIdentifier("scroll", "id", ie.getPackageName());
            View viewFindViewById = identifier != 0 ? ie.findViewById(identifier) : null;
            if (viewFindViewById != null) {
                viewFindViewById.setBackgroundColor(appBgPage);
            }
            int identifier2 = ie.getResources().getIdentifier("ebox", "id", ie.getPackageName());
            View viewFindViewById2 = identifier2 != 0 ? ie.findViewById(identifier2) : null;
            if ((viewFindViewById2 instanceof TextView) && !(viewFindViewById2 instanceof EditText) && (viewFindViewById2.getParent() instanceof ViewGroup)) {
                ViewGroup viewGroup = (ViewGroup) viewFindViewById2.getParent();
                int iIndexOfChild = viewGroup.indexOfChild(viewFindViewById2);
                ViewGroup.LayoutParams layoutParams = viewFindViewById2.getLayoutParams();
                EditText editText = new EditText(ie);
                editText.setId(viewFindViewById2.getId());
                CharSequence text = ((TextView) viewFindViewById2).getText();
                if ((text == null || text.toString().trim().isEmpty()) && ie.s != null) {
                    text = ie.s;
                }
                if (z && (text == null || text.toString().trim().isEmpty())) {
                    text = str;
                }
                editText.setText(text != null ? text : "");
                editText.setInputType(131073);
                editText.setSingleLine(false);
                editText.setHorizontallyScrolling(false);
                editText.setGravity(8388659);
                editText.setTextSize(2, 13.0f);
                str2 = "ebox";
                try {
                    str4 = str8;
                    try {
                        str3 = str7;
                        try {
                            editText.setPadding(dp(ie, 12), dp(ie, 12), dp(ie, 12), dp(ie, 12));
                            editText.setFocusable(true);
                            editText.setFocusableInTouchMode(true);
                            editText.setEnabled(true);
                            editText.setCursorVisible(true);
                            viewGroup.removeViewAt(iIndexOfChild);
                            viewGroup.addView(editText, iIndexOfChild, layoutParams);
                            ie.et = editText;
                            viewFindViewById2 = editText;
                        } catch (Throwable th) {
                        }
                    } catch (Throwable th2) {
                        str3 = str7;
                    }
                } catch (Throwable th3) {
                    str3 = str7;
                    str4 = str8;
                }
            } else {
                str2 = "ebox";
                str3 = str7;
                str4 = str8;
            }
            if (viewFindViewById2 instanceof TextView) {
                if (z && (((TextView) viewFindViewById2).getText() == null || ((TextView) viewFindViewById2).getText().toString().trim().isEmpty())) {
                    ((TextView) viewFindViewById2).setText(str);
                }
                ((TextView) viewFindViewById2).setTextColor(appTxtPrimary);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(appBgCard);
                gradientDrawable.setCornerRadius(dp(ie, 14));
                viewFindViewById2.setBackground(gradientDrawable);
            }
        } catch (Throwable th4) {
            str2 = "ebox";
        }
        int appPillBg = getAppPillBg(ie, zIsAppDarkMode);
        int appPillFg = getAppPillFg(ie, zIsAppDarkMode);
        String[] strArr = {"share", "copy", "paste", "save"};
        int i = 0;
        while (i < 4) {
            String[] strArr2 = strArr;
            int identifier3 = ie.getResources().getIdentifier(strArr[i], "id", ie.getPackageName());
            View viewFindViewById3 = identifier3 != 0 ? ie.findViewById(identifier3) : null;
            if (viewFindViewById3 instanceof Button) {
                Button button = (Button) viewFindViewById3;
                button.setAllCaps(false);
                button.setTextColor(appPillFg);
                button.setTypeface(Typeface.DEFAULT_BOLD);
                GradientDrawable gradientDrawable2 = new GradientDrawable();
                gradientDrawable2.setColor(appPillBg);
                gradientDrawable2.setCornerRadius(dp(ie, 20));
                button.setBackground(gradientDrawable2);
                button.setStateListAnimator(null);
                if (button.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
                    ((ViewGroup.MarginLayoutParams) button.getLayoutParams()).setMargins(dp(ie, 3), 0, dp(ie, 3), 0);
                }
            }
            i++;
            strArr = strArr2;
            appPillFg = appPillFg;
        }
        int identifier4 = ie.getResources().getIdentifier("copy", "id", ie.getPackageName());
        View viewFindViewById4 = identifier4 != 0 ? ie.findViewById(identifier4) : null;
        if (viewFindViewById4 instanceof Button) {
            viewFindViewById4.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda16
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModernKit.lambda$setupIEActivity$14(ie, view);
                }
            });
        }
        int identifier5 = ie.getResources().getIdentifier("paste", "id", ie.getPackageName());
        View viewFindViewById5 = identifier5 != 0 ? ie.findViewById(identifier5) : null;
        if (viewFindViewById5 instanceof Button) {
            viewFindViewById5.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda17
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModernKit.lambda$setupIEActivity$15(ie, view);
                }
            });
        }
        final String str9 = str3;
        final boolean zEquals = "User Dictionary".equals(str9);
        int identifier6 = ie.getResources().getIdentifier("save", "id", ie.getPackageName());
        View viewFindViewById6 = identifier6 != 0 ? ie.findViewById(identifier6) : null;
        if (viewFindViewById6 instanceof Button) {
            if (zEquals) {
                ((Button) viewFindViewById6).setText("Oke");
            }
            viewFindViewById6.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda18
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModernKit.lambda$setupIEActivity$17(ie, z, str, zEquals, view);
                }
            });
        }
        int identifier7 = ie.getResources().getIdentifier("share", "id", ie.getPackageName());
        View viewFindViewById7 = identifier7 != 0 ? ie.findViewById(identifier7) : null;
        if (viewFindViewById7 instanceof Button) {
            ((Button) viewFindViewById7).setText("Save");
            str5 = str4;
            viewFindViewById7.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda19
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModernKit.lambda$setupIEActivity$18(ie, str5, str9, view);
                }
            });
        } else {
            str5 = str4;
        }
        int identifier8 = ie.getResources().getIdentifier(str2, "id", ie.getPackageName());
        View viewFindViewById8 = identifier8 != 0 ? ie.findViewById(identifier8) : null;
        if (viewFindViewById8 == null || !(viewFindViewById8.getParent() instanceof LinearLayout)) {
            return;
        }
        LinearLayout linearLayout = (LinearLayout) viewFindViewById8.getParent();
        TextView textView = new TextView(ie);
        File appStorageDir = getAppStorageDir(ie);
        if (appStorageDir != null) {
            str6 = appStorageDir.getAbsolutePath() + "/" + str5;
        } else {
            str6 = str5;
        }
        textView.setText("File " + str9 + ": " + str6);
        textView.setTextSize(2, 11.0f);
        textView.setTextColor(-6643546);
        textView.setPadding(0, dp(ie, 12), 0, dp(ie, 6));
        linearLayout.addView(textView);
        Button buttonMakePillButton = makePillButton(ie, "Import from .txt File (" + str5 + ")", getAppAccent(ie, zIsAppDarkMode), getAppAccentText(ie, zIsAppDarkMode));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, dp(ie, 44));
        layoutParams2.setMargins(0, dp(ie, 4), 0, dp(ie, 8));
        buttonMakePillButton.setLayoutParams(layoutParams2);
        final String str10 = str5;
        final String str11 = str5;
        final boolean z2 = z;
        final String str12 = str;
        buttonMakePillButton.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModernKit.lambda$setupIEActivity$20(ie, str10, z2, str9, appTxtPrimary, zIsAppDarkMode, str12, zEquals, view);
            }
        });
        linearLayout.addView(buttonMakePillButton);
        if (z) {
            Button buttonMakePillButton2 = makePillButton(ie, "Reset " + str9 + " (Kosongkan Isi)", zIsAppDarkMode ? -10736855 : -9514, zIsAppDarkMode ? -9514 : -12517374);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, dp(ie, 44));
            layoutParams3.setMargins(0, 0, 0, dp(ie, 8));
            buttonMakePillButton2.setLayoutParams(layoutParams3);
            buttonMakePillButton2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda21
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModernKit.lambda$setupIEActivity$21(ie, str, str11, str9, view);
                }
            });
            linearLayout.addView(buttonMakePillButton2);
        }
    }

    public static void setupModernColorPicker(Activity activity) {
        GOKSettingsUI.setupModernColorPicker(activity);
    }

    public static void setupModernHome(Activity activity) {
        if (activity == null) {
            return;
        }
        sLastHomeDarkMode = Boolean.valueOf(isAppDarkMode(activity));
        GOKSettingsUI.setupHome(activity);
    }

    public static void showChangeToast(Context context, String str) {
        if (context == null) {
            return;
        }
        try {
            if (PreferenceManager.getDefaultSharedPreferences(context).getBoolean(PREF_HIDE_CHANGE_POPUP, false)) {
                return;
            }
            Toast.makeText(context, str, 0).show();
        } catch (Throwable th) {
        }
    }

    public static void showModernClipboardPopup(CharSequence charSequence, CharSequence[] charSequenceArr, final DialogInterface.OnClickListener onClickListener) {
        int i;
        int i2;
        final I i3 = M.i;
        if (i3 == null || charSequenceArr == null || charSequenceArr.length == 0) {
            return;
        }
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(i3);
        int i4 = (((M.v == null || M.v.co == null || M.v.co.length <= 0 || M.v.co[0] == 0) ? defaultSharedPreferences.getInt("V.co0", -14408408) : M.v.co[0]) & 16777215) | (-16777216);
        boolean z = ((((double) Color.red(i4)) * 0.299d) + (((double) Color.green(i4)) * 0.587d)) + (((double) Color.blue(i4)) * 0.114d) > 140.0d;
        boolean z2 = !z;
        if (M.v == null || M.v.co == null || M.v.co.length <= 1) {
            i = defaultSharedPreferences.getInt("V.co1", z ? -1 : -13947600);
        } else {
            i = M.v.co[1];
        }
        int iRgb = (i >>> 24) < 32 ? i4 : (i & 16777215) | (-16777216);
        if (iRgb == i4) {
            int i5 = z ? -16 : 20;
            iRgb = Color.rgb(Math.max(0, Math.min(255, Color.red(i4) + i5)), Math.max(0, Math.min(255, Color.green(i4) + i5)), Math.max(0, Math.min(255, Color.blue(i4) + i5)));
        }
        if (M.v == null || M.v.co == null || M.v.co.length <= 2 || M.v.co[2] == 0) {
            i2 = defaultSharedPreferences.getInt("V.co2", z ? -14737633 : -1842205);
        } else {
            i2 = M.v.co[2];
        }
        int i6 = (i2 & 16777215) | (-16777216);
        int i7 = (16777215 & i6) | 637534208;
        int i8 = z2 ? -12836830 : -202522;
        int i9 = z2 ? -881790 : -3857889;
        final Dialog dialog = new Dialog(i3);
        dialog.requestWindowFeature(1);
        dialog.setCancelable(true);
        dialog.setCanceledOnTouchOutside(true);
        LinearLayout linearLayout = new LinearLayout(i3);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i4);
        gradientDrawable.setCornerRadius(dp(i3, 20));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(dp(i3, 16), dp(i3, 16), dp(i3, 16), dp(i3, 14));
        LinearLayout linearLayout2 = new LinearLayout(i3);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, 0, 0, dp(i3, 12));
        linearLayout2.setLayoutParams(layoutParams);
        TextView textView = new TextView(i3);
        textView.setText((charSequence == null || charSequence.length() <= 0) ? "Clipboard" : charSequence.toString());
        textView.setTextColor(i6);
        textView.setTextSize(2, 18.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(textView);
        Button buttonMakePillButton = makePillButton(i3, t(i3, "Delete Last", "Delete Last"), i8, i9);
        buttonMakePillButton.setTextSize(2, 12.0f);
        buttonMakePillButton.setPadding(dp(i3, 12), dp(i3, 6), dp(i3, 12), dp(i3, 6));
        buttonMakePillButton.setMinimumHeight(dp(i3, 32));
        buttonMakePillButton.setMinimumWidth(0);
        linearLayout2.addView(buttonMakePillButton);
        linearLayout.addView(linearLayout2);
        final ScrollView scrollView = new ScrollView(i3);
        scrollView.setVerticalScrollBarEnabled(true);
        scrollView.setScrollbarFadingEnabled(false);
        final LinearLayout linearLayout3 = new LinearLayout(i3);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(0, 0, dp(i3, 4), 0);
        scrollView.addView(linearLayout3);
        int i10 = 0;
        while (i10 < charSequenceArr.length) {
            CharSequence charSequence2 = charSequenceArr[i10];
            if (charSequence2 != null) {
                LinearLayout linearLayout4 = new LinearLayout(i3);
                linearLayout4.setOrientation(1);
                GradientDrawable gradientDrawable2 = new GradientDrawable();
                gradientDrawable2.setColor(iRgb);
                gradientDrawable2.setCornerRadius(dp(i3, 12));
                linearLayout4.setBackground(gradientDrawable2);
                linearLayout4.setPadding(dp(i3, 12), dp(i3, 10), dp(i3, 12), dp(i3, 10));
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams2.setMargins(0, 0, 0, dp(i3, 8));
                linearLayout4.setLayoutParams(layoutParams2);
                TextView textView2 = new TextView(i3);
                textView2.setText(charSequence2.toString().trim());
                textView2.setTextColor(i6);
                textView2.setTextSize(2, 14.0f);
                textView2.setMaxLines(2);
                textView2.setEllipsize(TextUtils.TruncateAt.END);
                linearLayout4.addView(textView2);
                linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda10
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        ModernKit.lambda$showModernClipboardPopup$22(linearLayout3, dialog, onClickListener, view);
                    }
                });
                linearLayout3.addView(linearLayout4);
            }
            i10++;
            iRgb = iRgb;
            i8 = i8;
            i9 = i9;
        }
        int i11 = i8;
        int i12 = i9;
        scrollView.setLayoutParams(new LinearLayout.LayoutParams(-1, charSequenceArr.length > 5 ? dp(i3, 290) : -2));
        linearLayout.addView(scrollView);
        buttonMakePillButton.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModernKit.lambda$showModernClipboardPopup$23(linearLayout3, dialog, scrollView, i3, view);
            }
        });
        Button button = new Button(i3);
        button.setText(t(i3, "Close Clipboard", "Exit Clipboard"));
        button.setAllCaps(false);
        button.setTextColor(i12);
        button.setTextSize(2, 14.0f);
        button.setTypeface(Typeface.DEFAULT_BOLD);
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(i11);
        gradientDrawable3.setCornerRadius(dp(i3, 18));
        button.setBackground(gradientDrawable3);
        button.setPadding(dp(i3, 16), dp(i3, 10), dp(i3, 16), dp(i3, 10));
        button.setMinimumHeight(dp(i3, 42));
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.setMargins(0, dp(i3, 8), 0, 0);
        button.setLayoutParams(layoutParams3);
        button.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        });
        linearLayout.addView(button);
        dialog.setContentView(linearLayout);
        try {
            Window window = dialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(0));
                WindowManager.LayoutParams attributes = window.getAttributes();
                if (M.v != null && M.v.mPv != null && M.v.mPv.getWindowToken() != null) {
                    attributes.token = M.v.mPv.getWindowToken();
                    attributes.type = 1003;
                }
                attributes.dimAmount = 0.45f;
                attributes.width = Math.min(dp(i3, 360), (int) (i3.getResources().getDisplayMetrics().widthPixels * 0.88f));
                attributes.height = -2;
                attributes.gravity = 17;
                window.setAttributes(attributes);
                window.addFlags(131074);
            }
            dialog.show();
        } catch (Throwable th) {
            logError("CLIPBOARD", "Failed to show modern clipboard popup", th);
        }
    }

    public static void showThemeColorDialog(Activity activity, SharedPreferences sharedPreferences, boolean z, int i, int i2, int i3) {
        logEvent("UI", "showThemeColorDialog -> SP custom_color");
        try {
            View currentFocus = activity.getCurrentFocus();
            if (currentFocus != null) {
                currentFocus.clearFocus();
            }
            InputMethodManager inputMethodManager = (InputMethodManager) activity.getSystemService("input_method");
            if (inputMethodManager != null && activity.getWindow() != null && activity.getWindow().getDecorView() != null) {
                inputMethodManager.hideSoftInputFromWindow(activity.getWindow().getDecorView().getWindowToken(), 0);
            }
        } catch (Throwable th) {
        }
        Intent intent = new Intent(activity, (Class<?>) SP.class);
        intent.putExtra("custom_color", true);
        activity.startActivity(intent);
        GOKSettingsUI.applyMainOptionOpenTransition(activity);
    }

    public static void showUnifiedChoiceDialog(Activity activity, String str, CharSequence[] charSequenceArr, int i, boolean z, final IntConsumer intConsumer) {
        CharSequence[] charSequenceArr2 = charSequenceArr;
        if (charSequenceArr2 == null || charSequenceArr2.length == 0) {
            return;
        }
        int appPillBg = getAppPillBg(activity, z);
        int appPillFg = getAppPillFg(activity, z);
        int appSelectedPillBg = getAppSelectedPillBg(activity, z);
        int appSelectedPillFg = getAppSelectedPillFg(activity, z);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(activity, 16), dp(activity, 4), dp(activity, 16), dp(activity, 8));
        final Dialog[] dialogArr = new Dialog[1];
        final int i2 = 0;
        while (i2 < charSequenceArr2.length) {
            boolean z2 = i2 == i;
            Button buttonMakePillButton = makePillButton(activity, charSequenceArr2[i2] != null ? charSequenceArr2[i2].toString() : "", z2 ? appSelectedPillBg : appPillBg, z2 ? appSelectedPillFg : appPillFg);
            buttonMakePillButton.setTextSize(2, 13.0f);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            buttonMakePillButton.setMinimumHeight(dp(activity, 44));
            buttonMakePillButton.setPadding(dp(activity, 14), dp(activity, 10), dp(activity, 14), dp(activity, 10));
            layoutParams.setMargins(0, dp(activity, 4), 0, dp(activity, 4));
            buttonMakePillButton.setLayoutParams(layoutParams);
            buttonMakePillButton.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda14
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModernKit.lambda$showUnifiedChoiceDialog$6(dialogArr, intConsumer, i2, view);
                }
            });
            linearLayout.addView(buttonMakePillButton);
            i2++;
            charSequenceArr2 = charSequenceArr;
        }
        dialogArr[0] = showUnifiedOptionDialog(activity, str, linearLayout, z, t(activity, "Cancel", "Cancel"), null, null);
    }

    public static Dialog showUnifiedOptionDialog(final Activity activity, String str, View view, boolean z, String str2, final Runnable runnable, String str3) {
        int appBgCard = getAppBgCard(activity, z);
        int appTxtPrimary = getAppTxtPrimary(activity, z);
        getAppDivider(activity, z);
        int appPillBg = getAppPillBg(activity, z);
        int appPillFg = getAppPillFg(activity, z);
        final Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(1);
        dialog.setCancelable(true);
        dialog.setCanceledOnTouchOutside(true);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(appBgCard);
        gradientDrawable.setCornerRadius(dp(activity, 22));
        linearLayout.setBackground(gradientDrawable);
        TextView textView = new TextView(activity);
        textView.setText(str != null ? str : "");
        textView.setTextColor(appTxtPrimary);
        textView.setTextSize(2, 19.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setPadding(dp(activity, 20), dp(activity, 18), dp(activity, 20), dp(activity, 10));
        linearLayout.addView(textView);
        if (view != null) {
            view.setBackgroundColor(0);
            ScrollView scrollView = new ScrollView(activity) { // from class: kl.ime.go.ModernKit.2
                @Override // android.widget.ScrollView, android.widget.FrameLayout, android.view.View
                protected void onMeasure(int i, int i2) {
                    int i3 = (int) (activity.getResources().getDisplayMetrics().heightPixels * 0.68f);
                    int mode = View.MeasureSpec.getMode(i2);
                    int size = View.MeasureSpec.getSize(i2);
                    if (mode == 0 || size > i3) {
                        i2 = View.MeasureSpec.makeMeasureSpec(i3, Integer.MIN_VALUE);
                    }
                    super.onMeasure(i, i2);
                }
            };
            scrollView.setBackgroundColor(0);
            scrollView.addView(view);
            linearLayout.addView(scrollView);
        }
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(8388629);
        linearLayout2.setPadding(dp(activity, 16), dp(activity, 10), dp(activity, 16), dp(activity, 14));
        if (str3 != null && !str3.isEmpty()) {
            Button button = new Button(activity);
            button.setText(str3);
            button.setAllCaps(false);
            button.setTextColor(appTxtPrimary);
            button.setTextSize(2, 14.0f);
            button.setBackgroundColor(0);
            button.setPadding(dp(activity, 16), dp(activity, 8), dp(activity, 16), dp(activity, 8));
            button.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda22
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    dialog.dismiss();
                }
            });
            linearLayout2.addView(button);
        }
        if (str2 != null && !str2.isEmpty()) {
            Button button2 = new Button(activity);
            button2.setText(str2);
            styleMiniPillButton(activity, button2, appPillBg, appPillFg);
            button2.setTextSize(2, 14.0f);
            button2.setPadding(dp(activity, 18), dp(activity, 8), dp(activity, 18), dp(activity, 8));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.setMargins(dp(activity, 8), 0, 0, 0);
            button2.setLayoutParams(layoutParams);
            button2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.ModernKit$$ExternalSyntheticLambda23
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ModernKit.lambda$showUnifiedOptionDialog$8(runnable, dialog, view2);
                }
            });
            linearLayout2.addView(button2);
        }
        linearLayout.addView(linearLayout2);
        dialog.setContentView(linearLayout);
        try {
            Window window = dialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(0));
                WindowManager.LayoutParams attributes = window.getAttributes();
                attributes.width = Math.min(dp(activity, 400), (int) (activity.getResources().getDisplayMetrics().widthPixels * 0.9f));
                attributes.height = -2;
                attributes.gravity = 17;
                attributes.dimAmount = 0.55f;
                window.setAttributes(attributes);
                window.addFlags(2);
            }
            dialog.show();
        } catch (Throwable th) {
            logError("UI", "showUnifiedOptionDialog error", th);
        }
        return dialog;
    }

    public static void styleBasePreferenceActivity(PreferenceActivity preferenceActivity) {
        GOKSettingsUI.stylePreferenceActivity(preferenceActivity);
    }

    private static void styleMiniPillButton(Context context, Button button, int i, int i2) {
        button.setAllCaps(false);
        button.setTextColor(i2);
        button.setTextSize(2, 13.0f);
        button.setTypeface(Typeface.DEFAULT_BOLD);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(context, 18));
        button.setBackground(gradientDrawable);
        button.setPadding(dp(context, 14), dp(context, 7), dp(context, 14), dp(context, 7));
        button.setMinimumHeight(dp(context, 34));
        button.setMinWidth(0);
        button.setMinimumWidth(0);
    }

    private static String t(Context context, String str, String str2) {
        return isIndonesian(context) ? str : str2;
    }

    public static void updateAutofillBarColors(Context context) {
        if (sAutofillScroll == null) {
            return;
        }
        sAutofillScroll.setBackgroundColor((M.v == null || M.v.co == null || M.v.co.length <= 0) ? PreferenceManager.getDefaultSharedPreferences(context).getInt("V.co0", 1912602624) : M.v.co[0]);
    }

    public static void vibrateKey(Vibrator vibrator, long j) {
        if (vibrator == null || j <= 0) {
            return;
        }
        try {
            vibrator.cancel();
            if (Build.VERSION.SDK_INT < 26) {
                vibrator.vibrate(j);
            } else if (j >= 15 || !vibrator.hasAmplitudeControl()) {
                vibrator.vibrate(VibrationEffect.createOneShot(j, -1));
            } else {
                vibrator.vibrate(VibrationEffect.createOneShot(12L, Math.min(255, Math.max(1, (int) ((j * 255) / 100)))));
            }
        } catch (Throwable th) {
        }
    }

    public static View wrapInputView(Context context, View view) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setLayoutParams(new ViewGroup.LayoutParams(-1, -2));
        sAutofillScroll = new HorizontalScrollView(context);
        sAutofillScroll.setHorizontalScrollBarEnabled(false);
        sAutofillScroll.setVisibility(8);
        int iDp = dp(context, 6);
        sAutofillScroll.setPadding(iDp, dp(context, 4), iDp, dp(context, 4));
        sAutofillScroll.setLayoutParams(new LinearLayout.LayoutParams(-1, dp(context, 44)));
        sAutofillRow = new LinearLayout(context);
        sAutofillRow.setOrientation(0);
        sAutofillRow.setGravity(16);
        sAutofillScroll.addView(sAutofillRow);
        updateAutofillBarColors(context);
        if (view.getParent() instanceof ViewGroup) {
            ((ViewGroup) view.getParent()).removeView(view);
        }
        linearLayout.addView(sAutofillScroll);
        linearLayout.addView(view);
        return linearLayout;
    }

    private static void writeClipboardTxt(Context context, List<String> list) {
        File appStorageDir = getAppStorageDir(context);
        if (appStorageDir == null) {
            return;
        }
        File file = new File(appStorageDir, "clipboard.txt");
        synchronized (LOG_LOCK) {
            try {
                StringBuilder sb = new StringBuilder();
                for (int i = 0; i < list.size(); i++) {
                    if (i > 0) {
                        sb.append("\n——————————————————————————\n");
                    }
                    sb.append(list.get(i));
                }
                FileOutputStream fileOutputStream = new FileOutputStream(file, false);
                fileOutputStream.write(sb.toString().getBytes("UTF-8"));
                fileOutputStream.close();
            } catch (Throwable th) {
                logError("CLIPBOARD", "Failed to write clipboard.txt", th);
            }
        }
    }

    private static void writeClipboardTxtPreserving(Context context, List<String> list) {
        if (context == null) {
            return;
        }
        if (!isKeepPermanentClipboard(context)) {
            writeClipboardTxt(context, list);
            return;
        }
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        if (list != null) {
            for (String str : list) {
                if (str != null && hashSet.add(str)) {
                    arrayList.add(str);
                }
            }
        }
        List<String> clipboardTxt = readClipboardTxt(context);
        if (clipboardTxt != null) {
            for (String str2 : clipboardTxt) {
                if (str2 != null && hashSet.add(str2)) {
                    arrayList.add(str2);
                }
            }
        }
        ClipboardFilePage.writeAllClips(context, arrayList);
    }

    private static void writeLogLine(String str, String str2, String str3) {
        if (GOKSettingsUI.shouldRecordLog(str, str2)) {
            File appStorageDir = getAppStorageDir(sAppContext != null ? sAppContext : M.i);
            if (appStorageDir == null) {
                return;
            }
            File file = new File(appStorageDir, "logs.txt");
            synchronized (LOG_LOCK) {
                try {
                    if (file.exists() && file.length() > MAX_LOG_BYTES) {
                        byte[] tailBytes = readTailBytes(file, 262144);
                        FileOutputStream fileOutputStream = new FileOutputStream(file, false);
                        fileOutputStream.write(tailBytes);
                        fileOutputStream.close();
                    }
                    String str4 = "[" + new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US).format(new Date()) + "] [" + str + "/" + str2 + "] " + str3 + "\n";
                    FileOutputStream fileOutputStream2 = new FileOutputStream(file, true);
                    fileOutputStream2.write(str4.getBytes("UTF-8"));
                    fileOutputStream2.close();
                } catch (Throwable th) {
                }
            }
        }
    }

    public static void writeLogLineSync(String str, String str2, String str3) {
    }
}
