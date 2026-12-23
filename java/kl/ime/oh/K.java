package kl.ime.oh;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.Message;
import android.os.SystemClock;
import android.text.ClipboardManager;
import android.view.MotionEvent;
import android.view.View;
import java.io.UnsupportedEncodingException;
import java.lang.reflect.Array;
import java.net.URLEncoder;
import kl.ime.go.CalcEngine;
import kl.ime.go.GOKSettingsUI;
import kl.ime.go.ModernKit;
import kl.ime.voice.VoiceRecognitionTrigger;

/* JADX INFO: loaded from: classes.dex */
public class K {
    private static final byte ALT = 3;
    private static final byte ALTS = 4;
    static final byte CR = 7;
    static final byte DEL = 2;
    private static final byte EDIT = 8;
    private static final byte EDITS = 8;
    private static final byte EMJ = 11;
    static final byte FN = 9;
    private static final byte FNS = 10;
    private static final byte LL = 12;
    private static final byte LOCK = 5;
    private static final byte N = 0;
    private static final byte NUM = 6;
    private static final byte NUMS = 7;
    static final byte SHF = 1;
    static final byte SYM = 2;
    static final byte SYMS = 5;
    static final byte TOOL = 13;
    private static final byte TOOL3 = 3;
    private static final int d = 100;
    private static final int down = 1;
    private static final int drag = 4;
    private static final long dtd = 300;
    public static final String mh = "模糊音";
    private static final int moved = 2;
    private static final int nr = 5;
    static final String trt = "For example:\n\nI'll be there.\nI love you.\nI love OKeyboard\nMaybe you're right.\nI trust you.\nGo for it.\nHow are you?\nI want to.\nPlease forgive me.\nNow or never.\nWould you please\nI miss you.\nLets get drunk.\nLet it go.\nTry something new.\nKeep it legal.\nI am sorry.\nThanks so much.\nKeep it fun.\nDon't drive drunk.\nLets be friends.\nWhere are you?\nWake your dreams.\nLife won't wait.\nBelieve in yourself.\nLet it be.\nThis will pass.\nSpeak the truth.\nToday's a gift.\nI am kidding.\nLove endures delay.\nForgive my sins.\nWhere's my head?\nOnly hope remains.\nNo strings attached.\nChange is good.\nLearn from yesterday.\nNever look back.\nLife is life.\nAgainst all odds.\nSeize the day.\nThank you so.\nMake it happen.\nAlways be yourself.\n";
    boolean abc2;
    public String as;
    private float bg;
    private int[] brm;
    private float[] brw;
    private char ch;
    private char[] ck;
    private char ckc;
    boolean csr;
    public int del;
    boolean eMC;
    private int edi;
    private int edj;
    public boolean el;
    private String g1;
    private char gc;
    public int gh;
    public int gk;
    public int gkd;
    public int gw;
    private float h;
    public boolean hbs;
    String hlat;
    String hlnw;
    String hlwp;
    private int i1;
    private int i2;
    private int j1;
    private int j2;
    float kh;
    int kthw;
    char m1d;
    private int mc;
    private int meta;
    public int pd;
    public int po;
    boolean sa;
    public boolean sbl;
    private char sc;
    boolean sc1;
    boolean sc2;
    boolean sc3;
    SCM scm;
    int scm1;
    private Typeface sf;
    boolean sfs;
    private boolean si;
    boolean skb1;
    private boolean sl;
    private boolean sm1;
    private String ss;
    private byte st1;
    private int th9;
    int thc;
    private int ths;
    boolean tlo;
    private VoiceRecognitionTrigger vrt;
    public float w;
    private char[] xk;
    private static final float[] t9w = {0.14f, 0.24f, 0.24f, 0.24f, 0.14f};
    private static final float[] brw1 = {0.14f, 0.14f, 0.44f, 0.14f, 0.14f};
    private static final float[] brw2 = {0.11f, 0.09f, 0.6f, 0.09f, 0.11f};
    private static final float[] brw5 = {0.075f, 0.075f, 0.7f, 0.075f, 0.075f};
    private static final float[] brw3 = {0.125f, 0.125f, 0.1f, 0.3f, 0.1f, 0.125f, 0.125f};
    private static final float[] brw4 = {0.085f, 0.085f, 0.08f, 0.5f, 0.08f, 0.085f, 0.085f};
    private static final float[] brhw = {0.15f, 0.12f, 0.31f, 0.12f, 0.15f, 0.15f};
    private static final int[] brm1 = {3, 44, 32, 46, 7};
    private static final int[] brm2 = {3, 44, 32, 46, 2, 7};
    private static final int[] brm3 = {3, 1, 44, 32, 46, 2, 7};
    private static final String[][] fn = {new String[]{"F1", "F2", "F3", "PgUp"}, new String[]{"F4", "F5", "F6", "PgDn"}, new String[]{"F7", "F8", "F9", "SysRq"}, new String[]{"F10", "F11", "F12", "ScrLck"}, new String[]{"Lock", "Insert", "Break", "NumLck"}};
    private static final int[] fnx = {0, 124, 121, 112};
    private static final int[] fnx1 = {92, 93, 120, 116, 143};
    boolean au = false;
    private char d4a = 0;
    private byte na = N;
    public boolean asw = false;
    public KS ks = new KS();
    MT mt = new MT();
    public ST ts = new ST();
    final char[] sk = {8697, 8682, 9003, 57621, ',', ' ', '.', 8629, ' '};
    private int th = 20;
    public byte st = N;
    boolean skb = false;
    boolean sm = true;
    boolean lp = true;
    boolean lpl = true;
    public boolean sh = false;
    boolean sw = false;
    RectF r = new RectF();
    public RectF r1 = new RectF();
    RectF rs = new RectF();
    public int[] ra = {0, 0, 0, 0};
    public float rx = 25.0f;
    public Paint p = new Paint(1);
    public int th1 = 40;
    public int fs = 85;
    public int fs2 = 84;
    int l = 1;
    boolean stk = false;
    boolean lck = false;
    boolean caps = false;
    public boolean sel = false;
    private boolean c1 = false;
    private boolean a1 = false;
    private long lu = 0;
    private char[] tc = {' ', 0};
    String[] gt = {null, null, null};
    String hl = null;
    public D1 d1 = new D1();
    private char[] oldT9 = new char[6];
    TE1 te = new TE1();
    public int mtt = 50;
    public int gs1 = 50;
    public int gs2 = 50;
    public boolean sal1 = false;
    public boolean auc = false;
    public boolean ls = false;
    public String[][] gs = (String[][]) Array.newInstance((Class<?>) String.class, 3, 4);

    /* JADX INFO: Access modifiers changed from: package-private */
    public class D1 extends D {
        boolean cx;
        private int gh1;
        private int gw1;
        boolean hlk;
        boolean hs;
        private String hs1;
        int i;
        int j;
        float kh;
        float kw;
        char[] lr;
        int nr;
        private boolean on;
        int oy;
        int q;
        private boolean sh1;
        int ski;
        Typeface tf;
        String s = null;
        char[] gt9 = null;
        char[] slr = {63531, '<', 63522, 63522, '>', 63525, 63519};
        private int[] cm = {0, 0, 2, 2, 0, 2, 2};

        D1() {
        }

        /* JADX WARN: Code duplicated, block: B:15:0x0096  */
        private void cb() {
            K.this.r.top = 0.0f;
            this.kh = K.this.kh();
            this.gh1 = (M.v.mH * K.this.gh) / 2000;
            this.gw1 = (M.v.mW * K.this.gw) / 2000;
            this.nr = K.this.nr();
            this.i = 0;
            this.lr = null;
            if (M.c.moved) {
                this.i = this.nr - 1;
                K k = K.this;
                RectF rectF = k.r;
                float f = this.kh;
                int i = k.th1;
                L l = M.l;
                if (l != null && l.hw) {
                    i = 41;
                }
                rectF.top = GOKSettingsUI.getExpandedBottomRowTop(f, i, this.nr);
                K k2 = K.this;
                k2.r.bottom = k2.h;
                this.lr = this.slr;
                r(40);
            } else if (CalcEngine.isActive()) {
                K k3 = K.this;
                if (k3.st == 6) {
                    float f2 = (this.kh * (k3.th1 + 10)) / 50.0f;
                    RectF rectF2 = k3.r;
                    rectF2.bottom = f2;
                    rectF2.top = f2;
                    CalcEngine.setRow0Bottom(f2);
                } else {
                    r(K.this.th1);
                }
            } else {
                r(K.this.th1);
            }
            this.i++;
            while (this.i < this.nr) {
                r(40);
                this.i++;
            }
        }

        private void d4d(char[] cArr, int i, int i2, float f, float f2, float f3) {
            int i3 = i + 1;
            if (i3 < cArr.length) {
                dt(this.c, null, cArr[i3], this.tf, 0.0f, f3, f, f2);
            }
        }

        /* JADX WARN: Code duplicated, block: B:214:0x0356  */
        /* JADX WARN: Switch 'out' block B:193:0x0315 for B:29:0x0049 already processed. Defaulting to fallback option. */
        /* JADX WARN: Switch 'out' block B:193:0x0315 for B:31:0x004e already processed. Defaulting to fallback option. */
        /* JADX WARN: Switch 'out' block B:193:0x0315 for B:32:0x0051 already processed. Defaulting to fallback option. */
        /* JADX WARN: Switch 'out' block B:193:0x0315 for B:33:0x0054 already processed. Defaulting to fallback option. */
        /* JADX WARN: Switch 'out' block B:193:0x0315 for B:34:0x0057 already processed. Defaulting to fallback option. */
        /* JADX WARN: Switch 'out' block B:193:0x0315 for B:35:0x005a already processed. Defaulting to fallback option. */
        private void dt(Canvas canvas, String str, char c, Typeface typeface, float f, float f2, float f3, float f4) {
            Typeface typefaceTf;
            float f5;
            char cZw = c;
            String strLkp = S.s.mdr.lkp(M.i.pc, c);
            if (strLkp == null) {
                strLkp = str;
            }
            if (strLkp != null) {
                typefaceTf = typeface;
            } else {
                int i = cZw >> '\b';
                if (i == 227) {
                    strLkp = M.l.gtr(c);
                } else if (i == 233) {
                    char[] cArrGemj = M.l.gemj(c);
                    if (UR.n(cArrGemj[1])) {
                        strLkp = E.e1[K.num(cArrGemj)][0];
                    }
                    if (!C.de(canvas, K.this.r, strLkp, (int) K.this.r.height())) {
                        strLkp = M.N;
                    }
                } else if (i == 244) {
                    strLkp = gmc(c);
                } else if (i == 248) {
                    strLkp = M.l.f8s(c);
                    typefaceTf = M.v.sf;
                } else {
                    if (i != 249) {
                        switch (i) {
                            case 239:
                                try {
                                    strLkp = M.l.gsc(c);
                                    C.de(canvas, K.this.r, M.i.getPackageManager().getApplicationIcon(strLkp), (int) K.this.r.height());
                                } catch (PackageManager.NameNotFoundException unused) {
                                }
                                break;
                            case 240:
                                char[] cArrGlo = M.l.glo(c);
                                if (UR.n(cArrGlo[1])) {
                                    strLkp = M.l.nm(K.num(cArrGlo));
                                }
                                break;
                            case 241:
                                char[] cArrGlg = M.l.glg(c);
                                strLkp = !UR.n(cArrGlg[1]) ? X.dn(K.lc(cArrGlg)) : M.lc.nm(K.num(cArrGlg));
                                break;
                            default:
                                if (cZw != '(') {
                                    if (cZw != ')') {
                                        if (cZw != 8249) {
                                            if (cZw != 8250) {
                                                if (cZw != 8287) {
                                                    if (cZw != 8288) {
                                                        switch (cZw) {
                                                            case '\t':
                                                                strLkp = "tab";
                                                                break;
                                                            case '<':
                                                                if (M.l.rtl) {
                                                                    cZw = '>';
                                                                }
                                                                break;
                                                            case '>':
                                                                if (M.l.rtl) {
                                                                    cZw = '<';
                                                                }
                                                                break;
                                                            case '[':
                                                                if (M.l.rtl) {
                                                                    cZw = ']';
                                                                }
                                                                break;
                                                            case ']':
                                                                if (M.l.rtl) {
                                                                    cZw = '[';
                                                                }
                                                                break;
                                                            case '{':
                                                                if (M.l.rtl) {
                                                                    cZw = '}';
                                                                }
                                                                break;
                                                            case '}':
                                                                if (M.l.rtl) {
                                                                    cZw = '{';
                                                                }
                                                                break;
                                                            case 160:
                                                                strLkp = "nbsp";
                                                                break;
                                                            case 171:
                                                                if (M.l.rtl) {
                                                                    cZw = 187;
                                                                }
                                                                break;
                                                            case 187:
                                                                if (M.l.rtl) {
                                                                    cZw = 171;
                                                                }
                                                                break;
                                                            case 12288:
                                                                strLkp = "cjksp";
                                                                break;
                                                            case 23567:
                                                                L l = M.l;
                                                                if (L.s == L.sJa) {
                                                                    strLkp = "小ﾞﾟ";
                                                                }
                                                                break;
                                                            case 65279:
                                                                strLkp = "zwnb";
                                                                break;
                                                            default:
                                                                switch (cZw) {
                                                                    case 768:
                                                                        strLkp = "◌̀";
                                                                        break;
                                                                    case 769:
                                                                        strLkp = !M.lc.l(X.ko) ? "◌́" : "쌍자음";
                                                                        break;
                                                                    case 770:
                                                                        strLkp = !M.lc.l(X.ko) ? "◌̂" : "획추가";
                                                                        break;
                                                                    case 771:
                                                                        strLkp = "◌̃";
                                                                        break;
                                                                    case 772:
                                                                        strLkp = "◌̄";
                                                                        break;
                                                                    case 773:
                                                                        strLkp = "◌̅";
                                                                        break;
                                                                    case 774:
                                                                        strLkp = "◌̆";
                                                                        break;
                                                                    case 775:
                                                                        strLkp = "◌̇";
                                                                        break;
                                                                    case 776:
                                                                        strLkp = "◌̈";
                                                                        break;
                                                                    case 777:
                                                                        strLkp = "◌̉";
                                                                        break;
                                                                    case 778:
                                                                        strLkp = "◌̊";
                                                                        break;
                                                                    case 779:
                                                                        strLkp = "◌̋";
                                                                        break;
                                                                    case 780:
                                                                        strLkp = "◌̌";
                                                                        break;
                                                                    case 781:
                                                                        strLkp = "◌̍";
                                                                        break;
                                                                    case 782:
                                                                        strLkp = "◌̎";
                                                                        break;
                                                                    case 783:
                                                                        strLkp = "◌̏";
                                                                        break;
                                                                    case 784:
                                                                        strLkp = "◌̐";
                                                                        break;
                                                                    case 785:
                                                                        strLkp = "◌̑";
                                                                        break;
                                                                    case 786:
                                                                        strLkp = "◌̒";
                                                                        break;
                                                                    case 787:
                                                                        strLkp = "◌̓";
                                                                        break;
                                                                    case 788:
                                                                        strLkp = "◌̔";
                                                                        break;
                                                                    case 789:
                                                                        strLkp = "◌̕";
                                                                        break;
                                                                    case 790:
                                                                        strLkp = "◌̖";
                                                                        break;
                                                                    case 791:
                                                                        strLkp = "◌̗";
                                                                        break;
                                                                    case 792:
                                                                        strLkp = "◌̘";
                                                                        break;
                                                                    case 793:
                                                                        strLkp = "◌̙";
                                                                        break;
                                                                    default:
                                                                        switch (cZw) {
                                                                            case 6155:
                                                                                strLkp = "fs1";
                                                                                break;
                                                                            case 6156:
                                                                                strLkp = "fs2";
                                                                                break;
                                                                            case 6157:
                                                                                strLkp = "fs3";
                                                                                break;
                                                                            case 6158:
                                                                                strLkp = "mvsp";
                                                                                break;
                                                                            default:
                                                                                switch (cZw) {
                                                                                    case 8194:
                                                                                        strLkp = "ensp";
                                                                                        break;
                                                                                    case 8195:
                                                                                        strLkp = "emsp";
                                                                                        break;
                                                                                    case 8196:
                                                                                        strLkp = "emsp13";
                                                                                        break;
                                                                                    case 8197:
                                                                                        strLkp = "enmsp14";
                                                                                        break;
                                                                                    default:
                                                                                        switch (cZw) {
                                                                                            case 8199:
                                                                                                strLkp = "numsp";
                                                                                                break;
                                                                                            case 8200:
                                                                                                strLkp = "puncsp";
                                                                                                break;
                                                                                            case 8201:
                                                                                                strLkp = "thinsp";
                                                                                                break;
                                                                                            case 8202:
                                                                                                strLkp = !M.lc.l(X.azb) ? "hairsp" : "یاریمارا";
                                                                                                break;
                                                                                            case 8203:
                                                                                                strLkp = "zwsp";
                                                                                                break;
                                                                                            case 8204:
                                                                                                strLkp = "zwnj";
                                                                                                break;
                                                                                            case 8205:
                                                                                                strLkp = "zwj";
                                                                                                break;
                                                                                            case 8206:
                                                                                                strLkp = "LTR";
                                                                                                break;
                                                                                            case 8207:
                                                                                                strLkp = "RTL";
                                                                                                break;
                                                                                            default:
                                                                                                switch (cZw) {
                                                                                                    case 8234:
                                                                                                        strLkp = "LTRE";
                                                                                                        break;
                                                                                                    case 8235:
                                                                                                        strLkp = "RTLE";
                                                                                                        break;
                                                                                                    case 8236:
                                                                                                        strLkp = "PDF";
                                                                                                        break;
                                                                                                    case 8237:
                                                                                                        strLkp = "LTRO";
                                                                                                        break;
                                                                                                    case 8238:
                                                                                                        strLkp = "RTLO";
                                                                                                        break;
                                                                                                    case 8239:
                                                                                                        strLkp = "nnbsp";
                                                                                                        break;
                                                                                                    default:
                                                                                                        if (M.l.ls1) {
                                                                                                            strLkp = AP.lsIme(Character.toString(c));
                                                                                                        } else if (M.l.am1) {
                                                                                                            strLkp = AP.amIme(Character.toString(c));
                                                                                                        } else if (M.l.zt == 89) {
                                                                                                            strLkp = Zh.Y(c);
                                                                                                        }
                                                                                                        boolean z = M.i.sc && M.i.p;
                                                                                                        char cLc = z ? M.w.lc() : M.i.pc;
                                                                                                        if (M.w.size() > 1) {
                                                                                                            char cPdk = AP.pdk(z ? M.w.lc(2) : M.i.ppc, cLc);
                                                                                                            if (cPdk != 0) {
                                                                                                                cLc = cPdk;
                                                                                                            }
                                                                                                        }
                                                                                                        char cPdk2 = AP.pdk(cLc, c);
                                                                                                        if (cPdk2 != 0) {
                                                                                                            cZw = cPdk2;
                                                                                                        }
                                                                                                        break;
                                                                                                }
                                                                                                break;
                                                                                        }
                                                                                        break;
                                                                                }
                                                                                break;
                                                                        }
                                                                        break;
                                                                }
                                                                break;
                                                        }
                                                    } else {
                                                        strLkp = "wj";
                                                        break;
                                                    }
                                                } else {
                                                    strLkp = "mmsp";
                                                    break;
                                                }
                                            } else {
                                                if (M.l.rtl) {
                                                    typefaceTf = typeface;
                                                    cZw = 8249;
                                                }
                                                break;
                                            }
                                        } else {
                                            if (M.l.rtl) {
                                                typefaceTf = typeface;
                                                cZw = 8250;
                                            }
                                            break;
                                        }
                                    } else {
                                        if (M.l.rtl) {
                                            typefaceTf = typeface;
                                            cZw = '(';
                                        }
                                        break;
                                    }
                                } else {
                                    if (M.l.rtl) {
                                        typefaceTf = typeface;
                                        cZw = ')';
                                    }
                                    break;
                                }
                                break;
                        }
                        return;
                    }
                    strLkp = (cZw == 63747 && M.lc.l(X.si)) ? "ර්" : M.l.f9(c);
                }
                typefaceTf = typeface;
            }
            if (strLkp == null) {
                f5 = f2;
            } else {
                int length = strLkp.length();
                if (length > 2) {
                    char cCharAt = strLkp.charAt(0);
                    if (UR.bu(cCharAt)) {
                        length >>= 1;
                    } else if (cCharAt > 4352) {
                        length <<= 1;
                    }
                    if (K.this.st >= 12) {
                        f5 = (f2 * 3.0f) / 5.0f;
                    } else if (length > 5) {
                        f5 = f2 / 2.0f;
                    }
                } else if (length <= 1 || typefaceTf != M.v.sf) {
                    f5 = f2;
                }
                f5 = (f2 * 2.0f) / 3.0f;
            }
            K.this.sts(f5);
            if (strLkp == null) {
                if (M.i.zw && M.lc.l(X.my)) {
                    cZw = AP.zw(cZw);
                }
                K.this.tc[0] = cZw;
                Paint paint = V.p;
                if (typefaceTf != M.v.sf) {
                    typefaceTf = M.i.tf(K.this.tc[0]);
                }
                paint.setTypeface(typefaceTf);
                canvas.drawText(K.this.tc, 0, 1, K.this.r1.centerX() + f3, K.this.r1.bottom + f4, V.p);
                V.p.setTypeface(null);
                return;
            }
            int length2 = strLkp.length();
            if (length2 > 0) {
                Paint paint2 = V.p;
                if (typefaceTf != M.v.sf) {
                    typefaceTf = M.i.tf(strLkp.charAt(length2 - 1));
                }
                paint2.setTypeface(typefaceTf);
                if (strLkp.charAt(0) != 8203) {
                    canvas.drawText(strLkp, K.this.r1.centerX() + f3, K.this.r1.bottom + f4, V.p);
                    return;
                }
                float f6 = -f;
                K.this.r1.inset(f6, f6 / 2.0f);
                M.v.dt(canvas, strLkp, K.this.r1, V.p, 0.93f, f3, f4);
            }
        }

