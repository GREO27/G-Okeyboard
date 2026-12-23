package kl.ime.oh;

import android.app.Activity;
import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.ListView;
import android.widget.MultiAutoCompleteTextView;
import android.widget.Toast;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Iterator;
import kl.ime.go.GOKSettingsUI;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public class M extends Activity {
    public static final String N = "";
    static final boolean PS = false;
    static final boolean benQ = false;
    static final boolean bf1 = false;
    static final boolean bf2 = false;
    static final boolean bf3 = false;
    static final boolean bf4 = false;
    static final boolean bf5 = false;
    static final boolean bf6 = false;
    static final boolean bf7 = false;
    static final boolean bf8 = false;
    static final int bqx = 6;
    public static final boolean bt1 = true;
    public static final boolean bt10 = true;
    public static final boolean bt2 = true;
    public static final boolean bt3 = true;
    public static final boolean bt4 = true;
    public static final boolean bt5 = true;
    public static final boolean bt6 = true;
    public static final boolean bt7 = true;
    public static final boolean bt8 = true;
    public static final boolean bt9 = true;
    public static DisplayMetrics dm = null;
    public static DV dv = null;
    public static final String fb = "https://plus.google.com/communities/107644390494533535449";
    public static H h;
    public static I i;
    public static K k;
    public static L l;
    public static LC lc;
    static String lw;
    public static Suggest sg;
    public static V v;
    private MultiAutoCompleteTextView ev;
    private ListView lv1;
    private View lv2;
    static final BQ bq = new BQ();
    static boolean d = true;
    static int di = 0;
    static boolean cn = false;
    public static C c = new C();
    public static W w = new W();
    public static final CharSequence[] ss = {"⁰", "¹", "²", "³", "⁴", "⁵", "⁶", "⁷", "⁸", "⁹"};
    private static StringBuilder sb = new StringBuilder(48);
    static char st = 0;

    static class DV extends View {
        public DV() {
            super(M.i);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int iNbh = M.dm.heightPixels - M.nbh();
            if (M.v.mM == 1) {
                iNbh -= M.v.mH;
            }
            setMeasuredDimension(M.dm.widthPixels, iNbh);
        }
    }

    public static void as(boolean z) {
        if (z) {
            return;
        }
        err("assert");
    }

    private static String ch(char c2) {
        return c2 + " 0x" + Integer.toHexString(c2);
    }

    public static Intent cl() {
        return wp("http://hanwriting.blogspot.com/search/label/change%20log");
    }

    public static View dv() {
        DV dv2 = new DV();
        dv = dv2;
        return dv2;
    }

    public static Intent em(String str, String str2) {
        return wp("mailto:honsohanwriting@gmail.com?subject=[OKeyboard Bug] " + Uri.encode(str, null) + "&body=" + Uri.encode(str2, null));
    }

    static void en(Context context) {
        InputMethodManager inputMethodManager = (InputMethodManager) context.getSystemService("input_method");
        try {
            String packageName = context.getPackageName();
            Iterator<InputMethodInfo> it = inputMethodManager.getEnabledInputMethodList().iterator();
            while (it.hasNext()) {
                if (packageName.equalsIgnoreCase(it.next().getPackageName())) {
                    inputMethodManager.showInputMethodPicker();
                    return;
                }
            }
            Toast.makeText(context, "Please authorize it first", 0).show();
        } catch (Throwable th) {
            th.printStackTrace();
            inputMethodManager.showInputMethodPicker();
        }
    }

    public static void err(String str) {
        err(new Exception(str));
    }

    public static void err(Throwable th) {
        ModernKit.logError("ERROR", "M.err", th);
        I i2 = i;
        if (i2 == null || i2.cic()) {
            return;
        }
        String stackTraceString = Log.getStackTraceString(th);
        th.printStackTrace();
        noti(i, "Error! Please let the developer know about this issue. msg=" + th.getMessage(), em(th.getMessage(), "1. What did you do when the error occurred?\n[...]\n\n2. Can the error be reproduced, or was is a one-time occurrence?\n[...]\n\n3. How seriuos is this bug?\n[Very serious / Not serious, I can still use it]\n-------\n\n\n" + info() + "Param: " + lw + "\npc:" + ch(i.pc) + "\nppc:" + ch(i.ppc) + "\n" + stackTraceString), true);
        lw = null;
    }

    public static Intent fi() {
        return wp("https://translate.google.com");
    }

    static String g(String str, String str2) {
        err("benQ only");
        return str2;
    }

    public static Point getAppUsableScreenSize(Context context) {
        Display defaultDisplay = ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        return point;
    }

    public static StringBuilder gsb() {
        sb.setLength(0);
        return sb;
    }

    public static Intent hp(String str) {
        return wp("https://hanwriting.blogspot.com/p/" + str);
    }

    public static boolean hw() {
        return h != null && l.hw();
    }

    public static boolean hwok() {
        H h2 = h;
        return h2 != null && h2.isOK();
    }

    public static boolean hws() {
        return hw() && h.iss();
    }

    static String info() {
        try {
            String str = i.getPackageManager().getPackageInfo(i.getPackageName(), 0).versionName;
            StringBuilder sb2 = new StringBuilder("Info:\n\nVersion: ");
            sb2.append(str);
            sb2.append("\nLanguage: ");
            sb2.append(lc.ts0());
            sb2.append("\nlayout: ");
            sb2.append(l.nm(0));
            sb2.append("\nMode: ");
            sb2.append(v.mM);
            sb2.append("\nDensityDpi: ");
            sb2.append(dm.densityDpi);
            sb2.append("\nDensity: ");
            sb2.append(dm.density);
            sb2.append("\nscaledDensity: ");
            sb2.append(dm.scaledDensity);
            sb2.append("\ndpis: ");
            sb2.append(dm.xdpi);
            sb2.append(" x ");
            sb2.append(dm.ydpi);
            sb2.append("\npixels: ");
            sb2.append(dm.widthPixels);
            sb2.append(" x ");
            sb2.append(dm.heightPixels);
            sb2.append("\ncurrent size: ");
            sb2.append(v.mW);
            sb2.append(" x ");
            sb2.append(v.mH);
            sb2.append("\nsystem dir: ");
            sb2.append(i.ic == null ? "ic=null\n" : N);
            sb2.append("App: ");
            sb2.append(i.pn);
            sb2.append("\nAndroid: ");
            sb2.append(Build.VERSION.RELEASE);
            sb2.append("\nModel: ");
            sb2.append(Build.MODEL);
            sb2.append("\nManufacturer: ");
            sb2.append(Build.MANUFACTURER);
            sb2.append("\nID: ");
            sb2.append(Build.ID);
            sb2.append("\n");
            return sb2.toString();
        } catch (Throwable th) {
            th.printStackTrace();
            return th.getMessage();
        }
    }

    static View init() {
        V v2 = v;
        if (v2 != null) {
            v2.d();
        }
        V v3 = new V(i);
        v = v3;
        return v3.mPv;
    }

    public static boolean jb() {
        return true;
    }

    public static String l(int[] iArr) {
        String string = N;
        for (int i2 : iArr) {
            StringBuilder sb2 = new StringBuilder();
            sb2.append(string);
            sb2.append(i2 > 0 ? "L'" + ((char) i2) + "'" : Integer.valueOf(i2));
            sb2.append(",");
            string = sb2.toString();
        }
        return string;
    }

    public static void l(String str) {
        if (d) {
            Log.v("OKbd", str);
        }
    }

    public static void l(String str, Rect rect) {
        l(str + ": t:" + rect.top + " l:" + rect.left + " b:" + rect.bottom + " r:" + rect.right);
    }

    public static void l(String str, RectF rectF) {
        l(str + ": t:" + rectF.top + " l:" + rectF.left + " b:" + rectF.bottom + " r:" + rectF.right);
    }

    public static void l(String str, char[] cArr) {
        String str2 = str + ": ";
        if (cArr == null) {
            str2 = str2 + "null";
        } else {
            for (char c2 : cArr) {
                str2 = str2 + "'" + c2 + "', ";
            }
        }
        l(str2);
    }

    public static void l(String str, int[] iArr) {
        String str2 = str + ": ";
        if (iArr == null) {
            str2 = str2 + "null";
        } else {
            for (int i2 : iArr) {
                str2 = str2 + Integer.toHexString(i2) + " | " + i2 + " | " + ((char) i2) + ", ";
            }
        }
        l(str2);
    }

    public static void l(String str, String[] strArr) {
        String str2 = str + ": ";
        if (strArr == null) {
            str2 = str2 + "null";
        } else {
            for (String str3 : strArr) {
                str2 = str2 + "'" + str3 + "', ";
            }
        }
        l(str2);
    }

    public static void l(Throwable th) {
        ModernKit.logError("ERROR", "M.l", th);
        th.printStackTrace();
    }

    public static void l2(String str, int[] iArr, int i2) {
        l(l3(str, iArr, i2));
    }

    public static String l3(String str, int[] iArr, int i2) {
        Object objValueOf;
        String str2 = str + " ";
        if (iArr == null) {
            return str2 + "null";
        }
        int length = iArr.length;
        int i3 = 0;
        int i4 = 0;
        while (i3 < length) {
            int i5 = iArr[i3];
            if (i5 > 65535) {
                str2 = str2 + "0x10000+";
            }
            StringBuilder sb2 = new StringBuilder();
            sb2.append(str2);
            if (i5 < 1) {
                objValueOf = Integer.valueOf(i5);
            } else {
                objValueOf = "L'" + ((char) i5) + "'";
            }
            sb2.append(objValueOf);
            sb2.append(",");
            String string = sb2.toString();
            i4++;
            if (i4 > i2) {
                return string;
            }
            i3++;
            str2 = string;
        }
        return str2;
    }

    public static void l3(String str, int[] iArr, int i2, int i3) {
        String string = str + " ";
        if (iArr == null) {
            string = string + "null";
        } else {
            for (int i4 = 0; i4 < i3; i4++) {
                int i5 = iArr[(i2 * i3) + i4];
                if (i5 > 65535) {
                    string = string + "0x10000+";
                }
                StringBuilder sb2 = new StringBuilder();
                sb2.append(string);
                sb2.append(i5 < 1 ? Integer.valueOf(i5) : "L'" + ((char) i5) + "'");
                sb2.append(",");
                string = sb2.toString();
            }
        }
        l(string);
    }

    public static void le(String str) {
        String str2;
        if (str != null) {
            try {
                str = URLEncoder.encode(str.replace("\"123\"", "\"num\"").replace("\ufeff", N).replace(" ", N).trim(), "UTF-8").replace("+", "%20");
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
            }
            str2 = "http://ok-layout.appspot.com/le.html?" + str;
        } else {
            str2 = "http://ok-layout.appspot.com/le.html";
        }
        sa(wp(str2));
    }

    static void lw(String str) {
        lw = str;
    }

    public static void msg(Context context, int i2) {
        if (context == null) {
            return;
        }
        Toast.makeText(context, i2, 0).show();
    }

    public static void msg(Context context, String str) {
        if (context == null) {
            return;
        }
        Toast.makeText(context, str, 0).show();
    }

    public static void msg(String str) {
        I i2 = i;
        if (i2 == null) {
            return;
        }
        Toast.makeText(i2, str, 0).show();
    }

    static int nbh() {
        return (int) (dm.density * 30.0f);
    }

    public static void ni() {
        msg(i, "feature not ready");
    }

    static void noti(Context context, String str, Intent intent, boolean z) {
        try {
            noti1(context, str, intent);
            if (z) {
                msg(context, str);
            }
        } catch (Throwable unused) {
            msg(context, str);
        }
    }

    private static void noti1(Context context, CharSequence charSequence, Intent intent) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (charSequence == null) {
            notificationManager.cancel(1);
            return;
        }
        if (Old.api(16)) {
            PendingIntent activity = PendingIntent.getActivity(context, 0, intent, 67108864);
            Notification.Builder builder = new Notification.Builder(context);
            builder.setTicker(context.getString(R.string.app_name));
            builder.setContentText(charSequence);
            builder.setSmallIcon(R.drawable.ic_launcher);
            builder.setContentIntent(activity);
            builder.setOngoing(true);
            builder.setNumber(100);
            builder.build();
            notificationManager.notify(11, builder.getNotification());
        }
    }

    public static void np() {
        sa(pi1(i));
    }

    public static void nz(int i2) {
        if (i2 == 0) {
            err("NZ");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void oic(int i2) {
        switch (i2) {
            case 1:
                sa(this, new Intent("android.settings.INPUT_METHOD_SETTINGS"), "Error: Something wrong. However, you can set it up manually. Please read the FAQ and let developer know about this.");
                break;
            case 2:
                en(this);
                break;
            case 3:
                sa(this, pi(this), null);
                break;
            case ModernKit.THEME_MATERIAL_YOU /* 4 */:
                sa(this, um(), null);
                break;
            case ModernKit.THEME_GREO_DEFAULT /* 5 */:
                sa(this, pp(), null);
                break;
            case 6:
                sa(this, K.l(this, SA.class), null);
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                this.lv1.setVisibility(8);
                this.lv2.setVisibility(0);
                this.ev.requestFocus();
                ((InputMethodManager) getSystemService("input_method")).showSoftInput(this.ev, 1);
                break;
            case 8:
                sa(hp("support-honso-multiling-o-keyboard.html"));
                break;
        }
    }

    public static Intent pi(Context context) {
        char cSt = st(context);
        if (cSt != 'f') {
            return cSt != 't' ? wp("http://hanwriting.blogspot.com/2015/08/direct-links-to-all-language-plugins.html") : hp("tplg.html");
        }
        Intent intent = new Intent("com.fuhu.appzone.SHOWAPP");
        intent.putExtra("id", lc.pn());
        return intent;
    }

    public static Intent pi1(Context context) {
        char cSt = st(context);
        if (cSt != 'f') {
            return cSt != 't' ? k.url() : hp("tplg.html");
        }
        Intent intent = new Intent("com.fuhu.appzone.SHOWAPP");
        intent.putExtra("id", lc.pn());
        return intent;
    }

    public static boolean pie() {
        return Old.api(26);
    }

    public static Intent pp() {
        return wp("https://hanwriting.blogspot.com/2019/12/privacy-policy-for-multiling-keyboard.html");
    }

    static void sa(Intent intent) {
        if (intent != null) {
            sa(i, intent, "Error: open webpage");
        }
    }

    public static boolean sa(Context context, Intent intent, String str) {
        if (context == null || intent == null) {
            return false;
        }
        PackageManager packageManager = context.getPackageManager();
        if (packageManager == null || intent.resolveActivity(packageManager) == null) {
            if (str == null) {
                return false;
            }
            msg(context, str);
            return false;
        }
        try {
            intent.setFlags(268435456);
            context.startActivity(intent);
            return true;
        } catch (Throwable th) {
            if (!(th instanceof ActivityNotFoundException)) {
                l(th);
            }
            if (str == null) {
                return false;
            }
            msg(context, str);
            return false;
        }
    }

    public static void sime(Context context) {
        ((InputMethodManager) context.getSystemService("input_method")).showSoftInput(null, 2);
    }

    public static char st(Context context) {
        if (st == 0) {
            if (I.cpc(context, "com.skt.skaf.A000Z00040") != null) {
                st = 't';
            } else if (I.cpc(context, "com.fuhu.appzone") != null) {
                st = 'f';
            } else {
                st = 'g';
            }
        }
        return st;
    }

    public static void t(String str) {
        l(str);
        new Exception().printStackTrace();
    }

    private void test() {
        Intent intent = new Intent("android.speech.action.RECOGNIZE_SPEECH");
        intent.putExtra("android.speech.extra.LANGUAGE", "ko");
        intent.putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form");
        intent.putExtra("android.speech.extra.PROMPT", "Speak now");
        startActivityForResult(intent, 10);
    }

    public static void trans(Context context, String str) {
        sa(context, wp("https://translate.google.com/#view=home&op=translate&sl=es&tl=en&text=" + str.replace("?", "%3F").replace("\n", "%0d")), "Error");
    }

    public static Intent um() {
        return wp("http://hanwriting.blogspot.com/p/multiling-o-keyboard-users-manual.html");
    }

    public static Intent wp(String str) {
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
        intent.addFlags(268435456);
        return intent;
    }

    public static Intent ws(CharSequence charSequence) {
        return ModernKit.createGoogleSearchIntent(charSequence);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i2, int i3, Intent intent) {
        l("onActivityResult:" + intent);
        if (i3 == -1) {
            ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra("android.speech.extra.RESULTS");
            for (int i4 = 0; i4 < stringArrayListExtra.size(); i4++) {
                l("results " + stringArrayListExtra.get(i4));
            }
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (GOKSettingsUI.handleBackPressed(this)) {
            return;
        }
        ListView listView = this.lv1;
        if (listView == null) {
            super.onBackPressed();
        } else if (listView.getVisibility() == 0) {
            super.onBackPressed();
        } else {
            this.lv1.setVisibility(0);
            this.lv2.setVisibility(8);
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
    }

    /* JADX WARN: Unreachable blocks removed: 5, instructions: 50 */
    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        S.init(getApplicationContext());
        ModernKit.setupModernHome(this);
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.m, menu);
        return true;
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != R.id.hf) {
            return true;
        }
        sa(this, wp(fb), null);
        return true;
    }

    @Override // android.app.Activity
    public void onResume() {
        super.onResume();
        ModernKit.refreshHomeIfThemeChanged(this);
    }
}
