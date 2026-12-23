package kl.ime.oh;

import android.app.AlertDialog;
import android.app.WallpaperManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.PopupWindow;
import android.widget.SeekBar;
import android.widget.TextView;
import kl.ime.go.CalcEngine;
import kl.ime.go.DialogThemeHelper;
import kl.ime.go.GOKSettingsUI;
import kl.ime.go.ImeNavColor;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public class V {
    static final String AU = "K.au";
    static final String BH = "V.bh";
    static final String BM = "V.bm";
    static final String BRH = "V.brh";
    static final String CO = "V.co";
    static final String DS = "V.ds";
    static final String FB = "V.FB";
    static final String FD = "V.fd";
    static final String FS = "K.fs";
    static final String FS2 = "K.fs2";
    static final String GH = "K.gh";
    static final String GW = "K.gw";
    static final String LS = "K.ls";
    static final String PD = "K.pd";
    static final String RA = "K.ra";
    static final String RX = "K.rx";
    static final String SAL = "K.sal";
    private static final String SM = "V.sm";
    static final String TH = "K.th";
    static final String TM = "V.tm";
    static final String WP = "V.WP";
    public static String m = null;
    static final String mHps = "V.H";
    static final String mWps = "V.W";
    private static final String mXps = "V.X";
    private static final String mYps = "V.Y";
    static int mt;
    static boolean tlx;
    static TextView tv;
    static boolean vni;
    public int b;
    int bakH;
    int bakW;
    TextView cc;
    public int[] co;
    protected int[] coNew;
    public boolean dt;
    public int g1;
    PopupWindow mBW;
    private PopupWindow mPW;
    private PopupWindow mPW2;
    public PV mPv;
    public int o;
    public int r;
    final Typeface sf;
    Typeface tf;
    public boolean v;
    public static Paint p = new Paint(1);
    public static Paint p2 = new Paint(1);
    public static boolean fd = true;
    public static boolean ds = true;
    public static boolean fb = false;
    static boolean sd = false;
    public int mW = 550;
    public int mH = 400;
    public int mX = 300;
    public int mY = 550;
    public int mM = 0;
    boolean ready = false;
    public boolean wp = true;
    protected int[] coBq = {-1710619, 2013265919, -13421773, 436207616, -16777216, -12255233, 0, 0, 0, 0, -1439471975, -1, -12896181, -1, -11180425, -12298906, 520093696, -16777216, 0};
    public int ci = 0;
    private Rect r2 = new Rect();
    private long ct = 10;
    private int ct1 = 0;
    private CharSequence[] cjo = {"ABC+中文", "ABC+符號", "中文+符號"};
    private CharSequence[] hz = {"香港漢字", "台灣漢字", "简体汉字", "日本新字"};
    private CharSequence[] td = {"εχ๑тïς", "ｗｉｄｅ", "ⓐⓑⓒ", "ã→a", null, "CAPS", "🇧\u200b🇮\u200b🇬", "upside-down\n↑uʍop ǝpısdn↓", "🅑🅛🅐🅒🅚  🅒🅘🅡🅒🅛🅔", "S̶t̶r̶i̶k̶e̶t̶h̶r̶o̶u̶g̶h̶", "U͟n͟d͟e͟r͟l͟i͟n͟e͟", "Sᴍᴀʟʟ Cᴀᴘs", "a|b|c  d|e|f", "a.b.c  d.e.f", "a~b~c  d~e~f", "a_b_c  d_e_f", "Doͦuͮbleͤ Viͥsiͥoͦn", "ᑤᗩᑍᐰᗬIᕕᕡ"};
    String bak = null;
    PS ps = new PS();
    public int bh = 45;
    public int bm = 30;
    public int brh = 50;
    public int tm = 50;
    public SeekBar.OnSeekBarChangeListener sbcl = new SeekBar.OnSeekBarChangeListener() { // from class: kl.ime.oh.V.13
        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
            if (!V.this.v) {
                M.i.sk();
            }
            if (z) {
                int id = seekBar.getId();
                if (id == R.id.x) {
                    V.this.mX = (M.dm.widthPixels * i) / 100;
                    if (V.this.mX > M.dm.widthPixels - V.this.mW) {
                        V.this.mX = M.dm.widthPixels - V.this.mW;
                    }
                    V.this.snap();
                    V.this.update();
                } else if (id == R.id.y) {
                    V.this.mY = (M.dm.heightPixels * i) / 100;
                    if (V.this.mY > M.dm.heightPixels - V.this.mH) {
                        V.this.mH = M.dm.heightPixels - V.this.mY;
                    }
                    if (!V.fd) {
                        V.this.mH = M.dm.heightPixels - V.this.mY;
                        V.this.us();
                    }
                    V.this.snap();
                    V.this.update();
                } else if (id == R.id.w) {
                    V.this.mW = (M.dm.widthPixels * i) / 100;
                    V.this.us();
                    V.this.snap();
                    V.this.update();
                } else if (id == R.id.h) {
                    if (i < 10) {
                        i = 10;
                    }
                    V.this.mH = (M.dm.heightPixels * i) / 100;
                    if (V.this.mM == 1 || V.this.mH + V.this.mY > M.dm.heightPixels) {
                        V.this.mY = M.dm.heightPixels - V.this.mH;
                        V.this.snap();
                    }
                    V.this.us();
                    V.this.update();
                } else if (id == R.id.fntsz) {
                    M.k.fs = i + 50;
                } else if (id == R.id.fntsz2) {
                    M.k.fs2 = i + 50;
                } else if (id == R.id.kyrd) {
                    M.k.rx = (i * 30.0f) / 100.0f;
                } else if (id == R.id.kh) {
                    M.k.gh = i;
                } else if (id == R.id.kw) {
                    M.k.gw = i;
                    V.this.us();
                } else if (id == R.id.th) {
                    M.k.th1 = i;
                    V.this.us();
                } else if (id == R.id.pd) {
                    M.k.pd = i;
                    V.this.us();
                } else if (id == R.id.bh) {
                    V.this.bh = i;
                    V.this.us();
                } else if (id == R.id.bm) {
                    V.this.bm = i;
                    V.this.us();
                } else if (id == R.id.brh) {
                    V.this.brh = i;
                    V.this.us();
                } else if (id == R.id.tm) {
                    V.this.tm = i;
                } else if (id == R.id.r) {
                    V.this.r = (i * 255) / 100;
                    V.this.sc();
                } else if (id == R.id.g) {
                    V.this.g1 = (i * 255) / 100;
                    V.this.sc();
                } else if (id == R.id.b) {
                    V.this.b = (i * 255) / 100;
                    V.this.sc();
                } else if (id == R.id.o) {
                    V.this.o = (i * 255) / 100;
                    V.this.sc();
                } else if (id == R.id.ra) {
                    M.k.ra[V.this.ci - 6] = i / 2;
                }
            }
            M.k.d1.rs1();
            V.this.iv();
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
        }
    };
    int ivc = 10000;
    V1 v1 = new V1();

    enum E {
        n,
        r,
        b,
        t,
        l,
        tr,
        br,
        tl,
        bl
    }

    class PS {
        byte d;
        private boolean d2f;
        boolean m;
        private int ox;
        private int ox2;
        private int oy;
        private int oy2;

        PS() {
        }

        private void mv(int i, int i2) {
            int i3 = i - this.ox;
            int i4 = i2 - this.oy;
            if (!this.m) {
                if (V.fe(i3, i4) > M.k.thc / 20) {
                    this.m = true;
                    return;
                }
                return;
            }
            V.this.mX += i3;
            V.this.mY += i4;
            V.this.ck();
            this.ox = i;
            this.oy = i2;
            V.this.us();
            V.this.update();
        }

        boolean te(MotionEvent motionEvent, int i) {
            byte b;
            int action = motionEvent.getAction() & 255;
            int rawX = (int) motionEvent.getRawX();
            int rawY = (int) motionEvent.getRawY();
            if (action == 0) {
                byte b2 = this.d;
                if (b2 == 1) {
                    this.d = (byte) (b2 + 1);
                    this.ox2 = rawX;
                    this.oy2 = rawY;
                } else {
                    this.d2f = i == 1;
                    this.d = (byte) (b2 + 1);
                    this.ox = rawX;
                    this.oy = rawY;
                    this.m = false;
                    V.this.update();
                }
            } else if (action == 1) {
                byte b3 = this.d;
                if (b3 > 1) {
                    this.d = (byte) (b3 - 1);
                } else {
                    this.d = (byte) 0;
                    V.this.iv();
                    if (this.m) {
                        this.m = false;
                        V.this.snap();
                        V.this.ss();
                        M.c.mrs1();
                        M.k.ra();
                        return true;
                    }
                    V.this.update();
                }
            } else if (action == 2) {
                if (!this.d2f) {
                    i = this.d;
                }
                if (i == 1) {
                    mv(rawX, rawY);
                } else if (i == 2) {
                    this.m = true;
                    if (V.this.mM != 0) {
                        V.this.mM = 0;
                    }
                    if (!this.d2f) {
                        mv(rawX, rawY);
                    }
                    try {
                        if (!this.d2f) {
                            rawX = (int) motionEvent.getX(1);
                            rawY = (int) motionEvent.getY(1);
                        }
                        int i2 = rawX - this.ox2;
                        int i3 = rawY - this.oy2;
                        V.this.mW += i2;
                        V.this.mH += i3;
                        this.ox2 = rawX;
                        this.oy2 = rawY;
                        V.this.ck();
                        V.this.update();
                    } catch (Throwable unused) {
                        this.d = (byte) 1;
                    }
                }
            } else if (action == 5) {
                byte b4 = this.d;
                if (b4 == 1) {
                    this.d = (byte) (b4 + 1);
                    this.ox2 = (int) motionEvent.getX(1);
                    this.oy2 = (int) motionEvent.getY(1);
                }
            } else if (action == 6 && (b = this.d) > 1) {
                this.d = (byte) (b - 1);
            }
            return this.m;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public class PV extends View {
        public PV(Context context) {
            super(context);
        }

        @Override // android.view.View
        public void onAttachedToWindow() {
            super.onAttachedToWindow();
            V.this.ready = true;
            post(new Runnable() { // from class: kl.ime.oh.V.PV.1
                @Override // java.lang.Runnable
                public void run() {
                    V.this.s();
                }
            });
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            try {
                if (V.this.pm()) {
                    canvas.drawColor(M.v.co[0]);
                    M.c.d(canvas, M.dm.widthPixels, V.this.osY(), 0);
                } else if (V.this.mPW2 == null && !V.this.ps.m) {
                    canvas.translate(V.this.mX, 0.0f);
                    V.this.d(canvas);
                }
            } catch (Throwable th) {
                M.err(th);
            }
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int iOsY;
            int i3 = M.dm.widthPixels;
            if (M.i.hko) {
                iOsY = V.this.mM == 0 ? 0 : V.this.mH;
            } else {
                iOsY = V.this.osY();
            }
            setMeasuredDimension(i3, iOsY);
            if (M.i.hko) {
                V.this.sw();
            }
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            try {
                if (V.this.pm()) {
                    M.c.te(motionEvent);
                } else {
                    motionEvent.offsetLocation(-V.this.mX, 0.0f);
                    V.this.te(motionEvent, true, 1);
                }
            } catch (Throwable th) {
                M.err(th);
            }
            return true;
        }

        public void swp() {
            if (V.this.wp && M.i.hko) {
                if (S.s.bm == null) {
                    V.this.lbm();
                }
                if (S.s.bm == null) {
                    try {
                        Drawable drawable = WallpaperManager.getInstance(M.i).getDrawable();
                        if (V.this.mM == 1) {
                            setBackgroundDrawable(drawable);
                            V.this.v1.setBackgroundDrawable(null);
                        } else {
                            V.this.v1.setBackgroundDrawable(drawable);
                        }
                    } catch (Throwable unused) {
                    }
                } else {
                    V.this.v1.setBackgroundDrawable(null);
                }
            } else {
                if (S.s.bm != null) {
                    S.s.bm.recycle();
                    S.s.bm = null;
                }
                setBackgroundDrawable(null);
                V.this.v1.setBackgroundDrawable(null);
                M.k.d1.rs();
            }
            V.this.iv();
        }
    }

    class V1 extends View {
        boolean r;

        public V1() {
            super(M.i);
            this.r = false;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            try {
                if (getWidth() < V.this.mW / 2) {
                    return;
                }
                if (this.r && V.this.mPW2 != null) {
                    canvas.translate(((-V.this.mW) * 13) / 30, 0.0f);
                }
                V.this.d(canvas);
            } catch (Throwable th) {
                M.err(th);
            }
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            try {
                if (this.r && V.this.mPW2 != null) {
                    motionEvent.offsetLocation((V.this.mW * 13) / 30, 0.0f);
                }
                return V.this.te(motionEvent, true, 2);
            } catch (Throwable th) {
                M.err(th);
                return true;
            }
        }
    }

    public V(Context context) {
        int[] iArr = {-113294260, 0, -1, 16777215, -5389101, -6695215, 0, 33554432, 0, 0, 1996488704, -1, 1023410176, -4210756, -1431452461, 0, 1066842052, 0, 0};
        this.coNew = iArr;
        this.co = iArr;
        ls();
        this.sf = Typeface.createFromAsset(context.getAssets(), "S.ttf");
        this.tf = Typeface.DEFAULT;
        this.mPv = new PV(context);
        this.mPW = new PopupWindow(context);
        TextView textView = new TextView(context);
        tv = textView;
        textView.setPadding(0, osX() / 2, 0, 0);
        tv.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        tv.setGravity(17);
        iPW(this.mPW, this.v1);
    }

    static void ad(String str, String str2, String str3, String str4, CharSequence charSequence, DialogInterface.OnClickListener onClickListener, DialogInterface.OnDismissListener onDismissListener, AlertDialog.Builder builder, View view) {
        builder.setCancelable(true);
        builder.setTitle(str);
        builder.setPositiveButton(str2, onClickListener);
        builder.setNegativeButton(str3, onClickListener);
        if (onDismissListener != null) {
            builder.setOnDismissListener(onDismissListener);
        }
        if (str4 != null) {
            builder.setNeutralButton(str4, onClickListener);
        }
        builder.setMessage(charSequence);
        sd(builder.create(), view);
    }

    static void ad(String str, String str2, String str3, String str4, CharSequence charSequence, DialogInterface.OnClickListener onClickListener, DialogInterface.OnDismissListener onDismissListener, Context context) {
        ad(str, str2, str3, str4, charSequence, onClickListener, onDismissListener, DialogThemeHelper.builder(context), null);
    }

    static AlertDialog bqd(View view, String str, DialogInterface.OnClickListener onClickListener) {
        AlertDialog.Builder builder = DialogThemeHelper.builder(view.getContext());
        builder.setCancelable(true);
        builder.setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
        builder.setPositiveButton(android.R.string.ok, onClickListener);
        builder.setTitle(str);
        builder.setView(view);
        AlertDialog alertDialogCreate = builder.create();
        if (M.v != null) {
            V v = M.v;
            sd(alertDialogCreate, M.v != null ? M.v.mPv : null);
        } else {
            bqsd(alertDialogCreate);
        }
        return alertDialogCreate;
    }

    static AlertDialog bqd2(View view, String str) {
        AlertDialog.Builder builder = DialogThemeHelper.builder(view.getContext());
        builder.setCancelable(true);
        builder.setTitle(str);
        builder.setView(view);
        AlertDialog alertDialogCreate = builder.create();
        bqsd(alertDialogCreate);
        return alertDialogCreate;
    }

    private static void bqsd(AlertDialog alertDialog) {
        alertDialog.show();
        DialogThemeHelper.styleDialog(alertDialog);
    }

    private int cm(int i) {
        return (int) (((((double) ((M.dm.densityDpi * i) * 2)) * 0.3937007874d) / ((double) M.dm.density)) / 8.0d);
    }

    private void fd() {
    }

    public static int fe(int i, int i2) {
        return (i * i) + (i2 * i2);
    }

    private void iPW(PopupWindow popupWindow, View view) {
        popupWindow.setContentView(view);
        popupWindow.setClippingEnabled(true);
        popupWindow.setBackgroundDrawable(null);
        popupWindow.setWidth(this.mW);
        popupWindow.setHeight(this.mH);
    }

    static void id(Context context, String str, String str2) {
        DialogThemeHelper.builder(context).setTitle(str).setMessage(str2).setCancelable(false).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.6
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.cancel();
            }
        }).setNegativeButton(android.R.string.no, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.5
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.cancel();
            }
        }).setIcon(android.R.drawable.ic_dialog_alert).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lbm() {
        String string = S.s.sp.getString(S.WPU, null);
        if (string != null) {
            S.s.wp(Uri.parse(string), M.i);
        }
    }

    public static void ld(final Context context) {
        final View viewInflate = View.inflate(context, R.layout.lg, null);
        M.bq.ls();
        for (int i = 0; i < M.bq.id.length; i++) {
            scb(viewInflate, M.bq.id[i], M.bq.lg[i]);
        }
        bqd(viewInflate, context.getResources().getString(R.string.lg), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.16
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                dialogInterface.dismiss();
                StringBuilder sb = new StringBuilder();
                for (int i3 = 0; i3 < M.bq.id.length; i3++) {
                    sb.append(((CheckBox) viewInflate.findViewById(M.bq.id[i3])).isChecked() ? "1" : "-");
                }
                M.bq.ss(sb.toString());
                if (M.lc != null) {
                    M.bq.ex();
                    M.lc.s(0);
                }
                Context context2 = context;
                if (context2 instanceof BQS) {
                    ((BQS) context2).sync();
                }
            }
        });
        scbq(viewInflate, R.id.i1, M.bq.hs(M.bq.lgZh), new View.OnClickListener() { // from class: kl.ime.oh.V.17
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CheckBox checkBox = (CheckBox) view;
                checkBox.setChecked(M.bq.hs(M.bq.lgZh));
                V.ldzh(checkBox);
            }
        });
        scbq(viewInflate, R.id.i2, M.bq.hs(M.bq.lgJa), new View.OnClickListener() { // from class: kl.ime.oh.V.18
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CheckBox checkBox = (CheckBox) view;
                checkBox.setChecked(M.bq.hs(M.bq.lgJa));
                V.ldja(checkBox);
            }
        });
    }

    public static void ld(final CheckBox checkBox, String str, int i, final boolean[] zArr, final String str2) {
        final View viewInflate = View.inflate(checkBox.getContext(), i, null);
        for (int i2 = 0; i2 < zArr.length; i2++) {
            scb(viewInflate, M.bq.id[i2], zArr[i2]);
        }
        bqd(viewInflate, str, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.19
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i3) {
                dialogInterface.dismiss();
                StringBuilder sb = new StringBuilder();
                boolean z = false;
                for (int i4 = 0; i4 < zArr.length; i4++) {
                    boolean zIsChecked = ((CheckBox) viewInflate.findViewById(M.bq.id[i4])).isChecked();
                    z |= zIsChecked;
                    sb.append(zIsChecked ? "1" : "-");
                }
                M.bq.ssLg(str2, sb.toString(), zArr);
                checkBox.setChecked(z);
            }
        });
    }

    public static void ldja(CheckBox checkBox) {
        ld(checkBox, "日本語", BQS.touch ? R.layout.bqja : R.layout.bqja2, M.bq.lgJa, "BQ.ja");
    }

    public static void ldzh(CheckBox checkBox) {
        ld(checkBox, "中文", R.layout.bqzh, M.bq.lgZh, "BQ.zh");
    }

    private void osbcl(int i, View view, int i2) {
        osbcl1(i, view, (i2 * 100) / 255);
    }

    private void osbcl1(int i, View view, int i2) {
        SeekBar seekBar = (SeekBar) view.findViewById(i);
        seekBar.setOnSeekBarChangeListener(this.sbcl);
        seekBar.setProgress(i2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean pm() {
        return this.mPv.getHeight() <= osY();
    }

    private void s2pw(View view, int i, int i2, int i3, int i4) {
        PopupWindow popupWindow = this.mBW;
        if (popupWindow != null) {
            popupWindow.dismiss();
        }
        PopupWindow popupWindow2 = new PopupWindow(M.i);
        this.mBW = popupWindow2;
        popupWindow2.setBackgroundDrawable(null);
        this.mBW.setWidth(i);
        if (i2 < 300) {
            i2 = 300;
        }
        this.mBW.setHeight(i2);
        this.mBW.setContentView(view);
        this.mBW.showAtLocation(this.mPv, 0, i3, i4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sc() {
        this.co[this.ci] = (this.o << 24) | (this.r << 16) | (this.g1 << 8) | this.b;
        gc();
    }

    private static void scb(View view, int i, boolean z) {
        CheckBox checkBox = (CheckBox) view.findViewById(i);
        checkBox.setVisibility(0);
        checkBox.setChecked(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean scb(View view, int i, String str) {
        boolean zIsChecked = ((CheckBox) view.findViewById(i)).isChecked();
        if (str != null) {
            S.s.s(str, zIsChecked);
        }
        return zIsChecked;
    }

    private static void scbq(View view, int i, boolean z, View.OnClickListener onClickListener) {
        CheckBox checkBox = (CheckBox) view.findViewById(i);
        checkBox.setVisibility(0);
        checkBox.setOnClickListener(onClickListener);
        checkBox.setChecked(z);
    }

    private static void sd(AlertDialog alertDialog, View view) {
        ListView listView;
        if (view != null) {
            try {
                Window window = alertDialog.getWindow();
                WindowManager.LayoutParams attributes = window.getAttributes();
                attributes.token = view.getWindowToken();
                attributes.type = 1003;
                attributes.dimAmount = 0.2f;
                window.setAttributes(attributes);
                window.addFlags(131074);
                window.setGravity(80);
            } catch (Throwable th) {
                M.err(th);
                return;
            }
        }
        if (sd && (listView = alertDialog.getListView()) != null) {
            listView.setDivider(new ColorDrawable(1435011208));
            listView.setDividerHeight(4);
        }
        alertDialog.show();
        DialogThemeHelper.styleDialog(alertDialog);
    }

    static void sh(String str, String str2) {
        Intent intent = new Intent("android.intent.action.SEND", (Uri) null);
        intent.setType("text/plain");
        if (str2 != null) {
            intent.putExtra("android.intent.extra.SUBJECT", str2);
        }
        intent.putExtra("android.intent.extra.TEXT", str);
        M.sa(Intent.createChooser(intent, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sw() {
        if (S.s.g(SM + m, false)) {
            if (this.mPW2 == null) {
                ts();
            }
        } else if (this.mPW2 != null) {
            ts();
        }
        update();
    }

    static AlertDialog thd(View view, String str, DialogInterface.OnClickListener onClickListener) {
        AlertDialog.Builder builder = DialogThemeHelper.builder(view.getContext());
        builder.setCancelable(true);
        builder.setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
        builder.setNeutralButton(R.string.mre, onClickListener);
        builder.setTitle(str);
        builder.setView(view);
        AlertDialog alertDialogCreate = builder.create();
        if (M.v != null) {
            V v = M.v;
            sd(alertDialogCreate, M.v != null ? M.v.mPv : null);
        } else {
            bqsd(alertDialogCreate);
        }
        return alertDialogCreate;
    }

    public static void thm(Context context) {
        View viewInflate = View.inflate(context, R.layout.bqthm, null);
        ((ImageView) viewInflate.findViewById(R.id.i1)).setImageDrawable(new Th(0));
        ((ImageView) viewInflate.findViewById(R.id.i2)).setImageDrawable(new Th(1));
        final AlertDialog alertDialogThd = thd(viewInflate, context.getResources().getString(R.string.thm), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.7
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                M.v.thm1();
            }
        });
        View.OnClickListener onClickListener = new View.OnClickListener() { // from class: kl.ime.oh.V.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SharedPreferences.Editor editorSpe = S.s.spe();
                if (view.getId() == R.id.i2) {
                    Th.set(1);
                } else {
                    Th.set(0);
                }
                editorSpe.commit();
                alertDialogThd.dismiss();
            }
        };
        viewInflate.findViewById(R.id.i1).setOnClickListener(onClickListener);
        viewInflate.findViewById(R.id.i2).setOnClickListener(onClickListener);
    }

    void a(int i) {
        View viewInflate;
        I i2 = M.i;
        int i3 = 2;
        if (i == 2) {
            viewInflate = ((LayoutInflater) i2.getSystemService("layout_inflater")).inflate(R.layout.sz, (ViewGroup) null, false);
            cb(viewInflate, R.id.ds, ds);
            cb(viewInflate, R.id.fd, fd);
            osbcl1(R.id.x, viewInflate, (this.mX * 100) / M.dm.widthPixels);
            osbcl1(R.id.y, viewInflate, (this.mY * 100) / M.dm.heightPixels);
            osbcl1(R.id.w, viewInflate, (this.mW * 100) / M.dm.widthPixels);
            osbcl1(R.id.h, viewInflate, (this.mH * 100) / M.dm.heightPixels);
            if (this.mM != 0) {
                this.mM = 0;
                this.mPv.requestLayout();
            }
        } else if (i != 3) {
            viewInflate = ((LayoutInflater) i2.getSystemService("layout_inflater")).inflate(R.layout.la, (ViewGroup) null, false);
            cb(viewInflate, R.id.sal, M.k.sal1);
            cb(viewInflate, R.id.auc, M.k.auc);
            cb(viewInflate, R.id.wp, this.wp);
            cb(viewInflate, R.id.ss1, M.k.sh);
            cb(viewInflate, R.id.fb, fb);
            osbcl1(R.id.kh, viewInflate, M.k.gh);
            osbcl1(R.id.kw, viewInflate, M.k.gw);
            osbcl1(R.id.bh, viewInflate, this.bh);
            osbcl1(R.id.bm, viewInflate, this.bm);
            osbcl1(R.id.tm, viewInflate, this.tm);
            osbcl1(R.id.brh, viewInflate, this.brh);
            osbcl1(R.id.kyrd, viewInflate, (int) ((M.k.rx * 100.0f) / 30.0f));
            osbcl1(R.id.fntsz, viewInflate, M.k.fs - 50);
            osbcl1(R.id.fntsz2, viewInflate, M.k.fs2 - 50);
        } else {
            viewInflate = ((LayoutInflater) i2.getSystemService("layout_inflater")).inflate(R.layout.co1, (ViewGroup) null, false);
            this.cc = (TextView) viewInflate.findViewById(R.id.cc);
            gc();
            osbcl(R.id.r, viewInflate, this.r);
            osbcl(R.id.g, viewInflate, this.g1);
            osbcl(R.id.b, viewInflate, this.b);
            osbcl(R.id.o, viewInflate, this.o);
            int i4 = this.ci;
            if (i4 < 6 || i4 > 9) {
                viewInflate.findViewById(R.id.ra1).setVisibility(4);
            } else {
                osbcl1(R.id.ra, viewInflate, M.k.ra[this.ci - 6] * 2);
            }
        }
        View view = viewInflate;
        int i5 = 1;
        if (M.dm.widthPixels <= M.dm.heightPixels) {
            i5 = 2;
            i3 = 1;
        }
        if (view == null) {
            return;
        }
        int i6 = M.dm.widthPixels / i3;
        int i7 = M.dm.heightPixels / i5;
        int i8 = i7 < 700 ? 700 : i7;
        PopupWindow popupWindow = this.mPW2;
        if (popupWindow != null) {
            popupWindow.dismiss();
        }
        try {
            s2pw(view, i6, i8, 0, -M.dm.heightPixels);
        } catch (Throwable unused) {
            M.msg("Something wrong, please try again.");
        }
    }

    public void abt(Context context) {
        try {
            PackageInfo packageInfo = M.i.getPackageManager().getPackageInfo(M.i.getPackageName(), 0);
            String[] stringArray = M.i.getResources().getStringArray(R.array.abt);
            M.i.cm();
            md(context, ModernKit.formatAboutVersion(packageInfo.versionName), stringArray, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.4
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    switch (i) {
                        case ModernKit.THEME_GBOARD_LIGHT /* 0 */:
                            M.sa(M.pp());
                            break;
                        case 1:
                            M.sa(M.hp("feedback.html"));
                            break;
                        case 2:
                            M.sa(M.um());
                            break;
                        case 3:
                            V.sh("D๑พทℓ๑α∂ Mบℓтïℓïทg👍OKεγв๑αя∂ https://play.google.com/store/apps/details?id=kl.ime.oh ⇦ԅ(ˆ。ˆԅ) 🆒🆕\u200c🐌🐚🇴\u200c🇰\u200c🇪\u200c🇾\u200c🇧\u200c🇴\u200c🇦\u200c🇷\u200c🇩🐞🐙🆓🆗 #Multiling #OKeyboard #Android", null);
                            break;
                        case ModernKit.THEME_MATERIAL_YOU /* 4 */:
                            M.sa(M.cl());
                            break;
                        case ModernKit.THEME_GREO_DEFAULT /* 5 */:
                            M.sa(M.hp("support-honso-multiling-o-keyboard.html"));
                            break;
                        case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                            M.sa(M.hp("ms.html"));
                            break;
                    }
                }
            });
        } catch (Throwable th) {
            M.err(th);
        }
    }

    public void ad() {
        final View viewInflate = View.inflate(M.i, R.layout.ac, null);
        scb(viewInflate, R.id.fp, M.i.ap);
        scb(viewInflate, R.id.isas, M.i.isas);
        scb(viewInflate, R.id.isbs, M.i.isbs);
        scb(viewInflate, R.id.ps, M.i.ps);
        scb(viewInflate, R.id.i4, M.i.ac);
        scb(viewInflate, R.id.i6, M.i.aA);
        if (M.lc.l(X.fr)) {
            scb(viewInflate, R.id.i5, M.i.apfr);
        }
        cd(viewInflate, M.i.gs(R.string.au), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.14
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
                M.i.ap = V.scb(viewInflate, R.id.fp, "I.AP");
                M.i.isas = V.scb(viewInflate, R.id.isas, "I.sw");
                M.i.isbs = !M.i.isas && V.scb(viewInflate, R.id.isbs, "I.isbs");
                M.i.ps = !M.i.isbs && V.scb(viewInflate, R.id.ps, "I.ps");
                M.i.ac = V.scb(viewInflate, R.id.i4, "I.ac");
                M.i.aA = V.scb(viewInflate, R.id.i6, S.IAA);
                if (M.lc.l(X.fr)) {
                    M.i.apfr = V.scb(viewInflate, R.id.i5, "I.APFR");
                }
                BinaryDictionary.sf();
            }
        });
    }

    void ad(int i, String str) {
        ad(M.i.gs(i), M.i.gs(android.R.string.ok), null, null, str, null, null);
    }

    void ad(String str) {
        ad(M.i.gs(R.string.inf), M.i.gs(android.R.string.ok), null, null, str, null, null);
    }

    void ad(String str, String str2, String str3, String str4, CharSequence charSequence, DialogInterface.OnClickListener onClickListener, DialogInterface.OnDismissListener onDismissListener) {
        ad(str, str2, str3, str4, charSequence, onClickListener, onDismissListener, DialogThemeHelper.builder(M.i), this.mPv);
    }

    void cb(View view, int i, boolean z) {
        CheckBox checkBox = (CheckBox) view.findViewById(i);
        checkBox.setChecked(z);
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: kl.ime.oh.V.12
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                int id = compoundButton.getId();
                if (id == R.id.ds) {
                    V.ds = z2;
                    return;
                }
                if (id == R.id.fd) {
                    V.fd = z2;
                    return;
                }
                if (id == R.id.wp) {
                    V.this.wp = z2;
                    V.this.mPv.swp();
                    return;
                }
                if (id == R.id.ss1) {
                    M.k.sh = z2;
                    V.this.iv();
                    return;
                }
                if (id == R.id.fb) {
                    V.fb = z2;
                    V.p.setFakeBoldText(V.fb);
                    V.this.iv();
                } else if (id == R.id.auc) {
                    M.k.auc = z2;
                    V.this.iv();
                } else if (id == R.id.sal) {
                    M.k.sal1 = z2;
                    V.this.iv();
                }
            }
        });
    }

    void cd(View view, String str, DialogInterface.OnClickListener onClickListener) {
        AlertDialog.Builder builder = DialogThemeHelper.builder(M.i);
        builder.setCancelable(true);
        builder.setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
        builder.setPositiveButton(android.R.string.ok, onClickListener);
        builder.setTitle(str);
        builder.setView(view);
        sd(builder.create(), this.mPv);
    }

    void cj() {
        md(null, this.cjo, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                Zh.cjo = i;
                S.s.s();
                V.this.iv();
            }
        });
    }

    public void ck() {
        int i = M.dm.widthPixels;
        int i2 = this.mW;
        if (i2 > i) {
            this.mW = i;
            i2 = i;
        }
        int i3 = i - i2;
        if (this.mX > i3) {
            this.mX = i3;
        }
        int i4 = (M.dm.heightPixels * 9) / 10;
        if (m != ".L") {
            i4 = (i4 * 5) / 6;
        }
        if (this.mH > i4) {
            this.mH = i4;
        }
        if (this.mX < 0) {
            this.mX = 0;
        }
        if (this.mY < 0) {
            this.mY = 0;
        }
        int i5 = (M.dm.densityDpi * 3) / 2;
        int i6 = M.dm.densityDpi / 2;
        if (this.mW < i5) {
            this.mW = i5;
        }
        if (this.mH < i6) {
            this.mH = i6;
        }
    }

    void co() {
        md(null, M.i.getResources().getStringArray(R.array.comnu), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.11
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
                Intent intentL = K.l(M.i, SP.class);
                intentL.putExtra("co", i + 1);
                M.sa(M.i, intentL, null);
            }
        });
    }

    void d() {
        PopupWindow popupWindow = this.mPW;
        if (popupWindow != null) {
            try {
                if (popupWindow.isShowing()) {
                    popupWindow.update(0, 0, 0, 0);
                    try {
                        PopupWindow popupWindow2 = this.mPW;
                        if (popupWindow2 != null) {
                            popupWindow2.dismiss();
                        }
                    } catch (Throwable unused) {
                    }
                }
            } catch (Throwable unused2) {
            }
        }
        PopupWindow popupWindow3 = this.mPW2;
        if (popupWindow3 != null) {
            try {
                if (popupWindow3.isShowing()) {
                    popupWindow3.dismiss();
                }
            } catch (Throwable unused3) {
            }
        }
        this.mPW = null;
        this.mPW2 = null;
        try {
            dbw();
        } catch (Throwable th) {
            M.l(th);
        }
    }

    protected void d(Canvas canvas) {
        this.ivc -= 6;
        if (this.mM == 0 && M.c.fu((-M.v.mH) / 2)) {
            return;
        }
        M.k.r.set(0.0f, 0.0f, this.mW, this.mH);
        p.setColor(M.v.co[0]);
        p.clearShadowLayer();
        if (S.s.bm != null) {
            canvas.drawBitmap(S.s.bm, (Rect) null, this.r2, (Paint) null);
        }
        canvas.drawRect(M.k.r, p);
        int iOsX = osX();
        int iOsY = osY();
        C c = M.c;
        int i = this.mW;
        int iBrh = (c.cm == null && M.c.moved) ? this.mH - M.k.brh() : iOsY - ((this.mH * this.tm) / 1500);
        GOKSettingsUI.saveAndClearCm(c);
        c.d(canvas, i, iBrh, iOsX);
        GOKSettingsUI.restoreCm(c);
        if (c.cm != null) {
            GOKSettingsUI.drawNonPopupClipboard(canvas, i, this.mH, iBrh, c);
            return;
        }
        canvas.translate(iOsX, iOsY);
        long jCurrentTimeMillis = System.currentTimeMillis();
        try {
            M.k.d1(canvas, iOsY);
            if (CalcEngine.isActive()) {
                CalcEngine.drawTextbox(canvas, this.mW, iOsY);
            }
        } catch (Throwable th) {
            M.l(th);
        }
        long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
        if (!M.k.d1.cx || jCurrentTimeMillis2 <= this.ct) {
            return;
        }
        if (M.k.d1.cc > this.ct1) {
            K.D1 d1 = M.k.d1;
            d1.cc = (byte) (d1.cc - 1);
            this.ct1 = -6;
            return;
        }
        K.D1 d2 = M.k.d1;
        d2.cc = (byte) (d2.cc + 1);
        this.ct1 = 0;
        if (M.k.d1.cc == 0) {
            this.ct = jCurrentTimeMillis2;
            M.k.d1.cc = (byte) 3;
        }
    }

    boolean dbw() {
        PopupWindow popupWindow = this.mBW;
        if (popupWindow == null || !popupWindow.isShowing()) {
            return false;
        }
        this.mBW.dismiss();
        snap();
        ss();
        this.mBW = null;
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x001c  */
    public void dha() {
        int i;
        if (Old.api(11)) {
            if (M.k.ra[0] <= 3) {
                i = M.k.ra[2] > 3 ? 1 : 2;
            }
            M.k.ra[1] = Math.min(25, M.k.ra[1]);
            M.k.ra[3] = Math.min(25, M.k.ra[3]);
            this.mPv.setLayerType(i, null);
            this.v1.setLayerType(i, null);
        }
    }

    void ds() {
        PopupWindow popupWindow = this.mPW2;
        if (popupWindow != null) {
            try {
                popupWindow.dismiss();
            } catch (Throwable th) {
                M.err(th);
            }
            this.mPW2 = null;
        }
    }

    public void dt(Canvas canvas, CharSequence charSequence, RectF rectF, Paint paint, float f, float f2, float f3) {
        try {
            tv.setText(charSequence);
            tv.setTextColor(paint.getColor());
            tv.setTypeface(paint.getTypeface());
            tv.setTextSize(0, paint.getTextSize() * f);
            float f4 = rectF.left + f2;
            float f5 = rectF.top + f3;
            tv.layout((int) f4, (int) f5, (int) rectF.right, ((int) rectF.bottom) + 100);
            canvas.translate(f4, f5);
            tv.draw(canvas);
            canvas.translate(-f4, -f5);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    String fsk() {
        return "V.fs" + m;
    }

    void gc() {
        int i = this.co[this.ci];
        TextView textView = this.cc;
        if (textView != null) {
            textView.setText(Long.toHexString((-4294967296L) | ((long) i)).substring(8));
        }
        this.b = i & 255;
        this.g1 = (i >>> 8) & 255;
        this.r = (i >>> 16) & 255;
        this.o = (i >>> 24) & 255;
    }

    public boolean hb() {
        if (dbw()) {
            return true;
        }
        if (this.v) {
            d();
            M.i.requestHideSelf(0);
            this.v = false;
            return true;
        }
        if (!M.i.scv) {
            return false;
        }
        M.i.scv(false);
        return true;
    }

    void hd() {
        md(null, this.hz, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                Zh.hz = i;
                S.s.s();
                M.i.p();
            }
        });
    }

    void ho() {
        try {
            md("Hangouts Easter Eggs", M.i.getResources().getStringArray(R.array.ho), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.10
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    String str;
                    if (i == 0) {
                        str = "/ponies";
                    } else if (i != 1) {
                        str = i != 2 ? null : "/pitchforks";
                    } else {
                        str = "/ponystream";
                    }
                    int length = str.length();
                    for (int i2 = 0; i2 < length; i2++) {
                        M.i.skc(str.charAt(i2));
                    }
                    M.i.skc('\n');
                }
            });
        } catch (Throwable unused) {
        }
    }

    public boolean is() {
        return this.v;
    }

    public void iv() {
        this.ivc += 5;
        this.v1.postInvalidate();
        PopupWindow popupWindow = this.mPW2;
        if (popupWindow != null) {
            popupWindow.getContentView().postInvalidate();
        }
        this.mPv.postInvalidate();
    }

    public void ls() {
        int i = (M.dm.densityDpi * 800) / 240;
        this.mW = i;
        this.mH = (i * 7) / 10;
        M.k.kthw = (this.mW * mt) / 250;
        K k = M.k;
        int i2 = this.mH;
        k.thc = (i2 * i2) / 80;
        if (this.mW * 3 > M.dm.widthPixels * 2 || !fd) {
            int i3 = M.dm.widthPixels;
            this.mW = i3;
            this.mH = (i3 * 7) / 10;
        }
        if (this.mH * 3 > M.dm.heightPixels * 2) {
            this.mH = (M.dm.heightPixels * 2) / 3;
        }
        M.k.gw = 5;
        M.k.gh = 30;
        this.mX = M.dm.widthPixels - this.mW;
        int i4 = M.dm.heightPixels - this.mH;
        this.mY = i4;
        if (this.mX > this.mW / 4) {
            this.mY = i4 - (M.dm.heightPixels / 12);
        }
        SharedPreferences sharedPreferences = S.s.sp;
        this.mW = sharedPreferences.getInt(mWps + m, this.mW);
        this.mH = sharedPreferences.getInt(mHps + m, this.mH);
        this.mX = sharedPreferences.getInt(mXps + m, this.mX);
        this.mY = sharedPreferences.getInt(mYps + m, this.mY);
        if (this.mW > M.dm.widthPixels) {
            int i5 = M.dm.widthPixels;
            this.mW = i5;
            int i6 = (i5 * 9) / 10;
            if (i6 > M.dm.heightPixels) {
                i6 = (M.dm.heightPixels * 2) / 3;
            }
            this.mY += this.mH - i6;
            this.mH = i6;
        }
        int i7 = M.dm.heightPixels;
        int i8 = this.mH;
        if (i8 > i7) {
            this.mH = i7;
        } else if (i8 < M.dm.heightPixels / 9) {
            this.mH = M.dm.heightPixels / 9;
        }
        this.bh = sharedPreferences.getInt(BH + m, this.bh);
        this.bm = sharedPreferences.getInt(BM + m, this.bm);
        this.brh = sharedPreferences.getInt(BRH + m, this.brh);
        this.tm = sharedPreferences.getInt(TM + m, this.tm);
        M.k.th1 = sharedPreferences.getInt(TH + m, 40);
        M.k.pd = sharedPreferences.getInt(PD + m, 0);
        M.k.gw = sharedPreferences.getInt(GW + m, M.k.gw);
        M.k.gh = sharedPreferences.getInt(GH + m, M.k.gh);
        M.k.sal1 = sharedPreferences.getBoolean(SAL, M.k.sal1);
        M.k.ls = sharedPreferences.getBoolean(LS, M.k.ls);
        M.k.auc = sharedPreferences.getBoolean(AU, M.k.auc);
        boolean z = sharedPreferences.getBoolean(FB, fb);
        fb = z;
        p.setFakeBoldText(z);
        p2.setTextAlign(Paint.Align.LEFT);
        M.k.rx = sharedPreferences.getFloat(RX + m, M.k.rx);
        M.k.ra[0] = sharedPreferences.getInt(RA, M.k.ra[0]);
        for (int i9 = 0; i9 < M.k.ra.length; i9++) {
            M.k.ra[i9] = sharedPreferences.getInt(RA + i9, M.k.ra[i9]);
        }
        M.k.fs = sharedPreferences.getInt(FS + m, M.k.fs);
        M.k.fs2 = sharedPreferences.getInt(FS2 + m, M.k.fs2);
        int i10 = 0;
        while (true) {
            int[] iArr = this.co;
            if (i10 >= iArr.length) {
                break;
            }
            iArr[i10] = sharedPreferences.getInt(CO + i10, this.co[i10]);
            i10++;
        }
        this.wp = this.mM == 1;
        boolean z2 = sharedPreferences.getBoolean(WP + m, this.wp);
        this.wp = z2;
        if (z2 && S.s.bm == null) {
            lbm();
        }
        ImeNavColor.forceSync(this);
    }

    int md() {
        return ((this.mPW2 == null ? 10 : 200) * M.dm.densityDpi) / 2400;
    }

    void md(Context context, CharSequence charSequence, CharSequence[] charSequenceArr, DialogInterface.OnClickListener onClickListener) {
        GOKSettingsUI.showMaterialKeyboardMenu(this, context, charSequence, charSequenceArr, onClickListener);
    }

    void md(CharSequence charSequence, CharSequence[] charSequenceArr, DialogInterface.OnClickListener onClickListener) {
        md(M.i, charSequence, charSequenceArr, onClickListener);
    }

    public int osX() {
        int i = M.k.pd;
        int i2 = this.mW;
        return ((i * i2) / 400) + (i2 + 10 > M.dm.widthPixels ? M.k.gw >> 1 : this.mH / 30);
    }

    public int osY() {
        return ((this.mH * 2) * this.bh) / 550;
    }

    public void pd() {
        final View viewInflate = View.inflate(M.i, R.layout.pd, null);
        scb(viewInflate, R.id.i1, M.i.p);
        scb(viewInflate, R.id.i2, M.k.sm);
        scb(viewInflate, R.id.i3, M.i.nwp);
        scb(viewInflate, R.id.i4, M.i.clc);
        cd(viewInflate, M.i.gs(R.string.tp), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.15
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
                M.i.p = V.scb(viewInflate, R.id.i1, S.s.kip());
                if (M.i.p) {
                    S.s.s("I.P", true);
                }
                M.i.osi1();
                M.k.sm = V.scb(viewInflate, R.id.i2, "I.gs");
                M.i.nwp = V.scb(viewInflate, R.id.i3, "I.nwp");
                M.i.nwp();
                M.i.clc = V.scb(viewInflate, R.id.i4, "I.calc");
                M.i.p(null);
            }
        });
    }

    public void res() {
        IESet.parse(this.bak, M.i, true);
        ls();
        this.mH = this.bakH;
        this.mW = this.bakW;
        us();
    }

    void s() {
        try {
            if (this.ready && this.v) {
                sw();
            }
        } catch (Throwable th) {
            M.l(th);
        }
    }

    public void set(int[] iArr) {
        M.k.gw = 10;
        M.k.gh = 15;
        M.k.rx = 23.0f;
        V v = M.v;
        int i = 0;
        fb = false;
        for (int i2 = 0; i2 < M.k.ra.length; i2++) {
            M.k.ra[i2] = 0;
        }
        while (true) {
            int[] iArr2 = this.co;
            if (i >= iArr2.length) {
                ImeNavColor.forceSync(this);
                return;
            } else {
                iArr2[i] = iArr[i];
                i++;
            }
        }
    }

    public void set(int[] iArr, int i, int i2) {
        set(iArr);
        this.mH = i;
        this.mW = i2;
        us();
    }

    public void skc() {
        skc(1, 3);
        skc(2, 4);
        skc(6, 8);
        skc(7, 9);
        skc(6, 8);
        skc(14, 15);
        ss();
        iv();
    }

    void skc(int i, int i2) {
        int[] iArr = this.co;
        int i3 = iArr[i];
        iArr[i] = iArr[i2];
        iArr[i2] = i3;
    }

    public void snap() {
        M.k.d1.rs1();
        snap1();
        boolean z = false;
        boolean z2 = this.mM == 1 && (M.dm.heightPixels - M.v.mH) * 240 < M.dm.densityDpi * 200;
        I i = M.i;
        if (!M.i.wb && S.s.g(fsk(), z2)) {
            z = true;
        }
        i.fs = z;
        try {
            M.i.updateFullscreenMode();
        } catch (Throwable th) {
            M.l(th);
        }
        this.mPv.swp();
        this.mPv.requestLayout();
        M.dv.requestLayout();
    }

    public void snap1() {
        int i = this.mH / 1000;
        int i2 = this.mW / 50;
        if (!fd) {
            if (this.mY < i) {
                this.mY = 0;
            }
            if (this.mX < i2 / 10) {
                this.mX = 0;
            }
            int i3 = M.dm.widthPixels;
            int i4 = this.mW;
            int i5 = i3 - i4;
            if (i5 > 0 && i5 < i2) {
                this.mW = i4 + i5;
                int i6 = M.dm.widthPixels - this.mW;
            }
            if (!fd) {
                fd();
            }
        }
        int i7 = M.dm.heightPixels;
        int i8 = this.mY;
        int i9 = i7 - (this.mH + i8);
        this.mM = 0;
        if ((i9 <= i || !fd) && this.mPW2 == null) {
            this.mY = i8 + i9;
            this.mM = 1;
        }
        us();
    }

    public void ss() {
        try {
            SharedPreferences.Editor editorSpe = S.s.spe();
            editorSpe.putInt(mWps + m, this.mW);
            editorSpe.putInt(mHps + m, this.mH);
            editorSpe.putInt(mXps + m, this.mX);
            editorSpe.putInt(mYps + m, this.mY);
            editorSpe.putBoolean(SAL, M.k.sal1);
            editorSpe.putBoolean(LS, M.k.ls);
            editorSpe.putBoolean(AU, M.k.auc);
            editorSpe.putBoolean(WP + m, this.wp);
            editorSpe.putBoolean("K.ss1", M.k.sh);
            editorSpe.putBoolean(FB, fb);
            editorSpe.putBoolean(FD, fd);
            editorSpe.putBoolean(DS, ds);
            editorSpe.putInt(BH + m, this.bh);
            editorSpe.putInt(BM + m, this.bm);
            editorSpe.putInt(BRH + m, this.brh);
            editorSpe.putInt(TM + m, this.tm);
            editorSpe.putInt(TH + m, M.k.th1);
            editorSpe.putInt(PD + m, M.k.pd);
            editorSpe.putInt(GW + m, M.k.gw);
            editorSpe.putInt(GH + m, M.k.gh);
            editorSpe.putFloat(RX + m, M.k.rx);
            editorSpe.putInt(FS + m, M.k.fs);
            editorSpe.putInt(FS2 + m, M.k.fs2);
            for (int i = 0; i < this.co.length; i++) {
                editorSpe.putInt(CO + i, this.co[i]);
            }
            for (int i2 = 0; i2 < M.k.ra.length; i2++) {
                editorSpe.putInt(RA + i2, M.k.ra[i2]);
            }
            editorSpe.commit();
        } catch (Throwable th) {
            S.bdb(th);
        }
    }

    public void sve() {
        this.bakH = this.mH;
        this.bakW = this.mW;
        this.bak = IESet.stg(true, M.i);
    }

    public void t() {
        if (this.mPW.isShowing()) {
            d();
            return;
        }
        this.ready = true;
        this.v = true;
        this.mM = 0;
        s();
        snap();
    }

    void td(final int i, final int i2) {
        this.td[4] = M.i.gs(R.string.tr);
        md(M.i.gs(R.string.tt), this.td, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i3) {
                M.k.tr(i3, i, i2);
            }
        });
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0042  */
    /* JADX WARN: Code duplicated, block: B:27:0x004a A[RETURN] */
    public boolean te(MotionEvent motionEvent, boolean z, int i) {
        C c;
        float y = motionEvent.getY();
        float x = motionEvent.getX();
        int iOsY = osY();
        int i2 = this.mW / 10;
        if (i2 < iOsY) {
            i2 = iOsY;
        }
        if (ds && z && ((c = M.c) == null || !c.sdi || c.emj || !c.bu() || this.ps.d > 0)) {
            if (this.ps.d <= 0) {
                float f = i2;
                if (y < f && x < f) {
                    if (this.ps.te(motionEvent, i)) {
                        return true;
                    }
                }
            } else if (this.ps.te(motionEvent, i)) {
                return true;
            }
        }
        if (CalcEngine.isActive() && CalcEngine.handleRow0Touch(motionEvent)) {
            return true;
        }
        C c2 = M.c;
        if (c2 != null && c2.cm != null && GOKSettingsUI.handleNonPopupClipboardTouch(this, c2, motionEvent)) {
            return true;
        }
        if ((M.c.bu() && y < this.mH - M.k.brh()) || (y < iOsY && !M.k.bu())) {
            M.c.te(motionEvent);
            return true;
        }
        M.c.te.y1 = -1;
        M.k.ks.rs();
        motionEvent.offsetLocation(-osX(), -iOsY);
        M.k.te(motionEvent);
        return true;
    }

    void thm() {
        thm(M.i);
    }

    void thm1() {
        try {
            md(M.i.gs(R.string.thm), M.i.getResources().getStringArray(R.array.thm), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.9
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    if (i == 0) {
                        M.sa(M.wp("http://hanwriting.blogspot.com/search/label/theme"));
                        return;
                    }
                    if (i == 1) {
                        Intent intentL = K.l(M.i, SP.class);
                        intentL.putExtra("stl", 0);
                        M.sa(M.i, intentL, null);
                    } else {
                        if (i == 2) {
                            M.v.co();
                            return;
                        }
                        if (i == 3) {
                            M.sa(M.i, K.l(M.i, SP.class), null);
                            return;
                        }
                        if (i != 5) {
                            if (i != 6) {
                                return;
                            }
                            M.k.wp();
                        } else {
                            Intent intentL2 = K.l(M.i, IESet.class);
                            intentL2.putExtra("thm", true);
                            M.sa(M.i, intentL2, null);
                        }
                    }
                }
            });
        } catch (Throwable unused) {
        }
    }

    public void ts() {
        if (this.mM != 0) {
            return;
        }
        boolean z = this.mPW2 == null;
        if (z) {
            this.v1.r = true;
            this.mPW2 = new PopupWindow(M.i);
            iPW(this.mPW2, new V1());
        } else {
            ds();
            if (this.mM == 1 && this.mX == 0) {
                this.mW = M.dm.widthPixels;
                us();
            }
        }
        S.s.s(SM + m, z);
        update();
    }

    public void update() {
        int i;
        int iMin;
        ImeNavColor.sync(this);
        if (this.v) {
            if (this.mPW == null) {
                PopupWindow popupWindow = new PopupWindow(M.i);
                this.mPW = popupWindow;
                iPW(popupWindow, this.v1);
            }
            try {
                if (!this.mPW.isShowing()) {
                    this.mPW.showAtLocation(this.mPv, 0, 0, 0);
                }
                int iNbh = this.mY - M.nbh();
                PopupWindow popupWindow2 = this.mPW2;
                if (popupWindow2 != null) {
                    popupWindow2.showAtLocation(this.mPv, 0, 0, 0);
                    if (this.mW * 4 > M.dm.widthPixels * 3) {
                        this.mW = (M.dm.widthPixels * 3) / 4;
                        us();
                    }
                    int i2 = (this.mW * 17) / 30;
                    this.mPW.update(M.dm.widthPixels - i2, iNbh, i2, this.mH);
                    this.mPW2.update(0, iNbh, i2, this.mH);
                    return;
                }
                if (this.mM == 0 || this.ps.d > 0 || pm()) {
                    i = this.mW;
                    iMin = Math.min(this.mH, M.dm.heightPixels - iNbh);
                } else {
                    i = 1;
                    iMin = 1;
                }
                this.mPW.update(this.mX, iNbh, i, iMin);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    public void us() {
        int iOsX = osX() * 2;
        this.r2.setEmpty();
        if (S.s.bm != null) {
            int width = S.s.bm.getWidth();
            int height = S.s.bm.getHeight();
            this.r2.right = this.mW;
            int i = (height * this.mW) / width;
            this.r2.bottom = i;
            int i2 = this.mH - i;
            int i3 = i2 / 2;
            if (i3 > 0) {
                this.r2.left -= i2;
                this.r2.right += i2;
                this.r2.bottom += i2;
            } else {
                this.r2.offset(0, i3);
            }
        }
        M.k.po = this.mH / 3;
        M.k.us(this.mW - iOsX, this.mH - osY(), (((this.bm + (Build.VERSION.SDK_INT >= 35 ? 30 : 0)) * 80) * M.dm.densityDpi) / 24000);
    }

    public void vd() {
        final View viewInflate = View.inflate(M.i, R.layout.vi, null);
        scb(viewInflate, R.id.i1, tlx);
        scb(viewInflate, R.id.i2, vni);
        cd(viewInflate, null, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.21
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
                int i2 = M.l.zt;
                V.tlx = V.scb(viewInflate, R.id.i1, "I.TLX");
                V.vni = V.scb(viewInflate, R.id.i2, "I.VNI");
                M.i.osi1();
                M.i.p();
            }
        });
    }

    public void zhpyd() {
        int i;
        I i2 = M.i;
        if (M.l.zt == 89) {
            i = R.layout.jyp;
        } else {
            i = M.l.zt == 90 ? R.layout.zhmh : R.layout.pymh;
        }
        final View viewInflate = View.inflate(i2, i, null);
        scb(viewInflate, R.id.i1, Zh.mh);
        scb(viewInflate, R.id.i2, Zh.mhNL);
        scb(viewInflate, R.id.i3, Zh.mhHuF);
        scb(viewInflate, R.id.i4, Zh.mhNgN);
        cd(viewInflate, K.mh, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.V.20
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i3) {
                dialogInterface.dismiss();
                String str = M.l.zt == 89 ? "Y" : M.N;
                Zh.mh = V.scb(viewInflate, R.id.i1, "Zh.mh".concat(str));
                Zh.mhNL = V.scb(viewInflate, R.id.i2, "Zh.mh2".concat(str));
                Zh.mhHuF = V.scb(viewInflate, R.id.i3, "Zh.mh3".concat(str));
                Zh.mhNgN = V.scb(viewInflate, R.id.i4, "Zh.mh4".concat(str));
                M.h.zhFlag();
                M.i.p();
            }
        });
    }
}