        private char g(int i) {
            char[] cArr = this.lr;
            if (cArr == null) {
                return M.l.g(K.this.st, this.i, i);
            }
            if (i < cArr.length) {
                return cArr[i];
            }
            return (char) 0;
        }

        private String gmc(char c) {
            String strGmc2 = M.l.gmc2(c);
            if (M.l.gmc(c).charAt(0) == 63531) {
                this.hlk = true;
            }
            return strGmc2;
        }

        /* JADX WARN: Code duplicated, block: B:21:0x004d  */
        private void h(float f, float f2) {
            char c;
            char wb;
            hc();
            String str = this.hs1;
            if (this.ski == -1) {
                char cG = 0;
                if (str == null) {
                    if (M.l.zt == 67) {
                        wb = Zh.toCJ(M.l.g(0, this.i, this.j));
                    } else {
                        wb = M.l.zt == 87 ? Zh.toWB(M.l.g(0, this.i, this.j)) : (char) 0;
                    }
                    if (wb == 0) {
                        cG = wb;
                    } else {
                        int i = Zh.cjo;
                        if (i != 1) {
                            if (i != 2) {
                                cG = wb;
                            } else {
                                K.this.ch = wb;
                            }
                        }
                    }
                    if (cG == 0 && K.this.sw) {
                        if (K.this.st != 1) {
                            h1(f2, M.l.g(1, this.i, this.j));
                            return;
                        }
                        return;
                    } else {
                        if (cG == 0 && K.this.sh) {
                            cG = M.l.g(K.this.sym(), this.i, this.j);
                        }
                        c = cG;
                    }
                } else {
                    c = 0;
                }
                if (c == 0 && str == null) {
                    return;
                }
                if (K.this.sal1 && this.hs1 == null) {
                    h1(f2, c);
                    return;
                }
                float fHeight = ((K.this.r1.height() / 3.0f) * K.this.fs2) / 100.0f;
                if (this.hs1 == null) {
                    dt(this.c, str, c, this.tf, f2, fHeight, (K.this.r1.width() * 0.5f) - (0.65f * fHeight), fHeight * (-0.25f));
                    return;
                }
                RectF rectF = K.this.r1;
                float f3 = rectF.bottom;
                rectF.bottom = rectF.top + (1.3f * fHeight);
                dt(this.c, str, c, this.tf, f2, fHeight, 0.0f, 0.0f);
                K.this.r1.bottom = f3;
            }
        }

        private void h1(float f, char c) {
            float f2 = K.this.r1.bottom;
            float fHeight = ((K.this.r1.height() / 3.0f) * K.this.fs2) / 100.0f;
            K.this.r1.bottom = K.this.r1.top + (1.15f * fHeight);
            dt(this.c, null, c, this.tf, f, fHeight, (K.this.r1.width() * 0.5f) - (0.65f * fHeight), 0.0f);
            K.this.r1.bottom = f2;
        }

        /* JADX WARN: Code duplicated, block: B:25:0x0108  */
        /* JADX WARN: Code duplicated, block: B:31:0x0114  */
        /* JADX WARN: Code duplicated, block: B:37:0x0121  */
        /* JADX WARN: Code duplicated, block: B:43:0x0131  */
        /* JADX WARN: Code duplicated, block: B:45:0x0140  */
        /* JADX WARN: Code duplicated, block: B:46:0x0153  */
        /* JADX WARN: Code duplicated, block: B:48:0x015b  */
        /* JADX WARN: Code duplicated, block: B:49:0x0175  */
        /* JADX WARN: Code duplicated, block: B:51:0x017b  */
        /* JADX WARN: Code duplicated, block: B:58:0x019a  */
        /* JADX WARN: Code duplicated, block: B:64:0x01a5  */
        /* JADX WARN: Code duplicated, block: B:70:0x01b0  */
        /* JADX WARN: Code duplicated, block: B:76:0x01bb  */
        /* JADX WARN: Code duplicated, block: B:78:0x01c7  */
        /* JADX WARN: Code duplicated, block: B:79:0x01df  */
        /* JADX WARN: Code duplicated, block: B:81:0x01e2  */
        /* JADX WARN: Code duplicated, block: B:83:0x01fd  */
        /* JADX WARN: Code duplicated, block: B:87:0x022f  */
        /* JADX WARN: Code duplicated, block: B:89:? A[RETURN, SYNTHETIC] */
        private void h4d(float f, float f2, char[] cArr) {
            int i;
            boolean z;
            boolean z2;
            boolean z3;
            boolean z4;
            float f3;
            char c;
            char c2;
            char c3;
            int i2;
            boolean z5;
            boolean z6;
            boolean z7;
            char c4;
            float fHeight;
            hc();
            K.this.r1.inset(f, 0.0f);
            float fHeight2 = ((K.this.r1.height() / 3.0f) * K.this.fs2) / 100.0f;
            K.this.sts(fHeight2);
            V.p.setTextAlign(Paint.Align.CENTER);
            int length = cArr == null ? 0 : cArr.length;
            float fWidth = (K.this.r1.width() * 3.0f) / 7.0f;
            float f4 = f2 / 2.0f;
            float f5 = (-f4) / 2.0f;
            char c5 = cArr[0];
            if (c5 == 229) {
                if (length > 1) {
                    V.p.setTextAlign(Paint.Align.CENTER);
                    float fHeight3 = (K.this.r1.height() - fHeight2) / 6.0f;
                    Canvas canvas = this.c;
                    char[] cArr2 = this.gt9;
                    canvas.drawText(cArr2, 1, cArr2.length - 2, K.this.r1.centerX(), K.this.r1.bottom - fHeight3, V.p);
                    K.this.r1.offset(0.0f, f5 - (fHeight2 / 2.0f));
                    return;
                }
            } else {
                if (c5 != 242) {
                    if (c5 == 243) {
                        i = 3;
                        z = false;
                    }
                    if (length > 5 || cArr[5] == ' ') {
                        z2 = false;
                    } else {
                        z2 = true;
                    }
                    if (length > 9 || cArr[9] == ' ') {
                        z3 = false;
                    } else {
                        z3 = true;
                    }
                    if (length > 8 || cArr[8] == ' ') {
                        z4 = false;
                    } else {
                        z4 = true;
                    }
                    if (!z2 || z3 || z4) {
                        K.this.r1.bottom -= f4;
                        f3 = 0.0f - (fHeight2 / 6.0f);
                        if (z2) {
                            c2 = '\b';
                            c3 = '\t';
                            c = ' ';
                            d4d(cArr, 4, 5, 0.0f, f3, fHeight2);
                        } else {
                            c = ' ';
                            c2 = '\b';
                            c3 = '\t';
                        }
                        if (z3) {
                            dt(this.c, null, cArr[c3], this.tf, 0.0f, fHeight2, -fWidth, f3);
                        }
                        if (z4) {
                            dt(this.c, null, cArr[c2], this.tf, 0.0f, fHeight2, fWidth, f3);
                        }
                        f5 -= fHeight2 / 2.0f;
                    } else {
                        f4 = f4;
                        c = ' ';
                    }
                    i2 = i + 1;
                    if (length > i2 || cArr[i2] == c) {
                        z5 = false;
                    } else {
                        z5 = true;
                    }
                    if (length > 6 || cArr[6] == c) {
                        z6 = false;
                    } else {
                        z6 = true;
                    }
                    if (length > 7 || cArr[7] == c) {
                        z7 = false;
                    } else {
                        z7 = true;
                    }
                    if (z5 || z7 || z6) {
                        K.this.r1.top += f4;
                        if (z5) {
                            c4 = 7;
                            d4d(cArr, i, 3, 0.0f, fHeight2 - K.this.r1.height(), fHeight2);
                        } else {
                            c4 = 7;
                        }
                        if (z6) {
                            dt(this.c, null, cArr[6], this.tf, 0.0f, fHeight2, -fWidth, fHeight2 - K.this.r1.height());
                        }
                        if (z7) {
                            dt(this.c, null, cArr[c4], this.tf, 0.0f, fHeight2, fWidth, fHeight2 - K.this.r1.height());
                        }
                        f5 += fHeight2 / 2.0f;
                    }
                    K.this.r1.offset(0.0f, f5);
                    fHeight = (K.this.r1.height() - fHeight2) / 2.0f;
                    if (z) {
                        float f6 = -fHeight;
                        d4d(cArr, 1, 2, -fWidth, f6, fHeight2);
                        d4d(cArr, 3, 4, fWidth, f6, fHeight2);
                    }
                }
                if (length > 1) {
                    float fHeight4 = (K.this.r1.height() - fHeight2) / 2.0f;
                    V.p.setTextAlign(Paint.Align.LEFT);
                    Canvas canvas2 = this.c;
                    char[] cArr3 = this.gt9;
                    canvas2.drawText(cArr3, 2, cArr3.length - 2, K.this.r1.centerX() - (fWidth / 3.0f), K.this.r1.bottom - fHeight4, V.p);
                    K.this.r1.offset(((-fWidth) / 2.0f) - (fWidth / 4.0f), 0.0f);
                    V.p.setTextAlign(Paint.Align.CENTER);
                    return;
                }
            }
            i = 2;
            z = true;
            if (length > 5) {
                z2 = false;
            } else {
                z2 = false;
            }
            if (length > 9) {
                z3 = false;
            } else {
                z3 = false;
            }
            if (length > 8) {
                z4 = false;
            } else {
                z4 = false;
            }
            if (z2) {
                K.this.r1.bottom -= f4;
                f3 = 0.0f - (fHeight2 / 6.0f);
                if (z2) {
                    c2 = '\b';
                    c3 = '\t';
                    c = ' ';
                    d4d(cArr, 4, 5, 0.0f, f3, fHeight2);
                } else {
                    c = ' ';
                    c2 = '\b';
                    c3 = '\t';
                }
                if (z3) {
                    dt(this.c, null, cArr[c3], this.tf, 0.0f, fHeight2, -fWidth, f3);
                }
                if (z4) {
                    dt(this.c, null, cArr[c2], this.tf, 0.0f, fHeight2, fWidth, f3);
                }
                f5 -= fHeight2 / 2.0f;
            } else {
                K.this.r1.bottom -= f4;
                f3 = 0.0f - (fHeight2 / 6.0f);
                if (z2) {
                    c2 = '\b';
                    c3 = '\t';
                    c = ' ';
                    d4d(cArr, 4, 5, 0.0f, f3, fHeight2);
                } else {
                    c = ' ';
                    c2 = '\b';
                    c3 = '\t';
                }
                if (z3) {
                    dt(this.c, null, cArr[c3], this.tf, 0.0f, fHeight2, -fWidth, f3);
                }
                if (z4) {
                    dt(this.c, null, cArr[c2], this.tf, 0.0f, fHeight2, fWidth, f3);
                }
                f5 -= fHeight2 / 2.0f;
            }
            i2 = i + 1;
            if (length > i2) {
                z5 = false;
            } else {
                z5 = false;
            }
            if (length > 6) {
                z6 = false;
            } else {
                z6 = false;
            }
            if (length > 7) {
                z7 = false;
            } else {
                z7 = false;
            }
            if (z5) {
                K.this.r1.top += f4;
                if (z5) {
                    c4 = 7;
                    d4d(cArr, i, 3, 0.0f, fHeight2 - K.this.r1.height(), fHeight2);
                } else {
                    c4 = 7;
                }
                if (z6) {
                    dt(this.c, null, cArr[6], this.tf, 0.0f, fHeight2, -fWidth, fHeight2 - K.this.r1.height());
                }
                if (z7) {
                    dt(this.c, null, cArr[c4], this.tf, 0.0f, fHeight2, fWidth, fHeight2 - K.this.r1.height());
                }
                f5 += fHeight2 / 2.0f;
            } else {
                K.this.r1.top += f4;
                if (z5) {
                    c4 = 7;
                    d4d(cArr, i, 3, 0.0f, fHeight2 - K.this.r1.height(), fHeight2);
                } else {
                    c4 = 7;
                }
                if (z6) {
                    dt(this.c, null, cArr[6], this.tf, 0.0f, fHeight2, -fWidth, fHeight2 - K.this.r1.height());
                }
                if (z7) {
                    dt(this.c, null, cArr[c4], this.tf, 0.0f, fHeight2, fWidth, fHeight2 - K.this.r1.height());
                }
                f5 += fHeight2 / 2.0f;
            }
            K.this.r1.offset(0.0f, f5);
            fHeight = (K.this.r1.height() - fHeight2) / 2.0f;
            if (z) {
                float f7 = -fHeight;
                d4d(cArr, 1, 2, -fWidth, f7, fHeight2);
                d4d(cArr, 3, 4, fWidth, f7, fHeight2);
            }
        }

        private void hc() {
            int i = M.v.co[(this.q / 2) + 14];
            if (i != 0) {
                V.p.setColor(i);
            } else {
                V.p.setColor(M.v.co[this.q + 2]);
                V.p.setAlpha(170);
            }
        }

