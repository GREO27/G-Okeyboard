package kl.ime.go;

import android.R;
import android.animation.ValueAnimator;
import android.app.ActionBar;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.SystemClock;
import android.preference.CheckBoxPreference;
import android.preference.EditTextPreference;
import android.preference.ListPreference;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceCategory;
import android.preference.PreferenceGroup;
import android.preference.PreferenceManager;
import android.provider.MediaStore;
import android.provider.UserDictionary;
import android.text.Editable;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.method.HideReturnsTransformationMethod;
import android.text.method.PasswordTransformationMethod;
import android.util.DisplayMetrics;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import kl.ime.oh.C;
import kl.ime.oh.CM;
import kl.ime.oh.I;
import kl.ime.oh.K;
import kl.ime.oh.L;
import kl.ime.oh.M;
import kl.ime.oh.S;
import kl.ime.oh.SA;
import kl.ime.oh.SP;
import kl.ime.oh.V;

/* JADX INFO: loaded from: classes.dex */
public class GOKSettingsUI {
    private static final String EXTRA_ALPHA_KEY = "alpha_key";
    private static final String EXTRA_ALPHA_TITLE = "alpha_title";
    private static final String EXTRA_CUSTOM_PAGE = "alpha_custom_page";
    private static boolean sCachedHomeMy;
    private static float sCalcAvailH;
    private static final WeakHashMap<Activity, List<PreferenceGroup>> sSaStack = new WeakHashMap<>();
    private static final WeakHashMap<Activity, String> sSaBaseTitle = new WeakHashMap<>();
    private static final WeakHashMap<Activity, List<String>> sCustomStack = new WeakHashMap<>();
    private static List<String> sPendingCustomStack = null;
    private static Dialog sActiveMiscDialog = null;
    public static boolean sMiscThemeDirty = false;
    private static boolean sAnimateCustomPage = false;
    private static int sSaAnimDir = 0;
    private static long sCachedTransDur = -1;
    private static Interpolator sCachedTransInterp = null;
    private static Activity sCachedHomeAct = null;
    private static View sCachedHomeRoot = null;
    private static boolean sCachedHomeDark = false;
    private static boolean sCachedHomeIme = false;
    private static int sCachedHomeWidth = 0;
    private static String sLastPickedClipText = null;
    private static long sLastPickedClipMs = 0;
    public static Context sAppContext = null;
    private static final int[] GREO_DEFAULT_COLORS = {1912602624, -868928203, -1052689, -868928203, -16711681, 2130771967, 16777215, 16777215, -1, 0, 1879048192, -1, 1118481, -16711681, -16711681, -1, -15663084, -915378064, -5921368};
    private static final ExecutorService BG_LOG_EXEC = Executors.newSingleThreadExecutor();
    private static volatile Boolean sLogCrashOnly = null;
    private static float sCbScrollY = 0.0f;
    private static float sCbMaxScroll = 0.0f;
    private static float sCbDownX = 0.0f;
    private static float sCbDownY = 0.0f;
    private static float sCbLastY = 0.0f;
    private static boolean sCbDragging = false;
    private static boolean sCbInTopBar = false;
    private static boolean sCbSawDown = false;
    private static int sCbPressedIdx = -1;
    private static int sCbLastCount = -1;
    private static final ArrayList<RectF> sCbCardRects = new ArrayList<>();
    private static CM sSavedCmForDraw = null;
    private static boolean sSavedMovedForDraw = false;
    private static boolean sSavedEmjForDraw = false;
    private static final int[] DEFAULT_CO_COLORS = {-15328220, -14012100, -1248771, -12564653, -2890753, -6043137, 1157627904, 0, 889192448, 0, -12564653, -1248771, -15328220, -1248771, -5985351, -5985351, -14012100, -5985351, -6043137};
    private static volatile boolean sCalcActive = false;
    public static volatile boolean sPendingUserDictReload = false;
    private static boolean sCalcSawDown = false;
    private static boolean sCalcInTopBar = false;
    private static int sCalcPressedIdx = -1;
    private static String sCalcExpr = M.N;
    private static String sCalcResult = M.N;
    private static boolean sCalcJustEvaluated = false;
    private static final ArrayList<RectF> sCalcKeyRects = new ArrayList<>();
    private static final ArrayList<String> sCalcKeyIds = new ArrayList<>();
    private static final RectF sCalcDisplayRect = new RectF();

    /* JADX INFO: renamed from: kl.ime.go.GOKSettingsUI$2, reason: invalid class name */
    public class AnonymousClass2 implements ViewTreeObserver.OnPreDrawListener {
        final /* synthetic */ View val$root;
        final /* synthetic */ ViewTreeObserver val$vto;

        AnonymousClass2(ViewTreeObserver viewTreeObserver, View view) {
            this.val$vto = viewTreeObserver;
            this.val$root = view;
        }

        static /* synthetic */ void lambda$onPreDraw$0(View view) {
            try {
                view.animate().cancel();
                view.animate().translationX(0.0f).setDuration(GOKSettingsUI.sCachedTransDur).setInterpolator(GOKSettingsUI.sCachedTransInterp).withLayer().start();
            } catch (Throwable th) {
                view.setTranslationX(0.0f);
            }
        }

        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            try {
                if (this.val$vto.isAlive()) {
                    this.val$vto.removeOnPreDrawListener(this);
                } else {
                    this.val$root.getViewTreeObserver().removeOnPreDrawListener(this);
                }
            } catch (Throwable th) {
            }
            View view = this.val$root;
            final View view2 = this.val$root;
            view.postOnAnimation(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$2$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    GOKSettingsUI.AnonymousClass2.lambda$onPreDraw$0(view2);
                }
            });
            return true;
        }
    }

    private static class GboardIconDrawable extends Drawable {
        static final int BACK = 0;
        static final int CLIPBOARD = 13;
        static final int COFFEE = 10;
        static final int GESTURE = 2;
        static final int INFO = 12;
        static final int KEYBOARD = 11;
        static final int KEYS = 6;
        static final int LANGUAGE = 5;
        static final int LAYOUT = 4;
        static final int LONG_PRESS = 3;
        static final int MISC = 9;
        static final int PREDICTION = 1;
        static final int RESET = 16;
        static final int RESIZE = 7;
        static final int SOUND = 14;
        static final int THEME = 8;
        static final int VIBRATION = 15;
        private final int sizePx;
        private final int type;
        private final Paint strokePaint = new Paint(1);
        private final Paint fillPaint = new Paint(1);

        GboardIconDrawable(int i, int i2, int i3) {
            this.type = i;
            this.sizePx = i3;
            this.strokePaint.setColor(i2);
            this.strokePaint.setStyle(Paint.Style.STROKE);
            this.strokePaint.setStrokeCap(Paint.Cap.ROUND);
            this.strokePaint.setStrokeJoin(Paint.Join.ROUND);
            this.fillPaint.setColor(i2);
            this.fillPaint.setStyle(Paint.Style.FILL);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            int iWidth = getBounds().width();
            int iHeight = getBounds().height();
            if (iWidth <= 0 || iHeight <= 0) {
                return;
            }
            float fMin = Math.min(iWidth, iHeight) / 24.0f;
            float f = 1.8f * fMin;
            this.strokePaint.setStrokeWidth(f);
            canvas.save();
            canvas.translate(getBounds().left, getBounds().top);
            switch (this.type) {
                case 0:
                    Path path = new Path();
                    float f2 = fMin * 12.0f;
                    path.moveTo(19.0f * fMin, f2);
                    float f3 = 5.0f * fMin;
                    path.lineTo(f3, f2);
                    float f4 = 11.0f * fMin;
                    path.moveTo(f4, fMin * 6.0f);
                    path.lineTo(f3, f2);
                    path.lineTo(f4, fMin * 18.0f);
                    canvas.drawPath(path, this.strokePaint);
                    break;
                case 1:
                    float f5 = fMin * 4.0f;
                    float f6 = fMin * 7.0f;
                    float f7 = fMin * 14.0f;
                    canvas.drawLine(f5, f6, f7, f6, this.strokePaint);
                    float f8 = fMin * 12.0f;
                    canvas.drawLine(f5, f8, fMin * 11.0f, f8, this.strokePaint);
                    float f9 = 17.0f * fMin;
                    canvas.drawLine(f5, f9, fMin * 9.0f, f9, this.strokePaint);
                    Path path2 = new Path();
                    path2.moveTo(f9, 10.0f * fMin);
                    float f10 = fMin * 18.0f;
                    float f11 = 13.0f * fMin;
                    path2.lineTo(f10, f11);
                    path2.lineTo(21.0f * fMin, f7);
                    float f12 = fMin * 15.0f;
                    path2.lineTo(f10, f12);
                    path2.lineTo(f9, f10);
                    float f13 = fMin * 16.0f;
                    path2.lineTo(f13, f12);
                    path2.lineTo(f11, f7);
                    path2.lineTo(f13, f11);
                    path2.close();
                    canvas.drawPath(path2, this.strokePaint);
                    break;
                case 2:
                    Path path3 = new Path();
                    path3.moveTo(fMin * 4.0f, fMin * 16.0f);
                    float f14 = fMin * 8.0f;
                    float f15 = fMin * 19.0f;
                    path3.cubicTo(f14, fMin * 6.0f, fMin * 12.0f, f15, f15, f14);
                    canvas.drawPath(path3, this.strokePaint);
                    canvas.drawCircle(fMin * 19.5f, 7.5f * fMin, fMin * 1.6f, this.fillPaint);
                    break;
                case 3:
                    float f16 = fMin * 12.0f;
                    canvas.drawCircle(f16, f16, 3.2f * fMin, this.strokePaint);
                    float f17 = 5.0f * fMin;
                    float f18 = 19.0f * fMin;
                    canvas.drawArc(new RectF(f17, f17, f18, f18), -145.0f, 110.0f, false, this.strokePaint);
                    canvas.drawLine(f16, fMin * 15.2f, f16, fMin * 20.5f, this.strokePaint);
                    break;
                case 4:
                    float f19 = 3.5f * fMin;
                    float f20 = 10.5f * fMin;
                    float f21 = 1.5f * fMin;
                    canvas.drawRoundRect(new RectF(f19, f19, f20, f20), f21, f21, this.strokePaint);
                    float f22 = 13.5f * fMin;
                    float f23 = fMin * 20.5f;
                    canvas.drawRoundRect(new RectF(f22, f19, f23, f20), f21, f21, this.strokePaint);
                    canvas.drawRoundRect(new RectF(f19, f22, f20, f23), f21, f21, this.strokePaint);
                    canvas.drawRoundRect(new RectF(f22, f22, f23, f23), f21, f21, this.strokePaint);
                    break;
                case 5:
                    float f24 = fMin * 12.0f;
                    canvas.drawCircle(f24, f24, fMin * 8.5f, this.strokePaint);
                    canvas.drawOval(new RectF(8.2f * fMin, 3.5f * fMin, 15.8f * fMin, fMin * 20.5f), this.strokePaint);
                    canvas.drawLine(fMin * 3.8f, f24, fMin * 20.2f, f24, this.strokePaint);
                    break;
                case 6:
                    float f25 = 2.5f * fMin;
                    canvas.drawRoundRect(new RectF(3.5f * fMin, 5.0f * fMin, fMin * 20.5f, 19.0f * fMin), f25, f25, this.strokePaint);
                    float f26 = fMin * 14.5f;
                    canvas.drawLine(fMin * 7.5f, f26, fMin * 16.5f, f26, this.strokePaint);
                    float f27 = 9.5f * fMin;
                    float f28 = 1.0f * fMin;
                    canvas.drawCircle(fMin * 8.0f, f27, f28, this.fillPaint);
                    canvas.drawCircle(fMin * 12.0f, f27, f28, this.fillPaint);
                    canvas.drawCircle(fMin * 16.0f, f27, f28, this.fillPaint);
                    break;
                case 7:
                    float f29 = fMin * 2.0f;
                    canvas.drawRoundRect(new RectF(3.5f * fMin, 4.5f * fMin, fMin * 20.5f, fMin * 19.5f), f29, f29, this.strokePaint);
                    Path path4 = new Path();
                    float f30 = fMin * 8.0f;
                    float f31 = fMin * 16.0f;
                    path4.moveTo(f30, f31);
                    path4.lineTo(f31, f30);
                    float f32 = 12.5f * fMin;
                    path4.moveTo(f32, f30);
                    path4.lineTo(f31, f30);
                    float f33 = fMin * 11.5f;
                    path4.lineTo(f31, f33);
                    path4.moveTo(f30, f32);
                    path4.lineTo(f30, f31);
                    path4.lineTo(f33, f31);
                    canvas.drawPath(path4, this.strokePaint);
                    break;
                case THEME /* 8 */:
                    Path path5 = new Path();
                    float f34 = fMin * 12.0f;
                    float f35 = 3.5f * fMin;
                    path5.moveTo(f34, f35);
                    float f36 = 7.5f * fMin;
                    path5.cubicTo(fMin * 6.5f, f35, f35, f36, f35, f34);
                    float f37 = 16.8f * fMin;
                    float f38 = fMin * 20.5f;
                    float f39 = 11.5f * fMin;
                    path5.cubicTo(f35, f37, fMin * 7.2f, f38, f39, f38);
                    float f40 = 13.8f * fMin;
                    path5.cubicTo(fMin * 13.0f, f38, f40, fMin * 19.6f, f40, fMin * 18.5f);
                    float f41 = 17.5f * fMin;
                    float f42 = 16.5f * fMin;
                    path5.cubicTo(f40, f41, fMin * 14.4f, f42, fMin * 15.8f, f42);
                    path5.lineTo(f41, f42);
                    path5.cubicTo(19.5f * fMin, f42, f38, fMin * 14.8f, f38, fMin * 12.2f);
                    path5.cubicTo(f38, fMin * 7.0f, f37, f35, f34, f35);
                    canvas.drawPath(path5, this.strokePaint);
                    float f43 = 1.1f * fMin;
                    canvas.drawCircle(fMin * 8.0f, 10.5f * fMin, f43, this.fillPaint);
                    canvas.drawCircle(f39, f36, f43, this.fillPaint);
                    canvas.drawCircle(15.5f * fMin, fMin * 9.5f, f43, this.fillPaint);
                    break;
                case MISC /* 9 */:
                    float f44 = fMin * 4.0f;
                    float f45 = fMin * 7.5f;
                    float f46 = fMin * 20.0f;
                    canvas.drawLine(f44, f45, f46, f45, this.strokePaint);
                    float f47 = fMin * 2.0f;
                    canvas.drawCircle(9.0f * fMin, f45, f47, this.fillPaint);
                    float f48 = fMin * 12.5f;
                    canvas.drawLine(f44, f48, f46, f48, this.strokePaint);
                    canvas.drawCircle(15.5f * fMin, f48, f47, this.fillPaint);
                    float f49 = fMin * 17.5f;
                    canvas.drawLine(f44, f49, f46, f49, this.strokePaint);
                    canvas.drawCircle(fMin * 10.5f, f49, f47, this.fillPaint);
                    break;
                case COFFEE /* 10 */:
                    canvas.drawRoundRect(new RectF(5.0f * fMin, fMin * 8.0f, fMin * 16.0f, fMin * 18.0f), fMin * 2.0f, 3.0f * fMin, this.strokePaint);
                    canvas.drawArc(new RectF(fMin * 15.0f, 9.5f * fMin, fMin * 19.5f, 14.5f * fMin), -90.0f, 180.0f, false, this.strokePaint);
                    float f50 = fMin * 20.0f;
                    canvas.drawLine(fMin * 4.0f, f50, fMin * 17.0f, f50, this.strokePaint);
                    float f51 = fMin * 8.5f;
                    float f52 = fMin * 4.5f;
                    float f53 = fMin * 6.0f;
                    canvas.drawLine(f51, f52, f51, f53, this.strokePaint);
                    float f54 = fMin * 12.5f;
                    canvas.drawLine(f54, f52, f54, f53, this.strokePaint);
                    break;
                case KEYBOARD /* 11 */:
                    float f55 = fMin * 6.0f;
                    float f56 = fMin * 2.0f;
                    canvas.drawRoundRect(new RectF(2.5f * fMin, f55, 21.5f * fMin, fMin * 18.0f), f56, f56, this.strokePaint);
                    float f57 = fMin * 10.0f;
                    canvas.drawLine(f55, f57, 7.5f * fMin, f57, this.strokePaint);
                    canvas.drawLine(fMin * 10.5f, f57, fMin * 12.0f, f57, this.strokePaint);
                    canvas.drawLine(fMin * 15.0f, f57, fMin * 16.5f, f57, this.strokePaint);
                    float f58 = fMin * 14.5f;
                    canvas.drawLine(fMin * 7.0f, f58, fMin * 17.0f, f58, this.strokePaint);
                    break;
                case INFO /* 12 */:
                    float f59 = fMin * 12.0f;
                    canvas.drawCircle(f59, f59, fMin * 8.5f, this.strokePaint);
                    canvas.drawCircle(f59, 8.2f * fMin, 1.1f * fMin, this.fillPaint);
                    canvas.drawLine(f59, fMin * 11.2f, f59, fMin * 16.5f, this.strokePaint);
                    break;
                case CLIPBOARD /* 13 */:
                    float f60 = fMin * 2.0f;
                    canvas.drawRoundRect(new RectF(5.5f * fMin, 5.0f * fMin, 18.5f * fMin, 20.0f * fMin), f60, f60, this.strokePaint);
                    float f61 = fMin * 15.0f;
                    float f62 = 1.0f * fMin;
                    canvas.drawRoundRect(new RectF(9.0f * fMin, 3.2f * fMin, f61, 6.5f * fMin), f62, f62, this.strokePaint);
                    float f63 = fMin * 8.5f;
                    float f64 = fMin * 11.0f;
                    canvas.drawLine(f63, f64, fMin * 15.5f, f64, this.strokePaint);
                    canvas.drawLine(f63, f61, fMin * 13.5f, f61, this.strokePaint);
                    break;
                case SOUND /* 14 */:
                    Path path6 = new Path();
                    float f65 = fMin * 4.0f;
                    float f66 = 10.0f * fMin;
                    path6.moveTo(f65, f66);
                    float f67 = fMin * 8.0f;
                    path6.lineTo(f67, f66);
                    float f68 = 13.0f * fMin;
                    float f69 = fMin * 6.0f;
                    path6.lineTo(f68, f69);
                    float f70 = fMin * 18.0f;
                    path6.lineTo(f68, f70);
                    float f71 = 14.0f * fMin;
                    path6.lineTo(f67, f71);
                    path6.lineTo(f65, f71);
                    path6.close();
                    canvas.drawPath(path6, this.strokePaint);
                    canvas.drawArc(new RectF(f71, fMin * 8.5f, 17.5f * fMin, 15.5f * fMin), -60.0f, 120.0f, false, this.strokePaint);
                    canvas.drawArc(new RectF(fMin * 15.0f, f69, fMin * 20.5f, f70), -60.0f, 120.0f, false, this.strokePaint);
                    break;
                case VIBRATION /* 15 */:
                    canvas.drawRoundRect(new RectF(fMin * 8.0f, 5.0f * fMin, fMin * 16.0f, 19.0f * fMin), f, f, this.strokePaint);
                    float f72 = fMin * 4.5f;
                    float f73 = fMin * 8.5f;
                    float f74 = fMin * 15.5f;
                    canvas.drawLine(f72, f73, f72, f74, this.strokePaint);
                    float f75 = fMin * 19.5f;
                    canvas.drawLine(f75, f73, f75, f74, this.strokePaint);
                    break;
                case RESET /* 16 */:
                    ImeNavColor.drawResetIcon(canvas, fMin, this.strokePaint);
                    break;
            }
            canvas.restore();
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return this.sizePx;
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return this.sizePx;
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.strokePaint.setAlpha(i);
            this.fillPaint.setAlpha(i);
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.strokePaint.setColorFilter(colorFilter);
            this.fillPaint.setColorFilter(colorFilter);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class GboardSwitch extends View {
        private ValueAnimator anim;
        private boolean checked;
        private final Paint paint;
        private final Palette pal;
        private float progress;
        private final RectF trackRect;

        GboardSwitch(Context context, Palette palette) {
            super(context);
            this.paint = new Paint(1);
            this.trackRect = new RectF();
            this.checked = false;
            this.progress = 0.0f;
            this.pal = palette;
        }

        private static int lerpColor(int i, int i2, float f) {
            int i3 = (i >>> 24) & 255;
            int i4 = (i >>> 16) & 255;
            int i5 = (i >>> 8) & 255;
            int i6 = i & 255;
            return ((int) (i6 + (((i2 & 255) - i6) * f))) | (((int) (i3 + ((((i2 >>> 24) & 255) - i3) * f))) << 24) | (((int) (i4 + ((((i2 >>> 16) & 255) - i4) * f))) << 16) | (((int) (i5 + ((((i2 >>> 8) & 255) - i5) * f))) << 8);
        }

        boolean isChecked() {
            return this.checked;
        }

        /* JADX INFO: renamed from: lambda$setChecked$0$kl-ime-oh-AlphaSettingsUI$GboardSwitch, reason: not valid java name */
        /* synthetic */ void m3lambda$setChecked$0$klimeohAlphaSettingsUI$GboardSwitch(ValueAnimator valueAnimator) {
            this.progress = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float width = getWidth();
            float height = getHeight();
            if (width <= 0.0f || height <= 0.0f) {
                return;
            }
            float f = getResources().getDisplayMetrics().density * 1.8f;
            float f2 = 0.6f * f;
            this.trackRect.set(f2, f2, width - f2, height - f2);
            float f3 = (height - (f2 * 2.0f)) * 0.5f;
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(lerpColor(this.pal.switchOffTrack, this.pal.switchOnTrack, this.progress));
            this.paint.setAlpha(isEnabled() ? 255 : 97);
            canvas.drawRoundRect(this.trackRect, f3, f3, this.paint);
            if (this.progress < 0.99f) {
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(f);
                this.paint.setColor(this.pal.switchOffStroke);
                this.paint.setAlpha((int) ((1.0f - this.progress) * (isEnabled() ? 255 : 97)));
                canvas.drawRoundRect(this.trackRect, f3, f3, this.paint);
            }
            float f4 = 0.25f * height;
            float f5 = f4 + (((0.375f * height) - f4) * this.progress);
            float f6 = height * 0.5f;
            float f7 = (((width - f6) - f6) * this.progress) + f6;
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(lerpColor(this.pal.switchOffThumb, this.pal.switchOnThumb, this.progress));
            this.paint.setAlpha(isEnabled() ? 255 : 97);
            canvas.drawCircle(f7, f6, f5, this.paint);
        }

        void setChecked(boolean z, boolean z2) {
            this.checked = z;
            float f = z ? 1.0f : 0.0f;
            if (this.anim != null) {
                this.anim.cancel();
            }
            if (!z2) {
                this.progress = f;
                invalidate();
                return;
            }
            this.anim = ValueAnimator.ofFloat(this.progress, f);
            this.anim.setDuration(160L);
            this.anim.setInterpolator(new DecelerateInterpolator());
            this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: kl.ime.go.GOKSettingsUI$GboardSwitch$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    this.f$0.m3lambda$setChecked$0$klimeohAlphaSettingsUI$GboardSwitch(valueAnimator);
                }
            });
            this.anim.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface IntPickCallback {
        void onPick(int i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class M3SliderView extends View {
        final int max;
        final int min;
        int val;

        M3SliderView(Context context, int i, int i2, int i3) {
            super(context);
            this.min = i2;
            this.max = i3;
            this.val = Math.max(i2, Math.min(i3, i));
        }

        void setValue(int i) {
            int iMax = Math.max(this.min, Math.min(this.max, i));
            if (iMax != this.val) {
                this.val = iMax;
                invalidate();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class Palette {
        final int accent;
        final int bgCard;
        final int bgPage;
        final boolean dark;
        final int divider;
        final int iconTint;
        final int inputBg;
        final int onAccent;
        final int pillBg;
        final int pillFg;
        final int ripple;
        final int switchOffStroke;
        final int switchOffThumb;
        final int switchOffTrack;
        final int switchOnThumb;
        final int switchOnTrack;
        final int txtDisabled;
        final int txtPrimary;
        final int txtSecondary;

        private Palette(Context context, boolean z) {
            this.dark = z;
            this.bgPage = ModernKit.getAppBgPage(context, z);
            this.bgCard = ModernKit.getAppBgCard(context, z);
            this.inputBg = ModernKit.getAppInputBg(context, z);
            this.divider = ModernKit.getAppDivider(context, z);
            this.txtPrimary = ModernKit.getAppTxtPrimary(context, z);
            this.txtSecondary = ModernKit.getAppTxtSecondary(context, z);
            this.accent = ModernKit.getAppAccent(context, z);
            this.onAccent = ModernKit.getAppAccentText(context, z);
            this.pillBg = ModernKit.getAppPillBg(context, z);
            this.pillFg = ModernKit.getAppPillFg(context, z);
            this.txtDisabled = (this.txtSecondary & 16777215) | 1879048192;
            this.iconTint = this.txtSecondary;
            this.ripple = z ? 654311423 : 436207616;
            this.switchOffTrack = this.inputBg;
            this.switchOffStroke = this.txtSecondary;
            this.switchOffThumb = this.txtSecondary;
            this.switchOnTrack = this.accent;
            this.switchOnThumb = this.onAccent;
        }

        static Palette of(Context context, boolean z) {
            return new Palette(context, z);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface StyleIntConsumer {
        void accept(int i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface SwitchCallback {
        void onChanged(GboardSwitch gboardSwitch, boolean z);
    }

    private static void addSaRow(final Activity activity, LinearLayout linearLayout, Palette palette, final String str, String str2, String str3, String str4, int i) {
        final String resString = getResString(activity, str2, str3);
        linearLayout.addView(makeSubItemRow(activity, palette, i, resString, str4, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda97
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$addSaRow$29(activity, str, resString, view);
            }
        }));
    }

    private static void addStyleSeekRow(Activity activity, LinearLayout linearLayout, Palette palette, String str, int i, int i2, int i3, Runnable runnable, final StyleIntConsumer styleIntConsumer) {
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(activity, 20), dp(activity, 8), dp(activity, 20), dp(activity, 8));
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setPadding(0, 0, 0, dp(activity, 4));
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextColor(palette.txtPrimary);
        textView.setTextSize(2, 15.0f);
        linearLayout3.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textView2 = new TextView(activity);
        textView2.setText(String.valueOf(i));
        textView2.setTextColor(palette.pillFg);
        textView2.setTextSize(2, 12.5f);
        textView2.setTypeface(Typeface.create("sans-serif-medium", 0));
        textView2.setPadding(dp(activity, 12), dp(activity, 4), dp(activity, 12), dp(activity, 4));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(palette.pillBg);
        gradientDrawable.setCornerRadius(dp(activity, 12));
        textView2.setBackground(gradientDrawable);
        linearLayout3.addView(textView2);
        linearLayout2.addView(linearLayout3);
        linearLayout2.addView(createM3Slider(activity, palette, i, i2, i3, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda6
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i4) {
                GOKSettingsUI.lambda$addStyleSeekRow$114(textView2, styleIntConsumer, i4);
            }
        }), new LinearLayout.LayoutParams(-1, dp(activity, 36)));
        linearLayout.addView(linearLayout2);
    }

    private static void applyCalcAppLayout(float f, float f2) {
        float[] fArr = new float[9];
        computeCalcMetrics(f, fArr);
        float f3 = fArr[0];
        float f4 = fArr[1];
        float f5 = fArr[2];
        float f6 = fArr[3];
        float f7 = fArr[5];
        float f8 = fArr[6];
        float f9 = fArr[7];
        float f10 = fArr[8];
        float f11 = f9 + f5;
        float f12 = f7 + f6;
        ArrayList<RectF> arrayList = sCalcKeyRects;
        if (arrayList.size() != 25) {
            return;
        }
        for (int i = 0; i < 5; i++) {
            float f13 = (i * f11) + f3;
            arrayList.get(i).set(f13, f10, f13 + f9, f10 + f7);
        }
        float f14 = f10 + f12;
        for (int i2 = 0; i2 < 7; i2++) {
            float f15 = (i2 * f11) + f3;
            arrayList.get(i2 + 5).set(f15, f14, f15 + f9, f14 + f7);
        }
        float f16 = f14 + f12;
        for (int i3 = 0; i3 < 7; i3++) {
            float f17 = (i3 * f11) + f3;
            arrayList.get(i3 + 12).set(f17, f16, f17 + f9, f16 + f7);
        }
        float f18 = f16 + f12;
        float f19 = f18 + f8;
        arrayList.get(19).set(f3, f18, f3 + f9, f19);
        float f20 = f3 + f11;
        arrayList.get(20).set(f20, f18, f20 + f9, f19);
        float f21 = (2.0f * f11) + f3;
        arrayList.get(21).set(f21, f18, f21 + f9, f19);
        arrayList.get(22).set((3.0f * f11) + f3, f18, (4.0f * f11) + f3 + f9, f19);
        float f22 = (5.0f * f11) + f3;
        arrayList.get(23).set(f22, f18, f22 + f9, f19);
        float f23 = (6.0f * f11) + f3;
        arrayList.get(24).set(f23, f18, f23 + f9, f19);
    }

    private static void applyCalcDisplayRect(float f) {
        float[] fArr = new float[9];
        computeCalcMetrics(f, fArr);
        float f2 = fArr[0];
        float f3 = fArr[1];
        float f4 = fArr[4] + f3;
        sCalcDisplayRect.set(f2, f3, f - f2, f4);
    }

    public static void applyDefaultKeyboardHeight33(Context context, SharedPreferences sharedPreferences) {
        Resources resources;
        DisplayMetrics displayMetrics;
        int i;
        if (context == null || sharedPreferences == null || (resources = context.getResources()) == null || (displayMetrics = resources.getDisplayMetrics()) == null || (i = displayMetrics.heightPixels) <= 0) {
            return;
        }
        sharedPreferences.edit().putInt("V.H", ((i * 33) + 99) / 100).apply();
    }

    public static void applyDefaultSlideTransition(Activity activity) {
        if (activity != null) {
            try {
                int identifier = activity.getResources().getIdentifier("greo_page_transition", "anim", activity.getPackageName());
                if (identifier != 0) {
                    if (Build.VERSION.SDK_INT >= 34) {
                        activity.overrideActivityTransition(0, identifier, 0);
                    }
                    activity.overridePendingTransition(identifier, 0);
                }
            } catch (Throwable th) {
            }
        }
    }

    public static void applyMainOptionOpenTransition(Activity activity) {
        sSaAnimDir = 1;
        if (activity != null) {
            try {
                if (Build.VERSION.SDK_INT >= 34) {
                    activity.overrideActivityTransition(0, 0, 0);
                }
                activity.overridePendingTransition(0, 0);
            } catch (Throwable th) {
            }
        }
    }

    public static void applyResumeSlideIfNeeded(Activity activity) {
        if (sSaAnimDir == 0 || activity == null) {
            return;
        }
        try {
            View viewFindViewById = activity.findViewById(R.id.content);
            if ((viewFindViewById instanceof ViewGroup) && ((ViewGroup) viewFindViewById).getChildCount() > 0) {
                viewFindViewById = ((ViewGroup) viewFindViewById).getChildAt(0);
            }
            applySlideAnimation(activity, viewFindViewById);
        } catch (Throwable th) {
            sSaAnimDir = 0;
        }
    }

    public static void applySlideAnimation(Activity activity, View view) {
        if (sSaAnimDir == 0 || activity == null || view == null) {
            return;
        }
        int i = sSaAnimDir;
        sSaAnimDir = 0;
        ensurePageTransitionConfig(activity);
        float f = activity.getResources().getDisplayMetrics().widthPixels;
        view.animate().cancel();
        if (i <= 0) {
            f = 0.35f * (-f);
        }
        view.setTranslationX(f);
        try {
            ViewTreeObserver viewTreeObserver = (activity.getWindow() == null || activity.getWindow().getDecorView() == null) ? view.getViewTreeObserver() : activity.getWindow().getDecorView().getViewTreeObserver();
            viewTreeObserver.addOnPreDrawListener(new AnonymousClass2(viewTreeObserver, view));
        } catch (Throwable th) {
            view.setTranslationX(0.0f);
        }
    }

    public static void applySystemBars(Activity activity, Palette palette) {
        try {
            ModernKit.applyWindowSystemBars(activity, palette.dark);
            if (activity.getWindow() != null) {
                View decorView = activity.getWindow().getDecorView();
                Object tag = decorView != null ? decorView.getTag(2131335569) : null;
                if (!(tag instanceof Integer) || ((Integer) tag).intValue() != palette.bgPage) {
                    activity.getWindow().setBackgroundDrawable(new ColorDrawable(palette.bgPage));
                    if (decorView != null) {
                        decorView.setTag(2131335569, Integer.valueOf(palette.bgPage));
                    }
                }
                applyWindowSystemBars(activity.getWindow(), palette);
            }
        } catch (Throwable th) {
        }
    }

    private static void applyWindowSystemBars(Window window, Palette palette) {
        View decorView;
        if (window == null) {
            return;
        }
        try {
            window.clearFlags(201326592);
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(palette.bgPage);
            window.setNavigationBarColor(palette.bgPage);
            if (Build.VERSION.SDK_INT < 23 || (decorView = window.getDecorView()) == null) {
                return;
            }
            int systemUiVisibility = decorView.getSystemUiVisibility();
            decorView.setSystemUiVisibility(palette.dark ? systemUiVisibility & (-8193) : systemUiVisibility | 8192);
        } catch (Throwable th) {
        }
    }

    private static EditText attachPreviewInput(Activity activity, LinearLayout linearLayout) {
        EditText editText = new EditText(activity);
        editText.setSingleLine(true);
        editText.setAlpha(0.0f);
        editText.setFocusable(true);
        editText.setFocusableInTouchMode(true);
        editText.setCursorVisible(false);
        editText.setBackgroundColor(0);
        editText.setPadding(0, 0, 0, 0);
        linearLayout.addView(editText, new LinearLayout.LayoutParams(1, 1));
        return editText;
    }

    private static int blendOver(int i, int i2) {
        int i3 = (i >>> 24) & 255;
        if (i3 == 255) {
            return i;
        }
        if (i3 == 0) {
            return i2;
        }
        int i4 = 255 - i3;
        return ((((i & 255) * i3) + ((i2 & 255) * i4)) / 255) | (-16777216) | ((((((i >> 16) & 255) * i3) + (((i2 >> 16) & 255) * i4)) / 255) << 16) | ((((((i >> 8) & 255) * i3) + (((i2 >> 8) & 255) * i4)) / 255) << 8);
    }

    private static int blendRgb(int i, int i2, float f) {
        float f2 = 1.0f - f;
        return Color.rgb(Math.max(0, Math.min(255, Math.round((Color.red(i) * f2) + (Color.red(i2) * f)))), Math.max(0, Math.min(255, Math.round((Color.green(i) * f2) + (Color.green(i2) * f)))), Math.max(0, Math.min(255, Math.round((Color.blue(i) * f2) + (Color.blue(i2) * f)))));
    }

    private static LinearLayout buildCustomPageShell(final Activity activity, Palette palette, String str, LinearLayout[] linearLayoutArr) {
        hideActionBar(activity);
        applySystemBars(activity, palette);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(palette.bgPage);
        linearLayout.setFitsSystemWindows(true);
        if (activity instanceof PreferenceActivity) {
            ListView listView = new ListView(activity);
            listView.setId(R.id.list);
            listView.setVisibility(8);
            linearLayout.addView(listView, new LinearLayout.LayoutParams(0, 0));
        }
        linearLayout.addView(buildTopAppBar(activity, palette, new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda121
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$buildCustomPageShell$78(activity);
            }
        }));
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setFillViewport(true);
        scrollView.setOverScrollMode(1);
        configureAutoHideScrollBar(scrollView);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(0, 0, 0, dp(activity, 32));
        linearLayout2.addView(makeLargePageHeader(activity, palette, str));
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        linearLayoutArr[0] = linearLayout2;
        applySlideAnimation(activity, linearLayout);
        return linearLayout;
    }

    private static View buildEnableBanner(final Activity activity, Palette palette) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(palette.bgCard);
        gradientDrawable.setCornerRadius(dp(activity, 20));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(dp(activity, 16), dp(activity, 14), dp(activity, 16), dp(activity, 14));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(dp(activity, 16), dp(activity, 4), dp(activity, 16), dp(activity, 12));
        linearLayout.setLayoutParams(layoutParams);
        TextView textView = new TextView(activity);
        textView.setText("Enable G'Okeyboard");
        textView.setTextColor(palette.txtPrimary);
        textView.setTextSize(2, 15.0f);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        linearLayout.addView(textView);
        TextView textView2 = new TextView(activity);
        textView2.setText("Enable keyboard in System Settings, then select G'Okeyboard.");
        textView2.setTextColor(palette.txtSecondary);
        textView2.setTextSize(2, 13.0f);
        textView2.setPadding(0, dp(activity, 3), 0, dp(activity, 10));
        linearLayout.addView(textView2);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        Button buttonMakeTonalButton = makeTonalButton(activity, palette, "1. Enable", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda111
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                activity.startActivity(new Intent("android.settings.INPUT_METHOD_SETTINGS"));
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, dp(activity, 38), 1.0f);
        layoutParams2.rightMargin = dp(activity, 8);
        linearLayout2.addView(buttonMakeTonalButton, layoutParams2);
        linearLayout2.addView(makeTonalButton(activity, palette, "2. Select", false, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda112
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$buildEnableBanner$136(activity, view);
            }
        }), new LinearLayout.LayoutParams(0, dp(activity, 38), 1.0f));
        linearLayout.addView(linearLayout2);
        return linearLayout;
    }

    private static View buildFullKeyboardTestCard(final Activity activity, final Palette palette) {
        LinearLayout linearLayoutMakeTonalCard = makeTonalCard(activity, palette);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(activity, 2), 0, 0, dp(activity, 10));
        ImageView imageView = new ImageView(activity);
        imageView.setImageDrawable(new GboardIconDrawable(11, palette.accent, dp(activity, 20)));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(activity, 22), dp(activity, 22));
        layoutParams.rightMargin = dp(activity, 10);
        linearLayout.addView(imageView, layoutParams);
        TextView textView = new TextView(activity);
        textView.setText("Test Keyboard & Autofill");
        textView.setTextColor(palette.txtPrimary);
        textView.setTextSize(2, 15.0f);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        linearLayout.addView(textView);
        linearLayoutMakeTonalCard.addView(linearLayout);
        linearLayoutMakeTonalCard.addView(makeTestEditText(activity, palette, "Type here to test theme & layout...", 1, null, false));
        linearLayoutMakeTonalCard.addView(makeTestEditText(activity, palette, "Email / Username (test Autofill)", 33, Build.VERSION.SDK_INT >= 26 ? "emailAddress" : null, false));
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(palette.inputBg);
        gradientDrawable.setCornerRadius(dp(activity, 14));
        gradientDrawable.setStroke(dp(activity, 1), palette.divider);
        linearLayout2.setBackground(gradientDrawable);
        final EditText editText = new EditText(activity);
        editText.setHint("Password (test Autofill)");
        editText.setHintTextColor(palette.txtSecondary);
        editText.setTextColor(palette.txtPrimary);
        editText.setTextSize(2, 14.0f);
        editText.setInputType(129);
        editText.setMaxLines(1);
        editText.setTransformationMethod(PasswordTransformationMethod.getInstance());
        editText.setImeOptions(6);
        editText.setBackground(null);
        editText.setFocusable(true);
        editText.setFocusableInTouchMode(true);
        editText.setClickable(true);
        editText.setPadding(dp(activity, 14), dp(activity, 11), dp(activity, 6), dp(activity, 11));
        if (Build.VERSION.SDK_INT >= 26) {
            editText.setAutofillHints(new String[]{"password"});
            editText.setImportantForAutofill(1);
        }
        linearLayout2.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final boolean[] zArr = {false};
        final ImageView imageView2 = new ImageView(activity);
        imageView2.setImageDrawable(makeEyeToggleDrawable(activity, palette.txtSecondary, false));
        imageView2.setScaleType(ImageView.ScaleType.CENTER);
        imageView2.setBackground(makeCircularRipple(palette.ripple));
        imageView2.setClickable(true);
        imageView2.setFocusable(true);
        imageView2.setContentDescription("Show password");
        imageView2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda71
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$buildFullKeyboardTestCard$28(zArr, editText, imageView2, activity, palette, view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(activity, 40), dp(activity, 40));
        layoutParams2.rightMargin = dp(activity, 4);
        linearLayout2.addView(imageView2, layoutParams2);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.bottomMargin = 0;
        linearLayout2.setLayoutParams(layoutParams3);
        linearLayoutMakeTonalCard.addView(linearLayout2);
        return linearLayoutMakeTonalCard;
    }

    private static View buildHomeTopBar(final Activity activity, Palette palette) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackgroundColor(palette.bgPage);
        linearLayout.setPadding(dp(activity, 6), dp(activity, 4), dp(activity, 12), dp(activity, 4));
        linearLayout.setMinimumHeight(dp(activity, 56));
        ImageView imageView = new ImageView(activity);
        imageView.setImageDrawable(new GboardIconDrawable(0, palette.txtPrimary, dp(activity, 24)));
        imageView.setScaleType(ImageView.ScaleType.CENTER);
        imageView.setBackground(makeCircularRipple(palette.ripple));
        imageView.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda114
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.finishWithFastSlide(activity);
            }
        });
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48)));
        linearLayout.addView(new View(activity), new LinearLayout.LayoutParams(0, 1, 1.0f));
        ImageView imageView2 = new ImageView(activity);
        imageView2.setImageDrawable(new GboardIconDrawable(11, palette.iconTint, dp(activity, 22)));
        imageView2.setScaleType(ImageView.ScaleType.CENTER);
        imageView2.setBackground(makeCircularRipple(palette.ripple));
        imageView2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda115
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$buildHomeTopBar$133(activity, view);
            }
        });
        linearLayout.addView(imageView2, new LinearLayout.LayoutParams(dp(activity, 44), dp(activity, 44)));
        return linearLayout;
    }

    private static void buildLayoutsTopSection(PreferenceActivity preferenceActivity, LinearLayout linearLayout, SharedPreferences sharedPreferences, boolean z, Palette palette, PreferenceGroup preferenceGroup) {
        linearLayout.addView(buildFullKeyboardTestCard(preferenceActivity, palette));
    }

    private static void buildThemeTopSection(final PreferenceActivity preferenceActivity, LinearLayout linearLayout, SharedPreferences sharedPreferences, boolean z, final Palette palette, final PreferenceGroup preferenceGroup) {
        String str;
        final int intPref = ModernKit.readIntPref(sharedPreferences, ModernKit.PREF_THEME, 5);
        switch (intPref) {
            case ModernKit.THEME_GBOARD_LIGHT /* 0 */:
                str = "Gboard Light";
                break;
            case 1:
                str = "Gboard Dark";
                break;
            case 2:
            case ModernKit.THEME_MATERIAL_YOU /* 4 */:
            default:
                str = "Default";
                break;
            case 3:
                str = "AMOLED Dark";
                break;
            case ModernKit.THEME_GREO_DEFAULT /* 5 */:
                str = "AMOLED Dark (Legacy)";
                break;
            case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                str = "Material You Light";
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                str = "Material You Dark";
                break;
        }
        LinearLayout linearLayoutMakeTonalCard = makeTonalCard(preferenceActivity, palette);
        linearLayoutMakeTonalCard.setPadding(0, dp(preferenceActivity, 6), 0, dp(preferenceActivity, 14));
        linearLayoutMakeTonalCard.addView(makeSubItemRow(preferenceActivity, palette, 8, "Display Theme (Colors)", str, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda41
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$buildThemeTopSection$122(preferenceActivity, palette, intPref, preferenceGroup, view);
            }
        }));
        View view = new View(preferenceActivity);
        view.setBackgroundColor(palette.divider);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(preferenceActivity, 1));
        layoutParams.setMargins(dp(preferenceActivity, 14), dp(preferenceActivity, 6), dp(preferenceActivity, 14), dp(preferenceActivity, 12));
        linearLayoutMakeTonalCard.addView(view, layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(preferenceActivity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(preferenceActivity, 14), 0, dp(preferenceActivity, 14), 0);
        linearLayout2.addView(makeCardTitle(preferenceActivity, palette, "Key Shape"));
        boolean z2 = ModernKit.readIntPref(sharedPreferences, ModernKit.PREF_KEY_SHAPE, 0) != 0;
        LinearLayout linearLayout3 = new LinearLayout(preferenceActivity);
        linearLayout3.setOrientation(0);
        Button buttonMakeChoicePill = makeChoicePill(preferenceActivity, palette, "Square", !z2);
        buttonMakeChoicePill.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda42
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildThemeTopSection$123(preferenceActivity, preferenceGroup, view2);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, dp(preferenceActivity, 42), 1.0f);
        layoutParams2.rightMargin = dp(preferenceActivity, 8);
        linearLayout3.addView(buttonMakeChoicePill, layoutParams2);
        Button buttonMakeChoicePill2 = makeChoicePill(preferenceActivity, palette, "Rounded", z2);
        buttonMakeChoicePill2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda43
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildThemeTopSection$124(preferenceActivity, preferenceGroup, view2);
            }
        });
        linearLayout3.addView(buttonMakeChoicePill2, new LinearLayout.LayoutParams(0, dp(preferenceActivity, 42), 1.0f));
        linearLayout2.addView(linearLayout3);
        linearLayoutMakeTonalCard.addView(linearLayout2);
        linearLayout.addView(linearLayoutMakeTonalCard);
    }

    public static View buildTopAppBar(Activity activity, Palette palette, final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackgroundColor(palette.bgPage);
        linearLayout.setPadding(dp(activity, 6), dp(activity, 4), dp(activity, 16), dp(activity, 4));
        linearLayout.setMinimumHeight(dp(activity, 56));
        ImageView imageView = new ImageView(activity);
        imageView.setImageDrawable(new GboardIconDrawable(0, palette.txtPrimary, dp(activity, 24)));
        imageView.setScaleType(ImageView.ScaleType.CENTER);
        imageView.setBackground(makeCircularRipple(palette.ripple));
        imageView.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda25
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$buildTopAppBar$134(runnable, view);
            }
        });
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48)));
        return linearLayout;
    }

    public static void closeCalculator() {
        CalcEngine.close();
    }

    private static double colorLuminance(int i) {
        return (((((double) Color.red(i)) * 0.299d) + (((double) Color.green(i)) * 0.587d)) + (((double) Color.blue(i)) * 0.114d)) / 255.0d;
    }

    private static void commitCalcOutput() {
        InputConnection currentInputConnection;
        String str = (sCalcResult.isEmpty() || "Error".equals(sCalcResult)) ? sCalcExpr : sCalcResult;
        if (str == null || str.isEmpty()) {
            return;
        }
        try {
            if (M.i == null || (currentInputConnection = M.i.getCurrentInputConnection()) == null) {
                return;
            }
            currentInputConnection.commitText(str, 1);
        } catch (Throwable th) {
        }
    }

    private static void computeCalcMetrics(float f, float[] fArr) {
        float fMax = Math.max(1.0f, sCalcAvailH);
        int i = 10;
        int i2 = 10;
        int i3 = 10;
        int i4 = 40;
        K k = M.k;
        if (k != null) {
            i = k.gw;
            i2 = k.gh;
            i3 = k.pd;
            i4 = k.th1;
        }
        V v = M.v;
        int i5 = v != null ? v.brh : 40;
        if (i < 0) {
            i = 0;
        }
        if (i2 < 0) {
            i2 = 0;
        }
        if (i3 < 0) {
            i3 = 0;
        }
        float f2 = (i * f) / 1000.0f;
        float f3 = (i2 * fMax) / 1000.0f;
        float f4 = i3;
        float f5 = (f2 / 2.0f) + (0.015f * f) + ((f * f4) / 2000.0f);
        float f6 = ((f4 * fMax) / 2000.0f) + (f3 / 2.0f);
        float fMax2 = Math.max(1.0f, (fMax - (f6 * 2.0f)) - (f3 * 4.0f));
        float f7 = fMax2 / 5.0f;
        float fMax3 = Math.max(24.0f, ((i4 + 10) * f7) / 50.0f);
        float fMax4 = Math.max(24.0f, ((i5 + 30) * f7) / 70.0f);
        float f8 = 0.65f * fMax2;
        float f9 = fMax3 + fMax4;
        if (f9 > f8) {
            float f10 = f8 / f9;
            fMax3 *= f10;
            fMax4 *= f10;
        }
        float fMax5 = Math.max(1.0f, ((fMax2 - fMax3) - fMax4) / 3.0f);
        float fMax6 = Math.max(1.0f, ((f - (2.0f * f5)) - (6.0f * f2)) / 7.0f);
        fArr[0] = f5;
        fArr[1] = f6;
        fArr[2] = f2;
        fArr[3] = f3;
        fArr[4] = fMax3;
        fArr[5] = fMax5;
        fArr[6] = fMax4;
        fArr[7] = fMax6;
        fArr[8] = f6 + fMax3 + f3;
    }

    public static void configureAutoHideScrollBar(final ScrollView scrollView) {
        if (scrollView == null) {
            return;
        }
        scrollView.setScrollbarFadingEnabled(true);
        scrollView.setScrollBarDefaultDelayBeforeFade(250);
        scrollView.setScrollBarFadeDuration(200);
        scrollView.setVerticalScrollBarEnabled(false);
        final Runnable[] runnableArr = {new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda144
            @Override // java.lang.Runnable
            public final void run() {
                scrollView.setVerticalScrollBarEnabled(false);
            }
        }};
        scrollView.setOnTouchListener(new View.OnTouchListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda145
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return GOKSettingsUI.lambda$configureAutoHideScrollBar$26(scrollView, runnableArr, view, motionEvent);
            }
        });
        if (Build.VERSION.SDK_INT >= 23) {
            scrollView.setOnScrollChangeListener(new View.OnScrollChangeListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda146
                @Override // android.view.View.OnScrollChangeListener
                public final void onScrollChange(View view, int i, int i2, int i3, int i4) {
                    GOKSettingsUI.lambda$configureAutoHideScrollBar$27(scrollView, runnableArr, view, i, i2, i3, i4);
                }
            });
        }
    }

    private static M3SliderView createM3Slider(Activity activity, final Palette palette, int i, final int i2, int i3, final Runnable runnable, final StyleIntConsumer styleIntConsumer) {
        final int iMax = Math.max(1, i3 - i2);
        final boolean[] zArr = {false};
        final float f = activity.getResources().getDisplayMetrics().density;
        final int i4 = palette.dark ? -13223614 : -2301205;
        final Paint paint = new Paint(1);
        final RectF rectF = new RectF();
        final RectF rectF2 = new RectF();
        final RectF rectF3 = new RectF();
        final M3SliderView m3SliderView = new M3SliderView(activity, i, i2, i3) { // from class: kl.ime.go.GOKSettingsUI.4
            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                int width = getWidth();
                int height = getHeight();
                if (width <= 0 || height <= 0) {
                    return;
                }
                float f2 = f * 6.0f;
                float f3 = (f * 12.0f) / 2.0f;
                float f4 = height / 2.0f;
                float fMax = Math.max(f2 + 1.0f, width - f2);
                float f5 = fMax - f2;
                float f6 = (this.val - this.min) / iMax;
                if (f6 < 0.0f) {
                    f6 = 0.0f;
                }
                float f7 = ((f6 <= 1.0f ? f6 : 1.0f) * f5) + f2;
                float f8 = (zArr[0] ? 5.5f : 4.0f) * f;
                float f9 = (zArr[0] ? 30.0f : 26.0f) * f;
                float f10 = f * 5.0f;
                float f11 = f8 / 2.0f;
                float f12 = f7 - f11;
                float f13 = f12 - f10;
                if (f13 > (f * 2.0f) + f2) {
                    paint.setColor(palette.accent);
                    rectF.set(f2, f4 - f3, f13, f4 + f3);
                    canvas.drawRoundRect(rectF, f3, f3, paint);
                }
                float f14 = f7 + f11;
                float f15 = f10 + f14;
                float f16 = fMax - f15;
                if (f16 > f * 2.0f) {
                    paint.setColor(i4);
                    rectF2.set(f15, f4 - f3, fMax, f4 + f3);
                    canvas.drawRoundRect(rectF2, f3, f3, paint);
                    if (f16 > f * 10.0f) {
                        paint.setColor(palette.accent);
                        canvas.drawCircle(fMax - f3, f4, f * 2.0f, paint);
                    }
                }
                paint.setColor(palette.accent);
                float f17 = f9 / 2.0f;
                rectF3.set(f12, f4 - f17, f14, f4 + f17);
                canvas.drawRoundRect(rectF3, f11, f11, paint);
            }
        };
        m3SliderView.setOnTouchListener(new View.OnTouchListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda23
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return GOKSettingsUI.lambda$createM3Slider$115(f, i2, iMax, zArr, runnable, m3SliderView, styleIntConsumer, view, motionEvent);
            }
        });
        return m3SliderView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void delegatePrefClick(final PreferenceActivity preferenceActivity, Preference preference, boolean z) {
        String string;
        String string2;
        if (preferenceActivity == null || preference == null) {
            return;
        }
        boolean z2 = preference instanceof ListPreference;
        String string3 = M.N;
        if (z2) {
            final ListPreference listPreference = (ListPreference) preference;
            CharSequence[] entries = listPreference.getEntries();
            final CharSequence[] entryValues = listPreference.getEntryValues();
            if (entries != null && entryValues != null && entries.length == entryValues.length && entries.length > 0) {
                final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(preferenceActivity);
                String string4 = !TextUtils.isEmpty(listPreference.getKey()) ? defaultSharedPreferences.getString(listPreference.getKey(), listPreference.getValue()) : listPreference.getValue();
                String[] strArr = new String[entries.length];
                int i = -1;
                for (int i2 = 0; i2 < entries.length; i2++) {
                    strArr[i2] = entries[i2] != null ? entries[i2].toString() : M.N;
                    if (string4 != null && entryValues[i2] != null && string4.equals(entryValues[i2].toString())) {
                        i = i2;
                    }
                }
                Palette paletteOf = Palette.of(preferenceActivity, z);
                if (listPreference.getDialogTitle() != null) {
                    string2 = listPreference.getDialogTitle().toString();
                } else {
                    if (listPreference.getTitle() != null) {
                        string3 = listPreference.getTitle().toString();
                    }
                    string2 = string3;
                }
                showAlphaChoiceDialog(preferenceActivity, paletteOf, string2, strArr, i, new IntPickCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda138
                    @Override // kl.ime.go.GOKSettingsUI.IntPickCallback
                    public final void onPick(int i3) {
                        GOKSettingsUI.lambda$delegatePrefClick$130(entryValues, listPreference, defaultSharedPreferences, preferenceActivity, i3);
                    }
                });
                return;
            }
        }
        if (!(preference instanceof EditTextPreference)) {
            if (!TextUtils.isEmpty(preference.getKey())) {
                PreferenceManager.getDefaultSharedPreferences(preferenceActivity).contains(preference.getKey());
            }
            ModernKit.handleModernPreferenceClick(preferenceActivity, preference, new Button(preferenceActivity), z, ModernKit.getAppBgPage(preferenceActivity, z), ModernKit.getAppBgCard(preferenceActivity, z), ModernKit.getAppTxtPrimary(preferenceActivity, z), ModernKit.getAppTxtSecondary(preferenceActivity, z), ModernKit.getAppPillBg(preferenceActivity, z), ModernKit.getAppPillFg(preferenceActivity, z), ModernKit.getAppDivider(preferenceActivity, z));
            return;
        }
        final EditTextPreference editTextPreference = (EditTextPreference) preference;
        final SharedPreferences defaultSharedPreferences2 = PreferenceManager.getDefaultSharedPreferences(preferenceActivity);
        String string5 = !TextUtils.isEmpty(editTextPreference.getKey()) ? defaultSharedPreferences2.getString(editTextPreference.getKey(), editTextPreference.getText()) : editTextPreference.getText();
        if (string5 == null) {
            string5 = M.N;
        }
        Palette paletteOf2 = Palette.of(preferenceActivity, z);
        LinearLayout linearLayout = new LinearLayout(preferenceActivity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(preferenceActivity, 20), dp(preferenceActivity, 6), dp(preferenceActivity, 20), dp(preferenceActivity, 10));
        final EditText editText = new EditText(preferenceActivity);
        editText.setText(string5);
        editText.setSelection(string5.length());
        editText.setTextColor(paletteOf2.txtPrimary);
        editText.setHintTextColor(paletteOf2.txtSecondary);
        editText.setTextSize(2, 15.0f);
        editText.setPadding(dp(preferenceActivity, 14), dp(preferenceActivity, 12), dp(preferenceActivity, 14), dp(preferenceActivity, 12));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(paletteOf2.inputBg);
        gradientDrawable.setCornerRadius(dp(preferenceActivity, 14));
        gradientDrawable.setStroke(dp(preferenceActivity, 1), paletteOf2.divider);
        editText.setBackground(gradientDrawable);
        linearLayout.addView(editText, new LinearLayout.LayoutParams(-1, -2));
        if (editTextPreference.getDialogTitle() != null) {
            string = editTextPreference.getDialogTitle().toString();
        } else {
            if (editTextPreference.getTitle() != null) {
                string3 = editTextPreference.getTitle().toString();
            }
            string = string3;
        }
        showCompactModalDialog(preferenceActivity, paletteOf2, string, linearLayout, "Save", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda139
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$delegatePrefClick$131(editText, editTextPreference, defaultSharedPreferences2, preferenceActivity);
            }
        }, "Cancel");
    }

    public static int dp(Context context, int i) {
        return ModernKit.dp(context, i);
    }

    public static void drawCalculator(Canvas canvas, int i, int i2, int i3, Object obj) {
        int i4;
        int i5;
        String str;
        float fMax;
        TextPaint textPaint;
        String str2;
        int i6;
        int i7;
        int i8;
        int iBlendOver;
        float f;
        if (canvas == null || i <= 0 || i2 <= 0) {
            return;
        }
        int iMax = Math.max(1, i2 - i3);
        canvas.save();
        float f2 = i3;
        float f3 = i;
        canvas.clipRect(0.0f, f2, f3, i2);
        canvas.translate(0.0f, f2);
        Context context = M.i != null ? M.i : sAppContext;
        if (context == null) {
            canvas.restore();
            return;
        }
        boolean z = (context.getResources().getConfiguration().uiMode & 48) == 32;
        try {
            z = PreferenceManager.getDefaultSharedPreferences(context).getBoolean("S.dk", z);
            while (true) {
                if (str2.length() <= 3 || textPaint.measureText(str2 + str) <= fMax) {
                    break;
                } else {
                    str2 = "…" + str2.substring(2);
                }
            }
        } catch (Throwable th) {
        }
        Palette palette = new Palette(context, z);
        float f4 = context.getResources().getDisplayMetrics().density;
        int iBlendOver2 = palette.bgPage;
        int i9 = palette.bgCard;
        int i10 = palette.txtPrimary;
        if (M.v == null || M.v.co == null || M.v.co.length < 7) {
            i4 = i9;
            i5 = i10;
        } else {
            int i11 = M.v.co[0];
            if ((i11 >>> 24) >= 64) {
                iBlendOver2 = blendOver(i11, z ? -15592682 : -855051);
            }
            boolean zIsColorDark = isColorDark(iBlendOver2);
            int i12 = M.v.co[1];
            int iBlendOver3 = (i12 >>> 24) >= 24 ? blendOver(i12, iBlendOver2) : blendOver(zIsColorDark ? 587202559 : 335544320, iBlendOver2);
            int i13 = M.v.co[2];
            if ((i13 >>> 24) >= 64) {
                i4 = iBlendOver3;
                i5 = i13 | (-16777216);
            } else {
                i4 = iBlendOver3;
                i5 = zIsColorDark ? -1 : -14737633;
            }
        }
        boolean zIsColorDark2 = isColorDark(iBlendOver2);
        int i14 = 16777215 & i5;
        int i15 = i14 | (-1610612736);
        int i16 = 637534208 | i14;
        int iBlendOver4 = blendOver(zIsColorDark2 ? 822083583 : 570425344, i4);
        int iBlendOver5 = blendOver(zIsColorDark2 ? 385875967 : 234881024, i4);
        int i17 = palette.accent;
        Paint paint = new Paint(1);
        paint.setColor(iBlendOver2);
        float f5 = iMax;
        int i18 = i5;
        canvas.drawRect(0.0f, 0.0f, f3, f5, paint);
        float fMax2 = Math.max(1.0f, f5 - (((((M.v != null ? M.v.bm : 0) + (Build.VERSION.SDK_INT >= 35 ? 30 : 0)) * 80.0f) * ((M.dm == null || M.dm.densityDpi <= 0) ? context.getResources().getDisplayMetrics().densityDpi : M.dm.densityDpi)) / 24000.0f));
        sCalcAvailH = fMax2;
        float f6 = f4 * 4.5f;
        float calcCornerRadiusPx = getCalcCornerRadiusPx(f4);
        float f7 = f6 * 2.0f;
        float fMax3 = Math.max(24.0f, ((fMax2 - f7) - (f6 * 4.0f)) / 5.0f);
        float f8 = ((f3 - f7) - (f6 * 6.0f)) / 7.0f;
        float f9 = f3 - f6;
        float f10 = f6 + fMax3;
        sCalcDisplayRect.set(f6, f6, f9, f10);
        applyCalcDisplayRect(i);
        int iBlendOver6 = blendOver(zIsColorDark2 ? 419430399 : 134217728, i4);
        if (sCalcPressedIdx == -2) {
            iBlendOver6 = iBlendOver4;
        }
        Paint paint2 = paint;
        paint2.setColor(iBlendOver6);
        canvas.drawRoundRect(sCalcDisplayRect, calcCornerRadiusPx, calcCornerRadiusPx, paint2);
        Paint paint3 = new Paint(1);
        paint3.setStyle(Paint.Style.STROKE);
        paint3.setStrokeWidth(Math.max(1.0f, 0.8f * f4));
        paint3.setColor(i16);
        canvas.drawRoundRect(sCalcDisplayRect, calcCornerRadiusPx, calcCornerRadiusPx, paint3);
        TextPaint textPaint2 = new TextPaint(1);
        textPaint2.setColor(i15);
        float fMin = Math.min(f4 * 11.0f, 0.25f * fMax3);
        float calcFontScale = getCalcFontScale(true);
        textPaint2.setTextSize(fMin * calcFontScale);
        textPaint2.setTextAlign(Paint.Align.LEFT);
        Paint.FontMetrics fontMetrics = textPaint2.getFontMetrics();
        float f11 = f6 + f10;
        float f12 = f11 * 0.5f;
        float f13 = f12 - ((fontMetrics.ascent + fontMetrics.descent) * 0.5f);
        float f14 = 10.0f * f4;
        canvas.drawText("Calculator", f6 + f14, f13, textPaint2);
        String strReplace = sCalcExpr.isEmpty() ? "0" : sCalcExpr.replace('*', (char) 215).replace('/', (char) 247);
        boolean z2 = (sCalcExpr.isEmpty() || sCalcResult.isEmpty()) ? false : true;
        str = z2 ? " = " + sCalcResult : M.N;
        String str3 = strReplace + str;
        String str4 = strReplace;
        fMax = Math.max(40.0f, (f9 - f6) - (82.0f * f4));
        int i19 = i4;
        textPaint = new TextPaint(1);
        textPaint.setTypeface(Typeface.create("sans-serif-medium", 0));
        textPaint.setTextAlign(Paint.Align.RIGHT);
        float fMin2 = Math.min(20.0f * f4, 0.46f * fMax3) * getCalcFontScale(false);
        textPaint.setTextSize(fMin2);
        while (fMin2 > calcFontScale && textPaint.measureText(str3) > fMax) {
            fMin2 -= f4 * 1.0f;
            textPaint.setTextSize(fMin2);
        }
        str2 = str4;
        Paint.FontMetrics fontMetrics2 = textPaint.getFontMetrics();
        float f15 = f12 - ((fontMetrics2.ascent + fontMetrics2.descent) * 0.5f);
        float f16 = f9 - f14;
        if (z2) {
            TextPaint textPaint3 = new TextPaint(textPaint);
            textPaint3.setColor("Error".equals(sCalcResult) ? zIsColorDark2 ? -30080 : -3790808 : i17);
            textPaint3.setTypeface(Typeface.create("sans-serif-medium", 1));
            float fMeasureText = textPaint3.measureText(str);
            canvas.drawText(str, f16, f15, textPaint3);
            i7 = i18;
            textPaint.setColor(i7);
            canvas.drawText(str2, f16 - fMeasureText, f15, textPaint);
        } else {
            i7 = i18;
            textPaint.setColor(sCalcExpr.isEmpty() ? i15 : i7);
            canvas.drawText(str2, f16, f15, textPaint);
        }
        sCalcKeyRects.clear();
        sCalcKeyIds.clear();
        String[][] strArr = {new String[]{"√", "%", "1", "2", "3", M.N, M.N}, new String[]{"-", "*", "4", "5", "6", "(", ")"}, new String[]{"/", "+", "7", "8", "9", "±", "C"}};
        int i20 = 0;
        for (i6 = 3; i20 < i6; i6 = 3) {
            float f17 = f11 + (i20 * f10);
            float f18 = f17 + fMax3;
            for (int i21 = 0; i21 < 7; i21++) {
                String str5 = strArr[i20][i21];
                if (!str5.isEmpty()) {
                    float f19 = f6 + (i21 * (f8 + f6));
                    sCalcKeyRects.add(new RectF(f19, f17, f19 + f8, f18));
                    sCalcKeyIds.add(str5);
                }
            }
            i20++;
        }
        float f20 = f11 + (f10 * 3.0f);
        float f21 = f20 + fMax3;
        float f22 = f6 + f8;
        sCalcKeyRects.add(new RectF(f6, f20, f22, f21));
        sCalcKeyIds.add("←");
        float f23 = f6 + f22;
        sCalcKeyRects.add(new RectF(f23, f20, f23 + f8, f21));
        sCalcKeyIds.add(",");
        float f24 = (2.0f * f22) + f6;
        sCalcKeyRects.add(new RectF(f24, f20, f24 + f8, f21));
        sCalcKeyIds.add("0");
        sCalcKeyRects.add(new RectF((3.0f * f22) + f6, f20, f6 + (4.0f * f22) + f8, f21));
        String str6 = "Insert";
        sCalcKeyIds.add("Insert");
        float f25 = f6 + (5.0f * f22);
        sCalcKeyRects.add(new RectF(f25, f20, f25 + f8, f21));
        sCalcKeyIds.add(".");
        float f26 = f6 + (f22 * 6.0f);
        sCalcKeyRects.add(new RectF(f26, f20, f8 + f26, f21));
        sCalcKeyIds.add("⌫");
        applyCalcAppLayout(i, f4);
        TextPaint textPaint4 = new TextPaint(1);
        textPaint4.setTextAlign(Paint.Align.CENTER);
        textPaint4.setTypeface(Typeface.create("sans-serif", 0));
        float fMin3 = Math.min(22.0f * f4, 0.48f * fMax3);
        float fMin4 = Math.min(18.5f * f4, 0.42f * fMax3);
        float fMin5 = Math.min(f4 * 14.0f, fMax3 * 0.33f);
        int i22 = 0;
        while (i22 < sCalcKeyRects.size()) {
            RectF rectF = sCalcKeyRects.get(i22);
            String str7 = sCalcKeyIds.get(i22);
            boolean z3 = sCalcPressedIdx == i22;
            boolean zEquals = str6.equals(str7);
            boolean z4 = str7.length() == 1 && ((str7.charAt(0) >= '0' && str7.charAt(0) <= '9') || str7.charAt(0) == '.' || str7.charAt(0) == ',');
            if (!zEquals) {
                i8 = i19;
                iBlendOver = z4 ? z3 ? iBlendOver4 : i8 : z3 ? iBlendOver4 : iBlendOver5;
            } else if (z3) {
                iBlendOver = iBlendOver4;
                i8 = i19;
            } else {
                i8 = i19;
                iBlendOver = blendOver(zIsColorDark2 ? 620756991 : 402653184, i8);
            }
            Paint paint4 = paint2;
            paint4.setColor(iBlendOver);
            float f27 = calcCornerRadiusPx;
            canvas.drawRoundRect(rectF, f27, f27, paint4);
            int i23 = i8;
            if ("⌫".equals(str7)) {
                float fCenterX = rectF.centerX();
                float fCenterY = rectF.centerY();
                float fMin6 = Math.min(rectF.width(), rectF.height()) / 42.0f;
                Path path = new Path();
                path.moveTo(fCenterX - (fMin6 * 11.0f), fCenterY);
                float f28 = fCenterX - (fMin6 * 4.5f);
                float f29 = fMin6 * 0.0f;
                f = fMin3;
                float f30 = fCenterY - f29;
                path.lineTo(f28, f30);
                float f31 = fCenterX + (10.5f * fMin6);
                path.lineTo(f31, f30);
                float f32 = fCenterY + f29;
                path.lineTo(f31, f32);
                path.lineTo(f28, f32);
                path.close();
                Paint paint5 = new Paint(1);
                paint5.setStyle(Paint.Style.FILL);
                paint5.setColor(i7);
                canvas.drawPath(path, paint5);
                Paint paint6 = new Paint(1);
                paint6.setStyle(Paint.Style.STROKE);
                paint6.setStrokeWidth(Math.max(1.5f, 2.2f * fMin6));
                paint6.setStrokeCap(Paint.Cap.ROUND);
                paint6.setColor(iBlendOver);
                float f33 = fCenterX + (2.5f * fMin6);
                float f34 = fMin6 * 3.2f;
                float f35 = f33 - f34;
                float f36 = fCenterY - f34;
                float f37 = f33 + f34;
                float f38 = fCenterY + f34;
                canvas.drawLine(f35, f36, f37, f38, paint6);
                canvas.drawLine(f37, f36, f35, f38, paint6);
            } else {
                f = fMin3;
                if ("*".equals(str7)) {
                    str7 = "×";
                } else if ("/".equals(str7)) {
                    str7 = "÷";
                }
                textPaint4.setColor(i7);
                textPaint4.setTextSize((zEquals ? fMin5 : z4 ? f : fMin4) * getCalcFontScale(false));
                Paint.FontMetrics fontMetrics3 = textPaint4.getFontMetrics();
                canvas.drawText(str7, rectF.centerX(), rectF.centerY() - ((fontMetrics3.ascent + fontMetrics3.descent) * 0.5f), textPaint4);
            }
            i22++;
            fMin3 = f;
            str6 = str6;
            paint2 = paint4;
            i19 = i23;
            calcCornerRadiusPx = f27;
        }
        canvas.restore();
    }

    /* JADX WARN: Code duplicated, block: B:102:0x021f  */
    /* JADX WARN: Code duplicated, block: B:103:0x023e  */
    /* JADX WARN: Code duplicated, block: B:114:0x0286  */
    /* JADX WARN: Code duplicated, block: B:116:0x0289  */
    /* JADX WARN: Code duplicated, block: B:117:0x0295  */
    /* JADX WARN: Code duplicated, block: B:120:0x029b  */
    /* JADX WARN: Code duplicated, block: B:121:0x029e  */
    /* JADX WARN: Code duplicated, block: B:124:0x02a6  */
    /* JADX WARN: Code duplicated, block: B:126:0x02c5  */
    /* JADX WARN: Code duplicated, block: B:127:0x02d9  */
    /* JADX WARN: Code duplicated, block: B:129:0x02e1  */
    /* JADX WARN: Code duplicated, block: B:130:0x02e4  */
    /* JADX WARN: Code duplicated, block: B:133:0x02ec  */
    /* JADX WARN: Code duplicated, block: B:134:0x02ef  */
    /* JADX WARN: Code duplicated, block: B:141:0x0312  */
    /* JADX WARN: Code duplicated, block: B:146:0x0322  */
    /* JADX WARN: Code duplicated, block: B:153:0x0337  */
    /* JADX WARN: Code duplicated, block: B:154:0x033a  */
    /* JADX WARN: Code duplicated, block: B:157:0x034e  */
    /* JADX WARN: Code duplicated, block: B:163:0x035b  */
    /* JADX WARN: Code duplicated, block: B:172:0x0283 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:176:0x0277 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:0x015d  */
    /* JADX WARN: Code duplicated, block: B:66:0x0162  */
    /* JADX WARN: Code duplicated, block: B:67:0x0168  */
    /* JADX WARN: Code duplicated, block: B:69:0x016c  */
    /* JADX WARN: Code duplicated, block: B:90:0x01be  */
    /* JADX WARN: Code duplicated, block: B:93:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:94:0x01e0  */
    /* JADX WARN: Code duplicated, block: B:96:0x0204  */
    /* JADX WARN: Code duplicated, block: B:98:0x020a  */
    /* JADX WARN: Code duplicated, block: B:99:0x020f  */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Not found exit edge by exit block: B:71:0x0186
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.checkLoopExits(LoopRegionMaker.java:272)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeLoopRegion(LoopRegionMaker.java:237)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:80)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:117)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:117)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    public static int drawExpandedSuggestions(java.lang.Object r42, android.graphics.Canvas r43, int r44, int r45, int r46, float r47, int r48, float r49, int r50, int r51) {
        /*
            Method dump skipped, instruction units count: 962
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: kl.ime.go.GOKSettingsUI.drawExpandedSuggestions(java.lang.Object, android.graphics.Canvas, int, int, int, float, int, float, int, int):int");
    }

    public static void drawNonPopupClipboard(Canvas canvas, int i, int i2, int i3, Object obj) {
        CM cm;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        float f;
        Canvas canvas2;
        Paint paint;
        Paint paint2;
        Paint paint3;
        Paint paint4;
        int i9;
        int i10;
        int iBlendOver;
        if (canvas == null || i <= 0 || i2 <= 0 || !(obj instanceof C) || (cm = ((C) obj).cm) == null) {
            return;
        }
        int i11 = i3 < 0 ? 0 : i3;
        int iMax = M.v != null ? Math.max(i11, M.v.osY()) : i11;
        if (M.v != null) {
            i4 = M.v.bm + (Build.VERSION.SDK_INT >= 35 ? 30 : 0);
        } else {
            i4 = 0;
        }
        try {
            i5 = (M.i != null ? M.i : sAppContext).getResources().getDisplayMetrics().densityDpi;
        } catch (Throwable th) {
            i5 = 160;
        }
        int i12 = i2 - iMax;
        int iMax2 = Math.max(1, i12 - (((i4 * 80) * i5) / 24000));
        canvas.save();
        float f2 = i;
        canvas.clipRect(0.0f, i11, f2, i2);
        canvas.translate(0.0f, iMax);
        Context context = M.i != null ? M.i : sAppContext;
        if (context == null) {
            canvas.restore();
            return;
        }
        boolean z = (context.getResources().getConfiguration().uiMode & 48) == 32;
        try {
            z = PreferenceManager.getDefaultSharedPreferences(context).getBoolean("S.dk", z);
        } catch (Throwable th2) {
        }
        Palette palette = new Palette(context, z);
        float f3 = context.getResources().getDisplayMetrics().density;
        int iBlendOver2 = palette.bgPage;
        int i13 = palette.bgCard;
        int i14 = palette.txtPrimary;
        if (M.v == null || M.v.co == null || M.v.co.length < 7) {
            i6 = iBlendOver2;
            i7 = i13;
        } else {
            int i15 = M.v.co[0];
            if ((i15 >>> 24) >= 64) {
                iBlendOver2 = blendOver(i15, z ? -15592682 : -855051);
            }
            boolean zIsColorDark = isColorDark(iBlendOver2);
            int i16 = M.v.co[1];
            if ((i16 >>> 24) >= 24) {
                iBlendOver = blendOver(i16, iBlendOver2);
            } else {
                iBlendOver = blendOver(zIsColorDark ? 587202559 : 335544320, iBlendOver2);
            }
            int i17 = M.v.co[2];
            if ((i17 >>> 24) >= 64) {
                i14 = (-16777216) | i17;
                i6 = iBlendOver2;
                i7 = iBlendOver;
            } else {
                i14 = zIsColorDark ? -1 : -14737633;
                i6 = iBlendOver2;
                i7 = iBlendOver;
            }
        }
        boolean zIsColorDark2 = isColorDark(i6);
        int i18 = 16777215 & i14;
        int i19 = i18 | (-1476395008);
        int i20 = 603979776 | i18;
        int iBlendOver3 = blendOver(zIsColorDark2 ? 687865855 : 536870912, i7);
        float f4 = 13.0f * f3;
        int size = cm.l != null ? cm.l.size() : 0;
        if (size != sCbLastCount) {
            sCbLastCount = size;
            if (sCbScrollY < 0.0f) {
                sCbScrollY = 0.0f;
            }
        }
        Paint paint5 = new Paint(1);
        paint5.setColor(i6);
        int i21 = i7;
        int i22 = i6;
        canvas.drawRect(0.0f, -(iMax - i11), f2, i12, paint5);
        float f5 = f3 * 42.0f;
        float clipboardPaddingPx = getClipboardPaddingPx(f3);
        float f6 = f5 + (20.0f * f3);
        sCbCardRects.clear();
        canvas.save();
        float f7 = iMax2;
        canvas.clipRect(0.0f, f6, f2, f7);
        float f8 = 8.0f * f3;
        float f9 = f2 - (clipboardPaddingPx * 2.0f);
        float f10 = (f9 - f8) / 2.0f;
        float f11 = 6.0f * f3;
        float f12 = f8 * 2.0f;
        float fMax = Math.max(42.0f, f10 - f12);
        Paint paint6 = paint5;
        float fMax2 = Math.max(42.0f, f9 - f12);
        float fMax3 = Math.max(1.0f, f7 - f6);
        if (size == 0) {
            sCbMaxScroll = 0.0f;
            sCbScrollY = 0.0f;
            TextPaint textPaint = new TextPaint(1);
            textPaint.setColor(i19);
            textPaint.setTextSize(f4);
            textPaint.setTextAlign(Paint.Align.CENTER);
            canvas.drawText("No copied items in clipboard", f2 / 2.0f, (fMax3 * 0.45f) + f6, textPaint);
            i8 = i19;
            f = f6;
            canvas2 = canvas;
            paint = paint6;
        } else {
            i8 = i19;
            TextPaint textPaint2 = new TextPaint(1);
            textPaint2.setColor(i14);
            textPaint2.setTextSize(f4);
            Paint paint7 = new Paint(1);
            paint7.setStyle(Paint.Style.STROKE);
            paint7.setStrokeWidth(Math.max(1.0f, 0.8f * f3));
            paint7.setColor(i20);
            String[] strArr = new String[size];
            StaticLayout[] staticLayoutArr = new StaticLayout[size];
            boolean[] zArr = new boolean[size];
            Paint paint8 = paint7;
            float[] fArr = new float[size];
            int i23 = 0;
            while (i23 < size) {
                float f13 = f6;
                String clipText = getClipText(cm.l.get(i23));
                if (clipText.isEmpty()) {
                    clipText = "(empty)";
                }
                CM cm2 = cm;
                float f14 = fMax3;
                if (clipText.length() > 300) {
                    clipText = clipText.substring(0, 300) + "...";
                }
                strArr[i23] = clipText;
                int i24 = (int) fMax;
                float f15 = fMax;
                if (StaticLayout.Builder.obtain(clipText, 0, clipText.length(), textPaint2, i24).setAlignment(Layout.Alignment.ALIGN_NORMAL).setMaxLines(4).build().getLineCount() > 2) {
                    zArr[i23] = true;
                    StaticLayout staticLayoutBuild = StaticLayout.Builder.obtain(clipText, 0, clipText.length(), textPaint2, (int) fMax2).setAlignment(Layout.Alignment.ALIGN_NORMAL).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).build();
                    staticLayoutArr[i23] = staticLayoutBuild;
                    fArr[i23] = Math.max(f5, staticLayoutBuild.getHeight() + (f11 * 2.0f));
                } else {
                    zArr[i23] = false;
                    StaticLayout staticLayoutBuild2 = StaticLayout.Builder.obtain(clipText, 0, clipText.length(), textPaint2, i24).setAlignment(Layout.Alignment.ALIGN_NORMAL).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).build();
                    staticLayoutArr[i23] = staticLayoutBuild2;
                    fArr[i23] = Math.max(f5, staticLayoutBuild2.getHeight() + (f11 * 2.0f));
                }
                i23++;
                f6 = f13;
                cm = cm2;
                fMax3 = f14;
                fMax = f15;
            }
            f = f6;
            float f16 = fMax3;
            float f17 = 0.0f;
            int i25 = 0;
            while (i25 < size) {
                if (zArr[i25]) {
                    float f18 = fArr[i25];
                    sCbCardRects.add(new RectF(clipboardPaddingPx, f17, clipboardPaddingPx + f9, f17 + f18));
                    f17 += f18 + f8;
                    i25++;
                } else {
                    int i26 = i25 + 1;
                    if (i26 >= size || zArr[i26]) {
                        float f19 = fArr[i25];
                        sCbCardRects.add(new RectF(clipboardPaddingPx, f17, clipboardPaddingPx + f10, f17 + f19));
                        f17 += f19 + f8;
                        i25 = i26;
                    } else {
                        float fMax4 = Math.max(fArr[i25], fArr[i26]);
                        float f20 = clipboardPaddingPx + f10;
                        float f21 = f17 + fMax4;
                        sCbCardRects.add(new RectF(clipboardPaddingPx, f17, f20, f21));
                        sCbCardRects.add(new RectF(f20 + f8, f17, clipboardPaddingPx + (f10 * 2.0f) + f8, f21));
                        f17 += fMax4 + f8;
                        i25 += 2;
                    }
                }
            }
            sCbMaxScroll = Math.max(0.0f, (Math.max(0.0f, f17 - f8) + (f3 * 12.0f)) - f16);
            if (sCbScrollY > sCbMaxScroll) {
                sCbScrollY = sCbMaxScroll;
            }
            if (sCbScrollY < 0.0f) {
                sCbScrollY = 0.0f;
            }
            int i27 = 0;
            while (i27 < size) {
                RectF rectF = sCbCardRects.get(i27);
                float f22 = (f + rectF.top) - sCbScrollY;
                float f23 = (f + rectF.bottom) - sCbScrollY;
                if (f23 < f) {
                    paint2 = paint6;
                    paint3 = paint8;
                } else if (f22 > f7) {
                    paint2 = paint6;
                    paint3 = paint8;
                } else {
                    RectF rectF2 = new RectF(rectF.left, f22, rectF.right, f23);
                    paint2 = paint6;
                    paint2.setColor(sCbPressedIdx == i27 ? iBlendOver3 : i21);
                    float calcCornerRadiusPx = getCalcCornerRadiusPx(f3);
                    canvas.drawRoundRect(rectF2, calcCornerRadiusPx, calcCornerRadiusPx, paint2);
                    paint3 = paint8;
                    canvas.drawRoundRect(rectF2, calcCornerRadiusPx, calcCornerRadiusPx, paint3);
                    StaticLayout staticLayout = staticLayoutArr[i27];
                    float height = f22 + (((f23 - f22) - staticLayout.getHeight()) / 2.0f);
                    canvas.save();
                    canvas.translate(rectF.left + f8, height);
                    staticLayout.draw(canvas);
                    canvas.restore();
                }
                i27++;
                paint6 = paint2;
                paint8 = paint3;
            }
            canvas2 = canvas;
            paint = paint6;
        }
        canvas.restore();
        paint.setColor(i22);
        canvas.drawRect(0.0f, 0.0f, f2, f, paint);
        float f24 = f3 * 17.0f;
        float f25 = f3 * 2.0f;
        float f26 = (f5 / 2.0f) + f25;
        Paint paint9 = new Paint(1);
        paint9.setStyle(Paint.Style.STROKE);
        paint9.setStrokeCap(Paint.Cap.ROUND);
        paint9.setStrokeJoin(Paint.Join.ROUND);
        float f27 = (f2 - clipboardPaddingPx) - f24;
        if (size > 0) {
            float f28 = f27 - ((2.0f * f24) + (10.0f * f3));
            if (sCbPressedIdx == -3) {
                i10 = zIsColorDark2 ? -11916758 : -860964;
            } else {
                i10 = i21;
            }
            paint.setColor(i10);
            canvas2.drawCircle(f28, f26, f24, paint);
            int i28 = i8;
            paint9.setColor(i28);
            paint9.setStrokeWidth(1.6f * f3);
            float f29 = f3 * 5.5f;
            float f30 = f26 - (4.0f * f3);
            i9 = i28;
            canvas.drawLine(f28 - f29, f30, f28 + f29, f30, paint9);
            float f31 = 2.5f * f3;
            float f32 = f26 - (6.5f * f3);
            canvas.drawLine(f28 - f31, f32, f28 + f31, f32, paint9);
            float f33 = 4.2f * f3;
            RectF rectF3 = new RectF(f28 - f33, f30, f28 + f33, f26 + f29);
            paint4 = paint9;
            canvas2.drawRect(rectF3, paint4);
        } else {
            paint4 = paint9;
            i9 = i8;
        }
        paint.setColor(sCbPressedIdx == -2 ? iBlendOver3 : i21);
        canvas2.drawCircle(f27, f26, f24, paint);
        paint4.setStrokeWidth(f25);
        paint4.setColor(i14);
        Path path = new Path();
        path.moveTo(f27 + f11, f26);
        float f34 = f27 - f11;
        path.lineTo(f34, f26);
        float f35 = f27 - (1.0f * f3);
        float f36 = 5.5f * f3;
        path.moveTo(f35, f26 - f36);
        path.lineTo(f34, f26);
        path.lineTo(f35, f26 + f36);
        canvas2.drawPath(path, paint4);
        TextPaint textPaint3 = new TextPaint(1);
        textPaint3.setColor(i9);
        textPaint3.setTextSize(f3 * 12.0f);
        textPaint3.setTypeface(Typeface.create("sans-serif-medium", 0));
        canvas2.drawText("Terbaru", clipboardPaddingPx + f25, f5 + f4, textPaint3);
        canvas.restore();
    }

    private static void ensurePageTransitionConfig(Context context) {
        Animation animationLoadAnimation;
        if (sCachedTransDur <= 0 || sCachedTransInterp == null) {
            if (context != null) {
                try {
                    int identifier = context.getResources().getIdentifier("greo_page_transition", "anim", context.getPackageName());
                    if (identifier != 0 && (animationLoadAnimation = AnimationUtils.loadAnimation(context, identifier)) != null) {
                        if (animationLoadAnimation.getDuration() > 0) {
                            sCachedTransDur = animationLoadAnimation.getDuration();
                        }
                        if (animationLoadAnimation.getInterpolator() != null) {
                            sCachedTransInterp = animationLoadAnimation.getInterpolator();
                        }
                    }
                } catch (Throwable th) {
                }
            }
            if (sCachedTransDur <= 0) {
                sCachedTransDur = 400L;
            }
            if (sCachedTransInterp == null) {
                sCachedTransInterp = new DecelerateInterpolator();
            }
        }
    }

    /* JADX WARN: Type inference failed for: r3v3, types: [kl.ime.go.GOKSettingsUI$1Parser] */
    private static String evalCalcExpr(String str) {
        if (str == null || str.trim().isEmpty()) {
            return M.N;
        }
        try {
            final String strReplaceAll = str.replace((char) 215, '*').replace((char) 247, '/').replace(',', '.').replaceAll("\\s+", M.N);
            final int[] iArr = {-1};
            final int[] iArr2 = {0};
            double d = new Object() { // from class: kl.ime.go.GOKSettingsUI.1Parser
                boolean eat(int i) {
                    while (iArr2[0] == 32) {
                        nextChar();
                    }
                    if (iArr2[0] != i) {
                        return false;
                    }
                    nextChar();
                    return true;
                }

                void nextChar() {
                    int[] iArr3 = iArr;
                    iArr3[0] = iArr3[0] + 1;
                    iArr2[0] = iArr[0] < strReplaceAll.length() ? strReplaceAll.charAt(iArr[0]) : -1;
                }

                double parse() {
                    nextChar();
                    double expression = parseExpression();
                    if (iArr[0] >= strReplaceAll.length()) {
                        return expression;
                    }
                    throw new RuntimeException("Unexpected");
                }

                double parseExpression() {
                    double term = parseTerm();
                    while (true) {
                        if (eat(43)) {
                            term += parseTerm();
                        } else {
                            if (!eat(45)) {
                                return term;
                            }
                            term -= parseTerm();
                        }
                    }
                }

                double parseFactor() {
                    if (eat(43)) {
                        return parseFactor();
                    }
                    if (eat(45)) {
                        return -parseFactor();
                    }
                    int i = iArr[0];
                    if (eat(40)) {
                        double expression = parseExpression();
                        if (eat(41)) {
                            return expression;
                        }
                        throw new RuntimeException("Paren");
                    }
                    if ((iArr2[0] < 48 || iArr2[0] > 57) && iArr2[0] != 46) {
                        throw new RuntimeException("Char");
                    }
                    while (true) {
                        if ((iArr2[0] < 48 || iArr2[0] > 57) && iArr2[0] != 46) {
                            return Double.parseDouble(strReplaceAll.substring(i, iArr[0]));
                        }
                        nextChar();
                    }
                }

                double parseTerm() {
                    double factor = parseFactor();
                    while (true) {
                        if (eat(42)) {
                            factor *= parseFactor();
                        } else {
                            if (!eat(47)) {
                                return factor;
                            }
                            double factor2 = parseFactor();
                            if (factor2 == 0.0d) {
                                throw new ArithmeticException("Div0");
                            }
                            factor /= factor2;
                        }
                    }
                }
            }.parse();
            if (!Double.isNaN(d) && !Double.isInfinite(d)) {
                return formatCalcDouble(d);
            }
            return "Error";
        } catch (Throwable th) {
            return "Error";
        }
    }

    private static void exitNonPopupClipboardToMainLayout(C c, V v) {
        if (c != null) {
            c.cm = null;
            c.moved = false;
            c.emj = false;
        }
        sCbInTopBar = false;
        sCbSawDown = false;
        sCbDragging = false;
        sCbPressedIdx = -1;
        sCbScrollY = 0.0f;
        resetKeyboardTouchState();
        try {
            L l = M.l;
            if (l != null) {
                l.ul();
            }
        } catch (Throwable th) {
        }
        if (v != null) {
            v.iv();
        }
    }

    public static void exportCrashLogToDownloads(Thread thread, Throwable th) {
        OutputStream outputStreamOpenOutputStream;
        try {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("HH-mm-ss_dd-MM-yyyy", Locale.getDefault());
            SimpleDateFormat simpleDateFormat2 = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.getDefault());
            Date date = new Date();
            String str = "crashlog_g'okeyboard_" + simpleDateFormat.format(date) + ".txt";
            StringWriter stringWriter = new StringWriter();
            PrintWriter printWriter = new PrintWriter(stringWriter);
            printWriter.println("G'Okeyboard Crash Log");
            printWriter.println("Time: " + simpleDateFormat2.format(date));
            printWriter.println("Device: " + Build.MANUFACTURER + " " + Build.MODEL);
            printWriter.println("Android: " + Build.VERSION.RELEASE + " (SDK " + Build.VERSION.SDK_INT + ")");
            printWriter.println("Thread: " + (thread != null ? thread.getName() : "unknown"));
            printWriter.println("----------------------------------------");
            if (th != null) {
                th.printStackTrace(printWriter);
            }
            printWriter.flush();
            byte[] bytes = stringWriter.toString().getBytes("UTF-8");
            boolean z = false;
            try {
                File externalStoragePublicDirectory = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
                if (externalStoragePublicDirectory != null) {
                    if (!externalStoragePublicDirectory.exists()) {
                        externalStoragePublicDirectory.mkdirs();
                    }
                    FileOutputStream fileOutputStream = new FileOutputStream(new File(externalStoragePublicDirectory, str));
                    fileOutputStream.write(bytes);
                    fileOutputStream.flush();
                    fileOutputStream.close();
                    z = true;
                }
            } catch (Throwable th2) {
            }
            if (z || Build.VERSION.SDK_INT < 29) {
                return;
            }
            Context context = sAppContext != null ? sAppContext : M.i;
            if (context != null) {
                try {
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("_display_name", str);
                    contentValues.put("mime_type", "text/plain");
                    contentValues.put("relative_path", Environment.DIRECTORY_DOWNLOADS);
                    ContentResolver contentResolver = context.getContentResolver();
                    Uri uriInsert = contentResolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, contentValues);
                    if (uriInsert == null || (outputStreamOpenOutputStream = contentResolver.openOutputStream(uriInsert)) == null) {
                        return;
                    }
                    outputStreamOpenOutputStream.write(bytes);
                    outputStreamOpenOutputStream.flush();
                    outputStreamOpenOutputStream.close();
                } catch (Throwable th3) {
                }
            }
        } catch (Throwable th4) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void exportLogsToDownloads(Activity activity) {
        try {
            File appStorageDir = ModernKit.getAppStorageDir(activity);
            File file = appStorageDir != null ? new File(appStorageDir, "logs.txt") : null;
            if (file != null && file.exists() && file.length() != 0) {
                String str = "GREO_Alpha_logs_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) + ".txt";
                byte[] bArr = new byte[8192];
                if (Build.VERSION.SDK_INT >= 29) {
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("_display_name", str);
                    contentValues.put("mime_type", "text/plain");
                    contentValues.put("relative_path", Environment.DIRECTORY_DOWNLOADS);
                    Uri uriInsert = activity.getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, contentValues);
                    if (uriInsert != null) {
                        FileInputStream fileInputStream = new FileInputStream(file);
                        try {
                            OutputStream outputStreamOpenOutputStream = activity.getContentResolver().openOutputStream(uriInsert);
                            while (true) {
                                try {
                                    int i = fileInputStream.read(bArr);
                                    if (i <= 0) {
                                        break;
                                    } else {
                                        outputStreamOpenOutputStream.write(bArr, 0, i);
                                    }
                                } catch (Throwable th) {
                                    if (outputStreamOpenOutputStream != null) {
                                        try {
                                            outputStreamOpenOutputStream.close();
                                        } catch (Throwable th2) {
                                            th.addSuppressed(th2);
                                        }
                                    }
                                    throw th;
                                }
                                try {
                                    fileInputStream.close();
                                } catch (Throwable th3) {
                                    th.addSuppressed(th3);
                                }
                                throw th;
                            }
                            if (outputStreamOpenOutputStream != null) {
                                outputStreamOpenOutputStream.close();
                            }
                            fileInputStream.close();
                            Toast.makeText(activity, "Log exported to Downloads/" + str, 1).show();
                            return;
                        } catch (Throwable th4) {
                            fileInputStream.close();
                            throw th4;
                        }
                    }
                    Toast.makeText(activity, "Failed to export log: " + th.getMessage(), 0).show();
                }
                File externalStoragePublicDirectory = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
                if (!externalStoragePublicDirectory.exists()) {
                    externalStoragePublicDirectory.mkdirs();
                }
                File file2 = new File(externalStoragePublicDirectory, str);
                FileInputStream fileInputStream2 = new FileInputStream(file);
                try {
                    FileOutputStream fileOutputStream = new FileOutputStream(file2);
                    while (true) {
                        try {
                            int i2 = fileInputStream2.read(bArr);
                            if (i2 <= 0) {
                                fileOutputStream.close();
                                fileInputStream2.close();
                                Toast.makeText(activity, "Log exported to " + file2.getAbsolutePath(), 1).show();
                                return;
                            }
                            fileOutputStream.write(bArr, 0, i2);
                        } catch (Throwable th5) {
                            try {
                                fileOutputStream.close();
                            } catch (Throwable th6) {
                                th5.addSuppressed(th6);
                            }
                            throw th5;
                        }
                        try {
                            fileInputStream2.close();
                        } catch (Throwable th7) {
                            th.addSuppressed(th7);
                        }
                        throw th;
                    }
                } catch (Throwable th8) {
                    fileInputStream2.close();
                    throw th8;
                }
            }
            Toast.makeText(activity, "logs.txt does not exist or is empty", 0).show();
        } catch (Throwable th9) {
            Toast.makeText(activity, "Failed to export log: " + th9.getMessage(), 0).show();
        }
    }

    private static Preference findPreferenceByKeyOrTitle(PreferenceGroup preferenceGroup, String str, String str2) {
        Preference preferenceFindPreference;
        if (preferenceGroup == null) {
            return null;
        }
        if (!TextUtils.isEmpty(str) && (preferenceFindPreference = preferenceGroup.findPreference(str)) != null) {
            return preferenceFindPreference;
        }
        if (!TextUtils.isEmpty(str2)) {
            int preferenceCount = preferenceGroup.getPreferenceCount();
            for (int i = 0; i < preferenceCount; i++) {
                Preference preference = preferenceGroup.getPreference(i);
                if (preference != null && preference.getTitle() != null && str2.equalsIgnoreCase(preference.getTitle().toString())) {
                    return preference;
                }
            }
        }
        return null;
    }

    public static void finishWithFastSlide(Activity activity) {
        if (activity == null) {
            return;
        }
        sSaAnimDir = 0;
        if (Build.VERSION.SDK_INT >= 34) {
            try {
                activity.overrideActivityTransition(1, 0, 0);
            } catch (Throwable th) {
            }
        }
        activity.finish();
        try {
            activity.overridePendingTransition(0, 0);
        } catch (Throwable th2) {
        }
    }

    private static String flattenSummary(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return str.replace('\n', ' ').replace('\r', ' ').replaceAll("\\s{2,}", " ").trim();
    }

    private static String formatCalcDouble(double d) {
        return Math.abs(d) < 1.0E-12d ? "0" : GOKSettingsUI$$ExternalSyntheticBackportWithForwarding0.m(BigDecimal.valueOf(d).setScale(10, RoundingMode.HALF_UP)).toPlainString();
    }

    private static float getCalcCornerRadiusPx(float f) {
        V v;
        K k = M.k;
        return (k == null || (v = M.v) == null) ? f * 7.5f : Math.max(0.0f, (k.rx * (v.mH + k.w)) / 950.0f);
    }

    private static float getCalcFontScale(boolean z) {
        K k = M.k;
        if (k == null) {
            return 1.0f;
        }
        return Math.min(1.8f, Math.max(0.5f, z ? k.fs2 / 84.0f : k.fs / 94.0f));
    }

    private static String getClipText(ClipData clipData) {
        if (clipData == null || clipData.getItemCount() <= 0) {
            return M.N;
        }
        try {
            CharSequence text = clipData.getItemAt(0).getText();
            return text == null ? M.N : text.toString().replace('\r', ' ').replace('\n', ' ').trim();
        } catch (Throwable th) {
            return M.N;
        }
    }

    private static float getClipboardPaddingPx(float f) {
        int iOsX = 0;
        V v = M.v;
        if (v != null && (iOsX = v.osX()) < 0) {
            iOsX = 0;
        }
        float f2 = iOsX;
        int i = 0;
        int i2 = 0;
        K k = M.k;
        if (k != null) {
            i = k.gw;
            if (i < 0) {
                i = 0;
            }
            i2 = k.pd;
            if (i2 < 0) {
                i2 = 0;
            }
        }
        DisplayMetrics displayMetrics = M.dm;
        return Math.max(f2, Math.max(displayMetrics != null ? displayMetrics.widthPixels * ((i / 2000.0f) + ((i2 + i2) / 2000.0f) + 0.008f) : 0.0f, 6.0f * f));
    }

    public static int getExpandedBottomRowHeight(float f, float f2, int i, int i2, int i3) {
        if (f <= 0.0f || f2 <= 0.0f || i2 <= 0) {
            return i3 + ((int) f2);
        }
        int iCeil = (int) Math.ceil(f - getExpandedBottomRowTop(f2, i, i2));
        return iCeil > 0 ? iCeil : ((int) f2) + i3;
    }

    public static float getExpandedBottomRowTop(float f, int i, int i2) {
        if (i2 <= 1) {
            return 0.0f;
        }
        return (((i + 10) * f) / 50.0f) + (f * (i2 - 2));
    }

    public static int getExpandedSugRowHeight(int i, int i2) {
        return i2;
    }

    private static Context getIndonesianContext(Context context) {
        if (context == null) {
            return null;
        }
        try {
            Configuration configuration = new Configuration(context.getResources().getConfiguration());
            configuration.setLocale(new Locale("in"));
            return context.createConfigurationContext(configuration);
        } catch (Throwable th) {
            return context;
        }
    }

    private static String getResString(Context context, String str, String str2) {
        try {
            Context indonesianContext = getIndonesianContext(context);
            int identifier = indonesianContext.getResources().getIdentifier(str, "string", context.getPackageName());
            if (identifier != 0) {
                String string = indonesianContext.getString(identifier);
                if (!TextUtils.isEmpty(string)) {
                    return string;
                }
            }
        } catch (Throwable th) {
        }
        return str2;
    }

    private static String getStyleOrientationSuffix(Activity activity) {
        return activity.getResources().getConfiguration().orientation == 2 ? ".L" : M.N;
    }

    public static boolean handleBackPressed(Activity activity) {
        if (activity == null) {
            return false;
        }
        List<String> list = sCustomStack.get(activity);
        if (list == null || list.isEmpty()) {
            if (!(activity instanceof PreferenceActivity)) {
                return false;
            }
            List<PreferenceGroup> list2 = sSaStack.get(activity);
            if (list2 == null || list2.size() <= 1) {
                finishWithFastSlide(activity);
                return true;
            }
            list2.remove(list2.size() - 1);
            sSaAnimDir = 0;
            renderSaGroup((PreferenceActivity) activity, list2.get(list2.size() - 1));
            return true;
        }
        list.remove(list.size() - 1);
        if (!list.isEmpty()) {
            sSaAnimDir = 0;
            renderCustomPage(activity, list.get(list.size() - 1));
            return true;
        }
        if (!(activity instanceof PreferenceActivity)) {
            sSaAnimDir = 0;
            renderMainHome(activity);
            return true;
        }
        List<PreferenceGroup> list3 = sSaStack.get(activity);
        if (list3 == null || list3.isEmpty()) {
            finishWithFastSlide(activity);
            return true;
        }
        sSaAnimDir = 0;
        renderSaGroup((PreferenceActivity) activity, list3.get(list3.size() - 1));
        return true;
    }

    public static boolean handleCalculatorTouch(Object obj, Object obj2, MotionEvent motionEvent) {
        if (!(obj instanceof V) || !(obj2 instanceof C) || motionEvent == null) {
            return false;
        }
        V v = (V) obj;
        C c = (C) obj2;
        int i = v.mW;
        int i2 = v.mH;
        if ((M.i != null ? M.i : sAppContext) == null || i <= 0 || i2 <= 0) {
            return false;
        }
        int iMax = Math.max(0, v.osY() - ((v.mH * v.tm) / 1500));
        int actionMasked = motionEvent.getActionMasked();
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        if (actionMasked == 0) {
            sCalcSawDown = true;
            sCalcInTopBar = iMax > 0 && y < ((float) iMax);
        } else if (!sCalcSawDown) {
            if (actionMasked == 1 || actionMasked == 3) {
                sCalcSawDown = false;
                sCalcInTopBar = false;
                sCalcPressedIdx = -1;
            }
            v.iv();
            return true;
        }
        if (sCalcInTopBar) {
            try {
                c.te(motionEvent);
            } catch (Throwable th) {
            }
            if (c.moved || c.emj || c.cm != null) {
                sCalcActive = false;
            }
            if (actionMasked == 1 || actionMasked == 3) {
                sCalcInTopBar = false;
                sCalcSawDown = false;
            }
            v.iv();
            return true;
        }
        float f = y - iMax;
        if (actionMasked == 0) {
            sCalcPressedIdx = hitTestCalc(x, f);
            v.iv();
            return true;
        }
        if (actionMasked == 2) {
            int iHitTestCalc = hitTestCalc(x, f);
            if (iHitTestCalc != sCalcPressedIdx) {
                sCalcPressedIdx = iHitTestCalc;
                v.iv();
            }
            return true;
        }
        if (actionMasked != 1) {
            if (actionMasked != 3) {
                return true;
            }
            sCalcPressedIdx = -1;
            sCalcSawDown = false;
            v.iv();
            return true;
        }
        int iHitTestCalc2 = hitTestCalc(x, f);
        sCalcPressedIdx = -1;
        sCalcSawDown = false;
        if (iHitTestCalc2 == -2) {
            commitCalcOutput();
        } else if (iHitTestCalc2 >= 0 && iHitTestCalc2 < sCalcKeyIds.size()) {
            onCalcKey(sCalcKeyIds.get(iHitTestCalc2));
        }
        v.iv();
        return true;
    }

    public static boolean handleNonPopupClipboardTouch(Object obj, Object obj2, MotionEvent motionEvent) {
        float f;
        int iHitTestCb;
        if (!(obj instanceof V) || !(obj2 instanceof C) || motionEvent == null) {
            return false;
        }
        V v = (V) obj;
        C c = (C) obj2;
        CM cm = c.cm;
        if (cm == null) {
            return false;
        }
        int i = v.mW;
        int i2 = v.mH;
        Context context = M.i != null ? M.i : sAppContext;
        if (context == null || i <= 0 || i2 <= 0) {
            return false;
        }
        int iMax = Math.max(0, v.osY() - ((v.mH * v.tm) / 1500));
        int actionMasked = motionEvent.getActionMasked();
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        if (actionMasked == 0) {
            sCbSawDown = true;
            sCbInTopBar = iMax > 0 && y < ((float) iMax);
        } else if (!sCbSawDown) {
            if (actionMasked == 1 || actionMasked == 3) {
                sCbSawDown = false;
                sCbInTopBar = false;
                sCbPressedIdx = -1;
                sCbDragging = false;
            }
            v.iv();
            return true;
        }
        if (sCbInTopBar) {
            if (actionMasked == 1 || actionMasked == 3) {
                exitNonPopupClipboardToMainLayout(c, v);
                return true;
            }
            v.iv();
            return true;
        }
        float f2 = context.getResources().getDisplayMetrics().density;
        float f3 = 42.0f * f2;
        float clipboardPaddingPx = getClipboardPaddingPx(f2);
        float f4 = f3 + (20.0f * f2);
        int size = cm.l != null ? cm.l.size() : 0;
        float fMax = y - Math.max(iMax, v.osY());
        if (actionMasked == 0) {
            sCbDownX = x;
            sCbDownY = fMax;
            sCbLastY = fMax;
            sCbDragging = false;
            int iHitTestCb2 = hitTestCb(x, fMax, i, size, f3, f4, clipboardPaddingPx, f2);
            sCbPressedIdx = iHitTestCb2;
            ClipboardItemPopup.onDown(((C) obj2).cm, v, iHitTestCb2);
            v.iv();
            return true;
        }
        int i3 = size;
        if (actionMasked == 2) {
            float f5 = fMax - sCbLastY;
            float fAbs = Math.abs(x - sCbDownX);
            float fAbs2 = Math.abs(fMax - sCbDownY);
            if (!sCbDragging) {
                float f6 = f2 * 8.0f;
                if ((fAbs2 > f6 || fAbs > f6) && sCbDownY >= f4) {
                    sCbDragging = true;
                    sCbPressedIdx = -1;
                    ClipboardItemPopup.cancel();
                }
            }
            if (sCbDragging) {
                sCbScrollY = Math.max(0.0f, Math.min(sCbMaxScroll, sCbScrollY - f5));
                sCbLastY = fMax;
                v.iv();
            }
            return true;
        }
        if (actionMasked != 1) {
            if (actionMasked != 3) {
                return true;
            }
            sCbPressedIdx = -1;
            sCbDragging = false;
            sCbSawDown = false;
            ClipboardItemPopup.cancel();
            v.iv();
            return true;
        }
        if (sCbDragging) {
            iHitTestCb = -1;
            f = 0.0f;
        } else {
            f = 0.0f;
            iHitTestCb = hitTestCb(x, fMax, i, i3, f3, f4, clipboardPaddingPx, f2);
        }
        sCbPressedIdx = -1;
        sCbDragging = false;
        sCbSawDown = false;
        if (iHitTestCb == -2) {
            sCbScrollY = f;
            exitNonPopupClipboardToMainLayout(c, v);
        } else if (iHitTestCb == -3 && i3 > 0) {
            cm.l.remove(0);
            ModernKit.persistClipboardList(cm);
            sCbScrollY = f;
            v.iv();
        } else if (iHitTestCb < 0 || iHitTestCb >= i3) {
            v.iv();
        } else if (!ClipboardItemPopup.consumeLongPress()) {
            if (M.i != null) {
                M.i.pcb(iHitTestCb);
            }
            sCbScrollY = f;
            exitNonPopupClipboardToMainLayout(c, v);
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void handleRestoreSavedSettingsClick(final Activity activity, Palette palette, final Runnable runnable) {
        File savedSettingsTxtFile = ModernKit.getSavedSettingsTxtFile(activity);
        if (savedSettingsTxtFile == null || !savedSettingsTxtFile.exists()) {
            TextView textView = new TextView(activity);
            textView.setText("file not found; make sure you have exported settings in Misc > Import | Export > Settings > Save");
            textView.setTextColor(palette.txtSecondary);
            textView.setTextSize(2, 14.0f);
            textView.setPadding(dp(activity, 22), dp(activity, 4), dp(activity, 22), dp(activity, 12));
            showCompactModalDialog(activity, palette, "Restore saved settings", textView, "Close", null, null);
            return;
        }
        TextView textView2 = new TextView(activity);
        textView2.setText("Restore all settings from the saved settings.txt file?");
        textView2.setTextColor(palette.txtSecondary);
        textView2.setTextSize(2, 14.0f);
        textView2.setPadding(dp(activity, 22), dp(activity, 4), dp(activity, 22), dp(activity, 12));
        showCompactModalDialog(activity, palette, "Restore saved settings", textView2, "Restore", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda143
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$handleRestoreSavedSettingsClick$138(activity, runnable);
            }
        }, "Cancel");
    }

    public static void hideActionBar(Activity activity) {
        try {
            ActionBar actionBar = activity.getActionBar();
            if (actionBar != null) {
                actionBar.hide();
            }
        } catch (Throwable th) {
        }
    }

    private static int hitTestCalc(float f, float f2) {
        if (sCalcDisplayRect.contains(f, f2)) {
            return -2;
        }
        for (int i = 0; i < sCalcKeyRects.size(); i++) {
            if (sCalcKeyRects.get(i).contains(f, f2)) {
                return i;
            }
        }
        return -1;
    }

    private static int hitTestCb(float f, float f2, int i, int i2, float f3, float f4, float f5, float f6) {
        if (f2 < 0.0f) {
            return -1;
        }
        float f7 = 17.0f * f6;
        if (f2 <= f3 + (6.0f * f6)) {
            float f8 = i;
            float f9 = (f8 - f5) - f7;
            float f10 = 22.0f * f6;
            float f11 = f9 - f10;
            if (f < f11 || f > f8) {
                return (i2 <= 0 || f < (f9 - ((f7 * 2.0f) + (f6 * 10.0f))) - f10 || f >= f11) ? -1 : -3;
            }
            return -2;
        }
        if (f2 < f4 || i2 <= 0) {
            return -1;
        }
        float f12 = (f2 - f4) + sCbScrollY;
        int iMin = Math.min(i2, sCbCardRects.size());
        for (int i3 = 0; i3 < iMin; i3++) {
            if (sCbCardRects.get(i3).contains(f, f12)) {
                return i3;
            }
        }
        return -1;
    }

    /* JADX WARN: Code duplicated, block: B:61:0x00f4 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:84:? A[RETURN, SYNTHETIC] */
    public static boolean importSettingsStream(BufferedReader bufferedReader, SharedPreferences sharedPreferences) {
        int i;
        if (bufferedReader == null || sharedPreferences == null) {
            return false;
        }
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
                            if (!ModernKit.PREF_CLIPBOARD_DATA.equals(str)) {
                                String str2 = strArrSplit[1];
                                char cCharAt = strArrSplit[2].charAt(0);
                                if (cCharAt == 'B') {
                                    try {
                                        editorEdit.putBoolean(str, str2.length() > 0 && str2.charAt(0) == 't');
                                    } catch (Throwable th) {
                                        ModernKit.logError("CONFIG", "Error parsing key=" + str, th);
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
                                    editorEdit.putString(str, str2.replace(" ", M.N).replace("\n", M.N).replace("%0A", "\n").replace("%20", " ").replace("%5F%5F", "__").replace("%3A%3A", "::"));
                                }
                                i++;
                            }
                        }
                    }
                } catch (Throwable th2) {
                    th = th2;
                    ModernKit.logError("CONFIG", "Failed parsing settings stream", th);
                }
                th = th2;
                ModernKit.logError("CONFIG", "Failed parsing settings stream", th);
                if (i > 0) {
                    return true;
                }
                return false;
            }
            editorEdit.apply();
        } catch (Throwable th3) {
            th = th3;
            i = 0;
        }
        if (i > 0) {
            return true;
        }
        return false;
    }

    public static boolean isCalculatorActive() {
        return CalcEngine.isActive();
    }

    private static boolean isColorDark(int i) {
        return ((((double) ((i >> 16) & 255)) * 0.299d) + (((double) ((i >> 8) & 255)) * 0.587d)) + (((double) (i & 255)) * 0.114d) < 140.0d;
    }

    private static boolean isPrefEnabled(Preference preference, SharedPreferences sharedPreferences) {
        if (!preference.isEnabled()) {
            return false;
        }
        String dependency = preference.getDependency();
        if (TextUtils.isEmpty(dependency)) {
            return true;
        }
        return readBoolPref(sharedPreferences, dependency, true);
    }

    static /* synthetic */ void lambda$addSaRow$29(Activity activity, String str, String str2, View view) {
        view.jumpDrawablesToCurrentState();
        openSaSection(activity, str, str2);
    }

    static /* synthetic */ void lambda$addStyleSeekRow$114(TextView textView, StyleIntConsumer styleIntConsumer, int i) {
        textView.setText(String.valueOf(i));
        if (styleIntConsumer != null) {
            styleIntConsumer.accept(i);
        }
    }

    static /* synthetic */ void lambda$buildCustomPageShell$78(Activity activity) {
        if (handleBackPressed(activity)) {
            return;
        }
        finishWithFastSlide(activity);
    }

    static /* synthetic */ void lambda$buildEnableBanner$136(Activity activity, View view) {
        try {
            InputMethodManager inputMethodManager = (InputMethodManager) activity.getSystemService("input_method");
            if (inputMethodManager != null) {
                inputMethodManager.showInputMethodPicker();
            }
        } catch (Throwable th) {
        }
    }

    static /* synthetic */ void lambda$buildFullKeyboardTestCard$28(boolean[] zArr, EditText editText, ImageView imageView, Activity activity, Palette palette, View view) {
        zArr[0] = !zArr[0];
        int selectionEnd = editText.getSelectionEnd();
        if (zArr[0]) {
            editText.setTransformationMethod(HideReturnsTransformationMethod.getInstance());
            imageView.setImageDrawable(makeEyeToggleDrawable(activity, palette.accent, true));
        } else {
            editText.setTransformationMethod(PasswordTransformationMethod.getInstance());
            imageView.setImageDrawable(makeEyeToggleDrawable(activity, palette.txtSecondary, false));
        }
        if (selectionEnd < 0 || selectionEnd > editText.length()) {
            return;
        }
        editText.setSelection(selectionEnd);
    }

    static /* synthetic */ void lambda$buildHomeTopBar$133(Activity activity, View view) {
        try {
            InputMethodManager inputMethodManager = (InputMethodManager) activity.getSystemService("input_method");
            if (inputMethodManager != null) {
                inputMethodManager.showInputMethodPicker();
            }
        } catch (Throwable th) {
        }
    }

    static /* synthetic */ void lambda$buildLayoutsTopSection$33(SharedPreferences sharedPreferences, PreferenceActivity preferenceActivity, Dialog[] dialogArr, PreferenceGroup preferenceGroup, View view) {
        sharedPreferences.edit().putInt(ModernKit.PREF_LAYOUT, 0).commit();
        try {
            if (S.s != null) {
                S.s.l();
            }
            if (M.l != null) {
                M.l.ul();
            }
        } catch (Throwable th) {
        }
        ModernKit.liveRefresh();
        ModernKit.showChangeToast(preferenceActivity, "Default app layout active");
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        renderSaGroup(preferenceActivity, preferenceGroup);
    }

    static /* synthetic */ void lambda$buildLayoutsTopSection$34(PreferenceActivity preferenceActivity, SharedPreferences sharedPreferences, Dialog[] dialogArr, PreferenceGroup preferenceGroup, View view) {
        ModernKit.applyGboardLayout(preferenceActivity, true);
        sharedPreferences.edit().putString("DIYs..Lin", "G'Okeyboard").putString("DIYs.in", "G'Okeyboard").commit();
        ModernKit.showChangeToast(preferenceActivity, "Layout G'Okeyboard aktif");
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        renderSaGroup(preferenceActivity, preferenceGroup);
    }

    static /* synthetic */ void lambda$buildLayoutsTopSection$35(PreferenceActivity preferenceActivity, SharedPreferences sharedPreferences, Dialog[] dialogArr, PreferenceGroup preferenceGroup, View view) {
        ModernKit.applyGboardLayout(preferenceActivity, false);
        sharedPreferences.edit().putString("DIYs..Lin", "Gboard").commit();
        ModernKit.showChangeToast(preferenceActivity, "Gboard layout active");
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        renderSaGroup(preferenceActivity, preferenceGroup);
    }

    static /* synthetic */ void lambda$buildLayoutsTopSection$36(final PreferenceActivity preferenceActivity, int i, String str, Palette palette, final SharedPreferences sharedPreferences, final PreferenceGroup preferenceGroup, View view) {
        LinearLayout linearLayout = new LinearLayout(preferenceActivity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(preferenceActivity, 8), dp(preferenceActivity, 4), dp(preferenceActivity, 8), dp(preferenceActivity, 8));
        final Dialog[] dialogArr = new Dialog[1];
        boolean z = i == 2 || "Gboard".equalsIgnoreCase(str);
        boolean z2 = (i != 0 || z || "G'Okeyboard".equalsIgnoreCase(str)) ? false : true;
        boolean z3 = !z;
        makeSubItemRow(preferenceActivity, palette, 4, "App Default (QWERTY, etc.)", z2 ? "Active" : null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda126
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildLayoutsTopSection$33(sharedPreferences, preferenceActivity, dialogArr, preferenceGroup, view2);
            }
        });
        LinearLayout linearLayoutMakeSubItemRow = makeSubItemRow(preferenceActivity, palette, 4, "G'Okeyboard", z3 ? "Active" : null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda127
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildLayoutsTopSection$34(preferenceActivity, sharedPreferences, dialogArr, preferenceGroup, view2);
            }
        });
        makeSubItemRow(preferenceActivity, palette, 4, "Gboard", z ? "Active" : null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda128
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildLayoutsTopSection$35(preferenceActivity, sharedPreferences, dialogArr, preferenceGroup, view2);
            }
        });
        linearLayout.addView(linearLayoutMakeSubItemRow);
        dialogArr[0] = showCompactModalDialog(preferenceActivity, palette, "Select Keyboard Layout", linearLayout, null, null, "Cancel");
    }

    static /* synthetic */ void lambda$buildThemeTopSection$116(PreferenceActivity preferenceActivity, Dialog[] dialogArr, PreferenceGroup preferenceGroup, View view) {
        ModernKit.applyTheme(preferenceActivity, 6);
        ModernKit.showChangeToast(preferenceActivity, "Theme: Material You Light");
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        renderSaGroup(preferenceActivity, preferenceGroup);
        showPreviewKeyboardOnWindow(preferenceActivity);
    }

    static /* synthetic */ void lambda$buildThemeTopSection$117(PreferenceActivity preferenceActivity, Dialog[] dialogArr, PreferenceGroup preferenceGroup, View view) {
        ModernKit.applyTheme(preferenceActivity, 7);
        ModernKit.showChangeToast(preferenceActivity, "Theme: Material You Dark");
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        renderSaGroup(preferenceActivity, preferenceGroup);
        showPreviewKeyboardOnWindow(preferenceActivity);
    }

    static /* synthetic */ void lambda$buildThemeTopSection$118(PreferenceActivity preferenceActivity, Dialog[] dialogArr, PreferenceGroup preferenceGroup, View view) {
        ModernKit.applyTheme(preferenceActivity, 0);
        ModernKit.showChangeToast(preferenceActivity, "Theme: Gboard Light");
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        renderSaGroup(preferenceActivity, preferenceGroup);
        showPreviewKeyboardOnWindow(preferenceActivity);
    }

    static /* synthetic */ void lambda$buildThemeTopSection$119(PreferenceActivity preferenceActivity, Dialog[] dialogArr, PreferenceGroup preferenceGroup, View view) {
        ModernKit.applyTheme(preferenceActivity, 1);
        ModernKit.showChangeToast(preferenceActivity, "Theme: Gboard Dark");
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        renderSaGroup(preferenceActivity, preferenceGroup);
        showPreviewKeyboardOnWindow(preferenceActivity);
    }

    static /* synthetic */ void lambda$buildThemeTopSection$120(PreferenceActivity preferenceActivity, Dialog[] dialogArr, PreferenceGroup preferenceGroup, View view) {
        ModernKit.applyTheme(preferenceActivity, 3);
        ModernKit.showChangeToast(preferenceActivity, "Theme: AMOLED Dark");
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        renderSaGroup(preferenceActivity, preferenceGroup);
        showPreviewKeyboardOnWindow(preferenceActivity);
    }

    static /* synthetic */ boolean lambda$buildThemeTopSection$121(int i, PreferenceActivity preferenceActivity, Dialog[] dialogArr, PreferenceGroup preferenceGroup, View view) {
        if (i == 5) {
            ModernKit.applyTheme(preferenceActivity, 3);
            ModernKit.showChangeToast(preferenceActivity, "Theme: AMOLED Dark");
        } else {
            ModernKit.applyTheme(preferenceActivity, 5);
            ModernKit.showChangeToast(preferenceActivity, "Theme: Legacy");
        }
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        renderSaGroup(preferenceActivity, preferenceGroup);
        showPreviewKeyboardOnWindow(preferenceActivity);
        return true;
    }

    static /* synthetic */ void lambda$buildThemeTopSection$122(final PreferenceActivity preferenceActivity, Palette palette, final int i, final PreferenceGroup preferenceGroup, View view) {
        final Dialog[] dialogArr = new Dialog[1];
        LinearLayout linearLayout = new LinearLayout(preferenceActivity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(preferenceActivity, 16), dp(preferenceActivity, 12), dp(preferenceActivity, 16), dp(preferenceActivity, 12));
        LinearLayout linearLayout2 = new LinearLayout(preferenceActivity);
        linearLayout2.setOrientation(0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(preferenceActivity, 8);
        Button buttonMakeThemePill = makeThemePill(preferenceActivity, palette, "Material You Light", ModernKit.resolveMaterialYouColors(preferenceActivity, false)[0], -14737633, i == 6);
        buttonMakeThemePill.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda130
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildThemeTopSection$116(preferenceActivity, dialogArr, preferenceGroup, view2);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, dp(preferenceActivity, 42), 1.0f);
        layoutParams2.rightMargin = dp(preferenceActivity, 8);
        linearLayout2.addView(buttonMakeThemePill, layoutParams2);
        Button buttonMakeThemePill2 = makeThemePill(preferenceActivity, palette, "Material You Dark", ModernKit.resolveMaterialYouColors(preferenceActivity, true)[0], -1, i == 7);
        buttonMakeThemePill2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda131
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildThemeTopSection$117(preferenceActivity, dialogArr, preferenceGroup, view2);
            }
        });
        linearLayout2.addView(buttonMakeThemePill2, new LinearLayout.LayoutParams(0, dp(preferenceActivity, 42), 1.0f));
        linearLayout.addView(linearLayout2, layoutParams);
        LinearLayout linearLayout3 = new LinearLayout(preferenceActivity);
        linearLayout3.setOrientation(0);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.bottomMargin = dp(preferenceActivity, 8);
        Button buttonMakeThemePill3 = makeThemePill(preferenceActivity, palette, "Gboard Light", -1249292, -14737633, i == 0);
        buttonMakeThemePill3.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda132
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildThemeTopSection$118(preferenceActivity, dialogArr, preferenceGroup, view2);
            }
        });
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, dp(preferenceActivity, 42), 1.0f);
        layoutParams4.rightMargin = dp(preferenceActivity, 8);
        linearLayout3.addView(buttonMakeThemePill3, layoutParams4);
        Button buttonMakeThemePill4 = makeThemePill(preferenceActivity, palette, "Gboard Dark", -14671580, -1512723, i == 1);
        buttonMakeThemePill4.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda133
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildThemeTopSection$119(preferenceActivity, dialogArr, preferenceGroup, view2);
            }
        });
        linearLayout3.addView(buttonMakeThemePill4, new LinearLayout.LayoutParams(0, dp(preferenceActivity, 42), 1.0f));
        linearLayout.addView(linearLayout3, layoutParams3);
        Button buttonMakeThemePill5 = makeThemePill(preferenceActivity, palette, i == 5 ? "AMOLED Dark (Legacy Active)" : "AMOLED Dark", -16777216, -1, i == 3 || i == 5);
        buttonMakeThemePill5.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda134
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                GOKSettingsUI.lambda$buildThemeTopSection$120(preferenceActivity, dialogArr, preferenceGroup, view2);
            }
        });
        buttonMakeThemePill5.setOnLongClickListener(new View.OnLongClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda135
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view2) {
                return GOKSettingsUI.lambda$buildThemeTopSection$121(i, preferenceActivity, dialogArr, preferenceGroup, view2);
            }
        });
        linearLayout.addView(buttonMakeThemePill5, new LinearLayout.LayoutParams(-1, dp(preferenceActivity, 42)));
        dialogArr[0] = showCompactModalDialog(preferenceActivity, palette, "Display Theme (Colors)", linearLayout, null, null, "Cancel");
    }

    static /* synthetic */ void lambda$buildThemeTopSection$123(PreferenceActivity preferenceActivity, PreferenceGroup preferenceGroup, View view) {
        ModernKit.applyKeyShape(preferenceActivity, false);
        ModernKit.showChangeToast(preferenceActivity, "Key Shape: Box");
        renderSaGroup(preferenceActivity, preferenceGroup);
    }

    static /* synthetic */ void lambda$buildThemeTopSection$124(PreferenceActivity preferenceActivity, PreferenceGroup preferenceGroup, View view) {
        ModernKit.applyKeyShape(preferenceActivity, true);
        ModernKit.showChangeToast(preferenceActivity, "Key Shape: Rounded");
        renderSaGroup(preferenceActivity, preferenceGroup);
    }

    static /* synthetic */ void lambda$buildTopAppBar$134(Runnable runnable, View view) {
        if (runnable != null) {
            runnable.run();
        }
    }

    static /* synthetic */ boolean lambda$configureAutoHideScrollBar$26(ScrollView scrollView, Runnable[] runnableArr, View view, MotionEvent motionEvent) {
        if (motionEvent != null && motionEvent.getActionMasked() == 2) {
            if (!scrollView.isVerticalScrollBarEnabled()) {
                scrollView.setVerticalScrollBarEnabled(true);
            }
            scrollView.removeCallbacks(runnableArr[0]);
            scrollView.postDelayed(runnableArr[0], 450L);
        }
        return false;
    }

    static /* synthetic */ void lambda$configureAutoHideScrollBar$27(ScrollView scrollView, Runnable[] runnableArr, View view, int i, int i2, int i3, int i4) {
        if (i2 != i4) {
            if (!scrollView.isVerticalScrollBarEnabled()) {
                scrollView.setVerticalScrollBarEnabled(true);
            }
            scrollView.removeCallbacks(runnableArr[0]);
            scrollView.postDelayed(runnableArr[0], 450L);
        }
    }

    static /* synthetic */ boolean lambda$createM3Slider$115(float f, int i, int i2, boolean[] zArr, Runnable runnable, M3SliderView m3SliderView, StyleIntConsumer styleIntConsumer, View view, MotionEvent motionEvent) {
        if (motionEvent == null) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        float f2 = f * 6.0f;
        float x = (motionEvent.getX() - f2) / Math.max(1.0f, view.getWidth() - (2.0f * f2));
        if (x < 0.0f) {
            x = 0.0f;
        }
        int iRound = i + Math.round((x <= 1.0f ? x : 1.0f) * i2);
        if (actionMasked == 0) {
            zArr[0] = true;
            if (view.getParent() != null) {
                view.getParent().requestDisallowInterceptTouchEvent(true);
            }
            if (runnable != null) {
                runnable.run();
            }
            if (iRound != m3SliderView.val) {
                m3SliderView.val = iRound;
                if (styleIntConsumer != null) {
                    styleIntConsumer.accept(iRound);
                }
            }
            view.invalidate();
            return true;
        }
        if (actionMasked == 2) {
            if (iRound != m3SliderView.val) {
                m3SliderView.val = iRound;
                if (styleIntConsumer != null) {
                    styleIntConsumer.accept(iRound);
                }
            }
            view.invalidate();
            return true;
        }
        if (actionMasked != 1 && actionMasked != 3) {
            return false;
        }
        zArr[0] = false;
        if (view.getParent() != null) {
            view.getParent().requestDisallowInterceptTouchEvent(false);
        }
        if (actionMasked == 1 && iRound != m3SliderView.val) {
            m3SliderView.val = iRound;
            if (styleIntConsumer != null) {
                styleIntConsumer.accept(iRound);
            }
        }
        view.invalidate();
        return true;
    }

    static /* synthetic */ void lambda$delegatePrefClick$130(CharSequence[] charSequenceArr, ListPreference listPreference, SharedPreferences sharedPreferences, PreferenceActivity preferenceActivity, int i) {
        if (i < 0 || i >= charSequenceArr.length || charSequenceArr[i] == null) {
            return;
        }
        String string = charSequenceArr[i].toString();
        if (!TextUtils.isEmpty(listPreference.getKey())) {
            sharedPreferences.edit().putString(listPreference.getKey(), string).commit();
            String key = listPreference.getKey();
            if (key.startsWith("lo") || key.startsWith("L.") || key.startsWith("DIY")) {
                ModernKit.onNativeLayoutSelected();
            }
        }
        listPreference.setValue(string);
        if (listPreference.getOnPreferenceChangeListener() != null) {
            listPreference.getOnPreferenceChangeListener().onPreferenceChange(listPreference, string);
        }
        if (S.s != null) {
            S.s.l();
        }
        ModernKit.liveRefresh();
        List<PreferenceGroup> list = sSaStack.get(preferenceActivity);
        if (list == null || list.isEmpty()) {
            return;
        }
        sSaAnimDir = 0;
        renderSaGroup(preferenceActivity, list.get(list.size() - 1));
    }

    static /* synthetic */ void lambda$delegatePrefClick$131(EditText editText, EditTextPreference editTextPreference, SharedPreferences sharedPreferences, PreferenceActivity preferenceActivity) {
        String string = editText.getText() != null ? editText.getText().toString() : M.N;
        if (!TextUtils.isEmpty(editTextPreference.getKey())) {
            sharedPreferences.edit().putString(editTextPreference.getKey(), string).commit();
        }
        editTextPreference.setText(string);
        if (editTextPreference.getOnPreferenceChangeListener() != null) {
            editTextPreference.getOnPreferenceChangeListener().onPreferenceChange(editTextPreference, string);
        }
        if (S.s != null) {
            S.s.l();
        }
        ModernKit.liveRefresh();
        List<PreferenceGroup> list = sSaStack.get(preferenceActivity);
        if (list == null || list.isEmpty()) {
            return;
        }
        sSaAnimDir = 0;
        renderSaGroup(preferenceActivity, list.get(list.size() - 1));
    }

    static /* synthetic */ void lambda$handleRestoreSavedSettingsClick$138(Activity activity, Runnable runnable) {
        boolean zRestoreFromSavedSettingsTxt = restoreFromSavedSettingsTxt(activity);
        ModernKit.showChangeToast(activity, zRestoreFromSavedSettingsTxt ? "Settings restored from settings.txt" : "Failed to restore settings.txt");
        if (!zRestoreFromSavedSettingsTxt || runnable == null) {
            return;
        }
        runnable.run();
    }

    static /* synthetic */ void lambda$makeSwitchRow$137(GboardSwitch gboardSwitch, SwitchCallback switchCallback, View view) {
        boolean z = !gboardSwitch.isChecked();
        gboardSwitch.setChecked(z, true);
        if (switchCallback != null) {
            switchCallback.onChanged(gboardSwitch, z);
        }
    }

    static /* synthetic */ void lambda$populateSaGroupItems$127(CheckBoxPreference checkBoxPreference, String str, SharedPreferences sharedPreferences, PreferenceActivity preferenceActivity, PreferenceGroup preferenceGroup, GboardSwitch gboardSwitch, boolean z) {
        checkBoxPreference.setChecked(z);
        if (!TextUtils.isEmpty(str)) {
            writeBoolPref(sharedPreferences, str, z);
        }
        ModernKit.liveRefresh();
        renderSaGroup(preferenceActivity, preferenceGroup);
    }

    static /* synthetic */ void lambda$populateSaGroupItems$128(boolean z, PreferenceActivity preferenceActivity, boolean z2, boolean z3, PreferenceGroup preferenceGroup, Preference preference, boolean z4, View view) {
        List<PreferenceGroup> list;
        if (z) {
            openCustomPage(preferenceActivity, "style_pos");
            return;
        }
        if (z2) {
            openCustomPage(preferenceActivity, "misc");
            return;
        }
        if (z3) {
            openCustomPage(preferenceActivity, "clipboard");
            return;
        }
        if (preferenceGroup.getPreferenceCount() <= 0 || (list = sSaStack.get(preferenceActivity)) == null) {
            delegatePrefClick(preferenceActivity, preference, z4);
            return;
        }
        list.add(preferenceGroup);
        sSaAnimDir = 1;
        renderSaGroup(preferenceActivity, preferenceGroup);
    }

    static /* synthetic */ void lambda$renderClipboardPage$39(SharedPreferences sharedPreferences, int i) {
        sharedPreferences.edit().putInt(ModernKit.PREF_CLIPBOARD_LIMIT, i).commit();
        if (sharedPreferences.getBoolean(ModernKit.PREF_CLIPBOARD_UNLIMITED, true)) {
            return;
        }
        sharedPreferences.edit().putString("CM.sz", String.valueOf(i)).commit();
        if (M.i == null || M.i.cm == null) {
            return;
        }
        M.i.cm.sz = i;
    }

    static /* synthetic */ void lambda$renderClipboardPage$40(SharedPreferences sharedPreferences, LinearLayout linearLayout, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean(ModernKit.PREF_CLIPBOARD_UNLIMITED, z).commit();
        linearLayout.setVisibility(z ? 8 : 0);
        int iMax = Math.max(1, sharedPreferences.getInt(ModernKit.PREF_CLIPBOARD_LIMIT, 100));
        sharedPreferences.edit().putString("CM.sz", z ? "9999" : String.valueOf(iMax)).commit();
        if (M.i == null || M.i.cm == null) {
            return;
        }
        CM cm = M.i.cm;
        if (z) {
            iMax = Math.max(16, M.i.cm.l.size());
        }
        cm.sz = iMax;
    }

    static /* synthetic */ void lambda$renderClipboardPage$42(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean("CM.pp", z).commit();
        if (S.s != null) {
            S.s.l();
        }
    }

    static /* synthetic */ void lambda$renderClipboardPage$43(Activity activity) {
        if (M.i == null || M.i.cm == null) {
            ModernKit.clearClipboardHistory();
        } else {
            M.i.cm.rs();
        }
        ModernKit.showChangeToast(activity, "Clipboard history cleared");
    }

    static /* synthetic */ void lambda$renderClipboardPage$44(final Activity activity, Palette palette, View view) {
        TextView textView = new TextView(activity);
        textView.setText("Delete all clipboard history? This action cannot be undone.");
        textView.setTextColor(palette.txtSecondary);
        textView.setTextSize(2, 14.0f);
        textView.setPadding(dp(activity, 22), dp(activity, 4), dp(activity, 22), dp(activity, 12));
        showCompactModalDialog(activity, palette, "Clear All Clipboard History", textView, "Delete", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda52
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$renderClipboardPage$43(activity);
            }
        }, "Cancel");
    }

    static /* synthetic */ void lambda$renderDomainPage$38(SharedPreferences sharedPreferences, EditText editText, EditText editText2, Activity activity, View view) {
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        Editable text = editText.getText();
        String string = M.N;
        SharedPreferences.Editor editorPutString = editorEdit.putString("S.dm", text != null ? editText.getText().toString() : M.N);
        if (editText2.getText() != null) {
            string = editText2.getText().toString();
        }
        editorPutString.putString("S.at", string).commit();
        if (S.s != null) {
            S.s.l();
        }
        ModernKit.showChangeToast(activity, "Domains & Emails saved");
        handleBackPressed(activity);
    }

    static /* synthetic */ void lambda$renderMainHome$21(Activity activity, View view) {
        view.jumpDrawablesToCurrentState();
        openSaSection(activity, M.N, "Gesture & Press");
    }

    static /* synthetic */ void lambda$renderMainHome$24(Activity activity, View view) {
        Preference preferenceFindPreferenceByKeyOrTitle;
        view.jumpDrawablesToCurrentState();
        if (M.v != null && M.i != null) {
            M.v.abt(activity);
        } else {
            if (!(activity instanceof PreferenceActivity) || (preferenceFindPreferenceByKeyOrTitle = findPreferenceByKeyOrTitle(((PreferenceActivity) activity).getPreferenceScreen(), "abt", "About")) == null || preferenceFindPreferenceByKeyOrTitle.getOnPreferenceClickListener() == null) {
                return;
            }
            preferenceFindPreferenceByKeyOrTitle.getOnPreferenceClickListener().onPreferenceClick(preferenceFindPreferenceByKeyOrTitle);
        }
    }

    static /* synthetic */ void lambda$renderMiscPage$56(SharedPreferences sharedPreferences, Activity activity, GboardSwitch gboardSwitch, boolean z) {
        sCachedHomeRoot = null;
        sCachedHomeAct = null;
        sharedPreferences.edit().putBoolean("V.dt", z).commit();
        if (M.v != null) {
            M.v.dt = z;
        }
        if (S.s != null) {
            S.s.l();
        }
        ModernKit.liveRefresh();
        refreshMiscPage(activity);
    }

    static /* synthetic */ void lambda$renderMiscPage$57(SharedPreferences sharedPreferences, Activity activity, GboardSwitch gboardSwitch, boolean z) {
        sCachedHomeRoot = null;
        sCachedHomeAct = null;
        sharedPreferences.edit().putBoolean("L.ncb", z).commit();
        if (S.s != null) {
            S.s.l();
        }
        ModernKit.liveRefresh();
        refreshMiscPage(activity);
    }

    static /* synthetic */ void lambda$renderMiscPage$58(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean(ModernKit.PREF_HIDE_CHANGE_POPUP, z).commit();
        ModernKit.logEvent("CONFIG", "PREF_HIDE_CHANGE_POPUP=" + z);
    }

    static /* synthetic */ void lambda$renderMiscPage$59(SharedPreferences sharedPreferences, int i) {
        sharedPreferences.edit().putString("K.snd", String.valueOf(i)).commit();
        if (S.s != null) {
            S.s.l();
            S.s.snd = i / 100.0f;
        }
    }

    static /* synthetic */ void lambda$renderMiscPage$61(SharedPreferences sharedPreferences, int i) {
        sharedPreferences.edit().putString("K.vb", String.valueOf(i)).commit();
        if (S.s != null) {
            S.s.l();
            S.s.vb = i;
        }
    }

    static /* synthetic */ void lambda$renderMiscPage$63(SharedPreferences sharedPreferences, Activity activity, int i) {
        sharedPreferences.edit().putString("I.shk", String.valueOf(i)).commit();
        if (S.s != null) {
            S.s.l();
        }
        refreshMiscPage(activity);
    }

    static /* synthetic */ void lambda$renderMiscPage$65(SharedPreferences sharedPreferences, int i) {
        sharedPreferences.edit().putString("I.shs", String.valueOf(i)).commit();
        if (S.s != null) {
            S.s.l();
        }
    }

    static /* synthetic */ void lambda$renderMiscPage$67(String[] strArr, Activity activity, String[] strArr2, int i) {
        try {
            Intent intent = new Intent(strArr[i]);
            intent.setPackage(activity.getPackageName());
            if (i == 0) {
                intent.putExtra("thm", true);
            }
            activity.startActivity(intent);
        } catch (Throwable th) {
            ModernKit.logError("UI", "Import/Export launch error: " + strArr[i], th);
            Toast.makeText(activity, "Failed to open " + strArr2[i], 0).show();
        }
    }

    static /* synthetic */ void lambda$renderMiscPage$68(final Activity activity, Palette palette, View view) {
        final String[] strArr = {"Theme", "Settings", "Autotext", "Next Word"};
        final String[] strArr2 = {"kl.ime.oh.ie", "kl.ime.oh.ie", "kl.ime.oh.ieat", "kl.ime.oh.ienw"};
        showAlphaChoiceDialog(activity, palette, "Import | Export", strArr, -1, new IntPickCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda7
            @Override // kl.ime.go.GOKSettingsUI.IntPickCallback
            public final void onPick(int i) {
                GOKSettingsUI.lambda$renderMiscPage$67(strArr2, activity, strArr, i);
            }
        });
    }

    static /* synthetic */ void lambda$renderMiscPage$69(Activity activity) {
        try {
            File file = new File(ModernKit.getAppStorageDir(activity), "logs.txt");
            if (file.exists()) {
                new FileWriter(file, false).close();
            }
        } catch (Throwable th) {
        }
        ModernKit.showChangeToast(activity, "logs.txt dibersihkan");
    }

    static /* synthetic */ void lambda$renderMiscPage$70(final Activity activity, Palette palette, boolean z, View view) {
        String str = "No logs yet.";
        try {
            File file = new File(ModernKit.getAppStorageDir(activity), "logs.txt");
            if (file.exists()) {
                byte[] bArr = new byte[(int) Math.min(file.length(), 65536L)];
                FileInputStream fileInputStream = new FileInputStream(file);
                int i = fileInputStream.read(bArr);
                fileInputStream.close();
                if (i > 0) {
                    str = new String(bArr, 0, i, "UTF-8");
                }
            }
        } catch (Throwable th) {
        }
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextSize(2, 11.0f);
        textView.setPadding(dp(activity, 14), dp(activity, 12), dp(activity, 14), dp(activity, 12));
        textView.setTextIsSelectable(true);
        textView.setTextColor(palette.txtPrimary);
        showOptionDialog(activity, "logs.txt", textView, z, "Clear Logs", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda70
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$renderMiscPage$69(activity);
            }
        }, "Close");
    }

    static /* synthetic */ void lambda$renderMiscPage$73(Activity activity) {
        resetAllToDefaults(activity);
        ModernKit.showChangeToast(activity, "Settings reset to app defaults");
        returnToHomeAfterReset(activity);
    }

    static /* synthetic */ void lambda$renderMiscPage$74(final Activity activity, Palette palette, View view) {
        TextView textView = new TextView(activity);
        textView.setText("Reset all settings to default?");
        textView.setTextColor(palette.txtSecondary);
        textView.setTextSize(2, 14.0f);
        textView.setPadding(dp(activity, 22), dp(activity, 4), dp(activity, 22), dp(activity, 12));
        showCompactModalDialog(activity, palette, "Reset to default settings", textView, "Reset", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda141
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$renderMiscPage$73(activity);
            }
        }, "Cancel");
    }

    static /* synthetic */ void lambda$renderSaGroup$30(PreferenceActivity preferenceActivity) {
        if (handleBackPressed(preferenceActivity)) {
            return;
        }
        finishWithFastSlide(preferenceActivity);
    }

    static /* synthetic */ void lambda$renderStylePos23Page$100(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("V.bh" + str, i).commit();
        if (M.v != null) {
            M.v.bh = i;
            M.v.us();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$101(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("K.th" + str, i).commit();
        if (M.k != null) {
            M.k.th1 = i;
        }
        if (M.v != null) {
            M.v.us();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$102(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("V.brh" + str, i).commit();
        if (M.v != null) {
            M.v.brh = i;
            M.v.us();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$103(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("V.tm" + str, i).commit();
        if (M.v != null) {
            M.v.tm = i;
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$104(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("V.bm" + str, i).commit();
        if (M.v != null) {
            M.v.bm = i;
            M.v.us();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$105(Activity activity) {
        if (activity.isFinishing()) {
            return;
        }
        sSaAnimDir = 0;
        renderStylePos23Page(activity);
    }

    static /* synthetic */ void lambda$renderStylePos23Page$106(final Activity activity, boolean[] zArr, LinearLayout linearLayout, View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        int i9 = i3 - i;
        int i10 = i4 - i2;
        if (i9 <= 0 || i10 <= 0) {
            return;
        }
        boolean z = activity.getResources().getConfiguration().orientation == 2 || i9 > i10;
        if (z != zArr[0]) {
            zArr[0] = z;
            linearLayout.post(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda66
                @Override // java.lang.Runnable
                public final void run() {
                    GOKSettingsUI.lambda$renderStylePos23Page$105(activity);
                }
            });
        }
    }

    static /* synthetic */ void lambda$renderStylePos23Page$94(SharedPreferences sharedPreferences, int i) {
        float f = (i * 30.0f) / 100.0f;
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        editorEdit.putFloat("K.rx", f);
        editorEdit.putFloat("K.rxl", f);
        editorEdit.putFloat("K.rxL", f);
        editorEdit.commit();
        if (M.k != null) {
            M.k.rx = f;
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$95(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("K.gw" + str, i).commit();
        if (M.k != null) {
            M.k.gw = i;
        }
        if (M.v != null) {
            M.v.us();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$96(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("K.gh" + str, i).commit();
        if (M.k != null) {
            M.k.gh = i;
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$97(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("K.pd" + str, i).commit();
        if (M.k != null) {
            M.k.pd = i;
        }
        if (M.v != null) {
            M.v.us();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$98(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("K.fs" + str, i).commit();
        if (M.k != null) {
            M.k.fs = i;
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos23Page$99(SharedPreferences sharedPreferences, String str, int i) {
        sharedPreferences.edit().putInt("K.fs2" + str, i).commit();
        if (M.k != null) {
            M.k.fs2 = i;
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos4Page$108(int i, SharedPreferences sharedPreferences, String str, int i2) {
        int i3 = ((i2 * i) + 99) / 100;
        V v = M.v;
        if (v != null) {
            v.mX = i3;
            v.snap();
            v.update();
        }
        sharedPreferences.edit().putInt("V.X" + str, i3).commit();
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos4Page$109(int i, SharedPreferences sharedPreferences, String str, int i2) {
        int i3 = ((i2 * i) + 99) / 100;
        sharedPreferences.edit().putInt("V.Y" + str, i3).commit();
        V v = M.v;
        if (v != null) {
            v.mY = i3;
            v.snap();
            v.update();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos4Page$110(int i, SharedPreferences sharedPreferences, String str, int i2) {
        int i3 = ((i * i2) + 99) / 100;
        sharedPreferences.edit().putInt("V.W" + str, i3).commit();
        V v = M.v;
        if (v != null) {
            v.mW = i3;
            v.us();
            v.update();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos4Page$111(int i, SharedPreferences sharedPreferences, String str, int i2) {
        int i3 = ((i2 * i) + 99) / 100;
        sharedPreferences.edit().putInt("V.H" + str, i3).commit();
        V v = M.v;
        if (v != null) {
            v.mH = i3;
            int i4 = i - i3;
            if (i4 < 0) {
                i4 = 0;
            }
            v.mY = i4;
            v.us();
            v.snap();
            v.update();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos4Page$112(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean("V.fd", z).commit();
        V.fd = z;
        if (M.v != null) {
            M.v.snap();
            M.v.update();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePos4Page$113(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean("V.ds", z).commit();
        V.ds = z;
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$79(Activity activity, boolean z, View view) {
        List<String> list = sCustomStack.get(activity);
        if (list != null && !list.isEmpty()) {
            sPendingCustomStack = new ArrayList(list);
        }
        activity.setRequestedOrientation(z ? 1 : 0);
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$80(SharedPreferences sharedPreferences, Activity activity, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean("K.ss1", z).commit();
        if (M.k != null) {
            M.k.sh = z;
        }
        ModernKit.liveRefresh();
        sSaAnimDir = 0;
        renderStylePosMainPage(activity);
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$81(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean("K.sal", z).commit();
        if (M.k != null) {
            M.k.sal1 = z;
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$82(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean("K.au", z).commit();
        if (M.k != null) {
            M.k.auc = z;
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$83(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean("V.FB", z).commit();
        V.fb = z;
        if (V.p != null) {
            V.p.setFakeBoldText(z);
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$84(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean("V.fd", z).commit();
        V.fd = z;
        if (S.s != null) {
            S.s.l();
        }
        if (M.v != null) {
            M.v.ls();
            M.v.us();
            M.v.iv();
        }
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$85(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean("K.pp", z).commit();
        if (S.s != null) {
            S.s.pp = z;
            S.s.l();
        }
        ModernKit.liveRefresh();
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$88(Activity activity, View view) {
        if (M.v == null || M.i == null) {
            Toast.makeText(activity, "Tap the test typing field first to activate the keyboard", 0).show();
            return;
        }
        Intent intent = new Intent(activity, (Class<?>) SP.class);
        intent.putExtra("stl", 0);
        activity.startActivity(intent);
        applyDefaultSlideTransition(activity);
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$89(Activity activity, View view) {
        if (M.v == null || M.i == null) {
            Toast.makeText(activity, "Tap the test typing field first to activate the keyboard", 0).show();
        } else {
            activity.startActivity(new Intent(activity, (Class<?>) SP.class));
            applyDefaultSlideTransition(activity);
        }
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$90(Activity activity) {
        if (activity.isFinishing()) {
            return;
        }
        sSaAnimDir = 0;
        renderStylePosMainPage(activity);
    }

    static /* synthetic */ void lambda$renderStylePosMainPage$91(final Activity activity, boolean[] zArr, Button button, LinearLayout linearLayout, View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        int i9 = i3 - i;
        int i10 = i4 - i2;
        if (i9 <= 0 || i10 <= 0) {
            return;
        }
        boolean z = activity.getResources().getConfiguration().orientation == 2 || i9 > i10;
        if (z != zArr[0]) {
            zArr[0] = z;
            button.setText(z ? "Screen Mode: Landscape" : "Screen Mode: Portrait");
            linearLayout.post(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda32
                @Override // java.lang.Runnable
                public final void run() {
                    GOKSettingsUI.lambda$renderStylePosMainPage$90(activity);
                }
            });
        }
    }

    static /* synthetic */ void lambda$renderUserDictionaryPage$48(Activity activity) {
        if (handleBackPressed(activity)) {
            return;
        }
        finishWithFastSlide(activity);
    }

    static /* synthetic */ void lambda$renderUserDictionaryPage$50(Activity activity) {
        try {
            activity.getContentResolver().delete(UserDictionary.Words.CONTENT_URI, null, null);
            ImeNavColor.invalidateShortcuts();
            ImeNavColor.reloadShortcuts(activity);
            ModernKit.showChangeToast(activity, "User Dictionary dikosongkan");
        } catch (Throwable th) {
            Toast.makeText(activity, "Failed to clear User Dictionary", 0).show();
        }
        sSaAnimDir = 0;
        renderUserDictionaryPage(activity);
    }

    static /* synthetic */ void lambda$renderUserDictionaryPage$51(final Activity activity, Palette palette, int i) {
        if (i == 0) {
            try {
                Intent intent = new Intent("kl.ime.oh.ieud");
                intent.setPackage(activity.getPackageName());
                activity.startActivity(intent);
                return;
            } catch (Throwable th) {
                Toast.makeText(activity, "Failed to open User Dictionary Import/Export", 0).show();
                return;
            }
        }
        if (i == 1) {
            sSaAnimDir = 0;
            renderUserDictionaryPage(activity);
        } else if (i == 2) {
            TextView textView = new TextView(activity);
            textView.setText("Delete all words in User Dictionary? This action cannot be undone.");
            textView.setTextColor(palette.txtSecondary);
            textView.setTextSize(2, 14.0f);
            textView.setPadding(dp(activity, 22), dp(activity, 4), dp(activity, 22), dp(activity, 12));
            showCompactModalDialog(activity, palette, "Clear All", textView, "Delete", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda137
                @Override // java.lang.Runnable
                public final void run() {
                    GOKSettingsUI.lambda$renderUserDictionaryPage$50(activity);
                }
            }, "Cancel");
        }
    }

    static /* synthetic */ void lambda$renderUserDictionaryPage$53(SharedPreferences sharedPreferences, GboardSwitch gboardSwitch, boolean z) {
        sharedPreferences.edit().putBoolean(ModernKit.PREF_SAVE_CLIP_TO_UD, z).commit();
        ModernKit.logEvent("CONFIG", "PREF_SAVE_CLIP_TO_UD=" + z);
    }

    static /* synthetic */ void lambda$replaceNativeSwitchesWithGboardSwitch$17(GboardSwitch gboardSwitch, Switch r2, View view) {
        boolean z = !gboardSwitch.isChecked();
        gboardSwitch.setChecked(z, true);
        r2.setChecked(z);
    }

    static /* synthetic */ void lambda$setupModernColorPicker$144(int[] iArr, GradientDrawable gradientDrawable, View view, View view2, View view3, M3SliderView[] m3SliderViewArr, TextView[] textViewArr) {
        gradientDrawable.setColor(Color.argb(iArr[3], iArr[0], iArr[1], iArr[2]));
        view.invalidate();
        view2.invalidate();
        view3.invalidate();
        for (int i = 0; i < 4; i++) {
            if (m3SliderViewArr[i] != null) {
                m3SliderViewArr[i].setValue(iArr[i]);
            }
            if (textViewArr[i] != null) {
                textViewArr[i].setText(String.valueOf(iArr[i]));
            }
        }
    }

    static /* synthetic */ void lambda$setupModernColorPicker$145(boolean[] zArr, int[] iArr, SeekBar[] seekBarArr) {
        zArr[0] = true;
        for (int i = 0; i < 4; i++) {
            try {
                int iMax = Math.max(0, Math.min(100, Math.round((iArr[i] * 100.0f) / 255.0f)));
                if (seekBarArr[i] != null) {
                    seekBarArr[i].setProgress(iMax);
                    if (M.v != null && M.v.sbcl != null) {
                        M.v.sbcl.onProgressChanged(seekBarArr[i], iMax, true);
                    }
                }
            } finally {
                zArr[0] = false;
            }
        }
    }

    static /* synthetic */ void lambda$setupModernColorPicker$146(int[] iArr, int i, TextView textView, float[] fArr, GradientDrawable gradientDrawable, View view, View view2, View view3, boolean[] zArr, SeekBar[] seekBarArr, int i2) {
        iArr[i] = i2;
        textView.setText(String.valueOf(i2));
        Color.RGBToHSV(iArr[0], iArr[1], iArr[2], fArr);
        gradientDrawable.setColor(Color.argb(iArr[3], iArr[0], iArr[1], iArr[2]));
        view.invalidate();
        view2.invalidate();
        view3.invalidate();
        zArr[0] = true;
        try {
            int iMax = Math.max(0, Math.min(100, Math.round((i2 * 100.0f) / 255.0f)));
            if (seekBarArr[i] != null) {
                seekBarArr[i].setProgress(iMax);
                if (M.v != null && M.v.sbcl != null) {
                    M.v.sbcl.onProgressChanged(seekBarArr[i], iMax, true);
                }
            }
        } finally {
            zArr[0] = false;
        }
    }

    static /* synthetic */ boolean lambda$setupModernColorPicker$147(float[] fArr, int[] iArr, Runnable runnable, Runnable runnable2, View view, MotionEvent motionEvent) {
        if (motionEvent == null) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0 && actionMasked != 2) {
            if (actionMasked != 1 && actionMasked != 3) {
                return false;
            }
            if (view.getParent() != null) {
                view.getParent().requestDisallowInterceptTouchEvent(false);
            }
            return true;
        }
        if (view.getParent() != null) {
            view.getParent().requestDisallowInterceptTouchEvent(true);
        }
        int iMax = Math.max(1, view.getWidth());
        int iMax2 = Math.max(1, view.getHeight());
        fArr[1] = Math.max(0.0f, Math.min(1.0f, motionEvent.getX() / iMax));
        fArr[2] = Math.max(0.0f, Math.min(1.0f, 1.0f - (motionEvent.getY() / iMax2)));
        int iHSVToColor = Color.HSVToColor(fArr);
        iArr[0] = Color.red(iHSVToColor);
        iArr[1] = Color.green(iHSVToColor);
        iArr[2] = Color.blue(iHSVToColor);
        runnable.run();
        runnable2.run();
        return true;
    }

    static /* synthetic */ boolean lambda$setupModernColorPicker$148(float[] fArr, int[] iArr, Runnable runnable, Runnable runnable2, View view, MotionEvent motionEvent) {
        if (motionEvent == null) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0 && actionMasked != 2) {
            if (actionMasked != 1 && actionMasked != 3) {
                return false;
            }
            if (view.getParent() != null) {
                view.getParent().requestDisallowInterceptTouchEvent(false);
            }
            return true;
        }
        if (view.getParent() != null) {
            view.getParent().requestDisallowInterceptTouchEvent(true);
        }
        fArr[0] = Math.max(0.0f, Math.min(359.9f, (1.0f - (motionEvent.getY() / Math.max(1, view.getHeight()))) * 360.0f));
        int iHSVToColor = Color.HSVToColor(fArr);
        iArr[0] = Color.red(iHSVToColor);
        iArr[1] = Color.green(iHSVToColor);
        iArr[2] = Color.blue(iHSVToColor);
        runnable.run();
        runnable2.run();
        return true;
    }

    static /* synthetic */ void lambda$setupModernColorPicker$149(int i, int i2, int i3, int i4, int[] iArr, float[] fArr, Runnable runnable, Runnable runnable2, Activity activity, View view) {
        int iArgb = Color.argb(i, i2, i3, i4);
        if (M.v != null && M.v.ci >= 0 && M.v.ci < DEFAULT_CO_COLORS.length) {
            iArgb = DEFAULT_CO_COLORS[M.v.ci];
        }
        iArr[0] = Color.red(iArgb);
        iArr[1] = Color.green(iArgb);
        iArr[2] = Color.blue(iArgb);
        iArr[3] = Color.alpha(iArgb);
        Color.RGBToHSV(iArr[0], iArr[1], iArr[2], fArr);
        runnable.run();
        runnable2.run();
        ModernKit.showChangeToast(activity, "Colors reset to default");
    }

    static /* synthetic */ void lambda$showAlphaChoiceDialog$77(Dialog[] dialogArr, IntPickCallback intPickCallback, int i, View view) {
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        if (intPickCallback != null) {
            intPickCallback.onPick(i);
        }
    }

    static /* synthetic */ void lambda$showAlphaPercentDialog$75(int[] iArr, TextView textView, int i) {
        iArr[0] = i;
        textView.setText(i + "%");
    }

    static /* synthetic */ void lambda$showAlphaPercentDialog$76(IntPickCallback intPickCallback, int[] iArr) {
        if (intPickCallback != null) {
            intPickCallback.onPick(iArr[0]);
        }
    }

    static /* synthetic */ void lambda$showCompactModalDialog$20(Runnable runnable, Dialog dialog, View view) {
        if (runnable != null) {
            runnable.run();
        }
        dialog.dismiss();
    }

    static /* synthetic */ void lambda$showDiyLayoutEditorDialog$37(EditText editText, SharedPreferences sharedPreferences, String str, PreferenceActivity preferenceActivity, PreferenceGroup preferenceGroup) {
        String string = editText.getText().toString();
        sharedPreferences.edit().putString(str + "in", string).putString(str + ".Lin", string).putString("DIYs..Lin", str).putString("DIYs.in", str).putInt(ModernKit.PREF_LAYOUT, 0).commit();
        try {
            if (S.s != null) {
                S.s.l();
            }
        } catch (Throwable th) {
        }
        ModernKit.liveRefresh();
        ModernKit.showChangeToast(preferenceActivity, "DIY layout saved");
        renderSaGroup(preferenceActivity, preferenceGroup);
    }

    static /* synthetic */ void lambda$showFullPageDialog$10(Activity activity, Dialog dialog) {
        resetAllToDefaults(activity);
        ModernKit.showChangeToast(activity, "Settings reset to app defaults");
        dialog.dismiss();
        returnToHomeAfterReset(activity);
    }

    static /* synthetic */ void lambda$showFullPageDialog$11(final Activity activity, Palette palette, final Dialog dialog, View view) {
        TextView textView = new TextView(activity);
        textView.setText("Reset all settings to default?");
        textView.setTextColor(palette.txtSecondary);
        textView.setTextSize(2, 14.0f);
        textView.setPadding(dp(activity, 22), dp(activity, 4), dp(activity, 22), dp(activity, 12));
        showCompactModalDialog(activity, palette, "Reset to default settings", textView, "Reset", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$showFullPageDialog$10(activity, dialog);
            }
        }, "Cancel");
    }

    static /* synthetic */ void lambda$showFullPageDialog$12(boolean[] zArr, SharedPreferences sharedPreferences, Button[] buttonArr, Palette palette, Activity activity, View view) {
        zArr[0] = !zArr[0];
        sharedPreferences.edit().putBoolean("modern_log_crash_only", zArr[0]).commit();
        sLogCrashOnly = Boolean.valueOf(zArr[0]);
        buttonArr[0].setText(zArr[0] ? "Record: Crash, Error & Log" : "Record: All Activity");
        buttonArr[0].setTextColor(zArr[0] ? ModernKit.getAppSelectedPillFg(activity, palette.dark) : palette.txtPrimary);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(zArr[0] ? ModernKit.getAppSelectedPillBg(activity, palette.dark) : palette.inputBg);
        gradientDrawable.setCornerRadius(dp(activity, 14));
        buttonArr[0].setBackground(new RippleDrawable(ColorStateList.valueOf(palette.ripple), gradientDrawable, null));
    }

    static /* synthetic */ void lambda$showFullPageDialog$14(Dialog dialog, Activity activity, DialogInterface dialogInterface) {
        if (sActiveMiscDialog == dialog) {
            sActiveMiscDialog = null;
            if (sMiscThemeDirty) {
                sMiscThemeDirty = false;
                if (activity instanceof PreferenceActivity) {
                    stylePreferenceActivity((PreferenceActivity) activity);
                } else {
                    renderMainHome(activity);
                }
            }
        }
    }

    static /* synthetic */ void lambda$showFullPageDialog$15(Activity activity, LinearLayout linearLayout) {
        try {
            Animation animationLoadPageTransitionXml = loadPageTransitionXml(activity);
            long duration = (animationLoadPageTransitionXml == null || animationLoadPageTransitionXml.getDuration() <= 0) ? 400L : animationLoadPageTransitionXml.getDuration();
            Interpolator decelerateInterpolator = (animationLoadPageTransitionXml == null || animationLoadPageTransitionXml.getInterpolator() == null) ? new DecelerateInterpolator() : animationLoadPageTransitionXml.getInterpolator();
            linearLayout.animate().cancel();
            linearLayout.animate().translationX(0.0f).setDuration(duration).setInterpolator(decelerateInterpolator).withLayer().start();
        } catch (Throwable th) {
        }
    }

    static /* synthetic */ void lambda$showFullPageDialog$16(Dialog dialog) {
        try {
            if (dialog.isShowing()) {
                dialog.dismiss();
            }
        } catch (Throwable th) {
        }
    }

    static /* synthetic */ void lambda$showFullPageDialog$3(Dialog dialog) {
        try {
            if (dialog.isShowing()) {
                dialog.dismiss();
            }
        } catch (Throwable th) {
        }
    }

    static /* synthetic */ void lambda$showFullPageDialog$4(Activity activity, LinearLayout linearLayout, final Dialog dialog) {
        try {
            float f = activity.getResources().getDisplayMetrics().widthPixels;
            linearLayout.animate().cancel();
            Animation animationLoadPageTransitionXml = loadPageTransitionXml(activity);
            linearLayout.animate().translationX(f).setDuration((animationLoadPageTransitionXml == null || animationLoadPageTransitionXml.getDuration() <= 0) ? 400L : animationLoadPageTransitionXml.getDuration()).setInterpolator((animationLoadPageTransitionXml == null || animationLoadPageTransitionXml.getInterpolator() == null) ? new DecelerateInterpolator() : animationLoadPageTransitionXml.getInterpolator()).withLayer().withEndAction(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda113
                @Override // java.lang.Runnable
                public final void run() {
                    GOKSettingsUI.lambda$showFullPageDialog$3(dialog);
                }
            }).start();
        } catch (Throwable th) {
            try {
                dialog.dismiss();
            } catch (Throwable th2) {
            }
        }
    }

    static /* synthetic */ boolean lambda$showFullPageDialog$6(Runnable runnable, DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
        if (i != 4 || keyEvent.getAction() != 1) {
            return false;
        }
        runnable.run();
        return true;
    }

    static /* synthetic */ void lambda$showFullPageDialog$7(Runnable runnable, Dialog dialog, View view) {
        runnable.run();
        dialog.dismiss();
    }

    static /* synthetic */ void lambda$showFullPageDialog$8(Dialog dialog, Activity activity) {
        dialog.dismiss();
        returnToHomeAfterReset(activity);
    }

    static /* synthetic */ void lambda$showKeyboardMaterialListDialog$1(Dialog dialog, DialogInterface.OnClickListener onClickListener, int i, View view) {
        try {
            dialog.dismiss();
        } catch (Throwable th) {
        }
        if (onClickListener != null) {
            onClickListener.onClick(dialog, i);
        }
    }

    static /* synthetic */ void lambda$showMaterialKeyboardMenu$139(AlertDialog alertDialog, DialogInterface.OnClickListener onClickListener, int i, View view) {
        try {
            alertDialog.dismiss();
        } catch (Throwable th) {
        }
        if (onClickListener != null) {
            onClickListener.onClick(alertDialog, i);
        }
    }

    static /* synthetic */ void lambda$showUserDictionaryEntryDialog$45(Activity activity, long j, Dialog[] dialogArr, View view) {
        try {
            activity.getContentResolver().delete(UserDictionary.Words.CONTENT_URI, "_id=?", new String[]{String.valueOf(j)});
            ImeNavColor.invalidateShortcuts();
            ImeNavColor.reloadShortcuts(activity);
            ModernKit.showChangeToast(activity, "Entry deleted");
        } catch (Throwable th) {
            Toast.makeText(activity, "Failed to delete entry", 0).show();
        }
        if (dialogArr[0] != null) {
            dialogArr[0].dismiss();
        }
        sSaAnimDir = 0;
        renderUserDictionaryPage(activity);
    }

    static /* synthetic */ void lambda$showUserDictionaryEntryDialog$46(EditText editText, EditText editText2, Activity activity, long j) {
        Editable text = editText.getText();
        String strTrim = M.N;
        String strTrim2 = text != null ? editText.getText().toString().trim() : M.N;
        if (editText2.getText() != null) {
            strTrim = editText2.getText().toString().trim();
        }
        if (strTrim2.isEmpty()) {
            return;
        }
        try {
            ContentValues contentValues = new ContentValues(2);
            contentValues.put("word", strTrim2);
            if (strTrim.isEmpty()) {
                strTrim = null;
            }
            contentValues.put("shortcut", strTrim);
            activity.getContentResolver().update(UserDictionary.Words.CONTENT_URI, contentValues, "_id=?", new String[]{String.valueOf(j)});
            ImeNavColor.invalidateShortcuts();
            ImeNavColor.reloadShortcuts(activity);
            ModernKit.showChangeToast(activity, "Entry updated");
        } catch (Throwable th) {
            Toast.makeText(activity, "Failed to update entry", 0).show();
        }
        sSaAnimDir = 0;
        renderUserDictionaryPage(activity);
    }

    static /* synthetic */ void lambda$showUserDictionaryEntryDialog$47(EditText editText, EditText editText2, Activity activity) {
        Editable text = editText.getText();
        String strTrim = M.N;
        String strTrim2 = text != null ? editText.getText().toString().trim() : M.N;
        if (editText2.getText() != null) {
            strTrim = editText2.getText().toString().trim();
        }
        if (strTrim2.isEmpty()) {
            return;
        }
        try {
            ContentValues contentValues = new ContentValues(5);
            contentValues.put("word", strTrim2);
            contentValues.put("frequency", (Integer) 250);
            contentValues.put("locale", Locale.getDefault().toString());
            contentValues.put("appid", (Integer) 0);
            if (!strTrim.isEmpty()) {
                contentValues.put("shortcut", strTrim);
            }
            try {
                activity.getContentResolver().delete(UserDictionary.Words.CONTENT_URI, "word=?", new String[]{strTrim2});
            } catch (Throwable th) {
            }
            activity.getContentResolver().insert(UserDictionary.Words.CONTENT_URI, contentValues);
            ImeNavColor.invalidateShortcuts();
            ImeNavColor.reloadShortcuts(activity);
            ModernKit.showChangeToast(activity, "Added to User Dictionary");
        } catch (Throwable th2) {
            Toast.makeText(activity, "Failed to add to User Dictionary", 0).show();
        }
        sSaAnimDir = 0;
        renderUserDictionaryPage(activity);
    }

    private static Animation loadPageTransitionXml(Context context) {
        ensurePageTransitionConfig(context);
        if (context == null) {
            return null;
        }
        try {
            int identifier = context.getResources().getIdentifier("greo_page_transition", "anim", context.getPackageName());
            if (identifier != 0) {
                return AnimationUtils.loadAnimation(context, identifier);
            }
        } catch (Throwable th) {
        }
        return null;
    }

    private static TextView makeCardTitle(Activity activity, Palette palette, String str) {
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextColor(palette.txtPrimary);
        textView.setTextSize(2, 15.0f);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        textView.setPadding(dp(activity, 2), 0, 0, dp(activity, 10));
        return textView;
    }

    private static Button makeChoicePill(Activity activity, Palette palette, String str, boolean z) {
        Button button = new Button(activity);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextSize(2, 13.0f);
        button.setTypeface(Typeface.create("sans-serif-medium", 0));
        button.setTextColor(z ? ModernKit.getAppSelectedPillFg(activity, palette.dark) : palette.txtPrimary);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(z ? ModernKit.getAppSelectedPillBg(activity, palette.dark) : palette.inputBg);
        gradientDrawable.setCornerRadius(dp(activity, 14));
        button.setBackground(new RippleDrawable(ColorStateList.valueOf(palette.ripple), gradientDrawable, null));
        button.setPadding(dp(activity, 10), 0, dp(activity, 10), 0);
        button.setStateListAnimator(null);
        button.setElevation(0.0f);
        button.setTranslationZ(0.0f);
        return button;
    }

    private static Drawable makeCircularRipple(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(-1);
        return new RippleDrawable(ColorStateList.valueOf(i), null, gradientDrawable);
    }

    private static Drawable makeEyeToggleDrawable(Activity activity, final int i, final boolean z) {
        final int iDp = dp(activity, 22);
        return new Drawable() { // from class: kl.ime.go.GOKSettingsUI.3
            private final Paint p = new Paint(1);

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                Rect bounds = getBounds();
                float fWidth = bounds.width();
                float fHeight = bounds.height();
                float fExactCenterX = bounds.exactCenterX();
                float fExactCenterY = bounds.exactCenterY();
                float f = 0.38f * fWidth;
                float f2 = fHeight * 0.24f;
                this.p.setColor(i);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(Math.max(2.0f, 0.085f * fWidth));
                this.p.setStrokeCap(Paint.Cap.ROUND);
                this.p.setStrokeJoin(Paint.Join.ROUND);
                Path path = new Path();
                float f3 = fExactCenterX - f;
                path.moveTo(f3, fExactCenterY);
                float f4 = 1.45f * f2;
                path.quadTo(fExactCenterX, fExactCenterY - f4, fExactCenterX + f, fExactCenterY);
                path.quadTo(fExactCenterX, f4 + fExactCenterY, f3, fExactCenterY);
                canvas.drawPath(path, this.p);
                this.p.setStyle(Paint.Style.FILL);
                canvas.drawCircle(fExactCenterX, fExactCenterY, fWidth * 0.11f, this.p);
                if (z) {
                    return;
                }
                this.p.setStyle(Paint.Style.STROKE);
                float f5 = f * 0.85f;
                float f6 = f2 * 1.15f;
                canvas.drawLine(fExactCenterX - f5, fExactCenterY + f6, fExactCenterX + f5, fExactCenterY - f6, this.p);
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
            public void setAlpha(int i2) {
                this.p.setAlpha(i2);
            }

            @Override // android.graphics.drawable.Drawable
            public void setColorFilter(ColorFilter colorFilter) {
                this.p.setColorFilter(colorFilter);
            }
        };
    }

    private static TextView makeLargePageHeader(Activity activity, Palette palette, String str) {
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextColor(palette.txtPrimary);
        textView.setTextSize(2, 28.0f);
        textView.setTypeface(Typeface.create("sans-serif", 0));
        textView.setPadding(dp(activity, 20), dp(activity, 8), dp(activity, 20), dp(activity, 14));
        return textView;
    }

    public static Drawable makeRectRipple(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-1);
        return new RippleDrawable(ColorStateList.valueOf(i), null, gradientDrawable);
    }

    private static Drawable makeRoundedRipple(int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        float f = i3;
        gradientDrawable.setCornerRadius(f);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(-1);
        gradientDrawable2.setCornerRadius(f);
        return new RippleDrawable(ColorStateList.valueOf(i2), gradientDrawable, gradientDrawable2);
    }

    private static TextView makeSectionHeader(Activity activity, Palette palette, String str) {
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextColor(palette.accent);
        textView.setTextSize(2, 13.5f);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        textView.setPadding(dp(activity, 20), dp(activity, 16), dp(activity, 20), dp(activity, 6));
        return textView;
    }

    private static LinearLayout makeSubItemRow(Activity activity, Palette palette, int i, String str, String str2, boolean z, View.OnClickListener onClickListener) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(activity, 20), dp(activity, 14), dp(activity, 20), dp(activity, 14));
        linearLayout.setMinimumHeight(dp(activity, 56));
        if (!z || onClickListener == null) {
            linearLayout.setClickable(false);
        } else {
            linearLayout.setBackground(makeRectRipple(palette.ripple));
            linearLayout.setClickable(true);
            linearLayout.setFocusable(true);
            linearLayout.setOnClickListener(onClickListener);
        }
        if (i >= 0) {
            ImageView imageView = new ImageView(activity);
            imageView.setImageDrawable(new GboardIconDrawable(i, z ? palette.iconTint : palette.txtDisabled, dp(activity, 22)));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(activity, 24), dp(activity, 24));
            layoutParams.rightMargin = dp(activity, 18);
            linearLayout.addView(imageView, layoutParams);
        }
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextColor(z ? palette.txtPrimary : palette.txtDisabled);
        textView.setTextSize(2, 16.0f);
        textView.setTypeface(Typeface.create("sans-serif", 0));
        linearLayout2.addView(textView);
        String strFlattenSummary = flattenSummary(str2);
        if (!TextUtils.isEmpty(strFlattenSummary)) {
            TextView textView2 = new TextView(activity);
            textView2.setText(strFlattenSummary);
            textView2.setTextColor(z ? palette.txtSecondary : palette.txtDisabled);
            textView2.setTextSize(2, 13.5f);
            textView2.setMaxLines(2);
            textView2.setEllipsize(TextUtils.TruncateAt.END);
            textView2.setPadding(0, dp(activity, 2), 0, 0);
            linearLayout2.addView(textView2);
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private static LinearLayout makeSwitchRow(Activity activity, Palette palette, int i, String str, String str2, boolean z, boolean z2, final SwitchCallback switchCallback) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(activity, 20), dp(activity, 14), dp(activity, 20), dp(activity, 14));
        linearLayout.setMinimumHeight(dp(activity, 56));
        if (i >= 0) {
            ImageView imageView = new ImageView(activity);
            imageView.setImageDrawable(new GboardIconDrawable(i, z2 ? palette.iconTint : palette.txtDisabled, dp(activity, 22)));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(activity, 24), dp(activity, 24));
            layoutParams.rightMargin = dp(activity, 18);
            linearLayout.addView(imageView, layoutParams);
        }
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextColor(z2 ? palette.txtPrimary : palette.txtDisabled);
        textView.setTextSize(2, 16.0f);
        textView.setTypeface(Typeface.create("sans-serif", 0));
        linearLayout2.addView(textView);
        String strFlattenSummary = flattenSummary(str2);
        if (!TextUtils.isEmpty(strFlattenSummary)) {
            TextView textView2 = new TextView(activity);
            textView2.setText(strFlattenSummary);
            textView2.setTextColor(z2 ? palette.txtSecondary : palette.txtDisabled);
            textView2.setTextSize(2, 13.5f);
            textView2.setMaxLines(2);
            textView2.setEllipsize(TextUtils.TruncateAt.END);
            textView2.setPadding(0, dp(activity, 3), 0, 0);
            linearLayout2.addView(textView2);
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.rightMargin = dp(activity, 16);
        linearLayout.addView(linearLayout2, layoutParams2);
        final GboardSwitch gboardSwitch = new GboardSwitch(activity, palette);
        gboardSwitch.setChecked(z, false);
        gboardSwitch.setEnabled(z2);
        linearLayout.addView(gboardSwitch, new LinearLayout.LayoutParams(dp(activity, 52), dp(activity, 32)));
        if (z2) {
            linearLayout.setBackground(makeRectRipple(palette.ripple));
            linearLayout.setClickable(true);
            linearLayout.setFocusable(true);
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda129
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    GOKSettingsUI.lambda$makeSwitchRow$137(gboardSwitch, switchCallback, view);
                }
            });
        }
        return linearLayout;
    }

    private static EditText makeTestEditText(Activity activity, Palette palette, String str, int i, String str2, boolean z) {
        EditText editText = new EditText(activity);
        editText.setHint(str);
        editText.setHintTextColor(palette.txtSecondary);
        editText.setTextColor(palette.txtPrimary);
        editText.setTextSize(2, 14.0f);
        editText.setInputType(i);
        editText.setMaxLines(1);
        editText.setFocusable(true);
        editText.setFocusableInTouchMode(true);
        editText.setClickable(true);
        editText.setImeOptions(z ? 6 : 5);
        if (Build.VERSION.SDK_INT >= 26) {
            if (str2 != null) {
                editText.setAutofillHints(new String[]{str2});
            }
            editText.setImportantForAutofill(1);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(palette.inputBg);
        gradientDrawable.setCornerRadius(dp(activity, 14));
        gradientDrawable.setStroke(dp(activity, 1), palette.divider);
        editText.setBackground(gradientDrawable);
        editText.setPadding(dp(activity, 14), dp(activity, 11), dp(activity, 14), dp(activity, 11));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = z ? 0 : dp(activity, 8);
        editText.setLayoutParams(layoutParams);
        return editText;
    }

    private static Button makeThemePill(Activity activity, Palette palette, String str, int i, int i2, boolean z) {
        Button button = new Button(activity);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextSize(2, 12.5f);
        button.setTypeface(Typeface.create("sans-serif-medium", 0));
        button.setTextColor(i2);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(activity, 14));
        if (z) {
            gradientDrawable.setStroke(dp(activity, 2), palette.accent);
        }
        button.setBackground(new RippleDrawable(ColorStateList.valueOf(palette.ripple), gradientDrawable, null));
        button.setPadding(dp(activity, 8), 0, dp(activity, 8), 0);
        button.setStateListAnimator(null);
        button.setElevation(0.0f);
        button.setTranslationZ(0.0f);
        return button;
    }

    private static Button makeTonalButton(Activity activity, Palette palette, String str, boolean z, View.OnClickListener onClickListener) {
        Button button = new Button(activity);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextSize(2, 13.0f);
        button.setTypeface(Typeface.create("sans-serif-medium", 0));
        button.setTextColor(z ? palette.onAccent : palette.txtPrimary);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(z ? palette.accent : palette.inputBg);
        gradientDrawable.setCornerRadius(dp(activity, 14));
        button.setBackground(new RippleDrawable(ColorStateList.valueOf(palette.ripple), gradientDrawable, null));
        button.setPadding(dp(activity, 12), 0, dp(activity, 12), 0);
        button.setStateListAnimator(null);
        button.setElevation(0.0f);
        button.setTranslationZ(0.0f);
        button.setOnClickListener(onClickListener);
        return button;
    }

    public static LinearLayout makeTonalCard(Activity activity, Palette palette) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(palette.bgCard);
        gradientDrawable.setCornerRadius(dp(activity, 20));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(dp(activity, 14), dp(activity, 14), dp(activity, 14), dp(activity, 14));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(dp(activity, 16), dp(activity, 4), dp(activity, 16), dp(activity, 12));
        linearLayout.setLayoutParams(layoutParams);
        return linearLayout;
    }

    public static void markClipboardPicked(ClipData clipData) {
        if (clipData != null) {
            try {
                if (clipData.getItemCount() > 0) {
                    CharSequence text = clipData.getItemAt(0).getText();
                    if (text == null && sAppContext != null) {
                        text = clipData.getItemAt(0).coerceToText(sAppContext);
                    }
                    sLastPickedClipText = text != null ? text.toString() : null;
                    sLastPickedClipMs = SystemClock.uptimeMillis();
                }
            } catch (Throwable th) {
            }
        }
    }

    private static void onCalcKey(String str) {
        String strSubstring;
        if ("←".equals(str)) {
            closeCalculator();
            return;
        }
        if ("C".equals(str)) {
            sCalcExpr = M.N;
            sCalcResult = M.N;
            sCalcJustEvaluated = false;
            return;
        }
        if ("⌫".equals(str)) {
            if (sCalcJustEvaluated) {
                sCalcExpr = M.N;
                sCalcResult = M.N;
                sCalcJustEvaluated = false;
                return;
            } else {
                if (sCalcExpr.isEmpty()) {
                    return;
                }
                sCalcExpr = sCalcExpr.substring(0, sCalcExpr.length() - 1);
                updateCalcLivePreview();
                return;
            }
        }
        if ("Insert".equals(str)) {
            commitCalcOutput();
            return;
        }
        if ("±".equals(str)) {
            if (!sCalcJustEvaluated || sCalcResult.isEmpty() || "Error".equals(sCalcResult)) {
                if (sCalcExpr.isEmpty()) {
                    return;
                }
                if (sCalcExpr.startsWith("-")) {
                    sCalcExpr = sCalcExpr.substring(1);
                } else {
                    sCalcExpr = "-" + sCalcExpr;
                }
                updateCalcLivePreview();
                return;
            }
            if (sCalcResult.startsWith("-")) {
                strSubstring = sCalcResult.substring(1);
            } else {
                strSubstring = "-" + sCalcResult;
            }
            sCalcExpr = strSubstring;
            sCalcJustEvaluated = false;
            updateCalcLivePreview();
            return;
        }
        if ("√".equals(str)) {
            String strEvalCalcExpr = (!sCalcJustEvaluated || sCalcResult.isEmpty() || "Error".equals(sCalcResult)) ? evalCalcExpr(sCalcExpr) : sCalcResult;
            if (strEvalCalcExpr.isEmpty() || "Error".equals(strEvalCalcExpr)) {
                return;
            }
            try {
                double d = Double.parseDouble(strEvalCalcExpr);
                if (d >= 0.0d) {
                    sCalcExpr = formatCalcDouble(Math.sqrt(d));
                    sCalcResult = M.N;
                    sCalcJustEvaluated = false;
                } else {
                    sCalcResult = "Error";
                }
                return;
            } catch (Throwable th) {
                sCalcResult = "Error";
                return;
            }
        }
        if ("%".equals(str)) {
            String strEvalCalcExpr2 = (!sCalcJustEvaluated || sCalcResult.isEmpty() || "Error".equals(sCalcResult)) ? evalCalcExpr(sCalcExpr) : sCalcResult;
            if (strEvalCalcExpr2.isEmpty() || "Error".equals(strEvalCalcExpr2)) {
                return;
            }
            try {
                sCalcExpr = formatCalcDouble(Double.parseDouble(strEvalCalcExpr2) / 100.0d);
                sCalcResult = M.N;
                sCalcJustEvaluated = false;
                return;
            } catch (Throwable th2) {
                sCalcResult = "Error";
                return;
            }
        }
        boolean z = "+".equals(str) || "-".equals(str) || "*".equals(str) || "/".equals(str);
        if (sCalcJustEvaluated) {
            if (z && !sCalcResult.isEmpty() && !"Error".equals(sCalcResult)) {
                sCalcExpr = sCalcResult;
            } else if (!z) {
                sCalcExpr = M.N;
                sCalcResult = M.N;
            }
            sCalcJustEvaluated = false;
        }
        if (",".equals(str) || ".".equals(str)) {
            String strSubstring2 = sCalcExpr.substring(Math.max(Math.max(sCalcExpr.lastIndexOf(43), sCalcExpr.lastIndexOf(45)), Math.max(sCalcExpr.lastIndexOf(42), Math.max(sCalcExpr.lastIndexOf(47), sCalcExpr.lastIndexOf(40)))) + 1);
            if (!strSubstring2.contains(".")) {
                sCalcExpr += (strSubstring2.isEmpty() ? "0." : ".");
            }
        } else if (!z) {
            sCalcExpr += str;
        } else if (!sCalcExpr.isEmpty()) {
            char cCharAt = sCalcExpr.charAt(sCalcExpr.length() - 1);
            if (cCharAt == '+' || cCharAt == '-' || cCharAt == '*' || cCharAt == '/') {
                sCalcExpr = sCalcExpr.substring(0, sCalcExpr.length() - 1) + str;
            } else {
                sCalcExpr += str;
            }
        } else if ("-".equals(str)) {
            sCalcExpr = "-";
        }
        updateCalcLivePreview();
    }

    public static void onSettingsImported(Context context) {
        if (context == null) {
            return;
        }
        ImeNavColor.invalidateShortcuts();
        ImeNavColor.reloadShortcuts(context);
        sAppContext = context.getApplicationContext();
        ModernKit.initContext(context);
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        if (S.s != null) {
            S.s.sp = defaultSharedPreferences;
            S.s.ed = defaultSharedPreferences.edit();
            if (M.l != null) {
                try {
                    S.s.l();
                } catch (Throwable th) {
                    ModernKit.logError("CONFIG", "S.s.l error", th);
                }
            }
        }
        if (M.lc != null && S.s != null) {
            try {
                if (S.s.ed == null) {
                    S.s.ed = defaultSharedPreferences.edit();
                }
                M.lc.ls();
            } catch (Throwable th2) {
            }
        }
        if (M.i != null) {
            M.i.pn = null;
            String string = defaultSharedPreferences.getString("lc", M.N);
            if (string != null && !string.isEmpty()) {
                for (String str : string.split(",")) {
                    if (str != null && !str.trim().isEmpty()) {
                        M.i.lc = str.trim();
                        break;
                    }
                }
            }
            M.i.isas = defaultSharedPreferences.getBoolean("I.sw", true);
            M.i.aA = defaultSharedPreferences.getBoolean(S.IAA, true);
            M.i.nwp = defaultSharedPreferences.getBoolean("I.nwp", false);
            M.i.pr = defaultSharedPreferences.getBoolean("I.pr", true);
            M.i.t9a = defaultSharedPreferences.getBoolean("I.t9a", true);
            M.i.t9t = defaultSharedPreferences.getBoolean("I.t9t", false);
            M.i.asw = defaultSharedPreferences.getBoolean("I.asw", true);
            M.i.ac = defaultSharedPreferences.getBoolean("I.ac", false);
            M.i.acx = defaultSharedPreferences.getBoolean("I.acx", false);
            M.i.acx2 = defaultSharedPreferences.getBoolean("I.acx2", false);
            M.i.cc = defaultSharedPreferences.getBoolean("I.cc", true);
            try {
                M.i.ld();
            } catch (Throwable th3) {
            }
            try {
                M.i.nwp();
            } catch (Throwable th4) {
            }
        }
        String strPrefSuffix = ModernKit.prefSuffix();
        if (M.v != null) {
            try {
                M.v.ls();
            } catch (Throwable th5) {
            }
            V.fb = defaultSharedPreferences.getBoolean("V.FB", false);
            V.fd = defaultSharedPreferences.getBoolean("V.fd", true);
            V.ds = defaultSharedPreferences.getBoolean("V.ds", false);
            if (V.p != null) {
                try {
                    V.p.setFakeBoldText(V.fb);
                } catch (Throwable th6) {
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
                } catch (Throwable th7) {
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
        if (defaultSharedPreferences.contains("V.co0")) {
            int length = GREO_DEFAULT_COLORS.length;
            int[] iArr = new int[length];
            for (int i2 = 0; i2 < length; i2++) {
                iArr[i2] = defaultSharedPreferences.getInt("V.co" + i2, GREO_DEFAULT_COLORS[i2]);
            }
            if (M.v != null) {
                M.v.dt = defaultSharedPreferences.getBoolean("V.dt", true);
                if (M.v.co == null || M.v.co.length < length) {
                    M.v.co = iArr;
                } else {
                    System.arraycopy(iArr, 0, M.v.co, 0, length);
                }
            }
            ModernKit.updateAutofillBarColors(context);
        } else {
            ModernKit.applyTheme(context, 7);
        }
        if (M.v != null) {
            try {
                M.v.us();
            } catch (Throwable th8) {
            }
            try {
                M.v.snap();
            } catch (Throwable th9) {
            }
            try {
                M.v.update();
            } catch (Throwable th10) {
            }
            try {
                M.v.ss();
            } catch (Throwable th11) {
            }
            try {
                M.v.iv();
            } catch (Throwable th12) {
            }
        }
        if (M.l != null) {
            int i3 = defaultSharedPreferences.getInt(ModernKit.PREF_LAYOUT, 0);
            if (i3 == 1 || i3 == 2) {
                ModernKit.applyGboardLayoutInternal(i3 == 1);
            } else {
                try {
                    M.l.ul();
                } catch (Throwable th13) {
                }
            }
        }
        if (M.i != null) {
            try {
                M.i.tg();
            } catch (Throwable th14) {
            }
        }
        ModernKit.liveRefresh();
    }

    public static void openCalculator() {
        CalcEngine.open();
    }

    public static void openCustomPage(Activity activity, String str) {
        if (activity == null) {
            return;
        }
        List<String> arrayList = sCustomStack.get(activity);
        if (arrayList == null) {
            arrayList = new ArrayList<>();
            sCustomStack.put(activity, arrayList);
        }
        arrayList.add(str);
        sSaAnimDir = 1;
        renderCustomPage(activity, str);
    }

    private static void openSaSection(Activity activity, String str, String str2) {
        Intent intent = new Intent(activity, (Class<?>) SA.class);
        if (!TextUtils.isEmpty(str)) {
            intent.putExtra(EXTRA_ALPHA_KEY, str);
        }
        intent.putExtra(EXTRA_ALPHA_TITLE, str2);
        activity.startActivity(intent);
        applyMainOptionOpenTransition(activity);
    }

    /* JADX WARN: Code duplicated, block: B:135:0x0275  */
    private static void populateSaGroupItems(final PreferenceActivity preferenceActivity, LinearLayout linearLayout, final PreferenceGroup preferenceGroup, final SharedPreferences sharedPreferences, final boolean z, final Palette palette, boolean z2) {
        String str;
        String string;
        int size = ClipboardFilePage.getOrderedPrefs(preferenceGroup).size();
        for (int i = 0; i < size; i++) {
            final Preference preference = (Preference) ClipboardFilePage.getOrderedPrefs(preferenceGroup).get(i);
            if (preference != null && !shouldHideRemovedPref(preference)) {
                if (preference instanceof PreferenceCategory) {
                    CharSequence title = preference.getTitle();
                    if (!TextUtils.isEmpty(title)) {
                        linearLayout.addView(makeSectionHeader(preferenceActivity, palette, title.toString()));
                    }
                    populateSaGroupItems(preferenceActivity, linearLayout, (PreferenceGroup) preference, sharedPreferences, z, palette, false);
                } else {
                    String key = preference.getKey();
                    String string2 = M.N;
                    final String key2 = key != null ? preference.getKey() : M.N;
                    String string3 = preference.getTitle() != null ? preference.getTitle().toString() : M.N;
                    String string4 = preference.getSummary() != null ? preference.getSummary().toString() : null;
                    boolean zIsPrefEnabled = isPrefEnabled(preference, sharedPreferences);
                    int iResolveIconForPref = resolveIconForPref(key2, string3);
                    if (!"K.skb".equals(key2) && !"K.ls".equals(key2) && (!z2 || (!"Style".equalsIgnoreCase(string3) && !"stl".equals(key2)))) {
                        String key3 = preferenceGroup.getKey() != null ? preferenceGroup.getKey() : M.N;
                        if (preferenceGroup.getTitle() != null) {
                            string2 = preferenceGroup.getTitle().toString();
                        }
                        if (("lay".equals(key3) || "Layouts".equalsIgnoreCase(string2)) && ("DIY".equalsIgnoreCase(string3) || "lo".equals(key2))) {
                            linearLayout.addView(makeSubItemRow(preferenceActivity, palette, 4, string3, string4, zIsPrefEnabled, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda147
                                @Override // android.view.View.OnClickListener
                                public final void onClick(View view) {
                                    GOKSettingsUI.showDiyDisplayBoxDialog(preferenceActivity, sharedPreferences, palette);
                                }
                            }));
                        } else if (z2 && ("Color".equalsIgnoreCase(string3) || "Color".equalsIgnoreCase(string3))) {
                            linearLayout.addView(makeSubItemRow(preferenceActivity, palette, 8, "Custom Color", string4, zIsPrefEnabled, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda148
                                @Override // android.view.View.OnClickListener
                                public final void onClick(View view) {
                                    PreferenceActivity preferenceActivity2 = preferenceActivity;
                                    SharedPreferences sharedPreferences2 = sharedPreferences;
                                    boolean z3 = z;
                                    GOKSettingsUI.Palette palette2 = palette;
                                    ModernKit.showThemeColorDialog(preferenceActivity2, sharedPreferences2, z3, palette2.bgCard, palette2.txtPrimary, palette2.txtSecondary);
                                }
                            }));
                        } else if (preference instanceof CheckBoxPreference) {
                            final CheckBoxPreference checkBoxPreference = (CheckBoxPreference) preference;
                            boolean zIsChecked = checkBoxPreference.isChecked();
                            linearLayout.addView(makeSwitchRow(preferenceActivity, palette, iResolveIconForPref, string3, string4, !TextUtils.isEmpty(key2) ? readBoolPref(sharedPreferences, key2, zIsChecked) : zIsChecked, zIsPrefEnabled, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda149
                                @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
                                public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z3) {
                                    GOKSettingsUI.lambda$populateSaGroupItems$127(checkBoxPreference, key2, sharedPreferences, preferenceActivity, preferenceGroup, gboardSwitch, z3);
                                }
                            }));
                        } else {
                            String str2 = string3;
                            if (preference instanceof PreferenceGroup) {
                                final PreferenceGroup preferenceGroup2 = (PreferenceGroup) preference;
                                final boolean z3 = "Size | Pos".equalsIgnoreCase(str2) || "Style".equalsIgnoreCase(str2) || "sp".equals(key2) || "stl".equals(key2);
                                final boolean z4 = "Misc.".equalsIgnoreCase(str2) || "Misc".equalsIgnoreCase(str2) || "msc".equalsIgnoreCase(key2) || preferenceGroup2.findPreference("L.ncb") != null || preferenceGroup2.findPreference("V.dt") != null;
                                final boolean z5 = "Clipboard".equalsIgnoreCase(str2) || preferenceGroup2.findPreference("CM.sz") != null;
                                linearLayout.addView(makeSubItemRow(preferenceActivity, palette, iResolveIconForPref, str2, string4, zIsPrefEnabled, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda150
                                    @Override // android.view.View.OnClickListener
                                    public final void onClick(View view) {
                                        GOKSettingsUI.lambda$populateSaGroupItems$128(z3, preferenceActivity, z4, z5, preferenceGroup2, preference, z, view);
                                    }
                                }));
                            } else {
                                if (preference instanceof ListPreference) {
                                    ListPreference listPreference = (ListPreference) preference;
                                    if (!TextUtils.isEmpty(key2) && sharedPreferences.contains(key2) && (string = sharedPreferences.getString(key2, listPreference.getValue())) != null && !string.equals(listPreference.getValue())) {
                                        listPreference.setValue(string);
                                    }
                                    if (listPreference.getEntry() != null) {
                                        string4 = listPreference.getEntry().toString();
                                    }
                                    str = string4;
                                } else if (preference instanceof EditTextPreference) {
                                    EditTextPreference editTextPreference = (EditTextPreference) preference;
                                    String string5 = !TextUtils.isEmpty(key2) ? sharedPreferences.getString(key2, editTextPreference.getText()) : editTextPreference.getText();
                                    if (string5 != null && !string5.equals(editTextPreference.getText())) {
                                        editTextPreference.setText(string5);
                                    }
                                    if (TextUtils.isEmpty(string5)) {
                                        str = string4;
                                    } else {
                                        str = string5;
                                    }
                                } else {
                                    str = string4;
                                }
                                linearLayout.addView(makeSubItemRow(preferenceActivity, palette, iResolveIconForPref, str2, str, zIsPrefEnabled, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda151
                                    @Override // android.view.View.OnClickListener
                                    public final void onClick(View view) {
                                        GOKSettingsUI.delegatePrefClick(preferenceActivity, preference, z);
                                    }
                                }));
                            }
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean readBoolPref(SharedPreferences sharedPreferences, String str, boolean z) {
        try {
            Map<String, ?> all = sharedPreferences.getAll();
            Object obj = all != null ? all.get(str) : null;
            if (obj == null) {
                return z;
            }
            if (obj instanceof Boolean) {
                return ((Boolean) obj).booleanValue();
            }
            if (obj instanceof Number) {
                return ((Number) obj).intValue() != 0;
            }
            if (obj instanceof String) {
                String strTrim = ((String) obj).trim();
                if (!"1".equals(strTrim) && !"true".equalsIgnoreCase(strTrim)) {
                    if ("0".equals(strTrim) || "false".equalsIgnoreCase(strTrim)) {
                        return false;
                    }
                }
                return true;
            }
            return z;
        } catch (Throwable th) {
        }
    }

    public static void refreshMiscPage(Activity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        renderMiscPage(activity);
    }

    private static void renderClipboardPage(final Activity activity) {
        final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        final Palette paletteOf = Palette.of(activity, ModernKit.isAppDarkMode(activity));
        LinearLayout[] linearLayoutArr = new LinearLayout[1];
        LinearLayout linearLayoutBuildCustomPageShell = buildCustomPageShell(activity, paletteOf, "Clipboard", linearLayoutArr);
        LinearLayout linearLayout = linearLayoutArr[0];
        boolean z = defaultSharedPreferences.getBoolean(ModernKit.PREF_CLIPBOARD_UNLIMITED, true);
        final LinearLayout linearLayoutMakeTonalCard = makeTonalCard(activity, paletteOf);
        addStyleSeekRow(activity, linearLayoutMakeTonalCard, paletteOf, "Clipboard Limit (Max items)", defaultSharedPreferences.getInt(ModernKit.PREF_CLIPBOARD_LIMIT, 100), 10, 500, null, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda116
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderClipboardPage$39(defaultSharedPreferences, i);
            }
        });
        linearLayoutMakeTonalCard.setVisibility(z ? 8 : 0);
        linearLayout.addView(linearLayoutMakeTonalCard);
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 13, "Limit Clipboard Tak Terbatas", null, z, true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda117
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z2) {
                GOKSettingsUI.lambda$renderClipboardPage$40(defaultSharedPreferences, linearLayoutMakeTonalCard, gboardSwitch, z2);
            }
        }));
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 13, "Save Clipboard Permanently", null, defaultSharedPreferences.getBoolean(ModernKit.PREF_CLIPBOARD_KEEP, true), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda118
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z2) {
                defaultSharedPreferences.edit().putBoolean(ModernKit.PREF_CLIPBOARD_KEEP, z2).commit();
            }
        }));
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 3, "Popup", null, readBoolPref(defaultSharedPreferences, "CM.pp", true), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda119
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z2) {
                GOKSettingsUI.lambda$renderClipboardPage$42(defaultSharedPreferences, gboardSwitch, z2);
            }
        }));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 5, "Saved Copy History", "Read saved items from clipboard.txt", true, new ClipboardFilePage.Open(activity)));
        int i = paletteOf.dark ? -30080 : -3790808;
        LinearLayout linearLayoutMakeSubItemRow = makeSubItemRow(activity, paletteOf, 16, "Clear All Clipboard History", "Clear all saved clipboard items", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda120
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$renderClipboardPage$44(activity, paletteOf, view);
            }
        });
        if (linearLayoutMakeSubItemRow.getChildCount() > 1 && (linearLayoutMakeSubItemRow.getChildAt(1) instanceof LinearLayout)) {
            LinearLayout linearLayout2 = (LinearLayout) linearLayoutMakeSubItemRow.getChildAt(1);
            if (linearLayout2.getChildCount() > 0 && (linearLayout2.getChildAt(0) instanceof TextView)) {
                ((TextView) linearLayout2.getChildAt(0)).setTextColor(i);
            }
        }
        linearLayout.addView(linearLayoutMakeSubItemRow);
        activity.setContentView(linearLayoutBuildCustomPageShell);
    }

    private static void renderCustomPage(Activity activity, String str) {
        if ("under_dev".equals(str)) {
            renderUnderDevPage(activity);
            return;
        }
        if ("misc".equals(str)) {
            renderMiscPage(activity);
            return;
        }
        if ("user_dictionary".equals(str)) {
            renderUserDictionaryPage(activity);
            return;
        }
        if ("clipboard".equals(str)) {
            renderClipboardPage(activity);
            return;
        }
        if ("clipboard_file".equals(str)) {
            ClipboardFilePage.render(activity);
            return;
        }
        if ("domain".equals(str)) {
            renderDomainPage(activity);
            return;
        }
        if ("style_pos_23".equals(str)) {
            renderStylePos23Page(activity);
        } else if ("style_pos_4".equals(str)) {
            renderStylePos4Page(activity);
        } else {
            renderStylePosMainPage(activity);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static void renderDomainPage(final Activity activity) {
        final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        Palette paletteOf = Palette.of(activity, ModernKit.isAppDarkMode(activity));
        LinearLayout[] linearLayoutArr = new LinearLayout[1];
        LinearLayout linearLayoutBuildCustomPageShell = buildCustomPageShell(activity, paletteOf, "Domain", linearLayoutArr);
        LinearLayout linearLayout = linearLayoutArr[0];
        LinearLayout linearLayoutMakeTonalCard = makeTonalCard(activity, paletteOf);
        linearLayoutMakeTonalCard.addView(makeCardTitle(activity, paletteOf, "Domain & Email"));
        TextView textView = new TextView(activity);
        textView.setText("Domains (one per line, e.g. com org edu)");
        textView.setTextColor(paletteOf.txtSecondary);
        textView.setTextSize(2, 12.5f);
        textView.setPadding(dp(activity, 2), dp(activity, 2), 0, dp(activity, 6));
        linearLayoutMakeTonalCard.addView(textView);
        final EditText editText = new EditText(activity);
        editText.setHint("com\norg\nxyz\nnet");
        editText.setInputType(131073);
        editText.setMinLines(3);
        editText.setGravity(8388659);
        editText.setText(defaultSharedPreferences.getString("S.dm", "com\norg\nxyz\nnet"));
        editText.setTextColor(paletteOf.txtPrimary);
        editText.setHintTextColor(paletteOf.txtSecondary);
        editText.setTextSize(2, 14.5f);
        editText.setPadding(dp(activity, 14), dp(activity, 12), dp(activity, 14), dp(activity, 12));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(paletteOf.inputBg);
        gradientDrawable.setCornerRadius(dp(activity, 14));
        gradientDrawable.setStroke(dp(activity, 1), paletteOf.divider);
        editText.setBackground(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(activity, 14);
        linearLayoutMakeTonalCard.addView(editText, layoutParams);
        TextView textView2 = new TextView(activity);
        textView2.setText("Emails (one per line, e.g. gmail hotmail)");
        textView2.setTextColor(paletteOf.txtSecondary);
        textView2.setTextSize(2, 12.5f);
        textView2.setPadding(dp(activity, 2), 0, 0, dp(activity, 6));
        linearLayoutMakeTonalCard.addView(textView2);
        final EditText editText2 = new EditText(activity);
        editText2.setHint("gmail\nhotmail");
        editText2.setInputType(131073);
        editText2.setMinLines(3);
        editText2.setGravity(8388659);
        editText2.setText(defaultSharedPreferences.getString("S.at", "gmail\nhotmail"));
        editText2.setTextColor(paletteOf.txtPrimary);
        editText2.setHintTextColor(paletteOf.txtSecondary);
        editText2.setTextSize(2, 14.5f);
        editText2.setPadding(dp(activity, 14), dp(activity, 12), dp(activity, 14), dp(activity, 12));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(paletteOf.inputBg);
        gradientDrawable2.setCornerRadius(dp(activity, 14));
        gradientDrawable2.setStroke(dp(activity, 1), paletteOf.divider);
        editText2.setBackground(gradientDrawable2);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.bottomMargin = dp(activity, 16);
        linearLayoutMakeTonalCard.addView(editText2, layoutParams2);
        linearLayoutMakeTonalCard.addView(makeTonalButton(activity, paletteOf, "Save", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda142
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$renderDomainPage$38(defaultSharedPreferences, editText, editText2, activity, view);
            }
        }), new LinearLayout.LayoutParams(-1, dp(activity, 42)));
        linearLayout.addView(linearLayoutMakeTonalCard);
        activity.setContentView(linearLayoutBuildCustomPageShell);
    }

    private static void renderMainHome(final Activity activity) {
        boolean zIsAppDarkMode = ModernKit.isAppDarkMode(activity);
        int i = activity.getResources().getDisplayMetrics().widthPixels;
        boolean boolPref = readBoolPref(PreferenceManager.getDefaultSharedPreferences(activity), "L.ncb", true);
        if (sCachedHomeAct == activity && sCachedHomeRoot != null && sCachedHomeDark == zIsAppDarkMode && sCachedHomeIme && sCachedHomeWidth == i && sCachedHomeMy == boolPref) {
            View view = sCachedHomeRoot;
            if (view.getParent() instanceof ViewGroup) {
                ((ViewGroup) view.getParent()).removeView(view);
            }
            applySlideAnimation(activity, view);
            activity.setContentView(view);
            return;
        }
        hideActionBar(activity);
        PreferenceManager.getDefaultSharedPreferences(activity);
        boolean zIsImeEnabled = ModernKit.isImeEnabled(activity);
        Palette paletteOf = Palette.of(activity, zIsAppDarkMode);
        applySystemBars(activity, paletteOf);
        applyResumeSlideIfNeeded(activity);
        if (sCachedHomeAct == activity && sCachedHomeRoot != null && sCachedHomeDark == zIsAppDarkMode && sCachedHomeIme == zIsImeEnabled && sCachedHomeWidth == i && sCachedHomeMy == boolPref) {
            View view2 = sCachedHomeRoot;
            if (view2.getParent() instanceof ViewGroup) {
                ((ViewGroup) view2.getParent()).removeView(view2);
            }
            applySlideAnimation(activity, view2);
            activity.setContentView(view2);
            return;
        }
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(paletteOf.bgPage);
        linearLayout.setFitsSystemWindows(true);
        linearLayout.setFocusableInTouchMode(true);
        linearLayout.requestFocus();
        linearLayout.addView(buildHomeTopBar(activity, paletteOf));
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setFillViewport(true);
        scrollView.setOverScrollMode(1);
        configureAutoHideScrollBar(scrollView);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(0, 0, 0, dp(activity, 28));
        linearLayout2.addView(makeLargePageHeader(activity, paletteOf, "G'Okeyboard"));
        if (!ModernKit.isImeEnabled(activity)) {
            linearLayout2.addView(buildEnableBanner(activity, paletteOf));
        }
        addSaRow(activity, linearLayout2, paletteOf, M.N, "ws", "Word prediction", null, 1);
        linearLayout2.addView(makeSubItemRow(activity, paletteOf, 2, "Gesture & Press", null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda93
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                GOKSettingsUI.lambda$renderMainHome$21(activity, view3);
            }
        }));
        addSaRow(activity, linearLayout2, paletteOf, M.N, "thm", "Theme", null, 8);
        linearLayout2.addView(makeSubItemRow(activity, paletteOf, 7, "Style & Size", null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda94
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                GOKSettingsUI.openCustomPage(activity, "style_pos");
            }
        }));
        addSaRow(activity, linearLayout2, paletteOf, "lay", "lo", "Layouts", null, 4);
        addSaRow(activity, linearLayout2, paletteOf, M.N, "kys", "Keys", "space, enter, del ...", 6);
        linearLayout2.addView(makeSubItemRow(activity, paletteOf, 9, getResString(activity, "msc", "Misc."), null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda95
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                GOKSettingsUI.openCustomPage(activity, "misc");
            }
        }));
        addSaRow(activity, linearLayout2, paletteOf, M.N, "lg", "Languages", null, 5);
        addSaRow(activity, linearLayout2, paletteOf, "mbs", "mbs", "☕ Buy me a cup of coffee? ☕", "Support this app, thanks :)", 10);
        linearLayout2.addView(makeSubItemRow(activity, paletteOf, 12, getResString(activity, "abt", "About"), null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda96
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                GOKSettingsUI.lambda$renderMainHome$24(activity, view3);
            }
        }));
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        sCachedHomeAct = activity;
        sCachedHomeRoot = linearLayout;
        sCachedHomeDark = zIsAppDarkMode;
        sCachedHomeIme = zIsImeEnabled;
        sCachedHomeWidth = i;
        sCachedHomeMy = boolPref;
        applySlideAnimation(activity, linearLayout);
        activity.setContentView(linearLayout);
    }

    private static void renderMiscPage(final Activity activity) {
        final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        final boolean zIsAppDarkMode = ModernKit.isAppDarkMode(activity);
        final Palette paletteOf = Palette.of(activity, zIsAppDarkMode);
        LinearLayout[] linearLayoutArr = new LinearLayout[1];
        LinearLayout linearLayoutBuildCustomPageShell = buildCustomPageShell(activity, paletteOf, "Misc.", linearLayoutArr);
        LinearLayout linearLayout = linearLayoutArr[0];
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 13, "Clipboard", null, true, new ClipboardFilePage.OpenClipboard(activity)));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 5, "User Dictionary", null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda81
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.openCustomPage(activity, "user_dictionary");
            }
        }));
        View view = new View(activity);
        view.setBackgroundColor(paletteOf.divider);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, Math.max(1, dp(activity, 1)));
        layoutParams.setMargins(dp(activity, 20), dp(activity, 8), dp(activity, 20), dp(activity, 8));
        linearLayout.addView(view, layoutParams);
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 8, "Dark Theme", null, zIsAppDarkMode, true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda84
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z) {
                GOKSettingsUI.lambda$renderMiscPage$56(defaultSharedPreferences, activity, gboardSwitch, z);
            }
        }));
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 8, "Material You Color", null, defaultSharedPreferences.getBoolean("L.ncb", true), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda85
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z) {
                GOKSettingsUI.lambda$renderMiscPage$57(defaultSharedPreferences, activity, gboardSwitch, z);
            }
        }));
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 12, "Sembunyikan popup perubahan", null, defaultSharedPreferences.getBoolean(ModernKit.PREF_HIDE_CHANGE_POPUP, false), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda86
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z) {
                GOKSettingsUI.lambda$renderMiscPage$58(defaultSharedPreferences, gboardSwitch, z);
            }
        }));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 9, "Sound (0~100%)", null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda87
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SharedPreferences sharedPreferences = defaultSharedPreferences;
                GOKSettingsUI.showAlphaPercentDialog(activity, paletteOf, "Sound", Math.max(0, Math.min(100, ModernKit.readIntPref(sharedPreferences, "K.snd", 13))), new GOKSettingsUI.IntPickCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda8
                    @Override // kl.ime.go.GOKSettingsUI.IntPickCallback
                    public final void onPick(int i) {
                        GOKSettingsUI.lambda$renderMiscPage$59(sharedPreferences, i);
                    }
                });
            }
        }));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 9, "Vibration (0~100%)", null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda88
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SharedPreferences sharedPreferences = defaultSharedPreferences;
                GOKSettingsUI.showAlphaPercentDialog(activity, paletteOf, "Vibration", Math.max(0, Math.min(100, ModernKit.readIntPref(sharedPreferences, "K.vb", 0))), new GOKSettingsUI.IntPickCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda39
                    @Override // kl.ime.go.GOKSettingsUI.IntPickCallback
                    public final void onPick(int i) {
                        GOKSettingsUI.lambda$renderMiscPage$61(sharedPreferences, i);
                    }
                });
            }
        }));
        final String[] strArr = {"---", "Toggle on-screen keyboard", "Voice", "Fullscreen"};
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 2, "Shake: " + strArr[Math.max(0, Math.min(3, ModernKit.readIntPref(defaultSharedPreferences, "I.shk", 0)))], null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda89
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SharedPreferences sharedPreferences = defaultSharedPreferences;
                Activity activity2 = activity;
                GOKSettingsUI.showAlphaChoiceDialog(activity2, paletteOf, "Shake", strArr, Math.max(0, Math.min(3, ModernKit.readIntPref(sharedPreferences, "I.shk", 0))), new GOKSettingsUI.IntPickCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda122
                    @Override // kl.ime.go.GOKSettingsUI.IntPickCallback
                    public final void onPick(int i) {
                        GOKSettingsUI.lambda$renderMiscPage$63(sharedPreferences, activity2, i);
                    }
                });
            }
        }));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 2, "Shake Sensitivity (0~100%)", null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda90
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SharedPreferences sharedPreferences = defaultSharedPreferences;
                GOKSettingsUI.showAlphaPercentDialog(activity, paletteOf, "Shake Sensitivity", Math.max(0, Math.min(100, ModernKit.readIntPref(sharedPreferences, "I.shs", 50))), new GOKSettingsUI.IntPickCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda140
                    @Override // kl.ime.go.GOKSettingsUI.IntPickCallback
                    public final void onPick(int i) {
                        GOKSettingsUI.lambda$renderMiscPage$65(sharedPreferences, i);
                    }
                });
            }
        }));
        View view2 = new View(activity);
        view2.setBackgroundColor(paletteOf.divider);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, Math.max(1, dp(activity, 1)));
        layoutParams2.setMargins(dp(activity, 20), dp(activity, 8), dp(activity, 20), dp(activity, 8));
        linearLayout.addView(view2, layoutParams2);
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 16, "Restart App", "Reload application", true, ImeNavColor.restartClickListener(activity)));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 9, "Import | Export", null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda91
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                GOKSettingsUI.lambda$renderMiscPage$68(activity, paletteOf, view3);
            }
        }));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 12, "Logs", null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda92
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                GOKSettingsUI.lambda$renderMiscPage$70(activity, paletteOf, zIsAppDarkMode, view3);
            }
        }));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 16, "Restore saved settings", "Restore saved settings", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda82
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                Activity activity2 = activity;
                GOKSettingsUI.handleRestoreSavedSettingsClick(activity2, paletteOf, new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda68
                    @Override // java.lang.Runnable
                    public final void run() {
                        GOKSettingsUI.returnToHomeAfterReset(activity2);
                    }
                });
            }
        }));
        int i = paletteOf.dark ? -30080 : -3790808;
        LinearLayout linearLayoutMakeSubItemRow = makeSubItemRow(activity, paletteOf, 16, "Reset to default settings", "Reset all settings to app defaults", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda83
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                GOKSettingsUI.lambda$renderMiscPage$74(activity, paletteOf, view3);
            }
        });
        if (linearLayoutMakeSubItemRow.getChildCount() >= 2 && (linearLayoutMakeSubItemRow.getChildAt(1) instanceof LinearLayout)) {
            LinearLayout linearLayout2 = (LinearLayout) linearLayoutMakeSubItemRow.getChildAt(1);
            if (linearLayout2.getChildCount() > 0 && (linearLayout2.getChildAt(0) instanceof TextView)) {
                ((TextView) linearLayout2.getChildAt(0)).setTextColor(i);
            }
        }
        linearLayout.addView(linearLayoutMakeSubItemRow);
        activity.setContentView(linearLayoutBuildCustomPageShell);
    }

    private static void renderSaGroup(final PreferenceActivity preferenceActivity, PreferenceGroup preferenceGroup) {
        hideActionBar(preferenceActivity);
        boolean zIsAppDarkMode = ModernKit.isAppDarkMode(preferenceActivity);
        Palette paletteOf = Palette.of(preferenceActivity, zIsAppDarkMode);
        applySystemBars(preferenceActivity, paletteOf);
        LinearLayout linearLayout = new LinearLayout(preferenceActivity);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(paletteOf.bgPage);
        linearLayout.setFitsSystemWindows(true);
        ListView listView = new ListView(preferenceActivity);
        listView.setId(R.id.list);
        listView.setVisibility(8);
        linearLayout.addView(listView, new LinearLayout.LayoutParams(0, 0));
        linearLayout.addView(buildTopAppBar(preferenceActivity, paletteOf, new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda36
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$renderSaGroup$30(preferenceActivity);
            }
        }));
        ScrollView scrollView = new ScrollView(preferenceActivity);
        scrollView.setFillViewport(true);
        scrollView.setOverScrollMode(1);
        configureAutoHideScrollBar(scrollView);
        LinearLayout linearLayout2 = new LinearLayout(preferenceActivity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(0, 0, 0, dp(preferenceActivity, 28));
        String string = sSaBaseTitle.get(preferenceActivity);
        List<PreferenceGroup> list = sSaStack.get(preferenceActivity);
        if (list != null) {
            list.size();
        }
        if (list != null && list.size() > 1 && preferenceGroup.getTitle() != null) {
            string = preferenceGroup.getTitle().toString();
        } else if (TextUtils.isEmpty(string) && preferenceGroup.getTitle() != null) {
            string = preferenceGroup.getTitle().toString();
        }
        if (TextUtils.isEmpty(string)) {
            string = "Settings";
        }
        linearLayout2.addView(makeLargePageHeader(preferenceActivity, paletteOf, string));
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(preferenceActivity);
        String key = preferenceGroup.getKey() != null ? preferenceGroup.getKey() : M.N;
        String resString = getResString(preferenceActivity, "lo", "Layouts");
        String resString2 = getResString(preferenceActivity, "thm", "Theme");
        boolean z = "lay".equals(key) || resString.equalsIgnoreCase(string) || "Layouts".equalsIgnoreCase(string);
        boolean z2 = resString2.equalsIgnoreCase(string) || "Theme".equalsIgnoreCase(string);
        boolean z3 = getResString(preferenceActivity, "gs", "Gesture / Swipe").equalsIgnoreCase(string) || "Gesture & Press".equalsIgnoreCase(string);
        boolean z4 = getResString(preferenceActivity, "kys", "Keys").equalsIgnoreCase(string) || "Keys".equalsIgnoreCase(string);
        if (z) {
            buildLayoutsTopSection(preferenceActivity, linearLayout2, defaultSharedPreferences, zIsAppDarkMode, paletteOf, preferenceGroup);
        } else if (z2) {
            buildThemeTopSection(preferenceActivity, linearLayout2, defaultSharedPreferences, zIsAppDarkMode, paletteOf, preferenceGroup);
        }
        populateSaGroupItems(preferenceActivity, linearLayout2, preferenceGroup, defaultSharedPreferences, zIsAppDarkMode, paletteOf, z2);
        if (z3) {
            String resString3 = getResString(preferenceActivity, "lp", "Long press");
            Preference preferenceFindPreferenceByKeyOrTitle = findPreferenceByKeyOrTitle(preferenceActivity.getPreferenceScreen(), M.N, resString3);
            if (preferenceFindPreferenceByKeyOrTitle instanceof PreferenceGroup) {
                linearLayout2.addView(makeSectionHeader(preferenceActivity, paletteOf, resString3));
                populateSaGroupItems(preferenceActivity, linearLayout2, (PreferenceGroup) preferenceFindPreferenceByKeyOrTitle, defaultSharedPreferences, zIsAppDarkMode, paletteOf, false);
            }
        }
        if (z4) {
            linearLayout2.addView(makeSubItemRow(preferenceActivity, paletteOf, 5, "Domain", null, true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda38
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    GOKSettingsUI.openCustomPage(preferenceActivity, "domain");
                }
            }));
        }
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        applySlideAnimation(preferenceActivity, linearLayout);
        preferenceActivity.setContentView(linearLayout);
    }

    private static void renderStylePos23Page(final Activity activity) {
        final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        Palette paletteOf = Palette.of(activity, ModernKit.isAppDarkMode(activity));
        LinearLayout[] linearLayoutArr = new LinearLayout[1];
        final LinearLayout linearLayoutBuildCustomPageShell = buildCustomPageShell(activity, paletteOf, "Size, Gaps & Margins", linearLayoutArr);
        LinearLayout linearLayout = linearLayoutArr[0];
        final String styleOrientationSuffix = getStyleOrientationSuffix(activity);
        final EditText editTextAttachPreviewInput = attachPreviewInput(activity, linearLayoutBuildCustomPageShell);
        Runnable runnable = new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.showPreviewKeyboard(activity, editTextAttachPreviewInput);
            }
        };
        linearLayout.addView(makeSectionHeader(activity, paletteOf, "Key Size & Gaps"));
        addStyleSeekRow(activity, linearLayout, paletteOf, "Key Corner Radius", Math.round((defaultSharedPreferences.getFloat("K.rx" + styleOrientationSuffix, 4.5f) * 100.0f) / 30.0f), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda13
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$94(defaultSharedPreferences, i);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Horizontal Key Gap", defaultSharedPreferences.getInt("K.gw" + styleOrientationSuffix, 10), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda14
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$95(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Vertical Key Gap", defaultSharedPreferences.getInt("K.gh" + styleOrientationSuffix, 17), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda15
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$96(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Key Padding", defaultSharedPreferences.getInt("K.pd" + styleOrientationSuffix, 0), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda16
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$97(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Primary Font Size", defaultSharedPreferences.getInt("K.fs" + styleOrientationSuffix, 94), 50, 150, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda17
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$98(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Secondary Font Size", defaultSharedPreferences.getInt("K.fs2" + styleOrientationSuffix, 63), 50, 150, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda18
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$99(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        linearLayout.addView(makeSectionHeader(activity, paletteOf, "Row Heights & Margins"));
        addStyleSeekRow(activity, linearLayout, paletteOf, "Suggestion Bar Height", defaultSharedPreferences.getInt("V.bh" + styleOrientationSuffix, 31), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda19
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$100(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Top / Number Row Height", defaultSharedPreferences.getInt("K.th" + styleOrientationSuffix, 32), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda20
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$101(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Bottom Row Height", defaultSharedPreferences.getInt("V.brh" + styleOrientationSuffix, 39), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda21
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$102(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Top Margin", defaultSharedPreferences.getInt("V.tm" + styleOrientationSuffix, 15), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda10
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$103(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Bottom Margin", defaultSharedPreferences.getInt("V.bm" + styleOrientationSuffix, 19), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda11
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i) {
                GOKSettingsUI.lambda$renderStylePos23Page$104(defaultSharedPreferences, styleOrientationSuffix, i);
            }
        });
        final boolean[] zArr = {".L".equals(styleOrientationSuffix)};
        linearLayoutBuildCustomPageShell.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda12
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                GOKSettingsUI.lambda$renderStylePos23Page$106(activity, zArr, linearLayoutBuildCustomPageShell, view, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        activity.setContentView(linearLayoutBuildCustomPageShell);
        linearLayoutBuildCustomPageShell.postDelayed(runnable, 420L);
    }

    private static void renderStylePos4Page(final Activity activity) {
        final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        Palette paletteOf = Palette.of(activity, ModernKit.isAppDarkMode(activity));
        LinearLayout[] linearLayoutArr = new LinearLayout[1];
        LinearLayout linearLayoutBuildCustomPageShell = buildCustomPageShell(activity, paletteOf, "Keyboard Size & Position", linearLayoutArr);
        LinearLayout linearLayout = linearLayoutArr[0];
        final String styleOrientationSuffix = getStyleOrientationSuffix(activity);
        final EditText editTextAttachPreviewInput = attachPreviewInput(activity, linearLayoutBuildCustomPageShell);
        Runnable runnable = new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda74
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.showPreviewKeyboard(activity, editTextAttachPreviewInput);
            }
        };
        DisplayMetrics displayMetrics = activity.getResources().getDisplayMetrics();
        final int iMax = Math.max(1, displayMetrics.widthPixels);
        final int iMax2 = Math.max(1, displayMetrics.heightPixels);
        linearLayout.addView(makeSectionHeader(activity, paletteOf, "Keyboard Size & Position"));
        int i = defaultSharedPreferences.getInt("V.X" + styleOrientationSuffix, 0);
        int i2 = defaultSharedPreferences.getInt("V.Y" + styleOrientationSuffix, iMax2 - 677);
        int i3 = defaultSharedPreferences.getInt("V.W" + styleOrientationSuffix, iMax);
        int i4 = defaultSharedPreferences.getInt("V.H" + styleOrientationSuffix, 752);
        addStyleSeekRow(activity, linearLayout, paletteOf, "X Position (% Screen Width)", Math.max(0, Math.min(100, (i * 100) / iMax)), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda75
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i5) {
                GOKSettingsUI.lambda$renderStylePos4Page$108(iMax, defaultSharedPreferences, styleOrientationSuffix, i5);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Y Position (% Screen Height)", Math.max(0, Math.min(100, (i2 * 100) / iMax2)), 0, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda76
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i5) {
                GOKSettingsUI.lambda$renderStylePos4Page$109(iMax2, defaultSharedPreferences, styleOrientationSuffix, i5);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Keyboard Width (% Screen Width)", Math.max(20, Math.min(100, (i3 * 100) / iMax)), 20, 100, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda77
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i5) {
                GOKSettingsUI.lambda$renderStylePos4Page$110(iMax, defaultSharedPreferences, styleOrientationSuffix, i5);
            }
        });
        addStyleSeekRow(activity, linearLayout, paletteOf, "Keyboard Height (% Screen Height)", Math.max(10, Math.min(67, (i4 * 100) / iMax2)), 10, 67, runnable, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda78
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i5) {
                GOKSettingsUI.lambda$renderStylePos4Page$111(iMax2, defaultSharedPreferences, styleOrientationSuffix, i5);
            }
        });
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 4, "Floating Mode (Floatable)", null, readBoolPref(defaultSharedPreferences, "V.fd", true), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda79
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z) {
                GOKSettingsUI.lambda$renderStylePos4Page$112(defaultSharedPreferences, gboardSwitch, z);
            }
        }));
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 7, "Drag corner to move / resize", null, readBoolPref(defaultSharedPreferences, "V.ds", false), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda80
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z) {
                GOKSettingsUI.lambda$renderStylePos4Page$113(defaultSharedPreferences, gboardSwitch, z);
            }
        }));
        activity.setContentView(linearLayoutBuildCustomPageShell);
        linearLayoutBuildCustomPageShell.postDelayed(runnable, 420L);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static void renderStylePosMainPage(final Activity activity) {
        final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        Palette paletteOf = Palette.of(activity, ModernKit.isAppDarkMode(activity));
        LinearLayout[] linearLayoutArr = new LinearLayout[1];
        final LinearLayout linearLayoutBuildCustomPageShell = buildCustomPageShell(activity, paletteOf, "Style & Size", linearLayoutArr);
        LinearLayout linearLayout = linearLayoutArr[0];
        DisplayMetrics displayMetrics = activity.getResources().getDisplayMetrics();
        final boolean z = activity.getResources().getConfiguration().orientation == 2 || displayMetrics.widthPixels > displayMetrics.heightPixels;
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        linearLayout2.setPadding(dp(activity, 20), 0, dp(activity, 20), dp(activity, 10));
        final Button buttonMakeChoicePill = makeChoicePill(activity, paletteOf, z ? "Screen Mode: Landscape" : "Screen Mode: Portrait", false);
        buttonMakeChoicePill.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda99
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$renderStylePosMainPage$79(activity, z, view);
            }
        });
        linearLayout2.addView(buttonMakeChoicePill, new LinearLayout.LayoutParams(-2, dp(activity, 36)));
        linearLayout.addView(linearLayout2);
        linearLayout.addView(makeSectionHeader(activity, paletteOf, "Letters & Symbols Display"));
        boolean boolPref = readBoolPref(defaultSharedPreferences, "K.ss1", true);
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 6, "Show secondary symbols", null, boolPref, true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda102
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z2) {
                GOKSettingsUI.lambda$renderStylePosMainPage$80(defaultSharedPreferences, activity, gboardSwitch, z2);
            }
        }));
        if (boolPref) {
            linearLayout.addView(makeSwitchRow(activity, paletteOf, 8, "Symbols above letters", null, readBoolPref(defaultSharedPreferences, "K.sal", true), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda103
                @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
                public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z2) {
                    GOKSettingsUI.lambda$renderStylePosMainPage$81(defaultSharedPreferences, gboardSwitch, z2);
                }
            }));
        }
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 6, "Uppercase letters on keys (ABC)", null, readBoolPref(defaultSharedPreferences, "K.au", false), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda104
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z2) {
                GOKSettingsUI.lambda$renderStylePosMainPage$82(defaultSharedPreferences, gboardSwitch, z2);
            }
        }));
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 8, "Bold font", null, readBoolPref(defaultSharedPreferences, "V.FB", false), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda105
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z2) {
                GOKSettingsUI.lambda$renderStylePosMainPage$83(defaultSharedPreferences, gboardSwitch, z2);
            }
        }));
        linearLayout.addView(makeSwitchRow(activity, paletteOf, 6, "Popup Text", null, defaultSharedPreferences.getBoolean("K.pp", false), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda107
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z2) {
                GOKSettingsUI.lambda$renderStylePosMainPage$85(defaultSharedPreferences, gboardSwitch, z2);
            }
        }));
        linearLayout.addView(makeSectionHeader(activity, paletteOf, "Slider & Size Settings"));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 7, "Key Size & Gaps, Row Heights & Margins", "Radius, gaps, font, row heights & margins", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda108
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.openCustomPage(activity, "style_pos_23");
            }
        }));
        linearLayout.addView(makeSubItemRow(activity, paletteOf, 7, "Keyboard Size & Position", "X/Y position, width, height & floating mode", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda109
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.openCustomPage(activity, "style_pos_4");
            }
        }));
        linearLayout.addView(makeSectionHeader(activity, paletteOf, "Live Settings Overlay"));
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(dp(activity, 20), dp(activity, 6), dp(activity, 20), dp(activity, 8));
        Button buttonMakeTonalButton = makeTonalButton(activity, paletteOf, "Overlay style legacy", false, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda110
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$renderStylePosMainPage$88(activity, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(activity, 42));
        layoutParams.bottomMargin = dp(activity, 8);
        linearLayout3.addView(buttonMakeTonalButton, layoutParams);
        linearLayout3.addView(makeTonalButton(activity, paletteOf, "Overlay size | pos legacy", false, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda100
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$renderStylePosMainPage$89(activity, view);
            }
        }), new LinearLayout.LayoutParams(-1, dp(activity, 42)));
        linearLayout.addView(linearLayout3);
        final boolean[] zArr = {z};
        linearLayoutBuildCustomPageShell.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda101
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                GOKSettingsUI.lambda$renderStylePosMainPage$91(activity, zArr, buttonMakeChoicePill, linearLayoutBuildCustomPageShell, view, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        activity.setContentView(linearLayoutBuildCustomPageShell);
    }

    private static void renderUnderDevPage(Activity activity) {
        activity.setContentView(buildCustomPageShell(activity, Palette.of(activity, ModernKit.isAppDarkMode(activity)), "Under development", new LinearLayout[1]));
    }

    /* JADX WARN: Code duplicated, block: B:41:0x028a  */
    /* JADX WARN: Code duplicated, block: B:56:0x02aa  */
    /* JADX WARN: Code duplicated, block: B:72:0x02a1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private static void renderUserDictionaryPage(final Activity activity) {
        int i;
        int i2;
        Cursor cursor;
        final Palette paletteOf = Palette.of(activity, ModernKit.isAppDarkMode(activity));
        hideActionBar(activity);
        applySystemBars(activity, paletteOf);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(paletteOf.bgPage);
        linearLayout.setFitsSystemWindows(true);
        int i3 = 0;
        if (activity instanceof PreferenceActivity) {
            ListView listView = new ListView(activity);
            listView.setId(R.id.list);
            listView.setVisibility(8);
            linearLayout.addView(listView, new LinearLayout.LayoutParams(0, 0));
        }
        LinearLayout linearLayout2 = (LinearLayout) buildTopAppBar(activity, paletteOf, new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$renderUserDictionaryPage$48(activity);
            }
        });
        linearLayout2.addView(new View(activity), new LinearLayout.LayoutParams(0, 1, 1.0f));
        TextView textView = new TextView(activity);
        textView.setText("+");
        textView.setTextColor(paletteOf.txtPrimary);
        textView.setTextSize(2, 26.0f);
        textView.setGravity(17);
        textView.setBackground(makeCircularRipple(paletteOf.ripple));
        textView.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.showUserDictionaryEntryDialog(activity, paletteOf, -1L, M.N, M.N);
            }
        });
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(dp(activity, 44), dp(activity, 44)));
        TextView textView2 = new TextView(activity);
        textView2.setText("⋮");
        textView2.setTextColor(paletteOf.txtPrimary);
        textView2.setTextSize(2, 22.0f);
        textView2.setTypeface(Typeface.DEFAULT_BOLD);
        textView2.setGravity(17);
        textView2.setBackground(makeCircularRipple(paletteOf.ripple));
        textView2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Activity activity2 = activity;
                GOKSettingsUI.Palette palette = paletteOf;
                GOKSettingsUI.showAlphaChoiceDialog(activity2, palette, "User Dictionary", new String[]{"Import | Export (.txt)", "Reload", "Clear all"}, -1, new GOKSettingsUI.IntPickCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda24
                    @Override // kl.ime.go.GOKSettingsUI.IntPickCallback
                    public final void onPick(int i4) {
                        GOKSettingsUI.lambda$renderUserDictionaryPage$51(activity2, palette, i4);
                    }
                });
            }
        });
        linearLayout2.addView(textView2, new LinearLayout.LayoutParams(dp(activity, 44), dp(activity, 44)));
        linearLayout.addView(linearLayout2);
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setFillViewport(true);
        scrollView.setOverScrollMode(1);
        configureAutoHideScrollBar(scrollView);
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(0, 0, 0, dp(activity, 32));
        TextView textView3 = new TextView(activity);
        textView3.setText("Personal dictionary");
        textView3.setTextColor(paletteOf.txtPrimary);
        textView3.setTextSize(2, 22.0f);
        textView3.setPadding(dp(activity, 20), dp(activity, 12), dp(activity, 20), dp(activity, 10));
        linearLayout3.addView(textView3);
        final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        linearLayout3.addView(makeSwitchRow(activity, paletteOf, 13, "Save copies to User Dictionary", null, defaultSharedPreferences.getBoolean(ModernKit.PREF_SAVE_CLIP_TO_UD, false), true, new SwitchCallback() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda4
            @Override // kl.ime.go.GOKSettingsUI.SwitchCallback
            public final void onChanged(GOKSettingsUI.GboardSwitch gboardSwitch, boolean z) {
                GOKSettingsUI.lambda$renderUserDictionaryPage$53(defaultSharedPreferences, gboardSwitch, z);
            }
        }));
        View view = new View(activity);
        view.setBackgroundColor(paletteOf.divider);
        linearLayout3.addView(view, new LinearLayout.LayoutParams(-1, Math.max(1, dp(activity, 1))));
        Cursor cursor2 = null;
        try {
            Cursor cursorQuery = activity.getContentResolver().query(UserDictionary.Words.CONTENT_URI, new String[]{"_id", "word", "shortcut"}, null, null, "_id DESC");
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.moveToFirst()) {
                        int i4 = 0;
                        while (true) {
                            try {
                                final long j = cursorQuery.getLong(i3);
                                final String string = cursorQuery.getString(1);
                                final String string2 = cursorQuery.getString(2);
                                if (string == null) {
                                    cursor = cursorQuery;
                                } else {
                                    i = i4 + 1;
                                    try {
                                        LinearLayout linearLayout4 = new LinearLayout(activity);
                                        linearLayout4.setOrientation(1);
                                        linearLayout4.setPadding(dp(activity, 20), dp(activity, 14), dp(activity, 20), dp(activity, 14));
                                        linearLayout4.setBackground(makeRectRipple(paletteOf.ripple));
                                        linearLayout4.setClickable(true);
                                        linearLayout4.setFocusable(true);
                                        cursor = cursorQuery;
                                        try {
                                            linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda5
                                                @Override // android.view.View.OnClickListener
                                                public final void onClick(View view2) {
                                                    GOKSettingsUI.showUserDictionaryEntryDialog(activity, paletteOf, j, string, string2);
                                                }
                                            });
                                            TextView textView4 = new TextView(activity);
                                            textView4.setText(string);
                                            textView4.setTextColor(paletteOf.txtPrimary);
                                            textView4.setTextSize(2, 15.5f);
                                            textView4.setLineSpacing(dp(activity, 2), 1.0f);
                                            linearLayout4.addView(textView4);
                                            if (string2 != null && !string2.trim().isEmpty()) {
                                                TextView textView5 = new TextView(activity);
                                                textView5.setText(string2.trim());
                                                textView5.setTextColor(paletteOf.txtSecondary);
                                                textView5.setTextSize(2, 13.0f);
                                                textView5.setPadding(0, dp(activity, 3), 0, 0);
                                                linearLayout4.addView(textView5);
                                            }
                                            linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(-1, -2));
                                            View view2 = new View(activity);
                                            view2.setBackgroundColor(paletteOf.divider);
                                            linearLayout3.addView(view2, new LinearLayout.LayoutParams(-1, Math.max(1, dp(activity, 1))));
                                            i4 = i;
                                        } catch (Throwable th) {
                                            th = th;
                                            cursor2 = cursor;
                                            try {
                                                ModernKit.logError("UD", "Failed querying UserDictionary", th);
                                                if (cursor2 != null) {
                                                    try {
                                                        cursor2.close();
                                                    } catch (Throwable th2) {
                                                    }
                                                }
                                                i2 = i;
                                            } catch (Throwable th3) {
                                                if (cursor2 == null) {
                                                    throw th3;
                                                }
                                                try {
                                                    cursor2.close();
                                                    throw th3;
                                                } catch (Throwable th4) {
                                                    throw th3;
                                                }
                                            }
                                        }
                                    } catch (Throwable th5) {
                                        th = th5;
                                        cursor = cursorQuery;
                                    }
                                }
                                try {
                                    if (!cursor.moveToNext()) {
                                        break;
                                    }
                                    cursorQuery = cursor;
                                    i3 = 0;
                                } catch (Throwable th6) {
                                    th = th6;
                                    i = i4;
                                    cursor2 = cursor;
                                    ModernKit.logError("UD", "Failed querying UserDictionary", th);
                                    if (cursor2 != null) {
                                        cursor2.close();
                                    }
                                    i2 = i;
                                }
                            } catch (Throwable th7) {
                                th = th7;
                                cursor = cursorQuery;
                            }
                        }
                        i2 = i4;
                    } else {
                        cursor = cursorQuery;
                        i2 = 0;
                    }
                } catch (Throwable th8) {
                    th = th8;
                    cursor2 = cursorQuery;
                    i = 0;
                    ModernKit.logError("UD", "Failed querying UserDictionary", th);
                    if (cursor2 != null) {
                        cursor2.close();
                    }
                    i2 = i;
                    if (i2 == 0) {
                        TextView textView6 = new TextView(activity);
                        textView6.setText("No entries in User Dictionary.\nTap + at the top right to add.");
                        textView6.setTextColor(paletteOf.txtSecondary);
                        textView6.setTextSize(2, 14.0f);
                        textView6.setGravity(17);
                        textView6.setPadding(dp(activity, 24), dp(activity, 48), dp(activity, 24), dp(activity, 24));
                        linearLayout3.addView(textView6);
                    }
                    scrollView.addView(linearLayout3);
                    linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
                    applySlideAnimation(activity, linearLayout);
                    activity.setContentView(linearLayout);
                }
            } else {
                cursor = cursorQuery;
                i2 = 0;
            }
            if (cursor != null) {
                try {
                    cursor.close();
                } catch (Throwable th9) {
                }
            }
        } catch (Throwable th10) {
            th = th10;
        }
        if (i2 == 0) {
            TextView textView7 = new TextView(activity);
            textView7.setText("No entries in User Dictionary.\nTap + at the top right to add.");
            textView7.setTextColor(paletteOf.txtSecondary);
            textView7.setTextSize(2, 14.0f);
            textView7.setGravity(17);
            textView7.setPadding(dp(activity, 24), dp(activity, 48), dp(activity, 24), dp(activity, 24));
            linearLayout3.addView(textView7);
        }
        scrollView.addView(linearLayout3);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        applySlideAnimation(activity, linearLayout);
        activity.setContentView(linearLayout);
    }

    private static void replaceNativeSwitchesWithGboardSwitch(Activity activity, Palette palette, View view, boolean z) {
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int iIndexOfChild = 0;
            while (iIndexOfChild < viewGroup.getChildCount()) {
                View childAt = viewGroup.getChildAt(iIndexOfChild);
                if (childAt instanceof Switch) {
                    final Switch r2 = (Switch) childAt;
                    final GboardSwitch gboardSwitch = new GboardSwitch(activity, palette);
                    gboardSwitch.setChecked(r2.isChecked(), false);
                    gboardSwitch.setEnabled(r2.isEnabled());
                    r2.setVisibility(8);
                    viewGroup.addView(gboardSwitch, viewGroup.indexOfChild(r2) + 1, new LinearLayout.LayoutParams(dp(activity, 52), dp(activity, 32)));
                    String string = M.N;
                    for (int i = 0; i < viewGroup.getChildCount(); i++) {
                        View childAt2 = viewGroup.getChildAt(i);
                        if ((childAt2 instanceof TextView) && !(childAt2 instanceof Button)) {
                            TextView textView = (TextView) childAt2;
                            if (textView.getText() != null) {
                                string = textView.getText().toString();
                            }
                            if (z) {
                                textView.setTextSize(2, 16.0f);
                                textView.setTypeface(Typeface.create("sans-serif", 0));
                                textView.setTextColor(palette.txtPrimary);
                            }
                        }
                    }
                    if (z && !TextUtils.isEmpty(string)) {
                        int iResolveIconForPref = resolveIconForPref(M.N, string);
                        ImageView imageView = new ImageView(activity);
                        imageView.setImageDrawable(new GboardIconDrawable(iResolveIconForPref, palette.iconTint, dp(activity, 22)));
                        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(activity, 24), dp(activity, 24));
                        layoutParams.rightMargin = dp(activity, 18);
                        viewGroup.addView(imageView, 0, layoutParams);
                    }
                    if (z) {
                        viewGroup.setPadding(dp(activity, 20), dp(activity, 12), dp(activity, 20), dp(activity, 12));
                        viewGroup.setMinimumHeight(dp(activity, 56));
                        viewGroup.setBackground(makeRectRipple(palette.ripple));
                    }
                    View.OnClickListener onClickListener = new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda67
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            GOKSettingsUI.lambda$replaceNativeSwitchesWithGboardSwitch$17(gboardSwitch, r2, view2);
                        }
                    };
                    gboardSwitch.setOnClickListener(onClickListener);
                    viewGroup.setClickable(true);
                    viewGroup.setFocusable(true);
                    viewGroup.setOnClickListener(onClickListener);
                    iIndexOfChild = viewGroup.indexOfChild(gboardSwitch);
                } else if (childAt instanceof ViewGroup) {
                    replaceNativeSwitchesWithGboardSwitch(activity, palette, childAt, z);
                }
                iIndexOfChild++;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0069  */
    /* JADX WARN: Code duplicated, block: B:24:0x0074  */
    /* JADX WARN: Code duplicated, block: B:27:0x007f  */
    /* JADX WARN: Code duplicated, block: B:30:0x008a  */
    /* JADX WARN: Code duplicated, block: B:33:0x0095  */
    /* JADX WARN: Code duplicated, block: B:36:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:39:0x00ad  */
    public static void resetAllToDefaults(Context context) {
        BufferedReader reader;
        Throwable th;
        SharedPreferences.Editor editorEdit;
        sCachedHomeRoot = null;
        if (context == null) {
            return;
        }
        sAppContext = context.getApplicationContext();
        ModernKit.initContext(context);
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        defaultSharedPreferences.edit().clear().commit();
        try {
            try {
                reader = DefaultSettings.getReader();
                try {
                    ModernKit.logEvent("CONFIG", "resetAllToDefaults from DefaultSettings=" + importSettingsStream(reader, defaultSharedPreferences));
                    reader.close();
                } catch (Throwable th2) {
                    th = th2;
                    try {
                        ModernKit.logError("CONFIG", "Failed importing DefaultSettings", th);
                        if (reader != null) {
                            reader.close();
                        }
                        editorEdit = defaultSharedPreferences.edit();
                        editorEdit.putBoolean(ModernKit.PREF_INIT, true);
                        if (!defaultSharedPreferences.contains(ModernKit.PREF_LAYOUT)) {
                            editorEdit.putInt(ModernKit.PREF_LAYOUT, 0);
                        }
                        if (!defaultSharedPreferences.contains(ModernKit.PREF_KEY_SHAPE)) {
                            editorEdit.putInt(ModernKit.PREF_KEY_SHAPE, 0);
                        }
                        if (!defaultSharedPreferences.contains(ModernKit.PREF_KEEP_OPEN_AUTOFILL)) {
                            editorEdit.putBoolean(ModernKit.PREF_KEEP_OPEN_AUTOFILL, false);
                        }
                        if (!defaultSharedPreferences.contains(ModernKit.PREF_HIDE_CHANGE_POPUP)) {
                            editorEdit.putBoolean(ModernKit.PREF_HIDE_CHANGE_POPUP, false);
                        }
                        if (!defaultSharedPreferences.contains(ModernKit.PREF_CLIPBOARD_UNLIMITED)) {
                            editorEdit.putBoolean(ModernKit.PREF_CLIPBOARD_UNLIMITED, true);
                        }
                        if (!defaultSharedPreferences.contains(ModernKit.PREF_CLIPBOARD_LIMIT)) {
                            editorEdit.putInt(ModernKit.PREF_CLIPBOARD_LIMIT, 100);
                        }
                        if (!defaultSharedPreferences.contains(ModernKit.PREF_CLIPBOARD_KEEP)) {
                            editorEdit.putBoolean(ModernKit.PREF_CLIPBOARD_KEEP, true);
                        }
                        editorEdit.apply();
                        onSettingsImported(context);
                        ImeNavColor.invalidateShortcuts();
                        ImeNavColor.reloadShortcuts(context);
                    } catch (Throwable th3) {
                        if (reader != null) {
                            try {
                                reader.close();
                            } catch (Throwable th4) {
                            }
                        }
                        throw th3;
                    }
                }
            } catch (Throwable th5) {
            }
        } catch (Throwable th6) {
            reader = null;
            th = th6;
        }
        editorEdit = defaultSharedPreferences.edit();
        editorEdit.putBoolean(ModernKit.PREF_INIT, true);
        if (!defaultSharedPreferences.contains(ModernKit.PREF_LAYOUT)) {
            editorEdit.putInt(ModernKit.PREF_LAYOUT, 0);
        }
        if (!defaultSharedPreferences.contains(ModernKit.PREF_KEY_SHAPE)) {
            editorEdit.putInt(ModernKit.PREF_KEY_SHAPE, 0);
        }
        if (!defaultSharedPreferences.contains(ModernKit.PREF_KEEP_OPEN_AUTOFILL)) {
            editorEdit.putBoolean(ModernKit.PREF_KEEP_OPEN_AUTOFILL, false);
        }
        if (!defaultSharedPreferences.contains(ModernKit.PREF_HIDE_CHANGE_POPUP)) {
            editorEdit.putBoolean(ModernKit.PREF_HIDE_CHANGE_POPUP, false);
        }
        if (!defaultSharedPreferences.contains(ModernKit.PREF_CLIPBOARD_UNLIMITED)) {
            editorEdit.putBoolean(ModernKit.PREF_CLIPBOARD_UNLIMITED, true);
        }
        if (!defaultSharedPreferences.contains(ModernKit.PREF_CLIPBOARD_LIMIT)) {
            editorEdit.putInt(ModernKit.PREF_CLIPBOARD_LIMIT, 100);
        }
        if (!defaultSharedPreferences.contains(ModernKit.PREF_CLIPBOARD_KEEP)) {
            editorEdit.putBoolean(ModernKit.PREF_CLIPBOARD_KEEP, true);
        }
        editorEdit.apply();
        onSettingsImported(context);
        ImeNavColor.invalidateShortcuts();
        ImeNavColor.reloadShortcuts(context);
    }

    private static void resetKeyboardTouchState() {
        if (M.k != null) {
            try {
                M.k.ra();
            } catch (Throwable th) {
            }
            try {
                if (M.k.te != null) {
                    M.k.te.rs();
                    M.k.te.x = -1;
                    M.k.te.y = -1;
                    M.k.te.x3 = -1;
                    M.k.te.y3 = -1;
                    M.k.te.me = null;
                }
            } catch (Throwable th2) {
            }
            try {
                if (M.k.ts != null) {
                    M.k.ts.rs();
                }
            } catch (Throwable th3) {
            }
            try {
                if (M.k.ks != null) {
                    M.k.ks.rs();
                }
            } catch (Throwable th4) {
            }
            try {
                if (M.k.d1 != null) {
                    M.k.d1.rs1();
                }
            } catch (Throwable th5) {
            }
        }
        try {
            if (M.w != null) {
                M.w.rs();
            }
        } catch (Throwable th6) {
        }
    }

    private static int resolveIconForPref(String str, String str2) {
        String lowerCase = (str + " " + str2).toLowerCase(Locale.ROOT);
        if (lowerCase.contains("reset")) {
            return 16;
        }
        if (lowerCase.contains("predict") || lowerCase.contains("correct") || lowerCase.contains("auto") || lowerCase.contains("suggest") || lowerCase.contains("dict") || lowerCase.contains("cand") || lowerCase.contains("domain")) {
            return 1;
        }
        if (lowerCase.contains("gest") || lowerCase.contains("swipe") || lowerCase.contains("slid") || lowerCase.contains("shortcut")) {
            return 2;
        }
        if (lowerCase.contains("long") || lowerCase.contains("delay") || lowerCase.contains("repeat") || lowerCase.contains("hold") || lowerCase.contains("gear") || lowerCase.contains("popup")) {
            return 3;
        }
        if (lowerCase.contains("lay") || lowerCase.contains("grid") || lowerCase.contains("num") || lowerCase.contains("row") || lowerCase.contains("split") || lowerCase.contains("one") || lowerCase.contains("float")) {
            return 4;
        }
        if (lowerCase.contains("lang") || lowerCase.contains("zh") || lowerCase.contains("ja") || lowerCase.contains("ime")) {
            return 5;
        }
        if (lowerCase.contains("key") || lowerCase.contains("space") || lowerCase.contains("enter") || lowerCase.contains("del") || lowerCase.contains("shift") || lowerCase.contains("caps") || lowerCase.contains("back")) {
            return 6;
        }
        if (lowerCase.contains("size") || lowerCase.contains("pos") || lowerCase.contains("height") || lowerCase.contains("width") || lowerCase.contains("scale")) {
            return 7;
        }
        if (lowerCase.contains("them") || lowerCase.contains("color") || lowerCase.contains("warna") || lowerCase.contains("dark") || lowerCase.contains("font") || lowerCase.contains("style") || lowerCase.contains("bg")) {
            return 8;
        }
        if (lowerCase.contains("clip")) {
            return 13;
        }
        if (lowerCase.contains("sound") || lowerCase.contains("snd") || lowerCase.contains("vol") || lowerCase.contains("audio")) {
            return 14;
        }
        if (lowerCase.contains("vib") || lowerCase.contains("hapt") || lowerCase.contains("shake")) {
            return 15;
        }
        if (lowerCase.contains("coffee") || lowerCase.contains("mbs") || lowerCase.contains("donat")) {
            return 10;
        }
        return (lowerCase.contains("about") || lowerCase.contains("abt") || lowerCase.contains("ver") || lowerCase.contains("help") || lowerCase.contains("log") || lowerCase.contains("import") || lowerCase.contains("export") || lowerCase.contains("folder")) ? 12 : 9;
    }

    public static Context resolvePluginContext(I i, String[] strArr) {
        String str;
        if (i == null || strArr == null || strArr.length == 0 || (str = strArr[0]) == null) {
            return null;
        }
        if (!"klye.plugin.in".equals(str) && !"klye.plugin.id".equals(str)) {
            return i.cpc(str);
        }
        Context contextCpc = i.cpc("klye.plugin.in");
        if (contextCpc != null) {
            strArr[0] = "klye.plugin.in";
            return contextCpc;
        }
        Context contextCpc2 = i.cpc("klye.plugin.id");
        if (contextCpc2 != null) {
            strArr[0] = "klye.plugin.id";
            return contextCpc2;
        }
        Context contextCpc3 = i.cpc("klye.plugin.en");
        if (contextCpc3 == null) {
            return null;
        }
        strArr[0] = "klye.plugin.en";
        return contextCpc3;
    }

    public static void restoreCm(Object obj) {
        if (!(obj instanceof C) || sSavedCmForDraw == null) {
            return;
        }
        C c = (C) obj;
        c.cm = sSavedCmForDraw;
        c.moved = sSavedMovedForDraw;
        c.emj = sSavedEmjForDraw;
        sSavedCmForDraw = null;
    }

    public static boolean restoreFromSavedSettingsTxt(Context context) {
        BufferedReader bufferedReader;
        Throwable th;
        sCachedHomeRoot = null;
        boolean zImportSettingsStream = false;
        if (context == null) {
            return false;
        }
        sAppContext = context.getApplicationContext();
        ModernKit.initContext(context);
        File savedSettingsTxtFile = ModernKit.getSavedSettingsTxtFile(context);
        if (savedSettingsTxtFile == null || !savedSettingsTxtFile.exists()) {
            return false;
        }
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        defaultSharedPreferences.edit().clear().apply();
        try {
            try {
                bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(savedSettingsTxtFile), "UTF-8"));
                try {
                    zImportSettingsStream = importSettingsStream(bufferedReader, defaultSharedPreferences);
                    bufferedReader.close();
                } catch (Throwable th2) {
                    th = th2;
                    try {
                        ModernKit.logError("CONFIG", "Failed importing saved settings.txt", th);
                        if (bufferedReader != null) {
                            bufferedReader.close();
                        }
                        onSettingsImported(context);
                        return zImportSettingsStream;
                    } catch (Throwable th3) {
                        if (bufferedReader != null) {
                            try {
                                bufferedReader.close();
                            } catch (Throwable th4) {
                            }
                        }
                        throw th3;
                    }
                }
            } catch (Throwable th5) {
            }
        } catch (Throwable th6) {
            bufferedReader = null;
            th = th6;
        }
        onSettingsImported(context);
        return zImportSettingsStream;
    }

    private static void restyleFlatRowsWithIcons(Activity activity, Palette palette, View view) {
        boolean z;
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            if (viewGroup.getPaddingLeft() > 0 && viewGroup.getPaddingRight() > 0) {
                viewGroup.setPadding(0, viewGroup.getPaddingTop(), 0, viewGroup.getPaddingBottom());
            }
            int i = 0;
            while (i < viewGroup.getChildCount()) {
                View childAt = viewGroup.getChildAt(i);
                if ((childAt instanceof Button) && !(childAt instanceof CompoundButton)) {
                    final Button button = (Button) childAt;
                    String string = button.getText() != null ? button.getText().toString() : M.N;
                    int iResolveIconForPref = resolveIconForPref(M.N, string);
                    LinearLayout linearLayout = new LinearLayout(activity);
                    linearLayout.setOrientation(0);
                    linearLayout.setGravity(16);
                    linearLayout.setPadding(dp(activity, 20), dp(activity, 14), dp(activity, 20), dp(activity, 14));
                    linearLayout.setMinimumHeight(dp(activity, 56));
                    linearLayout.setBackground(makeRectRipple(palette.ripple));
                    linearLayout.setClickable(true);
                    linearLayout.setFocusable(true);
                    linearLayout.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda40
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            button.performClick();
                        }
                    });
                    ImageView imageView = new ImageView(activity);
                    imageView.setImageDrawable(new GboardIconDrawable(iResolveIconForPref, palette.iconTint, dp(activity, 22)));
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(activity, 24), dp(activity, 24));
                    layoutParams.rightMargin = dp(activity, 18);
                    linearLayout.addView(imageView, layoutParams);
                    TextView textView = new TextView(activity);
                    textView.setText(string);
                    textView.setTextColor(palette.txtPrimary);
                    textView.setTextSize(2, 16.0f);
                    textView.setTypeface(Typeface.create("sans-serif", 0));
                    linearLayout.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    button.setVisibility(8);
                    viewGroup.addView(linearLayout, i, new LinearLayout.LayoutParams(-1, -2));
                    i++;
                } else if (childAt instanceof ViewGroup) {
                    ViewGroup viewGroup2 = (ViewGroup) childAt;
                    int i2 = 0;
                    boolean z2 = false;
                    while (true) {
                        if (i2 >= viewGroup2.getChildCount()) {
                            z = false;
                            break;
                        }
                        View childAt2 = viewGroup2.getChildAt(i2);
                        if ((childAt2 instanceof GboardSwitch) || (childAt2 instanceof Switch)) {
                            z = true;
                            break;
                        }
                        if (((childAt2 instanceof Button) && !(childAt2 instanceof CompoundButton)) || (childAt2 instanceof ViewGroup)) {
                            z2 = true;
                        }
                        i2++;
                    }
                    if (!z && z2) {
                        restyleFlatRowsWithIcons(activity, palette, viewGroup2);
                    }
                }
                i++;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void returnToHomeAfterReset(Activity activity) {
        sCachedHomeRoot = null;
        if (activity == null) {
            return;
        }
        List<String> list = sCustomStack.get(activity);
        if (list != null) {
            list.clear();
        }
        if (activity instanceof PreferenceActivity) {
            finishWithFastSlide(activity);
        } else {
            sSaAnimDir = 0;
            renderMainHome(activity);
        }
    }

    public static void runAsyncEnsureStorage(final Context context) {
        if (context == null) {
            return;
        }
        BG_LOG_EXEC.execute(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                ModernKit.ensureStorageFiles(context);
            }
        });
    }

    public static void runAsyncLog(final String str, final String str2, final String str3) {
        if (shouldRecordLog(str, str2)) {
            BG_LOG_EXEC.execute(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda136
                @Override // java.lang.Runnable
                public final void run() {
                    ModernKit.writeLogLineSync(str, str2, str3);
                }
            });
        }
    }

    public static void saveAndClearCm(Object obj) {
        if (obj instanceof C) {
            C c = (C) obj;
            if (c.cm == null) {
                sSavedCmForDraw = null;
                return;
            }
            sSavedCmForDraw = c.cm;
            sSavedMovedForDraw = c.moved;
            sSavedEmjForDraw = c.emj;
            c.cm = null;
            c.moved = false;
            c.emj = false;
        }
    }

    public static void setupHome(Activity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        sAppContext = activity.getApplicationContext();
        ModernKit.initContext(activity);
        ensurePageTransitionConfig(activity);
        ModernKit.logEvent("UI", "GOKSettingsUI.setupHome");
        final Context context = sAppContext;
        if (PreferenceManager.getDefaultSharedPreferences(activity).getBoolean(ModernKit.PREF_INIT, false)) {
            ModernKit.ensureFirstTimeDefaults(activity);
        } else {
            BG_LOG_EXEC.execute(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda69
                @Override // java.lang.Runnable
                public final void run() {
                    ModernKit.ensureFirstTimeDefaults(context);
                }
            });
        }
        if (sPendingCustomStack == null || sPendingCustomStack.isEmpty()) {
            renderMainHome(activity);
            return;
        }
        ArrayList arrayList = new ArrayList(sPendingCustomStack);
        sPendingCustomStack = null;
        sCustomStack.put(activity, arrayList);
        renderCustomPage(activity, (String) arrayList.get(arrayList.size() - 1));
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v12, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v25 */
    /* JADX WARN: Type inference failed for: r0v33 */
    /* JADX WARN: Type inference failed for: r14v10, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r1v20, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r45v0, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r45v1 */
    /* JADX WARN: Type inference failed for: r46v0, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r4v13, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r8v23, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r8v24 */
    /* JADX WARN: Type inference failed for: r8v34 */
    /* JADX WARN: Type inference failed for: r8v39 */
    /* JADX WARN: Type inference failed for: r8v9, types: [android.widget.LinearLayout] */
    public static void setupModernColorPicker(final Activity activity) {
        int i;
        String str;
        final int i2;
        if (activity == null || activity.isFinishing()) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 34) {
            try {
                activity.overrideActivityTransition(0, 0, 0);
                activity.overrideActivityTransition(1, 0, 0);
            } catch (Throwable th) {
            }
        }
        sAppContext = activity.getApplicationContext();
        ModernKit.initContext(activity);
        Palette paletteOf = Palette.of(activity, ModernKit.isAppDarkMode(activity));
        hideActionBar(activity);
        applySystemBars(activity, paletteOf);
        try {
            activity.getWindow().setBackgroundDrawable(new ColorDrawable(paletteOf.bgPage));
            if (activity.getWindow().getDecorView() != null) {
                activity.getWindow().getDecorView().setBackgroundColor(paletteOf.bgPage);
            }
            activity.getWindow().setSoftInputMode(51);
        } catch (Throwable th2) {
        }
        String packageName = activity.getPackageName();
        int identifier = activity.getResources().getIdentifier("scroll", "id", packageName);
        int identifier2 = activity.getResources().getIdentifier("cc", "id", packageName);
        int identifier3 = activity.getResources().getIdentifier("i2", "id", packageName);
        int identifier4 = activity.getResources().getIdentifier("i3", "id", packageName);
        int identifier5 = activity.getResources().getIdentifier("r", "id", packageName);
        int identifier6 = activity.getResources().getIdentifier("g", "id", packageName);
        int identifier7 = activity.getResources().getIdentifier("b", "id", packageName);
        int identifier8 = activity.getResources().getIdentifier("o", "id", packageName);
        int identifier9 = activity.getResources().getIdentifier("ra1", "id", packageName);
        View viewFindViewById = identifier != 0 ? activity.findViewById(identifier) : null;
        if (viewFindViewById instanceof ScrollView) {
            ScrollView scrollView = (ScrollView) viewFindViewById;
            scrollView.setBackgroundColor(paletteOf.bgPage);
            scrollView.setFillViewport(true);
            scrollView.setPadding(0, 0, 0, 0);
            configureAutoHideScrollBar(scrollView);
            ViewGroup.LayoutParams layoutParams = scrollView.getLayoutParams();
            if (layoutParams != null) {
                layoutParams.width = -1;
                layoutParams.height = -1;
                scrollView.setLayoutParams(layoutParams);
            }
            if (scrollView.getChildCount() == 0 || !(scrollView.getChildAt(0) instanceof LinearLayout)) {
                return;
            }
            ?? r8 = (LinearLayout) scrollView.getChildAt(0);
            r8.setOrientation(1);
            r8.setPadding(0, 0, 0, dp(activity, 24));
            r8.setBackgroundColor(paletteOf.bgPage);
            TextView textView = identifier2 != 0 ? (TextView) activity.findViewById(identifier2) : null;
            Button button = identifier3 != 0 ? (Button) activity.findViewById(identifier3) : null;
            Button button2 = identifier4 != 0 ? (Button) activity.findViewById(identifier4) : null;
            SeekBar seekBar = identifier5 != 0 ? (SeekBar) activity.findViewById(identifier5) : null;
            SeekBar seekBar2 = identifier6 != 0 ? (SeekBar) activity.findViewById(identifier6) : null;
            SeekBar seekBar3 = identifier7 != 0 ? (SeekBar) activity.findViewById(identifier7) : null;
            SeekBar seekBar4 = identifier8 != 0 ? (SeekBar) activity.findViewById(identifier8) : null;
            View viewFindViewById2 = identifier9 != 0 ? activity.findViewById(identifier9) : null;
            if (textView != null && (textView.getParent() instanceof ViewGroup)) {
                ((ViewGroup) textView.getParent()).removeView(textView);
            }
            if (button != null && (button.getParent() instanceof ViewGroup)) {
                ((ViewGroup) button.getParent()).removeView(button);
            }
            if (button2 != null && (button2.getParent() instanceof ViewGroup)) {
                ((ViewGroup) button2.getParent()).removeView(button2);
            }
            if (viewFindViewById2 != null && (viewFindViewById2.getParent() instanceof ViewGroup)) {
                ((ViewGroup) viewFindViewById2.getParent()).removeView(viewFindViewById2);
            }
            r8.removeAllViews();
            int iMax = M.v != null ? Math.max(0, Math.min(255, M.v.r)) : 0;
            int iMax2 = M.v != null ? Math.max(0, Math.min(255, M.v.g1)) : 0;
            int iMax3 = M.v != null ? Math.max(0, Math.min(255, M.v.b)) : 0;
            int iMax4 = M.v != null ? Math.max(0, Math.min(255, M.v.o)) : 255;
            final int[] iArr = {iMax, iMax2, iMax3, iMax4};
            View view = viewFindViewById2;
            final float[] fArr = {0.0f, 1.0f, 1.0f};
            Color.RGBToHSV(iMax, iMax2, iMax3, fArr);
            LinearLayout linearLayout = new LinearLayout(activity);
            SeekBar seekBar5 = seekBar4;
            linearLayout.setOrientation(0);
            linearLayout.setGravity(16);
            linearLayout.setBackgroundColor(paletteOf.bgPage);
            SeekBar seekBar6 = seekBar3;
            SeekBar seekBar7 = seekBar2;
            SeekBar seekBar8 = seekBar;
            Button button3 = button2;
            linearLayout.setPadding(dp(activity, 6), dp(activity, 4), dp(activity, 14), dp(activity, 4));
            linearLayout.setMinimumHeight(dp(activity, 56));
            ImageView imageView = new ImageView(activity);
            imageView.setImageDrawable(new GboardIconDrawable(0, paletteOf.txtPrimary, dp(activity, 24)));
            imageView.setScaleType(ImageView.ScaleType.CENTER);
            imageView.setBackground(makeCircularRipple(paletteOf.ripple));
            imageView.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda44
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    GOKSettingsUI.finishWithFastSlide(activity);
                }
            });
            linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48)));
            TextView textView2 = new TextView(activity);
            textView2.setText("Pick Color");
            textView2.setTextColor(paletteOf.txtPrimary);
            textView2.setTextSize(2, 20.0f);
            textView2.setTypeface(Typeface.create("sans-serif-medium", 0));
            textView2.setPadding(dp(activity, 6), 0, dp(activity, 6), 0);
            linearLayout.addView(textView2, new LinearLayout.LayoutParams(0, -2, 1.0f));
            Button buttonMakeChoicePill = makeChoicePill(activity, paletteOf, "Reset", false);
            linearLayout.addView(buttonMakeChoicePill, new LinearLayout.LayoutParams(-2, dp(activity, 36)));
            r8.addView(linearLayout);
            ?? MakeTonalCard = makeTonalCard(activity, paletteOf);
            LinearLayout linearLayout2 = new LinearLayout(activity);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            final float f = activity.getResources().getDisplayMetrics().density;
            boolean[] zArr = {false};
            final View view2 = new View(activity) { // from class: kl.ime.go.GOKSettingsUI.5
                private final Paint p = new Paint(1);
                private final Paint thumbP = new Paint(1);
                private final RectF rect = new RectF();
                private final Path clipPath = new Path();
                private float lastHue = -1.0f;
                private Shader valShader = null;
                private Shader satShader = null;

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    int width = getWidth();
                    int height = getHeight();
                    if (width <= 0 || height <= 0) {
                        return;
                    }
                    float f2 = f * 14.0f;
                    float f3 = width;
                    float f4 = height;
                    this.rect.set(0.0f, 0.0f, f3, f4);
                    this.clipPath.reset();
                    this.clipPath.addRoundRect(this.rect, f2, f2, Path.Direction.CW);
                    canvas.save();
                    canvas.clipPath(this.clipPath);
                    int iHSVToColor = Color.HSVToColor(new float[]{fArr[0], 1.0f, 1.0f});
                    if (this.satShader == null || this.lastHue != fArr[0]) {
                        this.lastHue = fArr[0];
                        this.satShader = new LinearGradient(0.0f, 0.0f, f3, 0.0f, -1, iHSVToColor, Shader.TileMode.CLAMP);
                    }
                    if (this.valShader == null) {
                        this.valShader = new LinearGradient(0.0f, 0.0f, 0.0f, f4, 0, -16777216, Shader.TileMode.CLAMP);
                    }
                    this.p.setShader(this.satShader);
                    canvas.drawRect(this.rect, this.p);
                    this.p.setShader(this.valShader);
                    canvas.drawRect(this.rect, this.p);
                    this.p.setShader(null);
                    canvas.restore();
                    float fMax = Math.max(0.0f, Math.min(f3, fArr[1] * f3));
                    float fMax2 = Math.max(0.0f, Math.min(f4, (1.0f - fArr[2]) * f4));
                    this.thumbP.setStyle(Paint.Style.STROKE);
                    this.thumbP.setStrokeWidth(f * 2.5f);
                    this.thumbP.setColor(-1);
                    canvas.drawCircle(fMax, fMax2, f * 9.0f, this.thumbP);
                    this.thumbP.setStrokeWidth(f * 1.2f);
                    this.thumbP.setColor(-2013265920);
                    canvas.drawCircle(fMax, fMax2, f * 10.5f, this.thumbP);
                }
            };
            final View view3 = new View(activity) { // from class: kl.ime.go.GOKSettingsUI.6
                private final Paint p = new Paint(1);
                private final Paint thumbP = new Paint(1);
                private final RectF rect = new RectF();
                private final RectF indRect = new RectF();
                private Shader hueShader = null;

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    int width = getWidth();
                    int height = getHeight();
                    if (width <= 0 || height <= 0) {
                        return;
                    }
                    float f2 = f * 14.0f;
                    float f3 = width;
                    float f4 = height;
                    this.rect.set(0.0f, 0.0f, f3, f4);
                    if (this.hueShader == null) {
                        this.hueShader = new LinearGradient(0.0f, 0.0f, 0.0f, f4, new int[]{-65536, -65281, -16776961, -16711681, -16711936, -256, -65536}, (float[]) null, Shader.TileMode.CLAMP);
                    }
                    this.p.setShader(this.hueShader);
                    canvas.drawRoundRect(this.rect, f2, f2, this.p);
                    this.p.setShader(null);
                    float fMax = Math.max(f * 4.0f, Math.min(f4 - (f * 4.0f), (1.0f - (fArr[0] / 360.0f)) * f4));
                    this.indRect.set(f * 2.0f, fMax - (f * 5.0f), f3 - (f * 2.0f), fMax + (f * 5.0f));
                    this.thumbP.setStyle(Paint.Style.STROKE);
                    this.thumbP.setStrokeWidth(f * 2.2f);
                    this.thumbP.setColor(-1);
                    canvas.drawRoundRect(this.indRect, f * 4.0f, f * 4.0f, this.thumbP);
                }
            };
            linearLayout2.addView(view2, new LinearLayout.LayoutParams(0, dp(activity, 220), 1.0f));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(activity, 30), dp(activity, 220));
            layoutParams2.leftMargin = dp(activity, 12);
            linearLayout2.addView(view3, layoutParams2);
            MakeTonalCard.addView(linearLayout2);
            ?? linearLayout3 = new LinearLayout(activity);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = dp(activity, 12);
            linearLayout3.setLayoutParams(layoutParams3);
            LinearLayout linearLayout4 = new LinearLayout(activity);
            linearLayout4.setOrientation(0);
            linearLayout4.setGravity(16);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(paletteOf.inputBg);
            gradientDrawable.setCornerRadius(dp(activity, 14));
            gradientDrawable.setStroke(dp(activity, 1), paletteOf.divider);
            linearLayout4.setBackground(gradientDrawable);
            linearLayout4.setPadding(dp(activity, 10), dp(activity, 8), dp(activity, 12), dp(activity, 8));
            final View view4 = new View(activity);
            final GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setShape(1);
            gradientDrawable2.setStroke(dp(activity, 1), paletteOf.divider);
            gradientDrawable2.setColor(Color.argb(iMax4, iMax, iMax2, iMax3));
            view4.setBackground(gradientDrawable2);
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(dp(activity, 24), dp(activity, 24));
            layoutParams4.rightMargin = dp(activity, 8);
            linearLayout4.addView(view4, layoutParams4);
            if (textView != null) {
                textView.setTextColor(paletteOf.txtPrimary);
                textView.setTextSize(2, 13.5f);
                textView.setTypeface(Typeface.MONOSPACE, 1);
                i = -2;
                linearLayout4.addView(textView, new LinearLayout.LayoutParams(-2, -2));
            } else {
                i = -2;
            }
            final int i3 = iMax3;
            linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(0, i, 1.0f));
            if (button != null) {
                button.setText("Copy");
                button.setAllCaps(false);
                button.setTextColor(paletteOf.txtPrimary);
                button.setTextSize(2, 12.5f);
                str = "sans-serif-medium";
                button.setTypeface(Typeface.create(str, 0));
                GradientDrawable gradientDrawable3 = new GradientDrawable();
                gradientDrawable3.setColor(paletteOf.inputBg);
                gradientDrawable3.setCornerRadius(dp(activity, 14));
                button.setBackground(new RippleDrawable(ColorStateList.valueOf(paletteOf.ripple), gradientDrawable3, null));
                button.setPadding(dp(activity, 14), 0, dp(activity, 14), 0);
                button.setStateListAnimator(null);
                button.setElevation(0.0f);
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, dp(activity, 36));
                layoutParams5.leftMargin = dp(activity, 8);
                linearLayout3.addView(button, layoutParams5);
            } else {
                str = "sans-serif-medium";
            }
            if (button3 != null) {
                button3.setText("Paste");
                button3.setAllCaps(false);
                button3.setTextColor(paletteOf.txtPrimary);
                button3.setTextSize(2, 12.5f);
                button3.setTypeface(Typeface.create(str, 0));
                GradientDrawable gradientDrawable4 = new GradientDrawable();
                gradientDrawable4.setColor(paletteOf.inputBg);
                gradientDrawable4.setCornerRadius(dp(activity, 17));
                button3.setBackground(new RippleDrawable(ColorStateList.valueOf(paletteOf.ripple), gradientDrawable4, null));
                button3.setPadding(dp(activity, 14), 0, dp(activity, 14), 0);
                button3.setStateListAnimator(null);
                button3.setElevation(0.0f);
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-2, dp(activity, 36));
                layoutParams6.leftMargin = dp(activity, 6);
                linearLayout3.addView(button3, layoutParams6);
            }
            MakeTonalCard.addView(linearLayout3);
            ?? r9 = r8;
            r9.addView(MakeTonalCard);
            LinearLayout linearLayoutMakeTonalCard = makeTonalCard(activity, paletteOf);
            linearLayoutMakeTonalCard.addView(makeCardTitle(activity, paletteOf, "Color & Opacity Sliders"));
            final M3SliderView[] m3SliderViewArr = new M3SliderView[4];
            final TextView[] textViewArr = new TextView[4];
            final SeekBar[] seekBarArr = {seekBar8, seekBar7, seekBar6, seekBar5};
            TextView textView3 = textView;
            final int i4 = iMax2;
            String[] strArr = {"Red (R)", "Green (G)", "Blue (B)", "Opacity (A)"};
            Runnable runnable = new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda45
                @Override // java.lang.Runnable
                public final void run() {
                    GOKSettingsUI.lambda$setupModernColorPicker$144(iArr, gradientDrawable2, view4, view2, view3, m3SliderViewArr, textViewArr);
                }
            };
            final int[] iArr2 = iArr;
            final boolean[] zArr2 = zArr;
            Runnable runnable2 = new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda46
                @Override // java.lang.Runnable
                public final void run() {
                    GOKSettingsUI.lambda$setupModernColorPicker$145(zArr2, iArr2, seekBarArr);
                }
            };
            int i5 = 0;
            ?? r0 = linearLayoutMakeTonalCard;
            ?? r10 = r9;
            while (true) {
                i2 = iMax;
                if (i5 >= 4) {
                    break;
                }
                ?? linearLayout5 = new LinearLayout(activity);
                Runnable runnable3 = runnable2;
                linearLayout5.setOrientation(1);
                Runnable runnable4 = runnable;
                ?? r46 = r0;
                linearLayout5.setPadding(dp(activity, 4), dp(activity, 4), dp(activity, 4), dp(activity, 4));
                LinearLayout linearLayout6 = new LinearLayout(activity);
                linearLayout6.setOrientation(0);
                linearLayout6.setGravity(16);
                TextView textView4 = new TextView(activity);
                textView4.setText(strArr[i5]);
                textView4.setTextColor(paletteOf.txtPrimary);
                textView4.setTextSize(2, 14.0f);
                String[] strArr2 = strArr;
                linearLayout6.addView(textView4, new LinearLayout.LayoutParams(0, -2, 1.0f));
                final TextView textView5 = new TextView(activity);
                textView5.setText(String.valueOf(iArr2[i5]));
                textView5.setTextColor(paletteOf.pillFg);
                textView5.setTextSize(2, 12.5f);
                textView5.setTypeface(Typeface.create(str, 0));
                textView5.setPadding(dp(activity, 12), dp(activity, 3), dp(activity, 12), dp(activity, 3));
                GradientDrawable gradientDrawable5 = new GradientDrawable();
                gradientDrawable5.setColor(paletteOf.pillBg);
                gradientDrawable5.setCornerRadius(dp(activity, 12));
                textView5.setBackground(gradientDrawable5);
                linearLayout6.addView(textView5);
                linearLayout5.addView(linearLayout6);
                final int[] iArr3 = iArr2;
                final int i6 = i5;
                final boolean[] zArr3 = zArr2;
                final SeekBar[] seekBarArr2 = seekBarArr;
                int[] iArr4 = iArr2;
                int i7 = i5;
                M3SliderView m3SliderViewCreateM3Slider = createM3Slider(activity, paletteOf, iArr2[i5], 0, 255, null, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda47
                    @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
                    public final void accept(int i8) {
                        GOKSettingsUI.lambda$setupModernColorPicker$146(iArr3, i6, textView5, fArr, gradientDrawable2, view4, view2, view3, zArr3, seekBarArr2, i8);
                    }
                });
                m3SliderViewArr[i7] = m3SliderViewCreateM3Slider;
                textViewArr[i7] = textView5;
                linearLayout5.addView(m3SliderViewCreateM3Slider, new LinearLayout.LayoutParams(-1, dp(activity, 34)));
                r46.addView(linearLayout5);
                i5 = i7 + 1;
                seekBarArr = seekBarArr;
                r0 = r46;
                str = str;
                iMax = i2;
                iMax4 = iMax4;
                r10 = r10;
                strArr = strArr2;
                iArr2 = iArr4;
                textView3 = textView3;
                runnable = runnable4;
                runnable2 = runnable3;
                zArr2 = zArr2;
            }
            final int[] iArr5 = iArr2;
            final Runnable runnable5 = runnable2;
            final Runnable runnable6 = runnable;
            final boolean[] zArr4 = zArr2;
            ?? r45 = r10;
            final int i8 = iMax4;
            TextView textView6 = textView3;
            ?? r1 = r0;
            if (view != null && view.getVisibility() == 0) {
                if (view instanceof ViewGroup) {
                    ViewGroup viewGroup = (ViewGroup) view;
                    for (int i9 = 0; i9 < viewGroup.getChildCount(); i9++) {
                        View childAt = viewGroup.getChildAt(i9);
                        if (childAt instanceof TextView) {
                            TextView textView7 = (TextView) childAt;
                            textView7.setTextColor(paletteOf.txtPrimary);
                            textView7.setTextSize(2, 13.0f);
                        }
                    }
                }
                LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams7.topMargin = dp(activity, 6);
                r1.addView(view, layoutParams7);
            }
            r45.addView(r1);
            view2.setOnTouchListener(new View.OnTouchListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda48
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view5, MotionEvent motionEvent) {
                    return GOKSettingsUI.lambda$setupModernColorPicker$147(fArr, iArr5, runnable6, runnable5, view5, motionEvent);
                }
            });
            view3.setOnTouchListener(new View.OnTouchListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda49
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view5, MotionEvent motionEvent) {
                    return GOKSettingsUI.lambda$setupModernColorPicker$148(fArr, iArr5, runnable6, runnable5, view5, motionEvent);
                }
            });
            buttonMakeChoicePill.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda50
                @Override // android.view.View.OnClickListener
                public final void onClick(View view5) {
                    GOKSettingsUI.lambda$setupModernColorPicker$149(i8, i2, i4, i3, iArr5, fArr, runnable6, runnable5, activity, view5);
                }
            });
            if (textView6 != null) {
                textView6.addTextChangedListener(new TextWatcher() { // from class: kl.ime.go.GOKSettingsUI.7
                    @Override // android.text.TextWatcher
                    public void afterTextChanged(Editable editable) {
                        if (zArr4[0] || M.v == null) {
                            return;
                        }
                        iArr5[0] = Math.max(0, Math.min(255, M.v.r));
                        iArr5[1] = Math.max(0, Math.min(255, M.v.g1));
                        iArr5[2] = Math.max(0, Math.min(255, M.v.b));
                        iArr5[3] = Math.max(0, Math.min(255, M.v.o));
                        Color.RGBToHSV(iArr5[0], iArr5[1], iArr5[2], fArr);
                        runnable6.run();
                    }

                    @Override // android.text.TextWatcher
                    public void beforeTextChanged(CharSequence charSequence, int i10, int i11, int i12) {
                    }

                    @Override // android.text.TextWatcher
                    public void onTextChanged(CharSequence charSequence, int i10, int i11, int i12) {
                    }
                });
            }
            Button buttonMakeTonalButton = makeTonalButton(activity, paletteOf, "Done", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda51
                @Override // android.view.View.OnClickListener
                public final void onClick(View view5) {
                    GOKSettingsUI.finishWithFastSlide(activity);
                }
            });
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, dp(activity, 44));
            layoutParams8.setMargins(dp(activity, 16), dp(activity, 4), dp(activity, 16), dp(activity, 10));
            r45.addView(buttonMakeTonalButton, layoutParams8);
        }
    }

    private static boolean shouldHideRemovedPref(Preference preference) {
        String dataString;
        if (preference == null) {
            return false;
        }
        String key = preference.getKey();
        if (key != null && ("wp".equals(key) || "sh".equals(key) || "C.p".equals(key))) {
            return true;
        }
        CharSequence title = preference.getTitle();
        if (title != null) {
            String string = title.toString();
            if ("Downloads".equalsIgnoreCase(string) || "Download".equalsIgnoreCase(string)) {
                return true;
            }
        }
        Intent intent = preference.getIntent();
        return (intent == null || (dataString = intent.getDataString()) == null || !dataString.contains("hanwriting.blogspot.com")) ? false : true;
    }

    public static boolean shouldRecordLog(String str, String str2) {
        Boolean boolValueOf = sLogCrashOnly;
        if (boolValueOf == null) {
            Context context = M.i != null ? M.i : sAppContext;
            if (context != null) {
                try {
                    boolValueOf = Boolean.valueOf(PreferenceManager.getDefaultSharedPreferences(context).getBoolean("modern_log_crash_only", false));
                    sLogCrashOnly = boolValueOf;
                } catch (Throwable th) {
                }
            }
        }
        if (Boolean.TRUE.equals(boolValueOf)) {
            return (str != null && ("ERROR".equalsIgnoreCase(str) || "CRASH".equalsIgnoreCase(str))) || ("INFO".equalsIgnoreCase(str) && "LOG".equalsIgnoreCase(str2));
        }
        return true;
    }

    private static boolean shouldRenderAsFullPage(String str, String str2, String str3) {
        if (str != null) {
            String lowerCase = str.trim().toLowerCase(Locale.ROOT);
            if (lowerCase.contains("style") || lowerCase.contains("theme") || lowerCase.contains("misc") || lowerCase.contains("clipboard") || lowerCase.equals("logs.txt") || lowerCase.contains("domain") || lowerCase.contains("import")) {
                return true;
            }
        }
        if (TextUtils.isEmpty(str3)) {
            return "Close".equalsIgnoreCase(str2) || "Close".equalsIgnoreCase(str2);
        }
        return false;
    }

    public static boolean shouldSkipClipboardUpdate(String str) {
        return SystemClock.uptimeMillis() - sLastPickedClipMs <= 5000 && sLastPickedClipText != null && str != null && sLastPickedClipText.equals(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void showAlphaChoiceDialog(Activity activity, Palette palette, String str, String[] strArr, int i, final IntPickCallback intPickCallback) {
        final Dialog[] dialogArr = new Dialog[1];
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(activity, 16), dp(activity, 6), dp(activity, 16), dp(activity, 10));
        final int i2 = 0;
        while (i2 < strArr.length) {
            Button buttonMakeChoicePill = makeChoicePill(activity, palette, strArr[i2], i2 == i);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(activity, 42));
            layoutParams.bottomMargin = dp(activity, 8);
            buttonMakeChoicePill.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda124
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    GOKSettingsUI.lambda$showAlphaChoiceDialog$77(dialogArr, intPickCallback, i2, view);
                }
            });
            linearLayout.addView(buttonMakeChoicePill, layoutParams);
            i2++;
        }
        dialogArr[0] = showCompactModalDialog(activity, palette, str, linearLayout, null, null, "Cancel");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void showAlphaPercentDialog(Activity activity, Palette palette, String str, int i, final IntPickCallback intPickCallback) {
        final int[] iArr = {Math.max(0, Math.min(100, i))};
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(activity, 20), dp(activity, 8), dp(activity, 20), dp(activity, 12));
        final TextView textView = new TextView(activity);
        textView.setText(iArr[0] + "%");
        textView.setTextColor(palette.accent);
        textView.setTextSize(2, 20.0f);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        textView.setPadding(0, 0, 0, dp(activity, 10));
        linearLayout.addView(textView);
        linearLayout.addView(createM3Slider(activity, palette, iArr[0], 0, 100, null, new StyleIntConsumer() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda64
            @Override // kl.ime.go.GOKSettingsUI.StyleIntConsumer
            public final void accept(int i2) {
                GOKSettingsUI.lambda$showAlphaPercentDialog$75(iArr, textView, i2);
            }
        }), new LinearLayout.LayoutParams(-1, dp(activity, 36)));
        showCompactModalDialog(activity, palette, str, linearLayout, "Save", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda65
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$showAlphaPercentDialog$76(intPickCallback, iArr);
            }
        }, "Cancel");
    }

    private static Dialog showCompactModalDialog(final Activity activity, Palette palette, String str, View view, String str2, final Runnable runnable, String str3) {
        final Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(1);
        dialog.setCancelable(true);
        dialog.setCanceledOnTouchOutside(true);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(palette.bgCard);
        gradientDrawable.setCornerRadius(dp(activity, 24));
        linearLayout.setBackground(gradientDrawable);
        TextView textView = new TextView(activity);
        textView.setText(str != null ? str : M.N);
        textView.setTextColor(palette.txtPrimary);
        textView.setTextSize(2, 19.0f);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        textView.setPadding(dp(activity, 22), dp(activity, 20), dp(activity, 22), dp(activity, 10));
        linearLayout.addView(textView);
        if (view != null) {
            if (view.getParent() instanceof ViewGroup) {
                ((ViewGroup) view.getParent()).removeView(view);
            }
            view.setBackgroundColor(0);
            ScrollView scrollView = new ScrollView(activity) { // from class: kl.ime.go.GOKSettingsUI.1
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
        linearLayout2.setPadding(dp(activity, 16), dp(activity, 10), dp(activity, 18), dp(activity, 16));
        if (!TextUtils.isEmpty(str3)) {
            Button button = new Button(activity);
            button.setText(str3);
            button.setAllCaps(false);
            button.setTextColor(palette.accent);
            button.setTextSize(2, 14.0f);
            button.setTypeface(Typeface.create("sans-serif-medium", 0));
            button.setBackground(makeRectRipple(palette.ripple));
            button.setPadding(dp(activity, 14), dp(activity, 8), dp(activity, 14), dp(activity, 8));
            button.setStateListAnimator(null);
            button.setElevation(0.0f);
            button.setTranslationZ(0.0f);
            button.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda29
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    dialog.dismiss();
                }
            });
            linearLayout2.addView(button);
        }
        if (!TextUtils.isEmpty(str2)) {
            Button button2 = new Button(activity);
            button2.setText(str2);
            button2.setAllCaps(false);
            button2.setTextColor(palette.pillFg);
            button2.setTextSize(2, 14.0f);
            button2.setTypeface(Typeface.create("sans-serif-medium", 0));
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setColor(palette.pillBg);
            gradientDrawable2.setCornerRadius(dp(activity, 14));
            button2.setBackground(new RippleDrawable(ColorStateList.valueOf(palette.ripple), gradientDrawable2, null));
            button2.setPadding(dp(activity, 18), dp(activity, 8), dp(activity, 18), dp(activity, 8));
            button2.setStateListAnimator(null);
            button2.setElevation(0.0f);
            button2.setTranslationZ(0.0f);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(activity, 38));
            layoutParams.setMargins(dp(activity, 8), 0, 0, 0);
            button2.setLayoutParams(layoutParams);
            button2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda30
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    GOKSettingsUI.lambda$showCompactModalDialog$20(runnable, dialog, view2);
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
            ModernKit.logError("UI", "showCompactModalDialog error", th);
        }
        return dialog;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void showDiyDisplayBoxDialog(Activity activity, SharedPreferences sharedPreferences, Palette palette) {
        String string = M.N;
        try {
            string = sharedPreferences.getString("G'Okeyboardin", M.N);
        } catch (Throwable th) {
        }
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(activity, 16), dp(activity, 12), dp(activity, 16), dp(activity, 8));
        EditText editText = new EditText(activity);
        editText.setHint("DIY Layout (JSON)...");
        editText.setHintTextColor(palette.txtSecondary);
        editText.setTextColor(palette.txtPrimary);
        editText.setTextSize(2, 12.5f);
        editText.setTypeface(Typeface.MONOSPACE);
        editText.setInputType(131073);
        editText.setSingleLine(false);
        editText.setHorizontallyScrolling(false);
        editText.setMinLines(8);
        editText.setMaxLines(14);
        editText.setGravity(8388659);
        if (!TextUtils.isEmpty(string)) {
            editText.setText(string);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(palette.inputBg);
        gradientDrawable.setCornerRadius(dp(activity, 14));
        gradientDrawable.setStroke(dp(activity, 1), palette.divider);
        editText.setBackground(gradientDrawable);
        editText.setPadding(dp(activity, 12), dp(activity, 10), dp(activity, 12), dp(activity, 10));
        linearLayout.addView(editText, new LinearLayout.LayoutParams(-1, -2));
        showCompactModalDialog(activity, palette, "DIY", linearLayout, "Close", null, null);
    }

    private static void showDiyLayoutEditorDialog(final PreferenceActivity preferenceActivity, final SharedPreferences sharedPreferences, Palette palette, final PreferenceGroup preferenceGroup) {
        String string;
        String str = M.N;
        String str2 = "G'Okeyboard";
        try {
            String string2 = sharedPreferences.getString("DIYs..Lin", M.N);
            if (!TextUtils.isEmpty(string2) && !"Gboard".equalsIgnoreCase(string2)) {
                str2 = string2;
            }
        } catch (Throwable th) {
        }
        final String str3 = str2;
        try {
            string = sharedPreferences.getString(str3 + "in", M.N);
            try {
                if (TextUtils.isEmpty(string)) {
                    string = sharedPreferences.getString("G'Okeyboardin", M.N);
                }
            } catch (Throwable th2) {
                str = string;
                string = str;
            }
        } catch (Throwable th3) {
        }
        LinearLayout linearLayout = new LinearLayout(preferenceActivity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(preferenceActivity, 16), dp(preferenceActivity, 12), dp(preferenceActivity, 16), dp(preferenceActivity, 8));
        final EditText editText = new EditText(preferenceActivity);
        editText.setHint("Paste or edit DIY layout (JSON)...");
        editText.setHintTextColor(palette.txtSecondary);
        editText.setTextColor(palette.txtPrimary);
        editText.setTextSize(2, 12.5f);
        editText.setTypeface(Typeface.MONOSPACE);
        editText.setInputType(131073);
        editText.setSingleLine(false);
        editText.setHorizontallyScrolling(false);
        editText.setMinLines(8);
        editText.setMaxLines(16);
        editText.setGravity(8388659);
        if (string != null) {
            editText.setText(string);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(palette.inputBg);
        gradientDrawable.setCornerRadius(dp(preferenceActivity, 14));
        gradientDrawable.setStroke(dp(preferenceActivity, 1), palette.divider);
        editText.setBackground(gradientDrawable);
        editText.setPadding(dp(preferenceActivity, 12), dp(preferenceActivity, 10), dp(preferenceActivity, 12), dp(preferenceActivity, 10));
        linearLayout.addView(editText, new LinearLayout.LayoutParams(-1, -2));
        showCompactModalDialog(preferenceActivity, palette, "DIY (" + str3 + ")", linearLayout, "Save", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda98
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$showDiyLayoutEditorDialog$37(editText, sharedPreferences, str3, preferenceActivity, preferenceGroup);
            }
        }, "Cancel");
    }

    private static Dialog showFullPageDialog(final Activity activity, final Palette palette, String str, View view, String str2, final Runnable runnable) {
        int i;
        final Dialog dialog = new Dialog(activity, R.style.Theme.Material.NoActionBar);
        dialog.requestWindowFeature(1);
        dialog.setCancelable(true);
        final LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(palette.bgPage);
        linearLayout.setFitsSystemWindows(true);
        if (activity instanceof PreferenceActivity) {
            ListView listView = new ListView(activity);
            listView.setId(R.id.list);
            listView.setVisibility(8);
            linearLayout.addView(listView, new LinearLayout.LayoutParams(0, 0));
        }
        linearLayout.setFocusableInTouchMode(true);
        linearLayout.requestFocus();
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setBackgroundColor(palette.bgPage);
        linearLayout2.setPadding(dp(activity, 6), dp(activity, 4), dp(activity, 16), dp(activity, 4));
        linearLayout2.setMinimumHeight(dp(activity, 56));
        ImageView imageView = new ImageView(activity);
        imageView.setImageDrawable(new GboardIconDrawable(0, palette.txtPrimary, dp(activity, 24)));
        imageView.setScaleType(ImageView.ScaleType.CENTER);
        imageView.setBackground(makeCircularRipple(palette.ripple));
        final Runnable runnable2 = new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda53
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$showFullPageDialog$4(activity, linearLayout, dialog);
            }
        };
        imageView.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda55
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                runnable2.run();
            }
        });
        dialog.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda56
            @Override // android.content.DialogInterface.OnKeyListener
            public final boolean onKey(DialogInterface dialogInterface, int i2, KeyEvent keyEvent) {
                return GOKSettingsUI.lambda$showFullPageDialog$6(runnable2, dialogInterface, i2, keyEvent);
            }
        });
        linearLayout2.addView(imageView, new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48)));
        linearLayout2.addView(new View(activity), new LinearLayout.LayoutParams(0, 1, 1.0f));
        if ((runnable == null || TextUtils.isEmpty(str2) || "Close".equalsIgnoreCase(str2) || "Close".equalsIgnoreCase(str2)) ? false : true) {
            Button button = new Button(activity);
            button.setText(str2);
            button.setAllCaps(false);
            button.setTextSize(2, 14.0f);
            button.setTypeface(Typeface.create("sans-serif-medium", 0));
            button.setTextColor(palette.onAccent);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(palette.accent);
            gradientDrawable.setCornerRadius(dp(activity, 20));
            button.setBackground(new RippleDrawable(ColorStateList.valueOf(palette.ripple), gradientDrawable, null));
            button.setPadding(dp(activity, 18), 0, dp(activity, 18), 0);
            button.setStateListAnimator(null);
            button.setElevation(0.0f);
            button.setTranslationZ(0.0f);
            button.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda57
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    GOKSettingsUI.lambda$showFullPageDialog$7(runnable, dialog, view2);
                }
            });
            linearLayout2.addView(button, new LinearLayout.LayoutParams(-2, dp(activity, 38)));
        }
        linearLayout.addView(linearLayout2);
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setFillViewport(true);
        scrollView.setOverScrollMode(1);
        configureAutoHideScrollBar(scrollView);
        scrollView.setBackgroundColor(palette.bgPage);
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(0, 0, 0, dp(activity, 32));
        String lowerCase = M.N;
        linearLayout3.addView(makeLargePageHeader(activity, palette, str != null ? str : M.N));
        if (str != null) {
            lowerCase = str.trim().toLowerCase(Locale.ROOT);
        }
        String str3 = lowerCase;
        boolean z = str3.contains("misc") || str3.contains("clipboard");
        if (view != null) {
            if (view.getParent() instanceof ViewGroup) {
                ((ViewGroup) view.getParent()).removeView(view);
            }
            view.setBackgroundColor(0);
            replaceNativeSwitchesWithGboardSwitch(activity, palette, view, z);
            if (z) {
                restyleFlatRowsWithIcons(activity, palette, view);
                LinearLayout linearLayout4 = new LinearLayout(activity);
                linearLayout4.setOrientation(1);
                linearLayout4.setPadding(0, dp(activity, 4), 0, dp(activity, 8));
                linearLayout4.addView(view, new LinearLayout.LayoutParams(-1, -2));
                linearLayout3.addView(linearLayout4);
            } else {
                LinearLayout linearLayout5 = new LinearLayout(activity);
                linearLayout5.setOrientation(1);
                linearLayout5.setPadding(dp(activity, 16), dp(activity, 4), dp(activity, 16), dp(activity, 16));
                linearLayout5.addView(view, new LinearLayout.LayoutParams(-1, -2));
                linearLayout3.addView(linearLayout5);
            }
        }
        if (str3.contains("misc")) {
            i = -1;
            linearLayout3.addView(makeSubItemRow(activity, palette, 16, "Restore saved settings", "Restore saved settings", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda58
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    Activity activity2 = activity;
                    GOKSettingsUI.handleRestoreSavedSettingsClick(activity2, palette, new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda125
                        @Override // java.lang.Runnable
                        public final void run() {
                            GOKSettingsUI.lambda$showFullPageDialog$8(dialog, activity2);
                        }
                    });
                }
            }));
            int i2 = palette.dark ? -30080 : -3790808;
            LinearLayout linearLayoutMakeSubItemRow = makeSubItemRow(activity, palette, 16, "Reset to default settings", "Reset all settings to app defaults", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda59
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    GOKSettingsUI.lambda$showFullPageDialog$11(activity, palette, dialog, view2);
                }
            });
            if (linearLayoutMakeSubItemRow.getChildCount() > 1 && (linearLayoutMakeSubItemRow.getChildAt(1) instanceof LinearLayout)) {
                LinearLayout linearLayout6 = (LinearLayout) linearLayoutMakeSubItemRow.getChildAt(1);
                if (linearLayout6.getChildCount() > 0 && (linearLayout6.getChildAt(0) instanceof TextView)) {
                    ((TextView) linearLayout6.getChildAt(0)).setTextColor(i2);
                }
            }
            linearLayout3.addView(linearLayoutMakeSubItemRow);
        } else {
            i = -1;
        }
        scrollView.addView(linearLayout3);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(i, 0, 1.0f));
        if ("logs.txt".equals(str3)) {
            final SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
            final boolean[] zArr = {defaultSharedPreferences.getBoolean("modern_log_crash_only", false)};
            sLogCrashOnly = Boolean.valueOf(zArr[0]);
            LinearLayout linearLayout7 = new LinearLayout(activity);
            linearLayout7.setOrientation(0);
            linearLayout7.setGravity(8388627);
            linearLayout7.setBackgroundColor(palette.bgPage);
            linearLayout7.setPadding(dp(activity, 16), dp(activity, 8), dp(activity, 16), dp(activity, 14));
            final Button[] buttonArr = new Button[1];
            buttonArr[0] = makeChoicePill(activity, palette, zArr[0] ? "Record: Crash, Error & Log" : "Record: All Activity", zArr[0]);
            buttonArr[0].setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda60
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    GOKSettingsUI.lambda$showFullPageDialog$12(zArr, defaultSharedPreferences, buttonArr, palette, activity, view2);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(activity, 40));
            layoutParams.rightMargin = dp(activity, 10);
            linearLayout7.addView(buttonArr[0], layoutParams);
            linearLayout7.addView(makeTonalButton(activity, palette, "Export Log", true, new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda61
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    GOKSettingsUI.exportLogsToDownloads(activity);
                }
            }), new LinearLayout.LayoutParams(-2, dp(activity, 40)));
            linearLayout.addView(linearLayout7);
        }
        dialog.setContentView(linearLayout);
        try {
            boolean zContains = str3.contains("misc");
            final Dialog dialog2 = zContains ? sActiveMiscDialog : null;
            Window window = dialog.getWindow();
            if (window != null) {
                window.setLayout(i, i);
                window.setBackgroundDrawable(new ColorDrawable(palette.bgPage));
                window.setWindowAnimations(0);
                applyWindowSystemBars(window, palette);
            }
            if (zContains) {
                dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda62
                    @Override // android.content.DialogInterface.OnDismissListener
                    public final void onDismiss(DialogInterface dialogInterface) {
                        GOKSettingsUI.lambda$showFullPageDialog$14(dialog, activity, dialogInterface);
                    }
                });
            }
            if (!zContains || dialog2 == null || !dialog2.isShowing()) {
                linearLayout.setTranslationX(activity.getResources().getDisplayMetrics().widthPixels);
                linearLayout.post(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda63
                    @Override // java.lang.Runnable
                    public final void run() {
                        GOKSettingsUI.lambda$showFullPageDialog$15(activity, linearLayout);
                    }
                });
            }
            dialog.show();
            if (zContains) {
                sActiveMiscDialog = dialog;
                if (dialog2 != null && dialog2 != dialog && dialog2.isShowing()) {
                    linearLayout.postDelayed(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda54
                        @Override // java.lang.Runnable
                        public final void run() {
                            GOKSettingsUI.lambda$showFullPageDialog$16(dialog2);
                        }
                    }, 80L);
                }
            }
        } catch (Throwable th) {
            ModernKit.logError("UI", "showFullPageDialog error", th);
        }
        return dialog;
    }

    /* JADX WARN: Code duplicated, block: B:59:0x00f1  */
    public static void showKeyboardMaterialListDialog(Context context, CharSequence charSequence, CharSequence[] charSequenceArr, final DialogInterface.OnClickListener onClickListener) {
        int iBlendRgb;
        int i;
        CharSequence[] charSequenceArr2 = charSequenceArr;
        if (context == null || charSequenceArr2 == null) {
            return;
        }
        boolean zIsAppDarkMode = M.v != null ? M.v.dt : ModernKit.isAppDarkMode(context);
        int iBlendRgb2 = zIsAppDarkMode ? -15000284 : -723206;
        int i2 = zIsAppDarkMode ? -14144716 : -1;
        int i3 = zIsAppDarkMode ? -5715974 : -16033840;
        int i4 = zIsAppDarkMode ? -1644306 : -15066080;
        int i5 = 0;
        if (M.v != null && M.v.co != null && M.v.co.length >= 6) {
            int[] iArr = M.v.co;
            int i6 = iArr[0];
            int i7 = i6 & 16777215;
            if (i7 != 0 || Color.alpha(i6) >= 180) {
                iBlendRgb2 = blendRgb(iBlendRgb2, i7 | (-16777216), Color.alpha(i6) >= 180 ? 0.85f : 0.45f);
            }
            int i8 = iArr[1];
            int i9 = i8 & 16777215;
            if (i9 != 0 || Color.alpha(i8) >= 150) {
                iBlendRgb = blendRgb(iBlendRgb2, i9 | (-16777216), 0.72f);
            } else {
                iBlendRgb = blendRgb(iBlendRgb2, zIsAppDarkMode ? -1 : -16777216, 0.08f);
            }
            int i10 = iArr[5];
            if (Color.alpha(i10) >= 60 && (i = i10 & 16777215) != 0) {
                int i11 = i | (-16777216);
                if (Math.abs(colorLuminance(i11) - colorLuminance(iBlendRgb2)) > 0.14d) {
                    i3 = i11;
                }
            }
            int i12 = iArr[2];
            if (Color.alpha(i12) >= 120) {
                int i13 = (i12 & 16777215) | (-16777216);
                if (Math.abs(colorLuminance(i13) - colorLuminance(iBlendRgb)) > 0.25d) {
                    i4 = i13;
                    i2 = iBlendRgb;
                } else {
                    i2 = iBlendRgb;
                }
            } else {
                i2 = iBlendRgb;
            }
        }
        if (Math.abs(colorLuminance(i4) - colorLuminance(i2)) <= 0.25d) {
            i4 = colorLuminance(i2) < 0.5d ? -1512723 : -15066080;
        }
        Color.argb(175, Color.red(i4), Color.green(i4), Color.blue(i4));
        Color.argb(zIsAppDarkMode ? 45 : 30, Color.red(i4), Color.green(i4), Color.blue(i4));
        int iArgb = Color.argb(40, Color.red(i3), Color.green(i3), Color.blue(i3));
        final Dialog dialog = new Dialog(context);
        dialog.requestWindowFeature(1);
        dialog.setCancelable(true);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(iBlendRgb2);
        gradientDrawable.setCornerRadius(dp(context, 26));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(dp(context, 18), dp(context, 18), dp(context, 18), dp(context, 14));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(dp(context, 4), 0, dp(context, 4), dp(context, 14));
        View view = new View(context);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(i3);
        gradientDrawable2.setCornerRadius(dp(context, 4));
        view.setBackground(gradientDrawable2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(context, 4), dp(context, 20));
        layoutParams.rightMargin = dp(context, 10);
        linearLayout2.addView(view, layoutParams);
        TextView textView = new TextView(context);
        textView.setText((charSequence == null || charSequence.length() <= 0) ? "Select" : charSequence);
        textView.setTextColor(i4);
        textView.setTextSize(2, 18.0f);
        textView.setTypeface(Typeface.create("sans-serif-medium", 1));
        textView.setMaxLines(2);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout2);
        ScrollView scrollView = new ScrollView(context);
        scrollView.setOverScrollMode(1);
        configureAutoHideScrollBar(scrollView);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        final int i14 = 0;
        while (i14 < charSequenceArr2.length) {
            CharSequence charSequence2 = charSequenceArr2[i14];
            if (charSequence2 == null) {
                M.err("Null item in array");
            } else {
                LinearLayout linearLayout4 = new LinearLayout(context);
                linearLayout4.setOrientation(i5);
                linearLayout4.setGravity(16);
                linearLayout4.setPadding(dp(context, 14), dp(context, 12), dp(context, 14), dp(context, 12));
                linearLayout4.setBackground(makeRoundedRipple(i2, iArgb, dp(context, 16)));
                linearLayout4.setClickable(true);
                linearLayout4.setFocusable(true);
                View view2 = new View(context);
                GradientDrawable gradientDrawable3 = new GradientDrawable();
                gradientDrawable3.setShape(1);
                gradientDrawable3.setColor(Color.argb(210, Color.red(i3), Color.green(i3), Color.blue(i3)));
                view2.setBackground(gradientDrawable3);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(context, 8), dp(context, 8));
                layoutParams2.rightMargin = dp(context, 12);
                linearLayout4.addView(view2, layoutParams2);
                TextView textView2 = new TextView(context);
                textView2.setText(charSequence2);
                textView2.setTextColor(i4);
                textView2.setTextSize(2, 15.0f);
                textView2.setTypeface(Typeface.create("sans-serif-medium", 0));
                linearLayout4.addView(textView2, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda33
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view3) {
                        GOKSettingsUI.lambda$showKeyboardMaterialListDialog$1(dialog, onClickListener, i14, view3);
                    }
                });
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams3.bottomMargin = dp(context, 6);
                linearLayout3.addView(linearLayout4, layoutParams3);
            }
            i14++;
            charSequenceArr2 = charSequenceArr;
            linearLayout = linearLayout;
            scrollView = scrollView;
            i2 = i2;
            i5 = 0;
        }
        ScrollView scrollView2 = scrollView;
        LinearLayout linearLayout5 = linearLayout;
        scrollView2.addView(linearLayout3);
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        int iMax = Math.max(dp(context, 140), (int) (displayMetrics.heightPixels * 0.52f));
        linearLayout3.measure(View.MeasureSpec.makeMeasureSpec(Math.min(displayMetrics.widthPixels - dp(context, 64), dp(context, 340)), Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(0, 0));
        linearLayout5.addView(scrollView2, new LinearLayout.LayoutParams(-1, Math.min(linearLayout3.getMeasuredHeight(), iMax)));
        LinearLayout linearLayout6 = new LinearLayout(context);
        linearLayout6.setOrientation(0);
        linearLayout6.setGravity(8388613);
        linearLayout6.setPadding(0, dp(context, 10), 0, 0);
        TextView textView3 = new TextView(context);
        textView3.setText("Close");
        textView3.setTextColor(i3);
        textView3.setTextSize(2, 14.0f);
        textView3.setTypeface(Typeface.create("sans-serif-medium", 1));
        textView3.setPadding(dp(context, 18), dp(context, 8), dp(context, 18), dp(context, 8));
        textView3.setBackground(makeRoundedRipple(Color.argb(26, Color.red(i3), Color.green(i3), Color.blue(i3)), iArgb, dp(context, 20)));
        textView3.setClickable(true);
        textView3.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                dialog.dismiss();
            }
        });
        linearLayout6.addView(textView3);
        linearLayout5.addView(linearLayout6);
        dialog.setContentView(linearLayout5);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setLayout(Math.min(displayMetrics.widthPixels - dp(context, 28), dp(context, 380)), -2);
            if (context != M.i || M.v == null || M.v.mPv == null) {
                window.setGravity(17);
            } else {
                try {
                    WindowManager.LayoutParams attributes = window.getAttributes();
                    attributes.token = M.v.mPv.getWindowToken();
                    attributes.type = 1003;
                    attributes.dimAmount = 0.25f;
                    window.setAttributes(attributes);
                    window.addFlags(131074);
                    window.setGravity(80);
                } catch (Throwable th) {
                }
            }
        }
        dialog.show();
    }

    public static void showMaterialKeyboardMenu(V v, Context context, CharSequence charSequence, CharSequence[] charSequenceArr, final DialogInterface.OnClickListener onClickListener) {
        int i;
        if (context == null || charSequenceArr == null) {
            return;
        }
        Palette paletteOf = Palette.of(context, v != null ? v.dt : ModernKit.isAppDarkMode(context));
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(context, 18), dp(context, 18), dp(context, 18), dp(context, 12));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(paletteOf.bgCard);
        gradientDrawable.setCornerRadius(dp(context, 26));
        linearLayout.setBackground(gradientDrawable);
        int i2 = 2;
        if (charSequence != null && charSequence.length() > 0) {
            LinearLayout linearLayout2 = new LinearLayout(context);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout2.setPadding(dp(context, 4), 0, dp(context, 4), dp(context, 12));
            String lowerCase = charSequence.toString().toLowerCase();
            if (lowerCase.contains("layout") || lowerCase.contains("diy") || lowerCase.contains("qwerty")) {
                i = 4;
            } else {
                i = (lowerCase.contains("lang") || lowerCase.contains("latin") || lowerCase.contains("cyrillic") || lowerCase.contains("asian") || lowerCase.contains("others") || lowerCase.contains("translit")) ? 5 : 9;
            }
            ImageView imageView = new ImageView(context);
            imageView.setImageDrawable(new GboardIconDrawable(i, paletteOf.accent, dp(context, 22)));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(context, 22), dp(context, 22));
            layoutParams.rightMargin = dp(context, 10);
            linearLayout2.addView(imageView, layoutParams);
            TextView textView = new TextView(context);
            textView.setText(charSequence);
            textView.setTextColor(paletteOf.txtPrimary);
            textView.setTextSize(2, 18.0f);
            textView.setTypeface(Typeface.DEFAULT_BOLD);
            linearLayout2.addView(textView);
            linearLayout.addView(linearLayout2);
        }
        ScrollView scrollView = new ScrollView(context);
        scrollView.setOverScrollMode(2);
        configureAutoHideScrollBar(scrollView);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setView(linearLayout).setCancelable(true).create();
        MenuPerfHelper.disableAnim(alertDialogCreate);
        final int i3 = 0;
        while (i3 < charSequenceArr.length) {
            CharSequence charSequence2 = charSequenceArr[i3];
            String string = charSequence2 != null ? charSequence2.toString() : M.N;
            boolean z = string.startsWith("[") || string.startsWith("- ");
            TextView textView2 = new TextView(context);
            textView2.setText(string);
            textView2.setTextSize(i2, z ? 14.5f : 15.0f);
            textView2.setTextColor(z ? paletteOf.accent : paletteOf.txtPrimary);
            textView2.setTypeface(z ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
            textView2.setPadding(dp(context, 16), dp(context, 12), dp(context, 16), dp(context, 12));
            textView2.setGravity(16);
            textView2.setBackground(MenuPerfHelper.getRowBg(context, paletteOf.inputBg, paletteOf.divider, dp(context, 14)));
            textView2.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda72
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    GOKSettingsUI.lambda$showMaterialKeyboardMenu$139(alertDialogCreate, onClickListener, i3, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            if (i3 < charSequenceArr.length - 1) {
                layoutParams2.bottomMargin = dp(context, 6);
            }
            linearLayout3.addView(textView2, layoutParams2);
            i3++;
            i2 = 2;
        }
        scrollView.addView(linearLayout3);
        int i4 = (int) (context.getResources().getDisplayMetrics().heightPixels * 0.56f);
        if (charSequenceArr.length <= 7) {
            i4 = -2;
        }
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, i4));
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(8388613);
        linearLayout4.setPadding(0, dp(context, 10), 0, 0);
        Button button = new Button(context);
        button.setText("Close");
        button.setAllCaps(false);
        button.setTextColor(paletteOf.accent);
        button.setTextSize(2, 14.0f);
        button.setTypeface(Typeface.DEFAULT_BOLD);
        button.setBackground(null);
        button.setStateListAnimator(null);
        button.setElevation(0.0f);
        button.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda73
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        linearLayout4.addView(button);
        linearLayout.addView(linearLayout4);
        try {
            Window window = alertDialogCreate.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(0));
                if (context == M.i && v != null && v.mPv != null) {
                    WindowManager.LayoutParams attributes = window.getAttributes();
                    attributes.token = v.mPv.getWindowToken();
                    attributes.type = 1003;
                    attributes.dimAmount = 0.0f;
                    window.setAttributes(attributes);
                    window.addFlags(131072);
                    window.clearFlags(2);
                }
            }
        } catch (Throwable th) {
        }
        alertDialogCreate.show();
        try {
            Window window2 = alertDialogCreate.getWindow();
            if (window2 != null) {
                window2.setLayout(Math.min(dp(context, 320), (int) (context.getResources().getDisplayMetrics().widthPixels * 0.86f)), -2);
            }
        } catch (Throwable th2) {
        }
    }

    public static Dialog showOptionDialog(Activity activity, String str, View view, boolean z, String str2, Runnable runnable, String str3) {
        if (activity == null || activity.isFinishing()) {
            return null;
        }
        Palette paletteOf = Palette.of(activity, ModernKit.isAppDarkMode(activity));
        return shouldRenderAsFullPage(str, str2, str3) ? showFullPageDialog(activity, paletteOf, str, view, str2, runnable) : showCompactModalDialog(activity, paletteOf, str, view, str2, runnable, str3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void showPreviewKeyboard(Activity activity, EditText editText) {
        if (activity == null || editText == null) {
            return;
        }
        try {
            editText.requestFocus();
            InputMethodManager inputMethodManager = (InputMethodManager) activity.getSystemService("input_method");
            if (inputMethodManager != null) {
                inputMethodManager.showSoftInput(editText, 2);
            }
        } catch (Throwable th) {
        }
    }

    private static void showPreviewKeyboardOnWindow(final Activity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        try {
            View decorView = activity.getWindow() != null ? activity.getWindow().getDecorView() : null;
            ViewGroup viewGroup = decorView != null ? (ViewGroup) decorView.findViewById(R.id.content) : null;
            if (viewGroup == null || viewGroup.getChildCount() <= 0 || !(viewGroup.getChildAt(0) instanceof LinearLayout)) {
                return;
            }
            LinearLayout linearLayout = (LinearLayout) viewGroup.getChildAt(0);
            final EditText editTextAttachPreviewInput = attachPreviewInput(activity, linearLayout);
            linearLayout.postDelayed(new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda123
                @Override // java.lang.Runnable
                public final void run() {
                    GOKSettingsUI.showPreviewKeyboard(activity, editTextAttachPreviewInput);
                }
            }, 120L);
        } catch (Throwable th) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void showUserDictionaryEntryDialog(final Activity activity, Palette palette, final long j, String str, String str2) {
        boolean z = j >= 0;
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(activity, 22), dp(activity, 6), dp(activity, 22), dp(activity, 10));
        TextView textView = new TextView(activity);
        textView.setText("Word or phrase");
        textView.setTextColor(palette.txtSecondary);
        textView.setTextSize(2, 12.5f);
        textView.setPadding(dp(activity, 2), 0, 0, dp(activity, 6));
        linearLayout.addView(textView);
        final EditText editText = new EditText(activity);
        editText.setHint("Enter word or text...");
        editText.setInputType(131073);
        editText.setMinLines(2);
        editText.setMaxLines(6);
        editText.setGravity(8388659);
        if (str != null) {
            editText.setText(str);
        }
        editText.setTextColor(palette.txtPrimary);
        editText.setHintTextColor(palette.txtSecondary);
        editText.setTextSize(2, 14.5f);
        editText.setPadding(dp(activity, 14), dp(activity, 10), dp(activity, 14), dp(activity, 10));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(palette.inputBg);
        gradientDrawable.setCornerRadius(dp(activity, 14));
        gradientDrawable.setStroke(dp(activity, 1), palette.divider);
        editText.setBackground(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(activity, 12);
        linearLayout.addView(editText, layoutParams);
        TextView textView2 = new TextView(activity);
        textView2.setText("Shortcut (optional)");
        textView2.setTextColor(palette.txtSecondary);
        textView2.setTextSize(2, 12.5f);
        textView2.setPadding(dp(activity, 2), 0, 0, dp(activity, 6));
        linearLayout.addView(textView2);
        final EditText editText2 = new EditText(activity);
        editText2.setHint("Mis. addr");
        editText2.setSingleLine(true);
        if (str2 != null) {
            editText2.setText(str2);
        }
        editText2.setTextColor(palette.txtPrimary);
        editText2.setHintTextColor(palette.txtSecondary);
        editText2.setTextSize(2, 14.5f);
        editText2.setPadding(dp(activity, 14), dp(activity, 10), dp(activity, 14), dp(activity, 10));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(palette.inputBg);
        gradientDrawable2.setCornerRadius(dp(activity, 14));
        gradientDrawable2.setStroke(dp(activity, 1), palette.divider);
        editText2.setBackground(gradientDrawable2);
        linearLayout.addView(editText2, new LinearLayout.LayoutParams(-1, -2));
        if (!z) {
            showCompactModalDialog(activity, palette, "Add to User Dictionary", linearLayout, "Save", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda28
                @Override // java.lang.Runnable
                public final void run() {
                    GOKSettingsUI.lambda$showUserDictionaryEntryDialog$47(editText, editText2, activity);
                }
            }, "Cancel");
            return;
        }
        TextView textView3 = new TextView(activity);
        textView3.setText("Delete this entry");
        textView3.setTextColor(palette.dark ? -30080 : -3790808);
        textView3.setTextSize(2, 13.5f);
        textView3.setTypeface(Typeface.create("sans-serif-medium", 0));
        textView3.setPadding(dp(activity, 4), dp(activity, 14), dp(activity, 4), dp(activity, 4));
        linearLayout.addView(textView3);
        textView3.setOnClickListener(new View.OnClickListener() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GOKSettingsUI.lambda$showUserDictionaryEntryDialog$45(activity, j, dialogArr, view);
            }
        });
        final Dialog[] dialogArr = {showCompactModalDialog(activity, palette, "Edit User Dictionary", linearLayout, "Save", new Runnable() { // from class: kl.ime.go.GOKSettingsUI$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                GOKSettingsUI.lambda$showUserDictionaryEntryDialog$46(editText, editText2, activity, j);
            }
        }, "Cancel")};
    }

    public static void stylePreferenceActivity(PreferenceActivity preferenceActivity) {
        if (preferenceActivity == null || preferenceActivity.isFinishing()) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 34) {
            try {
                preferenceActivity.overrideActivityTransition(0, 0, 0);
                preferenceActivity.overrideActivityTransition(1, 0, 0);
            } catch (Throwable th) {
            }
        }
        sAppContext = preferenceActivity.getApplicationContext();
        ModernKit.initContext(preferenceActivity);
        PreferenceGroup preferenceScreen = preferenceActivity.getPreferenceScreen();
        if (preferenceScreen == null) {
            return;
        }
        if (sPendingUserDictReload) {
            sPendingUserDictReload = false;
            List<String> list = sCustomStack.get(preferenceActivity);
            if (list != null && !list.isEmpty() && "user_dictionary".equals(list.get(list.size() - 1))) {
                sSaAnimDir = 0;
                renderUserDictionaryPage(preferenceActivity);
                return;
            }
        }
        Intent intent = preferenceActivity.getIntent();
        String stringExtra = intent != null ? intent.getStringExtra(EXTRA_CUSTOM_PAGE) : null;
        if (!TextUtils.isEmpty(stringExtra)) {
            List<String> arrayList = sCustomStack.get(preferenceActivity);
            if (arrayList == null) {
                arrayList = new ArrayList<>();
                sCustomStack.put(preferenceActivity, arrayList);
            }
            if (arrayList.isEmpty()) {
                arrayList.add(stringExtra);
            }
            renderCustomPage(preferenceActivity, arrayList.get(arrayList.size() - 1));
            return;
        }
        List<PreferenceGroup> arrayList2 = sSaStack.get(preferenceActivity);
        if (sPendingCustomStack != null && !sPendingCustomStack.isEmpty()) {
            ArrayList arrayList3 = new ArrayList(sPendingCustomStack);
            sPendingCustomStack = null;
            sCustomStack.put(preferenceActivity, arrayList3);
            renderCustomPage(preferenceActivity, (String) arrayList3.get(arrayList3.size() - 1));
            return;
        }
        if (arrayList2 == null || arrayList2.isEmpty()) {
            arrayList2 = new ArrayList<>();
            Intent intent2 = preferenceActivity.getIntent();
            String stringExtra2 = intent2 != null ? intent2.getStringExtra(EXTRA_ALPHA_KEY) : null;
            String stringExtra3 = intent2 != null ? intent2.getStringExtra(EXTRA_ALPHA_TITLE) : null;
            if (TextUtils.isEmpty(stringExtra2) && TextUtils.isEmpty(stringExtra3)) {
                try {
                    Intent intent3 = new Intent(preferenceActivity, (Class<?>) M.class);
                    intent3.addFlags(603979776);
                    preferenceActivity.startActivity(intent3);
                    preferenceActivity.finish();
                    preferenceActivity.overridePendingTransition(0, 0);
                    return;
                } catch (Throwable th2) {
                }
            }
            Preference preferenceFindPreferenceByKeyOrTitle = findPreferenceByKeyOrTitle(preferenceScreen, stringExtra2, "Gesture & Press".equalsIgnoreCase(stringExtra3) ? getResString(preferenceActivity, "gs", "Gesture / Swipe") : stringExtra3);
            if (preferenceFindPreferenceByKeyOrTitle != null && !(preferenceFindPreferenceByKeyOrTitle instanceof PreferenceGroup)) {
                delegatePrefClick(preferenceActivity, preferenceFindPreferenceByKeyOrTitle, ModernKit.isAppDarkMode(preferenceActivity));
                return;
            }
            boolean z = preferenceFindPreferenceByKeyOrTitle instanceof PreferenceGroup;
            if (z && ((PreferenceGroup) preferenceFindPreferenceByKeyOrTitle).getPreferenceCount() == 0) {
                delegatePrefClick(preferenceActivity, preferenceFindPreferenceByKeyOrTitle, ModernKit.isAppDarkMode(preferenceActivity));
            }
            if (z) {
                preferenceScreen = (PreferenceGroup) preferenceFindPreferenceByKeyOrTitle;
            }
            arrayList2.add(preferenceScreen);
            sSaStack.put(preferenceActivity, arrayList2);
            if (!TextUtils.isEmpty(stringExtra3)) {
                sSaBaseTitle.put(preferenceActivity, stringExtra3);
            } else if (preferenceScreen.getTitle() != null) {
                sSaBaseTitle.put(preferenceActivity, preferenceScreen.getTitle().toString());
            } else {
                sSaBaseTitle.put(preferenceActivity, "Settings");
            }
        }
        renderSaGroup(preferenceActivity, arrayList2.get(arrayList2.size() - 1));
    }

    public static void toggleInvisibleMode() {
        Context context = M.i != null ? M.i : sAppContext;
        if (context == null) {
            return;
        }
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        boolean z = defaultSharedPreferences.getBoolean("modern_inv_active", false);
        int[] iArr = {0, 1, 2, 3, 4, 5, 6, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18};
        SharedPreferences.Editor editorEdit = defaultSharedPreferences.edit();
        if (z) {
            for (int i = 0; i < 17; i++) {
                int i2 = iArr[i];
                int i3 = defaultSharedPreferences.getInt("modern_inv_saved_" + i2, defaultSharedPreferences.getInt("V.co" + i2, i2 < DEFAULT_CO_COLORS.length ? DEFAULT_CO_COLORS[i2] : -15328220));
                editorEdit.putInt("V.co" + i2, i3);
                if (M.v != null && M.v.co != null && i2 < M.v.co.length) {
                    M.v.co[i2] = i3;
                }
            }
            editorEdit.putBoolean("modern_inv_active", false).commit();
            ModernKit.showChangeToast(context, "Invisible mode disabled");
        } else {
            for (int i4 = 0; i4 < 17; i4++) {
                int i5 = iArr[i4];
                int i6 = (M.v == null || M.v.co == null || i5 >= M.v.co.length) ? defaultSharedPreferences.getInt("V.co" + i5, i5 < DEFAULT_CO_COLORS.length ? DEFAULT_CO_COLORS[i5] : -15328220) : M.v.co[i5];
                editorEdit.putInt("modern_inv_saved_" + i5, i6);
                int i7 = (i6 & 16777215) | ((i5 == 0 || i5 == 6 || i5 == 8 || i5 == 12) ? 0 : (i5 == 1 || i5 == 3 || i5 == 10 || i5 == 16) ? 637534208 : -1291845632);
                editorEdit.putInt("V.co" + i5, i7);
                if (M.v != null && M.v.co != null && i5 < M.v.co.length) {
                    M.v.co[i5] = i7;
                }
            }
            editorEdit.putBoolean("modern_inv_active", true).commit();
            ModernKit.showChangeToast(context, "Invisible mode enabled");
        }
        if (M.v != null) {
            try {
                M.v.ls();
            } catch (Throwable th) {
            }
            try {
                M.v.us();
            } catch (Throwable th2) {
            }
            try {
                M.v.iv();
            } catch (Throwable th3) {
            }
        }
        if (M.k != null) {
            try {
                if (M.k.d1 != null) {
                    M.k.d1.rs1();
                }
            } catch (Throwable th4) {
            }
            try {
                M.k.iv();
            } catch (Throwable th5) {
            }
        }
        ModernKit.liveRefresh();
    }

    private static void updateCalcLivePreview() {
        if (sCalcExpr.isEmpty()) {
            sCalcResult = M.N;
            return;
        }
        boolean z = true;
        char cCharAt = sCalcExpr.charAt(sCalcExpr.length() - 1);
        if (cCharAt == '+' || cCharAt == '-' || cCharAt == '*' || cCharAt == '/' || cCharAt == '(') {
            sCalcResult = M.N;
            return;
        }
        if (sCalcExpr.indexOf(43) < 0 && sCalcExpr.indexOf(42) < 0 && sCalcExpr.indexOf(47) < 0 && sCalcExpr.indexOf(40) < 0 && sCalcExpr.indexOf(45, 1) < 0) {
            z = false;
        }
        if (!z) {
            sCalcResult = M.N;
            return;
        }
        String strEvalCalcExpr = evalCalcExpr(sCalcExpr);
        if ("Error".equals(strEvalCalcExpr)) {
            sCalcResult = M.N;
        } else {
            sCalcResult = strEvalCalcExpr;
        }
    }

    private static void writeBoolPref(SharedPreferences sharedPreferences, String str, boolean z) {
        try {
            Map<String, ?> all = sharedPreferences.getAll();
            Object obj = all != null ? all.get(str) : null;
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            if (obj instanceof Number) {
                editorEdit.putInt(str, z ? 1 : 0);
            } else if (obj instanceof String) {
                editorEdit.putString(str, z ? "1" : "0");
            } else {
                editorEdit.putBoolean(str, z);
            }
            editorEdit.apply();
        } catch (Throwable th) {
        }
    }
}