        /* JADX WARN: Code duplicated, block: B:32:0x00c4  */
        private void i() {
            int i;
            this.ski = -1;
            K.cp(K.this.r1, K.this.r);
            this.tf = Typeface.DEFAULT;
            this.s = null;
            this.gt9 = null;
            K.this.ch = (char) 0;
            this.sh1 = K.this.sh;
            st();
            this.q = (K.this.st == 13 || M.c.moved) ? 2 : this.cm[M.l.co(K.this.st, this.i, this.j)];
            this.hs1 = null;
            char c = K.this.ch;
            byte bSym = K.SHF;
            if (c == ' ') {
                K.this.ch = (char) 1;
            }
            ic();
            String str = this.s;
            if (str != null && str.length() == 1) {
                K.this.ch = this.s.charAt(0);
                ic();
            }
            if (K.this.ch != 1) {
                K.this.r1.inset(this.gw1, this.gh1);
                if (this.c != this.c3) {
                    int i2 = M.v.co[this.q + 1];
                    if (this.ski != 32) {
                        i = i2;
                    } else if (K.this.hl != null) {
                        i = -86;
                    } else {
                        int i3 = M.v.co[16];
                        if (i3 != 0) {
                            i = i3;
                        } else if (i2 == 16777215) {
                            i = 813135735;
                        } else {
                            i = i2;
                        }
                    }
                    K.this.db(this.q, this.c, 0.0f, this.ski, i);
                } else {
                    int i4 = 5;
                    if (K.this.hit()) {
                        K.this.db(this.q, this.c, 0.0f, this.ski, M.v.co[5]);
                    }
                    K.this.ss(this.q + 1, V.p);
                    float fHeight = K.this.r1.height() / 10.0f;
                    float fWidth = K.this.r.width() / 8.0f;
                    char[] cArr = this.gt9;
                    if (cArr != null) {
                        h4d(fWidth, fHeight, cArr);
                    } else if (((this.sh1 || (K.this.sw && (K.this.meta & 2) != 0)) && K.this.st == 0) || ((K.this.st <= 1 && this.sh1) || this.hs1 != null)) {
                        h(fWidth, fHeight);
                    }
                    float fHeight2 = (K.this.r1.height() * 48.0f) / (K.this.fs * 2);
                    K.this.r1.inset(fHeight2, fHeight2);
                    V.p.setTextAlign(Paint.Align.CENTER);
                    int[] iArr = M.v.co;
                    if (!this.on && ((!K.this.lck || this.ski != 5) && ((K.this.mt.b != 1 || K.this.ch != 63578) && ((!K.this.shd() || this.s != "⇪") && !K.this.c1 && !K.this.a1 && (this.s != "⇪" || !K.this.sel))))) {
                        i4 = this.q + 2;
                    }
                    int i5 = iArr[i4];
                    if (this.ski == 32) {
                        int i6 = K.this.hl == null ? M.v.co[17] : -16746582;
                        if (i6 != 0) {
                            i5 = i6;
                        }
                    }
                    V.p.setColor(i5);
                    t(fHeight2, K.this.r1.height());
                    if (K.this.r.contains(K.this.te.x2, K.this.te.y2)) {
                        if (K.this.te.t.lp && (K.this.meta & 2) == 0 && K.this.st < 2 && this.s == null && this.ski == -1) {
                            K k = K.this;
                            L l = M.l;
                            if (!K.this.sw) {
                                bSym = K.this.sym();
                            }
                            k.sc = l.g(bSym, this.i, this.j);
                        } else {
                            K.this.ss = this.s;
                            K k2 = K.this;
                            k2.sc = k2.ch;
                        }
                        if (!K.this.te.t.lp) {
                            K.cp(K.this.rs, K.this.r);
                        }
                        K.this.sf = this.tf;
                    }
                }
            }
            K.this.r.left = K.this.r.right;
            K.this.r.right += this.kw;
        }

        private void ic() {
            String strNm1;
            this.on = false;
            try {
                int i = K.this.ch >> '\b';
                if (i == 242) {
                    char[] cArrG14 = M.l.g14(K.this.ch);
                    this.gt9 = cArrG14;
                    K.this.ch = cArrG14[1];
                } else if (i == 243) {
                    this.gt9 = M.l.g32(K.this.ch);
                } else if (i != 250) {
                    switch (i) {
                        case 228:
                            K.this.ch = M.l.gFn(K.this.ch).charAt(0);
                            this.hs1 = "Fn";
                            break;
                        case 229:
                            char[] cArrGmt = M.l.gmt(K.this.ch);
                            this.gt9 = cArrGmt;
                            K.this.ch = cArrGmt[cArrGmt.length - 1];
                            break;
                        case 230:
                            char[] cArrGxk = M.l.gxk(K.this.ch);
                            this.gt9 = cArrGxk;
                            K.this.ch = cArrGxk[1];
                            this.gt9 = null;
                            break;
                        case 231:
                            K.this.ch = M.l.gEd(K.this.ch).charAt(0);
                            this.hs1 = "Edit";
                            break;
                        default:
                            switch (i) {
                                case 245:
                                    K.this.ch = M.l.gALt(K.this.ch).charAt(0);
                                    this.hs1 = "AltGr";
                                    break;
                                case 246:
                                    K.this.ch = M.l.gSym(K.this.ch).charAt(0);
                                    this.hs1 = "Sym";
                                    break;
                                case 247:
                                    K.this.ch = M.l.g123(K.this.ch).charAt(0);
                                    this.hs1 = "123";
                                    break;
                                case 248:
                                    this.s = M.l.f8s(K.this.ch);
                                    this.tf = M.v.sf;
                                    switch (K.this.ch) {
                                        case 63506:
                                        case 63507:
                                        case 63513:
                                        case 63520:
                                        case 63525:
                                        case 63535:
                                        case 63537:
                                        case 63538:
                                        case 63539:
                                        case 63540:
                                            this.sh1 = false;
                                            break;
                                        case 63518:
                                            this.sh1 = false;
                                            break;
                                        case 63519:
                                            this.sh1 = false;
                                            if (M.w.size() > 0 && (M.lc.isCJ() || Zh.ty)) {
                                                this.s = "確定\u200b";
                                            }
                                            if (M.i.es && M.i.cl != null) {
                                                this.s = M.i.cl.toString();
                                            }
                                            break;
                                        case 63522:
                                            this.sh1 = false;
                                            if (M.c.cm != null) {
                                                this.s = "Clear";
                                                this.ski = 32;
                                            } else if (K.this.st == 11) {
                                                this.s = "Emoji";
                                                this.ski = 32;
                                            } else if (M.c.moved) {
                                                this.s = ". . .";
                                                this.ski = 32;
                                            } else if (K.this.st > 1 || !K.this.sbl || (K.this.r1.width() * 6.0f < K.this.w && K.this.hl == null)) {
                                                this.s = M.l.f8s((char) 63522);
                                                this.tf = M.v.sf;
                                            } else {
                                                if (K.this.hl != null) {
                                                    strNm1 = K.this.hl;
                                                } else if (K.this.c1) {
                                                    strNm1 = K.this.a1 ? "ctrl-alt" : "ctrl";
                                                } else {
                                                    strNm1 = K.this.a1 ? "alt" : M.lc.nm1(0);
                                                }
                                                this.s = strNm1;
                                                this.ski = 32;
                                                this.tf = null;
                                            }
                                            this.hs = true;
                                            break;
                                        case 63531:
                                            this.ski = 5;
                                            this.sh1 = false;
                                            if (K.this.st != 0) {
                                                this.hlk = true;
                                            }
                                            break;
                                        case 63556:
                                            this.on = M.i.ac;
                                            break;
                                        case 63557:
                                            this.on = M.i.p;
                                            break;
                                        case 63558:
                                            this.on = M.i.aA;
                                            break;
                                        case 63559:
                                            this.on = M.i.ap;
                                            break;
                                        case 63560:
                                            this.on = M.i.ps;
                                            break;
                                    }
                                    break;
                            }
                            break;
                    }
                } else {
                    char[] cArrG4d = M.l.g4d(K.this.ch);
                    this.gt9 = cArrG4d;
                    K.this.ch = cArrG4d[1];
                }
            } catch (Throwable unused) {
            }
            if (K.this.auc) {
                K k = K.this;
                k.ch = Character.toUpperCase(k.ch);
            }
        }

        private void p() {
            if (M.v.ps.d > 0) {
                float f = K.this.w / 6.0f;
                K.this.p.setColor(M.v.co[5]);
                K.this.p.setAlpha(136);
                this.c.drawCircle(0.0f - M.v.osX(), -this.oy, f, K.this.p);
                this.c.drawCircle(K.this.w + M.v.osX(), K.this.h + K.this.bg, f, K.this.p);
            }
            if (K.this.scm != null) {
                return;
            }
            if ((K.this.meta & 2) == 0 && !K.this.te.t.lp && ((!S.s.pp && K.this.sc != 8682) || (K.this.meta & 1) == 0 || K.this.sc == ' ' || K.this.sc == 0 || K.this.ck != null)) {
                return;
            }
            this.kh = (this.kh * 3.0f) / 5.0f;
            float f2 = (K.this.te.y2 - this.kh) - K.this.po;
            float f3 = this.kh - this.oy;
            if (f2 < f3) {
                f2 = f3;
            }
            RectF rectF = K.this.r1;
            float f4 = K.this.te.x2;
            float f5 = this.kh;
            float f6 = K.this.te.x2;
            float f7 = this.kh;
            rectF.set(f4 - f5, f2 - f5, f6 + f7, f2 + f7);
            V.p.setColor(M.v.co[11]);
            K.this.p.setColor(M.v.co[10]);
            K.this.p.clearShadowLayer();
            V.p.clearShadowLayer();
            if (K.this.st >= 12) {
                K.this.r1.inset((-this.kh) * 2.0f, 0.0f);
            }
            float f8 = (-K.this.r1.top) - (this.oy * 2);
            float f9 = -K.this.r1.left;
            if (f8 < 0.0f) {
                f8 = 0.0f;
            }
            if (f9 < 0.0f) {
                f9 = 0.0f;
            }
            K.this.r1.offset(f9, f8);
            if (!K.this.te.t.lp || K.this.xk == null) {
                K.this.drr(this.c, K.this.r1, K.this.p);
                K.this.r1.inset(0.0f, (this.kh * 2.0f) / 3.0f);
                if (K.this.ck != null) {
                    dt(this.c, null, K.this.ckc, K.this.sf, 0.0f, this.kh, 0.0f, 0.0f);
                } else if (K.this.gc != 0) {
                    dt(this.c, null, K.this.gc, K.this.sf, 0.0f, this.kh, 0.0f, 0.0f);
                } else {
                    dt(this.c, K.this.ss, K.this.sc, K.this.sf, 0.0f, this.kh, 0.0f, 0.0f);
                }
                K.this.sf = null;
                return;
            }
            float fHeight = K.this.rs.height() / 16.0f;
            K.this.r1.bottom = K.this.rs.top - fHeight;
            K.this.r1.top = (K.this.rs.top - K.this.rs.height()) + fHeight;
            float f10 = (-K.this.r1.top) - this.oy;
            if (f10 < 0.0f) {
                f10 = 0.0f;
            }
            K.this.r1.offset(0.0f, f10);
            int length = K.this.xk.length;
            int i = length - 2;
            float f11 = i;
            float fHeight2 = K.this.r1.height() * f11;
            if (K.this.rs.left < K.this.w / 2.0f) {
                K.this.r1.left = K.this.rs.left + (K.this.rs.width() / 3.0f);
                K.this.r1.right = K.this.r1.left + fHeight2;
                if (K.this.r1.right > K.this.w) {
                    K.this.r1.right = K.this.w;
                }
            } else {
                K.this.r1.right = K.this.rs.right - (K.this.rs.width() / 3.0f);
                K.this.r1.left = K.this.r1.right - fHeight2;
                if (K.this.r1.left < 0.0f) {
                    K.this.r1.left = 0.0f;
                }
            }
            K.this.drr(this.c, K.this.r1, K.this.p);
            float fWidth = K.this.r1.width() / f11;
            K.this.r1.right = K.this.r1.left + fWidth;
            K.this.r1.inset(0.0f, fWidth / 4.0f);
            int i2 = (int) ((K.this.te.x - K.this.r1.left) / fWidth);
            if (i2 >= i) {
                i2 = length - 3;
            } else if (i2 < 0) {
                i2 = -1;
            }
            int i3 = i2 + 2;
            K k = K.this;
            k.ckc = k.xk[i3];
            int i4 = 2;
            while (i4 < K.this.xk.length) {
                dt(this.c, null, K.this.xk[i4], K.this.sf, 0.0f, (i3 == i4 ? 0.8f : 0.65f) * fWidth, 0.0f, 0.0f);
                K.this.r1.offset(fWidth, 0.0f);
                i4++;
            }
        }

        private void r(int i) {
            K.this.r.left = 0.0f;
            float f = (this.kh * (i + 10)) / 50.0f;
            K.this.r.bottom = this.i == this.nr + (-1) ? K.this.h : K.this.r.top + f;
            char[] cArr = this.lr;
            int iRn = cArr == null ? K.this.rn(this.i) : cArr.length;
            this.kw = K.this.w / iRn;
            if (K.this.asd(this.i)) {
                this.kw = K.this.w / (iRn + 1);
                K.this.r.left += this.kw / 2.0f;
            }
            K.this.r.right = K.this.r.left + this.kw;
            int i2 = 0;
            while (true) {
                this.j = i2;
                if (this.j >= iRn) {
                    K.this.r.offset(0.0f, f);
                    return;
                } else {
                    i();
                    i2 = this.j + 1;
                }
            }
        }

        private void st() {
            if (K.this.st == 13) {
                String strTt = K.this.tt(this.i, this.j);
                this.s = strTt;
                if (strTt.length() == 1) {
                    this.tf = M.v.sf;
                    return;
                }
                return;
            }
            if (this.lr != null) {
                this.sh1 = false;
            }
            K.this.ch = g(this.j);
            char cG = g(this.j + 1);
            while (cG == K.this.ch && cG > 0) {
                K.this.r1.right += this.kw;
                K.this.r.right += this.kw;
                int i = this.j;
                this.j = i + 1;
                cG = g(i + 2);
            }
        }

        private void t() {
            if (K.this.te.x2 == -1 || K.this.te.x1 == -1 || M.c.moved) {
                return;
            }
            int iX = K.this.te.x2;
            int iY = K.this.te.y2;
            if (K.this.ts.n > 0) {
                iX = K.this.ts.x(0);
                iY = K.this.ts.y(0);
            }
            K.this.p.clearShadowLayer();
            K.this.p.setColor(M.v.co[5]);
            this.c.drawLine(K.this.te.x1, K.this.te.y1, iX, iY, K.this.p);
            K.this.ts.d(this.c);
        }

        private void t(float f, float f2) {
            char[] cArr = this.gt9;
            if (cArr == null || cArr[0] != 243) {
                K k = K.this;
                dt(this.c, this.s, k.ch, this.tf, f, f2, 0.0f, ModernKit.getCenterDy(k.r1, V.p, this.s, k.fs, f2));
                return;
            }
            K.this.sts(f2);
            int iMin = Math.min(this.gt9.length, 4) - 1;
            for (int i = 1; i <= iMin; i++) {
                if (this.gt9[i] >= 58112) {
                    float fWidth = K.this.r.width() / 4.0f;
                    float f3 = -fWidth;
                    for (int i2 = 1; i2 <= iMin; i2++) {
                        dt(this.c, this.s, this.gt9[i2], this.tf, f, f2, f3, 0.0f);
                        f3 += fWidth;
                    }
                    return;
                }
            }
            this.c.drawText(this.gt9, 1, iMin, K.this.r1.centerX(), K.this.r1.bottom, V.p);
        }

        public void d() {
            this.hlk = false;
            this.hs = false;
            this.cx = !M.c.moved && M.v.mBW == null && !M.v.ps.m && K.this.hl == null;
            if (this.cc > 0 || !this.cx) {
                this.c3 = null;
                cb();
                this.c3 = this.c;
            } else {
                float f = K.this.h / 5.0f;
                this.c3 = this.c;
                if (this.b == null) {
                    this.b = Bitmap.createBitmap((int) (K.this.w + f), (int) (K.this.h + f), Bitmap.Config.ARGB_8888);
                    this.b.setDensity(M.dm.densityDpi);
                    this.c = new Canvas(this.b);
                    float f2 = f / 2.0f;
                    this.c.translate(f2, f2);
                    cb();
                } else if (this.nrd) {
                    this.b.eraseColor(0);
                    this.c = new Canvas(this.b);
                    float f3 = f / 2.0f;
                    this.c.translate(f3, f3);
                    this.nrd = false;
                    cb();
                }
                this.c = this.c3;
                float f4 = (-f) / 2.0f;
                this.c.drawBitmap(this.b, f4, f4, (Paint) null);
            }
            t();
            cb();
            p();
            if (K.this.hw1()) {
                M.h.onDraw(this.c);
            }
            if (!this.hs && K.this.st == 0) {
                M.noti(M.i, "Invalid DIY layout", null, true);
                M.l.r1 = null;
                M.l.snl(1);
            }
            if (this.hlk || !K.this.lck) {
                return;
            }
            K.this.lck = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public class KS {
        float x = 5.0f;
        float y = -5.0f;
        float hr = 5.0f;
        float vr = 5.0f;

        KS() {
        }

        public boolean c() {
            return this.y < 0.0f;
        }

        public boolean hit(RectF rectF) {
            if (!rectF.contains(this.x, this.y)) {
                return false;
            }
            this.hr = (rectF.width() + 3.0f) / 2.0f;
            this.vr = (rectF.height() + 3.0f) / 2.0f;
            this.x = rectF.centerX();
            this.y = rectF.centerY();
            this.x = this.x * 2.0f > K.this.w ? this.x - 1.0f : this.x + 1.0f;
            return true;
        }

        public boolean kd() {
            if (this.y <= 0.0f) {
                M.c.ps();
                return true;
            }
            K.this.te.ad(this.x, this.y);
            K.this.te.au();
            K.this.iv();
            return true;
        }

        public boolean ku() {
            if (this.y <= 0.0f) {
                return false;
            }
            K.this.te.au();
            K.this.iv();
            return true;
        }

        public boolean mh(boolean z) {
            K.this.iv();
            if (this.y <= 0.0f) {
                if (z) {
                    return false;
                }
                M.sg.ivw = true;
                return false;
            }
            float f = this.x + (z ? this.hr : -this.hr);
            this.x = f;
            if (f < 0.0f) {
                this.x = this.hr / 2.0f;
            }
            if (this.x > K.this.w) {
                this.x = K.this.w - (this.hr / 2.0f);
            }
            return true;
        }

        public void mv(boolean z) {
            float f = this.y + (z ? this.vr : -this.vr);
            this.y = f;
            if (f < 0.0f) {
                this.y = -this.vr;
                M.sg.ivw = true;
            }
            if (this.y > K.this.h) {
                this.y = K.this.h - (this.vr / 2.0f);
            }
            K.this.iv();
        }

        public void rs() {
            this.x = 5.0f;
            this.y = -5.0f;
        }
    }

    class MT {
        public byte b;
        byte c = -1;
        private char[] pc;

        MT() {
        }

        private boolean ok() {
            char[] cArr = this.pc;
            if (cArr == null) {
                return false;
            }
            byte b = this.b;
            if (b != 1 && (b != 0 || cArr[0] != 229)) {
                return false;
            }
            int length = cArr.length;
            for (int i = 1; i < length; i++) {
                if (UR.ir(this.pc[i], 58112, 64000)) {
                    return false;
                }
            }
            return true;
        }

        public void b() {
            this.b = (byte) (this.b == 1 ? 2 : 1);
        }

        public void mt() {
            if (ok()) {
                if (M.w.size() > 0) {
                    M.w.cs();
                } else {
                    M.i.ic.deleteSurroundingText(1, 0);
                }
                this.c = (byte) (this.c + K.SHF);
            }
        }

        void nmt() {
            if (this.c > -1) {
                K.this.rshf();
            }
            this.c = (byte) -1;
            K.this.te.t.c(2);
        }

        public void to() {
            K.this.rshf();
        }

        void tr(char[] cArr) {
            this.pc = cArr;
            if (this.c <= 0) {
                if (ok()) {
                    this.c = K.N;
                    K.this.te.t.mt(K.this.mtt + 250);
                    return;
                }
                return;
            }
            if (K.this.ck == null) {
                this.c = (byte) -1;
            } else {
                M.w.df(this.c);
                K.this.te.t.mt(K.this.mtt + 250);
            }
        }
    }

    static class SCM {
        private static SCM in;
        private int ci;
        private int se;
        private boolean sel;
        private int ss;
        private int w;

        SCM() {
        }

        static SCM gi() {
            if (in == null) {
                in = new SCM();
            }
            in.sel = M.k.s1();
            in.ss = M.i.ud.nss;
            in.se = M.i.ud.nse;
            in.w = (int) (M.k.w / 28.0f);
            return in;
        }

        public void mv(int i) {
            int i2 = i / this.w;
            if (this.ci != i2) {
                this.ci = i2;
                M.i.ous(2);
                if (this.sel) {
                    int i3 = this.se + i2;
                    if (i3 >= 0) {
                        M.i.ic.setSelection(this.ss, i3);
                        return;
                    }
                    return;
                }
                int i4 = this.ss + i2;
                if (i4 >= 0) {
                    M.i.ic.setSelection(i4, i4);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public class ST {
        private static final int U = 2;
        private static final int X = 1000;
        int n;
        boolean t;
        int x;
        int y;
        int[] xy = new int[X];
        boolean tnb = false;

        ST() {
        }

        void a() {
            if (this.n < X) {
                a(this.x);
                a(this.y);
            }
        }

        void a(int i) {
            int[] iArr = this.xy;
            int i2 = this.n;
            this.n = i2 + 1;
            iArr[i2] = i;
        }

        void d(Canvas canvas) {
            for (int i = 2; i < this.n; i += 2) {
                int i2 = i - 2;
                canvas.drawLine(x(i), y(i), x(i2), y(i2), K.this.p);
            }
        }

        public void rs() {
            this.n = 0;
            this.t = false;
        }

        public boolean tn() {
            int i = this.n;
            if (i >= 6 && !this.tnb) {
                int[] iArr = this.xy;
                int i2 = iArr[i - 1] - iArr[i - 3];
                int i3 = iArr[i - 2] - iArr[i - 4];
                int i4 = iArr[i - 1] - iArr[i - 5];
                int i5 = iArr[i - 2] - iArr[i - 6];
                int iAbs = Math.abs(i5);
                int iAbs2 = Math.abs(i4);
                if (iAbs > iAbs2) {
                    int i6 = (i4 * i3) / i5;
                    if (Math.abs(i3) > iAbs || Math.abs(i6 - i2) * 8 > iAbs2 + iAbs) {
                        this.tnb = true;
                        return true;
                    }
                } else if (Math.abs(i2) >= iAbs2 || Math.abs(((i2 * i5) / i4) - i3) * 8 > iAbs2 + iAbs) {
                    this.tnb = true;
                    return true;
                }
            }
            this.tnb = false;
            return false;
        }

        int x(int i) {
            return this.xy[i];
        }

        int y(int i) {
            return this.xy[i + 1];
        }
    }

    class TE1 extends TE {
        int i;
        int j;

        TE1() {
        }

        private void aud0() {
            if (!K.this.sc2 || (K.this.meta & 2) == 0) {
                K.this.s1k();
                return;
            }
            this.x = this.x1;
            this.x1 = this.x2;
            this.x2 = this.x;
            this.y = this.y1;
            this.y1 = this.y2;
            this.y2 = this.y;
            K.this.gs(1);
            this.t.dr();
        }

        private void audr(char c) {
            K k = K.this;
            if (k.i4a(k.ck)) {
                K k2 = K.this;
                k2.d4a = k2.ckc;
            }
            K.this.ra();
            M.i.us();
            if (c == 63525) {
                M.w.rs();
                M.i.fc();
            }
            K.this.iv();
            M.i.trf();
            M.w.cc();
        }

        private char audr2(char c) {
            if (K.this.ck != null) {
                char c2 = K.this.ck[0];
                K.this.pf(1);
                K k = K.this;
                if (k.i4a(k.ck)) {
                    K k2 = K.this;
                    k2.d4a = k2.ckc;
                }
                c = K.this.ckc;
            }
            if (c == 63518) {
                M.w.cc();
            }
            return c;
        }

        private void aulp() {
            if (K.this.ckc != 0) {
                return;
            }
            K k = K.this;
            boolean zZxc = k.zxc(k.i1);
            byte bSym = K.SHF;
            int i = zZxc ? K.this.j1 - 1 : K.this.j1;
            if (i >= 0) {
                L l = M.l;
                if (!K.this.sw) {
                    bSym = K.this.sym();
                }
                char cG = l.g(bSym, K.this.i1, i);
                if (cG <= 0 || cG == ' ') {
                    M.w.cc();
                } else {
                    M.w.df(cG);
                }
            }
        }

        private void aumv() {
            K.this.hl = null;
            if (K.this.st > 1) {
                K.this.lck = false;
            }
            K.this.s2k();
            if (M.i.isas || M.lc.nsp()) {
                K.this.te.rs();
            }
        }

        private void ausb() {
            K.this.fk(0, this.x, this.y);
            if (M.w.lcb() == 63531) {
                K k = K.this;
                M.c.emj = true;
                k.lck = true;
            }
            M.w.cc();
            K.this.iv();
        }

        private void auscm() {
            K.this.scm = null;
            K.this.meta = 0;
            K.this.sc = (char) 0;
            K.this.te.rs();
            K.this.iv();
            M.i.us();
            M.i.trf();
        }

        private void aushf(char c) {
            if (c == 1 || c == 63518) {
                if (K.this.st != 8) {
                    if (K.this.ck == null || K.this.st == 1) {
                        K.this.stk = true;
                        K.this.ra();
                    } else {
                        K.this.ra();
                    }
                    M.w.u(K.this.st == 1);
                    if (M.w.size() > 0) {
                        M.i.p(this);
                        return;
                    }
                    return;
                }
                return;
            }
            if (c == 63535 || c == 63523) {
                return;
            }
            K.this.stk = false;
            if (K.this.na <= 0) {
                if (K.this.mt.c != -1) {
                    K.this.ra1();
                    return;
                }
                K.this.ra();
                if (M.i.pc == ' ' || M.i.pc == '\n') {
                    M.i.us();
                    return;
                }
                return;
            }
            K.access$4510(K.this);
            K.this.gc = (char) 0;
            K k = K.this;
            TE.T t = k.te.t;
            K.this.te.t.lp = false;
            t.dr = false;
            k.au = false;
            k.sl = false;
            K.this.te.t.c(0);
            K.this.meta = 0;
            if (M.w.ns()) {
                K.this.te.rs();
            }
            K k2 = K.this;
            k2.edi = k2.edj = -2;
        }

        private void auxk() {
            M.w.df(K.this.ckc);
            K.this.p();
            K.this.ra();
            K.this.iv();
            K.this.rnl();
            M.i.us();
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:45:0x010e  */
        /* JADX WARN: Code duplicated, block: B:51:0x0120  */
        /* JADX WARN: Code duplicated, block: B:53:0x012d  */
        /* JADX WARN: Code duplicated, block: B:55:0x0133  */
        /* JADX WARN: Code duplicated, block: B:58:0x014b  */
        /* JADX WARN: Code duplicated, block: B:62:0x015b  */
        /* JADX WARN: Code duplicated, block: B:65:0x0164  */
        private boolean rk(char c, boolean z) {
            boolean z2 = false;
            switch (c) {
                case 1:
                case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                case 63518:
                case 63519:
                case 63522:
                    if (K.this.meta == 1) {
                        if (!K.this.lpl || 63518 == c) {
                            K.this.moved(c, 2004318071);
                            if (K.this.st < 12) {
                                if (K.this.st == 0) {
                                    K.this.st = K.SHF;
                                }
                                K.this.lck = true;
                                K.this.au = false;
                                M.w.cc();
                                K.this.meta = 0;
                            }
                        } else {
                            K.this.moved(c, 2004318071);
                        }
                    }
                    if (!z && K.this.meta == 1) {
                        this.t.lp = (K.this.lp || M.l.t9()) ? false : true;
                        K.this.iv();
                    }
                    return false;
                case 2:
                case 63525:
                    M.i.prw = null;
                    if (K.this.meta == 1) {
                        int i = K.this.del;
                        if (i == 1) {
                            K.this.moved(c, 2004318071);
                            this.t.lp(0L);
                        } else if (i == 2) {
                            M.i.dw();
                            M.w.ac(c);
                            this.t.dr();
                            if (this.to1 > 20) {
                                this.to1 -= 15;
                            }
                            this.t.lp(this.to1 << 1);
                        } else if (i != 3) {
                            K.this.s1k();
                            M.w.ac(c);
                            M.i.prw = null;
                            this.t.dr();
                            if (this.to1 > 20) {
                                this.to1 -= 15;
                            }
                            this.t.lp(this.to1);
                        } else {
                            K.this.sel = true;
                            M.i.ssdu(K.this.sel, 21);
                            M.w.ac(c);
                            this.t.dr();
                            if (this.to1 > 20) {
                                this.to1 -= 15;
                            }
                            this.t.lp(this.to1 >> 2);
                        }
                    }
                    if (!z) {
                        this.t.lp = (K.this.lp || M.l.t9()) ? false : true;
                        K.this.iv();
                    }
                    return false;
                case 3:
                case 63535:
                    if (K.this.meta == 1) {
                        K.this.moved(c, 2004318071);
                    }
                    if (!z) {
                        this.t.lp = (K.this.lp || M.l.t9()) ? false : true;
                        K.this.iv();
                    }
                    return false;
                case 5:
                case 63531:
                    K.this.moved(c, 2004318071);
                    if (!z) {
                        this.t.lp = (K.this.lp || M.l.t9()) ? false : true;
                        K.this.iv();
                    }
                    return false;
                case Suggest.APPROX_MAX_WORD_LENGTH /* 32 */:
                    if (!z) {
                        return true;
                    }
                    if (K.this.meta == 1) {
                        if (K.this.lpl) {
                            K.this.moved(c, 2004318071);
                            if (K.this.st < 12) {
                                if (K.this.st == 0) {
                                    K.this.st = K.SHF;
                                }
                                K.this.lck = true;
                                K.this.au = false;
                                M.w.cc();
                                K.this.meta = 0;
                            }
                        } else {
                            K.this.moved(c, 2004318071);
                            if (K.this.st < 12) {
                                if (K.this.st == 0) {
                                    K.this.st = K.SHF;
                                }
                                K.this.lck = true;
                                K.this.au = false;
                                M.w.cc();
                                K.this.meta = 0;
                            }
                        }
                    }
                    if (!z) {
                        this.t.lp = (K.this.lp || M.l.t9()) ? false : true;
                        K.this.iv();
                    }
                    return false;
                case 8592:
                case 8593:
                case 8594:
                case 8595:
                case 63506:
                case 63507:
                case 63513:
                case 63520:
                case 63537:
                case 63538:
                case 63539:
                case 63540:
                case 63561:
                case 63562:
                    M.w.df(c);
                    K.this.s1k();
                    M.w.ac(c);
                    this.t.dr();
                    if (this.to1 > 20) {
                        this.to1 -= 15;
                    }
                    this.t.lp(this.to1);
                    if (!z) {
                        this.t.lp = (K.this.lp || M.l.t9()) ? false : true;
                        K.this.iv();
                    }
                    return false;
                default:
                    if (z && K.this.meta == 1) {
                        TE.T t = this.t;
                        if (K.this.lp && !M.l.t9()) {
                            z2 = true;
                        }
                        t.lp = z2;
                        K.this.iv();
                    }
                    return true;
            }
        }

        @Override // kl.ime.oh.TE
        public void ad() {
            K k = K.this;
            k.st1 = k.st;
            K.this.sm1 = false;
            super.ad();
            K.this.ts.rs();
            if (this.d > 2) {
                this.d = (byte) 2;
            }
            if (this.d > 1) {
                K.this.meta = 0;
                K.this.m2d(this.x, this.y);
                this.t.c(0);
                return;
            }
            if (!K.this.t9()) {
                K k2 = K.this;
                k2.xk = k2.ck = null;
                K.this.ckc = (char) 0;
            }
            K.this.mc = 0;
            int i = this.x;
            this.x1 = i;
            this.x2 = i;
            int i2 = this.y;
            this.y1 = i2;
            this.y2 = i2;
            K.this.fk(2, this.x, this.y);
            long jUptimeMillis = SystemClock.uptimeMillis();
            if (K.this.i2 != K.this.i1 || K.this.j2 != K.this.j1) {
                K.this.d4a = (char) 0;
            }
            if (jUptimeMillis - K.this.lu < K.dtd && K.this.i2 == K.this.i1 && K.this.j2 == K.this.j1) {
                K.this.mt.mt();
            } else {
                K.this.mt.nmt();
            }
            K k3 = K.this;
            k3.j2 = k3.j1;
            K k4 = K.this;
            k4.i2 = k4.i1;
            K.this.lu = jUptimeMillis;
            K.access$676(K.this, 1);
            K.this.m1d(this.x, this.y);
        }

        public void am() {
            if (this.d <= 1) {
                am1();
                return;
            }
            this.t.c(0);
            if (K.this.sc2) {
                try {
                    this.x = (int) this.me.getX(1);
                    this.y = (int) this.me.getY(1);
                    if (fe(this.x, this.y) > (K.this.th << 2)) {
                        K.access$676(K.this, 2);
                        this.x1 = this.x;
                        this.y1 = this.y;
                    }
                } catch (Throwable unused) {
                }
            }
        }

        /* JADX WARN: Code duplicated, block: B:132:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:63:0x013c  */
        /* JADX WARN: Code duplicated, block: B:65:0x0141  */
        /* JADX WARN: Code duplicated, block: B:66:0x014d  */
        public void am1() {
            int i;
            int i2;
            if (this.d == 1) {
                if (this.t.lp && K.this.xk != null) {
                    K.this.iv();
                    return;
                }
                if (K.this.mc < 1) {
                    K.access$3008(K.this);
                    return;
                }
                if (K.this.scm != null) {
                    K.this.scm.mv(this.x - this.x2);
                    return;
                }
                if ((K.this.meta & 6) != 0) {
                    this.x2 = this.x;
                    this.y2 = this.y;
                    K.this.iv();
                    if (this.t.dr || this.d != 1) {
                        return;
                    }
                    int iFe = fe(this.x3, this.y3);
                    this.t.lp(this.to1);
                    if (iFe > (K.this.th >> 6) && K.this.sm1 && K.this.ck == null) {
                        if (this.y < 0) {
                            M.w.up();
                        } else {
                            K.this.fk(0, this.x3, this.y3);
                            K.this.ts.a();
                            boolean zNr = M.w.nr();
                            if (K.this.ts.tn()) {
                                if (!zNr && !M.w.lcs()) {
                                    M.w.n();
                                }
                                M.w.tn(1);
                            }
                        }
                        this.x3 = this.x;
                        this.y3 = this.y;
                        return;
                    }
                    return;
                }
                char cLcb = M.w.lcb();
                if (this.t.dr) {
                    return;
                }
                int iFe2 = fe(this.x, this.y);
                if (this.d <= 1) {
                    if (M.l.t9() || K.this.ck != null) {
                        i = K.this.th9;
                    } else if (M.w.size() > 1 && M.w.ns() && K.this.sm) {
                        i2 = K.this.th;
                    } else {
                        i = (K.this.th * M.i.th) / K.d;
                    }
                    if (iFe2 > i) {
                        if (this.d > 1) {
                            K.access$676(K.this, 2);
                            this.t.c(0);
                        }
                        if (M.c.bu() && K.this.moved(cLcb, iFe2)) {
                            this.x3 = this.x;
                            this.y3 = this.y;
                            K.this.ts.t = (M.l.t9() || (K.this.meta & 2) == 0 || (K.this.xk != null && this.t.lp) || K.this.st > 1 || ((cLcb == 1 || cLcb == 63518) && K.this.sa)) ? false : true;
                            K.this.si = false;
                            if (K.this.ts.t) {
                                if (!K.this.sm) {
                                    if (K.this.csr) {
                                        int iDr = K.this.te.dr(0, null);
                                        if (iDr == 0 || iDr == 2) {
                                            K.this.scm();
                                            return;
                                        }
                                        return;
                                    }
                                    return;
                                }
                                K.this.au = false;
                                K.this.sm1 = !M.w.ns() || M.w.size() < 2;
                                if ((M.i.isbs && M.w.size() == 1 && M.i.pc != ' ') || (M.w.size() == 1 && M.sg != null && (M.i.isas || M.lc.nsp()))) {
                                    M.i.fctest();
                                    K.this.si = true;
                                    K.this.fk(0, this.x1, this.y1);
                                }
                                K.this.st();
                                M.w.n();
                                K.this.fk(0, this.x, this.y);
                                if (M.w.nr()) {
                                    K.this.ts.a();
                                    return;
                                }
                                return;
                            }
                            return;
                        }
                    }
                }
                i2 = K.this.th;
                i = i2 << 3;
                if (iFe2 > i) {
                    if (this.d > 1) {
                        K.access$676(K.this, 2);
                        this.t.c(0);
                    } else if (M.c.bu()) {
                    }
                }
            }
        }

        @Override // kl.ime.oh.TE
        public void au() {
            super.au();
            char cLcb = M.w.lcb();
            K.this.mt.tr(K.this.ck);
            if (K.this.scm != null) {
                auscm();
                return;
            }
            if (this.t.dr) {
                audr(cLcb);
                return;
            }
            if (this.d > 0) {
                aud0();
                return;
            }
            if ((K.this.meta & 4) != 0) {
                cLcb = audr2(cLcb);
            } else {
                if (this.t.lp && K.this.xk != null) {
                    auxk();
                    return;
                }
                if ((K.this.meta & 2) == 0) {
                    if (K.this.te.t.lp && K.this.st <= 1) {
                        aulp();
                    }
                    if ((K.this.meta & 1) != 0) {
                        if (K.this.hl == null || cLcb != ' ') {
                            K.this.s1k();
                        } else {
                            M.np();
                            K.this.hl = null;
                        }
                    } else if (M.c.moved) {
                        ausb();
                        return;
                    }
                } else if ((!K.this.te.t.lp && M.w.size() > 2) || fe(this.x1, this.y1) > -1) {
                    aumv();
                    return;
                } else {
                    M.w.cs();
                    M.w.cs();
                }
            }
            K.this.hl = null;
            aushf(cLcb);
            K.this.iv();
        }

        /* JADX WARN: Code duplicated, block: B:52:0x012d  */
        /* JADX WARN: Code duplicated, block: B:54:0x0135  */
        /* JADX WARN: Code duplicated, block: B:56:0x013e  */
        /* JADX WARN: Code duplicated, block: B:57:0x0152  */
        @Override // kl.ime.oh.TE
        void hm(Message message) {
            if (M.v.v) {
                int i = message.what;
                if (i != 0) {
                    if (i != 2) {
                        return;
                    }
                    K.this.mt.to();
                    K.this.iv();
                    return;
                }
                if (this.to1 == rt && K.this.meta == 1) {
                    if (S.s.snd > 0.0f) {
                        M.i.sef(0, S.s.snd);
                    }
                    S.s.vb();
                }
                if ((K.this.meta & 2) != 0 && K.this.st < 12) {
                    if (K.this.sc3 && !K.this.sl) {
                        if (K.this.gs(2)) {
                            M.w.rs();
                            this.to1 -= this.to1 > 80 ? 10 : 1;
                            this.t.lp(this.to1);
                            this.t.dr();
                            return;
                        }
                        return;
                    }
                    K k = K.this;
                    if (!k.fk(2, k.te.x2, K.this.te.y2) || K.this.edi != this.i || K.this.edj != this.j) {
                        this.i = K.this.edi;
                        this.j = K.this.edj;
                        this.t.lp(to);
                        return;
                    }
                    if (K.this.ed(true, M.l.g(K.this.st, K.this.edi, K.this.edj), 0)) {
                        this.t.dr = true;
                        M.w.fg();
                        M.w.rs();
                        M.i.fc();
                    } else {
                        this.t.dr = false;
                    }
                    this.to1 -= this.to1 > 80 ? 10 : 1;
                    this.t.lp(this.to1);
                    return;
                }
                char cLcb = M.w.lcb();
                int i2 = cLcb >> '\b';
                if (i2 != 228 && i2 != 231) {
                    switch (i2) {
                        case 245:
                        case 246:
                        case 247:
                            if (K.this.meta == 1) {
                                if (!K.this.lpl) {
                                    K.this.moved(cLcb, 2004318071);
                                } else {
                                    K.this.lck = true;
                                    M.w.cc();
                                    K.this.moved(cLcb, 2004318071);
                                    K.this.meta = 0;
                                }
                            }
                            break;
                    }
                } else if (K.this.meta == 1) {
                    if (!K.this.lpl) {
                        K.this.lck = true;
                        M.w.cc();
                        K.this.moved(cLcb, 2004318071);
                        K.this.meta = 0;
                    } else {
                        K.this.moved(cLcb, 2004318071);
                    }
                }
                if (K.this.ck != null && K.this.xk == null && K.this.pf(2)) {
                    long j = (M.v.mH * 6000) / 800;
                    this.t.lp((((long) K.this.te.dxy2) > j ? (((long) this.to1) * j) / ((long) K.this.te.dxy2) : this.to1) * 4);
                    K.this.ts.t = false;
                    K.access$676(K.this, 4);
                    this.t.dr();
                    return;
                }
                if (K.this.st <= 1) {
                    char cG = M.l.g(K.this.sw ? K.SHF : K.this.sym(), K.this.i2, K.this.j2);
                    if (i2 == 248 || rk(cG, false)) {
                        rk(cLcb, true);
                    }
                } else {
                    rk(cLcb, true);
                }
                K.this.sl();
            }
        }
    }

    public K() {
        ra();
        this.p.setStrokeWidth((M.dm.densityDpi * 3.0f) / 256.0f);
        Resources resources = M.i.getResources();
        this.gt[2] = resources.getString(R.string.lo) + "…";
        this.gt[0] = resources.getString(R.string.lg) + "…";
        this.gt[1] = resources.getString(R.string.oi) + "…";
        StringBuilder sb = new StringBuilder("\u200b");
        sb.append(resources.getString(R.string.st));
        this.g1 = sb.toString();
    }

    static /* synthetic */ int access$3008(K k) {
        int i = k.mc;
        k.mc = i + 1;
        return i;
    }

    static /* synthetic */ byte access$4510(K k) {
        byte b = k.na;
        k.na = (byte) (b - 1);
        return b;
    }

    static /* synthetic */ int access$676(K k, int i) {
        int i2 = i | k.meta;
        k.meta = i2;
        return i2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean asd(int i) {
        return this.st <= 1 && i > 0 && i == nr() + (-3) && rn(i) < rn(i - 1);
    }

    private int brm(int i) {
        if (M.l.br != null) {
            return M.l.br[i];
        }
        if (M.c.moved) {
            int i2 = this.brm == brm3 ? i : i + 1;
            if (i2 == 2) {
                return 60;
            }
            if (i2 == 4) {
                return 62;
            }
        }
        if (this.st != 0 && (!this.au || this.lck)) {
            int i3 = (this.brm == brm3 || i == 0) ? i : i + 1;
            if (i3 == 0) {
                return 5;
            }
            if (i3 == 1) {
                return 63544;
            }
            if (i3 == 2) {
                return M.l.sh[0];
            }
            if (i3 == 4) {
                return M.l.sh[1];
            }
        }
        return this.brm[i];
    }

    private void cb() {
        if (M.i.cm == null || M.i.cm.sz <= 0) {
            return;
        }
        if (!CM.pp) {
            M.c.cm = M.i.cm;
            M.c.moved = true;
            M.c.emj = true;
            return;
        }
        V v = M.v;
        V.sd = true;
        V v2 = M.v;
        ModernKit.showModernClipboardPopup(M.i.gs(R.string.cb), M.i.cm.g(), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.K.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                try {
                    M.i.pcb(i);
                } catch (Throwable th) {
                    M.err(th);
                }
            }
        });
        V v3 = M.v;
        V.sd = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void cp(RectF rectF, RectF rectF2) {
        rectF.right = rectF2.right;
        rectF.left = rectF2.left;
        rectF.top = rectF2.top;
        rectF.bottom = rectF2.bottom;
    }

    static int csc(int i) {
        return (((i >> 16) + i) + ((i & 65280) >> 8)) / 3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void db(int i, Canvas canvas, float f, int i2, int i3) {
        if (ModernKit.drawModernKey(this, i, canvas, f, i2, i3)) {
            return;
        }
        this.r1.right += f;
        this.p.setColor(i3);
        ss(i, this.p);
        drr(canvas, this.r1, this.p);
        this.r1.right -= f;
    }

    private String ds(int i) {
        return ds(M.i.gs(i));
    }

    private void emj(int i) {
        try {
            String[] strArr = E.e1[i];
            if (strArr != null) {
                M.c.s(strArr);
                C c = M.c;
                M.c.emj1 = true;
                c.emj = true;
                M.k.lck = true;
                M.c.zhnw = null;
                M.c.moved = true;
                M.k.sl();
            }
        } catch (Throwable unused) {
            M.i.m("Symbol/Smiley/Kaomoji settings error");
        }
    }

    private int fi(int i, float[] fArr) {
        int i2;
        int i3 = -1;
        float f = 0.0f;
        while (true) {
            i2 = i3 + 1;
            f += fArr[i2] * this.w;
            if (f >= i || i3 + 2 >= fArr.length) {
                break;
            }
            i3 = i2;
        }
        return i2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean fk(int i, int i2, int i3) {
        int i4;
        float fKh = kh();
        float f = ((this.th1 + 10) * fKh) / 50.0f;
        float f2 = i3;
        if (f2 >= this.h + this.bg || i3 <= 0) {
            return false;
        }
        int iH1r = (f2 <= f ? 0 : ((int) (((f2 - f) * 100.0f) / fKh)) + d) / d;
        int i5 = M.w.ns() ? this.kthw : this.kthw >> 2;
        int i6 = ((int) (((i3 + i5) * d) / fKh)) / d;
        int i7 = ((int) (((i3 - i5) * d) / fKh)) / d;
        int iNr = nr();
        if (iH1r >= iNr) {
            iH1r = iNr - 1;
            i7 = iH1r;
            i6 = i7;
        }
        if (M.l.r1 == null) {
            iH1r += h1r();
        }
        fk1(i, iH1r, i2, true);
        this.edi = iH1r;
        if (this.st <= 1 && !t9() && i == 0 && M.lc.zt() != 89 && !M.w.ml()) {
            if (i6 != iH1r && (i4 = iH1r + 1) < iNr) {
                try {
                    fk1(i, i4, i2, false);
                } catch (Throwable unused) {
                }
            }
            if (i7 != iH1r && iH1r > 0) {
                fk1(i, iH1r - 1, i2, false);
            }
        }
        return true;
    }

    private void fk1(int i, int i2, int i3, boolean z) {
        float f;
        if (i2 < 0) {
            return;
        }
        int iRn = rn(i2);
        float f2 = this.w / iRn;
        if (asd(i2)) {
            f2 = this.w / (iRn + 1);
            f = f2 / 2.0f;
        } else {
            f = 0.0f;
        }
        int i4 = M.w.ns() ? this.kthw : this.kthw >> 2;
        int i5 = ((int) (((i3 - f) * 100.0f) / f2)) / d;
        int i6 = ((int) ((((i3 + i4) - f) * 100.0f) / f2)) / d;
        int i7 = ((int) ((((i3 - i4) - f) * 100.0f) / f2)) / d;
        int i8 = i5 >= iRn ? iRn - 1 : i5;
        this.edj = i8;
        if (i == 0 && this.st == 13) {
            tool(i2, i8);
            return;
        }
        boolean zT9 = t9();
        if (i2 == 4 && this.brw != null) {
            if (M.l.r1 == null) {
                if (this.ck == null || zT9) {
                    fk2(i, i2, fi(i3, this.brw), iRn, ' ');
                    return;
                }
                return;
            }
            if (M.c.moved) {
                fk2(i, i2, i8, iRn, ' ');
                return;
            }
        }
        if (zT9) {
            fk2(i, i2, fi(i3, t9w), iRn, ' ');
            return;
        }
        if (2 == fk2(i, i2, i8, iRn, ' ') || i != 0 || M.w.ml()) {
            return;
        }
        char cLcb = M.w.lcb();
        if (i6 != i8) {
            for (int i9 = i8 + 1; i9 <= i6 && 1 != fk2(i, i2, i9, iRn, cLcb); i9++) {
            }
        }
        if (i7 != i8) {
            for (int i10 = i8 - 1; i10 >= i7 && 1 != fk2(i, i2, i10, iRn, cLcb); i10--) {
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private byte fk2(int i, int i2, int i3, int i4, char c) {
        int i5;
        int iSki;
        if (i3 < i4 && i3 >= 0) {
            if (i == 0 || i == 1) {
                if (this.st >= 12) {
                    i5 = i3;
                    iSki = -1;
                } else if (M.l.r1 != null) {
                    if (M.c.moved) {
                        M.w.ac(this.d1.slr[i3]);
                        return SHF;
                    }
                    i5 = i3;
                    iSki = -1;
                } else {
                    int[] iArr = {i2, i3, i4};
                    iSki = ski(iArr);
                    i5 = iArr[1];
                }
                if (t9()) {
                    this.ck = null;
                    this.xk = null;
                    if (iSki == -1) {
                        char[] cArrGt9 = gt9(i2, i5);
                        this.ck = cArrGt9;
                        if (cArrGt9 != null) {
                            p4d();
                        }
                        return SHF;
                    }
                }
                if (iSki != -1) {
                    M.w.ac(iSki);
                } else {
                    char cG = M.l.g(this.st, i2, i5);
                    if (c == cG) {
                        return N;
                    }
                    int i6 = cG >> '\b';
                    try {
                        switch (i6) {
                            case 228:
                                M.w.ac(cG);
                                M.w.ac(M.l.gFn(cG).charAt(0));
                                return SHF;
                            case 229:
                                char[] cArrGmt = M.l.gmt(cG);
                                if (M.w.j == 0 && (this.meta & 2) == 0) {
                                    this.xk = cArrGmt;
                                    this.ts.rs();
                                }
                                char c2 = cArrGmt[2];
                                if (this.ck == null && M.w.j == 0 && (2 & this.meta) == 0) {
                                    this.ck = cArrGmt;
                                    p4d();
                                    if (this.mt.b == 0) {
                                        M.w.ml = N;
                                    }
                                    return SHF;
                                }
                                cG = cArrGmt[0];
                                break;
                            case 230:
                                char[] cArrGxk = M.l.gxk(cG);
                                if (M.w.j == 0 && (this.meta & 2) == 0) {
                                    this.xk = cArrGxk;
                                    this.ts.rs();
                                }
                                cG = cArrGxk[1];
                                break;
                            case 231:
                                M.w.ac(cG);
                                M.w.ac(M.l.gEd(cG).charAt(0));
                                return SHF;
                            default:
                                switch (i6) {
                                    case 242:
                                        char[] cArrG14 = M.l.g14(cG);
                                        if (M.w.j == 0 && (this.meta & 2) == 0) {
                                            this.xk = cArrG14;
                                            this.ts.rs();
                                        }
                                        char c3 = cArrG14[1];
                                        if (this.ck == null && M.w.j == 0 && (2 & this.meta) == 0) {
                                            this.ck = cArrG14;
                                            p4d();
                                            return SHF;
                                        }
                                        cG = cArrG14[0];
                                        break;
                                    case 243:
                                        char[] cArrG32 = M.l.g32(cG);
                                        if (this.ck == null && M.w.j == 0 && (2 & this.meta) == 0) {
                                            this.ck = cArrG32;
                                            p4d();
                                            return SHF;
                                        }
                                        cG = cArrG32[0];
                                        break;
                                    case 244:
                                    case 249:
                                        if (M.w.j > 0) {
                                            return SHF;
                                        }
                                        break;
                                    case 245:
                                        M.w.ac(cG);
                                        M.w.ac(M.l.gALt(cG).charAt(0));
                                        return SHF;
                                    case 246:
                                        M.w.ac(cG);
                                        M.w.ac(M.l.gSym(cG).charAt(0));
                                        return SHF;
                                    case 247:
                                        M.w.ac(cG);
                                        M.w.ac(M.l.g123(cG).charAt(0));
                                        return SHF;
                                    case 248:
                                        if (cG == 63522) {
                                            M.w.ac(32);
                                        }
                                        if (M.w.j > 0) {
                                            return SHF;
                                        }
                                        break;
                                    case 250:
                                        char[] cArrG4d = M.l.g4d(cG);
                                        if (this.ck == null && M.w.j == 0 && (this.meta & 2) == 0) {
                                            this.ck = cArrG4d;
                                            p4d();
                                            return SHF;
                                        }
                                        cG = cArrG4d[1];
                                        break;
                                }
                                break;
                        }
                    } catch (Throwable unused) {
                    }
                    if (cG != 0 && cG != ' ') {
                        M.w.ac(cG);
                        if (this.sw) {
                            char cG2 = M.l.g(1, i2, i5);
                            if (cG2 >= 'A') {
                                M.w.ac(cG2);
                            }
                        } else {
                            char cG3 = M.l.g(sym(), i2, i5);
                            if (Character.isLetter(cG3)) {
                                M.w.ac(cG3);
                            }
                        }
                    }
                }
            } else if (i == 2) {
                this.i1 = i2;
                this.j1 = i3;
            }
        }
        return SHF;
    }

    private void flk(byte b) {
        fk(2, this.te.x1, this.te.y1);
        int i = this.edj;
        if (zxc(this.edi)) {
            i--;
        }
        if (i < 0 || this.edi < 0) {
            return;
        }
        char cG = M.l.g(b, this.edi, i);
        int i2 = cG >> '\b';
        if (i2 != 248) {
            if (i2 == 230) {
                cG = M.l.gxk(cG)[1];
            }
            if (this.sm) {
                M.i.fc();
                M.w.ac(cG);
                p();
            } else {
                M.w.cc();
                M.w.ac(cG);
                p();
            }
        } else if (cG != 63550 && cG != 63551) {
            ed(false, cG, 0);
        }
        this.te.rs();
    }

    /* JADX WARN: Code restructure failed: missing block: B:28:0x0078, code lost:
    
        if (r2 != (-1)) goto L29;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private boolean flk() {
        /*
            Method dump skipped, instruction units count: 227
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: kl.ime.oh.K.flk():boolean");
    }

    private float getHwPanelH() {
        float expandedBottomRowTop = GOKSettingsUI.getExpandedBottomRowTop(kh(), 41, nr());
        float f = this.h;
        if (f > 0.0f) {
            expandedBottomRowTop = Math.min(f, expandedBottomRowTop);
        }
        return Math.max(1.0f, expandedBottomRowTop);
    }

    private String gk() {
        return M.i.getResources().getStringArray(R.array.gi)[this.gk];
    }

    private String gs(int i, int i2) {
        return M.i.bk[(i * 4) + 6 + i2];
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean gs(int i) {
        if (M.w.ns != 0) {
            return false;
        }
        M.w.cs();
        int i2 = (int) (this.w / 8.0f);
        int iDr = this.te.dr(i2 * i2, null);
        if (iDr == -1) {
            return false;
        }
        String strGs = gs(i, iDr);
        if (strGs.length() <= 0) {
            return false;
        }
        gs(strGs);
        return true;
    }

    private char[] gt9(int i, int i2) {
        if (!M.l.koN()) {
            i--;
        }
        if (i < 0) {
            i = 0;
        }
        String strT9 = M.l.t9((i * 5) + i2);
        this.oldT9[0] = this.abc2 ? UR.c14 : UR.c4d;
        int length = strT9.length();
        int i3 = 1;
        while (true) {
            char[] cArr = this.oldT9;
            if (i3 >= cArr.length) {
                return cArr;
            }
            int i4 = i3 - 1;
            cArr[i3] = i4 < length ? strT9.charAt(i4) : ' ';
            i3++;
        }
    }

    private int h1r() {
        if (M.l.t33() && this.st <= 1) {
            return 1;
        }
        if (M.l.hw || M.l.rn1(this.st, 0) >= 1) {
            return 0;
        }
        if (M.l.rn1(this.st, 1) < 1) {
            return M.l.rn1(this.st, 2) < 1 ? 3 : 2;
        }
        return 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean hit() {
        return this.ks.hit(this.r) || this.r.contains((float) this.te.x1, (float) this.te.y1) || (this.r.contains((float) this.te.x2, (float) this.te.y2) && (this.meta & 4) == 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean hw1() {
        return M.l.hw() && (this.meta & 2) == 0 && this.st == 0 && !M.c.moved;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean i4a(char[] cArr) {
        return cArr != null && cArr[0] == 250 && cArr[1] == ' ';
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private int kc(char c) {
        if (c == 7) {
            return 66;
        }
        switch (c) {
            case Suggest.APPROX_MAX_WORD_LENGTH /* 32 */:
                return 62;
            case '!':
                this.sel = true;
                return 8;
            case '\"':
                this.sel = true;
                return 75;
            case '#':
                this.sel = true;
                return 10;
            case '$':
                this.sel = true;
                return 11;
            case '%':
                this.sel = true;
                return 12;
            case '&':
                this.sel = true;
                return 14;
            case '\'':
                return 75;
            case '(':
                this.sel = true;
                return 16;
            case ')':
                this.sel = true;
                return 7;
            case '*':
                this.sel = true;
                return 15;
            case '+':
                this.sel = true;
                return 70;
            case ',':
                return 55;
            case '-':
                return 69;
            case '.':
                return 56;
            case '/':
                return 76;
            default:
                switch (c) {
                    case ':':
                        this.sel = true;
                    case ';':
                        return 74;
                    case '<':
                        this.sel = true;
                        return 55;
                    case '=':
                        return 70;
                    case '>':
                        this.sel = true;
                        return 56;
                    case '?':
                        this.sel = true;
                        return 76;
                    case '@':
                        this.sel = true;
                        return 9;
                    default:
                        switch (c) {
                            case '[':
                                return 71;
                            case '\\':
                                return 73;
                            case ']':
                                return 72;
                            case '^':
                                this.sel = true;
                                return 13;
                            case '_':
                                this.sel = true;
                                return 69;
                            case '`':
                                return 68;
                            default:
                                switch (c) {
                                    case '{':
                                        this.sel = true;
                                        return 71;
                                    case '|':
                                        this.sel = true;
                                        return 73;
                                    case '}':
                                        this.sel = true;
                                        return 72;
                                    case '~':
                                        this.sel = true;
                                        return 68;
                                    default:
                                        char lowerCase = Character.toLowerCase(c);
                                        if (UR.abc(lowerCase)) {
                                            return lowerCase - 'D';
                                        }
                                        if (UR.n(lowerCase)) {
                                            return lowerCase - ')';
                                        }
                                        return 0;
                                }
                        }
                }
                break;
        }
    }

    static Intent l(Context context, Class cls) {
        Intent intent = new Intent();
        intent.setClass(context, cls);
        intent.setFlags(268435456);
        return intent;
    }

    static int lc(char[] cArr) {
        char c;
        int iTl;
        int length = cArr.length;
        if (length < 3) {
            return X.en;
        }
        int iTl2 = tl(cArr[1]) | (tl(cArr[2]) << 8);
        if (length > 5 && cArr[3] == '_') {
            iTl = (tu(cArr[5]) << 24) | (tu(cArr[4]) << 16);
        } else {
            if (length <= 3 || (c = cArr[3]) == ' ') {
                return iTl2;
            }
            iTl = tl(c) << 16;
        }
        return iTl2 | iTl;
    }

    private void lck() {
        boolean z = !this.lck;
        this.lck = z;
        if (!z) {
            this.caps = false;
        }
        sl();
        this.sel = false;
        M.i.p();
        ra();
    }

    private void ll(int i, int i2) {
        int i3;
        this.hl = null;
        this.lck = false;
        if (i == 0) {
            if (i2 == 0) {
                M.lc.m();
            } else if (i2 == 1) {
                M.i.oi();
            } else if (i2 == 2) {
                M.l.m();
            }
        } else if (i2 >= 2) {
            M.l.s(i != 4 ? 5 - i : 1);
        } else {
            if (i == 4) {
                i3 = 1 - i2;
            } else {
                i3 = i2 == 0 ? 5 - i : i + 4;
            }
            if (i3 != 0) {
                M.lc.s(i3);
            } else {
                M.w.ac(32);
                s1k();
            }
        }
        iv();
    }

    static void ls(Context context) {
        M.v.d();
        M.i.requestHideSelf(0);
        M.sa(context, l(context, M.class), null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public void m1d(int i, int i2) {
        int i3 = 0;
        boolean z = !M.w.ns() && M.w.size() > 0;
        fk(0, i, i2);
        iv();
        char cLcb = M.w.lcb();
        this.m1d = cLcb;
        switch (cLcb) {
            case 1:
            case 63518:
                if (this.ck == null && this.st != 8) {
                    shf();
                }
                break;
            case 2:
            case 63525:
                i3 = 7;
                break;
            case 3:
            case 63535:
                st(TOOL);
                this.lck = false;
                i3 = 5;
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
            case 63519:
                i3 = 8;
                break;
            case Suggest.APPROX_MAX_WORD_LENGTH /* 32 */:
                i3 = 6;
                break;
            case ',':
            case '.':
            case '@':
            case 1548:
            case 1748:
            case 3851:
            case 3853:
            case 8204:
            case 8205:
            case 12289:
            case 12290:
            case 65377:
                i3 = 5;
                break;
            default:
                if (z && !M.c.moved) {
                    if ("ZPY".indexOf(M.l.zt) != -1) {
                        M.w.cc();
                        char cLc = M.w.lc();
                        if (cLc != 175 && cLc != 711 && cLc != 729 && cLc != 714 && cLc != 715 && !UR.n(cLc)) {
                            M.w.ms();
                        }
                        fk(0, i, i2);
                        M.w.tn(0);
                    }
                    if ((((M.i.isas || !this.asw) && M.l.zt == -1) || M.lc.nsp1() || M.lc.cj()) && this.st <= 1) {
                        m1dc(i, i2);
                    }
                } else if (M.lc.l(X.ip)) {
                    m1dc(i, i2);
                }
                i3 = 5;
                break;
        }
        if (S.s.snd > 0.0f) {
            M.i.sef(i3, S.s.snd);
        }
        S.s.vb();
    }

    private void m1dc(int i, int i2) {
        M.i.prw(M.c.df());
        M.i.fc2();
        M.w.rs();
        fk(0, i, i2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void m2d(int i, int i2) {
        char c = this.m1d;
        this.m1d = (char) 0;
        if (c != 0) {
            if (c == 63518 || c == 63525) {
                M.w.cc();
            } else {
                M.w.n();
                if (!this.lck) {
                    st(N);
                }
            }
        }
        this.te.x2 = i;
        this.te.y2 = i2;
        fk(0, i, i2);
        iv();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:30:0x0053  */
    /* JADX WARN: Code duplicated, block: B:63:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:65:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:66:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:67:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:69:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:70:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:75:0x00d3  */
    public boolean moved(char c, int i) {
        byte bSym;
        byte b;
        if (this.te.t.mt) {
            return false;
        }
        M.c.up();
        if (this.ck == null) {
            this.stk = false;
        }
        M.c.mrs1();
        byte b2 = 8;
        if (this.ck != null) {
            bSym = N;
        } else {
            int i2 = c >> '\b';
            if (i2 == 228) {
                bSym = this.st == 1 ? FNS : FN;
            } else if (i2 != 231) {
                switch (i2) {
                    case 245:
                        bSym = this.st != 1 ? (byte) 3 : ALTS;
                        break;
                    case 246:
                        bSym = sym();
                        break;
                    case 247:
                        bSym = this.st != 1 ? NUM : (byte) 7;
                        break;
                    default:
                        bSym = N;
                        break;
                }
            } else {
                bSym = 8;
            }
        }
        if (c == 1) {
            this.au = false;
            if (this.ck == null || this.te.t.lp) {
                this.sl = true;
            }
            b2 = bSym;
        } else if (c == 2) {
            if (this.ck == null) {
                M.c.rs();
            } else {
                b2 = bSym;
            }
        } else if (c == 5) {
            b2 = TOOL;
        } else if (c == 7) {
            if (this.el) {
                M.c.mrs1();
                M.l.ie();
                b2 = EMJ;
            } else {
                b2 = bSym;
            }
        } else if (c == ' ' || c == 63522) {
            if ((this.scm1 == 1 || (b = this.st) == 8 || b == 8) && i != 2004318071) {
                scm();
                return false;
            }
            this.lck = false;
            b2 = LL;
        } else {
            if (c != 63525) {
                if (c == 63531) {
                    b2 = TOOL;
                } else if (c != 63576) {
                    switch (c) {
                        case 63518:
                            this.au = false;
                            if (this.ck == null) {
                                this.sl = true;
                            } else {
                                this.sl = true;
                            }
                            break;
                        case 63519:
                            if (this.el) {
                                M.c.mrs1();
                                M.l.ie();
                                b2 = EMJ;
                            }
                            break;
                    }
                } else {
                    int iDr = this.te.dr(0, null);
                    if (iDr == 0 || iDr == 2) {
                        scm();
                        return false;
                    }
                }
            } else if (this.ck == null) {
                M.c.rs();
            }
            b2 = bSym;
        }
        if (b2 != 0) {
            if (i < this.th) {
                return false;
            }
            if (this.sa || i == 2004318071 || b2 == 11 || b2 == 13) {
                this.sl = true;
                st(b2);
            }
        }
        char[] cArr = this.ck;
        if (cArr == null || cArr[0] == 229) {
            this.meta |= 2;
        } else {
            this.meta |= 4;
        }
        iv();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int nr() {
        if (this.st > 12) {
            return 5;
        }
        return M.l.nr(this.st);
    }

    static int num(char[] cArr) {
        return ((cArr[1] - '0') * 10) + (cArr[2] - '0');
    }

    private void p4d() {
        char[] cArr = this.ck;
        int length = cArr.length;
        if (i4a(cArr)) {
            if (this.d4a != 0) {
                M.w.ac(this.d4a);
                return;
            }
            return;
        }
        int[] iArr = {2, 1};
        int i = 1;
        while (i < length) {
            char[] cArr2 = this.ck;
            int i2 = (cArr2[0] != 243 || i >= 3) ? i : iArr[i - 1];
            char upperCase = cArr2[i2];
            if (i2 == 1 && upperCase == ' ') {
                break;
            }
            if (this.st == 1) {
                upperCase = Character.toUpperCase(upperCase);
            }
            if (upperCase != ' ') {
                M.w.ac(upperCase);
            }
            i++;
        }
        if (length == 1) {
            this.ck = null;
        } else {
            W w = M.w;
            w.ml = (byte) (w.ml + SHF);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean pf(int i) {
        int iDr = this.te.dr(this.th9 * i, this.ck);
        char[] cArr = this.ck;
        boolean z = cArr[0] == 243;
        if (iDr != -1) {
            if (z) {
                iDr = new int[]{-1, 2, 1, 3, 4, 5, 6, 7}[iDr];
            }
            int length = cArr.length - 2;
            char c = cArr[length > 0 ? (iDr % length) + 2 : 1];
            this.ckc = c;
            if (c == ' ') {
                this.ckc = cArr[z ? (char) 2 : (char) 1];
            }
            M.w.df1(this.ckc);
            s1k();
            this.d4a = (char) 0;
        } else {
            if (z && i == 2) {
                byte[] bArr = {ALTS, 5, SHF};
                byte[] bArr2 = {SHF, 3, 5};
                if (!z) {
                    bArr = bArr2;
                }
                char c2 = cArr[bArr[0]];
                this.ckc = c2;
                if (c2 == ' ') {
                    this.ckc = cArr[bArr[1]];
                }
                if (this.ckc == ' ') {
                    this.ckc = cArr[bArr[2]];
                }
                if (this.ckc != ' ') {
                    M.w.df(this.ckc);
                    s1k();
                    return true;
                }
            }
            char c3 = this.d4a;
            if (c3 == 0) {
                c3 = cArr[z ? (char) 2 : (char) 1];
            }
            this.ckc = c3;
            if (c3 != ' ') {
                M.w.df(this.ckc);
                s1k();
                if (this.d4a != 0) {
                    this.te.t.dr();
                }
            }
        }
        return true;
    }

    private void pmc(String str) {
        int length = str.length();
        M.w.cc();
        M.i.ous(d);
        if (length == 1) {
            M.w.ac(str.charAt(0));
            p();
            return;
        }
        boolean z = M.i.ap;
        boolean z2 = M.i.ac;
        this.eMC = true;
        I i = M.i;
        M.i.ac = false;
        i.ap = false;
        for (int i2 = 0; i2 < length; i2++) {
            M.w.ac(str.charAt(i2));
            p();
            I.slp();
        }
        M.i.ap = z;
        M.i.ac = z2;
        this.eMC = false;
        M.i.p();
    }

    private int rn(byte b, int i) {
        return M.l.rn(b, i) + (zxc(i) ? 2 : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int rn(int i) {
        if (this.st == 13) {
            return 4;
        }
        if (M.l.r1 != null) {
            return M.c.moved ? this.d1.slr.length : M.l.rn1(this.st, i);
        }
        if (i + 1 >= 5) {
            float[] fArr = this.brw;
            return fArr == null ? M.l.br.length : fArr.length;
        }
        if (t9()) {
            return 5;
        }
        return rn(this.st, i);
    }

    private void rs() {
        M.v.ad(M.i.gs(R.string.rs), M.i.gs(R.string.rs), M.i.gs(android.R.string.no), null, M.i.gs(R.string.rus), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.K.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (i != -1) {
                    return;
                }
                M.i.t.ex();
            }
        }, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void s1k() {
        p();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void s2k() {
        this.edj = -1;
        this.edi = -1;
        fk(2, this.te.x2, this.te.y2);
        if (this.st <= 12) {
            M.w.cc();
            if (!this.ts.t) {
                fk(0, this.te.x2, this.te.y2);
                if (this.edi > -1) {
                    p();
                }
            } else if (!flk()) {
                fk(0, this.te.x2, this.te.y2);
                if (this.sm) {
                    this.ts.a();
                    M.w.nr();
                    M.w.tht();
                    M.i.p(this);
                } else {
                    p();
                }
            } else if (this.si) {
                M.i.del2();
            }
        } else {
            fk(0, this.te.x2, this.te.y2);
            M.w.cc();
        }
        ra();
        iv();
    }

    private void sa() {
        M.i.sa();
    }

    private void sa(String str, String str2) {
        Intent intent = new Intent();
        intent.setClassName(str, str + "." + str2);
        intent.setFlags(268435456);
        M.i.startActivity(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scm() {
        this.te.t.c(0);
        this.te.t.lp = false;
        this.scm = SCM.gi();
        M.i.fc();
    }

    private void sdu(int i) {
        if (this.st > 5) {
            M.w.n();
            M.i.p(this);
            return;
        }
        M.w.cc();
        I i2 = M.i;
        boolean z = true;
        if ((this.au || this.st != 1) && !this.sel) {
            z = false;
        }
        i2.ssdu(z, i);
    }

    private void sel() {
        this.te.rs();
        this.sel = !this.sel;
        this.lck = true;
    }

    private void shf() {
        switch (this.st) {
            case 1:
                st(N);
                break;
            case 2:
                st((byte) 5);
                break;
            case 3:
                st(ALTS);
                break;
            case 4:
                st((byte) 3);
                break;
            case 5:
                st((byte) 2);
                break;
            case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                st((byte) 7);
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                st(NUM);
                break;
            case 8:
            default:
                st(SHF);
                L l = M.l;
                if (L.s == L.sJa) {
                    this.lck = true;
                    this.meta = 1;
                }
                break;
            case 9:
                st(FNS);
                break;
            case 10:
                st(FN);
                break;
        }
    }

    private int ski(int[] iArr) {
        int i = iArr[0];
        int i2 = iArr[1];
        int i3 = iArr[2];
        if (zxc(i)) {
            if (i2 == 0) {
                if (!this.skb) {
                    return 1;
                }
            } else if (i2 != i3 - 1) {
                iArr[1] = iArr[1] - 1;
            } else if (!this.skb) {
                return 2;
            }
        } else if (i == 4) {
            return brm(i2);
        }
        return -1;
    }

    private void st(byte b) {
        if (b != 6) {
            CalcEngine.onLeftNumLayout();
        }
        this.au = false;
        if (this.st != b) {
            this.sel = false;
            this.st = b;
            this.d1.nrd = true;
        }
        this.kh = kh1();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public byte sym() {
        return (this.st != 1 || this.au) ? (byte) 2 : (byte) 5;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean t9() {
        return M.l.t9() && this.st <= 1;
    }

    private String tg(boolean z, String str) {
        StringBuilder sb = new StringBuilder();
        sb.append(z ? "★" : "✩");
        sb.append(str);
        return sb.toString();
    }

    private static int tl(char c) {
        return Character.toLowerCase(c);
    }

    private void tool(int i, int i2) {
        switch ((i * rn(0)) + i2) {
            case ModernKit.THEME_GBOARD_LIGHT /* 0 */:
                M.v.abt(M.i);
                break;
            case 1:
                rs();
                break;
            case 2:
                ls(M.i);
                break;
            case 3:
                M.i.fs();
                break;
            case 4:
                CalcEngine.open();
                break;
            case 5:
                M.sa(M.fi());
                break;
            case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                if (M.lc.l(X.vi)) {
                    M.v.vd();
                } else if (M.l.zt == -1) {
                    M.v.pd();
                } else if (M.l.zt == 67 || M.l.zt == 87) {
                    M.v.cj();
                } else {
                    M.v.zhpyd();
                }
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                if (M.lc.l(X.ko)) {
                    Ko.h = !Ko.h;
                    S.s.s();
                    M.i.p();
                } else if (M.lc.l(X.my)) {
                    M.i.tz();
                    iv();
                } else if (M.lc.zt() == -1) {
                    M.v.ad();
                } else {
                    M.v.hd();
                }
                break;
            case 8:
                if (!M.i.ho) {
                    gk(7);
                } else {
                    M.v.ho();
                }
                break;
            case 9:
                if (!M.l.t9()) {
                    if (M.dm.widthPixels > this.h * 2.0f && M.v.mM == 0) {
                        M.v.ts();
                    } else {
                        st(FN);
                        this.lck = true;
                    }
                    break;
                }
                break;
            case 10:
                st((byte) 8);
                this.lck = true;
                break;
            case 11:
                M.l.ie();
                st(EMJ);
                this.lck = true;
                M.k.sl();
                break;
            case 12:
                cb();
                break;
            case 13:
                at();
                break;
            case 14:
                M.v.td(M.i.ud.nss, M.i.ud.nse);
                break;
            case 15:
                GOKSettingsUI.toggleInvisibleMode();
                break;
            case 16:
                gk(this.gk);
                break;
            case 17:
                vo();
                break;
            case 18:
                ws();
                break;
            case 19:
                M.v.d();
                M.i.requestHideSelf(0);
                break;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tr(final CharSequence charSequence, DialogInterface.OnDismissListener onDismissListener, View view, AlertDialog.Builder builder, final IESet iESet) {
        V v = M.v;
        V.ad(M.i.gs(R.string.trc), M.i.gs(android.R.string.yes), M.i.gs(android.R.string.no), null, charSequence, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.K.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                IESet iESet2 = iESet;
                if (iESet2 != null) {
                    iESet2.finish();
                }
                if (i != -1) {
                    return;
                }
                M.i.tr(charSequence);
            }
        }, onDismissListener, builder, view);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String tt(int i, int i2) {
        switch ((i * rn(0)) + i2) {
            case ModernKit.THEME_GBOARD_LIGHT /* 0 */:
                return M.i.gs(R.string.abt);
            case 1:
                return M.i.gs(R.string.rs);
            case 2:
                return M.i.gs(R.string.sts);
            case 3:
                return M.i.gs(R.string.fs);
            case 4:
                return "Calculator";
            case 5:
                return M.l.f8s((char) 63641);
            case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                if (M.lc.l(X.vi)) {
                    return "Telex|VNI";
                }
                if (M.l.zt == -1) {
                    return M.i.gs(R.string.tp);
                }
                if (M.l.zt == 67 || M.l.zt == 87) {
                    return "選 項";
                }
                return "PYZ".indexOf(M.l.zt) != -1 ? mh : M.N;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                if (M.lc.l(X.my)) {
                    return M.i.zw ? "Unicode" : "Zawgyi";
                }
                if (M.lc.l(X.ko)) {
                    return Ko.h ? "한 글" : "한(漢)";
                }
                return M.lc.zt() != -1 ? "漢 汉" : M.i.gs(R.string.au);
            case 8:
                return M.i.ho ? "Tricks🐣" : "123";
            case 9:
                if (M.l.t9()) {
                    return "2ABC";
                }
                return (((float) M.dm.widthPixels) <= this.h * 2.0f || M.v.mM != 0) ? "Fn" : M.i.gs(R.string.spl);
            case 10:
                return "←↑→";
            case 11:
                return "Emoji🐰";
            case 12:
                return (M.i.cm == null || M.i.cm.sz <= 0) ? M.N : M.i.gs(R.string.cb);
            case 13:
                return M.i.gs(R.string.at);
            case 14:
                return M.i.gs(R.string.tt);
            case 15:
                return "🫥 Invisible";
            case 16:
                return gk();
            case 17:
                return M.l.f8s((char) 63524);
            case 18:
                return M.l.f8s((char) 63536);
            case 19:
                return M.l.f8s((char) 63541);
            default:
                return null;
        }
    }

    private static int tu(char c) {
        return Character.toUpperCase(c);
    }

    private void vo() {
        try {
            if (this.vrt == null) {
                this.vrt = new VoiceRecognitionTrigger(M.i);
            }
            if (this.vrt.isInstalled()) {
                this.vrt.startVoiceRecognition();
                return;
            }
            VO.pn = M.i.pn;
            M.v.hb();
            l(M.i, VO.class);
        } catch (Throwable th) {
            M.l(th);
        }
    }

    private void ws() {
        CharSequence charSequenceGac = M.w.size() > 0 ? M.w.gac() : sa1(M.i.ud.nss, M.i.ud.nse);
        if (charSequenceGac == null) {
            charSequenceGac = "Multiling O Keyboard";
        }
        try {
            M.sa(M.ws(URLEncoder.encode(charSequenceGac.toString().trim(), "UTF-8")));
        } catch (UnsupportedEncodingException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean zxc(int i) {
        byte b;
        return M.l.r1 == null && (b = this.st) <= 1 && b != 11 && !M.l.zy() && i == M.l.sd;
    }

    public void as() {
        st(SHF);
        this.stk = true;
        this.au = true;
        iv();
    }

    public void at() {
        Intent intent = new Intent();
        intent.addCategory("android.intent.category.LAUNCHER");
        intent.setClassName("klye.usertext", "klye.usertext.NotesList");
        if (M.sa(M.i, intent, M.i.gs(R.string.era))) {
            return;
        }
        if (this.hlat == null) {
            this.hlat = ds(R.string.at);
        }
        this.hl = this.hlat;
        iv();
    }

    public int brh() {
        return GOKSettingsUI.getExpandedBottomRowHeight(this.h, this.kh, this.th1, nr(), M.v.brh);
    }

    public boolean bu() {
        return this.meta != 0;
    }

    public void cmr() {
        M.sa(M.i.getPackageManager().getLaunchIntentForPackage("com.google.android.GoogleCamera"));
    }

    void csr() {
        this.csr = false;
        String strGs = gs(0, 0);
        if (strGs.length() > 0) {
            this.csr = strGs.charAt(0) == 63576;
        }
    }

    public void d1(Canvas canvas, int i) {
        this.ss = null;
        this.d1.c = canvas;
        this.d1.oy = i;
        this.d1.d();
    }

    public void drr(Canvas canvas, int i, int i2, int i3, int i4, Paint paint) {
        this.r.left = i;
        this.r.top = i2;
        this.r.right = i3;
        this.r.bottom = i4;
        drr(canvas, this.r, paint);
    }

    public void drr(Canvas canvas, RectF rectF, Paint paint) {
        float f = (this.rx * (M.v.mH + this.w)) / 950.0f;
        canvas.drawRoundRect(rectF, f, f, paint);
    }

    String ds(String str) {
        return "\u200b↓ " + M.i.gs(R.string.pi) + " ↓\n" + str;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:153:0x02f7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:154:0x02f9 A[RETURN] */
    boolean ed(boolean z, char c, int i) {
        boolean zS1 = s1();
        if (c == 0) {
            return false;
        }
        if (c == 1) {
            if (z) {
                return false;
            }
        } else if (c == 63510) {
            st(this.st == 1 ? FNS : FN);
            this.lck = true;
        } else if (c != 63578) {
            if (c != 63581) {
                switch (c) {
                    case 63500:
                        if (z) {
                            return false;
                        }
                        M.i.fc();
                        this.c1 = M.lc.abc();
                        ulck();
                        break;
                    case 63501:
                        if (z) {
                            return false;
                        }
                        M.i.fc();
                        this.a1 = M.lc.abc();
                        ulck();
                        break;
                    case 63502:
                        if (z) {
                            return false;
                        }
                        sdu(zS1, 111);
                        break;
                    case 63503:
                        sdu(zS1, 61);
                        break;
                    case 63504:
                        if (z) {
                            return false;
                        }
                        sdu(zS1, 122);
                        break;
                    case 63505:
                        if (z) {
                            return false;
                        }
                        sdu(zS1, 123);
                        break;
                    case 63506:
                        sdu(zS1, 92);
                        break;
                    case 63507:
                        sdu(zS1, 93);
                        break;
                    default:
                        switch (c) {
                            case 63513:
                                if (z) {
                                    return false;
                                }
                                sdu(zS1, 112);
                                break;
                            case 63514:
                                if (z) {
                                    return false;
                                }
                                M.i.cp();
                                break;
                            case 63515:
                                if (z) {
                                    return false;
                                }
                                M.i.paste();
                                break;
                            case 63516:
                                if (z) {
                                    return false;
                                }
                                M.i.cut();
                                break;
                            case 63517:
                                if (z) {
                                    return false;
                                }
                                M.i.sa1();
                                break;
                            case 63518:
                                if (z) {
                                    return false;
                                }
                                break;
                            case 63519:
                                if (!this.lck && (zS1 || this.a1 || this.c1)) {
                                    sdu(zS1, i);
                                } else {
                                    if (z) {
                                        return false;
                                    }
                                    M.i.etr();
                                    M.w.fg();
                                }
                                break;
                            case 63520:
                                M.i.dw();
                                this.te.to1 = TE.rt << 1;
                                this.te.t.dr();
                                break;
                            default:
                                switch (c) {
                                    case 63522:
                                        if (z) {
                                            return false;
                                        }
                                        if (M.c.cm != null) {
                                            M.c.cm.rs();
                                        } else {
                                            M.i.cmw(' ');
                                        }
                                        break;
                                    case 63523:
                                        ra();
                                        boolean z2 = !this.lck;
                                        this.lck = z2;
                                        this.caps = z2;
                                        st(z2 ? (byte) 1 : (byte) 0);
                                        this.sel = false;
                                        break;
                                    case 63524:
                                        if (z) {
                                            return false;
                                        }
                                        M.k.vo();
                                        break;
                                    case 63525:
                                        if (this.a1 || this.c1) {
                                            sdu(zS1, i);
                                        } else {
                                            M.i.sdel();
                                            this.te.t.dr();
                                        }
                                        break;
                                    case 63526:
                                    case 63527:
                                    case 63528:
                                    case 63529:
                                    case 63530:
                                        if (z) {
                                            return false;
                                        }
                                        tr(c - 63526, M.i.ud.nss, M.i.ud.nse);
                                        break;
                                    case 63531:
                                        if (z) {
                                            return false;
                                        }
                                        lck();
                                        break;
                                    case 63532:
                                        M.i.ud.ud();
                                        break;
                                    case 63533:
                                        M.i.ud.rd();
                                        break;
                                    case 63534:
                                        cb();
                                        break;
                                    case 63535:
                                        break;
                                    case 63536:
                                        ws();
                                        break;
                                    case 63537:
                                        M.i.ous(2);
                                        sdu(zS1, 21);
                                        break;
                                    case 63538:
                                        sdu(zS1, 22);
                                        break;
                                    case 63539:
                                        sdu(zS1, 19);
                                        break;
                                    case 63540:
                                        sdu(zS1, 20);
                                        break;
                                    case 63541:
                                        if (!M.i.hko) {
                                            M.v.t();
                                        } else {
                                            M.i.tg();
                                        }
                                        break;
                                    case 63542:
                                        st(this.st == 1 ? (byte) 7 : NUM);
                                        this.lck = true;
                                        break;
                                    case 63543:
                                        st(sym());
                                        this.lck = true;
                                        break;
                                    case 63544:
                                        st(this.st == 1 ? ALTS : (byte) 3);
                                        this.lck = true;
                                        break;
                                    case 63545:
                                        st((byte) 8);
                                        this.lck = true;
                                        break;
                                    case 63546:
                                        M.l.ie();
                                        st(EMJ);
                                        this.lck = true;
                                        break;
                                    default:
                                        switch (c) {
                                            case 63549:
                                                M.i.cm(M.info());
                                                break;
                                            case 63550:
                                                flk(SHF);
                                                break;
                                            case 63551:
                                                flk(this.st1 == 1 ? (byte) 5 : (byte) 2);
                                                break;
                                            case 63552:
                                                M.i.oi();
                                                break;
                                            case 63553:
                                                M.lc.m();
                                                break;
                                            case 63554:
                                                M.l.m();
                                                break;
                                            case 63555:
                                                this.na = SHF;
                                                st(LL);
                                                break;
                                            case 63556:
                                                M.i.ac = !M.i.ac;
                                                break;
                                            case 63557:
                                                M.i.fc();
                                                M.i.p = !M.i.p;
                                                S.s.s(S.s.kip(), M.i.p);
                                                if (M.i.p) {
                                                    S.s.s("I.P", true);
                                                }
                                                M.i.osi1();
                                                break;
                                            case 63558:
                                                M.i.aA = !M.i.aA;
                                                break;
                                            case 63559:
                                                M.i.ap = !M.i.ap;
                                                break;
                                            case 63560:
                                                M.i.ps = !M.i.ps;
                                                break;
                                            case 63561:
                                                M.i.mcw(1);
                                                break;
                                            case 63562:
                                                M.i.mcw(-1);
                                                break;
                                            case 63563:
                                                if (!z) {
                                                    M.v.skc();
                                                }
                                                break;
                                            case 63564:
                                                if (!z) {
                                                    M.l.pcd();
                                                }
                                                break;
                                            case 63565:
                                                if (z) {
                                                    return false;
                                                }
                                                M.i.sw();
                                                break;
                                            default:
                                                switch (c) {
                                                    case 63574:
                                                        I.slp(50L);
                                                        break;
                                                    case 63575:
                                                        sv(M.i.ud.nss, M.i.ud.nse);
                                                        break;
                                                    default:
                                                        if (i == 0) {
                                                            return false;
                                                        }
                                                        M.i.sdu(zS1, this.c1, this.a1, i);
                                                        this.c1 = false;
                                                        this.a1 = false;
                                                        break;
                                                }
                                                break;
                                        }
                                        break;
                                }
                                break;
                        }
                        break;
                }
            } else {
                if (z) {
                    return false;
                }
                M.sa(M.fi());
            }
        } else if (!z) {
            this.mt.b();
        }
        return true;
    }

    void gk(int i) {
        switch (i) {
            case ModernKit.THEME_GBOARD_LIGHT /* 0 */:
                if (!this.sa) {
                    st(TOOL);
                } else {
                    st(N);
                }
                break;
            case 1:
                M.i.tg();
                break;
            case 2:
                if (!Old.g233()) {
                    vo();
                }
                break;
            case 3:
                M.i.fs();
                break;
            case 4:
                st((byte) 8);
                this.lck = true;
                break;
            case 5:
                ls(M.i);
                break;
            case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                M.lc.s(1);
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                st(NUM);
                this.lck = true;
                M.v.iv();
                break;
            case 8:
                st(SHF);
                this.lck = true;
                break;
            case 9:
                shf();
                this.stk = true;
                break;
        }
        this.te.rs();
    }

    void gs(String str) {
        if (this.sm1) {
            M.w.rs();
        }
        M.i.ous(1);
        this.gc = str.charAt(0);
        iv();
        M.w.ac(this.gc);
        p();
    }

    void hl() {
        this.hl = this.g1;
    }

    void hl2() {
        this.hl = this.g1;
    }

    void hw() {
        M.l.rk = false;
        if (M.h == null) {
            M.h = new H();
            M.h.setV();
        }
        this.kh = kh1();
        M.h.onSizeChanged((int) this.w, (int) getHwPanelH(), 0, 0);
        if (UR.fw(M.i.pc)) {
            try {
                M.h.sb(M.i.pc);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        iv();
    }

    public void iv() {
        M.v.iv();
    }

    public float kh() {
        return this.kh;
    }

    float kh1() {
        if (this.h == 0.0f) {
            return 0.0f;
        }
        float fNr = nr();
        float f = this.h / fNr;
        float f2 = fNr - 1.0f;
        return (((f - (((this.th1 + 10) * f) / 50.0f)) / f2) + f) - ((f * ((((M.v != null ? M.v.brh : 0.0f) + 30.0f) / 70.0f) - 1.0f)) / f2);
    }

    public boolean l() {
        return this.ls || this.w > this.h * 2.0f;
    }

    boolean ll(char c) {
        int iNum;
        int i = c >> '\b';
        if (i == 227) {
            int i2 = M.i.ud.nss;
            int i3 = M.i.ud.nse;
            CharSequence charSequenceSa1 = sa1(i2, i3);
            if (charSequenceSa1 != null) {
                StringBuilder sbGsb = M.gsb();
                TT.tt(c, charSequenceSa1, sbGsb);
                TT.sd(sbGsb, i2, i3);
            }
            return true;
        }
        if (i == 233) {
            char[] cArrGemj = M.l.gemj(c);
            if (cArrGemj.length > 2 && UR.n(cArrGemj[1])) {
                emj(num(cArrGemj));
            }
            M.w.cc();
            return true;
        }
        if (i == 244) {
            pmc(M.l.gmc(c));
            return true;
        }
        if (i == 249) {
            pmc(M.l.f9(c));
            return true;
        }
        switch (i) {
            case 239:
                String strGsc = M.l.gsc(c);
                String strGsc2 = M.l.gsc2(c);
                if (strGsc == strGsc2) {
                    M.sa(M.i.getPackageManager().getLaunchIntentForPackage(M.l.gsc(c)));
                } else {
                    sa(strGsc, strGsc2);
                }
                return true;
            case 240:
                char[] cArrGlo = M.l.glo(c);
                if (cArrGlo.length > 2 && UR.n(cArrGlo[1]) && (iNum = num(cArrGlo)) != 0) {
                    M.l.s(iNum);
                }
                M.w.cc();
                return true;
            case 241:
                char[] cArrGlg = M.l.glg(c);
                if (cArrGlg.length > 2) {
                    if (UR.n(cArrGlg[1])) {
                        int iNum2 = num(cArrGlg);
                        if (iNum2 != 0) {
                            M.lc.s(iNum2);
                            if (!M.v.is()) {
                                M.noti(M.i, M.lc.dn(), null, false);
                            }
                        }
                    } else {
                        M.lc.snl(lc(cArrGlg));
                    }
                }
                M.w.cc();
                return true;
            default:
                return false;
        }
    }

    public boolean mv() {
        return (this.meta & 2) != 0;
    }

    public boolean num() {
        byte b = this.st;
        return b == 6 || b == 7;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x005f  */
    /* JADX WARN: Code duplicated, block: B:92:0x0154  */
    /* JADX WARN: Code duplicated, block: B:94:0x0158  */
    /* JADX WARN: Code duplicated, block: B:95:0x015a  */
    /* JADX WARN: Code duplicated, block: B:99:0x0162  */
    void p() {
        byte b;
        char cLcb = M.w.lcb();
        boolean z = M.c.moved;
        if (z) {
            if (cLcb == 3 || cLcb == 5) {
                M.c.up();
            } else {
                if (cLcb == ' ') {
                    M.i.skc(' ');
                    M.w.cc();
                    return;
                }
                if (cLcb == '<') {
                    if (!M.c.pp()) {
                        M.c.up();
                        if (!M.w.ns()) {
                            M.w.rs();
                        }
                    }
                    M.w.cc();
                    return;
                }
                if (cLcb == '>') {
                    M.c.np();
                    M.w.cc();
                    return;
                } else if (cLcb == 63531 || cLcb == 63535) {
                    M.c.up();
                }
            }
        }
        if (cLcb != 0) {
            if (cLcb != 1) {
                if (cLcb == 3) {
                    if (!this.sa) {
                        if (this.st == 1) {
                            b = N;
                        } else {
                            b = SHF;
                        }
                        st(b);
                    }
                    if (this.lck) {
                        st(N);
                        ulck();
                    }
                    if (!z && this.meta == 1) {
                        gk(this.gkd);
                        M.w.cc();
                        return;
                    }
                } else if (cLcb != 5) {
                    if (cLcb != 63518) {
                        if (cLcb == 63520) {
                            M.i.dw();
                            this.te.to1 = TE1.rt << 1;
                            M.w.cs();
                            return;
                        }
                        if (cLcb != 63535) {
                            switch (cLcb) {
                                case 63532:
                                    M.i.ud.ud();
                                    M.w.cs();
                                    break;
                                case 63533:
                                    M.i.ud.rd();
                                    M.w.cs();
                                    break;
                                default:
                                    if (!ll(cLcb)) {
                                        int iIf8 = L.if8(cLcb);
                                        String strG = M.l.g(cLcb);
                                        if (strG != null) {
                                            if (strG.length() > 0 || strG.length() == 1) {
                                                cLcb = strG.charAt(0);
                                                if (!ll(cLcb)) {
                                                    M.w.df(cLcb);
                                                    iIf8 = L.if8(cLcb);
                                                }
                                            }
                                        }
                                        if (this.a1 || this.c1 || iIf8 != 0) {
                                            if (iIf8 == 0) {
                                                iIf8 = kc(cLcb);
                                            }
                                            if (iIf8 != 0) {
                                                if (iIf8 == 57) {
                                                    this.a1 = true;
                                                } else if (iIf8 == 67) {
                                                    if (this.a1 || this.c1) {
                                                        ed(false, cLcb, iIf8);
                                                    } else {
                                                        M.w.cc();
                                                        M.w.ac(2);
                                                        M.w.n();
                                                        M.i.p(this);
                                                    }
                                                    break;
                                                } else if (iIf8 == 113) {
                                                    this.c1 = true;
                                                } else if (iIf8 != 119) {
                                                    ed(false, cLcb, iIf8);
                                                } else {
                                                    st(FN);
                                                    this.lck = true;
                                                }
                                            }
                                            M.w.cc();
                                        } else {
                                            M.w.n();
                                            M.i.p(this);
                                        }
                                    } else {
                                        M.w.cc();
                                    }
                                    break;
                            }
                            return;
                        }
                        if (!this.sa) {
                            if (this.st == 1) {
                                b = N;
                            } else {
                                b = SHF;
                            }
                            st(b);
                        }
                        if (this.lck) {
                            st(N);
                            ulck();
                        }
                        if (!z) {
                            gk(this.gkd);
                            M.w.cc();
                            return;
                        }
                    }
                }
                if (this.st != 13) {
                    lck();
                }
                M.w.cc();
                return;
            }
            if (this.eMC) {
                this.sel = true;
            } else if (this.st == 8) {
                sel();
            } else {
                int i = this.meta;
                if ((i & 2) != 0) {
                    shf();
                    this.stk = true;
                    M.w.cc();
                    return;
                } else if ((i & 4) != 0) {
                    shf();
                    iv();
                    return;
                }
            }
            M.w.cc();
            M.i.p();
        }
    }

    protected void pcd() {
        CharSequence text = ((ClipboardManager) M.i.getSystemService("clipboard")).getText();
        if (text != null) {
            tr(text, null, M.v.mPv, new AlertDialog.Builder(M.i), null);
        } else {
            M.i.m(M.i.gs(R.string.ntp));
        }
    }

    public void ra() {
        this.gc = (char) 0;
        TE.T t = this.te.t;
        TE.T t2 = this.te.t;
        this.te.t.lp = false;
        t2.dr = false;
        this.sl = false;
        t.mt = false;
        this.te.t.c(0);
        if (!this.lck) {
            this.caps = false;
            if (!this.stk && (this.st != 1 || !M.i.ela())) {
                st(N);
            }
        }
        this.meta = 0;
        if (M.w.ns()) {
            this.te.rs();
        }
        this.edj = -2;
        this.edi = -2;
        this.kh = kh1();
    }

    void ra1() {
        this.gc = (char) 0;
        TE.T t = this.te.t;
        TE.T t2 = this.te.t;
        this.te.t.lp = false;
        t2.dr = false;
        this.sl = false;
        t.mt = false;
        this.te.t.c(0);
        this.meta = 0;
        if (M.w.ns()) {
            this.te.rs();
        }
        this.edj = -2;
        this.edi = -2;
        this.kh = kh1();
    }

    public void rnl() {
        if (!M.i.ela() || this.au) {
            st();
            this.au = false;
        }
    }

    void rshf() {
        byte b = this.st;
        if (b != 1 || this.lck) {
            return;
        }
        this.caps = false;
        if (this.stk) {
            return;
        }
        if (b == 1 && M.i.ela()) {
            return;
        }
        st(N);
    }

    public boolean s1() {
        if (!this.au) {
            if (this.sel) {
                return true;
            }
            if (this.st == 1 && !this.caps) {
                return true;
            }
        }
        return false;
    }

    void sa(String str) {
        try {
            sa(str, "main");
        } catch (Throwable unused) {
            sa(str, "M");
        }
    }

    CharSequence sa1(int i, int i2) {
        if (i == i2) {
            sa();
        } else {
            M.i.ic.setSelection(i, i2);
        }
        CharSequence charSequenceGst = M.i.gst();
        if (charSequenceGst != null && charSequenceGst.length() != 0) {
            return charSequenceGst;
        }
        M.i.m(R.string.nt);
        return null;
    }

    public void sc() {
        this.p.setColor(M.v.co[3]);
    }

    void sdu(boolean z, int i) {
        M.i.fc();
        M.i.sdu(z, this.c1, this.a1, i);
        this.c1 = false;
        this.a1 = false;
    }

    public void setCalcNumMode(boolean z) {
        if (z) {
            st(NUM);
            this.lck = true;
        } else {
            st(N);
            this.lck = false;
        }
        D1 d1 = this.d1;
        if (d1 != null) {
            d1.nrd = true;
        }
    }

    public boolean shd() {
        byte b = this.st;
        return b == 1 || b == 7 || b == 10 || b == 4 || b == 5;
    }

    void sl() {
    }

    public void ss() {
        if (this.lck) {
            return;
        }
        boolean z = S.s.agk;
        byte b = N;
        boolean zAltr = z ? M.i.m.altr() : false;
        boolean zUc = M.i.m.uc();
        if (zAltr && zUc) {
            b = ALTS;
        } else if (zUc) {
            b = SHF;
        } else if (zAltr) {
            b = 3;
        }
        st(b);
        iv();
    }

    void ss(int i, Paint paint) {
        int[] iArr = M.v.co;
        if ((i == 0 || i == 2) && (iArr[0] >>> 24) == 0) {
            paint.clearShadowLayer();
            return;
        }
        int i2 = iArr[i + 6];
        int i3 = this.ra[i];
        if (((-16777216) & i2) == 0 || i3 <= 1 || M.v.ps.m) {
            paint.clearShadowLayer();
            if (i == 3) {
                V v = M.v;
                V.tv.getPaint().clearShadowLayer();
                return;
            }
            return;
        }
        float f = i3;
        paint.setShadowLayer(f, 0.0f, 0.0f, i2);
        if (i == 3) {
            V v2 = M.v;
            V.tv.setShadowLayer(f, 0.0f, 0.0f, i2);
        }
    }

    public void st() {
        if (this.lck) {
            return;
        }
        st(N);
    }

    public void sts(float f) {
        V.p.setTextSize((this.fs * f) / 90.0f);
        V.p2.setTextSize((f * this.fs) / 180.0f);
    }

    void sv(int i, int i2) {
        CharSequence charSequenceSa1 = sa1(i, i2);
        if (charSequenceSa1 != null) {
            M.i.lp(charSequenceSa1.toString().trim());
        }
    }

    public void te(MotionEvent motionEvent) {
        this.te.cp(motionEvent);
        if (motionEvent.getPointerCount() > 2) {
            ra();
        }
        int action = motionEvent.getAction() & 255;
        this.ts.x = (int) motionEvent.getX();
        ST st = this.ts;
        int y = (int) motionEvent.getY();
        st.y = y;
        if (hw1()) {
            if (M.h.td() || y < getHwPanelH()) {
                M.h.onTouchEvent(motionEvent);
            }
            if (M.h.td()) {
                return;
            }
        }
        if (action == 0) {
            this.te.ad();
            return;
        }
        if (action == 1) {
            this.te.au();
            return;
        }
        if (action == 2) {
            this.te.am();
            return;
        }
        if (action == 3) {
            this.stk = false;
            this.lck = false;
            ra();
        } else if (action == 5) {
            this.meta = 0;
            this.te.apd();
        } else {
            if (action != 6) {
                return;
            }
            this.te.apu();
        }
    }

    void tr(int i, int i2, int i3) {
        CharSequence charSequenceSa1 = sa1(i2, i3);
        if (charSequenceSa1 != null) {
            if (i != 4) {
                TT.ex(i, charSequenceSa1, i2, i3);
            } else {
                M.trans(M.i, charSequenceSa1.toString());
            }
        }
    }

    void tr(Context context) {
        try {
            if (M.lc.isCJ()) {
                M.msg(M.i, "Sorry, next word prediction training not available for this language");
                return;
            }
            V v = M.v;
            V.ad(M.lc.dn() + ": " + M.i.gs(R.string.trt), M.i.gs(android.R.string.ok), null, M.i.gs(android.R.string.paste), (M.lc.l(X.en) || M.lc.l(X.en_GB)) ? trt : null, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.K.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    if (i == -3) {
                        K.this.pcd();
                    } else {
                        if (i != -1) {
                            return;
                        }
                        K.this.tr(K.trt, null, M.v.mPv, new AlertDialog.Builder(M.i), null);
                    }
                }
            }, null, context);
        } catch (Throwable unused) {
            M.msg("Please make sure OKeyboard is the running keyboard before training it");
        }
    }

    public void ubr(char c, char c2) {
        int[] iArr = brm1;
        int[] iArr2 = brm2;
        int[] iArr3 = brm3;
        if (M.i.em) {
            c = '@';
        }
        iArr3[2] = c;
        iArr2[1] = c;
        iArr[1] = c;
        if (M.i.em) {
            c2 = '.';
        }
        iArr3[4] = c2;
        iArr2[3] = c2;
        iArr[3] = c2;
    }

    public boolean uc() {
        return this.st == 1;
    }

    public void ulck() {
        if (this.st == 11) {
            return;
        }
        ulck1();
    }

    public void ulck1() {
        this.lck = false;
        this.stk = false;
        ra();
    }

    public void ulck2() {
        if (this.st == 8) {
            return;
        }
        ulck1();
    }

    public void ulck3() {
        this.stk = false;
        ra();
    }

    public Intent url() {
        String str = this.hl;
        if (str == this.g1) {
            return null;
        }
        if (str == "\u200b↓下載中文插件↓\nDownload Chinese plugin") {
            return M.hp("dlhw.html");
        }
        if (str == this.hlat || str == this.hlnw) {
            return M.hp("dlat.html");
        }
        if (str == this.hlwp) {
            return M.hp("dlwp.html");
        }
        String lowerCase = M.i.ul.replace("_", M.N).toLowerCase();
        switch (M.lc.ul[0]) {
            case X.fa /* 24934 */:
            case X.ja /* 24938 */:
            case X.de /* 25956 */:
            case X.hi /* 26984 */:
            case X.am /* 28001 */:
            case X.bn /* 28258 */:
            case X.en /* 28261 */:
            case X.in /* 28265 */:
            case X.bo /* 28514 */:
            case X.sq /* 29043 */:
            case X.ar /* 29281 */:
            case X.ur /* 29301 */:
            case X.as /* 29537 */:
            case X.es /* 29541 */:
            case X.ps /* 29552 */:
            case X.it /* 29801 */:
            case X.ru /* 30066 */:
            case X.iw /* 30569 */:
            case X.zh_C3 /* 860055674 */:
            case X.zh_W8 /* 945252474 */:
                return M.hp(lowerCase + ".html");
            default:
                return M.wp("http://hanwriting.blogspot.com/2015/08/direct-links-to-all-language-plugins.html#" + lowerCase.toLowerCase() + "?m=1");
        }
    }

    public void us(int i, int i2, int i3) {
        this.w = i;
        float f = i3;
        this.bg = f;
        this.h = i2 - f;
        int i4 = i / 15;
        this.ths = i4 * i4;
        int i5 = this.gs2;
        int i6 = i5 == 0 ? i : ((150 - i5) * i) / 500;
        this.th = i6 * i6;
        int i7 = (M.dm.densityDpi * 20) / 256;
        int i8 = i7 * i7;
        int i9 = (M.dm.densityDpi * 80) / 256;
        int i10 = i9 * i9;
        if (this.th < i8) {
            this.th = i8;
        }
        if (this.th > i10) {
            this.th = i10;
        }
        int i11 = (i2 * (200 - this.gs1)) / 1800;
        this.th9 = i11 * i11;
        sl();
        this.kh = kh1();
        if (M.hwok()) {
            M.h.onSizeChanged(i, (int) getHwPanelH(), 0, 0);
        }
    }

    public boolean vl() {
        return this.w * 2.0f > this.h * 6.0f;
    }

    public void wp() {
        Intent intent = new Intent();
        intent.setClassName("kl.ime.o.wp", "kl.ime.o.wp.M");
        if (M.sa(M.i, intent, null)) {
            return;
        }
        if (this.hlwp == null) {
            this.hlwp = ds(R.string.wp);
        }
        this.hl = this.hlwp;
        iv();
    }
}
