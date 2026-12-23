package kl.ime.oh;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.graphics.Typeface;
import android.text.ClipboardManager;
import android.view.View;
import java.util.ArrayList;
import java.util.Locale;
import kl.ime.go.CalcEngine;
import kl.ime.go.ModernKit;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class L {
    static final char AC = 63556;
    static final char AC1 = 63558;
    static final char AG = 63544;
    static final char AL = 63517;
    static final char ALT = 63501;
    private static final String ALTGR1 = "ˉˋˇ´¨˙˚¸﹐˛˘˜ˆ";
    private static final String ALTGR2 = "―∑éə®†Ωœøπ•·¡";
    private static final String ALTGR3 = "æß∂ðƒ©ªº∆≠℥∞¿";
    private static final String ALTGR4 = "ʒΩ≈çþ∫ŋµ≤≥°";
    static final char CBD = 63534;
    static final String CLIPBOARD_SERVICE = "clipboard";
    static final char CO0 = 63566;
    static final char CO1 = 63567;
    static final char CO2 = 63568;
    static final char CO3 = 63569;
    static final char CO4 = 63570;
    static final char CO5 = 63571;
    static final char CO6 = 63572;
    static final char COL = 63577;
    static final String COL_ = "\uf859";
    static final char CP = 63523;
    static final char CPY = 63514;
    static final char CR = 63519;
    static final char CSR = 63576;
    static final char CTRL = 63500;
    static final char CUT = 63516;
    static final char DEL = 63525;
    private static final int DIY123 = 101;
    private static final String DIY123D = "DIY123.d";
    private static final String DIYD = "\n";
    static final char DN = 63540;
    static final char DW = 63520;
    static final char ED = 63545;
    static final char EM = 63546;
    static final char END = 63505;
    static final char F1 = 63491;
    static final char F9 = 63499;
    static final char FDEL = 63513;
    static final char FN = 63510;
    static final char HD = 63541;
    static final char HME = 63504;
    static final char IME = 63552;
    static final char INF = 63549;
    static final char IS = 63560;
    static final char LB = 63547;
    static final String LB_ = "\uf83b";
    static final char LCK = 63531;
    static final char LG = 63555;
    static final char LGS = 63553;
    static final char LOS = 63554;
    static final char LT = 63537;
    static final char MT = 63578;
    protected static final String NAME = "Name:";
    static final char NM = 63542;
    static final char PD = 63557;
    static final char PGD = 63507;
    static final char PGU = 63506;
    static final char PS = 63574;
    static final char PST = 63515;
    static final char PT = 63559;
    static final char QE = 63573;
    static final char QI = 63564;
    static final char RB = 63548;
    static final String RB_ = "\uf83c";
    static final char RD = 63533;
    static final char RT = 63538;
    static final char RTOL = 63581;
    static final char SC = 63536;
    static final char SHF = 63518;
    static final char SHFX = 63550;
    static final char SKC = 63563;
    static final char SM = 63543;
    static final char SP = 63522;
    static final char SV = 63575;
    static final char SW = 63565;
    private static final String SYM1 = "£¥€$₹^&*()№√÷";
    private static final String SYM2 = "~`{}%_-=|+§∷‡";
    private static final String SYM3 = "@[]#/\\'\"«»—‐–";
    private static final String SYM4 = "…<>!;:?‹›±.,";
    static final char SYMX = 63551;
    private static final String SYM_ALTGR = "£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
    private static final String SYM_ALTGR2 = "£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
    private static final String SYM_ALTGR3 = "£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
    private static final String SYM_ALTGR4 = "₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
    private static final String SYM_ALTGR5 = "£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
    static final char SZ = 63580;
    static final char T9 = 63579;
    static final char TAB = 63503;
    static final char TL = 63535;
    static final char TR = 63530;
    static final char UD = 63532;
    static final char UP = 63539;
    static final char VO = 63524;
    static final char WL = 63562;
    static final char WR = 63561;
    private static final String ZHP = "『』「」【】《》、·｡〜";
    static final String icSHF = "⇪";
    static CharSequence[] s;
    private static final CharSequence[] s1;
    private static final CharSequence[] sAbc;
    private static final CharSequence[] sEl;
    private ArrayList<String> al123;
    private ArrayList<char[]> al14;
    private ArrayList<char[]> al32;
    private ArrayList<char[]> al4d;
    private ArrayList<String> alalt;
    private ArrayList<String> aled;
    private ArrayList<char[]> alemj;
    private ArrayList<String> alfn;
    private ArrayList<char[]> allg;
    private ArrayList<char[]> allo;
    ArrayList<String> almc;
    ArrayList<String> almc2;
    private ArrayList<char[]> almt;
    ArrayList<String> alsc;
    ArrayList<String> alsc2;
    private ArrayList<String> alsym;
    private ArrayList<String> altr;
    private ArrayList<char[]> alxk;
    boolean am1;
    boolean ar;
    private boolean aue;
    char[] br;
    private byte c1;
    private byte c2;
    private String cl;
    byte[][][] co;
    char d123;
    private String ddiy123;
    String[] dl;
    String[] dle;
    E e;
    String[] f9;
    boolean hw;
    boolean iast;
    JSON js;
    boolean ls1;
    boolean ml;
    boolean ncb;
    boolean ned;
    boolean pp;
    char[][][] r;
    char[][][] r1;
    boolean rk;
    boolean rtl;
    char[][][] rx;
    int sd;
    String[] t9;
    private String[] t9u;
    boolean trl;
    private int[] ul;
    int zt;
    static final String FDELS = "FDel";
    static final String DWS = "WDel";
    static final String LOCK = "Lock";
    static final String CB = "Clipboard";
    static final String NM1 = "123";
    static final String LB1 = "LB";
    static final String RB1 = "RB";
    static final String[] f8 = {"F10", "F11", "F12", "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "Ctrl", "Alt", "Esc", "Tab", "Home", "End", "PgUp", "PgDn", "Insert", "Break", "Fn", "ScrLck", "NumLck", FDELS, "Copy", "Paste", "Cut", "All", "Shift", "Enter", DWS, "SysRq", "Space", "Caps", "Voice", "Del", "εχ๑тïς", "ｗｉｄｅ", "ⓐⓑⓒ", "ã→a", "Translate", LOCK, "Undo", "Redo", CB, "Tool", "Search", "Left", "Right", "Up", "Down", "Hide", NM1, "Sym", "AltGr", "Edit", "Emoji", LB1, RB1, "Info", "Shift-X", "Sym-X", "IME", "Langs", "Layouts", "Lang", "Correct", "Predict", "ACap", "Punct", "InSp", "W.Right", "W.Left", "S.Color", "Q.Import", "S.Word", "CO:0", "CO:1", "CO:2", "CO:3", "CO:4", "CO:5", "CO:6", "Q.Export", "Pause", "Save", "Cursor", "Colon", "MT", "T9", "SIZE", "DeepL"};
    static final int[] f8m = {113, 57, 111, 61, 122, 123, 92, 93, 124, 121, 119, 116, 143, 112, android.R.id.copy, android.R.id.paste, android.R.id.cut, android.R.id.selectAll, 59, 66, 63520, 120, 62, 115, 63524, 67};
    private static final char[] SH = {',', '.'};
    private static final char[] SHZW = {UR.zwj, UR.zwnj};
    private static final CharSequence DIY = "[ + DIY ]";
    private static final CharSequence STD = "Layout1";
    private static final CharSequence PHO = "Layout2";
    private static final CharSequence NUM = "2ABC";
    private static final CharSequence HW = "HanWriting";
    private static final CharSequence QW = "QWERTY";
    private static final CharSequence Q4 = "QWERTY(4-Row)";
    private static final CharSequence QA = "QWERTY(←↑→)";
    private static final CharSequence QS = "QWERTY(Split)";
    private static final CharSequence[] sZh = {"[ + DIY ]", "QWERTY", "2ABC", "HanWriting", "QWERTZ", "AZERTY", "QWERTY(4-Row)", "Dvorak", "QWERTY(←↑→)", "QWERTY(Split)"};
    static final CharSequence[] sJa = {"[ + DIY ]", "QWERTY", "2ABC", "HanWriting", "←↑[あ]↓→", "AZERTY", "QWERTY(4-Row)", "Dvorak", "QWERTY(←↑→)", "QWERTY(Split)"};
    private static final CharSequence[] sZy = {"[ + DIY ]", "PC佈局", "123直排", "HanWriting", "iOS佈局", "123横排"};
    private static final CharSequence[] sCy = {"[ + DIY ]", "Layout1", "2ABC", "Layout2", "QWERTY"};
    private static final CharSequence[] sKo = {"[ + DIY ]", "두벌식", "2ABC", "HanWriting", "천지인", "나랏글", "←↑[ㅅ]↓→", "단모음", "세벌식(최종)"};
    private static final CharSequence[] sOth = {"[ + DIY ]", "Layout2", "2ABC", "Layout1"};
    private static final CharSequence[] sHY = {"[ + DIY ]", "A.Western", "2ABC", "A.Eastern"};
    private static final CharSequence[] sDv = {"[ + DIY ]", "Layout1", "2ABC", "Layout2"};
    private static final CharSequence[] sShn = {"[ + DIY ]", "Tzerngkoang", "2ABC", "Layout1"};
    private static final CharSequence[] sDv1 = {"[ + DIY ]", "InScript", "कखगघङ", "Layout2", "2ABC"};
    private static final int[] ulo = {1, 13, 2, 5, 3};
    private static final int[] ulzhzh = {1, 5, 2, 4, 3};
    private static final int[] uldv1 = {2, 255, 1, 3, 4};
    private static final int[] ulko = {7, 6, 1, 5, 3};
    private static final int[] ulja = {1, 8, 6, 4, 3};
    private static final int[] ultr = {1, 13, 2, 5, 12};
    private static final int[] ulfr = {4, 13, 2, 5, 1};
    private static final int[] ulfrc = {1, 13, 2, 4, 3};
    private static final int[] ulde = {3, 13, 2, 5, 1};
    private static final int DIY_ = 100;
    private static final int[] ulshn = {3, 3, DIY_, DIY_, 1};
    static char[] es = new char[0];
    String rxCO = "[\uf84e-\uf854]";
    public boolean so = false;
    boolean zy2 = false;
    char symch = '.';
    char altch = ',';
    char[] sh = SH;
    String diy = null;

    private class JSON {
        static final byte ALT = 2;
        static final byte ALTS = 8;
        static final byte AUTOS = 12;
        static final byte EDIT = 4;
        static final byte EDITS = 10;
        static final byte EMJ = 14;
        static final byte FN = 5;
        static final byte FNS = 11;
        private static final String HK = "hardKeyboard";
        static final byte LL = 13;
        static final byte MSC = 15;
        static final byte N = 0;
        static final byte NUM = 3;
        static final byte NUMS = 9;
        private static final String O = "option";
        private static final String OS = "onScreen";
        private static final String P = "prediction";
        private static final String P1 = "swipe";
        private static final String P2 = "type";
        static final byte SB = 16;
        static final byte SHF = 6;
        static final byte SYM = 1;
        static final byte SYMS = 7;
        private static final String TB = "topBar";
        private static final String TT = "title";
        private final String BR1;
        private final String BR2;
        private final String BR3;
        private final String DAB;
        private final String[] DALT;
        private final String[] DALTzh;
        private final String[] DSYM;
        private final String[] LOI;
        private final String[] LOIS;
        private final String SSB;
        final byte[] cvt;

        private JSON() {
            this.cvt = new byte[]{N, SHF, SYM, ALT, ALTS, SYMS, NUM, NUMS, EDIT, FN, FNS, EMJ, LL};
            this.LOI = new String[]{"main", "sym", "altGr", "num", "edit", "fn"};
            this.LOIS = new String[]{"shifted", "symShifted", "altGrShifted", "numShifted", "editShifted", "fnShifted"};
            this.BR1 = L.f8("[TOOL][ALTGR:,][Space][][][SYM:.][Enter]");
            this.BR2 = L.f8("[TOOL][SHIFT][ALTGR:,][Space][][SYM:.][DEL][Enter]");
            this.BR3 = L.f8("[TOOL][ALTGR:,][Space][][][][][SYM:.][Enter]");
            String strF8 = L.f8("[Lock][123][Space][].[Enter]");
            this.SSB = strF8;
            this.DSYM = new String[]{L.SYM1, L.SYM2, L.SYM3, L.f8("[SHIFT]…<>!;:?‹›±.,"), strF8};
            String strF9 = L.f8("[Lock],[Space][][123][Enter]");
            this.DAB = strF9;
            this.DALT = new String[]{L.ALTGR1, L.ALTGR2, L.ALTGR3, L.f8("[SHIFT]ʒΩ≈çþ∫ŋµ≤≥°"), strF9};
            this.DALTzh = new String[]{L.ALTGR1, "１２３４５６７８９０", L.ZHP, L.f8("＊＃＠＋－＝〽﹏‥・＿"), strF9};
        }

        private byte cbp(int i, int i2, int i3, char c) {
            if (c < 7) {
                return N;
            }
            if (i != 0) {
                if (i != 3) {
                    if (i != 6) {
                        if (i != 9) {
                            if (i != 12) {
                                return (L.this.ncb && (Character.isDigit(c) || ia(c))) ? ALT : SYM;
                            }
                        }
                    }
                }
                return Character.isDigit(c) ? L.this.c1 : L.this.c2;
            }
            if (L.this.ncb) {
                return ia(c) ? SYM : ALT;
            }
            if (i3 - i2 > 4) {
                return UR.abc(Character.toLowerCase(c)) ? L.this.c1 : L.this.c2;
            }
            return (c > 58112 || c == ' ') ? L.this.c2 : L.this.c1;
        }

        private void cp(int i, int i2, char[] cArr, boolean z) {
            int i3;
            int i4;
            int length = cArr.length;
            if (z) {
                i3 = length + 2;
                i4 = 1;
            } else {
                i3 = length;
                i4 = 0;
            }
            L.this.r1[i][i2] = new char[i3];
            for (int i5 = 0; i5 < length; i5++) {
                L.this.r1[i][i2][i5 + i4] = cArr[i5];
            }
            if (i4 == 1) {
                L.this.r1[i][i2][0] = L.SHF;
                L.this.r1[i][i2][i3 - 1] = L.DEL;
            }
        }

        private void cp(String str, int i, int i2) {
            int length = str.length();
            byte[] bArr = new byte[length];
            byte b = N;
            int i3 = 0;
            for (int i4 = 0; i4 < length; i4++) {
                char cCharAt = str.charAt(i4);
                if (UR.ir(cCharAt, 63566, 63572)) {
                    b = (byte) (cCharAt - L.CO0);
                } else {
                    byte bGc = b == 0 ? gc(i2, i, L.this.r1[i2].length, cCharAt) : b;
                    if (bGc == 0) {
                        bGc = bArr[i3 - 1];
                    }
                    bArr[i3] = bGc;
                    i3++;
                }
            }
            L.this.r1[i2][i] = str.replaceAll(L.this.rxCO, M.N).toCharArray();
            L.this.co[i2][i] = bArr;
        }

        private void cp(char[] cArr, char[] cArr2, int i) {
            System.arraycopy(cArr2, 0, cArr, i, cArr2.length);
        }

        private void df(int i, String[][] strArr) throws Exception {
            if (i == 1) {
                strArr[i] = this.DSYM;
                return;
            }
            if (i == 2) {
                strArr[i] = L.this.zt != -1 ? this.DALTzh : this.DALT;
                return;
            }
            if (i == 3) {
                strArr[i] = S.s.DNUM;
                return;
            }
            if (i == 4) {
                strArr[i] = S.s.DEDIT;
                return;
            }
            if (i == 5) {
                strArr[i] = S.s.DFN;
                return;
            }
            switch (i) {
                case 13:
                    strArr[i] = S.s.DLANG;
                    return;
                case 14:
                    strArr[i] = S.s.DEMJ;
                    return;
                case 15:
                    strArr[i] = M.i.bk;
                    return;
                case 16:
                    strArr[i] = M.c.p;
                    return;
                default:
                    throw new Exception("Missing layout: " + i);
            }
        }

        private byte g(JSONObject jSONObject, String str) throws JSONException {
            if (!jSONObject.has(str)) {
                return N;
            }
            if (jSONObject.getBoolean(str)) {
                return SYM;
            }
            return (byte) -1;
        }

        private String g(JSONObject jSONObject, String str, String str2) throws JSONException {
            return jSONObject.has(str) ? jSONObject.getString(str) : str2;
        }

        private boolean g(JSONObject jSONObject, String str, boolean z) throws JSONException {
            return jSONObject.has(str) ? jSONObject.getBoolean(str) : z;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:30:0x007d A[Catch: all -> 0x008d, TRY_LEAVE, TryCatch #0 {all -> 0x008d, blocks: (B:7:0x000e, B:9:0x0013, B:11:0x0021, B:12:0x0028, B:14:0x002f, B:16:0x003c, B:18:0x0043, B:20:0x004f, B:21:0x0056, B:25:0x0061, B:27:0x006f, B:28:0x0076, B:30:0x007d), top: B:36:0x0008 }] */
        private byte gc(int i, int i2, int i3, char c) {
            int i4 = c >> '\b';
            byte b = SYM;
            if (i4 != 233) {
                try {
                    switch (i4) {
                        case 228:
                        case 231:
                            return gc(i, i2, i3, L.this.g(c).charAt(0));
                        case 229:
                            break;
                        case 230:
                            char[] cArrGxk = L.this.gxk(c);
                            return ild(cArrGxk[1]) ? L.this.c1 : gc(i, i2, i3, cArrGxk[1]);
                        default:
                            switch (i4) {
                                case 239:
                                case 240:
                                case 248:
                                case 249:
                                    b = ALT;
                                    break;
                                case 241:
                                    b = NUM;
                                    break;
                                case 242:
                                    break;
                                case 243:
                                    char[] cArrG32 = L.this.g32(c);
                                    return hl(cArrG32) ? L.this.c1 : gc(i, i2, i3, cArrG32[2]);
                                case 244:
                                    if (L.this.gmc(c).length() < 4) {
                                        return cbp(i, i2, i3, 'a');
                                    }
                                    b = ALT;
                                    break;
                                case 245:
                                case 246:
                                case 247:
                                    return gc(i, i2, i3, L.this.g(c).charAt(0));
                                case 250:
                                    char[] cArrG4d = L.this.g4d(c);
                                    return ild(cArrG4d[1]) ? L.this.c1 : gc(i, i2, i3, cArrG4d[1]);
                                default:
                                    return cbp(i, i2, i3, c);
                            }
                            break;
                    }
                } catch (Throwable th) {
                    M.l(th);
                    return ALT;
                }
            }
            return b;
        }

        private boolean hl(char[] cArr) {
            int iMin = Math.min(cArr.length, 4);
            for (int i = 1; i < iMin; i++) {
                if (ild(cArr[i])) {
                    return true;
                }
            }
            return false;
        }

        private boolean ia(char c) {
            if (c == 175 || c == 710 || c == 711 || c == 729 || c == 730) {
                return false;
            }
            switch (c) {
                case 713:
                case 714:
                case 715:
                    return false;
                default:
                    return Character.isLetter(c);
            }
        }

        private boolean ild(char c) {
            return ia(c) || Character.isDigit(c);
        }

        private void p(int i, JSONObject jSONObject, String str, String[][] strArr) throws JSONException {
            JSONArray jSONArray = jSONObject.getJSONArray(str);
            int length = jSONArray.length();
            strArr[i] = new String[length];
            for (int i2 = 0; i2 < length; i2++) {
                strArr[i][i2] = jSONArray.getString(i2);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean p(String str, boolean z) {
            int iIndexOf = str.indexOf("{");
            if (iIndexOf > 0) {
                str = str.substring(iIndexOf);
            }
            return p1(str, z);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean p1(String str, boolean z) {
            return p2(str, z);
        }

        private boolean p2(String str, boolean z) {
            String strMg = L.this.mg(str);
            L.this.r1 = null;
            L.this.co = null;
            if (!z) {
                strMg = L.f8(L.runi(strMg), false);
            }
            try {
                JSONObject jSONObject = new JSONObject(strMg);
                if (z) {
                    if (!pTT(jSONObject, strMg)) {
                        M.msg(M.i, "Missing: title");
                        return false;
                    }
                    jSONObject = new JSONObject(L.f8(L.runi(strMg), false));
                }
                try {
                    if (jSONObject.has(TB)) {
                        JSONArray jSONArray = jSONObject.getJSONArray(TB);
                        int length = jSONArray.length();
                        String[] strArr = new String[length];
                        for (int i = 0; i < length; i++) {
                            strArr[i] = jSONArray.getString(i);
                        }
                        M.c.l(strArr);
                    }
                    pHK(jSONObject);
                    pOS(jSONObject);
                } catch (Exception e) {
                    M.msg(e.getLocalizedMessage());
                    L.this.snl(1);
                }
                return true;
            } catch (JSONException e2) {
                e2.printStackTrace();
                M.msg(e2.getMessage());
                return false;
            }
        }

        private void pHK(JSONObject jSONObject) throws JSONException {
            if (jSONObject.has(HK)) {
                jSONObject.getJSONObject(HK);
            }
        }

        private void pOS(JSONObject jSONObject) throws Exception {
            if (!jSONObject.has(OS)) {
                throw new Exception("Missing: onScreen");
            }
            JSONObject jSONObject2 = jSONObject.getJSONObject(OS);
            if (jSONObject2.has(P)) {
                JSONObject jSONObject3 = jSONObject2.getJSONObject(P);
                M.k.sm = g(jSONObject3, P1, M.k.sm);
                M.i.p = g(jSONObject3, P2, M.i.p);
                M.w.t9 = g(jSONObject3, "T9");
                Ko.nrg = g(jSONObject3, "NRG", false);
                M.k.mt.b = g(jSONObject3, "MT");
                String strG = g(jSONObject3, "symbol", (String) null);
                if (strG != null) {
                    char cCharAt = strG.charAt(0);
                    if (cCharAt == 'a') {
                        K k = M.k;
                        M.k.sh = true;
                        k.sal1 = true;
                    } else if (cCharAt == 'b') {
                        M.k.sh = true;
                        M.k.sal1 = false;
                    } else if (cCharAt == 'n') {
                        M.k.sh = false;
                    }
                }
            }
            int length = this.LOI.length + this.LOIS.length + 5;
            L.this.r1 = new char[length][][];
            L.this.co = new byte[length][][];
            String[][] strArr = new String[length][];
            int i = 0;
            while (true) {
                String[] strArr2 = this.LOI;
                if (i >= strArr2.length) {
                    break;
                }
                if (jSONObject2.has(strArr2[i])) {
                    p(i, jSONObject2, this.LOI[i], strArr);
                } else {
                    df(i, strArr);
                }
                if (jSONObject2.has(this.LOIS[i])) {
                    p(this.LOI.length + i, jSONObject2, this.LOIS[i], strArr);
                } else {
                    tu(strArr, this.LOI.length + i, i, i == 0);
                }
                i++;
            }
            df(13, strArr);
            df(14, strArr);
            df(15, strArr);
            df(16, strArr);
            int i2 = i << 1;
            if (jSONObject2.has("shiftedAuto")) {
                Object obj = jSONObject2.get("shiftedAuto");
                if (obj instanceof String) {
                    String str = (String) obj;
                    if (jSONObject2.has(str)) {
                        p(i2, jSONObject2, str, strArr);
                    } else {
                        tu(strArr, i2, 0, true);
                    }
                } else {
                    p(i2, jSONObject2, "shiftedAuto", strArr);
                }
            } else {
                tu(strArr, i2, 0, false);
            }
            String[] strArr3 = strArr[0];
            int length2 = strArr3.length - 1;
            strArr3[length2] = strArr3[length2].replace(',', L.this.altch);
            String[] strArr4 = strArr[0];
            strArr4[length2] = strArr4[length2].replace('.', L.this.symch);
            for (int i3 = 0; i3 < length; i3++) {
                r1(strArr[i3], i3);
            }
        }

        private boolean pTT(JSONObject jSONObject, String str) throws JSONException {
            if (!jSONObject.has("title")) {
                return false;
            }
            String strTrim = jSONObject.getString("title").trim();
            if (strTrim.length() == 0) {
                return false;
            }
            int iApd = L.this.apd(strTrim);
            S.s.s(L.this.snd(strTrim), str);
            L.this.snl(iApd + L.DIY_);
            return true;
        }

        private void r1(String[] strArr, int i) {
            if (strArr == null) {
                return;
            }
            int length = strArr.length;
            L.this.r1[i] = new char[length][];
            L.this.co[i] = new byte[length][];
            int i2 = 0;
            while (i2 < length) {
                L l = L.this;
                int i3 = i2 + 1;
                String strRs1 = l.rs1(strArr[i2], UR.clg, "[LANG:", l.allg, strArr, i3);
                strArr[i2] = strRs1;
                L l2 = L.this;
                String strRs2 = l2.rs1(strRs1, UR.clo, "[LAYOUT:", l2.allo, strArr, i3);
                strArr[i2] = strRs2;
                L l3 = L.this;
                String strRs3 = l3.rs1(strRs2, UR.cemj, "[EMJ:", l3.alemj, strArr, i3);
                strArr[i2] = strRs3;
                L l4 = L.this;
                String strRsk = l4.rsk(strRs3, UR.csc, "[APP:", l4.alsc, strArr, i3);
                strArr[i2] = strRsk;
                L l5 = L.this;
                String strRsk2 = l5.rsk(strRsk, (char) 58112, "[TR:", l5.altr, strArr, i3);
                strArr[i2] = strRsk2;
                L l6 = L.this;
                String strRsk3 = l6.rsk(strRsk2, UR.cmc, "[MC:", l6.almc, strArr, i3);
                strArr[i2] = strRsk3;
                L l7 = L.this;
                String strRsk4 = l7.rsk(strRsk3, UR.cs1, "[SYM:", l7.alsym, strArr, i3);
                strArr[i2] = strRsk4;
                L l8 = L.this;
                String strRsk5 = l8.rsk(strRsk4, UR.cs2, "[ALTGR:", l8.alalt, strArr, i3);
                strArr[i2] = strRsk5;
                L l9 = L.this;
                String strRsk6 = l9.rsk(strRsk5, UR.cs0, "[123:", l9.al123, strArr, i3);
                strArr[i2] = strRsk6;
                L l10 = L.this;
                String strRsk7 = l10.rsk(strRsk6, UR.cfn, "[FN:", l10.alfn, strArr, i3);
                strArr[i2] = strRsk7;
                L l11 = L.this;
                String strRsk8 = l11.rsk(strRsk7, UR.ced, "[EDIT:", l11.aled, strArr, i3);
                strArr[i2] = strRsk8;
                String strRpcf9 = L.this.rpcf9(strRsk8);
                strArr[i2] = strRpcf9;
                L l12 = L.this;
                String strRs4 = l12.rs1(strRpcf9, UR.c4d, "[4D:", l12.al4d, strArr, i3);
                strArr[i2] = strRs4;
                L l13 = L.this;
                String strRs5 = l13.rs1(strRs4, UR.cxk, "[XK:", l13.alxk, strArr, i3);
                strArr[i2] = strRs5;
                L l14 = L.this;
                String strRs6 = l14.rs1(strRs5, UR.cmt, "[MT:", l14.almt, strArr, i3);
                strArr[i2] = strRs6;
                L l15 = L.this;
                String strRs7 = l15.rs1(strRs6, UR.c32, "[3+2:", l15.al32, strArr, i3);
                strArr[i2] = strRs7;
                L l16 = L.this;
                String strRs8 = l16.rs1(strRs7, UR.c14, "[1+4:", l16.al14, strArr, i3);
                strArr[i2] = strRs8;
                String strReplace = strRs8.replace("[Sep:]", M.N);
                strArr[i2] = strReplace;
                String strReplace2 = strReplace.replace(L.COL, ':');
                strArr[i2] = strReplace2;
                String strReplace3 = strReplace2.replace(L.LB, '[');
                strArr[i2] = strReplace3;
                String strReplace4 = strReplace3.replace(L.RB, ']');
                strArr[i2] = strReplace4;
                cp(strReplace4, i2, i);
                i2 = i3;
            }
        }

        private void tl(char[] cArr) {
            if (cArr != null) {
                for (int i = 0; i < cArr.length; i++) {
                    if (cArr[i] == 63535) {
                        cArr[i] = L.LCK;
                    }
                }
            }
        }

        private void tl(char[][] cArr) {
            if (cArr != null) {
                for (char[] cArr2 : cArr) {
                    tl(cArr2);
                }
            }
        }

        private void tu(String[][] strArr, int i, int i2, boolean z) {
            int length = strArr[i2].length;
            strArr[i] = new String[length];
            for (int i3 = 0; i3 < length; i3++) {
                String strTu1 = L.this.tu1(strArr[i2][i3]);
                if (z) {
                    strTu1 = strTu1.replace(L.TL, L.LCK);
                }
                strArr[i][i3] = strTu1;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void xl() {
            if (L.this.rx[0][1] == L.es) {
                return;
            }
            xl(L.this.r1[0], L.this.rx[0]);
            xl(L.this.r1[6], L.this.rx[1]);
            xl(L.this.r1[12], L.this.rx[1]);
        }

        private void xl(char[][] cArr, char[][] cArr2) {
            int i = cArr2[1].length < cArr2[2].length ? 1 : 2;
            int i2 = L.this.cl == "\nqwertyuiop\nasdfghjkl\nzxcvbnm\n\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n\n1234567890№§\n~`@#±/\\'\"«»\n…<>!;:?,‹›\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n[]{}\\_-=|+\n£¥€$%^&*()№\nʒΩ≈ç√þ∫ŋµ≤≥÷" ? 1 : 0;
            int i3 = i2;
            while (i3 < cArr2.length) {
                int i4 = i3 - i2;
                char[] cArr3 = cArr[i4];
                int length = cArr3.length;
                int length2 = cArr2[i3].length;
                int length3 = (i2 == 1 && i3 == i) ? cArr2[0].length : 0;
                int i5 = length2 + length;
                char[] cArr4 = new char[i5 + length3];
                cp(cArr4, cArr3, 0);
                int i6 = length - 1;
                if (cArr[i4][i6] == 63525) {
                    cp(cArr4, cArr2[i3], i6);
                    cArr4[i5 - 1] = L.DEL;
                } else {
                    cp(cArr4, cArr2[i3], length);
                    if (length3 != 0) {
                        cp(cArr4, cArr2[0], i5);
                    }
                }
                cArr[i4] = cArr4;
                i3++;
            }
        }

        public void cc() {
            int length = L.this.r1.length;
            for (int i = 0; i < length; i++) {
                switch (i) {
                    case 3:
                    case ModernKit.THEME_MATERIAL_YOU /* 4 */:
                    case ModernKit.THEME_GREO_DEFAULT /* 5 */:
                    case 9:
                    case 10:
                    case 11:
                    case 13:
                    case 14:
                        break;
                    case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                    case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                    case 8:
                    case 12:
                    default:
                        if (L.this.r1[i] != null) {
                            int length2 = L.this.r1[i].length;
                            L.this.co[i] = new byte[length2][];
                            for (int i2 = 0; i2 < length2; i2++) {
                                int length3 = L.this.r1[i][i2].length;
                                L.this.co[i][i2] = new byte[length3];
                                for (int i3 = 0; i3 < length3; i3++) {
                                    byte bGc = gc(i, i2, length2, L.this.r1[i][i2][i3]);
                                    byte[] bArr = L.this.co[i][i2];
                                    if (bGc == 0) {
                                        bGc = L.this.co[i][i2][i3 - 1];
                                    }
                                    bArr[i3] = bGc;
                                }
                            }
                        }
                        break;
                }
            }
        }

        public int cvt(int i) {
            if (M.k.au && i <= 1) {
                return 12;
            }
            byte[] bArr = this.cvt;
            if (i < bArr.length) {
                return bArr[i];
            }
            return 0;
        }

        public void rr1() {
            if (L.this.r1 != null) {
                return;
            }
            L.this.allg.clear();
            L.this.allo.clear();
            L.this.alemj.clear();
            p2("{\"title\":\"手\",\"onScreen\":{\"main\":[\"\",\"\",\"\",\"\",\"[Tool][123:、][ALTGR:，][Space][][][SYM:。][Del][Enter]\"]}}", false);
            int length = this.LOI.length;
            int length2 = this.LOIS.length;
            L.this.alsym.clear();
            L.this.alalt.clear();
            boolean z = M.k.skb && !M.k.hbs;
            boolean zL = M.k.l();
            for (int i = 0; i < L.this.r.length; i++) {
                char[][] cArr = L.this.r[i];
                byte b = this.cvt[i];
                L.this.r1[b] = new char[cArr[0].length == 0 ? 4 : 5][];
                int i2 = 0;
                int i3 = 0;
                while (i2 < 4) {
                    char[] cArr2 = cArr[i2];
                    if (cArr2.length != 0) {
                        cp(b, i3, cArr2, (i2 != 3 || M.k.skb || M.k.hbs) ? false : true);
                        i3++;
                    }
                    i2++;
                }
                String strReplace = z ? this.BR2 : zL ? this.BR3 : this.BR1;
                if (i == 0) {
                    strReplace = strReplace.replace('.', L.this.symch).replace(',', L.this.altch);
                } else if (L.this.sh != L.SH) {
                    strReplace = strReplace.replace(',', L.this.sh[0]).replace('.', L.this.sh[1]);
                }
                L l = L.this;
                String strRsk = l.rsk(strReplace, UR.cs1, "[SYM:", l.alsym, null, 0);
                L l2 = L.this;
                L.this.r1[b][i3] = l2.rsk(strRsk, UR.cs2, "[ALTGR:", l2.alalt, null, 0).toCharArray();
            }
            int length3 = L.this.r1[0].length;
            L.this.r1[12] = new char[length3][];
            for (int i4 = 0; i4 < length3; i4++) {
                int length4 = L.this.r1[0][i4].length;
                L.this.r1[12][i4] = new char[length4];
                for (int i5 = 0; i5 < length4; i5++) {
                    L.this.r1[12][i4][i5] = L.tu(L.this.r1[0][i4][i5]);
                }
            }
        }

        public void tl() {
            for (int i = 1; i < 12; i++) {
                tl(L.this.r1[i]);
            }
        }
    }

    static class K1 {
        private static final String A = "1234567890\nazertyuiopˆ\nqsdfghjklm¨\nwxcvbn'ˋ´\n!@#$%^&*()\nAZERTYUIOP—\nQSDFGHJKLM¨\nWXCVBN'ˋ´\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷†‡\n[]@#±/÷\"«».'\n…<>!;:?‹›,\nëéè§«¡ùçø—\næÂê®†Úºîœô\n‡Ò∂ƒﬁÌÏÈ¬µ\n¨ˇ¸‹≈©◊ß~∞";
        private static final String AHO = "[MC:𑜀][MC:𑜁][MC:𑜂][MC:𑜃][MC:𑜄][MC:𑜅][MC:𑜆][MC:𑜇][MC:𑜈][MC:𑜉]\n[MC:𑜊][MC:𑜋][MC:𑜌][MC:𑜍][MC:𑜎][MC:𑜏][MC:𑜐][MC:𑜑][MC:𑜒][MC:𑜓]\n[MC:𑜔][MC:𑜕][MC:𑜖][MC:𑜗][MC:𑜘][MC:𑜙][MC:𑜚][MC:\u1171b][MC:\u1171c][MC:𑜝]\n[MC:𑜞][MC:𑜟][MC:𑜠][MC:𑜡][MC:𑜢][MC:𑜣][MC:𑜤][MC:𑜥][MC:𑜦][MC:𑜧]\n[MC:𑜨][MC:𑜩][MC:𑜪][MC:𑜫][MC:\u1172c][MC:\u1172d][MC:\u1172e][MC:\u1172f][MC:𑜰][MC:𑜱]\n!@#$%^&*()´\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String AR = "١٢٣٤٥٦٧٨٩٠\nضصثقفغعهخحج\nشسيبلاتنمك\nظطذدزروة\n«»٬ـ؟؛❊°٫٪\nًٍَِڤٌُّْەچ\n÷ےىپآٹںکگ\nئءأإڑژؤڈ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String ARALT = "1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String ARP = "١٢٣٤٥٦٧٨٩٠\nقشعرتطويهةث\nاسدفغحجكلظ\nزخصذبنمء\n٪ًٌٍَُِّْ؟\nڤ؛غڑتظےىەءٹ\nآڈذڤیخچگکأ\nژحضدپںٱـ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String ARSYM = "\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String AVE = "{\"title\":\"Avestan\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[U+10B00][U+10B01][U+10B02][U+10B03][U+10B04][U+10B05][U+10B06][U+10B07][U+10B08][U+10B09][U+10B0A]\",\n\"[U+10B0B][U+10B0C][U+10B0D][U+10B0E][U+10B0F][U+10B10][U+10B11][U+10B12][U+10B13][U+10B14][U+10B15]\",\n\"[SHIFT][U+10B16][U+10B17][U+10B18][U+10B19][U+10B1A][U+10B1B][U+10B1C][U+10B1D][U+10B1E][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\n\"shifted\":[\n\"!@#$%^&*()\",\n\"[U+10B1F][U+10B20][U+10B21][U+10B22][U+10B23][U+10B24][U+10B25][U+10B26][U+10B27][U+10B28][U+10B29]\",\n\"[U+10B2A][U+10B2B][U+10B2C][U+10B2D][U+10B2E][U+10B2F][U+10B30][U+10B31][U+10B32][U+10B33][U+10B34]\",\n\"[SHIFT][U+10B35][U+10B39][U+10B3A][U+10B3B][U+10B3C][U+10B3D][U+10B3E][U+10B3F]:[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n";
        private static final String AZB = "{\n\"title\":\"Azeri\",\n\"onScreen\":{\n\"main\":[\n\"\\u00F7\\u06F1\\u06F2\\u06F3\\u06F4\\u06F5\\u06F6\\u06F7\\u06F8\\u06F9\\u06F0\\u002D\\u003D\",\n\"\\u0624\\u06C6\\u06CF\\u0642\\u0641\\u063A\\u0639\\u0647\\u062E\\u062D\\u062C\\u0686\",\n\"\\u0634\\u0633\\u06CC\\u0628\\u0644\\u0627\\u062A\\u0646\\u0645\\u06A9\\u06AF\\u067E\",\n\"[SHIFT]\\u060C\\u063D\\u06C7\\u0632\\u0631\\u0623\\u062F\\u0626\\u0648\\u002E\\u002F[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n \n\"shifted\":[\n\"\\u00D7\\u0021\\u0022\\u0023\\u0024\\u066A\\u005E\\u0026\\u066D\\u0029\\u0028\\u005F\\u002B\",\n\"\\u0636\\u0635\\u064B\\u0643\\u060C\\u200A\\u002C\\u005D\\u005B\\u005C\\u007D\\u007B\",\n\"\\u064E\\u064F\\u0650\\u0651\\u061B\\u0622\\u0640\\u00AB\\u00BB\\u003A\\u0040\\u062B\",\n\"[SHIFT]\\u007C\\u0638\\u0637\\u0698\\u200A\\u0625\\u0630\\u0621\\u003C\\u003E\\u061F[DEL]\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n],\n \n\"sym\":[\n\"!@#$\\u06DE\\u066A &*()\",\n\"[]{}\\\\_-=|+\",\n\"~\\u060E\\uFDFC\\u00A3\\u20BC\\u20AC:\\u061B'\\\"\",\n\"\\uFDF2\\u2026\\u060F\\u061E\\u00AB\\u00BB/\\u0640.\\u061F\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n],\n \n\"altGr\":[\n\"1234567890\",\n\"\\u200E\\u200F\\u202D\\u202E\\u202C\\u202A\\u202B\",\n\"\\u00B0\\u2022\\u0649_\\u2212\\u0671\\u060C\\uFD3E\\uFD3F;\\\"\",\n\"<>\\u0656\\u0655\\u2026,'?\\u2010\\u06D4\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n]\n}\n}\n";
        private static final String AZB1 = "{\n\"title\":\"Azeri\",\n\"onScreen\":{\n\"main\":[\n\"\\u06F1\\u06F2\\u06F3\\u06F4\\u06F5\\u06F6\\u06F7\\u06F8\\u06F9\\u06F0\\u0686\",\n\"\\u0624\\u06C6\\u06CF\\u0642\\u0641\\u063A\\u0639\\u0647\\u062E\\u062D\\u062C\",\n\"\\u0634\\u0633\\u06CC\\u0628\\u0644\\u0627\\u062A\\u0646\\u0645\\u06A9\\u06AF\",\n\"[SHIFT]\\u063D\\u06C7\\u0632\\u0631\\u0623\\u062F\\u0626\\u0648\\u067E[DEL]\",\n\"[TOOL][ALTGR:\\u060C][SPACE][][][123:[U+200C]][SYM:.][ENTER]\"\n],\n \n\"shifted\":[\n\"\\u00D7\\u0021\\u0022\\u0023\\u0024\\u066A\\u005E\\u0026\\u066D\\u0029\\u0028\\u005F\\u002B\",\n\"\\u0636\\u0635\\u064B\\u0643\\u060C\\u200A\\u002C\\u005D\\u005B\\u005C\\u007D\\u007B\",\n\"\\u064E\\u064F\\u0650\\u0651\\u061B\\u0622\\u0640\\u00AB\\u00BB\\u003A\\u061F\\u0040\",\n\"[SHIFT]\\u007C\\u0638\\u0637\\u0698\\u200A\\u0625\\u0630\\u0621\\u062B\\u003C\\u003E[DEL]\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n],\n \n\"sym\":[\n\"!@#$\\u06DE\\u066A &*()\",\n\"[]{}\\\\_-=|+\",\n\"~\\u060E\\uFDFC\\u00A3\\u20BC\\u20AC:\\u061B'\\\"\",\n\"\\uFDF2\\u2026\\u060F\\u061E\\u00AB\\u00BB/\\u0640.\\u061F\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n],\n \n\"altGr\":[\n\"1234567890\",\n\"\\u200E\\u200F\\u202D\\u202E\\u202C\\u202A\\u202B\",\n\"\\u00B0\\u2022\\u0649_\\u2212\\u0671\\u060C\\uFD3E\\uFD3F;\\\"\",\n\"<>\\u0656\\u0655\\u2026,'?\\u2010\\u06D4\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n]\n}\n}\n";
        private static final String B = "1234567890\nbépoèvdljzw\nauiectsrnmç\nêàyxkqghf\n!@#$%^&*()\nBÉPOÈVDLJZW\nAUIECTSRNMÇ\nÊÀYXKQGHF\t\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String BAL = "۱۲۳۴۵۶۷۸۹۰\nطصإرتےایوپ\nأسدفگهجکل\nزحچۏبنم\n!@#$٪ُ&*()\nظضېڑٹێآئۆِ\nَشڈّغءعقْ\nذخثؤژںـ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String BAN = "{\n\"title\":\"Balinese\",\n\"onScreen\":{\n\"main\":[\n\"᭚ᬋᬍ᭑᭒᭓᭔᭕᭖᭗᭘᭙᭜\",\n\"ᭂᬺᬂᬃᬗᬩᬳᬕᬤᬚᬟᬜ\",\n\"ᬵᬶᬸᬾᭀᬹᬧᬭᬓᬢᬘᬝ\",\n\"[SHIFT]ᬷᬄᬦᬫᬯᬮᬲᬬ᭄[DEL]\",\n\"[TOOL][ALTGR:᭞][SPACE][][][SYM:᭟][ENTER]\"\n],\n\"shifted\":[\n\"᭛ᬌᬎ᭠ᭅᭆᭇᭈᭉᭊᭋ᭜ᬀ\",\n\"ᭃᬻᬁ᭝ᬿᬪᭁᬖᬥᬛᬠᬒ\",\n\"ᬅᬇᬉᬏᬑᬈᬨᬭᬔᬣᬙᬞ\",\n\"[SHIFT]ᬐᬆᬡ᬴᭞᭟ᬰᬱᬼ[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String BKU = "{\n\"title\":\"Buhid\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[U+1752]ᝀᝁᝂᝃᝄᝅ[U+1753]\",\n\"ᝆᝇᝈᝉᝊᝋᝌᝍ\",\n\"[SHIFT]ᝎᝏᝐᝑ[DEL]\",\n\"[TOOL][ALTGR:᜵][SPACE][][][SYM:᜶][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"\",\n\"\",\n\"[SHIFT]     [DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String BLT = "ꪀꪁꪂꪃꪄꪅꪆꪇꪈꪉ\nꪊꪋꪌꪍꪎꪏꪐꪑꪒꪓ\nꪔꪕꪖꪗꪘꪙꪚꪛꪜꪝ\nꪞꪟꪠꪡꪢꪣꪤꪥ\nꪦꪧꪨꪩꪪꪫꪬꪭꪮꪰ\nꪱꪴꪲꪳꪵꪶꪷꪸꪹꪺ\nꪻꪼꪽꪾ꪿ꫀ꫁ꫂ\nꫛꫜꫝ꫞\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String BN = "১২৩৪৫৬৭৮৯০\nৌৈাীূবহগদজডড়\nোে্িুপরকতচট\nংমনৱলসয়ৃ\n1234567890\nঔঐআঈঊভঙঘধঝঢঢ়\nওএঅইউফৰখথছঠ\nঁণশৎঃষয়ঞঋ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String BNP = "১২৩৪৫৬৭৮৯০\nদূীরটএুিওপেো\nাসডতগহজকল\nয়শচআবনমৃ্\n!@#৳%^ঞৎ()\nধঊঈড়ঠঐউইঔফৈৌ\nঅষঢথঘঃঝখং\nযঢ়ছঋভণঙঁ।\n£¥€$₨^&*()\n~`{}\\_-=|+§\n[]@#!;:'\"।\n…/÷?,‹›<>\u200c৳\n1234567890\n―∑é®†Ωœøπ•\næß∂ƒ©ªº∆≠∞\nΩ≈ç√∫µ≤≥÷";
        private static final String BO = "༡༢༣༤༥༦༧༨༩༠\nཀཁགངིེོུཅཆཇཉ\nཏཐདནཔཕབམཙཚཛཝ\nཞཟའཡརལཤསཧཨ\n༒༓༕༖༗༘༙༉༊\nྐྑྒྔ྄ྀཻཽྕྖྗྙ\nྟྠྡྣྤྥྦྨྩྪྫྭ\nྮྯཱྱྲླྴྶྷྸ\n༄༅ཿ༔ཾྃ༼༽༈ྈ྾༏༑\nྚྛྜྞ     \nཊཋཌཎ     \n      ཥ  \n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String BOQ = "༡༢༣༤༥༦༧༨༩༠\nཨཝེརཏཡིོུཔ\nའསདངགཧཇཀལཉ\nཟཛཅཙབནམ\n༹྅༸ཿ༔༷༵༅༄྾\nྸྭཻྲྟྱྀཽུྤ\nཱྶྡྔྒྷྗྐླྙ\nྯྫྕྩྦྣྨ\n1234567890\nྈ༼༽༺༻༿༾༈༐༏༎༑\n༪༫༬༭༮༯༰༱༲༳\n༒༓༕༖༗༘༙༉༊\n࿀࿁࿂࿃࿄࿅࿆࿇࿈࿉࿊࿋࿌\n྅༁ཻ༌ཊཐཋྀཽཕ\n༂༃ཤཥཌ྄གྷྃཁཀྵ\nཞཛྷཆཚབྷཎཾ\nༀ༁࿐࿑࿒࿓࿔࿕࿖࿗࿘\n༸༁ཻ༌ྚྠྛྀཽྥ\n༆༇ྴྵྜ྄ྒྷྃྑྐྵ\nྮྫྷྦྪྦྷྞཾ";
        private static final String BP = "ч1234567890ю\nявертъуиопшщ\nасдфгхйкл\nзьцжбнм\nЧ!@№$%^&*()Ю\nЯВЕРТЪУИОПШЩ\nАСДФГХЙКЛ\nЗЬЦЖБНМ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String BR1 = "[MC:𑀀][MC:𑀁][MC:𑀂][MC:𑀃][MC:𑀄][MC:𑀅][MC:𑀆][MC:𑀇][MC:𑀈][MC:𑀉][MC:𑀊][MC:𑀋][MC:𑀌][MC:𑀍]\n[MC:𑀎][MC:𑀏][MC:𑀐][MC:𑀑][MC:𑀒][MC:𑀓][MC:𑀔][MC:𑀕][MC:𑀖][MC:𑀗][MC:𑀘][MC:𑀙][MC:𑀚][MC:𑀛]\n[MC:𑀜][MC:𑀝][MC:𑀞][MC:𑀟][MC:𑀠][MC:𑀡][MC:𑀢][MC:𑀣][MC:𑀤][MC:𑀥][MC:𑀦][MC:𑀧][MC:𑀨][MC:𑀩]\n[MC:𑀪][MC:𑀫][MC:𑀬][MC:𑀭][MC:𑀮][MC:𑀯][MC:𑀰][MC:𑀱][MC:𑀲][MC:𑀳][MC:𑀴][MC:𑀵][MC:𑀶][MC:𑀷]\n[MC:𑀸][MC:𑀹][MC:𑀺][MC:𑀻][MC:𑀼][MC:𑀽][MC:𑀾][MC:𑀿][MC:𑁀][MC:𑁁][MC:𑁂][MC:𑁃][MC:𑁄][MC:𑁅]\n[MC:𑁆][MC:𑁇][MC:𑁈][MC:𑁉][MC:𑁊][MC:𑁋][MC:𑁌][MC:𑁍][MC:𑁒][MC:𑁓][MC:𑁔][MC:𑁕][MC:𑁖][MC:𑁗]\n[MC:𑁘][MC:𑁙][MC:𑁚][MC:𑁛][MC:𑁜][MC:𑁝][MC:𑁞][MC:𑁟][MC:𑁠][MC:𑁡][MC:𑁢][MC:𑁣][MC:𑁤][MC:𑁥]\n[MC:𑁦][MC:𑁧][MC:𑁨][MC:𑁩][MC:𑁪][MC:𑁫][MC:𑁬][MC:𑁭][MC:𑁮][MC:𑁯][MC:BNJ]\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String BS = "1234567890\nуеишщксдзц\nьяаожгтнвмч\nюйъфхпрлб\nы!?+\"%=:/_№\nУЕИШЩКСДЗЦ\nЬЯАОЖГТНВМЧ\nЮЙЪФХПРЛБ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String BTK = "{\n\"title\":\"batak\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ᯠᯋᯩᯒᯖᯛᯮᯪᯬᯇ\",\n\"ᯀᯘᯑᯝᯎᯂᯐᯤᯞᯡ\",\n\"[SHIFT]᯦᯼᯽ᯣᯅᯉᯔ᯲[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"ᯌᯍᯨᯓᯗᯜᯯᯫᯭᯈ\",\n\"ᯁᯚᯙᯰᯏᯄᯃᯥᯟᯱ\",\n\"[SHIFT]ᯢᯆᯊᯕ᯳ᯧ᯾᯿[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String BUG = "1234567890\nᨃᨋᨙᨑᨈᨐᨘᨗᨚᨄᨎ\nᨕᨔᨉᨂᨁᨖᨍᨀᨒᨇ᨟\nᨛᨏᨌᨓᨅᨊᨆ᨞\n!@#$%^&*()\nqwertyuiop\nasdfghjkl\nzxcvbnm\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String BY = "1234567890\n᜔ᜏᜒᜍᜆᜌᜂᜁᜓᜉ\nᜀᜐᜇᜉᜄᜑᜑᜃᜎ\nᜐᜅᜅᜊᜊᜈᜋ\n!@#$%^&*()\nqwertyuiop\nasdfghjkl\nzxcvbnm\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String C = "1234567890\nqwfpgjluy\narstdhneio\nzxcvbkm\n!@#$%^&*()\nQWFPGJLUY\nARSTDHNEIO\nZXCVBKM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String CCP = "[MC:𑄀][MC:𑄁][MC:𑄂][MC:𑄃][MC:𑄄][MC:𑄅][MC:𑄆][MC:𑄇][MC:𑄈]\n[MC:𑄉][MC:𑄊][MC:𑄋][MC:𑄌][MC:𑄍][MC:𑄎][MC:𑄏][MC:𑄐][MC:𑄑]\n[MC:𑄒][MC:𑄓][MC:𑄔][MC:𑄕][MC:𑄖][MC:𑄗][MC:𑄘][MC:𑄙][MC:𑄚]\n[MC:𑄛][MC:𑄜][MC:𑄝][MC:𑄞][MC:𑄟][MC:𑄠][MC:𑄡]\n[MC:𑄢][MC:𑄣][MC:𑄤][MC:𑄥][MC:𑄦][MC:𑄧][MC:𑄨][MC:𑄩][MC:𑄪]\n[MC:𑄫][MC:𑄬][MC:𑄭][MC:𑄮][MC:𑄯][MC:𑄰][MC:𑄱][MC:𑄲][MC:𑄳][U+11146]\n[MC:𑄴][MC:𑄶][MC:𑄷][MC:𑄸][MC:𑄹][MC:𑄺][MC:𑄻][MC:𑄼][MC:𑄽][U+11145]\n[MC:𑄾][MC:𑄿][MC:𑅀][MC:𑅁][MC:𑅂][MC:𑅃][U+11144]\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String CK = "ᏊᎱᏩᏙᏦᏜᏋᏖᏒᏄᎿ\nᎪᎳᎡᏛᏔᏯᎤᎢᎣᏁᏕᏢ\nᎠᏍᏗᎩᎦᎯᏚᎸᎵᏨᏳ\nᎬᏴᏓᎥᎨᎾᏅᏂᎶ\nᏊᎱᏇᏧᎰᎹᏝᏡᎺᎼᎽ\nᏆᏫᏣᏏᏘᏲᎭᏱᏬᏪᏑᎴ\nᏌᏎᏐᏈᏥᎲᎫᎧᎮᏠᏮ\nᏃᏭᏟᏞᏰᎻᎷᏉᏤ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String COP = "̈1234567890·⸗\nⲑⲱⲉⲣⲧⲯⲩⲓⲟⲡ\nⲁⲥⲇⲫⲅⲏϫⲕⲗʼ\nⲍⲝⲭϣⲃⲛⲙ́\n̑̄̆ʹ͵̣̇ⳤ̅\nⲐⲰⲈⲢⲦⲮⲨⲒⲞⲠ\nⲀⲤⲆⲪⲄⲎϪⲔⲖ⳿\nⲌⲜⲬϢⲂⲚⲘ⳾\n̈͡ ⳽⁖⁘⁙ⲋ …“”–̿\n‘ ’ \\ ϯ ϭ \n⁓\" ϥ ϩ ϧ \n « » /  \nˉ`ˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠ĸ∞¿\nʒΩ≈ç√þ∫ŋµ≤≥÷";
        private static final String CP = "щ1234567890э\nяшертыуиопюж\nасдфгчйкльъ\nзхцвбнмё\nЩ!@№$%^&*()Э\nЯШЕРТЫУИОПЮЖ\nАСДФГЧЙКЛЬЪ\nЗХЦВБНМЁ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String CS = "[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String CSH = "ၩံ့ဴဲၧၨုူိီဳါ\nၪကခဂငစဆဇညတထဒ\nၭဓနပဖဗဘမယရၡလ\nၬဝဟအဧှၠွျး\n \n၁၂၃၄၅၆၇၈၉၀\n \n\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm";
        private static final String CU = "ⰰⰱⰲⰳⰴⰵⰶⰷⰸⰹⰺⰻ\nⰼⰽⰾⰿⱀⱁⱂⱃⱄⱅⱆⱇ\nⱈⱉⱊⱋⱌⱍⱎⱏⱐⱑⱒⱓ\nⱔⱕⱖⱗⱘⱙⱚⱛⱜⱝⱞ\nⰀⰁⰂⰃⰄⰅⰆⰇⰈⰉⰊⰋ\nⰌⰍⰎⰏⰐⰑⰒⰓⰔⰕⰖⰗ\nⰘⰙⰚⰛⰜⰝⰞⰟⰠⰡⰢⰣ\nⰤⰥⰦⰧⰨⰩⰪⰫⰬⰭⰮ\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String D = "1234567890\n[SHIFT]'pyfgcrl[DEL]\naoeuidhtns\nqjkxbmwvz\n!@#$%^&*()\n[SHIFT]'PYFGCRL[DEL]\nAOEUIDHTNS\nQJKXBMWVZ\n!@#$%^&*()\n…<>/±÷?,.\n~`£¥€;:'\"+\n[]{}\\_-=|\nˉ`ˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠ĸ∞¿\nʒΩ≈ç√þ∫ŋµ≤≥÷";
        private static final String DQ = "ॆ१२३४५६७८९०ॊ\nॅअेरतयुिोप॰\nासदठ्गहजकल\nङषचवबनम\nऎऍअडएऋटय़उइओऽ\nॉआैृथय़ूीौफऒ\nशध़घःझखळऴॲ\nँछभणंञ।\nॐ£¥€$%^&*()\n~`{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?§,\n1234567890\nqwertyuiop\nasdfghjkl'\n₹zxcvbnm\\";
        private static final String DS = "ॊ१२३४५६७८९०ृ\nौैाीूबहगदजड़ॉ\nोे्िुपरकतचटऽ\nॆंमनवलसय\nऒऍॅ।॥॰ॐ₹ःऋॲ\nऔऐआईऊभङघधझढञऑ\nओएअइउफऱखथछठॲ\nऎँणऩऴळशष\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String DTA = "᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐᠊\nᠴᠸᡝᠷᡨᠶᡠᡳᠣᡦ\nᠠᠰᡩᡫᡬᠵᡴᠯᠩ\nᡯᡧᡮᡡᠪᠨᠮᡳ\n~!@#¥%…\u200c\n[U+180B][U+180C][U+180D]ᡰTYUᡟ\nASDFᡬᡭJᠺ\nᡷXᡱVBᠨ。.,\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String DV = "1234567890\nްއެރތޔުިޮޕ\nަސދފގހޖކލ\nޒ×ޗވބނމ\n`~؛ـ؟:\"'/\nޤޢޭޜޓޠޫީޯ÷\nާށޑﷲޣޙޛޚޅ\nޡޘޝޥޞޏޟ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String DV1 = "्ािीुूेैोौ\nकखगघङचछजझञ\nटठडढणतथदधन\nपफबभमयरल\nअआइईउऊएऐओऔ\nंःँ़ॅॉृऍऑऋ\n१२३४५६७८९०\nवशषसहळ₹ऽ\n॒॑॓॔ॆॊॄॢॣॐ\nऄऎऒॠऌॡ॰-~_\n{}[]()+=/*\n;:'\"॥।?!\n1234567890\n÷±<>≤≥≠≈^°\n%#&@©®£¥€$₹\n|\\`…‹›«»";
        private static final String EL = "1234567890\n´ςερτυθιοπ\nασδφγηξκλ\nζχψωβνμ\n῞῏῟῁῭¨῀˘ˉι\n´΅ΕΡΤΥΘΙΟΠ\nΑΣΔΦΓΗΞΚΛ\nΖΧΨΩΒΝΜ\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷\n[]@#±/÷'\".«»\n…<>!;:?,‹›\n`´῭΅῍῎῝᾿῾\nͱͳʹ͵ͷͻͼͽ·ϐϑϒ\nϕϖϗϙϛϝϞϠϣϥϧϩ\nϫϭϯϰϱϲϴϵ϶ϸϻ";
        private static final String FA = "۱۲۳۴۵۶۷۸۹۰[U+200C]\nضصثقفغعهخحجچ\nشسیبلاتنمکگ\nظطزرذدپو\n!٬٫﷼٪×ـ*)(÷٭\nًٌٍَُِّْ][}{\nؤئيإأآة»«:؛\nكٓژٰٔء><؟\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String FAP = "۱۲۳۴۵۶۷۸۹۰\nقوعرتیہئظپ\nاسدفگهجکل\nزخثءبنم\n٪ًٌٍَُِّْ؟\nٌْٰٓطةىيؤٱ\nآشذصغحژك…\nضأچإ”»«\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String FF = "ߵ߁߂߃߄߅߆߇߈߉߀-=\nߓߥߋߝߖߠߍߌߎߘߧߏߟ\nߊߛߦߗߚߣߢߙߤߐߔ\nߡߒߜߑߕߞߨ߮߰߯\n~߱@߳$%^&*()_+\nיװבףלצדגהמ׳וץ\nאסױםנשרןתזך\n|קטעחכפ<>/\n'1234567890-=\n[MC:nj]wertyuiop[MC:ng][MC:mb]ɓ\nasdfghjkl[MC:nd]ƴ\n[MC:ny]ŋcɗbnm,.?\n£¥€$%^&*()№℥\n~`ߪ}\\_߬߫߭+§∷†‡\nߩ]@#±/÷'\"«»\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b";
        private static final String GGO = "1234567890\u200c\nకగచజటడంాీూేో\nతదనపబమ్ిుెొ\nయరలవసహఅఆఇఉ\n౧౨౩౪౫౬౭౮౯౦\u200d\nఖఘఛఝఠఢఁఃైౌృౄ\nథధణఫభఞఈఊఎఏఐ\nఙశష豈ఱఒఓఔఋౠ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String GLK = "۱۲۳۴۵۶۷۸۹۰\nضصئقفغعهخحجچ\nشسيبلاتنمکگ\nؤۊزرذدپوأ\n!@#~٪^،*)(\nكةثً °×÷][}{\n؟|ى  آی,\\:؛\nظطژٰ'ٔ\"><";
        private static final String GU = "૧૨૩૪૫૬૭૮૯૦ડ\nૅઅેરતયુિોપ\nાસદ્ગહજકલટ\nઙષચવબનમ\n1234567890\nૉઆૈૃથઠૂીૌફ\nાશધ઼ઘઃઝખળ:\nઁઢછઞભણં\n1234567890\nઍએઐઋટઠઉઊઇઈ\nઅઆડઢ્ઓઔ–\n₹ઞઁ।॥’‘•—\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷†‡\n[]@#±/÷'\".«\n…<>!;:?,‹›";
        private static final String GU1 = "₹૧૨૩૪૫૬૭૮૯૦ૄૃ\nૌૈાીૂબહગદજડ઼\nોે્િુપરકતચટૉ\nંમનવલસષ।ય\nॐઍ[MC:ૅ][MC:્ર][MC:ર્][MC:જ્ઞ][MC:ત્ર][MC:ક્ષ][MC:શ્ર]()ઃઋ\nઔઐઆઈઊભઙઘધઝઢઞ\nઓએઅઇઉફરખથછઠઑ\nઁણનવળશષ।ય\n£¥€$%^&*()№\n~`{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?§,";
        private static final String HNN = "{\n\"title\":\"Hanunó'o\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ᜠᜡᜢᜣᜤᜥᜦᜧ\",\n\"ᜨᜩᜪᜫᜬᜭᜮᜯ\",\n\"[SHIFT]ᜰᜱᜲᜳ᜴[DEL]\",\n\"[TOOL][ALTGR:᜵][SPACE][][][SYM:᜶][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"\",\n\"\",\n\"[SHIFT]     [DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String HW = "{\"title\":\"手\",\"onScreen\":{\"main\":[\"\",\"\",\"\",\"\",\"[Tool][123:、][ALTGR:，][Space][][][SYM:。][Del][Enter]\"]}}";
        private static final String HY = "։ձյ՛,-.«»օռժ\nխվէրդեըիոբչջ՚\nաստֆկհճքլթփ\nզցգւպնմշղծ\n՜ՁՅ★–—և()ՕՌԺ\nԽՎԷՐԴԵԸԻՈԲՉՋ՞\nԱՍՏՖԿՀՃՔԼԹՓ\nԶՑԳՒՊՆՄՇՂԾ\n!@#$%^&*()[]\n՝և£®¥€•‹՚›|՜՞\n§՝™ƒ©„‘’«»+\n՟֊՜№{}≤≥?!\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String HY1 = "էթփձջ՞ևրչճժշ\nքոեռտըւիօպխծ\nասդֆգհյկլ:()\nզղցվբնմ«»\nԷԹՓՁՋ№֏ՐՉՃԺՇ\nՔՈԵՌՏԸՒԻՕՊԽԾ\nԱՍԴՖԳՀՅԿԼ;{}\nԶՂՑՎԲՆՄ<>\n1234567890-+\n!@#$%^&*®©[]\n՝՜՛֊|—_='\"\\/\n§™¥€£•~†?\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String IW = ";1234567890\n[SHIFT]קראטוןםפ[DEL]\nשדגכעיחלךף\nזסבהנמצתץ'\nְִֵֶַָֻ\nQWERTYUIOP\nASDFGHJKL\n[SHIFT]ZXCVBNM[DEL]\n:!@#$%^&*)(\nְֵֶַָֹֻּ׆נ\n₪ֲֳִׁׂ+ֱ־–\n?><][”„’‚\"\n><][}{_-=+\nQWERTYUIOP\nASDFGHJKL\n/ZXCVBNM\\";
        private static final String IWP = "1234567890\nקשערתטויופ\nאסדפגהחכל\nזךצובנמ\nְֱֲֳִֵֶַָֻ\nֿ豈#$%₪更車賈ף\n–滑„“”‘’ך串\n—ךץ‘ּןם\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷†‡\n[]@#±/÷'\".«\n…<>!;:?,‹›\n!@#$%^&*()\nqwertyuiop\nasdfghjkl'\n₪zxcvbnm\\";
        private static final String IWY = "ּ1234567890\n[SHIFT]קראטוןםפ[DEL]\nשדגכעיחלךף\nזסבהנמצתץ\nְֱֲֳִֵֶַָֻ\n;$€₪賈…ֿ־\n豈„“”車‘’串\n–—֞”֜’滑!?\n1234567890\n אָאַײַװוּפֿפּ\nשׂ  כּ יִײױ  \n  בּבֿנמצתּץ \n£¥€$%^&*()\n~`{}\\_-=|+§\n[]@#±/÷'\".\n…<>!;:?,‹›";
        private static final String JV = "{\n\"title\":\"ꦗꦮ\",\n\"onScreen\":{\n\"main\":[\n\"꧋ꦉꦊ꧑꧒꧓꧔꧕꧖꧗꧘꧙꧐\",\n\"ꦽꦿꦂꦁꦔꦧꦲꦒꦢꦗꦝꦚ\",\n\"ꦻꦴꦶꦸꦺꦼꦥꦫꦏꦠꦕꦛ\",\n\"[SHIFT]ꦾꦃꦤꦩꦮꦭꦱꦪ꧀[DEL]\",\n\"[TOOL][ALTGR:꧈][SPACE][][][SYM:꧉][ENTER]\"\n],\n\n\"shifted\":[\n\"꧊꧞꧟ꧏꦋ꧌꧍꧁꧂꧃꧄꧅ꦀ\",\n\"ꦵ꧆꧇ꦹꦷꦨꦐꦓꦣꦙꦞꦘ\",\n\"ꦄꦆꦈꦌꦎꦅꦦꦬꦑꦡꦖꦜ\",\n\"[SHIFT]ꦍꦇꦟ꦳꧈꧉xꦯꦰ?[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String JW = "١٢٣٤٥٦٧٨٩٠\nقۋعرتيوىهڤ\nاسدفݢءجكل\nزخچۏبنم\n٪ًٌٍَُِّْ؟\nْڠغثطظُۑةّ\nآشضأگحإڬِ\nذژصؤپڽئ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String K1 = "1234567890\nㅂㅈㄷㄱㅅㅗㅐㅔ\nㅁㄴㅇㄹㅎㅓㅏㅣ\nㅋㅌㅊㅍㅜㅡ\n!@#$%^&*()\nㅃㅉㄸㄲㅆㅛㅒㅖ\n     ㅕㅑ \n    ㅠ \n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String K3 = "ㅎㅆㅂㅛㅠㅑㅖㅢㅜㅋ\nㅅㄹㅕㅐㅓㄹᄃㅁㅊㅍ\nㅇㄴㅣㅏㅡㄴㅇᄀᄌᄇㅌ\nㅁㄱㅔㅗㅜᄉㅎ\nㄲㄺㅈㄿㄾ=“”'~\nㅍㅌㄵㅀㄽ56789\nㄷㄶㄼㄻㅒ01234\nㅊㅄㅋㄳ?-\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String KA = "ჶ„ჳ“ჱ№ჲ§ჵჴ\nღჯუკენგშწზხც\nფძვთაპროლდჟ\nჭჩყსმიტქბჰ\n1234567890\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String KAP = "1234567890\nქწერტყუიოპ\nასდფგჰჯკლ\nზხცვბნმ\n„“!@#$%—–°\n-ჭჱღთჸ-ჲ--\nჺშ-ჶჹჵჟჷ-\nძჴჩჳ-ჼN\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String KK = "1234567890\nچۋءرتيۇڭوپ\nھسداەىقكل\nزشعۆبنم\n«»٬ـ؟؛❊°٫٪\n!@#$%^&*()\n<>―فگحج/\n؟؛ـ:ء-'\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐";
        private static final String KKP = "1234567890\nچۋءرتيۇىوپ\nاسدفگحجكل\nزشعۋبنم\n٪ًٌٍَُِّْ؟\n-+ە{}*ۈـۆ'\n@ش][❊ھچق\nژحض:؛ڭ\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐";
        private static final String KL = "꤀꤁꤂꤃꤄꤅꤆꤇꤈꤉\nꤠꤎꤙꤚꤣꤤꤥꤞꤓꤑꤘ\nꤊꤔꤛꤢ꤬꤭ꤒꤟꤕꤜꤍ\nꤡꤌꤏꤋꤗꤖꤝꤐ꤯\n1234567890\n \n ꤦꤧꤨꤩꤪ꤮ \n     \n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String KM = "១២៣៤៥៦៧៨៩០ឥឲ\nឆឹេរតយុិោផៀឪ\nាសដថងហ្កលើ់ឮ\nឋខចវបនមឦ។៊\nឝៗ៑៛ឞ៍័៏ឰឳ៌៎\nឈឺែឬទួូីៅភឿឧ\nឫៃឌធអះញគឡ៖៉ឭ\nឍឃជៈពណំឱ៕ឯ\n!@#$%^&*()ៜ៝\n×ឨឱឩឳ៙៚[]{}\n~`៛£¥€;:'\"៘\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String KN = "೧೨೩೪೫೬೭೮೯೦ೃ\nೌೈಾೀೂಬಹಗದಜಡೊ\nೋೇ್ಿುಪರಕತಚಟ\nೆಂಮನವಲಸಯ\n1234567890ಃ\nಔಐಆಈಊಭಙಘಧಝಢಞ\nಓಏಅಇಉಫಱಖಥಛಠ\nಎಒಣಋಳಶಷ|\n!@#$%^&*()್\n[]{}\\_-=|+ೄ\n~`£¥€;:'\"ೖ\n…<>/±÷,.?ೕ\n1234567890\nqwertyuiop\nasdfghjkl'\n₹zxcvbnm\\";
        private static final String KS = "1234567890\nㅂㅈㄷㄱㅅㅛㅕㅑㅐㅔ\nㅁㄴㅇㄹㅎㅗㅓㅏㅣ\nㅋㅌㅊㅍㅠㅜㅡ\n!@#$%^&*()\nㅃㅉㄸㄲㅆ   ㅒㅖ\n         \n       \n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String KU = "{\n\"title\": \"kurdish\",\n\"onScreen\": {\n\"main\": [\n\"۱۲۳۴۵۶۷۸۹۰\",\n\"[U+0642][U+06A4][U+0641][U+063A][U+0639][U+06BE][U+06D5][U+062E][U+062D][U+062C][U+0686]\",\n\"[U+0634][U+0633][U+06CE][U+06CC][U+0628][U+0644][U+0627][U+062A][U+0646][U+0645][U+06A9]\",\n\"[SHIFT][U+0698][U+0632][U+0695][U+0631][U+062F][U+06C6][U+0648][U+067E][DEL]\",\n\"[TOOL][ALTGR:،][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\": [\n\"!؟()«»٪-/\",\n\"[U+064F][U+066B][U+060C][U+061B].:\",\n\"[U+0636][U+0635][U+064A][U+0626] [U+06B5][U+0622] [U+0650][U+064E] [U+06AF]\",\n\"[SHIFT] [U+0651][U+0640][U+2026] [U+064B] [U+062B][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:[U+200C]][ENTER]\"\n]\n}\n}";
        private static final String KXF = "{\n\"title\":\"Kawyaw2\",\n\"onScreen\":{\n\"main\":[\n\"1234567890[MC:[U+0302][U+030C]]\",\n\"wertyuiop\",\n\"asd[U+0300]ghjkl\",\n\"[SHIFT][U+0324]c[U+030C]bnm[U+0302][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}";
        private static final String L = "pfmlj43210\nqbyurso765\nkcdtheaz8\nxgvwni9\nPFMLJ43210\nQBYURSO765\nKCDTHEAZ8\nXGVWNI9\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String LB1 = "[MC:𐀀][MC:𐀁][MC:𐀂][MC:𐀃][MC:𐀄][MC:𐀅][MC:𐀆][MC:𐀇][MC:𐀈][MC:𐀉][MC:𐀊]\n[MC:𐀋][MC:𐀍][MC:𐀎][MC:𐀏][MC:𐀐][MC:𐀑][MC:𐀒][MC:𐀓][MC:𐀔][MC:𐀕][MC:𐀖]\n[MC:𐀗][MC:𐀘][MC:𐀙][MC:𐀚][MC:𐀛][MC:𐀜][MC:𐀝][MC:𐀞][MC:𐀟][MC:𐀠][MC:𐀡]\n[MC:𐀢][MC:𐀣][MC:𐀤][MC:𐀥][MC:𐀦][MC:𐀨][MC:𐀩][MC:𐀪][MC:𐀫][MC:𐀬][MC:𐀭]\n[MC:𐀮][MC:𐀯][MC:𐀰][MC:𐀱][MC:𐀲][MC:𐀳][MC:𐀴][MC:𐀵][MC:𐀶][MC:𐀷][MC:𐀸]\n[MC:𐀹][MC:𐀺][MC:𐀼][MC:𐀽][MC:𐀿][MC:𐁀][MC:𐁁][MC:𐁂][MC:𐁃][MC:𐁄][MC:𐁅]\n[MC:𐁆][MC:𐁇][MC:𐁈][MC:𐁉][MC:𐁊][MC:𐁋][MC:𐁌][MC:𐁍][MC:𐁐][MC:𐁑][MC:𐁒]\n[MC:𐁓][MC:𐁔][MC:𐁕][MC:𐁖][MC:𐁗][MC:𐁘][MC:𐁙][MC:𐁚][MC:𐁛][MC:𐁜][MC:𐁝]\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String LEP = "{\n\"title\":\"Limbu\",\n\"onScreen\":{\n\"main\":[\n\"᱀᱁᱂᱃᱄᱅᱆᱇᱈᱉\",\n\"ᰀᰁᰂᰃᰄᰅᰆᰇᰈᰉ\",\n\"ᰊᰋᰌᰍᰎᰏᰐᰑᰒᰓ\",\n\"[SHIFT]ᰔᰕᰖᰗᰘᰙᰚᰛ[DEL]\",\n\"[TOOL][ALTGR:᰻][SPACE][][][SYM:᰼][ENTER]\"\n],\n\"shifted\":[\n\"?!᰽᰾᰿ᱍᱎᱏ,.\",\n\"ᰜᰝᰞᰟᰠᰡᰢᰣᰤᰥ\",\n\"ᰦᰧᰨᰩᰪᰫᰬᰭᰮᰯ\",\n\"[SHIFT]ᰰᰱᰲᰳᰴᰵᰶ᰷[DEL]\",\n\"[TOOL][ALTGR:᰻][SPACE][][][SYM:᰼][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String LIF = "{\n\"title\":\"Limbu\",\n\"onScreen\":{\n\"main\":[\n\"◌᥇᥈᥉᥊᥋᥌᥍᥎᥏᥆\",\n\"ᤪᤎᤓᤆᤋᤌᤃᤅᤕᤇᤧᤣ\",\n\"ᤒᤁᤔᤠᤏᤈᤘᤐᤡᤛᤢ\",\n\"[SHIFT]ᤙᤜᤀᤂᤍᤗᤑ᤻[DEL]\",\n\"[TOOL][ALTGR:।][SPACE][][][SYM:॥][ENTER]\"\n],\n\"shifted\":[\n\"ᤲ१२३४५६७८९०\",\n\",.$%ᤳ/ᤷᤱᤩᤄᤨᤦ\",\n\"!ᤰᤶᤖᤴ@ᤫᤵ;:ᤥ\",\n\"[SHIFT]᥅᥄᤹()ᤸ᤺?[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String LIFQ = "{\n\"title\":\"Limbu\",\n\"onScreen\":{\n\"main\":[\n\"◌᥇᥈᥉᥊᥋᥌᥍᥎᥏᥆\",\n\"ᤤᤘᤧᤖᤋᤕᤢᤡᤨᤐ\",\n\"ᤠᤛᤍ᤻ᤃᤜᤈᤁᤗ\",\n\"[SHIFT]ᤅᤙᤆ᤹ᤒᤏᤔ[DEL]\",\n\"[TOOL][ALTGR:।][SPACE][][][SYM:॥][ENTER]\"\n],\n\"shifted\":[\n\"ᤲ1234567890\",\n\"ᤦᤫᤣᤪᤌᤩᤱᤵᤥᤑ\",\n\"ᤀᤚᤎᤷᤄᤳᤉᤂᤰᤸ\",\n\"[SHIFT]᥅᥄ᤇ᤺ᤓᤊᤴᤶ[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String LIS = "1234567890\nꓼꓪꓰꓣꓔꓬꓴꓲꓳꓑ\nꓮꓢꓓꓝꓖꓧꓙꓗꓡ\nꓜꓫꓚꓦꓐꓠꓟ\n!@#$%^&*()\nꓼꓽꓱꓤꓕYꓵꓺꓻꓒ\nꓯꓸꓷꓞꓨHꓩꓘꓶ\nꓹꓸꓛꓥꓭ꓾꓿\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String LO = "ຢຟໂຖຸູຄຕຈຂຊໍ\nົໄຳພະິີຮນຍບລ\nັຫກດເ້່າສວງ\nຜປແອຶືທມໃຝ\n໑໒໓໔໌ຼ໕໖໗໘໙豈\n更໐車_+賈滑ຣໜຽ-串\n句;.,:໊໋!?%=\n₭(ຯx龜龜ໆໝ$)\n\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm";
        private static final String MATH = "∀∁∂∃∄∅∆∇∈∉∊∋∌∍∎∏\n∐∑−∓∔∕∖∗∘∙√∛∜∝∞∟\n∠∡∢∣∤∥∦∧∨∩∪∫∬∭∮∯\n∰∱∲∳∴∵∶∷∸∹∺∻∼∽∾∿\n≀≁≂≃≄≅≆≇≈≉≊≋≌≍≎≏\n≐≑≒≓≔≕≖≗≘≙≚≛≜≝≞≟\n≠≡≢≣≤≥≦≧≨≩≪≫≬≭≮≯\n≰≱≲≳≴≵≶≷≸≹≺≻≼≽≾≿\n⊀⊁⊂⊃⊄⊅⊆⊇⊈⊉⊊⊋⊌⊍⊎⊏\n⊐⊑⊒⊓⊔⊕⊖⊗⊘⊙⊚⊛⊜⊝⊞⊟\n⊠⊡⊢⊣⊤⊥⊦⊧⊨⊩⊪⊫⊬⊭⊮⊯\n⊰⊱⊲⊳⊴⊵⊶⊷⊸⊹⊺⊻⊼⊽⊾⊿\n⪫⋁⋂⋃⋄⋅⋆⋇⋈⋉⋊⋋⋌⋍⋎⋏\n⋐⋑⋒⋓⋔⋕⋖⋗⋘⋙⋚⋛⋜⋝⋞⋟\n⋠⋡⋢⋣⋤⋥⋦⋧⋨⋩⋪⋫⋬⋭⋮⋯\n⋰⋱⋲⋳⋴⋵⋶⋷⋸⋹⋺⋻⋼⋽⋾⋿";
        private static final String MATH2 = "⨀⨁⨂⨃⨄⨅⨆⨇⨈⨉⨊⨋⨌⨍⨎⨏\n⨐⨑⨒⨓⨔⨕⨖⨗⨘⨙⨚⨛⨜⨝⨞⨟\n⨠⨡⨢⨣⨤⨥⨦⨧⨨⨩⨪⨫⨬⨭⨮⨯\n⨰⨱⨲⨳⨴⨵⨶⨷⨸⨹⨺⨻⨼⨽⨾⨿\n⩀⩁⩂⩃⩄⩅⩆⩇⩈⩉⩊⩋⩌⩍⩎⩏\n⩐⩑⩒⩓⩔⩕⩖⩗⩘⩙⩚⩛⩜⩝⩞⩟\n⩠⩡⩢⩣⩤⩥⩦⩧⩨⩩⩪⩫⩬⩭⩮⩯\n⩰⩱⩲⩳⩴⩵⩶⩷⩸⩹⩺⩻⩼⩽⩾⩿\n⪀⪁⪂⪃⪄⪅⪆⪇⪈⪉⪊⪋⪌⪍⪎⪏\n⪐⪑⪒⪓⪔⪕⪖⪗⪘⪙⪚⪛⪜⪝⪞⪟\n⪠⪡⪢⪣⪤⪥⪦⪧⪨⪩⪪⪫⪬⪭⪮⪯\n⪰⪱⪲⪳⪴⪵⪶⪷⪸⪹⪺⪻⪼⪽⪾⪿\n⫀⫁⫂⫃⫄⫅⫆⫇⫈⫉⫊⫋⫌⫍⫎⫏\n⫐⫑⫒⫓⫔⫕⫖⫗⫘⫙⫚⫛⫝̸⫝⫞⫟\n⫠⫡⫢⫣⫤⫥⫦⫧⫨⫩⫪⫫⫬⫭⫮⫯\n⫰⫱⫲⫳⫴⫵⫶⫷⫸⫹⫺⫻⫼⫽⫾⫿";
        private static final String ML = "ൊൺൻർൽൾ()ഃഋൃ\nൗൈാീൂബഹഗദജഡ\nോേ്ിുപരകതചട\nെംമനവലസയ\nഒ1234567890\nഔഐആഈഊഭങഘധഝഢ\nഓഏഅഇഉഫറഖഥഛഠ\nഎണഴഩശളഷഞ\n£¥€$%^&*()\n~`{}\\_-=|+§\n[]@#±/÷'\".\n…<>!;:?,‹›\n൧൨൩൪൫൬൭൮൯൦\nqwertyuiop\nasdfghjkl\n₹zxcvbnmൿ";
        private static final String ML2 = "ൗൺൻർൽൾ()ഃഋൃ\nൊൈാീൂബഹഗദജഡ\nോേ്ിുപരകതചട\nെംമനവലസയ\nഔ1234567890\nഒഐആഈഊഭ[MC:ങ്ങ]ഘധഝഢ\nഓഏഅഇഉഫറഖഥഛഠ\nഎണ[MC:ടി]ഴളശഷഞ\n£@₹$%^&*()\n[MC:യ്യ][MC:ക്ര][MC:പ്ര][MC:സ്ര][MC:ശ്ര][MC:മ്പ][MC:ങ][MC:ഗ്ഗ][MC:ദ്ദ][MC: ജ്ജ][MC:ഞ്ഞ]\n[MC:ങ്ക][MC:റ്റ]്[MC:ശ്ച][MC:ന്ത][MC:പ്പ][MC:്ര][MC:ക്ക][MC:ത്ത][MC:ച്ച][MC:ട്ട]\n[MC:ണ്ണ][MC:ഞ്ച][MC:ണ്ട][MC:മ്മ][MC:ന്ന][MC:്വ][MC:ല്ല][MC:സ്സ][MC:്യ][MC:ക്ഷ][MC:ന്റ]\n~`{}\\_-=|+§\n[]@#±/÷'\".\n…<>!;:?,‹›\n[MC:ണ്ഡ][MC:ദ്ധ][MC:ഞ്ജ][MC:ണ്ണ][MC:ന്മ][MC:വ്വ][MC:്ല][MC:ള്ള][MC:ശ്ശ][MC:സ്ഥ]";
        private static final String MM = "꯱꯲꯳꯴꯵꯶꯷꯸꯹꯰\nꯧꯩꯥ꯬ꯌꯕꯍꯒꯗꯖ\nꯣꯦꯑꯤꯎꯄꯔꯀꯇ\n꯬ꯪꯃꯅꯋꯂꯁ\n1234567890\nꯛꯆꯥ₹ꯠꯚꯉꯘꯙꯓ\n^ꯦ꯭ꯏꯨꯐꯞꯈꯊ\n꯫ ꯝꯟꯋꯜꯡ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String MNC = "᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐᠊\nᡮᠸᡝᡵᡨᠶᡠᡳᠣᡦ\nᠠᠰᡩᡶᡤᡥᠵᡴᠯᠩ\nᡯᡧᠴᡡᠪᠨᠮ豈\n~!@#¥%…\u200c\n[U+180B][U+180C][U+180D]ᡰTYᡡᡟ\nAᡧDFᡬᡭᡷᠺ\nᡰXᡱVBᠨ。.,\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String MNCN = "{\"title\":\"ᠠᠨᠠᠨᠳᠠ\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ᠸᠡᠷᠲᠶᠥᠢᠣ\",\n\"ᠠᠰᠳᠭᠬᠵᠯᠩ\",\n\"[SHIFT]ᠱᠴᠪᠨᠮ[DEL]\",\n\"[TOOL][ALTGR:᠊][SPACE][][][SYM:᠃][ENTER]\"\n],\n\n\"sym\":[\n\"№+-*÷=()/\\\\\",\n\"±_[]«»<>$₮\",\n\"@#'\\\";…~:!?\",\n\"[LOCK][ALTGR:⁈][SPACE][][][SYM:᠂][ENTER]\"\n],\n\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl\",\n\"zxcvbnm'\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\n\"shifted\":[\n\"᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐\",\n\"ᠹᠧ ₮\u180eᠦ:ᠤ\",\n\"᠋᠌᠍ᠻᠾᠽ()\",\n\"[SHIFT]᠁ᠼᠫ!?[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n]\n}\n}\n";
        private static final String MNCN2 = "{\"title\":\"TODO\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ᠣᠸᠡᠷᠲᠶᠦᠢᠥᠫ[]\",\n\"ᠠᠰᠳᠹᠭᠬᠵᠺᠯ︔᠋᠁\",\n\"[SHIFT]ᠽᠱᠴᠤᠪᠨᠮ᠂᠃·[DEL]\",\n\"[TOOL][ALTGR:᠊][SPACE][][][SYM:᠃][ENTER]\"\n],\n\n\"sym\":[\n\"№+-*÷=()/\\\\\",\n\"±_[]«»<>$₮\",\n\"@#'\\\";…~:!?\",\n\"[LOCK][ALTGR:⁈][SPACE][][][SYM:᠂][ENTER]\"\n],\n\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl\",\n\"zxcvbnm'\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\n\"shifted\":[\n\"᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐\",\n\"ᡂᠸᠧᠿᠲᠶᠦᠢᠥᠫ〈〉\",\n\"ᠠᠰᠳᠹᠭᠾᠵᠻᡀ᠄᠌︱\",\n\"[SHIFT]ᡁᠱᠼᠤᠪᠩᠮ《》︖[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n]\n}\n}\n";
        private static final String MP = "!ыёү:;[]шщ\nөеэртюуиопяъ\nасдфгхжклйь\nзчцвбнм\n№ЫЁҮ-*&₮ШЩ\nӨЕЭРТЮУИОПЯЪ\nАСДФГХЖКЛЙЬ\nЗЧЦВБНМ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String MS = "1234567890ещ\nфцужэнгшүзкъ\nйыбөахролдп\nячёсмитьвю\n№-\"₮:._,%?ЕЩ\nФЦУЖЭНГШҮЗКЪ\nЙЫБӨАХРОЛДП\nЯЧЁСМИТЬВЮ\n£¥€$%^&*()№₮\n~`{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?₽§,\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String MY = "၁၂၃၄၅၆၇၈၉၀\nဆတနမအပကငသစဟဩ\nေျိ္ွ့ြုူးဒ\nဖထခလဘညာယဈ၊\nၚၛၜၝဨဍဋရဂဳ\nဧရဣ၎ဤ၌ဥ၍ဉဏဿဪ\nဗှီ်၏ံဲဋဍဴဓၲ\nဇဌဃဠဝဂါဎဦ။\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm";
        private static final String MYP = "၁၂၃၄၅၆၇၈၉၀\nသဝရေတယိုခပ\nအစဒဖဂဟ်ကလ\nဇဆငဘဗနမ\nဋဃဌဏၛဩၝဴ()\nဉွဵုညဲူဳြဓထ\nံားါ္ျ၊။ၲ\nၞၟၠဍဧဨဣဥဎ\nဿဠ\n~`£¥€;:'\"?\n…<>/±÷,.‹›\n1234567890\n«∑é®†Ωœøπ•\næß∂ƒ©ªº∆≠∞\nΩ≈ç√∫µ≤≥÷";
        private static final String MYSA = "\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm";
        private static final String N = "1234567890\nxvlcwkhgfq\nuiaeosnrtdy\npzbmj\n!@#$%^&*()\nXVLCWKHGFQ\nUIAEOSNRTDY\nPZBMJ\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String NKO = "{\n\"title\":\"N’ko\",\n\"onScreen\":{\n\"main\":[\n\"[U+07D1][U+07EC][U+07F9][U+07F0][U+07F3][U+07EE][U+07ED][U+07F1][U+07EF][U+07EB]\",\n\"[U+07E5][U+07CD][U+07D9][U+07D5][U+07E6][U+07CE][U+07CC][U+07D0][U+07D4][U+07F5]\",\n\"[U+07CA][U+07DB][U+07D8][U+07DD][U+07DC][U+07E4][U+07D6][U+07DE][U+07DF][U+07F4]\",\n\"[SHIFT][U+07D7][U+07D3][U+07E3][U+07E1][U+07D2][U+07E2][U+07F6][DEL]\",\n\"[TOOL][ALTGR:[U+07F2]][SPACE][][][SYM:[U+07F8]][ENTER]\"\n],\n\n\"shifted\":[\n\"\",\n\"[U+07C1][U+07C2][U+07C3][U+07C4][U+07C5][U+07C6][U+07C7][U+07C8][U+07C9][U+07C0]\",\n\"[U+07FD][U+07CB][U+07FF][U+07DA][U+07E0][U+07E7] [U+07CF]\",\n\"[SHIFT][U+07FE][U+FD3E][U+FD3F][U+07FA][U+07F7][U+060C] [DEL]\",\n\"[LOCK][ALTGR:[U+061F]][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n\n";
        private static final String NKO2 = "{\n\"title\":\"N’ko\",\n\"onScreen\":{\n\"main\":[\n\"[U+07C1][U+07C2][U+07C3][U+07C4][U+07C5][U+07C6][U+07C7][U+07C8][U+07C9][U+07C0]\",\n\"[U+07D4][U+07E7][U+07E0][U+07E2][U+07E5][U+07E6][U+07D9][U+07D7][U+07DC][U+07E1][U+07E4][U+07D2]\",\n\"[U+07CF][U+07CE][U+07CD][U+07CC][U+07CB][U+07CA][U+07D6][U+07DD][U+07E3][U+07D5][U+07D3]\",\n\"[SHIFT][U+07D0][U+07F5][U+07F4][U+07EC][U+07EB][U+07DF][U+07DB][U+07D8][U+07DE][DEL]\",\n\"[TOOL][ALTGR:[U+07F2]][SPACE][][][SYM:[U+07F8]][ENTER]\"\n],\n\n\"shifted\":[\n\"[U+07C1][U+07C2][U+07C3][U+07C4][U+07C5][U+07C6][U+07C7][U+07C8][U+07C9][U+07C0]\",\n\"[U+07E8][U+07E9][U+07EA][U+20AC]\",\n\"[U+07F6]#&*-+=()[U+FD3E][U+FD3F]\",\n\"[SHIFT][U+07D1][U+07F1]/[U+07EF][U+07F0][U+07ED][U+07EE][U+07F3]_[DEL]\",\n\"[LOCK][ALTGR:[U+061F]][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n\n";
        private static final String NQ = "१२३४५६७८९०\nटौेरतयुिोपइए\nासदउगहजकल\nषडचवबनम्\nॐ#%/&*()॥।\nठऔैृथञूीओफईऐ\nआशधऊघअझखऽ\nऋढछँभणंङ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String NS = "श।॥घछटठडढणङ्\nऊधभचतथगषयउृे\nबकमानजवपिसु\nहअखदलफोर\nॐ१२३४५६७८९०ं\nऐ    ञ  इएैझ\n  ँआ    ईीू\n ऋ  ःौओऔ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String OR = "୧୨୩୪୫୬୭୮୯୦ୃ\nୌୈାୀୂହଗଦଜଡ଼\nୋେ୍ିୁପରକତଚଟ\nୟଂମନବଲସଯ\n豈更車賈滑串ଃଋ\nଔଐଆଈଊଙଘଧଝଢଞ\nଓଏଅଇଉଫରଖଥଛଠ\nୱଁଣଳଭଶଷଯ଼\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String OTK = "[MC:𐰀][MC:𐰁][MC:𐰂][MC:𐰃][MC:𐰄][MC:𐰅][MC:𐰆][MC:𐰇][MC:𐰈][MC:𐰉]\n[MC:𐰊][MC:𐰋][MC:𐰌][MC:𐰍][MC:𐰎][MC:𐰏][MC:𐰐][MC:𐰑][MC:𐰒][MC:𐰓]\n[MC:𐰔][MC:𐰕][MC:𐰖][MC:𐰗][MC:𐰘][MC:𐰙][MC:𐰚][MC:𐰛][MC:𐰜][MC:𐰝]\n[MC:𐰞][MC:𐰟][MC:𐰠][MC:𐰡][MC:𐰢][MC:𐰣][MC:𐰤][MC:𐰥]\n[MC:𐰦][MC:𐰧][MC:𐰨][MC:𐰩][MC:𐰪][MC:𐰫][MC:𐰬][MC:𐰭][MC:𐰮][MC:𐰯]\n[MC:𐰰][MC:𐰱][MC:𐰲][MC:𐰳][MC:𐰴][MC:𐰵][MC:𐰶][MC:𐰷][MC:𐰸][MC:𐰹]\n[MC:𐰺][MC:𐰻][MC:𐰼][MC:𐰽][MC:𐰾][MC:𐰿][MC:𐱀][MC:𐱁][MC:𐱂][MC:𐱃]\n[MC:𐱄][MC:𐱅][MC:𐱆][MC:𐱇][MC:𐱈][MC:\u10c49][MC:\u10c4a][MC:\u10c4b]\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String OTO = "1234567890\nẹwertyuiop\nasdfghjklọ'\nzxạụbnm\n!@#$%^&*()\nẸWERTYUIOP\nASDFGHJKLỌ'\nZXẠỤBNM\n£¥€$%^&*()№\nq\\ë{}ýüïö-\nä[]@#/+'\"ñ=\nž!cv;:?\n[U+0300][U+0301][U+0302][U+030C]¨-≠=+÷\n―∑ə®†Ωœøπ\næß∂ðƒ©ªº∆\nʒΩ≈ç√<>•·";
        private static final String PA = "੧੨੩੪੫੬੭੮੯੦\nਤਾੲਰਟੇੁਿੋਪ\nੳਸਦਡਗਹਜਕਲਞ\nਜ਼ਣਚਵਬਨਮਫ਼\nੴਂੵਁ।॥ੂੱ\nਥਂਓਃਠੈੂੀੌਫ\nਅਸ਼ਧਢਘ੍ਝਖਲ਼ਙ\nਗ਼ਯਛੜਭੰੱਖ਼\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String PA1 = "੧੨੩੪੫੬੭੮੯੦ੰ\nੳਅੇਰਤਯੁਿੋਪੱ\nਾਸਦ੍ਗਹਜਕਲ\nਙੜਚਵਬਨਮ\nਅਐਢਠਊਈਇਔ।॥\nੲਆੈਏਥਟੂੀੌਫਉ\nਓਸ਼ਧ਼ਘਝਖਲ਼\nਹਛੴਞਭਣਂ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String PS = "۱۲۳۴۵۶۷۸۹۰\nضصثقفغعهخحجچ\nشسیبلاتنمکګ\nۍېزرذدړوږ\n«»٬ـ؟؛؋°٫٪\nًٌٍَُِّْځڅ\nښئيپأآټڼةكگ\nظطژءإډؤۇۉ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String PWO = "ကခဂဎင ါံ့ဲုူိီ\nစဇဆၡည ၪ့ၫ့ၩ့ၠြျွဧၦှ\nတထဒနပ ၧၪၫၩၬၭၨး\nဖဘမယရ လဝၥဟအ \n၁၂၃၄၅ !@#$%\n၆၇၈၉၀ ^&*_=\n(){}\\ -+|?\n[]<>/ ~£©»\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String PWOP = "၁၂၃၄၅၆၇၈၉၀\nဆတနမအပကငၥစဧ\nၧျိၭါ့ြုူးဒ\nဖထခလဘၪၩယၫ\"\nည@\\/ရၠ့ဂ()-+\n=ၠနၪ့ၩ့ၦွ့.လဝဟ\nၡအီၬွံဲုူၨ\nဇှဎျ့လညန,ၫ့\"\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String Q = "1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n!@#$%^&*()\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String Q1 = "{\n\"title\":\"BenQ\",\n\"onScreen\":{\n\"main\":[\n\"qwertyuiop\",\n\"asdfghjkl\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[TOOL][LANGS],[SPACE][][].[ENTER][]\"\n],\n\n\"altGr\":[\n\"1234567890№§\",\n\"~`@#±/\\\\'\\\"«»\",\n\"…<>!;:?,‹›\",\n\"[LOCK][SYM],[SPACE][][].[ENTER][]\"\n],\n\n\"sym\":[\n\"[]{}\\\\_-=|+\",\n\"£¥€$%^&*()№\",\n\"ʒΩ≈ç√þ∫ŋµ≤≥÷\",\n\"[LOCK][ALTGR],[SPACE][][].[ENTER][]\"\n]\n}\n}\n\n\n";
        private static final String Q4 = "\nqwertyuiop\nasdfghjkl\nzxcvbnm\n\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n\n1234567890№§\n~`@#±/\\'\"«»\n…<>!;:?,‹›\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n[]{}\\_-=|+\n£¥€$%^&*()№\nʒΩ≈ç√þ∫ŋµ≤≥÷";
        private static final String QA = "[4D:12345][4D: [HOME][COPY][END][PASTE]][4D: [LEFT][UP][RIGHT][DOWN]][4D: [DEL][CUT][FDEL][WDEL]][4D:67890]\nqwertyuiop\nasdfghjkl\nzxcvbnm\n\n\n\n\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String QS = "{\n  \"title\":\"qwerty (split)\",\n   \"onScreen\":{\n   \"main\":[\n      \"qwert [4D:1[UNDO] [REDO] ][][4D:2 [PGUP] [PGDN]][][4D:3[SEARCH] [TAB] ][] yuiop\",\n      \"asdfg [4D:4[Home] [End] ][][4D:5[LEFT][UP][RIGHT][DOWN]][][4D:6[Del] [Del→] ][] hjkl'\",\n      \"[Shift]zxcv [4D:7[CUT] [COPY]  ][][4D:8[COPY] [PASTE] ][][4D:9[|←Del] [TRANSLATE] ][] bnm?[Del]\",\n      \"[Tool][ALTGR:,][Space][][][][][4D:*    ][][4D:0 [ALL] [123]][][4D:#    ][][Space][][][][][SYM:.][Enter]\"\n    ],\n    \"sym\":[\n      \"!@#$%  [4D:1[UNDO] [REDO] ][][4D:2 [PGUP] [PGDN]][][4D:3[SEARCH] [TAB] ][]  ^&*()\",\n      \"~`{}\\\\  [4D:4[Home] [End] ][][4D:5[LEFT][UP][RIGHT][DOWN]][][4D:6[Del] [Del→] ][]  _-=|+\",\n      \"[Shift]…<>—  [4D:7[CUT] [COPY]  ][][4D:8[COPY] [PASTE] ][][4D:9[|←Del] [TRANSLATE] ][]  /\\\":;[Del]\",\n      \"[LOCK][ALTGR:,][Space][][][][][4D:*    ][][4D:0 [ALL] [123]][][4D:#    ][][Space][][][][][SYM:.][Enter]\"\n    ]\n  }\n} \n";
        private static final String QWE = "\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String R = "01234jlmfp\n567qorsuyb\n8zaehtdck\n9xinwvg\n01234JLMFP\n567QORSUYB\n8ZAEHTDCK\n9XINWVG\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String REJ = "{\n\"title\":\"Rejang\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ꤽꤴꤱꤿꥈꥋ[DEL]\",\n\"ꥁꤺꤼꤲꥉꥍ\",\n\"[SHIFT]ꤷꤵꤸꥀꥇ꥓\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"ꤾꤳꤰꤻꥌꥎꥐ\",\n\"ꥆꤹꥅꥃꥑꥒ\",\n\"[SHIFT]ꤶꥄꥂ꥟ꥊꥏ\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String S2 = "{\n\"title\": \"Sorani\",\n\"onScreen\": {\n\"main\": [\n\"١٢٣٤٥٦٧٨٩٠\",\n\"قوەرتیئعۆپ\",\n\"اسدفگهژکل\",\n\"[SHIFT]زخجڤبنم[DEL]\",\n\"[TOOL][ALTGR:،][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\": [\n\"!@#$%^&*()\",\n\"[U+061F][MC:[U+0648][U+0648]][U+064A][U+0695][U+0637][U+06CE][U+0621][U+062D][U+0676][U+062B]\",\n\"[U+0622][U+0634][U+0630][U+0625][U+063A][U+200C][U+0623][U+0643][U+06B5]\",\n\"[SHIFT][U+0636][U+0635][U+0686][U+0638][U+0649][U+0629][U+0640][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}";
        private static final String SAT = "᱐᱑᱒᱓᱔᱕᱖᱗᱘᱙\nᱚᱛᱜᱝᱞᱟᱠᱡᱢᱣ\nᱤᱥᱦᱧᱨᱩᱪᱫᱬᱭ\nᱮᱯᱰᱱᱲᱳᱴᱵᱶᱷ\nᱸᱹᱺᱻᱼᱽ᱾᱿₹\nqwertyuiop\nasdfghjkl\nzxcvbnm\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String SD = "1234567890ڏڌ\nقصيرتٿعڳوپڇچ\nاسدفگھجڪلکڱڍ\nزخطڀبہنمئـ\n٪’‘ًٌٍُْٰٖ)(\nَضِڙٽثغ۽ؤ”ڃڄ\nآشڊڦ“حُۡ:؛ـٺ\nذّظءٻهڻ۾ى؟\n۱۲۳۴۵٦۷۸۹۰><\n!٪][}{_-=|+~\n°•؎ؓٗؑؐؒ:؛'\"\nﷻﷲ۞ﷺ»«ى/\\﷽\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String SGA = "ကခဂဃင ါံ့ဲုူိီ\nစဆၡည ၢ်ၣ်ာ်ၠြျွဧပှ\nတထဒနပ ှၢၤ်ာှုၣး\nဖဘမယရ လဝသဟအ \n၁၂၃၄၅ !@#$%\n၆၇၈၉၀ ^&*_=\n(){}\\ -+|?\n[]<>/ ~£©»\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String SGAP = "၁၂၃၄၅၆၇၈၉၀\nဆတနမအပကငသစဟ\nတျိ်ါ့ြုူးဒ\nဖထခလဘညာ်ယၣ်\"\nည@\\/ရၠ့ဂ()-+\n=ှုၤနပှွ့.ှ့ဝဧ\nၡှီၠွံဲုူ*\nဇၢဃျ့{}#,ၢ်\"\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String SH1 = "{\n\"title\":\"Shavian\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[MC:𐑶][MC:𐑢][MC:𐑧][MC:𐑮][MC:𐑑][MC:𐑭][MC:𐑳][MC:𐑦][MC:𐑪][MC:𐑐]\",\n\"[MC:𐑩][MC:𐑕][MC:𐑛][MC:𐑓][MC:𐑜][MC:𐑣][MC:𐑘][MC:𐑒][MC:𐑤]\",\n\"[SHIFT][MC:𐑟][MC:𐑻][MC:𐑗][MC:𐑝][MC:𐑚][MC:𐑯][MC:𐑥][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\n\"shifted\":[\n\"!@#$%^&*()\",\n\"[MC:𐑬][MC:𐑾][MC:𐑱][MC:𐑸][MC:𐑔][MC:𐑷][MC:𐑫][MC:𐑰][MC:𐑴][MC:𐑹]\",\n\"[MC:𐑨][MC:𐑖][MC:𐑼][MC:𐑲]·[MC:𐑞][MC:𐑡]\",\n\"[SHIFT][MC:𐑠][MC:𐑺][MC:𐑽][MC:𐑿]·[MC:𐑙][MC:𐑵][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n";
        private static final String SHN = "႑႒႓႔႕႖႗႘႙႐\nဵဝေ်ထယုိႆၽ\nဢသတႂၵႁၸၶလႈ\nွႉငၢပၼမႇ\n1234567890\nႅျႄရ豈ၺူီႊ更車\nံႀၻၾၵ賈滑串ျး\n႞့ြႃၿ႟၊။\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\nႋႌႍႎႏႚႛႜႝ\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷";
        private static final String SHN1 = "႑႒႓႔႕႖႗႘႙႐\nၸတၼမဢပၵငဝႁ\nေႄိ်ွႉႇုူႈ\nၽထၶလယၺၢ\nꧡꧢꧤၹႀꩦꩧꩨꩩံ\nꩡၻꧣ႞ြၿၷရသ႟\nဵႅီႂႂ့်ႆုူး\nၾꩪꧠꩮျႊႃ\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm";
        private static final String SI = "{\n\"title\":\"Sinhala\",\n\"onScreen\":{\n\"main\":[\n\"[MC:්\u200dර]ේෛොෝෞෟඈඏ\",\n\"ුඅැරඑහමසදචඤ\",\n\"්ිාෙටයවනකත\",\n\"[SHIFT]ංජඩඉබපලග[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\":[\n\"[MC:ර්\u200d]ඳඟඬඒඳආඇ෴\",\n\"ූඋෑඍඔශඹෂධඡඥ\",\n\"ෟීෘෆඨ[MC:්\u200dය][MC:ළු]ණඛථඕ\",\n\"[SHIFT]ඃඣඪඊභඵළඝ[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n\n";
        private static final String SJO = "᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐᠊\nᡮᠸᡝᠷᡨᠶᡠᡞᠣᡦ\nᠠᠰᡩᡫᡤᡥᡪᡣᠯᡢ\nᡯᡧᠴᡡᠪᠨᠮᡞ\n~!@#¥%…\u200c\n[U+180B][U+180C][U+180D]ᡰTYᡡᡟ\nAᡧDFᡬᡭᡲᠺ\nᡰXᡱVBᠨ。.,\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String SOM = "[MC:𐒡][MC:𐒢][MC:𐒣][MC:𐒤][MC:𐒥][MC:𐒦][MC:𐒧][MC:𐒨][MC:𐒩][MC:𐒠]\n[MC:𐒎][MC:𐒓][MC:𐒗][MC:𐒇][MC:𐒂][MC:𐒕][MC:𐒚][MC:𐒘][MC:𐒙][MC:𐒀]\n[MC:𐒖][MC:𐒈][MC:𐒆][MC:𐒍][MC:𐒌][MC:𐒔][MC:𐒃][MC:𐒏][MC:𐒐]\n[MC:𐒄][MC:𐒋][MC:𐒁][MC:𐒒][MC:𐒑]\n!@#$%^&*()´\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String SS = "1234567890\nљњертзуиопш\nасдфгхјклчћ\nѕџцвбнмђж\n!”#$%&/()=\nЉЊЕРТЗУИОПШ\nАСДФГХЈКЛЧЋ\nЅЏЦВБНМЂЖ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String SU = "{\n\"title\":\"ᮣᮤᮥ\",\n\"onScreen\":{\n\"main\":[\n\"ᮣᮤᮥᮦᮧᮨᮩ᮪ᮭ\",\n\"ᮃᮄᮅᮆᮇᮈᮉᮊᮋᮌᮍ\",\n\"ᮎᮏᮐᮑᮒᮓᮔᮕᮖᮗᮘ\",\n\"[SHIFT]ᮙᮚᮛᮜᮝᮞᮟᮠ[DEL]\",\n\"[TOOL][ALTGR:, ][SPACE][][][SYM:. ][ENTER]\"\n],\n\n\"shifted\":[\n\"ᮀᮁᮂ᮫ᮬ\",\n\"᮱᮲᮳᮴᮵᮶᮷᮸᮹᮰!\",\n\"ᮮᮯᮺᮻᮼᮽᮾᮿᮡᮢ?\",\n\"[SHIFT]᳀᳁᳂᳃᳄᳅᳆᳇[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String SUP = "{\n\"title\":\"ᮞᮥᮔ᮪ᮓ\",\n\"onScreen\":{\n\"main\":[\n\"᮱᮲᮳᮴᮵᮶᮷᮸᮹᮰ᮢ\",\n\"ᮋᮝᮨᮛᮒᮚᮥᮤᮧᮕ᮫\",\n\"᮪ᮞᮓᮖᮌᮠᮏᮊᮜᮩᮍ\",\n\"[SHIFT]ᮐᮟᮎᮗᮘᮔᮙᮦ[DEL]\",\n\"[TOOL][ALTGR:, ][SPACE][][][SYM:. ][ENTER]\"\n],\n\n\"shifted\":[\n\"᳀᳁᳂᳃᳄᳅᳆᳇ᮀᮁᮣ\",\n\"ᮾᮭᮈᮻᮒᮡᮅᮄᮇᮕᮑ\",\n\"ᮃᮯᮓᮖᮌᮂᮏᮯᮼᮉᮮ\",\n\"[SHIFT]ᮐᮟᮎᮗᮽᮿᮬᮆ[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String SY = "\u070f1234567890-=\nܔܨܖܩܦܜܥܗܞܚܓܕ\nܫܣܝܒܠܐܬܢܡܟܛ\n][ܤܪܧ܀.ܘܙ܇\n̮!̥̊݉♰♱܊»)(«+\nܰܳܶܺܽ݀݁̈̄̇̃݊\nܑܱܴܷܻܾ،̤̱̣̰\nܸܼܹ݂ܲܵܿـ؛؟\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String SYL = "ꠀꠁꠂꠃꠄꠅ꠆ꠇꠈꠉꠊ\nꠋꠌꠍꠎꠏꠐꠑꠒꠓꠔꠕ\nꠖꠗꠘꠙꠚꠛꠜꠝꠞꠟꠠ\nꠡꠢꠣꠤꠥꠦꠧ\n১২৩৪৫\n৬৭৮৯০\n \n꠨꠩꠪꠫\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String T = "1234567890-ˆ\nfgğıodrnhpqw\nuieaütkmlyş\njövcçzsbx\n!@#$%^&*()_ˆ\nFGĞIODRNHPQW\nUİEAÜTKMLYŞ\nJÖVCÇZSBX\n!@#$%^&*()_+\n~`{}\\_-=|+§∷†\n[]£₺€;:'\".‡\n…<>/±÷?,‹›\n¡™“‘[|]•«º≈œ\nƒ¶#^ø∂®~^π…≥\n≠`´å@†¨µ¬₤æ\n∆¨√ç¯Ω§∫∑";
        private static final String T91 = "{\"title\":\"123(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2abcæ][4D:3def#][4D:- [COPY] [PASTE]]\",\n\"[LEFT][4D:4ghi`][4D:5jkl÷][4D:6mnoœ][RIGHT]\",\n\"[SHIFT][4D:7pqrs][4D:8tuv~][4D:9wxyz][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
        private static final String T92 = "{\"title\":\"2abc\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][1+4:1'@\\\"*][1+4:2abc][1+4:3def#][4D:- [COPY] [PASTE]]\",\n\"[LEFT][1+4:4ghi*][1+4:5jkl][1+4:6mnoœ][RIGHT]\",\n\"[SHIFT][1+4:7pqrs][1+4:8tuv~][1+4:9wxyz][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
        private static final String T9bh = "{x\"title\":\"2ABC(4Direction)\",\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:一1][4D:丨2][4D:ノ3][4D:? [COPY] [PASTE]]\",\n\"[4D:+][4D:ヽ4][4D:乙5][4D:6    ][4D:!]\",\n\"[SHIFT][4D:7    ][4D:8[LEFT][UP][RIGHT][DOWN]][4D:9    ][DEL]\",\n\"[TOOL][ALTGR:，][SPACE][][SYM:。][ENTER]\"],\"shifted\":[\"[4D:0 [CUT] [ALL]][4D:一1][4D:丨2][4D:ノ3][4D:? [COPY] [PASTE]]\",\n\"[4D:+][4D:ヽ4][4D:乙5][4D:6    ][4D:!]\",\n\"[SHIFT][4D:7    ][4D:8[LEFT][UP][RIGHT][DOWN]][4D:9    ][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
        private static final String T9bhBq = "{x\"title\":\"2ABC(4Direction)\",\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:一1][4D:丨2][4D:ノ3][4D:? [COPY] [PASTE]]\",\n\"[4D:+][4D:ヽ4][4D:乙5][4D:6    ][4D:!]\",\n\"[SHIFT][4D:7    ][4D:8[LEFT][UP][RIGHT][DOWN]][4D:9    ][DEL]\",\n\"[TOOL][LANGS][ALTGR:，][SPACE][][SYM:。][ENTER][]\"],\"shifted\":[\"[4D:0 [CUT] [ALL]][4D:一1][4D:丨2][4D:ノ3][4D:? [COPY] [PASTE]]\",\n\"[4D:+][4D:ヽ4][4D:乙5][4D:6    ][4D:!]\",\n\"[SHIFT][4D:7    ][4D:8[LEFT][UP][RIGHT][DOWN]][4D:9    ][DEL]\",\n\"[LOCK][LANGS][ALTGR:,][SPACE][][SYM:.][ENTER][]\"]}}";
        private static final String T9el = "{\"title\":\"2ABC(4Direction)\",\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2αβγ`][4D:3δεζ¨][4D:- [COPY] [PASTE]]\",\"[4D:+[LEFT][UP][RIGHT][DOWN]][4D:4ηθι´][4D:5κλμ᾽][4D:6νξο΅][4D:-[LEFT][UP][RIGHT][DOWN]]\",\"[SHIFT][4D:7πρσς][4D:8τυφ῍][4D:9χψω῎][DEL]\",\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
        private static final String T9hy = "{\"title\":\"123(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0ևօֆ][4D:1աբգդ][4D:2եզէը][4D:3թժիլ][4D:- [COPY] [PASTE]]\",\n\"[LEFT][4D:4խծկհ][4D:5ձղճմ][4D:6յնշո][RIGHT]\",\n\"[SHIFT][4D:7չպջռ][4D:8սվտր][4D:9ցւփք][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
        private static final String T9iw = "{\"title\":\"2ABC(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2דהו`][4D:3אבג¨][4D:- [COPY] [PASTE]]\",\n\"[4D:+[LEFT][UP][RIGHT][DOWN]][4D:4מנםן][4D:5יכלך][4D:6זחט÷][4D:-[LEFT][UP][RIGHT][DOWN]]\",\n\"[SHIFT][4D:7רשת*][4D:8צקץ0][4D:9סעפף][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
        private static final String T9ja = "{\n  \"title\": \"4-D\",\n  \"onScreen\": {\n    \"main\": [\n      \"[123:ー][4D:あいうえお][4D:かきくけこ][4D:さしすせそ][123:小]\",\n      \"[LEFT][4D:たちつてと][4D:なにぬねの][4D:はひふへほ][RIGHT]\",\n      \"[SHIFT][4D:まみむめも][4D:やぃゆんよ][4D:らりるれろ][DEL]\",\n      \"[TOOL][ALTGR:、][4D:わをんー][SPACE][SYM:。][ENTER]\"\n    ],\n    \"shifted\": [\n      \"[123:ー][4D:アイウエオ][4D:カキクケコ][4D:サシスセソ][123:小]\",\n      \"[LEFT][4D:タチツテト][4D:ナニヌネノ][4D:ハヒフヘホ][RIGHT]\",\n      \"[SHIFT][4D:マミムメモ][4D:ヤィユンヨ][4D:ラリルレロ][DEL]\",\n      \"[LOCK][ALTGR:、][4D:ワヲ゚ー][SPACE][SYM:。][ENTER]\"\n    ],\n    \"altGr\": [\n      \"、、『』「」【】《》｟｠〜＿\",\n      \"１２３４５６７８９０\",\n      \"＊＃＠＋－＝〽﹏‥\",\n      \"[LOCK]゠ゝゞ[SPACE]・ヽヾ[ENTER]\"\n    ]\n  }\n}";
        private static final String T9jaBQ = "{\n  \"title\": \"4-D\",\n  \"onScreen\": {\n    \"main\": [\n      \"[ALTGR:、][4D:あいうえお][4D:かきくけこ][4D:さしすせそ][123:小]\",\n      \"[LEFT][4D:たちつてと][4D:なにぬねの][4D:はひふへほ][RIGHT]\",\n      \"[SHIFT][4D:まみむめも][4D:やぃゆんよ][4D:らりるれろ][DEL]\",\n      \"[TOOL][LANGS][4D:わをんー][SPACE][][SYM:。][ENTER]\"\n    ],\n    \"shifted\": [\n      \"[ALTGR:、][4D:アイウエオ][4D:カキクケコ][4D:サシスセソ][123:小]\",\n      \"[LEFT][4D:タチツテト][4D:ナニヌネノ][4D:ハヒフヘホ][RIGHT]\",\n      \"[SHIFT][4D:マミムメモ][4D:ヤィユンヨ][4D:ラリルレロ][DEL]\",\n      \"[LOCK][LANGS][4D:ワヲ゚ー][SPACE][][SYM:。][ENTER]\"\n    ],\n    \"altGr\": [\n      \"、、『』「」【】《》｟｠〜＿\",\n      \"１２３４５６７８９０\",\n      \"＊＃＠＋－＝〽﹏‥\",\n      \"[LOCK]゠ゝゞ[SPACE]・ヽヾ[ENTER]\"\n    ]\n  }\n}";
        private static final String T9koF = "{\n  \"title\": \"4-D\",\n  \"onScreen\": {\n    \"main\": [\n      \"[UP][4D:ㄱㅋㄺㄳㄲ][4D:ㄴㅌㄷㄶㄸ][4D:ㅣㅕㅛㅑㅠ][DOWN]\",\n      \"[LEFT][4D:ㄹㄻㄾㄿㄼ][4D:ㅁㅍㅂㅄㅃ][4D:ㆍㅓㅗㅏㅜ][RIGHT]\",\n      \"[SHIFT][4D:ㅅㅈㅊㅉㅆ][4D:ㅇㅎㅎㅀㄶ][4D:ㅡㅐㅔㅒㅖ][DEL]\",\n      \"[TOOL][123:,][SPACE][][SYM:.][ENTER]\"\n    ]\n  }\n}";
        private static final String T9koN = "{\n  \"title\": \"나랏글\",\n  \"onScreen\": {\n    \"main\": [\n      \"[4D:+][4D:ㄱ'1\\\"?][4D:ㄴ{2};][4D:ㅏ-3&_][4D:-]\",\n      \"[LEFT][4D:ㄹ^4#$][4D:ㅁ(5):][4D:ㅗ 6 +][RIGHT]\",\n      \"[UP][4D:ㅅ?7!@][4D:ㅇ\\\\8/%][4D:ㅣ*9|~][DOWN]\",\n      \"[SHIFT][4D:̂][4D:ㅡ<0>!][4D:́][DEL]\",\n      \"[TOOL][123:,][SPACE][][SYM:.][ENTER]\"\n],\"prediction\":{\"NRG\":true}\n}\n}";
        private static final String T9koT = "{\n  \"title\": \"천지인\",\n  \"onScreen\": {\n    \"main\": [\n      \"[ALTGR:?][4D:ㅣ][4D:ㆍ][4D:ㅡ][SYM:.]\",\n      \"[LEFT][4D:ㄱㅋㄲ][4D:ㄴㄹ][4D:ㄷㅌㄸ][RIGHT]\",\n      \"[SHIFT][4D:ㅂㅍㅃ][4D:ㅅㅎㅆ][4D:ㅈㅊㅉ][DEL]\",\n      \"[TOOL][123:,][4D:ㅇㅁ][SPACE][ENTER]\"\n    ],\"prediction\":{\"MT\":true}\n  }\n}";
        private static final String T9ru = "{\"title\":\"T9ru(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2абвг][4D:3дежз][4D:- [COPY] [PASTE]]\",\n\"[4D:+[LEFT][UP][RIGHT][DOWN]][4D:4ийкл][4D:5мноп][4D:6рсту][4D:-[LEFT][UP][RIGHT][DOWN]]\",\n\"[SHIFT][4D:7фхцч][4D:8шщъы][4D:9ьэюя][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
        private static final String T9zy = "{\"title\":\"123(直排)\",\n\"onScreen\":{\"main\":[\"[ALTGR:，][4D:1ㄅㄉㄚ?][4D:2ㄍㄐㄞ!][4D:3ㄓㄗㄢㄦ][SYM:。]\",\n\"[LEFT][4D:4ㄆㄊㄛ:][4D:5ㄎㄑㄟ、][4D:6ㄔㄘㄣㄧ][RIGHT]\",\n\"[SHIFT][4D:7ㄇㄋㄜ~][4D:8ㄏㄒㄠㄡ][4D:9ㄕㄙㄤㄨ][DEL]\",\n\"[TOOL][4D:*ㄈㄌㄝ][SPACE][4D:0ㄖㄥㄩ][ENTER]\"]}}";
        private static final String T9zy2 = "{\"title\":\"123(横排)\",\n\"onScreen\":{\"main\":[\"[ALTGR:，][4D:1ㄅㄆㄇㄈ][4D:2ㄉㄊㄋㄌ][4D:3ㄍㄎㄏㄦ][SYM:。]\",\n\"[LEFT][4D:4ㄐㄑㄒ?][4D:5ㄓㄔㄕㄖ][4D:6ㄗㄘㄙ、][RIGHT]\",\n\"[SHIFT][4D:7ㄚㄛㄜㄝ][4D:8ㄞㄟㄠㄡ][4D:9ㄢㄣㄤㄥ][DEL]\",\n\"[TOOL][4D:¯ˊˇˋ˙][SPACE][4D:0ㄧㄨㄩ][ENTER]\"]}}";
        private static final String TA = "ொ1234567890\nௌைாீூஹகதஜஞ\nோே்ிுபரசட\nெமநவலஸய\nஒ豈更車賈ஃ\nஔஐஆஈஊபங\nஓஏஅஇஉற\nஎணனழளஷ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String TAGB = "{\n\"title\":\"Tagbanwa\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[U+1772]ᝠᝡᝢᝣ[U+1773]\",\n\"ᝤᝥᝦᝧᝨᝩᝪ\",\n\"[SHIFT]ᝫᝬᝮᝯᝰ[DEL]\",\n\"[TOOL][ALTGR:᜵][SPACE][][][SYM:᜶][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"\",\n\"\",\n\"[SHIFT]     [DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}";
        private static final String TE = "౧౨౩౪౫౬౭౮౯౦ృౄ\nౌైాీూబహగదజడొ\nోే్ిుపరకతచట\nెంమనవలసౕౖయ\n1234567890ఋౡఽ\nఔఐఆఈఊభఙఘధఝఢఞౘ\nఓఏఅఇఉఫఱఖథఛఠౙ\nఎఁణనఃళశషఒఌ౾॥\n£¥€$₹%^&*()№\n~`{}\\_-=|+«»ॐ\n[]@#±/÷'\"‹›卐\n…<>!;:?§,\n1234567890\nqwertyuiop\nasdfghjkl'\n₹zxcvbnm\\";
        private static final String TF = "1234567890\nⴰⵣⴻⵔⵜⵢⵓⵉⵄⵃ\nⵇⵙⴷⴼⴳⵀⵊⴽⵍⴹ\nⵡⵅⵛⵖⴱⵏⵎ\n!@#$%^&*()\nⴶⵥⵤⵗⵕⵟⵝⵌⵐⵂⵒ\nⵈⵚⴸⵠⴴⴵⵁⵋⴿⴾⴺ\nⵯⵆⵞⵘⴲⵑ-\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String TH = "ๅภถุึคตจขช\nๆไำพะัีรนยบล\nฟหกดเ้่าสวง\nผปแอิืทมใฝ\n๑๒๓๔ู฿๕๖๗๘๙\n๐-ฎฑธํ๊ณฯญฐ\nฤฆฏโฌ็๋ษศซ๚\n๛๏ฉฮฺ์ฒฬฦ\n£¥€$%^&*()№\n~`{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?§,\n1234567890\nqwertyuiop\nasdfghjkl'\nฃzxcvbnmฅ";
        private static final String THP = "่้๊๋฿ฺํ๎-็\nไวเรทยุิอพ\nัสดฟกหจคล์\nซงชึบนม\n๑๒๓๔๕๖๗๘๙๐\nใฬแฤถญูีโผ\nาศตฝฆฮภขฦๆ\nษธฉืปณำ\n1234567890\nฐ๏๚๛ฑ|=_+\nๅ@ฎฏ$£¥€ฯ\n…ฒฌ/?;:\n!@#$%^&*()\nqwertyuiop\nasdfghjkl'\nฃzxcvbnmฅ";
        private static final String TK = "{\n\"title\":\"Türkmenتۆرکمنچه\",\n\"onScreen\":{\n\"main\":[\n\"ؤۆۏࢥذدژپظطچ\",\n\"ضصثقفغعهخحج\",\n\"شسیبلاتنمکگ\",\n\"[SHIFT]ێۇزرآأېوٰ[DEL]\",\n\"[TOOL][ALTGR:،][SPACE][][][123:\u200c][SYM:.][ENTER]\"\n],\n\n\"sym\":[\n\"!@#$۞٪ &*()\",\n\"[]{}\\\\_-=|+\",\n\"~؎﷼£₼€:؛'\\\"\",\n\"ﷲ…؏؞«»/ـ.؟\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\n\"altGr\":[\n\"1234567890\",\n\"\u200e\u200f \u202e   \",\n\"°•ى_−ٱ،﴾﴿;\\\"\",\n\"<>ٖٕ…,'?‐۔\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\n\"shifted\":[\n\"۱۲۳۴۵۶۷۸۹۰﷼\",\n\"×!\\\"=٪÷ة)(−+\",\n\"َُِّ؛إـ«»:؟\",\n\"[SHIFT]ٓ/ءئ\u200aًٌٍْ[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n]\n}\n}";
        private static final String UG = "1234567890\nچۋېرتيۇڭوپ\nھسداەىقكل\nزشغۈبنمئ\n«»٬ـ؟؛❊°٫٪\n!@#$%^&*()\n»«ژفگخجۆ\n؟؛ـ:*-'/\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐";
        private static final String UGA = "1234567890\n[U+10396][U+10386][U+10398][U+10397][U+1039A][U+1038A][U+1039C][U+1039B][U+10393][U+10394][U+1039F]\n[U+10380][U+10392][U+10384][U+1038F][U+10382][U+10385][U+10383][U+1038B][U+1038D][U+10399][U+1039D]\n[U+10387][U+10391][U+10395][U+1038C][U+10381][U+10390][U+1038E][U+10389][U+10388]\n!@#$%^&*()´\nqwṯrty[MC:ʾu][MC:ʾi]ʿp-\n[MC:ʾa]sdḏghḫklġ'\nzẓṣšbnmṭḥ\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String UGP = "1234567890\nچۋېرتيۇىوپ\nاسدفگخجكل\nزشغۋبنمئ\n٪ًٌٍَُِّْ؟\n-+ە{}*ۈـۆ'\n@ش][❊ھچق\nژحض:؛ڭ\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐";
        private static final String UGSYM = "\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐";
        private static final String UR = "۱۲۳۴۵۶۷۸۹۰\nقوعرتےئیہپ؎\nاسدفگھجکلڭ\nزشچطبنمڪ\nٔ٪ًٌٍُِّْء\nٯؤؑڑٹ\u0601ٰٗۃيؔ\nآصڈٖغحضخَؒ\nذژثظؓںٱڡ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔";
        private static final String X3 = "\ue8f0\ue8f1\ue8f2\ue8f3\ue8f4\ue8f5\ue8f6\ue8f7\ue8f8\ue8f9\ue8ff\n\ue8df\ue8e7\ue8d4\ue8e1\ue8e3\ue8e8\ue8e5\ue8d7\ue8dd\ue8de\n\ue8d0\ue8e2\ue8d3\ue8db\ue8d5\ue8d6\ue8d8\ue8df\ue8d9\n\ue8e9\ue8e4\ue8d2\ue8e6\ue8d1\ue8db\ue8da\n1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°";
        private static final String XWO = "{\n\"title\":\"Oirat\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[U+1852][U+1848][U+1844][U+1850][U+1837][U+1855][U+1847][U+1845][U+1846][U+184C]\",\n\"[U+1820][U+1830][U+1851][U+186B][U+184E][U+184D][U+1853][U+1843][U+182F][U+1804]\",\n\"[SHIFT][U+1834][U+1831][U+1854][U+1849][U+184B][U+1828][U+184F][U+FE12][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\":[\n\"  [U+FE15] [U+2014] [U+202F][U+202F][U+1801] \",\n\" [U+FE16] [U+FE11] [U+FE43][U+FE44][U+184A]  \",\n\" [U+3001] [U+1856][U+1858][U+1859] [U+1857][U+1840][U+FE14]\",\n\"[SHIFT][U+185C] [U+FE10]   [U+184A][U+3002][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n";
        private static final String Zhzn = "ㄅㄉ˪ˋ˫ˊ˙ㄚㄞㄢ\nㄆㄊㄍㄐㄔㄗㄧㄛㄣ\nㄇㄋㄎㄑㄕㄘㄨㄜㄠㄤ\nㄈㄌㄏㄒㄖㄙㄩㄝㄥ\nㆠㄪ ˈ   ㆩㆮ \nㆴㆵㆣㆢ ㆡㆪㆧㆦ\nㆬㄬㆶ  ㆨㆫ ㆯ\n  ㆷ   ㆤㆥ \n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String Zhzy = "{\n\"title\":\"PC\",\n\"onScreen\":{\n\"main\":[\n\"ㄅㄉˇˋㄓˊ˙ㄚㄞㄢ\",\n\"ㄆㄊㄍㄐㄔㄗㄧㄛㄟㄣ\",\n\"ㄇㄋㄎㄑㄕㄘㄨㄜㄠㄤ\",\n\"ㄈㄌㄏㄒㄖㄙㄩㄝㄡㄥ\",\n\"[TOOL][123:ㄦ][ALTGR:，][SPACE][][SYM:。][DEL][ENTER]\"\n],\n\n\"sym\":[\n\"£￥€$％＾&＊（）№÷√〘〙\",\n\"～『』｛｝＼＿-＝｜＋§「」\",\n\"@［］#±／÷'＂、《》〔〕—\",\n\"…＜＞！；：？〈〉〖〗【】.,\",\n\"[TOOL][123:、][ALTGR:，][SPACE][][SYM:。][DEL][ENTER]\"\n]\n}\n}";
        private static final String Zhzy2 = "Sub:ZY2\n\nㄅㄆㄇㄈㄉㄊㄋㄌ\nㄍㄎㄏㄐㄑㄒㄧㄨㄩ\n[SHIFT]ㄓㄔㄕㄖㄗㄘㄙ[DEL]\n\nㄚㄛㄜㄝㄞㄟㄠㄡ\nㄢㄣㄤㄥㄦ ㄧㄨㄩ\n[SHIFT] ¯ˊˇˋ˙ [DEL]\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
        private static final String ZhzyBenQ = "{\n\"title\":\"PC\",\n\"onScreen\":{\n\"main\":[\n\"ㄅㄉˇˋㄓˊ˙ㄚㄞㄢ\",\n\"ㄆㄊㄍㄐㄔㄗㄧㄛㄟㄣ\",\n\"ㄇㄋㄎㄑㄕㄘㄨㄜㄠㄤ\",\n\"ㄈㄌㄏㄒㄖㄙㄩㄝㄡㄥ\",\n\"[TOOL][LANGS]，[SPACE][][]。ㄦ[DEL][ENTER]\"\n],\n\"altgr\":[\n´¨˙˚¸﹐˛˘˜ˆ\",\n\"１２３４５６７８９０\",\n\"『』「」【】《》、·｡〜\",\n\"＊＃＠＋－＝〽﹏‥・＿\",\n\"[TOOL][SYM],[SPACE][][].[DEL][ENTER]\"\n],\n\"sym\":[\n\"£￥€$％＾&＊（）\",\n\"～『』｛｝＼＿-＝｜＋\",\n\"@［］#±／÷'＂《》\",\n\"…＜＞！；：？〈〉〖〗【】\",\n\"[TOOL][ALTGR],[SPACE][][].、[DEL][ENTER]\"\n]\n}\n}\n\n\n";
        private static final String[] IWf9 = {"שׁ", "וּ", "ײַ", "וֹ", "שׁ", "לֹ", "פֿ", "בֿ"};
        private static final String[] MNf9 = {"\u200dᡳ"};
        private static final String[] PWOf9 = {"ၪ့", "ၫ့", "ၩ့", "ၣ်", "ှု", "ာ်", "ၢ်", "ွ့", "ျ့", "ၠ့", "ပှ"};
        private static final String[] SHNf9 = {"ႂ်", "ႁွ", "ူိ", "ႁႂ်", "ႁု", "ႁူ", " ုိ"};
        private static final String[] LOf9 = {"ໍ່", "ົ້", "ຳ້", "ິ້", "ີ້", "ຫຼ", "ັ້", "ຶ້", "ື້"};
        private static final String[] ORf9 = {"୍ର", "ର୍", "ଜ୍ଞ", "ତ୍ର", "କ୍ଷ", "ଶ୍ର"};
        private static final String[] KWKf9 = {"x̌"};
        private static final String[] GGOf9 = {"క్ష"};
        private static final String[] TAf9 = {"த்ர", "க்ஷ", "ஷ்ர", "ஸ்ரீ"};
        private static final String[] SIf9 = {"්\u200dර", "්\u200dය", "ළු", "ර්\u200d", "්\u200d"};

        K1() {
        }
    }

    static class XK {
        private static final char[][][] ac = {new char[][]{new char[]{232}, new char[]{235}, new char[]{244}}, new char[][]{new char[]{200}, new char[]{203}, new char[]{212}}};
        private static final char[][][] alg = {new char[][]{new char[]{235, 246}, new char[]{230}, new char[]{8217}}, new char[][]{new char[]{203, 214}, new char[]{198}, new char[]{8217}}};
        private static final char[][][] am = {new char[][]{new char[]{254}, new char[]{231, 248}, new char[]{241}}, new char[][]{new char[]{222}, new char[]{199, 216}, new char[]{209}}};
        private static final char[][][] at = {new char[][]{new char[]{180}, new char[]{241}, new char[]{'\'', '-'}}, new char[][]{new char[]{180}, new char[]{209}, new char[]{'\'', '-'}}};
        private static final char[][][] az = {new char[][]{new char[]{246, 287}, new char[]{305, 601}, new char[]{231, 351, 'w'}}, new char[][]{new char[]{214, 286}, new char[]{'I', 399}, new char[]{199, 350, 'W'}}};
        private static final char[][][] sb1 = {new char[][]{new char[]{244, 611}, new char[]{238, 226}, new char[]{231, 351}}, new char[][]{new char[]{212, 404}, new char[]{206, 194}, new char[]{199, 350}}};
        private static final char[][][] bb = {new char[][]{new char[]{611}, new char[]{603, 715}, new char[]{183, 711}, new char[]{'-'}}, new char[][]{new char[]{404}, new char[]{400, 715}, new char[]{183, 711}, new char[]{'-'}}};
        private static final char[][][] ch = {new char[][]{new char[]{8217, 229}, new char[]{241, '-'}, new char[]{'\''}}, new char[][]{new char[]{8217, 197}, new char[]{209, '-'}, new char[]{'\''}}};
        private static final char[][][] cw = {new char[][]{new char[]{714, 322}, new char[]{711}, new char[]{808}}, new char[][]{new char[]{714, 321}, new char[]{711}, new char[]{808}}};
        private static final char[][][] cy = {new char[][]{new char[]{710}, new char[]{715, 180}, new char[]{168}}, new char[][]{new char[]{710}, new char[]{715, 180}, new char[]{168}}};
        private static final char[][][] fr = {new char[][]{new char[]{710}, new char[]{'\'', 168}, new char[]{715, 180}}};
        private static final char[][][] fy = {new char[][]{new char[]{'\''}, new char[]{710}, new char[]{180, '-'}}};
        private static final char[][][] vec = {new char[][]{new char[]{180}, new char[]{'\''}, new char[]{322, 715}}, new char[][]{new char[]{180}, new char[]{'\''}, new char[]{321, 715}}};
        private static final char[][][] da = {new char[][]{new char[]{229}, new char[]{230, 248}, new char[]{180}}, new char[][]{new char[]{197}, new char[]{198, 216}, new char[]{180}}};
        private static final char[][][] de = {new char[][]{new char[]{252}, new char[]{246, 228}, new char[]{223}}, new char[][]{new char[]{220}, new char[]{214, 196}, new char[]{7838}}};
        private static final char[][][] pdt = {new char[][]{new char[0], new char[]{228}}, new char[][]{new char[0], new char[]{196}}};
        private static final char[][][] dn = {new char[][]{new char[]{611}, new char[]{603, 776}, new char[]{596, 817}, new char[]{331}}, new char[][]{new char[]{404}, new char[]{400, 776}, new char[]{390, 817}, new char[]{330}}};
        private static final char[][][] idu = {new char[][]{new char[]{596, 769}, new char[]{603, '\'', 780}, new char[]{331, 768}, new char[]{772, 770}}, new char[][]{new char[]{390, 779}, new char[]{400, '\'', 780}, new char[]{330, 783}, new char[]{772, 770}}};
        private static final char[][][] bm = {new char[][]{new char[]{596}, new char[]{603, '\''}, new char[]{331, 626}}, new char[][]{new char[]{390}, new char[]{400, '\''}, new char[]{330, 413}}};
        private static final char[][][] men = {new char[][]{new char[0], new char[]{603}, new char[]{596}}, new char[][]{new char[0], new char[]{400}, new char[]{390}}};
        private static final char[][][] kri = {new char[][]{new char[]{596}, new char[]{603, 715}, new char[]{331}}, new char[][]{new char[]{390}, new char[]{400, 715}, new char[]{330}}};
        private static final char[][][] kbp = {new char[][]{new char[]{651, 611}, new char[]{331, 596}, new char[]{617, 603, '-'}, new char[]{598, 769, 768}}, new char[][]{new char[]{434, 404}, new char[]{330, 390}, new char[]{406, 400, '-'}, new char[]{393, 769, 768}}};
        private static final char[][][] ee = {new char[][]{new char[]{651, 611}, new char[]{331, 596}, new char[]{402, 603}, new char[]{598}}, new char[][]{new char[]{434, 404}, new char[]{330, 390}, new char[]{401, 400}, new char[]{393}}};
        private static final char[][][] eo = {new char[][]{new char[]{265, 285}, new char[]{293, 309}, new char[]{349, 365}}, new char[][]{new char[]{264, 284}, new char[]{292, 308}, new char[]{348, 364}}};
        private static final char[][][] es2 = {new char[][]{new char[]{180}, new char[]{241, 231}, new char[]{'\'', 715}, new char[]{183}}, new char[][]{new char[]{180}, new char[]{209, 199}, new char[]{'\'', 715}, new char[]{183}}};
        private static final char[][][] es1 = {new char[][]{new char[]{180}, new char[]{241, 231}, new char[]{'\'', 715}, new char[]{'-'}}, new char[][]{new char[]{180}, new char[]{209, 199}, new char[]{'\'', 715}, new char[]{'-'}}};
        private static final char[][][] es = {new char[][]{new char[]{180}, new char[]{241}, new char[]{'\''}}, new char[][]{new char[]{180}, new char[]{209}, new char[]{'\''}}};
        private static final char[][][] et = {new char[][]{new char[]{252, 245}, new char[]{246, 228}}, new char[][]{new char[]{220, 213}, new char[]{214, 196}}};
        private static final char[][][] fi = {new char[][]{new char[]{229}, new char[]{246, 228}, new char[]{180}}, new char[][]{new char[]{197}, new char[]{214, 196}, new char[]{180}}};
        private static final char[][][] szl = {new char[][]{new char[]{710}, new char[]{732, 728}, new char[]{180, 729}, new char[]{175}}, new char[][]{new char[]{710}, new char[]{732, 728}, new char[]{180, 729}, new char[]{175}}};
        private static final char[][][] fo = {new char[][]{new char[]{229, 240}, new char[]{248, 230}, new char[]{180}}, new char[][]{new char[]{197, 208}, new char[]{216, 198}, new char[]{180}}};
        private static final char[][][] ha = {new char[][]{new char[]{436, 409}, new char[]{599}, new char[]{595}}, new char[][]{new char[]{435, 408}, new char[]{394}, new char[]{385}}};
        private static final char[][][] ki = {new char[][]{new char[0], new char[0], new char[]{732}}, new char[][]{new char[0], new char[0], new char[]{732}}};
        private static final char[][][] hu = {new char[][]{new char[]{180}, new char[]{168}, new char[]{733}}, new char[][]{new char[]{180}, new char[]{168}, new char[]{733}}};
        private static final char[][][] kr = {new char[][]{new char[]{477}, new char[]{589}, new char[]{'\''}}, new char[][]{new char[]{398}, new char[]{588}, new char[]{'\''}}};
        private static final char[][][] lj = {new char[][]{new char[0], new char[]{'\''}}, new char[][]{new char[0], new char[]{'\''}}};
        private static final char[][][] ip = {new char[][]{new char[0], new char[]{720}, new char[]{660}}, new char[][]{new char[0], new char[]{720}, new char[]{9676}}};
        private static final char[][][] ja = {new char[][]{new char[0], new char[]{12540}}};
        private static final char[][][] ryu = {new char[][]{new char[0], new char[]{12540}, new char[]{65287}}};
        private static final char[][][] is = {new char[][]{new char[]{240, 230}, new char[]{246, 180}, new char[]{254}}, new char[][]{new char[]{208, 198}, new char[]{214, 180}, new char[]{222}}};
        private static final char[][][] non = {new char[][]{new char[]{240, 230}, new char[]{246, 180}, new char[]{254, 731}}, new char[][]{new char[]{208, 198}, new char[]{214, 180}, new char[]{222, 731}}};
        private static final char[][][] it = {new char[][]{new char[0], new char[]{715}, new char[]{'\''}}};
        private static final char[][][] jv = {new char[][]{new char[]{232}, new char[]{233}, new char[]{'\'', '-'}}, new char[][]{new char[]{200}, new char[]{201}, new char[]{'\'', '-'}}};
        private static final char[][][] ku = {new char[][]{new char[]{710}, new char[]{184}, new char[]{168}}, new char[][]{new char[]{710}, new char[]{184}, new char[]{168}}};
        private static final char[][][] la = {new char[][]{new char[]{175}, new char[]{339}, new char[]{230}}, new char[][]{new char[]{175}, new char[]{338}, new char[]{198}}};
        private static final char[][][] kwk = {new char[][]{new char[]{817}, new char[]{787}, new char[]{660}}, new char[][]{new char[]{817}, new char[]{787}, new char[]{660}}};
        private static final char[][][] ls = {new char[][]{new char[]{'\''}, new char[]{240, '-'}, new char[]{8730}}, new char[][]{new char[]{'\''}, new char[]{208, '_'}, new char[]{'/'}}};
        private static final char[][][] mi = {new char[][]{new char[0], new char[]{175}, new char[]{'\''}}};
        private static final char[][][] brh = {new char[][]{new char[0], new char[]{180}, new char[]{184}}, new char[][]{new char[0], new char[]{180}, new char[]{184}}};
        private static final char[][][] buk = {new char[][]{new char[]{710}, new char[]{715, 180}, new char[]{168}}};
        private static final char[][][] bl1 = {new char[][]{new char[0], new char[]{180}, new char[]{711}}, new char[][]{new char[0], new char[]{180}, new char[]{711}}};
        private static final char[][][] did = {new char[][]{new char[0], new char[]{180}, new char[]{711}}, new char[][]{new char[0], new char[]{180}, new char[]{711}}};
        private static final char[][][] to = {new char[][]{new char[]{175}, new char[]{180}, new char[]{8216}, new char[]{'\''}}, new char[][]{new char[]{175}, new char[]{180}, new char[]{8216}, new char[]{'\''}}};
        private static final char[][][] bla = {new char[][]{new char[0], new char[]{8217}, new char[]{180}}, new char[][]{new char[0], new char[]{8217}, new char[]{180}}};
        private static final char[][][] ga = {new char[][]{new char[0], new char[]{180}}, new char[][]{new char[0], new char[]{180}}};
        private static final char[][][] gn = {new char[][]{new char[]{732}, new char[]{'\''}, new char[]{180}}, new char[][]{new char[]{732}, new char[]{'\''}, new char[]{180}}};
        private static final char[][][] mt = {new char[][]{new char[0], new char[]{'\''}, new char[]{'-'}, new char[]{715}}};
        private static final char[][][] mv = {new char[][]{new char[]{275, 230}, new char[]{8217}, new char[]{'\''}}, new char[][]{new char[]{274, 198}, new char[]{8217}, new char[]{'\''}}};
        private static final char[][][] nb = {new char[][]{new char[]{229}, new char[]{248, 230}, new char[]{180}}, new char[][]{new char[]{197}, new char[]{216, 198}, new char[]{180}}};
        private static final char[][][] lv = {new char[][]{new char[0], new char[]{65104}}, new char[][]{new char[0], new char[]{65104}}};
        private static final char[][][] nv = {new char[][]{new char[]{769}, new char[]{322, 700}, new char[]{731}}, new char[][]{new char[]{769}, new char[]{321, 700}, new char[]{731}}};
        private static final char[][][] pl = {new char[][]{new char[]{180}, new char[]{261}, new char[]{281}, new char[]{380}}, new char[][]{new char[]{180}, new char[]{260}, new char[]{280}, new char[]{379}}};
        private static final char[][][] pt = {new char[][]{new char[]{180}, new char[]{231, 732}, new char[]{715, 710}, new char[]{186}}, new char[][]{new char[]{180}, new char[]{199, 732}, new char[]{715, 710}, new char[]{186}}};
        private static final char[][][] azb = {new char[][]{new char[0], new char[]{1662}}, new char[][]{new char[0], new char[]{1743}}};
        private static final char[][][] pun = {new char[][]{new char[0], new char[0], new char[]{1898}}, new char[][]{new char[0], new char[0], new char[]{1890}}};
        private static final char[][][] orv = {new char[][]{new char[]{1237, 1131}, new char[]{1108, 1141}, new char[]{1125, 1133}}, new char[][]{new char[]{1236, 1130}, new char[]{1028, 1140}, new char[]{1124, 1132}}};
        private static final char[][][] uz = {new char[][]{new char[0], new char[]{1171}, new char[]{1203}}, new char[][]{new char[0], new char[]{1170}, new char[]{1202}}};
        private static final char[][][] ro = {new char[][]{new char[]{259, 238}, new char[]{537, 539}, new char[]{'\'', 226}}, new char[][]{new char[]{258, 206}, new char[]{536, 538}, new char[]{'\'', 194}}};
        private static final char[][][] jra = {new char[][]{new char[]{710}, new char[]{774}, new char[]{795}}};
        private static final char[][][] s4 = {new char[][]{new char[]{'-'}, new char[]{'\'', '/'}, new char[]{'_'}}, new char[][]{new char[]{'-'}, new char[]{'\'', '/'}, new char[]{'_'}}};
        private static final char[][][] sk = {new char[][]{new char[]{250, 228}, new char[]{244}, new char[]{167}}, new char[][]{new char[]{218, 196}, new char[]{212}, new char[]{167}}};
        private static final char[][][] sl = {new char[][]{new char[]{353, 273}, new char[]{269, 263}, new char[]{382}}, new char[][]{new char[]{352, 272}, new char[]{268, 262}, new char[]{381}}};
        private static final char[][][] sq = {new char[][]{new char[]{235}, new char[]{231}}, new char[][]{new char[]{203}, new char[]{199}}};
        private static final char[][][] su = {new char[][]{new char[]{233}}, new char[][]{new char[]{201}}};
        private static final char[][][] dak = {new char[][]{new char[]{183}, new char[]{331}, new char[]{711}}, new char[][]{new char[]{183}, new char[]{330}, new char[]{711}}};
        private static final char[][][] zh1 = {new char[][]{new char[]{180}, new char[]{711, 168}, new char[]{715, 710}, new char[]{175}}};
        private static final char[][][] ko1 = {new char[][]{new char[]{365}, new char[]{335}, new char[]{235}}, new char[][]{new char[]{364}, new char[]{334}, new char[]{203}}};
        private static final char[][][] mn1 = {new char[][]{new char[]{363}, new char[]{353}, new char[]{382, '\''}}, new char[][]{new char[]{362}, new char[]{352}, new char[]{381, '\''}}};
        private static final char[][][] ar1 = {new char[][]{new char[]{710}, new char[]{175, 8217}, new char[]{183, 729}, new char[]{8730}}};
        private static final char[][][] ar_LB = {new char[][]{new char[0], new char[]{231}, new char[]{563, 438}}};
        private static final char[][][] sa1 = {new char[][]{new char[]{8217}, new char[]{175}, new char[]{183, 729}}};
        private static final char[][][] ug2 = {new char[][]{new char[0], new char[]{168}, new char[]{233}}, new char[][]{new char[0], new char[]{168}, new char[]{201}}};
        private static final char[][][] sx = {new char[][]{new char[]{487, 353}, new char[]{331, 543}, new char[]{382, 269}, new char[]{180}}, new char[][]{new char[]{486, 352}, new char[]{330, 542}, new char[]{381, 268}, new char[]{715}}};
        private static final char[][][] tk = {new char[][]{new char[0], new char[]{728}}};
        private static final char[][][] kk2 = {new char[][]{new char[]{287, 252}, new char[]{351, 'i'}, new char[]{241, 246, 231}, new char[]{228}}, new char[][]{new char[]{286, 220}, new char[]{350, 304}, new char[]{209, 214, 199}, new char[]{196}}};
        private static final char[][][] tr = {new char[][]{new char[]{287, 252}, new char[]{351, 'i'}, new char[]{246, 231}, new char[]{710}}, new char[][]{new char[]{286, 220}, new char[]{350, 304}, new char[]{214, 199}, new char[]{710}}};
        private static final char[][][] di = {new char[][]{new char[0], new char[]{714}, new char[]{184}}};
        private static final char[][][] kvl = {new char[][]{new char[0], new char[]{770}, new char[0]}};
        private static final char[][][] haa = {new char[][]{new char[]{711}, new char[]{710, 8217}, new char[]{769, 808}, new char[]{776}}, new char[][]{new char[]{711}, new char[]{710, 8217}, new char[]{769, 808}, new char[]{776}}};
        private static final char[][][] tce = {new char[][]{new char[]{768}, new char[]{175}, new char[]{769, 808}, new char[]{776}}, new char[][]{new char[]{768}, new char[]{175}, new char[]{769, 808}, new char[]{776}}};
        private static final char[][][] tau = {new char[][]{new char[]{768}, new char[]{710}, new char[]{769, 808}, new char[]{776}}, new char[][]{new char[]{768}, new char[]{710}, new char[]{769, 808}, new char[]{776}}};
        private static final char[][][] tli = {new char[][]{new char[]{711}, new char[]{710}, new char[]{769, 808}, new char[]{776}}, new char[][]{new char[]{711}, new char[]{710}, new char[]{769, 808}, new char[]{776}}};
        private static final char[][][] we = {new char[][]{new char[]{711, 714}, new char[]{322, 269}, new char[]{324, 243}, new char[]{283}}, new char[][]{new char[]{711, 714}, new char[]{321, 268}, new char[]{323, 211}, new char[]{282}}};
        private static final char[][][] wo = {new char[][]{new char[]{715}, new char[]{235, 180}, new char[]{241, 331}, new char[]{'\''}}, new char[][]{new char[]{715}, new char[]{203, 180}, new char[]{209, 330}, new char[]{'\''}}};
        private static final char[][][] yo = {new char[][]{new char[]{183}, new char[]{768, 769}, new char[]{'\''}}, new char[][]{new char[]{803}, new char[]{768, 769}, new char[]{'\''}}};
        private static final char[][][] cs2 = {new char[][]{new char[0], new char[]{711}, new char[]{180}}, new char[][]{new char[0], new char[]{711}, new char[]{180}}};
        private static final char[][][] cs = {new char[][]{new char[]{250}, new char[]{367, 271}, new char[]{328}}, new char[][]{new char[]{218}, new char[]{366, 270}, new char[]{327}}};
        private static final char[][][] ff = {new char[][]{new char[]{595}, new char[]{599, 241}, new char[]{331}, new char[]{436}}, new char[][]{new char[]{385}, new char[]{394, 209}, new char[]{330}, new char[]{435}}};
        private static final char[][][] arn = {new char[][]{new char[]{252}, new char[]{241}, new char[]{713}, new char[]{'-'}}, new char[][]{new char[]{220}, new char[]{209}, new char[]{713}, new char[]{'-'}}};

        XK() {
        }
    }

    static {
        CharSequence[] charSequenceArr = {"[ + DIY ]", "Layout1", "2ABC"};
        s1 = charSequenceArr;
        CharSequence[] charSequenceArr2 = {"[ + DIY ]", "G'Okeyboard", "QWERTY", "2ABC", "QWERTZ", "AZERTY", "QWERTY(4-Row)", "Dvorak", "D. Left", "D. Right", "Colemak", "Neo", "Bépo", "Turkish F", "QWERTY(←↑→)", "QWERTY(Split)"};
        sAbc = charSequenceArr2;
        sEl = charSequenceArr;
        s = charSequenceArr2;
    }

    L() {
        String[] strArr = new String[0];
        this.dle = strArr;
        this.dl = strArr;
        char[] cArr = es;
        this.r = new char[][][]{new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}};
        this.r1 = null;
        this.co = null;
        this.rx = new char[][][]{new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}, new char[][]{cArr, cArr, cArr, cArr}};
        this.sd = 3;
        this.ml = false;
        this.hw = false;
        this.f9 = null;
        this.zt = -1;
        this.js = new JSON();
        this.almc = new ArrayList<>(0);
        this.almc2 = new ArrayList<>(0);
        this.alsc = new ArrayList<>(0);
        this.alsc2 = new ArrayList<>(0);
        this.ul = new int[]{1, 2, 3, 255, 255};
        this.al4d = new ArrayList<>(0);
        this.al32 = new ArrayList<>(0);
        this.al14 = new ArrayList<>(0);
        this.allg = new ArrayList<>(0);
        this.allo = new ArrayList<>(0);
        this.alemj = new ArrayList<>(0);
        this.alsym = new ArrayList<>(0);
        this.alxk = new ArrayList<>(0);
        this.almt = new ArrayList<>(0);
        this.altr = new ArrayList<>(0);
        this.alalt = new ArrayList<>(0);
        this.al123 = new ArrayList<>(0);
        this.alfn = new ArrayList<>(0);
        this.aled = new ArrayList<>(0);
        this.ncb = true;
        this.c1 = (byte) 1;
        this.c2 = (byte) 2;
        ls();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int apd(String str) {
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (true) {
            String[] strArr = this.dl;
            if (i >= strArr.length) {
                break;
            }
            String str2 = strArr[i];
            if (str2 != null && str2.length() > 0 && !str2.equals(str)) {
                sb.append(str2);
                sb.append(DIYD);
            }
            i++;
        }
        if (str != null) {
            sb.append(str);
            sb.append(DIYD);
        }
        String strTrim = sb.toString().trim();
        this.dl = strTrim.length() > 0 ? strTrim.split(DIYD) : this.dle;
        S.s.s(sdl(), strTrim);
        return this.dl.length - 1;
    }

    private void aue() {
        boolean z = false;
        char[] cArr = this.r[0][0];
        if (cArr.length > 0 && UR.n(cArr[cArr.length / 3]) && UR.n(cArr[(cArr.length * 2) / 3])) {
            z = true;
        }
        this.aue = z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        String strReplace = this.cl;
        if (strReplace != null && strReplace.charAt(0) != '{') {
            strReplace = "OK_Layout_Begin\n" + this.cl + "\nOK_Layout_End\n";
        }
        if (strReplace != null) {
            strReplace = strReplace.replace("\n\nOK_", "\nOK_");
        }
        final String str = strReplace;
        M.v.ad(M.i.gs(R.string.diy), M.i.gs(android.R.string.cancel), this.cl == null ? null : M.i.gs(android.R.string.copy), M.i.gs(android.R.string.paste), str, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.L.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (i == -3) {
                    L.this.pcd();
                } else {
                    if (i != -2) {
                        return;
                    }
                    L.this.cp(str);
                }
            }
        }, null);
    }

    private void diy123() {
        M.msg("Sorry, old format of DIY123 is no longer supported, please recreate it using JSON format");
        int i = M.lc.ul[0];
        if (i != 27001) {
            if (i == 27749) {
                this.diy = "{\"title\":\"2ABC(4Direction)\",\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2αβγ`][4D:3δεζ¨][4D:- [COPY] [PASTE]]\",\"[4D:+[LEFT][UP][RIGHT][DOWN]][4D:4ηθι´][4D:5κλμ᾽][4D:6νξο΅][4D:-[LEFT][UP][RIGHT][DOWN]]\",\"[SHIFT][4D:7πρσς][4D:8τυφ῍][4D:9χψω῎][DEL]\",\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
                return;
            }
            if (i == 30066) {
                this.diy = "{\"title\":\"T9ru(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2абвг][4D:3дежз][4D:- [COPY] [PASTE]]\",\n\"[4D:+[LEFT][UP][RIGHT][DOWN]][4D:4ийкл][4D:5мноп][4D:6рсту][4D:-[LEFT][UP][RIGHT][DOWN]]\",\n\"[SHIFT][4D:7фхцч][4D:8шщъы][4D:9ьэюя][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
                return;
            } else if (i != 30569) {
                if (i != 31080) {
                    this.diy = "{\"title\":\"123(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2abcæ][4D:3def#][4D:- [COPY] [PASTE]]\",\n\"[LEFT][4D:4ghi`][4D:5jkl÷][4D:6mnoœ][RIGHT]\",\n\"[SHIFT][4D:7pqrs][4D:8tuv~][4D:9wxyz][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
                    return;
                } else {
                    this.diy = "{\"title\":\"123(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0ևօֆ][4D:1աբգդ][4D:2եզէը][4D:3թժիլ][4D:- [COPY] [PASTE]]\",\n\"[LEFT][4D:4խծկհ][4D:5ձղճմ][4D:6յնշո][RIGHT]\",\n\"[SHIFT][4D:7չպջռ][4D:8սվտր][4D:9ցւփք][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
                    return;
                }
            }
        }
        this.diy = "{\"title\":\"2ABC(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2דהו`][4D:3אבג¨][4D:- [COPY] [PASTE]]\",\n\"[4D:+[LEFT][UP][RIGHT][DOWN]][4D:4מנםן][4D:5יכלך][4D:6זחט÷][4D:-[LEFT][UP][RIGHT][DOWN]]\",\n\"[SHIFT][4D:7רשת*][4D:8צקץ0][4D:9סעפף][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
    }

    private int f(int i) {
        int i2 = 0;
        while (true) {
            int[] iArr = this.ul;
            if (i2 >= iArr.length - 1 || iArr[i2] == i) {
                break;
            }
            i2++;
        }
        return i2;
    }

    static String f8(String str) {
        return f8(str, false);
    }

    static String f8(String str, boolean z) {
        String strRpcR = rpcR(str);
        int i = 0;
        while (true) {
            String[] strArr = f8;
            if (i >= strArr.length) {
                return strRpcR;
            }
            char c = (char) (63488 + i);
            strRpcR = strRpcR.replace("[" + strArr[i] + "]", Character.toString(c)).replace("[" + strArr[i].toUpperCase(Locale.ENGLISH) + "]", Character.toString(c));
            i++;
        }
    }

    private char g1(int i, int i2, int i3) {
        int iCvt = this.js.cvt(i);
        if (i2 < 0) {
            return (char) 0;
        }
        try {
            char[][] cArr = this.r1[iCvt];
            if (i2 >= cArr.length) {
                return (char) 0;
            }
            char[] cArr2 = cArr[i2];
            if (i3 >= cArr2.length) {
                return (char) 0;
            }
            char c = cArr2[i3];
            return c <= 7 ? cArr2[i3 - c] : c;
        } catch (Throwable th) {
            M.l(th);
            return (char) 0;
        }
    }

    private String gt9() {
        String str = M.k.abc2 ? "{\"title\":\"2abc\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][1+4:1'@\\\"*][1+4:2abc][1+4:3def#][4D:- [COPY] [PASTE]]\",\n\"[LEFT][1+4:4ghi*][1+4:5jkl][1+4:6mnoœ][RIGHT]\",\n\"[SHIFT][1+4:7pqrs][1+4:8tuv~][1+4:9wxyz][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}" : "{\"title\":\"123(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2abcæ][4D:3def#][4D:- [COPY] [PASTE]]\",\n\"[LEFT][4D:4ghi`][4D:5jkl÷][4D:6mnoœ][RIGHT]\",\n\"[SHIFT][4D:7pqrs][4D:8tuv~][4D:9wxyz][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}";
        return this.zt != -1 ? str.replace('.', (char) 12290).replace(":,]", ":，]") : str;
    }

    static int if8(int i) {
        int i2;
        int i3 = i - 63488;
        if (UR.ir(i3, 0, 2)) {
            i2 = 63348;
        } else {
            if (!UR.ir(i3, 3, 11)) {
                if (!UR.ir(i3, 12, 255)) {
                    return 0;
                }
                int[] iArr = f8m;
                return i3 < iArr.length + 12 ? iArr[i - 63500] : i;
            }
            i2 = 63360;
        }
        return i - i2;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x002c A[Catch: all -> 0x0057, TryCatch #0 {all -> 0x0057, blocks: (B:2:0x0000, B:4:0x0007, B:6:0x000a, B:8:0x000e, B:10:0x0011, B:12:0x0018, B:15:0x001c, B:18:0x0031, B:20:0x003b, B:22:0x0046, B:23:0x0049, B:24:0x004f, B:17:0x002c), top: B:29:0x0000 }] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v2, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    private void ldiy() {
        ?? r3;
        int i;
        try {
            S s2 = S.s;
            String[] strArr = this.dl;
            if (strArr == null || strArr.length <= 0) {
                r3 = 0;
                this.diy = "{\"title\":\"G'Okeyboard\",\"onScreen\":{\"main\":[\"[LEFT]1234567890[RIGHT]\",\"qwertyuiop\",\"asdfghjkl\",\"[SHIFT]zxcvbnm[DEL]\",\"[TOOL][ALTGR:,][MC:[CTRL]:⌨][SPACE][][][][SYM:.][ENTER]\"],\"sym\":[\"£¥€$%^&*()№÷√\",\"~`{}\\\\_-=|+§∷†\",\"@[]#±/÷'\\\"«»—‡\",\"…<>!;:?‹›.,\",\"[LOCK][EMJ:00] [SPACE][][][SYM:.][DEL][ENTER]\"],\"altGr\":[\"\\\"¯`ˇ´¨˙˚¸﹐˛˘˜ˆ\",\"éəΩœøπæßð\",\"ƒªºĸʒçþŋµ\",\"×―∑®†•·∂©\",\"∆≠∞≈∫≤≥™℠\",\"[LOCK][SHIFT][ALTGR:,][SPACE][][][SYM:.][DEL][ENTER]\"],\"num\":[\"[LEFT] [PASTE][ALL][COPY] [RIGHT]\",\"√=123/[Del]\",\"-*456#(\",\"%+789±)\",\"[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]\"],\"shifted\":[\"[LEFT]1234567890[RIGHT]\",\"QWERTYUIOP\",\"ASDFGHJKL\",\"[SHIFT]ZXCVBNM[DEL]\",\"[TOOL][ALTGR:,][123][SPACE][][][][SYM:.][ENTER]\"]}}";
            } else {
                int[] iArr = this.ul;
                if (iArr == null || iArr.length <= 0 || (i = iArr[0] - 100) < 0 || i >= strArr.length) {
                    i = 0;
                }
                r3 = 0;
                String strG = s2.g(snd(strArr[i]), (String) null);
                this.diy = strG;
                if (strG == null) {
                    r3 = 0;
                    this.diy = "{\"title\":\"G'Okeyboard\",\"onScreen\":{\"main\":[\"[LEFT]1234567890[RIGHT]\",\"qwertyuiop\",\"asdfghjkl\",\"[SHIFT]zxcvbnm[DEL]\",\"[TOOL][ALTGR:,][MC:[CTRL]:⌨][SPACE][][][][SYM:.][ENTER]\"],\"sym\":[\"£¥€$%^&*()№÷√\",\"~`{}\\\\_-=|+§∷†\",\"@[]#±/÷'\\\"«»—‡\",\"…<>!;:?‹›.,\",\"[LOCK][EMJ:00] [SPACE][][][SYM:.][DEL][ENTER]\"],\"altGr\":[\"\\\"¯`ˇ´¨˙˚¸﹐˛˘˜ˆ\",\"éəΩœøπæßð\",\"ƒªºĸʒçþŋµ\",\"×―∑®†•·∂©\",\"∆≠∞≈∫≤≥™℠\",\"[LOCK][SHIFT][ALTGR:,][SPACE][][][SYM:.][DEL][ENTER]\"],\"num\":[\"[LEFT] [PASTE][ALL][COPY] [RIGHT]\",\"√=123/[Del]\",\"-*456#(\",\"%+789±)\",\"[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]\"],\"shifted\":[\"[LEFT]1234567890[RIGHT]\",\"QWERTYUIOP\",\"ASDFGHJKL\",\"[SHIFT]ZXCVBNM[DEL]\",\"[TOOL][ALTGR:,][123][SPACE][][][][SYM:.][ENTER]\"]}}";
                }
            }
            if (this.diy.charAt(r3) == '{') {
                this.js.p1(this.diy, r3);
                return;
            }
            if (this.diy.indexOf("DIY123\n") != -1) {
                diy123();
            }
            p(this.diy);
        } catch (Throwable th) {
            M.l(th);
            snl(1);
        }
    }

    private void ll() {
        this.so = false;
        this.ls1 = false;
        this.am1 = false;
        this.trl = false;
        this.pp = false;
        this.rtl = false;
        this.ar = false;
        this.iast = false;
        this.zt = -1;
        M.k.sw = false;
        this.zy2 = false;
        this.ml = false;
        this.rk = S.s.rk;
        this.t9 = null;
        this.f9 = null;
        ubr(',', '.');
        this.sh = SH;
        xkc();
        this.ned = M.lc.ned1();
        switch (M.lc.ul[0]) {
            case X.m2 /* 12909 */:
            case X.ka /* 24939 */:
                s = sDv;
                ulo("1234567890\nქწერტყუიოპ\nასდფგჰჯკლ\nზხცვბნმ\n„“!@#$%—–°\n-ჭჱღთჸ-ჲ--\nჺშ-ჶჹჵჟჷ-\nძჴჩჳ-ჼN\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷", "ჶ„ჳ“ჱ№ჲ§ჵჴ\nღჯუკენგშწზხც\nფძვთაპროლდჟ\nჭჩყსმიტქბჰ\n1234567890\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                M.k.sw = this.cl == "1234567890\nქწერტყუიოპ\nასდფგჰჯკლ\nზხცვბნმ\n„“!@#$%—–°\n-ჭჱღთჸ-ჲ--\nჺშ-ჶჹჵჟჷ-\nძჴჩჳ-ჼN\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷";
                return;
            case X.s2 /* 12915 */:
                ular("{\n\"title\": \"kurdish\",\n\"onScreen\": {\n\"main\": [\n\"۱۲۳۴۵۶۷۸۹۰\",\n\"[U+0642][U+06A4][U+0641][U+063A][U+0639][U+06BE][U+06D5][U+062E][U+062D][U+062C][U+0686]\",\n\"[U+0634][U+0633][U+06CE][U+06CC][U+0628][U+0644][U+0627][U+062A][U+0646][U+0645][U+06A9]\",\n\"[SHIFT][U+0698][U+0632][U+0695][U+0631][U+062F][U+06C6][U+0648][U+067E][DEL]\",\n\"[TOOL][ALTGR:،][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\": [\n\"!؟()«»٪-/\",\n\"[U+064F][U+066B][U+060C][U+061B].:\",\n\"[U+0636][U+0635][U+064A][U+0626] [U+06B5][U+0622] [U+0650][U+064E] [U+06AF]\",\n\"[SHIFT] [U+0651][U+0640][U+2026] [U+064B] [U+062B][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:[U+200C]][ENTER]\"\n]\n}\n}", "{\n\"title\": \"Sorani\",\n\"onScreen\": {\n\"main\": [\n\"١٢٣٤٥٦٧٨٩٠\",\n\"قوەرتیئعۆپ\",\n\"اسدفگهژکل\",\n\"[SHIFT]زخجڤبنم[DEL]\",\n\"[TOOL][ALTGR:،][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\": [\n\"!@#$%^&*()\",\n\"[U+061F][MC:[U+0648][U+0648]][U+064A][U+0695][U+0637][U+06CE][U+0621][U+062D][U+0676][U+062B]\",\n\"[U+0622][U+0634][U+0630][U+0625][U+063A][U+200C][U+0623][U+0643][U+06B5]\",\n\"[SHIFT][U+0636][U+0635][U+0686][U+0638][U+0649][U+0629][U+0640][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}");
                mp(new String[]{"ضصثطذظ۱۲۳۴۵۶۷۸۹۰", "ێڤۆڵڕە١٢٣٤٥٦٧٨٩٠"});
                return;
            case X.x3 /* 13176 */:
                ul1("\ue8f0\ue8f1\ue8f2\ue8f3\ue8f4\ue8f5\ue8f6\ue8f7\ue8f8\ue8f9\ue8ff\n\ue8df\ue8e7\ue8d4\ue8e1\ue8e3\ue8e8\ue8e5\ue8d7\ue8dd\ue8de\n\ue8d0\ue8e2\ue8d3\ue8db\ue8d5\ue8d6\ue8d8\ue8df\ue8d9\n\ue8e9\ue8e4\ue8d2\ue8e6\ue8d1\ue8db\ue8da\n1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                M.k.sw = false;
                return;
            case X.ba /* 24930 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                un("әіңғүұҡөһёҙҫ");
                return;
            case X.fa /* 24934 */:
            case X.mz /* 31341 */:
                ular("۱۲۳۴۵۶۷۸۹۰\nقوعرتیہئظپ\nاسدفگهجکل\nزخثءبنم\n٪ًٌٍَُِّْ؟\nٌْٰٓطةىيؤٱ\nآشذصغحژك…\nضأچإ”»«\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔", "۱۲۳۴۵۶۷۸۹۰[U+200C]\nضصثقفغعهخحجچ\nشسیبلاتنمکگ\nظطزرذدپو\n!٬٫﷼٪×ـ*)(÷٭\nًٌٍَُِّْ][}{\nؤئيإأآة»«:؛\nكٓژٰٔء><؟\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                return;
            case X.ja /* 24938 */:
            case X.jabq1 /* 3301738 */:
            case X.jabq2 /* 3367274 */:
            case X.ain /* 7235937 */:
            case X.ryu /* 7698802 */:
                s = sJa;
                this.pp = true;
                ulzh();
                return;
            case X.ma /* 24941 */:
            case X.ar /* 29281 */:
            case X.tr2 /* 3306100 */:
                ular("١٢٣٤٥٦٧٨٩٠\nقشعرتطويهةث\nاسدفغحجكلظ\nزخصذبنمء\n٪ًٌٍَُِّْ؟\nڤ؛غڑتظےىەءٹ\nآڈذڤیخچگکأ\nژحضدپںٱـ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔", "١٢٣٤٥٦٧٨٩٠\nضصثقفغعهخحج\nشسيبلاتنمك\nظطذدزروة\n«»٬ـ؟؛❊°٫٪\nًٍَِڤٌُّْەچ\n÷ےىپآٹںکگ\nئءأإڑژؤڈ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                return;
            case X.pa /* 24944 */:
                ulsw("੧੨੩੪੫੬੭੮੯੦ੰ\nੳਅੇਰਤਯੁਿੋਪੱ\nਾਸਦ੍ਗਹਜਕਲ\nਙੜਚਵਬਨਮ\nਅਐਢਠਊਈਇਔ।॥\nੲਆੈਏਥਟੂੀੌਫਉ\nਓਸ਼ਧ਼ਘਝਖਲ਼\nਹਛੴਞਭਣਂ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷", "੧੨੩੪੫੬੭੮੯੦\nਤਾੲਰਟੇੁਿੋਪ\nੳਸਦਡਗਹਜਕਲਞ\nਜ਼ਣਚਵਬਨਮਫ਼\nੴਂੵਁ।॥ੂੱ\nਥਂਓਃਠੈੂੀੌਫ\nਅਸ਼ਧਢਘ੍ਝਖਲ਼ਙ\nਗ਼ਯਛੜਭੰੱਖ਼\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                this.sh = SHZW;
                s = sOth;
                return;
            case X.sa /* 24947 */:
            case X.bh /* 26722 */:
            case X.hi /* 26984 */:
            case X.pi /* 26992 */:
            case X.aw /* 30561 */:
                uld();
                ubr(',', (char) 2404);
                mp(new String[]{"।", "."});
                return;
            case X.ta /* 24948 */:
                this.f9 = K1.TAf9;
                ul1("ொ1234567890\nௌைாீூஹகதஜஞ\nோே்ிுபரசட\nெமநவலஸய\nஒ豈更車賈ஃ\nஔஐஆஈஊபங\nஓஏஅஇஉற\nஎணனழளஷ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.sd /* 25715 */:
            case X.khw /* 7825515 */:
                ular("1234567890ڏڌ\nقصيرتٿعڳوپڇچ\nاسدفگھجڪلکڱڍ\nزخطڀبہنمئـ\n٪’‘ًٌٍُْٰٖ)(\nَضِڙٽثغ۽ؤ”ڃڄ\nآشڊڦ“حُۡ:؛ـٺ\nذّظءٻهڻ۾ى؟\n۱۲۳۴۵٦۷۸۹۰><\n!٪][}{_-=|+~\n°•؎ؓٗؑؐؒ:؛'\"\nﷻﷲ۞ﷺ»«ى/\\﷽\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                return;
            case X.be /* 25954 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                mp(new String[]{"ищъ", "іў’"});
                return;
            case X.ne /* 25966 */:
            case X.nw /* 30574 */:
                ulsw("१२३४५६७८९०\nटौेरतयुिोपइए\nासदउगहजकल\nषडचवबनम्\nॐ#%/&*()॥।\nठऔैृथञूीओफईऐ\nआशधऊघअझखऽ\nऋढछँभणंङ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷", "श।॥घछटठडढणङ्\nऊधभचतथगषयउृे\nबकमानजवपिसु\nहअखदलफोर\nॐ१२३४५६७८९०ं\nऐ    ञ  इएैझ\n  ँआ    ईीू\n ऋ  ःौओऔ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                this.sh = SHZW;
                return;
            case X.te /* 25972 */:
                ulin("౧౨౩౪౫౬౭౮౯౦ృౄ\nౌైాీూబహగదజడొ\nోే్ిుపరకతచట\nెంమనవలసౕౖయ\n1234567890ఋౡఽ\nఔఐఆఈఊభఙఘధఝఢఞౘ\nఓఏఅఇఉఫఱఖథఛఠౙ\nఎఁణనఃళశషఒఌ౾॥\n£¥€$₹%^&*()№\n~`{}\\_-=|+«»ॐ\n[]@#±/÷'\"‹›卐\n…<>!;:?§,\n1234567890\nqwertyuiop\nasdfghjkl'\n₹zxcvbnm\\");
                return;
            case X.tf /* 26228 */:
                ul1("1234567890\nⴰⵣⴻⵔⵜⵢⵓⵉⵄⵃ\nⵇⵙⴷⴼⴳⵀⵊⴽⵍⴹ\nⵡⵅⵛⵖⴱⵏⵎ\n!@#$%^&*()\nⴶⵥⵤⵗⵕⵟⵝⵌⵐⵂⵒ\nⵈⵚⴸⵠⴴⴵⵁⵋⴿⴾⴺ\nⵯⵆⵞⵘⴲⵑ-\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.bg /* 26466 */:
                s = sCy;
                ulo("ч1234567890ю\nявертъуиопшщ\nасдфгхйкл\nзьцжбнм\nЧ!@№$%^&*()Ю\nЯВЕРТЪУИОПШЩ\nАСДФГХЙКЛ\nЗЬЦЖБНМ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷", "1234567890\nуеишщксдзц\nьяаожгтнвмч\nюйъфхпрлб\nы!?+\"%=:/_№\nУЕИШЩКСДЗЦ\nЬЯАОЖГТНВМЧ\nЮЙЪФХПРЛБ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.tg /* 26484 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                mp(new String[]{"цщыь", "қҳҷӣ"});
                un("ё!№-+:;\\ғӯ");
                return;
            case X.ug /* 26485 */:
                ular("1234567890\nچۋېرتيۇىوپ\nاسدفگخجكل\nزشغۋبنمئ\n٪ًٌٍَُِّْ؟\n-+ە{}*ۈـۆ'\n@ش][❊ھچق\nژحض:؛ڭ\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐", "1234567890\nچۋېرتيۇڭوپ\nھسداەىقكل\nزشغۈبنمئ\n«»٬ـ؟؛❊°٫٪\n!@#$%^&*()\n»«ژفگخجۆ\n؟؛ـ:*-'/\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐");
                return;
            case X.th /* 26740 */:
                ulsw("่้๊๋฿ฺํ๎-็\nไวเรทยุิอพ\nัสดฟกหจคล์\nซงชึบนม\n๑๒๓๔๕๖๗๘๙๐\nใฬแฤถญูีโผ\nาศตฝฆฮภขฦๆ\nษธฉืปณำ\n1234567890\nฐ๏๚๛ฑ|=_+\nๅ@ฎฏ$£¥€ฯ\n…ฒฌ/?;:\n!@#$%^&*()\nqwertyuiop\nasdfghjkl'\nฃzxcvbnmฅ", "ๅภถุึคตจขช\nๆไำพะัีรนยบล\nฟหกดเ้่าสวง\nผปแอิืทมใฝ\n๑๒๓๔ู฿๕๖๗๘๙\n๐-ฎฑธํ๊ณฯญฐ\nฤฆฏโฌ็๋ษศซ๚\n๛๏ฉฮฺ์ฒฬฦ\n£¥€$%^&*()№\n~`{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?§,\n1234567890\nqwertyuiop\nasdfghjkl'\nฃzxcvbnmฅ");
                return;
            case X.si /* 26995 */:
                this.f9 = K1.SIf9;
                ul1("{\n\"title\":\"Sinhala\",\n\"onScreen\":{\n\"main\":[\n\"[MC:්\u200dර]ේෛොෝෞෟඈඏ\",\n\"ුඅැරඑහමසදචඤ\",\n\"්ිාෙටයවනකත\",\n\"[SHIFT]ංජඩඉබපලග[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\":[\n\"[MC:ර්\u200d]ඳඟඬඒඳආඇ෴\",\n\"ූඋෑඍඔශඹෂධඡඥ\",\n\"ෟීෘෆඨ[MC:්\u200dය][MC:ළු]ණඛථඕ\",\n\"[SHIFT]ඃඣඪඊභඵළඝ[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n\n");
                this.sh = SHZW;
                return;
            case X.yi /* 27001 */:
                boolean zG233 = Old.g233();
                this.so = zG233;
                this.rtl = !zG233;
                s = sDv;
                this.f9 = K1.IWf9;
                ulo("1234567890\nקשערתטויופ\nאסדפגהחכל\nזךצובנמ\nְֱֲֳִֵֶַָֻ\nֿ豈#$%₪更車賈ף\n–滑„“”‘’ך串\n—ךץ‘ּןם\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷†‡\n[]@#±/÷'\".«\n…<>!;:?,‹›\n!@#$%^&*()\nqwertyuiop\nasdfghjkl'\n₪zxcvbnm\\", "ּ1234567890\n[SHIFT]קראטוןםפ[DEL]\nשדגכעיחלךף\nזסבהנמצתץ\nְֱֲֳִֵֶַָֻ\n;$€₪賈…ֿ־\n豈„“”車‘’串\n–—֞”֜’滑!?\n1234567890\n אָאַײַװוּפֿפּ\nשׂ  כּ יִײױ  \n  בּבֿנמצתּץ \n£¥€$%^&*()\n~`{}\\_-=|+§\n[]@#±/÷'\".\n…<>!;:?,‹›");
                return;
            case X.ck /* 27491 */:
                s = s1;
                ul1("ᏊᎱᏩᏙᏦᏜᏋᏖᏒᏄᎿ\nᎪᎳᎡᏛᏔᏯᎤᎢᎣᏁᏕᏢ\nᎠᏍᏗᎩᎦᎯᏚᎸᎵᏨᏳ\nᎬᏴᏓᎥᎨᎾᏅᏂᎶ\nᏊᎱᏇᏧᎰᎹᏝᏡᎺᎼᎽ\nᏆᏫᏣᏏᏘᏲᎭᏱᏬᏪᏑᎴ\nᏌᏎᏐᏈᏥᎲᎫᎧᎮᏠᏮ\nᏃᏭᏟᏞᏰᎻᎷᏉᏤ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.kk /* 27499 */:
            case X.tv /* 30324 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                un("әіңғүұқөһё");
                return;
            case X.mk /* 27501 */:
                ulsr();
                mp(new String[]{"ђзѕћ", "ѓѕзќ"});
                return;
            case X.uk /* 27509 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                mp(new String[]{"ёъыэ", "ґїіє"});
                return;
            case X.cl /* 27747 */:
            case X.hm /* 28008 */:
            case X.ls /* 29548 */:
            case X.oka /* 6384495 */:
                ulabc();
                mp(new String[]{"rv", "þˇ"});
                this.ls1 = true;
                this.pp = true;
                AP.seq = false;
                return;
            case X.el /* 27749 */:
            case X.grc /* 6517351 */:
            case X.cpg /* 6778979 */:
            case X.pnt /* 7630448 */:
                s = sEl;
                ulo("1234567890\n´ςερτυθιοπ\nασδφγηξκλ\nζχψωβνμ\n῞῏῟῁῭¨῀˘ˉι\n´΅ΕΡΤΥΘΙΟΠ\nΑΣΔΦΓΗΞΚΛ\nΖΧΨΩΒΝΜ\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷\n[]@#±/÷'\".«»\n…<>!;:?,‹›\n`´῭΅῍῎῝᾿῾\nͱͳʹ͵ͷͻͼͽ·ϐϑϒ\nϕϖϗϙϛϝϞϠϣϥϧϩ\nϫϭϯϰϱϲϴϵ϶ϸϻ", "1234567890\n´ςερτυθιοπ\nασδφγηξκλ\nζχψωβνμ\n῞῏῟῁῭¨῀˘ˉι\n´΅ΕΡΤΥΘΙΟΠ\nΑΣΔΦΓΗΞΚΛ\nΖΧΨΩΒΝΜ\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷\n[]@#±/÷'\".«»\n…<>!;:?,‹›\n`´῭΅῍῎῝᾿῾\nͱͳʹ͵ͷͻͼͽ·ϐϑϒ\nϕϖϗϙϛϝϞϠϣϥϧϩ\nϫϭϯϰϱϲϴϵ϶ϸϻ");
                return;
            case X.ml /* 27757 */:
                ulin("ൗൺൻർൽൾ()ഃഋൃ\nൊൈാീൂബഹഗദജഡ\nോേ്ിുപരകതചട\nെംമനവലസയ\nഔ1234567890\nഒഐആഈഊഭ[MC:ങ്ങ]ഘധഝഢ\nഓഏഅഇഉഫറഖഥഛഠ\nഎണ[MC:ടി]ഴളശഷഞ\n£@₹$%^&*()\n[MC:യ്യ][MC:ക്ര][MC:പ്ര][MC:സ്ര][MC:ശ്ര][MC:മ്പ][MC:ങ][MC:ഗ്ഗ][MC:ദ്ദ][MC: ജ്ജ][MC:ഞ്ഞ]\n[MC:ങ്ക][MC:റ്റ]്[MC:ശ്ച][MC:ന്ത][MC:പ്പ][MC:്ര][MC:ക്ക][MC:ത്ത][MC:ച്ച][MC:ട്ട]\n[MC:ണ്ണ][MC:ഞ്ച][MC:ണ്ട][MC:മ്മ][MC:ന്ന][MC:്വ][MC:ല്ല][MC:സ്സ][MC:്യ][MC:ക്ഷ][MC:ന്റ]\n~`{}\\_-=|+§\n[]@#±/÷'\".\n…<>!;:?,‹›\n[MC:ണ്ഡ][MC:ദ്ധ][MC:ഞ്ജ][MC:ണ്ണ][MC:ന്മ][MC:വ്വ][MC:്ല][MC:ള്ള][MC:ശ്ശ][MC:സ്ഥ]", "ൊൺൻർൽൾ()ഃഋൃ\nൗൈാീൂബഹഗദജഡ\nോേ്ിുപരകതചട\nെംമനവലസയ\nഒ1234567890\nഔഐആഈഊഭങഘധഝഢ\nഓഏഅഇഉഫറഖഥഛഠ\nഎണഴഩശളഷഞ\n£¥€$%^&*()\n~`{}\\_-=|+§\n[]@#±/÷'\".\n…<>!;:?,‹›\n൧൨൩൪൫൬൭൮൯൦\nqwertyuiop\nasdfghjkl\n₹zxcvbnmൿ");
                return;
            case X.km /* 28011 */:
                ul1("១២៣៤៥៦៧៨៩០ឥឲ\nឆឹេរតយុិោផៀឪ\nាសដថងហ្កលើ់ឮ\nឋខចវបនមឦ។៊\nឝៗ៑៛ឞ៍័៏ឰឳ៌៎\nឈឺែឬទួូីៅភឿឧ\nឫៃឌធអះញគឡ៖៉ឭ\nឍឃជៈពណំឱ៕ឯ\n!@#$%^&*()ៜ៝\n×ឨឱឩឳ៙៚[]{}\n~`៛£¥€;:'\"៘\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷");
                return;
            case X.mm /* 28013 */:
                ulin("꯱꯲꯳꯴꯵꯶꯷꯸꯹꯰\nꯧꯩꯥ꯬ꯌꯕꯍꯒꯗꯖ\nꯣꯦꯑꯤꯎꯄꯔꯀꯇ\n꯬ꯪꯃꯅꯋꯂꯁ\n1234567890\nꯛꯆꯥ₹ꯠꯚꯉꯘꯙꯓ\n^ꯦ꯭ꯏꯨꯐꯞꯈꯊ\n꯫ ꯝꯟꯋꯜꯡ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.bn /* 28258 */:
                ulsw("১২৩৪৫৬৭৮৯০\nদূীরটএুিওপেো\nাসডতগহজকল\nয়শচআবনমৃ্\n!@#৳%^ঞৎ()\nধঊঈড়ঠঐউইঔফৈৌ\nঅষঢথঘঃঝখং\nযঢ়ছঋভণঙঁ।\n£¥€$₨^&*()\n~`{}\\_-=|+§\n[]@#!;:'\"।\n…/÷?,‹›<>\u200c৳\n1234567890\n―∑é®†Ωœøπ•\næß∂ƒ©ªº∆≠∞\nΩ≈ç√∫µ≤≥÷", "১২৩৪৫৬৭৮৯০\nৌৈাীূবহগদজডড়\nোে্িুপরকতচট\nংমনৱলসয়ৃ\n1234567890\nঔঐআঈঊভঙঘধঝঢঢ়\nওএঅইউফৰখথছঠ\nঁণশৎঃষয়ঞঋ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                this.sh = SHZW;
                mp(new String[]{"£", "₨"});
                return;
            case X.kn /* 28267 */:
                ulin("೧೨೩೪೫೬೭೮೯೦ೃ\nೌೈಾೀೂಬಹಗದಜಡೊ\nೋೇ್ಿುಪರಕತಚಟ\nೆಂಮನವಲಸಯ\n1234567890ಃ\nಔಐಆಈಊಭಙಘಧಝಢಞ\nಓಏಅಇಉಫಱಖಥಛಠ\nಎಒಣಋಳಶಷ|\n!@#$%^&*()್\n[]{}\\_-=|+ೄ\n~`£¥€;:'\"ೖ\n…<>/±÷,.?ೕ\n1234567890\nqwertyuiop\nasdfghjkl'\n₹zxcvbnm\\");
                return;
            case X.mn /* 28269 */:
                s = sCy;
                ulo("!ыёү:;[]шщ\nөеэртюуиопяъ\nасдфгхжклйь\nзчцвбнм\n№ЫЁҮ-*&₮ШЩ\nӨЕЭРТЮУИОПЯЪ\nАСДФГХЖКЛЙЬ\nЗЧЦВБНМ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷", "1234567890ещ\nфцужэнгшүзкъ\nйыбөахролдп\nячёсмитьвю\n№-\"₮:._,%?ЕЩ\nФЦУЖЭНГШҮЗКЪ\nЙЫБӨАХРОЛДП\nЯЧЁСМИТЬВЮ\n£¥€$%^&*()№₮\n~`{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?₽§,\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷");
                return;
            case X.pn /* 28272 */:
            case X.skr /* 7498611 */:
                ular("۱۲۳۴۵۶۷۸۹۰\nقوعرتےئیہپ؎\nاسدفگھجکلڭ\nزشچطبنمڪ\nٔ٪ًٌٍُِّْء\nٯؤؑڑٹ\u0601ٰٗۃيؔ\nآصڈٖغحضخَؒ\nذژثظؓںٱڡ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                xk(0, 1, XK.pun);
                mp(new String[]{" ٖۤءَؑيڡضٯٱئؓ٪ڪڭ۱۲۳۴۵۶۷۸۹۰", "ؑٓݙ٪ڊئٖ٘ڄڳݨءٻَـض١٢٣٤٥٦٧٨٩٠"});
                return;
            case X.bo /* 28514 */:
            case X.dz /* 31332 */:
                ulsw("༡༢༣༤༥༦༧༨༩༠\nཨཝེརཏཡིོུཔ\nའསདངགཧཇཀལཉ\nཟཛཅཙབནམ\n༹྅༸ཿ༔༷༵༅༄྾\nྸྭཻྲྟྱྀཽུྤ\nཱྶྡྔྒྷྗྐླྙ\nྯྫྕྩྦྣྨ\n1234567890\nྈ༼༽༺༻༿༾༈༐༏༎༑\n༪༫༬༭༮༯༰༱༲༳\n༒༓༕༖༗༘༙༉༊\n࿀࿁࿂࿃࿄࿅࿆࿇࿈࿉࿊࿋࿌\n྅༁ཻ༌ཊཐཋྀཽཕ\n༂༃ཤཥཌ྄གྷྃཁཀྵ\nཞཛྷཆཚབྷཎཾ\nༀ༁࿐࿑࿒࿓࿔࿕࿖࿗࿘\n༸༁ཻ༌ྚྠྛྀཽྥ\n༆༇ྴྵྜ྄ྒྷྃྑྐྵ\nྮྫྷྦྪྦྷྞཾ", "༡༢༣༤༥༦༧༨༩༠\nཀཁགངིེོུཅཆཇཉ\nཏཐདནཔཕབམཙཚཛཝ\nཞཟའཡརལཤསཧཨ\n༒༓༕༖༗༘༙༉༊\nྐྑྒྔ྄ྀཻཽྕྖྗྙ\nྟྠྡྣྤྥྦྨྩྪྫྭ\nྮྯཱྱྲླྴྶྷྸ\n༄༅ཿ༔ཾྃ༼༽༈ྈ྾༏༑\nྚྛྜྞ     \nཊཋཌཎ     \n      ཥ  \n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷");
                ubr((char) 3851, (char) 3853);
                return;
            case X.ko /* 28523 */:
                this.pp = true;
                ulko();
                return;
            case X.lo /* 28524 */:
                ul1("ຢຟໂຖຸູຄຕຈຂຊໍ\nົໄຳພະິີຮນຍບລ\nັຫກດເ້່າສວງ\nຜປແອຶືທມໃຝ\n໑໒໓໔໌ຼ໕໖໗໘໙豈\n更໐車_+賈滑ຣໜຽ-串\n句;.,:໊໋!?%=\n₭(ຯx龜龜ໆໝ$)\n\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm");
                this.f9 = K1.LOf9;
                return;
            case X.bp /* 28770 */:
            case X.as /* 29537 */:
                ulsw("১২৩৪৫৬৭৮৯০\nদূীরটএুিওপেো\nাসডতগহজকল\nয়শচআবনমৃ্\n!@#৳%^ঞৎ()\nধঊঈড়ঠঐউইঔফৈৌ\nঅষঢথঘঃঝখং\nযঢ়ছঋভণঙঁ।\n£¥€$₨^&*()\n~`{}\\_-=|+§\n[]@#!;:'\"।\n…/÷?,‹›<>\u200c৳\n1234567890\n―∑é®†Ωœøπ•\næß∂ƒ©ªº∆≠∞\nΩ≈ç√∫µ≤≥÷", "১২৩৪৫৬৭৮৯০\nৌৈাীূবহগদজডড়\nোে্িুপরকতচট\nংমনৱলসয়ৃ\n1234567890\nঔঐআঈঊভঙঘধঝঢঢ়\nওএঅইউফৰখথছঠ\nঁণশৎঃষয়ঞঋ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                this.sh = SHZW;
                mp(new String[]{"রৰ", "ৰর"});
                return;
            case X.mr /* 29293 */:
                uld();
                return;
            case X.or /* 29295 */:
                this.f9 = K1.ORf9;
                ulin("୧୨୩୪୫୬୭୮୯୦ୃ\nୌୈାୀୂହଗଦଜଡ଼\nୋେ୍ିୁପରକତଚଟ\nୟଂମନବଲସଯ\n豈更車賈滑串ଃଋ\nଔଐଆଈଊଙଘଧଝଢଞ\nଓଏଅଇଉଫରଖଥଛଠ\nୱଁଣଳଭଶଷଯ଼\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.sr /* 29299 */:
                ulsr();
                return;
            case X.ur /* 29301 */:
                ular("۱۲۳۴۵۶۷۸۹۰\nقوعرتےئیہپ؎\nاسدفگھجکلڭ\nزشچطبنمڪ\nٔ٪ًٌٍُِّْء\nٯؤؑڑٹ\u0601ٰٗۃيؔ\nآصڈٖغحضخَؒ\nذژثظؓںٱڡ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                ubr((char) 1548, (char) 1748);
                return;
            case X.ks /* 29547 */:
                ular("۱۲۳۴۵۶۷۸۹۰\nقوعرتےئیہپ؎\nاسدفگھجکلڭ\nزشچطبنمڪ\nٔ٪ًٌٍُِّْء\nٯؤؑڑٹ\u0601ٰٗۃيؔ\nآصڈٖغحضخَؒ\nذژثظؓںٱڡ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                return;
            case X.ps /* 29552 */:
                ular("۱۲۳۴۵۶۷۸۹۰\nضصثقفغعهخحجچ\nشسیبلاتنمکګ\nۍېزرذدړوږ\n«»٬ـ؟؛؋°٫٪\nًٌٍَُِّْځڅ\nښئيپأآټڼةكگ\nظطژءإډؤۇۉ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                return;
            case X.tt /* 29812 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                mp(new String[]{"цщъжь", "өәүңҗ"});
                un("һц!ё№-+щжьъ");
                return;
            case X.cu /* 30051 */:
                ul1("ⰰⰱⰲⰳⰴⰵⰶⰷⰸⰹⰺⰻ\nⰼⰽⰾⰿⱀⱁⱂⱃⱄⱅⱆⱇ\nⱈⱉⱊⱋⱌⱍⱎⱏⱐⱑⱒⱓ\nⱔⱕⱖⱗⱘⱙⱚⱛⱜⱝⱞ\nⰀⰁⰂⰃⰄⰅⰆⰇⰈⰉⰊⰋ\nⰌⰍⰎⰏⰐⰑⰒⰓⰔⰕⰖⰗ\nⰘⰙⰚⰛⰜⰝⰞⰟⰠⰡⰢⰣ\nⰤⰥⰦⰧⰨⰩⰪⰫⰬⰭⰮ\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                M.k.sw = false;
                return;
            case X.gu /* 30055 */:
                ulsw("₹૧૨૩૪૫૬૭૮૯૦ૄૃ\nૌૈાીૂબહગદજડ઼\nોે્િુપરકતચટૉ\nંમનવલસષ।ય\nॐઍ[MC:ૅ][MC:્ર][MC:ર્][MC:જ્ઞ][MC:ત્ર][MC:ક્ષ][MC:શ્ર]()ઃઋ\nઔઐઆઈઊભઙઘધઝઢઞ\nઓએઅઇઉફરખથછઠઑ\nઁણનવળશષ।ય\n£¥€$%^&*()№\n~`{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?§,", "૧૨૩૪૫૬૭૮૯૦ડ\nૅઅેરતયુિોપ\nાસદ્ગહજકલટ\nઙષચવબનમ\n1234567890\nૉઆૈૃથઠૂીૌફ\nાશધ઼ઘઃઝખળ:\nઁઢછઞભણં\n1234567890\nઍએઐઋટઠઉઊઇઈ\nઅઆડઢ્ઓઔ–\n₹ઞઁ।॥’‘•—\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷†‡\n[]@#±/÷'\".«\n…<>!;:?,‹›");
                this.sh = SHZW;
                return;
            case X.ru /* 30066 */:
            case X.xal /* 7102840 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.cv /* 30307 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                un("ӑӗёәіӳҫ");
                return;
            case X.dv /* 30308 */:
                ular("1234567890\nްއެރތޔުިޮޕ\nަސދފގހޖކލ\nޒ×ޗވބނމ\n`~؛ـ؟:\"'/\nޤޢޭޜޓޠޫީޯ÷\nާށޑﷲޣޙޛޚޅ\nޡޘޝޥޞޏޟ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.iw /* 30569 */:
                boolean zG234 = Old.g233();
                this.so = zG234;
                this.rtl = !zG234;
                s = sDv;
                this.f9 = K1.IWf9;
                ulo("1234567890\nקשערתטויופ\nאסדפגהחכל\nזךצובנמ\nְֱֲֳִֵֶַָֻ\nֿ豈#$%₪更車賈ף\n–滑„“”‘’ך串\n—ךץ‘ּןם\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷†‡\n[]@#±/÷'\".«\n…<>!;:?,‹›\n!@#$%^&*()\nqwertyuiop\nasdfghjkl'\n₪zxcvbnm\\", ";1234567890\n[SHIFT]קראטוןםפ[DEL]\nשדגכעיחלךף\nזסבהנמצתץ'\nְִֵֶַָֻ\nQWERTYUIOP\nASDFGHJKL\n[SHIFT]ZXCVBNM[DEL]\n:!@#$%^&*)(\nְֵֶַָֹֻּ׆נ\n₪ֲֳִׁׂ+ֱ־–\n?><][”„’‚\"\n><][}{_-=+\nQWERTYUIOP\nASDFGHJKL\n/ZXCVBNM\\");
                return;
            case X.jw /* 30570 */:
                ular("١٢٣٤٥٦٧٨٩٠\nقۋعرتيوىهڤ\nاسدفݢءجكل\nزخچۏبنم\n٪ًٌٍَُِّْ؟\nْڠغثطظُۑةّ\nآشضأگحإڬِ\nذژصؤپڽئ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                return;
            case X.by /* 31074 */:
                ul1("1234567890\n᜔ᜏᜒᜍᜆᜌᜂᜁᜓᜉ\nᜀᜐᜇᜉᜄᜑᜑᜃᜎ\nᜐᜅᜅᜊᜊᜈᜋ\n!@#$%^&*()\nqwertyuiop\nasdfghjkl\nzxcvbnm\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.hy /* 31080 */:
                ulo("էթփձջ՞ևրչճժշ\nքոեռտըւիօպխծ\nասդֆգհյկլ:()\nզղցվբնմ«»\nԷԹՓՁՋ№֏ՐՉՃԺՇ\nՔՈԵՌՏԸՒԻՕՊԽԾ\nԱՍԴՖԳՀՅԿԼ;{}\nԶՂՑՎԲՆՄ<>\n1234567890-+\n!@#$%^&*®©[]\n՝՜՛֊|—_='\"\\/\n§™¥€£•~†?\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷", "։ձյ՛,-.«»օռժ\nխվէրդեըիոբչջ՚\nաստֆկհճքլթփ\nզցգւպնմշղծ\n՜ՁՅ★–—և()ՕՌԺ\nԽՎԷՐԴԵԸԻՈԲՉՋ՞\nԱՍՏՖԿՀՃՔԼԹՓ\nԶՑԳՒՊՆՄՇՂԾ\n!@#$%^&*()[]\n՝և£®¥€•‹՚›|՜՞\n§՝™ƒ©„‘’«»+\n՟֊՜№{}≤≥?!\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷");
                s = sHY;
                return;
            case X.ky /* 31083 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                un("!№ү\"ң-%ө?ё");
                return;
            case X.my /* 31085 */:
            case X.mnw /* 7827053 */:
                AP.seq |= M.i.zw;
                ulsw("၁၂၃၄၅၆၇၈၉၀\nသဝရေတယိုခပ\nအစဒဖဂဟ်ကလ\nဇဆငဘဗနမ\nဋဃဌဏၛဩၝဴ()\nဉွဵုညဲူဳြဓထ\nံားါ္ျ၊။ၲ\nၞၟၠဍဧဨဣဥဎ\nဿဠ\n~`£¥€;:'\"?\n…<>/±÷,.‹›\n1234567890\n«∑é®†Ωœøπ•\næß∂ƒ©ªº∆≠∞\nΩ≈ç√∫µ≤≥÷", "၁၂၃၄၅၆၇၈၉၀\nဆတနမအပကငသစဟဩ\nေျိ္ွ့ြုူးဒ\nဖထခလဘညာယဈ၊\nၚၛၜၝဨဍဋရဂဳ\nဧရဣ၎ဤ၌ဥ၍ဉဏဿဪ\nဗှီ်၏ံဲဋဍဴဓၲ\nဇဌဃဠဝဂါဎဦ။\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm");
                this.sh = SHZW;
                if (7827053 == M.lc.ul[0]) {
                    mp(new String[]{"င", "ၚ"});
                    return;
                }
                return;
            case X.sh1 /* 3238003 */:
                ul1("{\n\"title\":\"Shavian\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[MC:𐑶][MC:𐑢][MC:𐑧][MC:𐑮][MC:𐑑][MC:𐑭][MC:𐑳][MC:𐑦][MC:𐑪][MC:𐑐]\",\n\"[MC:𐑩][MC:𐑕][MC:𐑛][MC:𐑓][MC:𐑜][MC:𐑣][MC:𐑘][MC:𐑒][MC:𐑤]\",\n\"[SHIFT][MC:𐑟][MC:𐑻][MC:𐑗][MC:𐑝][MC:𐑚][MC:𐑯][MC:𐑥][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\n\"shifted\":[\n\"!@#$%^&*()\",\n\"[MC:𐑬][MC:𐑾][MC:𐑱][MC:𐑸][MC:𐑔][MC:𐑷][MC:𐑫][MC:𐑰][MC:𐑴][MC:𐑹]\",\n\"[MC:𐑨][MC:𐑖][MC:𐑼][MC:𐑲]·[MC:𐑞][MC:𐑡]\",\n\"[SHIFT][MC:𐑠][MC:𐑺][MC:𐑽][MC:𐑿]·[MC:𐑙][MC:𐑵][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n");
                return;
            case X.brah /* 3240546 */:
                ul1("[MC:𑀀][MC:𑀁][MC:𑀂][MC:𑀃][MC:𑀄][MC:𑀅][MC:𑀆][MC:𑀇][MC:𑀈][MC:𑀉][MC:𑀊][MC:𑀋][MC:𑀌][MC:𑀍]\n[MC:𑀎][MC:𑀏][MC:𑀐][MC:𑀑][MC:𑀒][MC:𑀓][MC:𑀔][MC:𑀕][MC:𑀖][MC:𑀗][MC:𑀘][MC:𑀙][MC:𑀚][MC:𑀛]\n[MC:𑀜][MC:𑀝][MC:𑀞][MC:𑀟][MC:𑀠][MC:𑀡][MC:𑀢][MC:𑀣][MC:𑀤][MC:𑀥][MC:𑀦][MC:𑀧][MC:𑀨][MC:𑀩]\n[MC:𑀪][MC:𑀫][MC:𑀬][MC:𑀭][MC:𑀮][MC:𑀯][MC:𑀰][MC:𑀱][MC:𑀲][MC:𑀳][MC:𑀴][MC:𑀵][MC:𑀶][MC:𑀷]\n[MC:𑀸][MC:𑀹][MC:𑀺][MC:𑀻][MC:𑀼][MC:𑀽][MC:𑀾][MC:𑀿][MC:𑁀][MC:𑁁][MC:𑁂][MC:𑁃][MC:𑁄][MC:𑁅]\n[MC:𑁆][MC:𑁇][MC:𑁈][MC:𑁉][MC:𑁊][MC:𑁋][MC:𑁌][MC:𑁍][MC:𑁒][MC:𑁓][MC:𑁔][MC:𑁕][MC:𑁖][MC:𑁗]\n[MC:𑁘][MC:𑁙][MC:𑁚][MC:𑁛][MC:𑁜][MC:𑁝][MC:𑁞][MC:𑁟][MC:𑁠][MC:𑁡][MC:𑁢][MC:𑁣][MC:𑁤][MC:𑁥]\n[MC:𑁦][MC:𑁧][MC:𑁨][MC:𑁩][MC:𑁪][MC:𑁫][MC:𑁬][MC:𑁭][MC:𑁮][MC:𑁯][MC:BNJ]\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            case X.ff2 /* 3303014 */:
                ulo("ߵ߁߂߃߄߅߆߇߈߉߀-=\nߓߥߋߝߖߠߍߌߎߘߧߏߟ\nߊߛߦߗߚߣߢߙߤߐߔ\nߡߒߜߑߕߞߨ߮߰߯\n~߱@߳$%^&*()_+\nיװבףלצדגהמ׳וץ\nאסױםנשרןתזך\n|קטעחכפ<>/\n'1234567890-=\n[MC:nj]wertyuiop[MC:ng][MC:mb]ɓ\nasdfghjkl[MC:nd]ƴ\n[MC:ny]ŋcɗbnm,.?\n£¥€$%^&*()№℥\n~`ߪ}\\_߬߫߭+§∷†‡\nߩ]@#±/÷'\"«»\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b", "ߵ߁߂߃߄߅߆߇߈߉߀-=\nߓߥߋߝߖߠߍߌߎߘߧߏߟ\nߊߛߦߗߚߣߢߙߤߐߔ\nߡߒߜߑߕߞߨ߮߰߯\n~߱@߳$%^&*()_+\nיװבףלצדגהמ׳וץ\nאסױםנשרןתזך\n|קטעחכפ<>/\n'1234567890-=\n[MC:nj]wertyuiop[MC:ng][MC:mb]ɓ\nasdfghjkl[MC:nd]ƴ\n[MC:ny]ŋcɗbnm,.?\n£¥€$%^&*()№℥\n~`ߪ}\\_߬߫߭+§∷†‡\nߩ]@#±/÷'\"«»\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b");
                return;
            case X.tk2 /* 3304308 */:
                ular("{\n\"title\":\"Türkmenتۆرکمنچه\",\n\"onScreen\":{\n\"main\":[\n\"ؤۆۏࢥذدژپظطچ\",\n\"ضصثقفغعهخحج\",\n\"شسیبلاتنمکگ\",\n\"[SHIFT]ێۇزرآأېوٰ[DEL]\",\n\"[TOOL][ALTGR:،][SPACE][][][123:\u200c][SYM:.][ENTER]\"\n],\n\n\"sym\":[\n\"!@#$۞٪ &*()\",\n\"[]{}\\\\_-=|+\",\n\"~؎﷼£₼€:؛'\\\"\",\n\"ﷲ…؏؞«»/ـ.؟\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\n\"altGr\":[\n\"1234567890\",\n\"\u200e\u200f \u202e   \",\n\"°•ى_−ٱ،﴾﴿;\\\"\",\n\"<>ٖٕ…,'?‐۔\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\n\"shifted\":[\n\"۱۲۳۴۵۶۷۸۹۰﷼\",\n\"×!\\\"=٪÷ة)(−+\",\n\"َُِّ؛إـ«»:؟\",\n\"[SHIFT]ٓ/ءئ\u200aًٌٍْ[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n]\n}\n}");
                return;
            case X.su2 /* 3306867 */:
                ulsw("{\n\"title\":\"ᮞᮥᮔ᮪ᮓ\",\n\"onScreen\":{\n\"main\":[\n\"᮱᮲᮳᮴᮵᮶᮷᮸᮹᮰ᮢ\",\n\"ᮋᮝᮨᮛᮒᮚᮥᮤᮧᮕ᮫\",\n\"᮪ᮞᮓᮖᮌᮠᮏᮊᮜᮩᮍ\",\n\"[SHIFT]ᮐᮟᮎᮗᮘᮔᮙᮦ[DEL]\",\n\"[TOOL][ALTGR:, ][SPACE][][][SYM:. ][ENTER]\"\n],\n\n\"shifted\":[\n\"᳀᳁᳂᳃᳄᳅᳆᳇ᮀᮁᮣ\",\n\"ᮾᮭᮈᮻᮒᮡᮅᮄᮇᮕᮑ\",\n\"ᮃᮯᮓᮖᮌᮂᮏᮯᮼᮉᮮ\",\n\"[SHIFT]ᮐᮟᮎᮗᮽᮿᮬᮆ[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}", "{\n\"title\":\"ᮣᮤᮥ\",\n\"onScreen\":{\n\"main\":[\n\"ᮣᮤᮥᮦᮧᮨᮩ᮪ᮭ\",\n\"ᮃᮄᮅᮆᮇᮈᮉᮊᮋᮌᮍ\",\n\"ᮎᮏᮐᮑᮒᮓᮔᮕᮖᮗᮘ\",\n\"[SHIFT]ᮙᮚᮛᮜᮝᮞᮟᮠ[DEL]\",\n\"[TOOL][ALTGR:, ][SPACE][][][SYM:. ][ENTER]\"\n],\n\n\"shifted\":[\n\"ᮀᮁᮂ᮫ᮬ\",\n\"᮱᮲᮳᮴᮵᮶᮷᮸᮹᮰!\",\n\"ᮮᮯᮺᮻᮼᮽᮾᮿᮡᮢ?\",\n\"[SHIFT]᳀᳁᳂᳃᳄᳅᳆᳇[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            case X.jv2 /* 3307114 */:
                ul1("{\n\"title\":\"ꦗꦮ\",\n\"onScreen\":{\n\"main\":[\n\"꧋ꦉꦊ꧑꧒꧓꧔꧕꧖꧗꧘꧙꧐\",\n\"ꦽꦿꦂꦁꦔꦧꦲꦒꦢꦗꦝꦚ\",\n\"ꦻꦴꦶꦸꦺꦼꦥꦫꦏꦠꦕꦛ\",\n\"[SHIFT]ꦾꦃꦤꦩꦮꦭꦱꦪ꧀[DEL]\",\n\"[TOOL][ALTGR:꧈][SPACE][][][SYM:꧉][ENTER]\"\n],\n\n\"shifted\":[\n\"꧊꧞꧟ꧏꦋ꧌꧍꧁꧂꧃꧄꧅ꦀ\",\n\"ꦵ꧆꧇ꦹꦷꦨꦐꦓꦣꦙꦞꦘ\",\n\"ꦄꦆꦈꦌꦎꦅꦦꦬꦑꦡꦖꦜ\",\n\"[SHIFT]ꦍꦇꦟ꦳꧈꧉xꦯꦰ?[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            case X.ug3 /* 3368821 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                un("әіңғүұқөһҗё");
                return;
            case X.kaa /* 6381931 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                un("әіңғүўқөҳё");
                return;
            case X.uga /* 6383477 */:
                ul1("1234567890\n[U+10396][U+10386][U+10398][U+10397][U+1039A][U+1038A][U+1039C][U+1039B][U+10393][U+10394][U+1039F]\n[U+10380][U+10392][U+10384][U+1038F][U+10382][U+10385][U+10383][U+1038B][U+1038D][U+10399][U+1039D]\n[U+10387][U+10391][U+10395][U+1038C][U+10381][U+10390][U+1038E][U+10389][U+10388]\n!@#$%^&*()´\nqwṯrty[MC:ʾu][MC:ʾi]ʿp-\n[MC:ʾa]sdḏghḫklġ'\nzẓṣšbnmṭḥ\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            case X.dta /* 6386788 */:
                ul1("᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐᠊\nᠴᠸᡝᠷᡨᠶᡠᡳᠣᡦ\nᠠᠰᡩᡫᡬᠵᡴᠯᠩ\nᡯᡧᡮᡡᠪᠨᠮᡳ\n~!@#¥%…\u200c\n[U+180B][U+180C][U+180D]ᡰTYUᡟ\nASDFᡬᡭJᠺ\nᡷXᡱVBᠨ。.,\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                ubr((char) 6152, (char) 6153);
                this.sh = SHZW;
                return;
            case X.azb /* 6453857 */:
                ular("{\n\"title\":\"Azeri\",\n\"onScreen\":{\n\"main\":[\n\"\\u00F7\\u06F1\\u06F2\\u06F3\\u06F4\\u06F5\\u06F6\\u06F7\\u06F8\\u06F9\\u06F0\\u002D\\u003D\",\n\"\\u0624\\u06C6\\u06CF\\u0642\\u0641\\u063A\\u0639\\u0647\\u062E\\u062D\\u062C\\u0686\",\n\"\\u0634\\u0633\\u06CC\\u0628\\u0644\\u0627\\u062A\\u0646\\u0645\\u06A9\\u06AF\\u067E\",\n\"[SHIFT]\\u060C\\u063D\\u06C7\\u0632\\u0631\\u0623\\u062F\\u0626\\u0648\\u002E\\u002F[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n \n\"shifted\":[\n\"\\u00D7\\u0021\\u0022\\u0023\\u0024\\u066A\\u005E\\u0026\\u066D\\u0029\\u0028\\u005F\\u002B\",\n\"\\u0636\\u0635\\u064B\\u0643\\u060C\\u200A\\u002C\\u005D\\u005B\\u005C\\u007D\\u007B\",\n\"\\u064E\\u064F\\u0650\\u0651\\u061B\\u0622\\u0640\\u00AB\\u00BB\\u003A\\u0040\\u062B\",\n\"[SHIFT]\\u007C\\u0638\\u0637\\u0698\\u200A\\u0625\\u0630\\u0621\\u003C\\u003E\\u061F[DEL]\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n],\n \n\"sym\":[\n\"!@#$\\u06DE\\u066A &*()\",\n\"[]{}\\\\_-=|+\",\n\"~\\u060E\\uFDFC\\u00A3\\u20BC\\u20AC:\\u061B'\\\"\",\n\"\\uFDF2\\u2026\\u060F\\u061E\\u00AB\\u00BB/\\u0640.\\u061F\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n],\n \n\"altGr\":[\n\"1234567890\",\n\"\\u200E\\u200F\\u202D\\u202E\\u202C\\u202A\\u202B\",\n\"\\u00B0\\u2022\\u0649_\\u2212\\u0671\\u060C\\uFD3E\\uFD3F;\\\"\",\n\"<>\\u0656\\u0655\\u2026,'?\\u2010\\u06D4\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n]\n}\n}\n", "{\n\"title\":\"Azeri\",\n\"onScreen\":{\n\"main\":[\n\"\\u06F1\\u06F2\\u06F3\\u06F4\\u06F5\\u06F6\\u06F7\\u06F8\\u06F9\\u06F0\\u0686\",\n\"\\u0624\\u06C6\\u06CF\\u0642\\u0641\\u063A\\u0639\\u0647\\u062E\\u062D\\u062C\",\n\"\\u0634\\u0633\\u06CC\\u0628\\u0644\\u0627\\u062A\\u0646\\u0645\\u06A9\\u06AF\",\n\"[SHIFT]\\u063D\\u06C7\\u0632\\u0631\\u0623\\u062F\\u0626\\u0648\\u067E[DEL]\",\n\"[TOOL][ALTGR:\\u060C][SPACE][][][123:[U+200C]][SYM:.][ENTER]\"\n],\n \n\"shifted\":[\n\"\\u00D7\\u0021\\u0022\\u0023\\u0024\\u066A\\u005E\\u0026\\u066D\\u0029\\u0028\\u005F\\u002B\",\n\"\\u0636\\u0635\\u064B\\u0643\\u060C\\u200A\\u002C\\u005D\\u005B\\u005C\\u007D\\u007B\",\n\"\\u064E\\u064F\\u0650\\u0651\\u061B\\u0622\\u0640\\u00AB\\u00BB\\u003A\\u061F\\u0040\",\n\"[SHIFT]\\u007C\\u0638\\u0637\\u0698\\u200A\\u0625\\u0630\\u0621\\u062B\\u003C\\u003E[DEL]\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n],\n \n\"sym\":[\n\"!@#$\\u06DE\\u066A &*()\",\n\"[]{}\\\\_-=|+\",\n\"~\\u060E\\uFDFC\\u00A3\\u20BC\\u20AC:\\u061B'\\\"\",\n\"\\uFDF2\\u2026\\u060F\\u061E\\u00AB\\u00BB/\\u0640.\\u061F\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n],\n \n\"altGr\":[\n\"1234567890\",\n\"\\u200E\\u200F\\u202D\\u202E\\u202C\\u202A\\u202B\",\n\"\\u00B0\\u2022\\u0649_\\u2212\\u0671\\u060C\\uFD3E\\uFD3F;\\\"\",\n\"<>\\u0656\\u0655\\u2026,'?\\u2010\\u06D4\",\n\"[LOCK][ALTGR:\\u200D][SPACE][][][SYM:\\u200C][ENTER]\"\n]\n}\n}\n");
                return;
            case X.mnc /* 6516333 */:
                ul1("᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐᠊\nᡮᠸᡝᡵᡨᠶᡠᡳᠣᡦ\nᠠᠰᡩᡶᡤᡥᠵᡴᠯᠩ\nᡯᡧᠴᡡᠪᠨᠮ豈\n~!@#¥%…\u200c\n[U+180B][U+180C][U+180D]ᡰTYᡡᡟ\nAᡧDFᡬᡭᡷᠺ\nᡰXᡱVBᠨ。.,\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                ubr((char) 6152, (char) 6153);
                this.f9 = K1.MNf9;
                this.sh = SHZW;
                return;
            case X.syc /* 6519155 */:
                ul1("\u070f1234567890-=\nܔܨܖܩܦܜܥܗܞܚܓܕ\nܫܣܝܒܠܐܬܢܡܟܛ\n][ܤܪܧ܀.ܘܙ܇\n̮!̥̊݉♰♱܊»)(«+\nܰܳܶܺܽ݀݁̈̄̇̃݊\nܑܱܴܷܻܾ،̤̱̣̰\nܸܼܹ݂ܲܵܿـ؛؟\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.ave /* 6649441 */:
                ul1("{\"title\":\"Avestan\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[U+10B00][U+10B01][U+10B02][U+10B03][U+10B04][U+10B05][U+10B06][U+10B07][U+10B08][U+10B09][U+10B0A]\",\n\"[U+10B0B][U+10B0C][U+10B0D][U+10B0E][U+10B0F][U+10B10][U+10B11][U+10B12][U+10B13][U+10B14][U+10B15]\",\n\"[SHIFT][U+10B16][U+10B17][U+10B18][U+10B19][U+10B1A][U+10B1B][U+10B1C][U+10B1D][U+10B1E][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\n\"shifted\":[\n\"!@#$%^&*()\",\n\"[U+10B1F][U+10B20][U+10B21][U+10B22][U+10B23][U+10B24][U+10B25][U+10B26][U+10B27][U+10B28][U+10B29]\",\n\"[U+10B2A][U+10B2B][U+10B2C][U+10B2D][U+10B2E][U+10B2F][U+10B30][U+10B31][U+10B32][U+10B33][U+10B34]\",\n\"[SHIFT][U+10B35][U+10B39][U+10B3A][U+10B3B][U+10B3C][U+10B3D][U+10B3E][U+10B3F]:[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n");
                return;
            case X.lif /* 6711660 */:
                ulsw("{\n\"title\":\"Limbu\",\n\"onScreen\":{\n\"main\":[\n\"◌᥇᥈᥉᥊᥋᥌᥍᥎᥏᥆\",\n\"ᤤᤘᤧᤖᤋᤕᤢᤡᤨᤐ\",\n\"ᤠᤛᤍ᤻ᤃᤜᤈᤁᤗ\",\n\"[SHIFT]ᤅᤙᤆ᤹ᤒᤏᤔ[DEL]\",\n\"[TOOL][ALTGR:।][SPACE][][][SYM:॥][ENTER]\"\n],\n\"shifted\":[\n\"ᤲ1234567890\",\n\"ᤦᤫᤣᤪᤌᤩᤱᤵᤥᤑ\",\n\"ᤀᤚᤎᤷᤄᤳᤉᤂᤰᤸ\",\n\"[SHIFT]᥅᥄ᤇ᤺ᤓᤊᤴᤶ[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}", "{\n\"title\":\"Limbu\",\n\"onScreen\":{\n\"main\":[\n\"◌᥇᥈᥉᥊᥋᥌᥍᥎᥏᥆\",\n\"ᤪᤎᤓᤆᤋᤌᤃᤅᤕᤇᤧᤣ\",\n\"ᤒᤁᤔᤠᤏᤈᤘᤐᤡᤛᤢ\",\n\"[SHIFT]ᤙᤜᤀᤂᤍᤗᤑ᤻[DEL]\",\n\"[TOOL][ALTGR:।][SPACE][][][SYM:॥][ENTER]\"\n],\n\"shifted\":[\n\"ᤲ१२३४५६७८९०\",\n\",.$%ᤳ/ᤷᤱᤩᤄᤨᤦ\",\n\"!ᤰᤶᤖᤴ@ᤫᤵ;:ᤥ\",\n\"[SHIFT]᥅᥄᤹()ᤸ᤺?[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            case X.kxf /* 6715499 */:
                if (this.ul[0] < 2) {
                    p("{\n\"title\":\"Kawyaw2\",\n\"onScreen\":{\n\"main\":[\n\"1234567890[MC:[U+0302][U+030C]]\",\n\"wertyuiop\",\n\"asd[U+0300]ghjkl\",\n\"[SHIFT][U+0324]c[U+030C]bnm[U+0302][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}");
                    return;
                } else {
                    ulabc();
                    return;
                }
            case X.bug /* 6780258 */:
                ul1("1234567890\nᨃᨋᨙᨑᨈᨐᨘᨗᨚᨄᨎ\nᨕᨔᨉᨂᨁᨖᨍᨀᨒᨇ᨟\nᨛᨏᨌᨓᨅᨊᨆ᨞\n!@#$%^&*()\nqwertyuiop\nasdfghjkl\nzxcvbnm\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.sah /* 6840691 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                un("!№үҕһҥ-%ө?ё");
                return;
            case X.csh /* 6845283 */:
                AP.seq |= M.i.zw;
                ulsw("ၩံ့ဴဲၧၨုူိီဳါ\nၪကခဂငစဆဇညတထဒ\nၭဓနပဖဗဘမယရၡလ\nၬဝဟအဧှၠွျး\n \n၁၂၃၄၅၆၇၈၉၀\n \n\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm", "ၩံ့ဴဲၧၨုူိီဳါ\nၪကခဂငစဆဇညတထဒ\nၭဓနပဖဗဘမယရၡလ\nၬဝဟအဧှၠွျး\n \n၁၂၃၄၅၆၇၈၉၀\n \n\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm");
                this.sh = SHZW;
                return;
            case X.math /* 6845549 */:
                ulo("⨀⨁⨂⨃⨄⨅⨆⨇⨈⨉⨊⨋⨌⨍⨎⨏\n⨐⨑⨒⨓⨔⨕⨖⨗⨘⨙⨚⨛⨜⨝⨞⨟\n⨠⨡⨢⨣⨤⨥⨦⨧⨨⨩⨪⨫⨬⨭⨮⨯\n⨰⨱⨲⨳⨴⨵⨶⨷⨸⨹⨺⨻⨼⨽⨾⨿\n⩀⩁⩂⩃⩄⩅⩆⩇⩈⩉⩊⩋⩌⩍⩎⩏\n⩐⩑⩒⩓⩔⩕⩖⩗⩘⩙⩚⩛⩜⩝⩞⩟\n⩠⩡⩢⩣⩤⩥⩦⩧⩨⩩⩪⩫⩬⩭⩮⩯\n⩰⩱⩲⩳⩴⩵⩶⩷⩸⩹⩺⩻⩼⩽⩾⩿\n⪀⪁⪂⪃⪄⪅⪆⪇⪈⪉⪊⪋⪌⪍⪎⪏\n⪐⪑⪒⪓⪔⪕⪖⪗⪘⪙⪚⪛⪜⪝⪞⪟\n⪠⪡⪢⪣⪤⪥⪦⪧⪨⪩⪪⪫⪬⪭⪮⪯\n⪰⪱⪲⪳⪴⪵⪶⪷⪸⪹⪺⪻⪼⪽⪾⪿\n⫀⫁⫂⫃⫄⫅⫆⫇⫈⫉⫊⫋⫌⫍⫎⫏\n⫐⫑⫒⫓⫔⫕⫖⫗⫘⫙⫚⫛⫝̸⫝⫞⫟\n⫠⫡⫢⫣⫤⫥⫦⫧⫨⫩⫪⫫⫬⫭⫮⫯\n⫰⫱⫲⫳⫴⫵⫶⫷⫸⫹⫺⫻⫼⫽⫾⫿", "∀∁∂∃∄∅∆∇∈∉∊∋∌∍∎∏\n∐∑−∓∔∕∖∗∘∙√∛∜∝∞∟\n∠∡∢∣∤∥∦∧∨∩∪∫∬∭∮∯\n∰∱∲∳∴∵∶∷∸∹∺∻∼∽∾∿\n≀≁≂≃≄≅≆≇≈≉≊≋≌≍≎≏\n≐≑≒≓≔≕≖≗≘≙≚≛≜≝≞≟\n≠≡≢≣≤≥≦≧≨≩≪≫≬≭≮≯\n≰≱≲≳≴≵≶≷≸≹≺≻≼≽≾≿\n⊀⊁⊂⊃⊄⊅⊆⊇⊈⊉⊊⊋⊌⊍⊎⊏\n⊐⊑⊒⊓⊔⊕⊖⊗⊘⊙⊚⊛⊜⊝⊞⊟\n⊠⊡⊢⊣⊤⊥⊦⊧⊨⊩⊪⊫⊬⊭⊮⊯\n⊰⊱⊲⊳⊴⊵⊶⊷⊸⊹⊺⊻⊼⊽⊾⊿\n⪫⋁⋂⋃⋄⋅⋆⋇⋈⋉⋊⋋⋌⋍⋎⋏\n⋐⋑⋒⋓⋔⋕⋖⋗⋘⋙⋚⋛⋜⋝⋞⋟\n⋠⋡⋢⋣⋤⋥⋦⋧⋨⋩⋪⋫⋬⋭⋮⋯\n⋰⋱⋲⋳⋴⋵⋶⋷⋸⋹⋺⋻⋼⋽⋾⋿");
                return;
            case X.rej /* 6972786 */:
                ul1("{\n\"title\":\"Rejang\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ꤽꤴꤱꤿꥈꥋ[DEL]\",\n\"ꥁꤺꤼꤲꥉꥍ\",\n\"[SHIFT]ꤷꤵꤸꥀꥇ꥓\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"ꤾꤳꤰꤻꥌꥎꥐ\",\n\"ꥆꤹꥅꥃꥑꥒ\",\n\"[SHIFT]ꤶꥄꥂ꥟ꥊꥏ\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            case X.glk /* 7040103 */:
                ular("۱۲۳۴۵۶۷۸۹۰\nقوعرتیہئظپ\nاسدفگهجکل\nزخثءبنم\n٪ًٌٍَُِّْ؟\nٌْٰٓطةىيؤٱ\nآشذصغحژك…\nضأچإ”»«\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔", "۱۲۳۴۵۶۷۸۹۰\nضصئقفغعهخحجچ\nشسيبلاتنمکگ\nؤۊزرذدپوأ\n!@#~٪^،*)(\nكةثً °×÷][}{\n؟|ى  آی,\\:؛\nظطژٰ'ٔ\"><");
                return;
            case X.btk /* 7042146 */:
                ul1("{\n\"title\":\"batak\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ᯠᯋᯩᯒᯖᯛᯮᯪᯬᯇ\",\n\"ᯀᯘᯑᯝᯎᯂᯐᯤᯞᯡ\",\n\"[SHIFT]᯦᯼᯽ᯣᯅᯉᯔ᯲[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"ᯌᯍᯨᯓᯗᯜᯯᯫᯭᯈ\",\n\"ᯁᯚᯙᯰᯏᯄᯃᯥᯟᯱ\",\n\"[SHIFT]ᯢᯆᯊᯕ᯳ᯧ᯾᯿[DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            case X.otk /* 7042159 */:
                ul1("[MC:𐰀][MC:𐰁][MC:𐰂][MC:𐰃][MC:𐰄][MC:𐰅][MC:𐰆][MC:𐰇][MC:𐰈][MC:𐰉]\n[MC:𐰊][MC:𐰋][MC:𐰌][MC:𐰍][MC:𐰎][MC:𐰏][MC:𐰐][MC:𐰑][MC:𐰒][MC:𐰓]\n[MC:𐰔][MC:𐰕][MC:𐰖][MC:𐰗][MC:𐰘][MC:𐰙][MC:𐰚][MC:𐰛][MC:𐰜][MC:𐰝]\n[MC:𐰞][MC:𐰟][MC:𐰠][MC:𐰡][MC:𐰢][MC:𐰣][MC:𐰤][MC:𐰥]\n[MC:𐰦][MC:𐰧][MC:𐰨][MC:𐰩][MC:𐰪][MC:𐰫][MC:𐰬][MC:𐰭][MC:𐰮][MC:𐰯]\n[MC:𐰰][MC:𐰱][MC:𐰲][MC:𐰳][MC:𐰴][MC:𐰵][MC:𐰶][MC:𐰷][MC:𐰸][MC:𐰹]\n[MC:𐰺][MC:𐰻][MC:𐰼][MC:𐰽][MC:𐰾][MC:𐰿][MC:𐱀][MC:𐱁][MC:𐱂][MC:𐱃]\n[MC:𐱄][MC:𐱅][MC:𐱆][MC:𐱇][MC:𐱈][MC:\u10c49][MC:\u10c4a][MC:\u10c4b]\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            case X.kwk /* 7042923 */:
                AP.seq = false;
                ulabc();
                u1r("!ʷə豈ǧᶻλƛɫē");
                this.f9 = K1.KWKf9;
                return;
            case X.bal /* 7102818 */:
                ular("۱۲۳۴۵۶۷۸۹۰\nطصإرتےایوپ\nأسدفگهجکل\nزحچۏبنم\n!@#$٪ُ&*()\nظضېڑٹێآئۆِ\nَشڈّغءعقْ\nذخثؤژںـ\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                return;
            case X.syl /* 7108979 */:
                ulin("ꠀꠁꠂꠃꠄꠅ꠆ꠇꠈꠉꠊ\nꠋꠌꠍꠎꠏꠐꠑꠒꠓꠔꠕ\nꠖꠗꠘꠙꠚꠛꠜꠝꠞꠟꠠ\nꠡꠢꠣꠤꠥꠦꠧ\n১২৩৪৫\n৬৭৮৯০\n \n꠨꠩꠪꠫\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.som /* 7171955 */:
                ul1("[MC:𐒡][MC:𐒢][MC:𐒣][MC:𐒤][MC:𐒥][MC:𐒦][MC:𐒧][MC:𐒨][MC:𐒩][MC:𐒠]\n[MC:𐒎][MC:𐒓][MC:𐒗][MC:𐒇][MC:𐒂][MC:𐒕][MC:𐒚][MC:𐒘][MC:𐒙][MC:𐒀]\n[MC:𐒖][MC:𐒈][MC:𐒆][MC:𐒍][MC:𐒌][MC:𐒔][MC:𐒃][MC:𐒏][MC:𐒐]\n[MC:𐒄][MC:𐒋][MC:𐒁][MC:𐒒][MC:𐒑]\n!@#$%^&*()´\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            case X.ban /* 7233890 */:
                ul1("{\n\"title\":\"Balinese\",\n\"onScreen\":{\n\"main\":[\n\"᭚ᬋᬍ᭑᭒᭓᭔᭕᭖᭗᭘᭙᭜\",\n\"ᭂᬺᬂᬃᬗᬩᬳᬕᬤᬚᬟᬜ\",\n\"ᬵᬶᬸᬾᭀᬹᬧᬭᬓᬢᬘᬝ\",\n\"[SHIFT]ᬷᬄᬦᬫᬯᬮᬲᬬ᭄[DEL]\",\n\"[TOOL][ALTGR:᭞][SPACE][][][SYM:᭟][ENTER]\"\n],\n\"shifted\":[\n\"᭛ᬌᬎ᭠ᭅᭆᭇᭈᭉᭊᭋ᭜ᬀ\",\n\"ᭃᬻᬁ᭝ᬿᬪᭁᬖᬥᬛᬠᬒ\",\n\"ᬅᬇᬉᬏᬑᬈᬨᬭᬔᬣᬙᬞ\",\n\"[SHIFT]ᬐᬆᬡ᬴᭞᭟ᬰᬱᬼ[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            case X.man /* 7233901 */:
                s = sCy;
                ulo("{\n\"title\":\"N’ko\",\n\"onScreen\":{\n\"main\":[\n\"[U+07C1][U+07C2][U+07C3][U+07C4][U+07C5][U+07C6][U+07C7][U+07C8][U+07C9][U+07C0]\",\n\"[U+07D4][U+07E7][U+07E0][U+07E2][U+07E5][U+07E6][U+07D9][U+07D7][U+07DC][U+07E1][U+07E4][U+07D2]\",\n\"[U+07CF][U+07CE][U+07CD][U+07CC][U+07CB][U+07CA][U+07D6][U+07DD][U+07E3][U+07D5][U+07D3]\",\n\"[SHIFT][U+07D0][U+07F5][U+07F4][U+07EC][U+07EB][U+07DF][U+07DB][U+07D8][U+07DE][DEL]\",\n\"[TOOL][ALTGR:[U+07F2]][SPACE][][][SYM:[U+07F8]][ENTER]\"\n],\n\n\"shifted\":[\n\"[U+07C1][U+07C2][U+07C3][U+07C4][U+07C5][U+07C6][U+07C7][U+07C8][U+07C9][U+07C0]\",\n\"[U+07E8][U+07E9][U+07EA][U+20AC]\",\n\"[U+07F6]#&*-+=()[U+FD3E][U+FD3F]\",\n\"[SHIFT][U+07D1][U+07F1]/[U+07EF][U+07F0][U+07ED][U+07EE][U+07F3]_[DEL]\",\n\"[LOCK][ALTGR:[U+061F]][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n\n", "{\n\"title\":\"N’ko\",\n\"onScreen\":{\n\"main\":[\n\"[U+07D1][U+07EC][U+07F9][U+07F0][U+07F3][U+07EE][U+07ED][U+07F1][U+07EF][U+07EB]\",\n\"[U+07E5][U+07CD][U+07D9][U+07D5][U+07E6][U+07CE][U+07CC][U+07D0][U+07D4][U+07F5]\",\n\"[U+07CA][U+07DB][U+07D8][U+07DD][U+07DC][U+07E4][U+07D6][U+07DE][U+07DF][U+07F4]\",\n\"[SHIFT][U+07D7][U+07D3][U+07E3][U+07E1][U+07D2][U+07E2][U+07F6][DEL]\",\n\"[TOOL][ALTGR:[U+07F2]][SPACE][][][SYM:[U+07F8]][ENTER]\"\n],\n\n\"shifted\":[\n\"\",\n\"[U+07C1][U+07C2][U+07C3][U+07C4][U+07C5][U+07C6][U+07C7][U+07C8][U+07C9][U+07C0]\",\n\"[U+07FD][U+07CB][U+07FF][U+07DA][U+07E0][U+07E7] [U+07CF]\",\n\"[SHIFT][U+07FE][U+FD3E][U+FD3F][U+07FA][U+07F7][U+060C] [DEL]\",\n\"[LOCK][ALTGR:[U+061F]][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n\n");
                return;
            case X.shn /* 7235699 */:
                ulsw("႑႒႓႔႕႖႗႘႙႐\nၸတၼမဢပၵငဝႁ\nေႄိ်ွႉႇုူႈ\nၽထၶလယၺၢ\nꧡꧢꧤၹႀꩦꩧꩨꩩံ\nꩡၻꧣ႞ြၿၷရသ႟\nဵႅီႂႂ့်ႆုူး\nၾꩪꧠꩮျႊႃ\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm", "႑႒႓႔႕႖႗႘႙႐\nဵဝေ်ထယုိႆၽ\nဢသတႂၵႁၸၶလႈ\nွႉငၢပၼမႇ\n1234567890\nႅျႄရ豈ၺူီႊ更車\nံႀၻၾၵ賈滑串ျး\n႞့ြႃၿ႟၊။\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\nႋႌႍႎႏႚႛႜႝ\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷");
                s = sShn;
                this.f9 = K1.SHNf9;
                return;
            case X.hnn /* 7237224 */:
                ul1("{\n\"title\":\"Hanunó'o\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ᜠᜡᜢᜣᜤᜥᜦᜧ\",\n\"ᜨᜩᜪᜫᜬᜭᜮᜯ\",\n\"[SHIFT]ᜰᜱᜲᜳ᜴[DEL]\",\n\"[TOOL][ALTGR:᜵][SPACE][][][SYM:᜶][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"\",\n\"\",\n\"[SHIFT]     [DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            case X.ggo /* 7300967 */:
                this.f9 = K1.GGOf9;
                ulin("1234567890\u200c\nకగచజటడంాీూేో\nతదనపబమ్ిుెొ\nయరలవసహఅఆఇఉ\n౧౨౩౪౫౬౭౮౯౦\u200d\nఖఘఛఝఠఢఁఃైౌృౄ\nథధణఫభఞఈఊఎఏఐ\nఙశష豈ఱఒఓఔఋౠ\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.aho /* 7301217 */:
                ul1("[MC:𑜀][MC:𑜁][MC:𑜂][MC:𑜃][MC:𑜄][MC:𑜅][MC:𑜆][MC:𑜇][MC:𑜈][MC:𑜉]\n[MC:𑜊][MC:𑜋][MC:𑜌][MC:𑜍][MC:𑜎][MC:𑜏][MC:𑜐][MC:𑜑][MC:𑜒][MC:𑜓]\n[MC:𑜔][MC:𑜕][MC:𑜖][MC:𑜗][MC:𑜘][MC:𑜙][MC:𑜚][MC:\u1171b][MC:\u1171c][MC:𑜝]\n[MC:𑜞][MC:𑜟][MC:𑜠][MC:𑜡][MC:𑜢][MC:𑜣][MC:𑜤][MC:𑜥][MC:𑜦][MC:𑜧]\n[MC:𑜨][MC:𑜩][MC:𑜪][MC:𑜫][MC:\u1172c][MC:\u1172d][MC:\u1172e][MC:\u1172f][MC:𑜰][MC:𑜱]\n!@#$%^&*()´\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            case X.sjo /* 7301747 */:
                ul1("᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐᠊\nᡮᠸᡝᠷᡨᠶᡠᡞᠣᡦ\nᠠᠰᡩᡫᡤᡥᡪᡣᠯᡢ\nᡯᡧᠴᡡᠪᠨᠮᡞ\n~!@#¥%…\u200c\n[U+180B][U+180C][U+180D]ᡰTYᡡᡟ\nAᡧDFᡬᡭᡲᠺ\nᡰXᡱVBᠨ。.,\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                ubr((char) 6152, (char) 6153);
                this.sh = SHZW;
                return;
            case X.oto /* 7304303 */:
                s = s1;
                ulo("1234567890\nẹwertyuiop\nasdfghjklọ'\nzxạụbnm\n!@#$%^&*()\nẸWERTYUIOP\nASDFGHJKLỌ'\nZXẠỤBNM\n£¥€$%^&*()№\nq\\ë{}ýüïö-\nä[]@#/+'\"ñ=\nž!cv;:?\n[U+0300][U+0301][U+0302][U+030C]¨-≠=+÷\n―∑ə®†Ωœøπ\næß∂ðƒ©ªº∆\nʒΩ≈ç√<>•·", "1234567890\nẹwertyuiop\nasdfghjklọ'\nzxạụbnm\n!@#$%^&*()\nẸWERTYUIOP\nASDFGHJKLỌ'\nZXẠỤBNM\n£¥€$%^&*()№\nq\\ë{}ýüïö-\nä[]@#/+'\"ñ=\nž!cv;:?\n[U+0300][U+0301][U+0302][U+030C]¨-≠=+÷\n―∑ə®†Ωœøπ\næß∂ðƒ©ªº∆\nʒΩ≈ç√<>•·");
                return;
            case X.pwo /* 7305072 */:
                this.f9 = K1.PWOf9;
                ulsw("၁၂၃၄၅၆၇၈၉၀\nဆတနမအပကငၥစဧ\nၧျိၭါ့ြုူးဒ\nဖထခလဘၪၩယၫ\"\nည@\\/ရၠ့ဂ()-+\n=ၠနၪ့ၩ့ၦွ့.လဝဟ\nၡအီၬွံဲုူၨ\nဇှဎျ့လညန,ၫ့\"\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷", "ကခဂဎင ါံ့ဲုူိီ\nစဇဆၡည ၪ့ၫ့ၩ့ၠြျွဧၦှ\nတထဒနပ ၧၪၫၩၬၭၨး\nဖဘမယရ လဝၥဟအ \n၁၂၃၄၅ !@#$%\n၆၇၈၉၀ ^&*_=\n(){}\\ -+|?\n[]<>/ ~£©»\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷");
                return;
            case X.xwo /* 7305080 */:
                ul1("{\n\"title\":\"Oirat\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[U+1852][U+1848][U+1844][U+1850][U+1837][U+1855][U+1847][U+1845][U+1846][U+184C]\",\n\"[U+1820][U+1830][U+1851][U+186B][U+184E][U+184D][U+1853][U+1843][U+182F][U+1804]\",\n\"[SHIFT][U+1834][U+1831][U+1854][U+1849][U+184B][U+1828][U+184F][U+FE12][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"shifted\":[\n\"  [U+FE15] [U+2014] [U+202F][U+202F][U+1801] \",\n\" [U+FE16] [U+FE11] [U+FE43][U+FE44][U+184A]  \",\n\" [U+3001] [U+1856][U+1858][U+1859] [U+1857][U+1840][U+FE14]\",\n\"[SHIFT][U+185C] [U+FE10]   [U+184A][U+3002][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]\n}\n}\n");
                this.sh = SHZW;
                return;
            case X.ccp /* 7365475 */:
                ul1("[MC:𑄀][MC:𑄁][MC:𑄂][MC:𑄃][MC:𑄄][MC:𑄅][MC:𑄆][MC:𑄇][MC:𑄈]\n[MC:𑄉][MC:𑄊][MC:𑄋][MC:𑄌][MC:𑄍][MC:𑄎][MC:𑄏][MC:𑄐][MC:𑄑]\n[MC:𑄒][MC:𑄓][MC:𑄔][MC:𑄕][MC:𑄖][MC:𑄗][MC:𑄘][MC:𑄙][MC:𑄚]\n[MC:𑄛][MC:𑄜][MC:𑄝][MC:𑄞][MC:𑄟][MC:𑄠][MC:𑄡]\n[MC:𑄢][MC:𑄣][MC:𑄤][MC:𑄥][MC:𑄦][MC:𑄧][MC:𑄨][MC:𑄩][MC:𑄪]\n[MC:𑄫][MC:𑄬][MC:𑄭][MC:𑄮][MC:𑄯][MC:𑄰][MC:𑄱][MC:𑄲][MC:𑄳][U+11146]\n[MC:𑄴][MC:𑄶][MC:𑄷][MC:𑄸][MC:𑄹][MC:𑄺][MC:𑄻][MC:𑄼][MC:𑄽][U+11145]\n[MC:𑄾][MC:𑄿][MC:𑅀][MC:𑅁][MC:𑅂][MC:𑅃][U+11144]\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            case X.lep /* 7365996 */:
                ul1("{\n\"title\":\"Limbu\",\n\"onScreen\":{\n\"main\":[\n\"᱀᱁᱂᱃᱄᱅᱆᱇᱈᱉\",\n\"ᰀᰁᰂᰃᰄᰅᰆᰇᰈᰉ\",\n\"ᰊᰋᰌᰍᰎᰏᰐᰑᰒᰓ\",\n\"[SHIFT]ᰔᰕᰖᰗᰘᰙᰚᰛ[DEL]\",\n\"[TOOL][ALTGR:᰻][SPACE][][][SYM:᰼][ENTER]\"\n],\n\"shifted\":[\n\"?!᰽᰾᰿ᱍᱎᱏ,.\",\n\"ᰜᰝᰞᰟᰠᰡᰢᰣᰤᰥ\",\n\"ᰦᰧᰨᰩᰪᰫᰬᰭᰮᰯ\",\n\"[SHIFT]ᰰᰱᰲᰳᰴᰵᰶ᰷[DEL]\",\n\"[TOOL][ALTGR:᰻][SPACE][][][SYM:᰼][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            case X.cop /* 7368547 */:
                ulo("̈1234567890·⸗\nⲑⲱⲉⲣⲧⲯⲩⲓⲟⲡ\nⲁⲥⲇⲫⲅⲏϫⲕⲗʼ\nⲍⲝⲭϣⲃⲛⲙ́\n̑̄̆ʹ͵̣̇ⳤ̅\nⲐⲰⲈⲢⲦⲮⲨⲒⲞⲠ\nⲀⲤⲆⲪⲄⲎϪⲔⲖ⳿\nⲌⲜⲬϢⲂⲚⲘ⳾\n̈͡ ⳽⁖⁘⁙ⲋ …“”–̿\n‘ ’ \\ ϯ ϭ \n⁓\" ϥ ϩ ϧ \n « » /  \nˉ`ˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠ĸ∞¿\nʒΩ≈ç√þ∫ŋµ≤≥÷", "̈1234567890·⸗\nⲑⲱⲉⲣⲧⲯⲩⲓⲟⲡ\nⲁⲥⲇⲫⲅⲏϫⲕⲗʼ\nⲍⲝⲭϣⲃⲛⲙ́\n̑̄̆ʹ͵̣̇ⳤ̅\nⲐⲰⲈⲢⲦⲮⲨⲒⲞⲠ\nⲀⲤⲆⲪⲄⲎϪⲔⲖ⳿\nⲌⲜⲬϢⲂⲚⲘ⳾\n̈͡ ⳽⁖⁘⁙ⲋ …“”–̿\n‘ ’ \\ ϯ ϭ \n⁓\" ϥ ϩ ϧ \n « » /  \nˉ`ˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠ĸ∞¿\nʒΩ≈ç√þ∫ŋµ≤≥÷");
                return;
            case X.lis /* 7563628 */:
                ul1("1234567890\nꓼꓪꓰꓣꓔꓬꓴꓲꓳꓑ\nꓮꓢꓓꓝꓖꓧꓙꓗꓡ\nꓜꓫꓚꓦꓐꓠꓟ\n!@#$%^&*()\nꓼꓽꓱꓤꓕYꓵꓺꓻꓒ\nꓯꓸꓷꓞꓨHꓩꓘꓶ\nꓹꓸꓛꓥꓭ꓾꓿\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷");
                return;
            case X.sat /* 7627123 */:
                ul1("᱐᱑᱒᱓᱔᱕᱖᱗᱘᱙\nᱚᱛᱜᱝᱞᱟᱠᱡᱢᱣ\nᱤᱥᱦᱧᱨᱩᱪᱫᱬᱭ\nᱮᱯᱰᱱᱲᱳᱴᱵᱶᱷ\nᱸᱹᱺᱻᱼᱽ᱾᱿₹\nqwertyuiop\nasdfghjkl\nzxcvbnm\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            case X.blt /* 7629922 */:
                ul1("ꪀꪁꪂꪃꪄꪅꪆꪇꪈꪉ\nꪊꪋꪌꪍꪎꪏꪐꪑꪒꪓ\nꪔꪕꪖꪗꪘꪙꪚꪛꪜꪝ\nꪞꪟꪠꪡꪢꪣꪤꪥ\nꪦꪧꪨꪩꪪꪫꪬꪭꪮꪰ\nꪱꪴꪲꪳꪵꪶꪷꪸꪹꪺ\nꪻꪼꪽꪾ꪿ꫀ꫁ꫂ\nꫛꫜꫝ꫞\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            case X.bku /* 7695202 */:
                ul1("{\n\"title\":\"Buhid\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[U+1752]ᝀᝁᝂᝃᝄᝅ[U+1753]\",\n\"ᝆᝇᝈᝉᝊᝋᝌᝍ\",\n\"[SHIFT]ᝎᝏᝐᝑ[DEL]\",\n\"[TOOL][ALTGR:᜵][SPACE][][][SYM:᜶][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"\",\n\"\",\n\"[SHIFT]     [DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            case X.anu /* 7695969 */:
                ulabc();
                mp(new String[]{"qsfxvz", "äøïëöŋ"});
                return;
            case X.kyu /* 7698795 */:
                ul1("꤀꤁꤂꤃꤄꤅꤆꤇꤈꤉\nꤠꤎꤙꤚꤣꤤꤥꤞꤓꤑꤘ\nꤊꤔꤛꤢ꤬꤭ꤒꤟꤕꤜꤍ\nꤡꤌꤏꤋꤗꤖꤝꤐ꤯\n1234567890\n \n ꤦꤧꤨꤩꤪ꤮ \n     \n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                return;
            case X.orv /* 7762543 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                un("ѕїіꙋѡѿѣꙗѧѩѯѱѳћ");
                xk(0, 1, XK.orv);
                return;
            case X.sga /* 7828331 */:
                this.f9 = K1.PWOf9;
                ulsw("၁၂၃၄၅၆၇၈၉၀\nဆတနမအပကငသစဟ\nတျိ်ါ့ြုူးဒ\nဖထခလဘညာ်ယၣ်\"\nည@\\/ရၠ့ဂ()-+\n=ှုၤနပှွ့.ှ့ဝဧ\nၡှီၠွံဲုူ*\nဇၢဃျ့{}#,ၢ်\"\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷", "ကခဂဃင ါံ့ဲုူိီ\nစဆၡည ၢ်ၣ်ာ်ၠြျွဧပှ\nတထဒနပ ှၢၤ်ာှုၣး\nဖဘမယရ လဝသဟအ \n၁၂၃၄၅ !@#$%\n၆၇၈၉၀ ^&*_=\n(){}\\ -+|?\n[]<>/ ~£©»\n!@#$%^&*(),\n~`{}\\_-=|+§\n[]£¥€;:'\".\n…<>/±÷?,‹›\n1234567890\nqwertyuiop\nasdfghjkl'\n±zxcvbnm÷");
                return;
            case X.lb1 /* 7957863 */:
                ul1("[MC:𐀀][MC:𐀁][MC:𐀂][MC:𐀃][MC:𐀄][MC:𐀅][MC:𐀆][MC:𐀇][MC:𐀈][MC:𐀉][MC:𐀊]\n[MC:𐀋][MC:𐀍][MC:𐀎][MC:𐀏][MC:𐀐][MC:𐀑][MC:𐀒][MC:𐀓][MC:𐀔][MC:𐀕][MC:𐀖]\n[MC:𐀗][MC:𐀘][MC:𐀙][MC:𐀚][MC:𐀛][MC:𐀜][MC:𐀝][MC:𐀞][MC:𐀟][MC:𐀠][MC:𐀡]\n[MC:𐀢][MC:𐀣][MC:𐀤][MC:𐀥][MC:𐀦][MC:𐀨][MC:𐀩][MC:𐀪][MC:𐀫][MC:𐀬][MC:𐀭]\n[MC:𐀮][MC:𐀯][MC:𐀰][MC:𐀱][MC:𐀲][MC:𐀳][MC:𐀴][MC:𐀵][MC:𐀶][MC:𐀷][MC:𐀸]\n[MC:𐀹][MC:𐀺][MC:𐀼][MC:𐀽][MC:𐀿][MC:𐁀][MC:𐁁][MC:𐁂][MC:𐁃][MC:𐁄][MC:𐁅]\n[MC:𐁆][MC:𐁇][MC:𐁈][MC:𐁉][MC:𐁊][MC:𐁋][MC:𐁌][MC:𐁍][MC:𐁐][MC:𐁑][MC:𐁒]\n[MC:𐁓][MC:𐁔][MC:𐁕][MC:𐁖][MC:𐁗][MC:𐁘][MC:𐁙][MC:𐁚][MC:𐁛][MC:𐁜][MC:𐁝]\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            case X.sty /* 7959667 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                un("№үҡәңғ₽ё");
                return;
            case X.zh_T2 /* 844392570 */:
            case X.zh_C3 /* 860055674 */:
            case X.zh_W8 /* 945252474 */:
            case X.zh_JB /* 1112172666 */:
            case X.zh_WB /* 1113024634 */:
            case X.zh_YG /* 1197041786 */:
            case X.zh_CJ /* 1245931642 */:
            case X.zh_YP /* 1348036730 */:
            case X.zh_CS /* 1396926586 */:
            case X.zh_PY /* 1498441850 */:
            case X.zh_YY /* 1499031674 */:
            case X.zh_py /* 2037409914 */:
                break;
            case X.zh_BH /* 1212311674 */:
                this.zt = M.lc.zt1();
                s = sZh;
                this.rk = false;
                if (this.ul[0] < 3) {
                    p("{x\"title\":\"2ABC(4Direction)\",\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:一1][4D:丨2][4D:ノ3][4D:? [COPY] [PASTE]]\",\n\"[4D:+][4D:ヽ4][4D:乙5][4D:6    ][4D:!]\",\n\"[SHIFT][4D:7    ][4D:8[LEFT][UP][RIGHT][DOWN]][4D:9    ][DEL]\",\n\"[TOOL][ALTGR:，][SPACE][][SYM:。][ENTER]\"],\"shifted\":[\"[4D:0 [CUT] [ALL]][4D:一1][4D:丨2][4D:ノ3][4D:? [COPY] [PASTE]]\",\n\"[4D:+][4D:ヽ4][4D:乙5][4D:6    ][4D:!]\",\n\"[SHIFT][4D:7    ][4D:8[LEFT][UP][RIGHT][DOWN]][4D:9    ][DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}");
                    return;
                } else {
                    ulzh();
                    return;
                }
            case X.zh_ZH /* 1213884538 */:
                this.rk = false;
                this.zt = M.lc.zt1();
                s = sZh;
                if (this.ul[0] < 3) {
                    p(gt9());
                    return;
                } else {
                    ulzh();
                    return;
                }
            case X.zh_ZM /* 1297770618 */:
            case X.zh_ZY /* 1499097210 */:
            case X.zh_zy /* 2038065274 */:
                M.i.fc();
                break;
            case X.kk_CN /* 1313041259 */:
                ular("1234567890\nچۋءرتيۇىوپ\nاسدفگحجكل\nزشعۋبنم\n٪ًٌٍَُِّْ؟\n-+ە{}*ۈـۆ'\n@ش][❊ھچق\nژحض:؛ڭ\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐", "1234567890\nچۋءرتيۇڭوپ\nھسداەىقكل\nزشعۆبنم\n«»٬ـ؟؛❊°٫٪\n!@#$%^&*()\n<>―فگحج/\n؟؛ـ:ء-'\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐");
                return;
            case X.mn_CN /* 1313042029 */:
                ulsw("{\"title\":\"TODO\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ᠣᠸᠡᠷᠲᠶᠦᠢᠥᠫ[]\",\n\"ᠠᠰᠳᠹᠭᠬᠵᠺᠯ︔᠋᠁\",\n\"[SHIFT]ᠽᠱᠴᠤᠪᠨᠮ᠂᠃·[DEL]\",\n\"[TOOL][ALTGR:᠊][SPACE][][][SYM:᠃][ENTER]\"\n],\n\n\"sym\":[\n\"№+-*÷=()/\\\\\",\n\"±_[]«»<>$₮\",\n\"@#'\\\";…~:!?\",\n\"[LOCK][ALTGR:⁈][SPACE][][][SYM:᠂][ENTER]\"\n],\n\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl\",\n\"zxcvbnm'\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\n\"shifted\":[\n\"᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐\",\n\"ᡂᠸᠧᠿᠲᠶᠦᠢᠥᠫ〈〉\",\n\"ᠠᠰᠳᠹᠭᠾᠵᠻᡀ᠄᠌︱\",\n\"[SHIFT]ᡁᠱᠼᠤᠪᠩᠮ《》︖[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n]\n}\n}\n", "{\"title\":\"ᠠᠨᠠᠨᠳᠠ\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"ᠸᠡᠷᠲᠶᠥᠢᠣ\",\n\"ᠠᠰᠳᠭᠬᠵᠯᠩ\",\n\"[SHIFT]ᠱᠴᠪᠨᠮ[DEL]\",\n\"[TOOL][ALTGR:᠊][SPACE][][][SYM:᠃][ENTER]\"\n],\n\n\"sym\":[\n\"№+-*÷=()/\\\\\",\n\"±_[]«»<>$₮\",\n\"@#'\\\";…~:!?\",\n\"[LOCK][ALTGR:⁈][SPACE][][][SYM:᠂][ENTER]\"\n],\n\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl\",\n\"zxcvbnm'\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n],\n\n\"shifted\":[\n\"᠑᠒᠓᠔᠕᠖᠗᠘᠙᠐\",\n\"ᠹᠧ ₮\u180eᠦ:ᠤ\",\n\"᠋᠌᠍ᠻᠾᠽ()\",\n\"[SHIFT]᠁ᠼᠫ!?[DEL]\",\n\"[LOCK][ALTGR:\u200d][SPACE][][][SYM:\u200c][ENTER]\"\n]\n}\n}\n");
                this.sh = SHZW;
                return;
            case X.ky_CN /* 1313044843 */:
                ular("1234567890\nچۋءرتيۇىوپ\nاسدفگحجكل\nزشعۋبنم\n٪ًٌٍَُِّْ؟\n-+ە{}*ۈـۆ'\n@ش][❊ھچق\nژحض:؛ڭ\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐", "1234567890\nچۋءرتيۇڭوپ\nھسداەىقكل\nزشعۆبنم\n«»٬ـ؟؛❊°٫٪\n!@#$%^&*()\n<>―فگحج/\n؟؛ـ:ء-'\n!@#$۞٪&*()\n[]{}\\_-=|+\n~؎﷼£¥€:؛'\"\nﷲ…؏؞«»/ـ.؟\n?;…«»/ـ.؟\n١٢٣٤٥٦٧٨٩٠\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b\n°•ى_−ٱ،﴾﴿;\"\n <>ٖٕ…,'?‐");
                mp(new String[]{"ھۆ", "ۅۉ"});
                return;
            case X.uz_AR /* 1381137013 */:
                ular("۱۲۳۴۵۶۷۸۹۰\nقوعرتیہئظپ\nاسدفگهجکل\nزخثءبنم\n٪ًٌٍَُِّْ؟\nٌْٰٓطةىيؤٱ\nآشذصغحژك…\nضأچإ”»«\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔", "۱۲۳۴۵۶۷۸۹۰[U+200C]\nضصثقفغعهخحجچ\nشسیبلاتنمکگ\nظطزرذدپو\n!٬٫﷼٪×ـ*)(÷٭\nًٌٍَُِّْ][}{\nؤئيإأآة»«:؛\nكٓژٰٔء><؟\n!@#$۞٪&*)(\u06dd\n][}{\\/_-=|+۩\n~؎﷼£¥€:؛'\"٭\nﷲ…؏؞»«ـ.؟\n1234567890><\n\u200e\u200f\u202d\u202e\u202c\u202a\u202b \n°•ىـ−ٱۤ،﴾﴿;\nٰٖٕؐ,'?‐۔");
                mp(new String[]{"ئٓ", "ېۉ"});
                return;
            case X.uz_RU /* 1431468661 */:
                ulcy("[U+0301]1234567890ё\nйцукенгшщзхъ\nфывапролджэ\nячсмитьбю\n!\"№%:,.;()Ё\nЙЦУКЕНГШЩЗХЪ\nФЫВАПРОЛДЖЭ\nЯЧСМИТЬБЮ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                mp(new String[]{"щы", "ўқ"});
                xk(0, 1, XK.uz);
                return;
            case X.tagb /* 1734828404 */:
                ul1("{\n\"title\":\"Tagbanwa\",\n\"onScreen\":{\n\"main\":[\n\"1234567890\",\n\"[U+1772]ᝠᝡᝢᝣ[U+1773]\",\n\"ᝤᝥᝦᝧᝨᝩᝪ\",\n\"[SHIFT]ᝫᝬᝮᝯᝰ[DEL]\",\n\"[TOOL][ALTGR:᜵][SPACE][][][SYM:᜶][ENTER]\"\n],\n\"shifted\":[\n\":;!&#()/'\\\"\",\n\"\",\n\"\",\n\"[SHIFT]     [DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n],\n\"altGr\":[\n\"1234567890\",\n\"qwertyuiop\",\n\"asdfghjkl'\",\n\"[SHIFT]zxcvbnm[DEL]\",\n\"[LOCK][ALTGR:,][SPACE][][][SYM:.][ENTER]\"\n]}}");
                return;
            default:
                s = sAbc;
                ulabc();
                return;
        }
        s = sZh;
        this.zt = M.lc.zt1();
        K k = M.k;
        boolean z = k.sh;
        int i = this.zt;
        k.sh = (i == 67 || i == 87) | z;
        ulzh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String mg(String str) {
        return str.replace("\"123\"", "\"num\"").replace("[LEFTBRACKET]", "[LB]").replace("[RIGHTBRACKET]", "[RB]").replace("[LeftBracket]", "[LB]").replace("[RightBracket]", "[RB]").replace("[|←Del]", "[WDEL]").replace("[Del→]", "[FDEL]").replace("[|←DEL]", "[WDEL]").replace("[DEL→]", "[FDEL]");
    }

    private void mp(String[] strArr) {
        mp(strArr, this.r);
    }

    private void mp(String[] strArr, char[][][] cArr) {
        int i = this.ul[0];
        if (i == 0 || i == DIY123) {
            return;
        }
        for (int i2 = 0; i2 < cArr.length; i2++) {
            for (int i3 = 0; i3 < cArr[i2].length; i3++) {
                int i4 = 0;
                while (true) {
                    char[] cArr2 = cArr[i2][i3];
                    if (i4 < cArr2.length) {
                        char c = cArr2[i4];
                        int iIndexOf = strArr[0].indexOf(c);
                        if (iIndexOf != -1) {
                            cArr[i2][i3][i4] = strArr[1].charAt(iIndexOf);
                        } else {
                            int iIndexOf2 = strArr[0].indexOf(Character.toLowerCase(c));
                            if (iIndexOf2 != -1) {
                                cArr[i2][i3][i4] = Character.toUpperCase(strArr[1].charAt(iIndexOf2));
                            }
                        }
                        i4++;
                    }
                }
            }
        }
    }

    private void num() {
        this.rk = false;
        p(gt9());
    }

    private String rpc(String str, String[] strArr, int i, String str2, String str3) {
        String strReplace = str.replace(str2, str3);
        if (strArr != null) {
            while (i < strArr.length) {
                strArr[i] = strArr[i].replace(str2, str3);
                i++;
            }
        }
        return strReplace;
    }

    private static String rpcR(String str) {
        return str.replace("][][][][][][][][][]", "]\u0001\u0002\u0003\u0004\u0005\u0006\u0007\b\t").replace("][][][][][][][][]", "]\u0001\u0002\u0003\u0004\u0005\u0006\u0007\b").replace("][][][][][][][]", "]\u0001\u0002\u0003\u0004\u0005\u0006\u0007").replace("][][][][][][]", "]\u0001\u0002\u0003\u0004\u0005\u0006").replace("][][][][][]", "]\u0001\u0002\u0003\u0004\u0005").replace("][][][][]", "]\u0001\u0002\u0003\u0004").replace("][][][]", "]\u0001\u0002\u0003").replace("][][]", "]\u0001\u0002").replace("][]", "]\u0001");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String rpcf9(String str) {
        if (this.f9 != null) {
            int i = 0;
            while (true) {
                String[] strArr = this.f9;
                if (i >= strArr.length) {
                    break;
                }
                str = str.replace(strArr[i], Character.toString((char) (63744 + i)));
                i++;
            }
        }
        return str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String rs1(String str, char c, String str2, ArrayList<char[]> arrayList, String[] strArr, int i) {
        char size = (char) (c + arrayList.size());
        int length = str2.length();
        while (true) {
            String str3 = str;
            int iIndexOf = str3.indexOf(str2);
            if (iIndexOf == -1) {
                return str3;
            }
            int iIndexOf2 = str3.indexOf("]", iIndexOf);
            int i2 = iIndexOf2 + 1;
            String strSubstring = str3.substring(iIndexOf, i2);
            int i3 = (i2 - iIndexOf) - length;
            int i4 = i3 - 1;
            if (i4 == 0) {
                str = rpc(str3, strArr, i, strSubstring, " ");
            } else if (i4 == 1 && (size >> '\b') == 244) {
                str = rpc(str3, strArr, i, strSubstring, strSubstring.substring(length, iIndexOf2 - iIndexOf));
            } else {
                int i5 = size >> '\b';
                int iMax = Math.max(i3, (i5 == 229 || i5 == 230) ? 3 : 0);
                char[] cArr = new char[iMax];
                cArr[0] = (char) i5;
                int i6 = 1;
                while (i6 < iMax) {
                    char cCharAt = i6 < ((iIndexOf2 - iIndexOf) - length) + 1 ? strSubstring.charAt((length + i6) - 1) : ' ';
                    cArr[i6] = cCharAt;
                    switch (cCharAt) {
                        case 63547:
                            cArr[i6] = '[';
                            break;
                        case 63548:
                            cArr[i6] = ']';
                            break;
                        case 63577:
                            cArr[i6] = ':';
                            break;
                    }
                    i6++;
                }
                arrayList.add(cArr);
                str = rpc(str3, strArr, i, strSubstring, Character.toString(size));
                size = (char) (size + 1);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String rsk(String str, char c, String str2, ArrayList<String> arrayList, String[] strArr, int i) {
        char size = (char) (c + arrayList.size());
        int length = str2.length();
        while (true) {
            String str3 = str;
            int iIndexOf = str3.indexOf(str2);
            if (iIndexOf == -1) {
                return str3;
            }
            int iIndexOf2 = str3.indexOf("]", iIndexOf);
            int i2 = iIndexOf2 + 1;
            String strSubstring = str3.substring(iIndexOf, i2);
            if (((i2 - iIndexOf) - length) - 1 != 0) {
                String strReplace = strSubstring.substring(length, iIndexOf2 - iIndexOf).replace(LB, '[').replace(RB, ']');
                if (arrayList == this.almc) {
                    int iLastIndexOf = strReplace.lastIndexOf(58);
                    strReplace = strReplace.replace(COL, ':');
                    if (iLastIndexOf != -1) {
                        String strSubstring2 = strReplace.substring(iLastIndexOf + 1);
                        strReplace = strReplace.substring(0, iLastIndexOf);
                        ArrayList<String> arrayList2 = this.almc2;
                        if (strSubstring2.length() <= 0) {
                            strSubstring2 = strReplace;
                        }
                        arrayList2.add(strSubstring2);
                    } else {
                        this.almc2.add(strReplace);
                    }
                } else if (arrayList == this.alsc) {
                    if (Character.isUpperCase(strReplace.charAt(0))) {
                        strReplace = strReplace.toLowerCase();
                    }
                    int iLastIndexOf2 = strReplace.lastIndexOf(47);
                    if (iLastIndexOf2 != -1) {
                        this.alsc2.add(strReplace.substring(iLastIndexOf2 + 1));
                        strReplace = strReplace.substring(0, iLastIndexOf2);
                    } else {
                        this.alsc2.add(strReplace);
                    }
                }
                arrayList.add(strReplace);
                str = rpc(str3, strArr, i, strSubstring, Character.toString(size));
                size = (char) (size + 1);
            } else {
                str = rpc(str3, strArr, i, strSubstring, " ");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String runi(String str) {
        int i;
        int iIndexOf;
        String string;
        int i2 = 0;
        int i3 = 0;
        while (i2 < DIY_) {
            try {
                int iIndexOf2 = str.indexOf("[U+", i3);
                if (iIndexOf2 == -1 || (iIndexOf = str.indexOf("]", (i = iIndexOf2 + 1))) == -1) {
                    break;
                }
                String strSubstring = str.substring(iIndexOf2, iIndexOf + 1);
                try {
                    int i4 = Integer.parseInt(str.substring(iIndexOf2 + 3, iIndexOf), 16);
                    if (i4 > 65535) {
                        string = "[MC:" + new String(Character.toChars(i4)) + "]";
                    } else {
                        string = Character.toString((char) i4);
                    }
                    str = str.replace(strSubstring, string);
                } catch (Throwable unused) {
                }
                i2++;
                i3 = i;
            } catch (Throwable th) {
                M.l(th);
            }
        }
        return str;
    }

    private void sdiy() {
        S.s.s(snd(this.dl[this.ul[0] - 100]), this.diy);
    }

    private void sdiy1() {
        S.s.s(snd1(), this.diy);
    }

    private String sdl() {
        return M.lc.cd("DIYs." + V.m);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String snd(String str) {
        return M.lc.cd(str + V.m);
    }

    private String snd1() {
        return M.lc.cd("diy123" + V.m);
    }

    private String snl() {
        return M.lc.cd("lo" + V.m);
    }

    private long tl() {
        long j = 0;
        int i = 0;
        while (true) {
            int[] iArr = this.ul;
            if (i >= iArr.length) {
                return j;
            }
            j = (j << 8) + ((long) iArr[i]);
            i++;
        }
    }

    private String tr(String str) {
        int length = str.length() - 1;
        int i = length;
        while (i > 0 && str.charAt(i) <= ' ') {
            i--;
        }
        return i != length ? str.substring(0, i + 1) : str;
    }

    static char tu(char c) {
        if (c == 'i' && M.lc.l(X.tr)) {
            return (char) 304;
        }
        return Character.toUpperCase(c);
    }

    private char[] tu(String str) {
        return tu1(str).toCharArray();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String tu1(String str) {
        return str.replace((char) 223, (char) 7838).toUpperCase();
    }

    private void u1r(String str) {
        char[][][] cArr = this.r;
        char[] cArr2 = cArr[0][0];
        if (cArr2.length > 0) {
            cArr[3][0] = cArr2;
            cArr[0][0] = str.toCharArray();
            this.r[1][0] = tu(str);
        }
    }

    private void ubr(char c, char c2) {
        M.k.ubr(c, c2);
        this.altch = c;
        this.symch = c2;
    }

    private void ul1(String str) {
        s = s1;
        M.k.sw = true;
        ulo(str, str);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:20:0x008e  */
    private void ulabc() {
        int i = this.ul[0];
        switch (i) {
            case ModernKit.THEME_GBOARD_LIGHT /* 0 */:
            case 1:
                p("{\"title\":\"G'Okeyboard\",\"onScreen\":{\"main\":[\"[LEFT]1234567890[RIGHT]\",\"qwertyuiop\",\"asdfghjkl\",\"[SHIFT]zxcvbnm[DEL]\",\"[TOOL][ALTGR:,][MC:[CTRL]:⌨][SPACE][][][][SYM:.][ENTER]\"],\"sym\":[\"£¥€$%^&*()№÷√\",\"~`{}\\\\_-=|+§∷†\",\"@[]#±/÷'\\\"«»—‡\",\"…<>!;:?‹›.,\",\"[LOCK][EMJ:00] [SPACE][][][SYM:.][DEL][ENTER]\"],\"altGr\":[\"\\\"¯`ˇ´¨˙˚¸﹐˛˘˜ˆ\",\"éəΩœøπæßð\",\"ƒªºĸʒçþŋµ\",\"×―∑®†•·∂©\",\"∆≠∞≈∫≤≥™℠\",\"[LOCK][SHIFT][ALTGR:,][SPACE][][][SYM:.][DEL][ENTER]\"],\"num\":[\"[LEFT] [PASTE][ALL][COPY] [RIGHT]\",\"√=123/[Del]\",\"-*456#(\",\"%+789±)\",\"[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]\"],\"shifted\":[\"[LEFT]1234567890[RIGHT]\",\"QWERTYUIOP\",\"ASDFGHJKL\",\"[SHIFT]ZXCVBNM[DEL]\",\"[TOOL][ALTGR:,][123][SPACE][][][][SYM:.][ENTER]\"]}}");
                break;
            case 2:
                p("1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n!@#$%^&*()\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                ullc();
                break;
            case 3:
                num();
                break;
            case ModernKit.THEME_MATERIAL_YOU /* 4 */:
                p("1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n!@#$%^&*()\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                char[][][] cArr = this.r;
                char[][] cArr2 = cArr[0];
                char[] cArr3 = cArr2[1];
                char c = cArr3[5];
                char[] cArr4 = cArr2[3];
                cArr3[5] = cArr4[0];
                cArr4[0] = c;
                char[][] cArr5 = cArr[1];
                char[] cArr6 = cArr5[1];
                char c2 = cArr6[5];
                char[] cArr7 = cArr5[3];
                cArr6[5] = cArr7[0];
                cArr7[0] = c2;
                ullc();
                break;
            case ModernKit.THEME_GREO_DEFAULT /* 5 */:
                p("1234567890\nazertyuiopˆ\nqsdfghjklm¨\nwxcvbn'ˋ´\n!@#$%^&*()\nAZERTYUIOP—\nQSDFGHJKLM¨\nWXCVBN'ˋ´\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷†‡\n[]@#±/÷\"«».'\n…<>!;:?‹›,\nëéè§«¡ùçø—\næÂê®†Úºîœô\n‡Ò∂ƒﬁÌÏÈ¬µ\n¨ˇ¸‹≈©◊ß~∞");
                break;
            case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                p("\nqwertyuiop\nasdfghjkl\nzxcvbnm\n\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n\n1234567890№§\n~`@#±/\\'\"«»\n…<>!;:?,‹›\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n[]{}\\_-=|+\n£¥€$%^&*()№\nʒΩ≈ç√þ∫ŋµ≤≥÷");
                ullc();
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                p("1234567890\n[SHIFT]'pyfgcrl[DEL]\naoeuidhtns\nqjkxbmwvz\n!@#$%^&*()\n[SHIFT]'PYFGCRL[DEL]\nAOEUIDHTNS\nQJKXBMWVZ\n!@#$%^&*()\n…<>/±÷?,.\n~`£¥€;:'\"+\n[]{}\\_-=|\nˉ`ˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠ĸ∞¿\nʒΩ≈ç√þ∫ŋµ≤≥÷");
                break;
            case 8:
                p("pfmlj43210\nqbyurso765\nkcdtheaz8\nxgvwni9\nPFMLJ43210\nQBYURSO765\nKCDTHEAZ8\nXGVWNI9\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                break;
            case 9:
                p("01234jlmfp\n567qorsuyb\n8zaehtdck\n9xinwvg\n01234JLMFP\n567QORSUYB\n8ZAEHTDCK\n9XINWVG\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                break;
            case 10:
                p("1234567890\nqwfpgjluy\narstdhneio\nzxcvbkm\n!@#$%^&*()\nQWFPGJLUY\nARSTDHNEIO\nZXCVBKM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                break;
            case 11:
                p("1234567890\nxvlcwkhgfq\nuiaeosnrtdy\npzbmj\n!@#$%^&*()\nXVLCWKHGFQ\nUIAEOSNRTDY\nPZBMJ\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                break;
            case 12:
                p("1234567890\nbépoèvdljzw\nauiectsrnmç\nêàyxkqghf\n!@#$%^&*()\nBÉPOÈVDLJZW\nAUIECTSRNMÇ\nÊÀYXKQGHF\t\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                break;
            case 13:
                p("1234567890-ˆ\nfgğıodrnhpqw\nuieaütkmlyş\njövcçzsbx\n!@#$%^&*()_ˆ\nFGĞIODRNHPQW\nUİEAÜTKMLYŞ\nJÖVCÇZSBX\n!@#$%^&*()_+\n~`{}\\_-=|+§∷†\n[]£₺€;:'\".‡\n…<>/±÷?,‹›\n¡™“‘[|]•«º≈œ\nƒ¶#^ø∂®~^π…≥\n≠`´å@†¨µ¬₤æ\n∆¨√ç¯Ω§∫∑");
                break;
            case 14:
                p("[4D:12345][4D: [HOME][COPY][END][PASTE]][4D: [LEFT][UP][RIGHT][DOWN]][4D: [DEL][CUT][FDEL][WDEL]][4D:67890]\nqwertyuiop\nasdfghjkl\nzxcvbnm\n\n\n\n\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                ullc();
                M.w.t9 = (byte) 2;
                break;
            case 15:
                p("{\n  \"title\":\"qwerty (split)\",\n   \"onScreen\":{\n   \"main\":[\n      \"qwert [4D:1[UNDO] [REDO] ][][4D:2 [PGUP] [PGDN]][][4D:3[SEARCH] [TAB] ][] yuiop\",\n      \"asdfg [4D:4[Home] [End] ][][4D:5[LEFT][UP][RIGHT][DOWN]][][4D:6[Del] [Del→] ][] hjkl'\",\n      \"[Shift]zxcv [4D:7[CUT] [COPY]  ][][4D:8[COPY] [PASTE] ][][4D:9[|←Del] [TRANSLATE] ][] bnm?[Del]\",\n      \"[Tool][ALTGR:,][Space][][][][][4D:*    ][][4D:0 [ALL] [123]][][4D:#    ][][Space][][][][][SYM:.][Enter]\"\n    ],\n    \"sym\":[\n      \"!@#$%  [4D:1[UNDO] [REDO] ][][4D:2 [PGUP] [PGDN]][][4D:3[SEARCH] [TAB] ][]  ^&*()\",\n      \"~`{}\\\\  [4D:4[Home] [End] ][][4D:5[LEFT][UP][RIGHT][DOWN]][][4D:6[Del] [Del→] ][]  _-=|+\",\n      \"[Shift]…<>—  [4D:7[CUT] [COPY]  ][][4D:8[COPY] [PASTE] ][][4D:9[|←Del] [TRANSLATE] ][]  /\\\":;[Del]\",\n      \"[LOCK][ALTGR:,][Space][][][][][4D:*    ][][4D:0 [ALL] [123]][][4D:#    ][][Space][][][][][SYM:.][Enter]\"\n    ]\n  }\n} \n");
                break;
            default:
                if (i < DIY_) {
                    p("{\"title\":\"G'Okeyboard\",\"onScreen\":{\"main\":[\"[LEFT]1234567890[RIGHT]\",\"qwertyuiop\",\"asdfghjkl\",\"[SHIFT]zxcvbnm[DEL]\",\"[TOOL][ALTGR:,][MC:[CTRL]:⌨][SPACE][][][][SYM:.][ENTER]\"],\"sym\":[\"£¥€$%^&*()№÷√\",\"~`{}\\\\_-=|+§∷†\",\"@[]#±/÷'\\\"«»—‡\",\"…<>!;:?‹›.,\",\"[LOCK][EMJ:00] [SPACE][][][SYM:.][DEL][ENTER]\"],\"altGr\":[\"\\\"¯`ˇ´¨˙˚¸﹐˛˘˜ˆ\",\"éəΩœøπæßð\",\"ƒªºĸʒçþŋµ\",\"×―∑®†•·∂©\",\"∆≠∞≈∫≤≥™℠\",\"[LOCK][SHIFT][ALTGR:,][SPACE][][][SYM:.][DEL][ENTER]\"],\"num\":[\"[LEFT] [PASTE][ALL][COPY] [RIGHT]\",\"√=123/[Del]\",\"-*456#(\",\"%+789±)\",\"[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]\"],\"shifted\":[\"[LEFT]1234567890[RIGHT]\",\"QWERTYUIOP\",\"ASDFGHJKL\",\"[SHIFT]ZXCVBNM[DEL]\",\"[TOOL][ALTGR:,][123][SPACE][][][][SYM:.][ENTER]\"]}}");
                } else {
                    ldiy();
                }
                break;
        }
        int length = this.r[0][0].length;
    }

    private void ular(String str) {
        ulin(str);
        ubr((char) 1548, '.');
        this.rtl = true;
        this.ar = true;
    }

    private void ular(String str, String str2) {
        s = sDv;
        this.so = Old.g233();
        this.rtl = true;
        this.ar = true;
        M.k.sw = true;
        ulo(str, str2);
        ubr((char) 1548, '.');
        this.sh = SHZW;
    }

    private void ulcy(String str) {
        s = sCy;
        M.i.tf = null;
        this.rk = true;
        int i = this.ul[0];
        if (i == 2) {
            p("{\"title\":\"T9ru(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2абвг][4D:3дежз][4D:- [COPY] [PASTE]]\",\n\"[4D:+[LEFT][UP][RIGHT][DOWN]][4D:4ийкл][4D:5мноп][4D:6рсту][4D:-[LEFT][UP][RIGHT][DOWN]]\",\n\"[SHIFT][4D:7фхцч][4D:8шщъы][4D:9ьэюя][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}");
            return;
        }
        if (i == 3) {
            p("щ1234567890э\nяшертыуиопюж\nасдфгчйкльъ\nзхцвбнмё\nЩ!@№$%^&*()Э\nЯШЕРТЫУИОПЮЖ\nАСДФГЧЙКЛЬЪ\nЗХЦВБНМЁ\n₽£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
            return;
        }
        if (i == 4) {
            p("1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n!@#$%^&*()\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
        } else if (i >= DIY_) {
            ldiy();
        } else {
            p(str);
        }
    }

    private void uld() {
        this.rk = true;
        M.k.sw = true;
        s = sDv1;
        this.sh = SHZW;
        int i = this.ul[0];
        if (i == 2) {
            p("्ािीुूेैोौ\nकखगघङचछजझञ\nटठडढणतथदधन\nपफबभमयरल\nअआइईउऊएऐओऔ\nंःँ़ॅॉृऍऑऋ\n१२३४५६७८९०\nवशषसहळ₹ऽ\n॒॑॓॔ॆॊॄॢॣॐ\nऄऎऒॠऌॡ॰-~_\n{}[]()+=/*\n;:'\"॥।?!\n1234567890\n÷±<>≤≥≠≈^°\n%#&@©®£¥€$₹\n|\\`…‹›«»");
            return;
        }
        if (i == 3) {
            p("ॆ१२३४५६७८९०ॊ\nॅअेरतयुिोप॰\nासदठ्गहजकल\nङषचवबनम\nऎऍअडएऋटय़उइओऽ\nॉआैृथय़ूीौफऒ\nशध़घःझखळऴॲ\nँछभणंञ।\nॐ£¥€$%^&*()\n~`{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?§,\n1234567890\nqwertyuiop\nasdfghjkl'\n₹zxcvbnm\\");
            return;
        }
        if (i == 4) {
            num();
        } else if (i >= DIY_) {
            ldiy();
        } else {
            p("ॊ१२३४५६७८९०ृ\nौैाीूबहगदजड़ॉ\nोे्िुपरकतचटऽ\nॆंमनवलसय\nऒऍॅ।॥॰ॐ₹ःऋॲ\nऔऐआईऊभङघधझढञऑ\nओएअइउफऱखथछठॲ\nऎँणऩऴळशष\n₹£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
        }
    }

    private void ulin(String str) {
        ul1(str);
        this.sh = SHZW;
    }

    private void ulin(String str, String str2) {
        ulsw(str, str2);
        this.sh = SHZW;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:14:0x0053  */
    /* JADX WARN: Code duplicated, block: B:16:0x005b  */
    /* JADX WARN: Code duplicated, block: B:17:0x005f  */
    private void ulko() {
        this.rk = true;
        s = sKo;
        Ko.nrg = false;
        Ko.cji = false;
        switch (this.ul[0]) {
            case 2:
                num();
                break;
            case 3:
                p("{\"title\":\"手\",\"onScreen\":{\"main\":[\"\",\"\",\"\",\"\",\"[Tool][123:、][ALTGR:，][Space][][][SYM:。][Del][Enter]\"]}}");
                this.hw = true;
                M.k.hw();
                if (this.r[0][0] == es) {
                    if (this.ul[0] >= DIY_) {
                        p("1234567890\nㅂㅈㄷㄱㅅㅛㅕㅑㅐㅔ\nㅁㄴㅇㄹㅎㅗㅓㅏㅣ\nㅋㅌㅊㅍㅠㅜㅡ\n!@#$%^&*()\nㅃㅉㄸㄲㅆ   ㅒㅖ\n         \n       \n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                    } else {
                        ldiy();
                    }
                }
                break;
            case ModernKit.THEME_MATERIAL_YOU /* 4 */:
                p("{\n  \"title\": \"천지인\",\n  \"onScreen\": {\n    \"main\": [\n      \"[ALTGR:?][4D:ㅣ][4D:ㆍ][4D:ㅡ][SYM:.]\",\n      \"[LEFT][4D:ㄱㅋㄲ][4D:ㄴㄹ][4D:ㄷㅌㄸ][RIGHT]\",\n      \"[SHIFT][4D:ㅂㅍㅃ][4D:ㅅㅎㅆ][4D:ㅈㅊㅉ][DEL]\",\n      \"[TOOL][123:,][4D:ㅇㅁ][SPACE][ENTER]\"\n    ],\"prediction\":{\"MT\":true}\n  }\n}");
                this.rk = false;
                break;
            case ModernKit.THEME_GREO_DEFAULT /* 5 */:
                p("{\n  \"title\": \"나랏글\",\n  \"onScreen\": {\n    \"main\": [\n      \"[4D:+][4D:ㄱ'1\\\"?][4D:ㄴ{2};][4D:ㅏ-3&_][4D:-]\",\n      \"[LEFT][4D:ㄹ^4#$][4D:ㅁ(5):][4D:ㅗ 6 +][RIGHT]\",\n      \"[UP][4D:ㅅ?7!@][4D:ㅇ\\\\8/%][4D:ㅣ*9|~][DOWN]\",\n      \"[SHIFT][4D:̂][4D:ㅡ<0>!][4D:́][DEL]\",\n      \"[TOOL][123:,][SPACE][][SYM:.][ENTER]\"\n],\"prediction\":{\"NRG\":true}\n}\n}");
                this.rk = false;
                break;
            case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                p("{\n  \"title\": \"4-D\",\n  \"onScreen\": {\n    \"main\": [\n      \"[UP][4D:ㄱㅋㄺㄳㄲ][4D:ㄴㅌㄷㄶㄸ][4D:ㅣㅕㅛㅑㅠ][DOWN]\",\n      \"[LEFT][4D:ㄹㄻㄾㄿㄼ][4D:ㅁㅍㅂㅄㅃ][4D:ㆍㅓㅗㅏㅜ][RIGHT]\",\n      \"[SHIFT][4D:ㅅㅈㅊㅉㅆ][4D:ㅇㅎㅎㅀㄶ][4D:ㅡㅐㅔㅒㅖ][DEL]\",\n      \"[TOOL][123:,][SPACE][][SYM:.][ENTER]\"\n    ]\n  }\n}");
                this.rk = false;
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                p("1234567890\nㅂㅈㄷㄱㅅㅗㅐㅔ\nㅁㄴㅇㄹㅎㅓㅏㅣ\nㅋㅌㅊㅍㅜㅡ\n!@#$%^&*()\nㅃㅉㄸㄲㅆㅛㅒㅖ\n     ㅕㅑ \n    ㅠ \n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                break;
            case 8:
                p("ㅎㅆㅂㅛㅠㅑㅖㅢㅜㅋ\nㅅㄹㅕㅐㅓㄹᄃㅁㅊㅍ\nㅇㄴㅣㅏㅡㄴㅇᄀᄌᄇㅌ\nㅁㄱㅔㅗㅜᄉㅎ\nㄲㄺㅈㄿㄾ=“”'~\nㅍㅌㄵㅀㄽ56789\nㄷㄶㄼㄻㅒ01234\nㅊㅄㅋㄳ?-\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                break;
            default:
                if (this.ul[0] >= DIY_) {
                    p("1234567890\nㅂㅈㄷㄱㅅㅛㅕㅑㅐㅔ\nㅁㄴㅇㄹㅎㅗㅓㅏㅣ\nㅋㅌㅊㅍㅠㅜㅡ\n!@#$%^&*()\nㅃㅉㄸㄲㅆ   ㅒㅖ\n         \n       \n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                } else {
                    ldiy();
                }
                break;
        }
        String[] strArr = {"£", "₩"};
        char[][][] cArr = this.r1;
        if (cArr == null) {
            cArr = this.r;
        }
        mp(strArr, cArr);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private void ullc() {
        switch (M.lc.ul[0]) {
            case X.s1 /* 12659 */:
            case X.sl /* 27763 */:
            case X.hr /* 29288 */:
            case X.bs /* 29538 */:
            case X.sr2 /* 3306099 */:
                xk(0, 1, XK.sl);
                break;
            case X.s4 /* 13427 */:
                this.pp = true;
                xk(0, 1, XK.s4);
                break;
            case X.ca /* 24931 */:
                xk(0, 1, XK.es2);
                break;
            case X.da /* 24932 */:
                xk(0, 1, XK.da);
                break;
            case X.ga /* 24935 */:
            case X.gd /* 25703 */:
                this.pp = true;
                xk(0, 1, XK.ga);
                break;
            case X.ha /* 24936 */:
                xk(0, 1, XK.ha);
                break;
            case X.ja /* 24938 */:
            case X.jabq1 /* 3301738 */:
            case X.ain /* 7235937 */:
                xk(0, 1, XK.ja);
                break;
            case X.la /* 24940 */:
                xk(0, 1, XK.la);
                break;
            case X.bb /* 25186 */:
            case X.kb /* 25195 */:
            case X.bbr /* 7496290 */:
                this.pp = true;
                xk(0, 1, XK.bb);
                break;
            case X.lb /* 25196 */:
            case X.cy /* 31075 */:
                this.pp = true;
                xk(0, 1, XK.cy);
                break;
            case X.nb /* 25198 */:
            case X.nn /* 28270 */:
                xk(0, 1, XK.nb);
                break;
            case X.ac /* 25441 */:
                xk(0, 1, XK.ac);
                break;
            case X.oc /* 25455 */:
            case X.lij /* 6973804 */:
                xk(0, 1, XK.cy);
                break;
            case X.de /* 25956 */:
            case X.al /* 27745 */:
            case X.gsw /* 7828327 */:
                xk(0, 1, XK.de);
                break;
            case X.ee /* 25957 */:
                xk(0, 1, XK.ee);
                break;
            case X.we /* 25975 */:
            case X.be2 /* 3302754 */:
                xk(0, 1, XK.we);
                break;
            case X.ff /* 26214 */:
                xk(0, 1, XK.ff);
                break;
            case X.ig /* 26473 */:
            case X.yo /* 28537 */:
                this.pp = true;
                xk(0, 1, XK.yo);
                break;
            case X.ch /* 26723 */:
                xk(0, 1, XK.ch);
                break;
            case X.di /* 26980 */:
                xk(0, 1, XK.di);
                mp(new String[]{"i¥", "ı₺"});
                break;
            case X.fi /* 26982 */:
            case X.sv /* 30323 */:
                xk(0, 1, XK.fi);
                break;
            case X.ki /* 26987 */:
                this.pp = true;
                xk(0, 1, XK.ki);
                break;
            case X.mi /* 26989 */:
            case X.oj /* 27247 */:
            case X.hw /* 30568 */:
                this.pp = true;
                xk(0, 1, XK.mi);
                break;
            case X.ti /* 26996 */:
            case X.am /* 28001 */:
            case X.gz /* 31335 */:
                this.am1 = true;
                this.pp = true;
                xk(0, 1, XK.am);
                ur("᎐᎑᎒᎓᎔᎕᎖᎗᎘᎙", 3, 0);
                ur("፩፪፫፬፭፮፯፰፱፲", 3, 1);
                ur("፳፴፵፶፷፸፹፺፻፼", 3, 2);
                ur("፠፡።፣፤፥፧፨", 3, 3);
                ubr((char) 4963, (char) 4962);
                break;
            case X.lj /* 27244 */:
                xk(0, 1, XK.lj);
                break;
            case X.ak /* 27489 */:
            case X.tw /* 30580 */:
            case X.men /* 7234925 */:
                xk(0, 1, XK.men);
                break;
            case X.sk /* 27507 */:
                xk(0, 1, XK.sk);
                u1r("ľščťžýáíéň");
                break;
            case X.tk /* 27508 */:
                xk(0, 1, XK.tk);
                break;
            case X.cl /* 27747 */:
            case X.hm /* 28008 */:
            case X.ls /* 29548 */:
            case X.oka /* 6384495 */:
                xk(0, 1, XK.ls);
                break;
            case X.gl /* 27751 */:
            case X.eu /* 30053 */:
                xk(0, 1, XK.es1);
                break;
            case X.pl /* 27760 */:
            case X.csb /* 4354915 */:
                mp(new String[]{"|«@[…<{:>,]", "ółąśżźęńć:@"});
                gu(2, 5);
                break;
            case X.tl /* 27764 */:
                mp(new String[]{"₹", "₱"});
                break;
            case X.bm /* 28002 */:
                xk(0, 1, XK.bm);
                break;
            case X.dn /* 28260 */:
            case X.ln /* 28268 */:
            case X.nus /* 7566702 */:
                xk(0, 1, XK.dn);
                break;
            case X.gn /* 28263 */:
                xk(0, 1, XK.gn);
                break;
            case X.eo /* 28517 */:
                xk(0, 1, XK.eo);
                break;
            case X.fo /* 28518 */:
                xk(0, 1, XK.fo);
                break;
            case X.ro /* 28530 */:
                xk(0, 1, XK.ro);
                break;
            case X.to /* 28532 */:
                xk(0, 1, XK.to);
                break;
            case X.wo /* 28535 */:
                xk(0, 1, XK.wo);
                break;
            case X.ap /* 28769 */:
            case X.nv /* 30318 */:
                xk(0, 1, XK.nv);
                break;
            case X.ip /* 28777 */:
                xk(0, 1, XK.ip);
                mp(new String[]{"`ˋ´ˊˆ˜ˉ¯˘˙¨˚˝˶ˇʹˈʺ˵ʻʽˎ˴ˏ˺˓˔˕˖ˍ˳﹐¸˛ˌˬ˯˰˗˷˒˽˟˭ʼ˃ʿ˂˱˲ʾʰʳˣʱʲʴʵʶʷʸˀˁ", "̴̧̨̖̖̗̜̝̞̟̠̥̦̩̬̬̭̱̹̺͔͔͕̀̀́́̂̃̄̅̆̇̈̊̋̋̌̍̍̎̏̒̔̽̿̓͐͑͗ͪͬͯ̚"});
                break;
            case X.sq /* 29043 */:
                xk(0, 1, XK.sq);
                break;
            case X.fr /* 29286 */:
                xk(0, 1, XK.fr);
                break;
            case X.kr /* 29291 */:
                xk(0, 1, XK.kr);
                break;
            case X.tr /* 29300 */:
                xk(0, 1, XK.tr);
                mp(new String[]{"i¥", "ı₺"});
                break;
            case X.cs /* 29539 */:
                if (this.cl != "1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n!@#$%^&*()\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°") {
                    xk(0, 1, XK.cs2);
                } else {
                    xk(0, 1, XK.cs);
                    u1r("óěščřžýáíéť");
                }
                break;
            case X.es /* 29541 */:
                xk(0, 1, XK.es);
                mp(new String[]{"§ªº.,", "¡¡¿¡¿"});
                break;
            case X.is /* 29545 */:
                xk(0, 1, XK.is);
                break;
            case X.at /* 29793 */:
                xk(0, 1, XK.at);
                break;
            case X.et /* 29797 */:
                xk(0, 1, XK.et);
                break;
            case X.it /* 29801 */:
                xk(0, 1, XK.it);
                break;
            case X.lt /* 29804 */:
                u1r("ąčęėįšųūˋž");
                break;
            case X.mt /* 29805 */:
                AP.seq = false;
                this.pp = true;
                xk(0, 1, XK.mt);
                break;
            case X.pt /* 29808 */:
            case X.pt_BR /* 1380086896 */:
                xk(0, 1, XK.pt);
                break;
            case X.hu /* 30056 */:
                xk(0, 1, XK.hu);
                break;
            case X.ku /* 30059 */:
                this.pp = true;
                xk(0, 1, XK.ku);
                break;
            case X.su /* 30067 */:
                xk(0, 1, XK.su);
                break;
            case X.jv /* 30314 */:
                xk(0, 1, XK.jv);
                break;
            case X.lv /* 30316 */:
                ua(3, 4, "ˋ™#¨%ˇ¶•‚‘–≠\n©∑ēŗ†®ūīō¬\nāš∂^ģh∆ķļ\nžßč√`ņ°");
                xk(0, 1, XK.lv);
                break;
            case X.mv /* 30317 */:
                xk(0, 1, XK.mv);
                break;
            case X.cw /* 30563 */:
                xk(0, 1, XK.cw);
                break;
            case X.sx /* 30835 */:
                xk(0, 1, XK.sx);
                break;
            case X.fy /* 31078 */:
                xk(0, 1, XK.fy);
                break;
            case X.az /* 31329 */:
                xk(0, 1, XK.az);
                mp(new String[]{"wI", "üİ"});
                break;
            case X.ja1 /* 3236202 */:
            case X.zh1 /* 3238010 */:
                xk(0, 1, XK.zh1);
                break;
            case X.sa1 /* 3236211 */:
            case X.pi1 /* 3238256 */:
                xk(0, 1, XK.sa1);
                this.iast = true;
                break;
            case X.sb1 /* 3236467 */:
                xk(0, 1, XK.sb1);
                mp(new String[]{"wx…±I", "ûŋżġİ"});
                gu(2, 5);
                break;
            case X.bl1 /* 3239010 */:
                xk(0, 1, XK.bl1);
                break;
            case X.mn1 /* 3239533 */:
                xk(0, 1, XK.mn1);
                break;
            case X.bo1 /* 3239778 */:
            case X.ar1 /* 3240545 */:
                xk(0, 1, XK.ar1);
                break;
            case X.ko1 /* 3239787 */:
                xk(0, 1, XK.ko1);
                break;
            case X.ug2 /* 3303285 */:
                xk(0, 1, XK.ug2);
                break;
            case X.kk2 /* 3304299 */:
                xk(0, 1, XK.kk2);
                mp(new String[]{"i¥", "ı₺"});
                break;
            case X.jabq2 /* 3367274 */:
                xk(0, 1, XK.ja);
                break;
            case X.haa /* 6381928 */:
                xk(0, 1, XK.haa);
                break;
            case X.bla /* 6384738 */:
                xk(0, 1, XK.bla);
                break;
            case X.jra /* 6386282 */:
                xk(0, 1, XK.jra);
                break;
            case X.dua /* 6387044 */:
                xk(0, 1, XK.dn);
                break;
            case X.vec /* 6514038 */:
                xk(0, 1, XK.vec);
                break;
            case X.did /* 6580580 */:
                xk(0, 1, XK.did);
                break;
            case X.tce /* 6644596 */:
                xk(0, 1, XK.tce);
                break;
            case X.brh /* 6845026 */:
                xk(0, 1, XK.brh);
                break;
            case X.hai /* 6906216 */:
            case X.tli /* 6909044 */:
                xk(0, 1, XK.tli);
                break;
            case X.kri /* 6910571 */:
                xk(0, 1, XK.kri);
                break;
            case X.dak /* 7037284 */:
                xk(0, 1, XK.dak);
                break;
            case X.buk /* 7042402 */:
                xk(0, 1, XK.buk);
                break;
            case X.kwk /* 7042923 */:
                xk(0, 1, XK.kwk);
                break;
            case X.kvl /* 7108203 */:
                xk(0, 1, XK.kvl);
                mp(new String[]{"fqzvx", "̀-́̌̄"});
                break;
            case X.szl /* 7109235 */:
                xk(0, 1, XK.szl);
                break;
            case X.non /* 7237486 */:
                xk(0, 1, XK.non);
                break;
            case X.arn /* 7238241 */:
                xk(0, 1, XK.arn);
                break;
            case X.kbp /* 7365227 */:
                xk(0, 1, XK.kbp);
                break;
            case X.pdt /* 7627888 */:
                xk(0, 1, XK.pdt);
                break;
            case X.tau /* 7692660 */:
                xk(0, 1, XK.tau);
                break;
            case X.idu /* 7693417 */:
                xk(0, 1, XK.idu);
                break;
            case X.pdu /* 7693424 */:
                mp(new String[]{"fjzvxq", "̀̂́̌̄-"});
                break;
            case X.ryu /* 7698802 */:
                xk(0, 1, XK.ryu);
                break;
            case X.ar_LB /* 1112306273 */:
                xk(0, 1, XK.ar_LB);
                break;
            case X.zh_YY /* 1499031674 */:
                mp(new String[]{"j", "z"});
                xk(0, 1, XK.ja);
                break;
        }
    }

    private void ulo(String str, String str2) {
        this.rk = true;
        int i = this.ul[0];
        if (i != 2) {
            if (i == 3) {
                p(str);
                return;
            }
            if (i == 4) {
                p("1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n!@#$%^&*()\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                return;
            } else if (i >= DIY_) {
                ldiy();
                return;
            } else {
                p(str2);
                return;
            }
        }
        int i2 = M.lc.ul[0];
        if (i2 != 27001) {
            if (i2 == 27749) {
                p("{\"title\":\"2ABC(4Direction)\",\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2αβγ`][4D:3δεζ¨][4D:- [COPY] [PASTE]]\",\"[4D:+[LEFT][UP][RIGHT][DOWN]][4D:4ηθι´][4D:5κλμ᾽][4D:6νξο΅][4D:-[LEFT][UP][RIGHT][DOWN]]\",\"[SHIFT][4D:7πρσς][4D:8τυφ῍][4D:9χψω῎][DEL]\",\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}");
                return;
            } else if (i2 != 30569) {
                if (i2 != 31080) {
                    num();
                    return;
                } else {
                    p("{\"title\":\"123(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0ևօֆ][4D:1աբգդ][4D:2եզէը][4D:3թժիլ][4D:- [COPY] [PASTE]]\",\n\"[LEFT][4D:4խծկհ][4D:5ձղճմ][4D:6յնշո][RIGHT]\",\n\"[SHIFT][4D:7չպջռ][4D:8սվտր][4D:9ցւփք][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}");
                    return;
                }
            }
        }
        p("{\"title\":\"2ABC(4Direction)\",\n\"onScreen\":{\"main\":[\"[4D:0 [CUT] [ALL]][4D:1'@\\\"*][4D:2דהו`][4D:3אבג¨][4D:- [COPY] [PASTE]]\",\n\"[4D:+[LEFT][UP][RIGHT][DOWN]][4D:4מנםן][4D:5יכלך][4D:6זחט÷][4D:-[LEFT][UP][RIGHT][DOWN]]\",\n\"[SHIFT][4D:7רשת*][4D:8צקץ0][4D:9סעפף][DEL]\",\n\"[TOOL][ALTGR:,][SPACE][][SYM:.][ENTER]\"]}}");
    }

    private int[] ulo() {
        int[] iArr = ulo;
        int iCharAt = M.i.lc.charAt(0) | (M.i.lc.charAt(1) << '\b');
        if (iCharAt != 25956) {
            if (iCharAt == 29286) {
                iArr = (iCharAt == M.lc.ul[0] && M.i.lc.length() == 5 && M.i.lc.charAt(3) == 'F') ? ulfr : ulfrc;
            }
        } else if (iCharAt == M.lc.ul[0]) {
            iArr = ulde;
        }
        switch (M.lc.ul[0]) {
            case X.ja /* 24938 */:
            case X.jabq1 /* 3301738 */:
            case X.jabq2 /* 3367274 */:
            case X.ain /* 7235937 */:
            case X.ryu /* 7698802 */:
                return ulja;
            case X.sa /* 24947 */:
            case X.bh /* 26722 */:
            case X.hi /* 26984 */:
            case X.pi /* 26992 */:
            case X.mr /* 29293 */:
            case X.aw /* 30561 */:
                return uldv1;
            case X.ko /* 28523 */:
                return ulko;
            case X.tr /* 29300 */:
            case X.az /* 31329 */:
                return ultr;
            case X.shn /* 7235699 */:
                return ulshn;
            case X.zh_ZY /* 1499097210 */:
                return ulzhzh;
            default:
                return iArr;
        }
    }

    private void ulsr() {
        ulcy("1234567890\nљњертзуиопш\nасдфгхјклчћ\nѕџцвбнмђж\n!”#$%&/()=\nЉЊЕРТЗУИОПШ\nАСДФГХЈКЛЧЋ\nЅЏЦВБНМЂЖ\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
        mp(new String[]{"йщъыьэю", "јџђзљњћ"});
    }

    private void ulsw(String str, String str2) {
        M.k.sw = true;
        ulo(str, str2);
        s = sDv;
    }

    private void ulzh() {
        CharSequence[] charSequenceArr = s;
        CharSequence[] charSequenceArr2 = sJa;
        if (charSequenceArr == charSequenceArr2) {
            ubr((char) 12289, (char) 12290);
        } else if (Zh.fw) {
            ubr((char) 65292, (char) 12290);
        } else {
            ubr(',', (char) 65377);
        }
        M.w.tl();
        switch (this.ul[0]) {
            case 2:
                if (M.lc.l(X.zh_ZY) || M.lc.l(X.zh_zy)) {
                    p("{\"title\":\"123(直排)\",\n\"onScreen\":{\"main\":[\"[ALTGR:，][4D:1ㄅㄉㄚ?][4D:2ㄍㄐㄞ!][4D:3ㄓㄗㄢㄦ][SYM:。]\",\n\"[LEFT][4D:4ㄆㄊㄛ:][4D:5ㄎㄑㄟ、][4D:6ㄔㄘㄣㄧ][RIGHT]\",\n\"[SHIFT][4D:7ㄇㄋㄜ~][4D:8ㄏㄒㄠㄡ][4D:9ㄕㄙㄤㄨ][DEL]\",\n\"[TOOL][4D:*ㄈㄌㄝ][SPACE][4D:0ㄖㄥㄩ][ENTER]\"]}}");
                    this.rk = false;
                } else {
                    num();
                    char[] cArr = this.r1[6][3];
                    cArr[1] = ',';
                    cArr[4] = '.';
                }
                break;
            case 3:
                p("{\"title\":\"手\",\"onScreen\":{\"main\":[\"\",\"\",\"\",\"\",\"[Tool][123:、][ALTGR:，][Space][][][SYM:。][Del][Enter]\"]}}");
                this.hw = true;
                M.k.hw();
                break;
            case ModernKit.THEME_MATERIAL_YOU /* 4 */:
                if (M.lc.l(X.zh_ZY) || M.lc.l(X.zh_zy)) {
                    p("Sub:ZY2\n\nㄅㄆㄇㄈㄉㄊㄋㄌ\nㄍㄎㄏㄐㄑㄒㄧㄨㄩ\n[SHIFT]ㄓㄔㄕㄖㄗㄘㄙ[DEL]\n\nㄚㄛㄜㄝㄞㄟㄠㄡ\nㄢㄣㄤㄥㄦ ㄧㄨㄩ\n[SHIFT] ¯ˊˇˋ˙ [DEL]\n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                    this.rk = false;
                } else if (s != charSequenceArr2) {
                    p("1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n!@#$%^&*()\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                    char[][][] cArr2 = this.r;
                    char[][] cArr3 = cArr2[0];
                    char[] cArr4 = cArr3[1];
                    char c = cArr4[5];
                    char[] cArr5 = cArr3[3];
                    cArr4[5] = cArr5[0];
                    cArr5[0] = c;
                    char[][] cArr6 = cArr2[1];
                    char[] cArr7 = cArr6[1];
                    char c2 = cArr7[5];
                    char[] cArr8 = cArr6[3];
                    cArr7[5] = cArr8[0];
                    cArr8[0] = c2;
                    ullc();
                } else {
                    p("{\n  \"title\": \"4-D\",\n  \"onScreen\": {\n    \"main\": [\n      \"[123:ー][4D:あいうえお][4D:かきくけこ][4D:さしすせそ][123:小]\",\n      \"[LEFT][4D:たちつてと][4D:なにぬねの][4D:はひふへほ][RIGHT]\",\n      \"[SHIFT][4D:まみむめも][4D:やぃゆんよ][4D:らりるれろ][DEL]\",\n      \"[TOOL][ALTGR:、][4D:わをんー][SPACE][SYM:。][ENTER]\"\n    ],\n    \"shifted\": [\n      \"[123:ー][4D:アイウエオ][4D:カキクケコ][4D:サシスセソ][123:小]\",\n      \"[LEFT][4D:タチツテト][4D:ナニヌネノ][4D:ハヒフヘホ][RIGHT]\",\n      \"[SHIFT][4D:マミムメモ][4D:ヤィユンヨ][4D:ラリルレロ][DEL]\",\n      \"[LOCK][ALTGR:、][4D:ワヲ゚ー][SPACE][SYM:。][ENTER]\"\n    ],\n    \"altGr\": [\n      \"、、『』「」【】《》｟｠〜＿\",\n      \"１２３４５６７８９０\",\n      \"＊＃＠＋－＝〽﹏‥\",\n      \"[LOCK]゠ゝゞ[SPACE]・ヽヾ[ENTER]\"\n    ]\n  }\n}");
                    this.rk = false;
                }
                break;
            case ModernKit.THEME_GREO_DEFAULT /* 5 */:
                if (!M.lc.l(X.zh_ZY)) {
                    p("1234567890\nazertyuiopˆ\nqsdfghjklm¨\nwxcvbn'ˋ´\n!@#$%^&*()\nAZERTYUIOP—\nQSDFGHJKLM¨\nWXCVBN'ˋ´\n£¥€$%^&*()№℥\n~`{}\\_-=|+§∷†‡\n[]@#±/÷\"«».'\n…<>!;:?‹›,\nëéè§«¡ùçø—\næÂê®†Úºîœô\n‡Ò∂ƒﬁÌÏÈ¬µ\n¨ˇ¸‹≈©◊ß~∞");
                } else {
                    p("{\"title\":\"123(横排)\",\n\"onScreen\":{\"main\":[\"[ALTGR:，][4D:1ㄅㄆㄇㄈ][4D:2ㄉㄊㄋㄌ][4D:3ㄍㄎㄏㄦ][SYM:。]\",\n\"[LEFT][4D:4ㄐㄑㄒ?][4D:5ㄓㄔㄕㄖ][4D:6ㄗㄘㄙ、][RIGHT]\",\n\"[SHIFT][4D:7ㄚㄛㄜㄝ][4D:8ㄞㄟㄠㄡ][4D:9ㄢㄣㄤㄥ][DEL]\",\n\"[TOOL][4D:¯ˊˇˋ˙][SPACE][4D:0ㄧㄨㄩ][ENTER]\"]}}");
                    this.rk = false;
                }
                break;
            case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                p("\nqwertyuiop\nasdfghjkl\nzxcvbnm\n\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n\n1234567890№§\n~`@#±/\\'\"«»\n…<>!;:?,‹›\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n[]{}\\_-=|+\n£¥€$%^&*()№\nʒΩ≈ç√þ∫ŋµ≤≥÷");
                this.rk = false;
                ullc();
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                p("1234567890\n[SHIFT]'pyfgcrl[DEL]\naoeuidhtns\nqjkxbmwvz\n!@#$%^&*()\n[SHIFT]'PYFGCRL[DEL]\nAOEUIDHTNS\nQJKXBMWVZ\n!@#$%^&*()\n…<>/±÷?,.\n~`£¥€;:'\"+\n[]{}\\_-=|\nˉ`ˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠ĸ∞¿\nʒΩ≈ç√þ∫ŋµ≤≥÷");
                break;
            case 8:
                p("[4D:12345][4D: [HOME][COPY][END][PASTE]][4D: [LEFT][UP][RIGHT][DOWN]][4D: [DEL][CUT][FDEL][WDEL]][4D:67890]\nqwertyuiop\nasdfghjkl\nzxcvbnm\n\n\n\n\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                ullc();
                break;
            case 9:
                p("{\n  \"title\":\"qwerty (split)\",\n   \"onScreen\":{\n   \"main\":[\n      \"qwert [4D:1[UNDO] [REDO] ][][4D:2 [PGUP] [PGDN]][][4D:3[SEARCH] [TAB] ][] yuiop\",\n      \"asdfg [4D:4[Home] [End] ][][4D:5[LEFT][UP][RIGHT][DOWN]][][4D:6[Del] [Del→] ][] hjkl'\",\n      \"[Shift]zxcv [4D:7[CUT] [COPY]  ][][4D:8[COPY] [PASTE] ][][4D:9[|←Del] [TRANSLATE] ][] bnm?[Del]\",\n      \"[Tool][ALTGR:,][Space][][][][][4D:*    ][][4D:0 [ALL] [123]][][4D:#    ][][Space][][][][][SYM:.][Enter]\"\n    ],\n    \"sym\":[\n      \"!@#$%  [4D:1[UNDO] [REDO] ][][4D:2 [PGUP] [PGDN]][][4D:3[SEARCH] [TAB] ][]  ^&*()\",\n      \"~`{}\\\\  [4D:4[Home] [End] ][][4D:5[LEFT][UP][RIGHT][DOWN]][][4D:6[Del] [Del→] ][]  _-=|+\",\n      \"[Shift]…<>—  [4D:7[CUT] [COPY]  ][][4D:8[COPY] [PASTE] ][][4D:9[|←Del] [TRANSLATE] ][]  /\\\":;[Del]\",\n      \"[LOCK][ALTGR:,][Space][][][][][4D:*    ][][4D:0 [ALL] [123]][][4D:#    ][][Space][][][][][SYM:.][Enter]\"\n    ]\n  }\n} \n");
                break;
            default:
                if (M.lc.l(X.jabq2)) {
                    p("{\n  \"title\": \"4-D\",\n  \"onScreen\": {\n    \"main\": [\n      \"[ALTGR:、][4D:あいうえお][4D:かきくけこ][4D:さしすせそ][123:小]\",\n      \"[LEFT][4D:たちつてと][4D:なにぬねの][4D:はひふへほ][RIGHT]\",\n      \"[SHIFT][4D:まみむめも][4D:やぃゆんよ][4D:らりるれろ][DEL]\",\n      \"[TOOL][LANGS][4D:わをんー][SPACE][][SYM:。][ENTER]\"\n    ],\n    \"shifted\": [\n      \"[ALTGR:、][4D:アイウエオ][4D:カキクケコ][4D:サシスセソ][123:小]\",\n      \"[LEFT][4D:タチツテト][4D:ナニヌネノ][4D:ハヒフヘホ][RIGHT]\",\n      \"[SHIFT][4D:マミムメモ][4D:ヤィユンヨ][4D:ラリルレロ][DEL]\",\n      \"[LOCK][LANGS][4D:ワヲ゚ー][SPACE][][SYM:。][ENTER]\"\n    ],\n    \"altGr\": [\n      \"、、『』「」【】《》｟｠〜＿\",\n      \"１２３４５６７８９０\",\n      \"＊＃＠＋－＝〽﹏‥\",\n      \"[LOCK]゠ゝゞ[SPACE]・ヽヾ[ENTER]\"\n    ]\n  }\n}");
                } else if (this.ul[0] >= DIY_) {
                    ldiy();
                } else if (M.lc.l(X.zh_ZY) || M.lc.l(X.zh_zy)) {
                    p("{\n\"title\":\"PC\",\n\"onScreen\":{\n\"main\":[\n\"ㄅㄉˇˋㄓˊ˙ㄚㄞㄢ\",\n\"ㄆㄊㄍㄐㄔㄗㄧㄛㄟㄣ\",\n\"ㄇㄋㄎㄑㄕㄘㄨㄜㄠㄤ\",\n\"ㄈㄌㄏㄒㄖㄙㄩㄝㄡㄥ\",\n\"[TOOL][123:ㄦ][ALTGR:，][SPACE][][SYM:。][DEL][ENTER]\"\n],\n\n\"sym\":[\n\"£￥€$％＾&＊（）№÷√〘〙\",\n\"～『』｛｝＼＿-＝｜＋§「」\",\n\"@［］#±／÷'＂、《》〔〕—\",\n\"…＜＞！；：？〈〉〖〗【】.,\",\n\"[TOOL][123:、][ALTGR:，][SPACE][][SYM:。][DEL][ENTER]\"\n]\n}\n}");
                    this.rk = true;
                } else if (!M.lc.l(X.zh_ZM)) {
                    p("1234567890\nqwertyuiop\nasdfghjkl\nzxcvbnm\n!@#$%^&*()\nQWERTYUIOP\nASDFGHJKL\nZXCVBNM\n£¥€$₹^&*()№√÷\n~`{}%_-=|+§∷‡\n@[]#/\\'\"«»—‐–\n…<>!;:?‹›±.,\nˉˋˇ´¨˙˚¸﹐˛˘˜ˆ\n―∑éə®†Ωœøπ•·¡\næß∂ðƒ©ªº∆≠℥∞¿\nʒΩ≈çþ∫ŋµ≤≥°");
                    ullc();
                } else {
                    p("ㄅㄉ˪ˋ˫ˊ˙ㄚㄞㄢ\nㄆㄊㄍㄐㄔㄗㄧㄛㄣ\nㄇㄋㄎㄑㄕㄘㄨㄜㄠㄤ\nㄈㄌㄏㄒㄖㄙㄩㄝㄥ\nㆠㄪ ˈ   ㆩㆮ \nㆴㆵㆣㆢ ㆡㆪㆧㆦ\nㆬㄬㆶ  ㆨㆫ ㆯ\n  ㆷ   ㆤㆥ \n£¥€$%^&*()№\n~ˋ{}\\_-=|+«»\n[]@#±/÷'\"‹›.\n…<>!;:?,।§\n1234567890\nqwertyuiop\nasdfghjkl'\nzxcvbnm÷");
                    this.rk = true;
                }
                break;
        }
        if (M.lc.l(X.zh_ZY) || M.lc.l(X.zh_zy)) {
            s = sZy;
            ua(3, 4, ZHP);
        } else {
            int i = this.ul[0];
            if (i != 0 && i != DIY123) {
                ua(3, 4, "\n１２３４５６７８９０＿\n『』「」【】《》｟｠、〜\n＊＃＠＋－＝〽﹏‥・");
            }
        }
        int length = this.r[0][0].length;
    }

    public boolean brm2() {
        return hw() || this.cl == "{\n\"title\":\"PC\",\n\"onScreen\":{\n\"main\":[\n\"ㄅㄉˇˋㄓˊ˙ㄚㄞㄢ\",\n\"ㄆㄊㄍㄐㄔㄗㄧㄛㄟㄣ\",\n\"ㄇㄋㄎㄑㄕㄘㄨㄜㄠㄤ\",\n\"ㄈㄌㄏㄒㄖㄙㄩㄝㄡㄥ\",\n\"[TOOL][123:ㄦ][ALTGR:，][SPACE][][SYM:。][DEL][ENTER]\"\n],\n\n\"sym\":[\n\"£￥€$％＾&＊（）№÷√〘〙\",\n\"～『』｛｝＼＿-＝｜＋§「」\",\n\"@［］#±／÷'＂、《》〔〕—\",\n\"…＜＞！；：？〈〉〖〗【】.,\",\n\"[TOOL][123:、][ALTGR:，][SPACE][][SYM:。][DEL][ENTER]\"\n]\n}\n}";
    }

    protected void cd() {
        M.v.ad("Remove all DIY layouts?", M.i.gs(android.R.string.ok), M.i.gs(android.R.string.cancel), null, null, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.L.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (i != -1) {
                    return;
                }
                for (int i2 = 0; i2 < L.this.dl.length; i2++) {
                    S s2 = S.s;
                    L l = L.this;
                    s2.s(l.snd(l.dl[i2]), (String) null);
                    L.this.dl[i2] = null;
                }
                L.this.apd(null);
            }
        }, null);
    }

    byte co(int i, int i2, int i3) {
        try {
            return this.co[this.js.cvt(i)][i2][i3];
        } catch (Throwable unused) {
            return (byte) 2;
        }
    }

    protected void cp(String str) {
        ((ClipboardManager) M.i.getSystemService(CLIPBOARD_SERVICE)).setText(str);
    }

    public boolean diy123d() {
        int i = this.ul[0];
        return i >= DIY_ && this.ddiy123.indexOf(snd(this.dl[i - DIY_])) != -1;
    }

    protected void diys(final int i) {
        try {
            final String str = this.dl[i];
            M.v.md(str, M.i.getResources().getStringArray(R.array.diy), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.L.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    if (i2 == 0) {
                        String strG = S.s.g(L.this.snd(str), M.N);
                        if (!strG.contains("onScreen")) {
                            strG = "OK_Layout_Begin\nName:" + str + L.DIYD + strG + "\nOK_Layout_End\n";
                        }
                        M.le(strG);
                        return;
                    }
                    if (i2 == 1) {
                        String strG2 = S.s.g(L.this.snd(str), M.N);
                        if (!strG2.contains("onScreen")) {
                            strG2 = "OK_Layout_Begin\nName:" + str + L.DIYD + strG2 + "\nOK_Layout_End\n";
                        }
                        L.this.cp(strG2);
                        return;
                    }
                    if (i2 == 2) {
                        L.this.rmv(i, str);
                        L.this.pcd();
                    } else if (i2 == 3) {
                        L.this.rmv(i, str);
                    } else {
                        if (i2 != 4) {
                            return;
                        }
                        L.this.snl(i + L.DIY_);
                    }
                }
            });
        } catch (Throwable unused) {
        }
    }

    String[] edp(String str) {
        return rpc(mg(str)).split(DIYD);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:56:0x00cd  */
    public String f8s(char c) {
        String strDn;
        Typeface typeface = M.v.sf;
        if (c == 63522) {
            strDn = "⎵";
        } else if (c == 63546) {
            strDn = "☺";
        } else if (c == 63565) {
            strDn = "[◀]";
        } else if (c != 63641 && c != 63581) {
            switch (c) {
                case 63503:
                    strDn = "⭲";
                    break;
                case 63504:
                    strDn = "\ue089";
                    break;
                case 63505:
                    strDn = "\ue08a";
                    break;
                case 63506:
                    strDn = "⏫";
                    break;
                case 63507:
                    strDn = "⏬";
                    break;
                default:
                    switch (c) {
                        case 63513:
                            strDn = "⌦";
                            break;
                        case 63514:
                            strDn = "⎘";
                            break;
                        case 63515:
                            strDn = "⎗";
                            break;
                        case 63516:
                            strDn = "✂";
                            break;
                        case 63517:
                            strDn = "\ue08b";
                            break;
                        case 63518:
                            strDn = icSHF;
                            break;
                        case 63519:
                            strDn = "↵";
                            break;
                        case 63520:
                            strDn = "⍇";
                            break;
                        default:
                            switch (c) {
                                case 63524:
                                    strDn = "\ue090";
                                    break;
                                case 63525:
                                    strDn = "⌫";
                                    break;
                                default:
                                    switch (c) {
                                        case 63530:
                                            strDn = "\ue08f";
                                            break;
                                        case 63531:
                                            strDn = "\ue08c";
                                            break;
                                        case 63532:
                                            strDn = "⮪";
                                            break;
                                        case 63533:
                                            strDn = "⮫";
                                            break;
                                        case 63534:
                                            strDn = "⎗";
                                            break;
                                        case 63535:
                                            strDn = "\ue115";
                                            break;
                                        case 63536:
                                            strDn = "\ue11a";
                                            break;
                                        case 63537:
                                            strDn = "◀";
                                            break;
                                        case 63538:
                                            strDn = "▶";
                                            break;
                                        case 63539:
                                            strDn = "▲";
                                            break;
                                        case 63540:
                                            strDn = "▼";
                                            break;
                                        case 63541:
                                            strDn = "\ue08e";
                                            break;
                                        default:
                                            switch (c) {
                                                case 63552:
                                                    strDn = M.k.gt[1];
                                                    break;
                                                case 63553:
                                                    strDn = M.k.gt[0];
                                                    break;
                                                case 63554:
                                                    strDn = M.k.gt[2];
                                                    break;
                                                case 63555:
                                                    strDn = M.lc.dn();
                                                    break;
                                                case 63556:
                                                    strDn = "✔\u200c";
                                                    break;
                                                case 63557:
                                                    strDn = "im→I'm";
                                                    break;
                                                case 63558:
                                                    strDn = "a→A";
                                                    break;
                                                case 63559:
                                                    strDn = "[x .]→[x. ]";
                                                    break;
                                                case 63560:
                                                    strDn = "[x]→[x ]";
                                                    break;
                                                case 63561:
                                                    strDn = "|▶|";
                                                    break;
                                                case 63562:
                                                    strDn = "|◀|";
                                                    break;
                                                default:
                                                    switch (c) {
                                                        case 63575:
                                                            strDn = "✓";
                                                            break;
                                                        case 63576:
                                                            strDn = "•";
                                                            break;
                                                        default:
                                                            switch (c) {
                                                                case 63580:
                                                                    strDn = "\ue097";
                                                                    break;
                                                                case 63581:
                                                                    strDn = "⏱";
                                                                    break;
                                                                default:
                                                                    typeface = Typeface.DEFAULT;
                                                                    int i = c - UR.cf8;
                                                                    String[] strArr = f8;
                                                                    strDn = i >= strArr.length ? "err" : strArr[i];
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
                    break;
            }
        } else {
            strDn = "\ue11b";
        }
        V.p.setTypeface(typeface);
        return strDn;
    }

    public String f9(char c) {
        String[] strArr = this.f9;
        return strArr == null ? "?" : strArr[c - UR.cf9];
    }

    char g(int i, int i2, int i3) {
        boolean z = false;
        if (this.zy2 && this.zt == 90 && M.w.i > 0 && M.w.lc() > 12288) {
            if (i == 0) {
                i = 1;
            } else if (i == 1) {
                i = 0;
            }
        }
        if (M.k.au && i2 == 0 && i == 1) {
            z = true;
        }
        return g(i, i2, i3, z);
    }

    char g(int i, int i2, int i3, boolean z) {
        return CalcEngine.overrideCalcKey(this, i, i2, i3, this.r1 != null ? g1(i, i2, i3) : g0(i, i2, i3, z));
    }

    public String g(char c) {
        int i = c >> '\b';
        if (i == 228) {
            return gFn(c);
        }
        if (i == 231) {
            return gEd(c);
        }
        switch (i) {
            case 245:
                return gALt(c);
            case 246:
                return gSym(c);
            case 247:
                return g123(c);
            default:
                return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x000d A[Catch: all -> 0x0009, TryCatch #0 {all -> 0x0009, blocks: (B:4:0x0003, B:10:0x000d, B:12:0x0014, B:14:0x0019, B:16:0x001e, B:18:0x0022, B:20:0x002c), top: B:24:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:12:0x0014 A[Catch: all -> 0x0009, TryCatch #0 {all -> 0x0009, blocks: (B:4:0x0003, B:10:0x000d, B:12:0x0014, B:14:0x0019, B:16:0x001e, B:18:0x0022, B:20:0x002c), top: B:24:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:14:0x0019 A[Catch: all -> 0x0009, TryCatch #0 {all -> 0x0009, blocks: (B:4:0x0003, B:10:0x000d, B:12:0x0014, B:14:0x0019, B:16:0x001e, B:18:0x0022, B:20:0x002c), top: B:24:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:16:0x001e A[Catch: all -> 0x0009, TryCatch #0 {all -> 0x0009, blocks: (B:4:0x0003, B:10:0x000d, B:12:0x0014, B:14:0x0019, B:16:0x001e, B:18:0x0022, B:20:0x002c), top: B:24:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:18:0x0022 A[Catch: all -> 0x0009, TryCatch #0 {all -> 0x0009, blocks: (B:4:0x0003, B:10:0x000d, B:12:0x0014, B:14:0x0019, B:16:0x001e, B:18:0x0022, B:20:0x002c), top: B:24:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:20:0x002c A[Catch: all -> 0x0009, TRY_LEAVE, TryCatch #0 {all -> 0x0009, blocks: (B:4:0x0003, B:10:0x000d, B:12:0x0014, B:14:0x0019, B:16:0x001e, B:18:0x0022, B:20:0x002c), top: B:24:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:25:? A[RETURN, SYNTHETIC] */
    char g0(int i, int i2, int i3, boolean z) {
        char[][] cArr;
        char[] cArr2;
        int length;
        char[] cArr3;
        int i4;
        char c;
        if (z) {
            try {
                if (this.aue) {
                    i = 0;
                }
                if (i2 >= 0) {
                    cArr = this.r[i];
                    if (i2 < cArr.length) {
                        cArr2 = cArr[i2];
                        length = cArr2.length;
                        if (i3 < length) {
                            c = cArr2[i3];
                            if (c == 1) {
                                return cArr2[i3 - c];
                            }
                            return c;
                        }
                        cArr3 = this.rx[i][i2];
                        i4 = i3 - length;
                        if (i4 < cArr3.length) {
                            return cArr3[i4];
                        }
                    }
                }
            } catch (Throwable th) {
                M.err(th);
            }
        } else if (i2 >= 0) {
            cArr = this.r[i];
            if (i2 < cArr.length) {
                cArr2 = cArr[i2];
                length = cArr2.length;
                if (i3 < length) {
                    c = cArr2[i3];
                    if (c == 1) {
                        return cArr2[i3 - c];
                    }
                    return c;
                }
                cArr3 = this.rx[i][i2];
                i4 = i3 - length;
                if (i4 < cArr3.length) {
                    return cArr3[i4];
                }
            }
        }
        return (char) 0;
    }

    String g123(char c) {
        return this.al123.get(c - UR.cs0);
    }

    char[] g14(char c) {
        return this.al14.get(c - UR.c14);
    }

    char[] g32(char c) {
        return this.al32.get(c - UR.c32);
    }

    char[] g4d(char c) {
        return this.al4d.get(c - UR.c4d);
    }

    String gALt(char c) {
        return this.alalt.get(c - UR.cs2);
    }

    String gEd(char c) {
        return this.aled.get(c - UR.ced);
    }

    String gFn(char c) {
        return this.alfn.get(c - UR.cfn);
    }

    String gSym(char c) {
        return this.alsym.get(c - UR.cs1);
    }

    char[] gemj(char c) {
        return this.alemj.get(c - UR.cemj);
    }

    public char getOrAddEmj20() {
        ArrayList<char[]> arrayList = this.alemj;
        if (arrayList == null) {
            return '#';
        }
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            char[] cArr = arrayList.get(i);
            if (cArr != null && cArr.length == 3 && cArr[0] == 233 && cArr[1] == '2' && cArr[2] == '0') {
                return (char) (59648 + i);
            }
        }
        arrayList.add(new char[]{233, '2', '0'});
        return (char) (59648 + size);
    }

    char[] glg(char c) {
        return this.allg.get(c - UR.clg);
    }

    char[] glo(char c) {
        return this.allo.get(c - UR.clo);
    }

    String gmc(char c) {
        return I.dtr(this.almc.get(c - UR.cmc)).toString();
    }

    String gmc2(char c) {
        return this.almc2.get(c - UR.cmc);
    }

    char[] gmt(char c) {
        return this.almt.get(c - UR.cmt);
    }

    String gsc(char c) {
        return this.alsc.get(c - UR.csc);
    }

    String gsc2(char c) {
        return this.alsc2.get(c - UR.csc);
    }

    String gtr(char c) {
        return this.altr.get(c - 58112);
    }

    void gu(int i, int i2) {
        char[][] cArr = this.r[i];
        for (int i3 = 0; i3 < cArr.length; i3++) {
            char[] cArr2 = cArr[i3];
            for (int i4 = 0; i4 < cArr2.length; i4++) {
                this.r[i2][i3][i4] = Character.toUpperCase(cArr2[i4]);
            }
        }
    }

    char[] gxk(char c) {
        return this.alxk.get(c - UR.cxk);
    }

    boolean hw() {
        return this.hw;
    }

    public void ie() {
        if (this.e == null) {
            this.e = new E();
        }
    }

    boolean ja() {
        return s == sJa;
    }

    public boolean koF() {
        return this.ul[0] == 1;
    }

    public boolean koN() {
        return false;
    }

    public boolean koT() {
        String str;
        return M.lc.l(X.ko) || (str = this.cl) == "{\n  \"title\": \"천지인\",\n  \"onScreen\": {\n    \"main\": [\n      \"[ALTGR:?][4D:ㅣ][4D:ㆍ][4D:ㅡ][SYM:.]\",\n      \"[LEFT][4D:ㄱㅋㄲ][4D:ㄴㄹ][4D:ㄷㅌㄸ][RIGHT]\",\n      \"[SHIFT][4D:ㅂㅍㅃ][4D:ㅅㅎㅆ][4D:ㅈㅊㅉ][DEL]\",\n      \"[TOOL][123:,][4D:ㅇㅁ][SPACE][ENTER]\"\n    ],\"prediction\":{\"MT\":true}\n  }\n}" || str == "{\n  \"title\": \"4-D\",\n  \"onScreen\": {\n    \"main\": [\n      \"[123:ー][4D:あいうえお][4D:かきくけこ][4D:さしすせそ][123:小]\",\n      \"[LEFT][4D:たちつてと][4D:なにぬねの][4D:はひふへほ][RIGHT]\",\n      \"[SHIFT][4D:まみむめも][4D:やぃゆんよ][4D:らりるれろ][DEL]\",\n      \"[TOOL][ALTGR:、][4D:わをんー][SPACE][SYM:。][ENTER]\"\n    ],\n    \"shifted\": [\n      \"[123:ー][4D:アイウエオ][4D:カキクケコ][4D:サシスセソ][123:小]\",\n      \"[LEFT][4D:タチツテト][4D:ナニヌネノ][4D:ハヒフヘホ][RIGHT]\",\n      \"[SHIFT][4D:マミムメモ][4D:ヤィユンヨ][4D:ラリルレロ][DEL]\",\n      \"[LOCK][ALTGR:、][4D:ワヲ゚ー][SPACE][SYM:。][ENTER]\"\n    ],\n    \"altGr\": [\n      \"、、『』「」【】《》｟｠〜＿\",\n      \"１２３４５６７８９０\",\n      \"＊＃＠＋－＝〽﹏‥\",\n      \"[LOCK]゠ゝゞ[SPACE]・ヽヾ[ENTER]\"\n    ]\n  }\n}";
    }

    void ls() {
        this.ddiy123 = S.s.g(DIY123D, snd1());
        String strG = S.s.g(sdl(), (String) null);
        if (strG == null) {
            String strG2 = S.s.g(snd("diy"), (String) null);
            this.diy = strG2;
            if (strG2 != null) {
                strG = "diy";
            }
            String strG3 = S.s.g(snd1(), (String) null);
            this.diy = strG3;
            if (strG3 != null) {
                strG = strG + "\ndiy123";
            }
        }
        if (strG != null) {
            this.dl = strG.split(DIYD);
        } else {
            this.dl = this.dle;
        }
        long jG = S.s.g(snl(), -1L);
        int length = this.ul.length;
        if (jG != -1) {
            while (true) {
                int i = length - 1;
                if (length <= 0) {
                    break;
                }
                int[] iArr = this.ul;
                int i2 = (int) (255 & jG);
                iArr[i] = i2;
                if (i2 == 0) {
                    iArr[i] = DIY_;
                }
                jG >>= 8;
                length = i;
            }
        } else {
            int[] iArrUlo = ulo();
            System.arraycopy(iArrUlo, 0, this.ul, 0, iArrUlo.length);
        }
        S.s.ed.commit();
    }

    void m() {
        rbl();
        final int length = this.dl.length;
        final ArrayList arrayList = new ArrayList(s.length + length);
        for (String str : this.dl) {
            arrayList.add(str);
        }
        if (length > 0) {
            arrayList.add("[ Clear ]");
        }
        for (CharSequence charSequence : s) {
            arrayList.add(charSequence);
        }
        M.v.md(null, (CharSequence[]) arrayList.toArray(new CharSequence[arrayList.size()]), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.L.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
                int i2 = i + 1;
                int i3 = length;
                if (i < i3) {
                    L.this.diys(i);
                    return;
                }
                if (i3 > 0) {
                    i2 = i - i3;
                }
                if (i2 == 0) {
                    L.this.cd();
                } else if (i2 == 1) {
                    L.this.d();
                } else {
                    L.this.snl(i2 - 1);
                }
            }
        });
    }

    public String nm(int i) {
        int[] iArr = this.ul;
        if (i < iArr.length) {
            return nm2(iArr[i]);
        }
        return null;
    }

    public String nm2(int i) {
        try {
            CharSequence[] charSequenceArr = s;
            return (String) (i < charSequenceArr.length ? charSequenceArr[i] : this.dl[i - 100]);
        } catch (Throwable unused) {
            return "--";
        }
    }

    public boolean nmt() {
        String str = this.cl;
        return str == "{\n  \"title\": \"나랏글\",\n  \"onScreen\": {\n    \"main\": [\n      \"[4D:+][4D:ㄱ'1\\\"?][4D:ㄴ{2};][4D:ㅏ-3&_][4D:-]\",\n      \"[LEFT][4D:ㄹ^4#$][4D:ㅁ(5):][4D:ㅗ 6 +][RIGHT]\",\n      \"[UP][4D:ㅅ?7!@][4D:ㅇ\\\\8/%][4D:ㅣ*9|~][DOWN]\",\n      \"[SHIFT][4D:̂][4D:ㅡ<0>!][4D:́][DEL]\",\n      \"[TOOL][123:,][SPACE][][SYM:.][ENTER]\"\n],\"prediction\":{\"NRG\":true}\n}\n}" || str == "{\n  \"title\": \"4-D\",\n  \"onScreen\": {\n    \"main\": [\n      \"[UP][4D:ㄱㅋㄺㄳㄲ][4D:ㄴㅌㄷㄶㄸ][4D:ㅣㅕㅛㅑㅠ][DOWN]\",\n      \"[LEFT][4D:ㄹㄻㄾㄿㄼ][4D:ㅁㅍㅂㅄㅃ][4D:ㆍㅓㅗㅏㅜ][RIGHT]\",\n      \"[SHIFT][4D:ㅅㅈㅊㅉㅆ][4D:ㅇㅎㅎㅀㄶ][4D:ㅡㅐㅔㅒㅖ][DEL]\",\n      \"[TOOL][123:,][SPACE][][SYM:.][ENTER]\"\n    ]\n  }\n}";
    }

    public int nr(byte b) {
        char[][] cArr;
        char[][][] cArr2 = this.r1;
        if (cArr2 == null || (cArr = cArr2[this.js.cvt(b)]) == null) {
            return 5;
        }
        return cArr.length;
    }

    public void olc() {
        M.i.npc = 0;
        M.c.zhnw = null;
        ls();
        ul();
        M.i.ld();
        M.i.p();
        M.i.us();
    }

    /* JADX WARN: Code duplicated, block: B:33:0x00a7  */
    void p(String str) {
        int iIndexOf;
        String str2 = (str == null || str.length() == 0) ? "{\"title\":\"G'Okeyboard\",\"onScreen\":{\"main\":[\"[LEFT]1234567890[RIGHT]\",\"qwertyuiop\",\"asdfghjkl\",\"[SHIFT]zxcvbnm[DEL]\",\"[TOOL][ALTGR:,][MC:[CTRL]:⌨][SPACE][][][][SYM:.][ENTER]\"],\"sym\":[\"£¥€$%^&*()№÷√\",\"~`{}\\\\_-=|+§∷†\",\"@[]#±/÷'\\\"«»—‡\",\"…<>!;:?‹›.,\",\"[LOCK][EMJ:00] [SPACE][][][SYM:.][DEL][ENTER]\"],\"altGr\":[\"\\\"¯`ˇ´¨˙˚¸﹐˛˘˜ˆ\",\"éəΩœøπæßð\",\"ƒªºĸʒçþŋµ\",\"×―∑®†•·∂©\",\"∆≠∞≈∫≤≥™℠\",\"[LOCK][SHIFT][ALTGR:,][SPACE][][][SYM:.][DEL][ENTER]\"],\"num\":[\"[LEFT] [PASTE][ALL][COPY] [RIGHT]\",\"√=123/[Del]\",\"-*456#(\",\"%+789±)\",\"[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]\"],\"shifted\":[\"[LEFT]1234567890[RIGHT]\",\"QWERTYUIOP\",\"ASDFGHJKL\",\"[SHIFT]ZXCVBNM[DEL]\",\"[TOOL][ALTGR:,][123][SPACE][][][][SYM:.][ENTER]\"]}}" : str;
        this.cl = str2;
        if (str2.charAt(0) == '{') {
            this.js.p1(str2, false);
            return;
        }
        String strRs1 = rs1(rs1(rs1(rsk(rsk(rsk(rpc(str2), (char) 58112, "[TR:", this.altr, null, 0), UR.csc, "[APP:", this.alsc, null, 0), UR.cmc, "[MC:", this.almc, null, 0), UR.c4d, "[4D:", this.al4d, null, 0), UR.cxk, "[XK:", this.alxk, null, 0), UR.cmt, "[MT:", this.almt, null, 0);
        M.k.tlo = strRs1.indexOf("BigKey\n") != -1;
        if (!M.k.tlo) {
            boolean z = strRs1.indexOf("DIY123\n") != -1;
            if (!z) {
                if (M.k.tlo) {
                    iIndexOf = 0;
                } else {
                    K k = M.k;
                    boolean z2 = strRs1.indexOf("Type:BigKey\n") != -1;
                    k.tlo = z2;
                    if (z2) {
                        iIndexOf = 12;
                    } else {
                        iIndexOf = 0;
                    }
                }
                if (!z && strRs1.indexOf("Type:123\n") != -1) {
                    iIndexOf += 9;
                }
                if (strRs1.indexOf("Sub:shift\n") != -1) {
                    M.k.sw = true;
                    iIndexOf += 10;
                }
                if (strRs1.indexOf("Sub:ZY2\n") != -1) {
                    M.k.sw = true;
                    this.zy2 = true;
                    iIndexOf += 8;
                }
                if (strRs1.indexOf("Type:Multi-letter\n") != -1) {
                    this.ml = false;
                    iIndexOf += 18;
                }
                int iIndexOf2 = strRs1.indexOf("BottomRow:");
                if (iIndexOf2 != -1) {
                    iIndexOf += strRs1.indexOf(10, iIndexOf2) + 1;
                }
                if (iIndexOf != 0) {
                    strRs1 = strRs1.substring(iIndexOf);
                }
                String[] strArrSplit = strRs1.split(DIYD);
                for (int i = 0; i < strArrSplit.length; i++) {
                    char[][][] cArr = this.r;
                    if (i >= cArr.length * 4) {
                        return;
                    }
                    int i2 = i / 4;
                    int i3 = i % 4;
                    cArr[i2][i3] = (i2 == 1 && strArrSplit[i].length() == 0) ? tu(strArrSplit[i - 4]) : strArrSplit[i].toCharArray();
                    if (i2 == 3) {
                        this.r[4][i3] = tu(strArrSplit[i]);
                    } else if (i2 == 2) {
                        this.r[5][i3] = tu(strArrSplit[i]);
                    } else if (i2 == 0) {
                        this.r[1][i3] = tu(strArrSplit[i]);
                    }
                }
                return;
            }
        }
        M.msg("Sorry, DIY123 is no longer supported");
        this.diy = gt9();
    }

    public void parse(CharSequence charSequence) {
        String strSubstring;
        M.lw = charSequence.toString();
        String[] strArrSplit = charSequence.toString().split("OK_Layout");
        if (strArrSplit.length == 3) {
            String[] strArrSplit2 = strArrSplit[1].split("_Begin");
            if (strArrSplit2.length == 2) {
                String str = strArrSplit2[1];
                this.diy = str;
                String strSubstring2 = this.diy.substring((str.charAt(0) != '\n' ? this.diy.indexOf(10) : 0) + 1);
                this.diy = strSubstring2;
                int iIndexOf = strSubstring2.indexOf(NAME);
                if (iIndexOf == -1) {
                    strSubstring = "DIY-" + (this.dl.length + 1);
                } else {
                    String strSubstring3 = this.diy.substring(iIndexOf + 5);
                    int iIndexOf2 = strSubstring3.indexOf(10);
                    this.diy = strSubstring3.substring(iIndexOf2 + 1);
                    strSubstring = strSubstring3.substring(0, iIndexOf2);
                }
                this.diy = tr(this.diy);
                apd(strSubstring);
                S.s.s(snd(strSubstring), this.diy);
                snl(this.dl.length + 99);
                return;
            }
            M.msg(M.i, "Invalid layout");
        } else {
            if (this.js.p(charSequence.toString(), true)) {
                return;
            }
            String[] strArrSplit3 = charSequence.toString().split("OK_JSON_Layout");
            if (strArrSplit3.length == 3) {
                String[] strArrSplit4 = strArrSplit3[1].split("_Begin");
                if (strArrSplit4.length == 2) {
                    new JSON().p(strArrSplit4[2], true);
                    return;
                }
            }
        }
        s(0);
    }

    protected void pcd() {
        CharSequence text = ((ClipboardManager) M.i.getSystemService(CLIPBOARD_SERVICE)).getText();
        if (text != null) {
            pcd(text, null, M.v.mPv, new AlertDialog.Builder(M.i), null);
        } else {
            M.i.m(M.i.gs(R.string.ntp));
        }
    }

    protected void pcd(final CharSequence charSequence, DialogInterface.OnDismissListener onDismissListener, View view, AlertDialog.Builder builder, final IESet iESet) {
        V v = M.v;
        V.ad(M.i.gs(R.string.utl), M.i.gs(android.R.string.yes), M.i.gs(android.R.string.no), null, charSequence, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.L.5
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                try {
                    IESet iESet2 = iESet;
                    if (iESet2 != null) {
                        iESet2.finish();
                    }
                    if (i != -1) {
                        return;
                    }
                    L.this.parse(charSequence);
                    if (M.i != null) {
                        M.i.tg();
                        M.i.sk();
                    }
                } catch (Throwable th) {
                    M.err(th);
                }
            }
        }, onDismissListener, builder, view);
    }

    protected void rbl() {
        int i = 0;
        while (true) {
            String[] strArr = this.dl;
            if (i >= strArr.length) {
                apd(null);
                return;
            }
            if (strArr[i].trim().length() == 0) {
                S.s.s(snd(this.dl[i]), (String) null);
                this.dl[i] = null;
            }
            i++;
        }
    }

    protected void rmv(int i, String str) {
        this.dl[i] = null;
        S.s.s(snd(str), (String) null);
        apd(null);
    }

    public int rn(int i, int i2) {
        if (M.k.au && this.aue && i2 == 0 && i == 1) {
            i = 0;
        }
        int iRn1 = rn1(i, i2);
        return i <= 1 ? iRn1 + this.rx[i][i2].length : iRn1;
    }

    public int rn1(int i, int i2) {
        if (i == 13) {
            return 4;
        }
        try {
            char[][][] cArr = this.r1;
            return cArr == null ? this.r[i][i2].length : cArr[this.js.cvt(i)][i2].length;
        } catch (Throwable unused) {
            return 0;
        }
    }

    String rpc(String str) {
        String strF8 = f8(str, true);
        M.k.hbs = (strF8.indexOf(63525) == -1 || strF8.indexOf(63518) == -1) ? false : true;
        return runi(rpcf9(strF8).replace("[Sep:]", M.N).replace("[app:", "[APP:").replace("[U+005B]", LB_).replace("[U+005b]", LB_).replace("[U+005D]", RB_).replace("[U+005d]", RB_).replace("[U+003A]", COL_).replace("[U+003a]", COL_));
    }

    void rs() {
        this.almc.clear();
        this.almc2.clear();
        this.alxk.clear();
        this.almt.clear();
        this.al4d.clear();
        this.al32.clear();
        this.al14.clear();
        this.alsym.clear();
        this.al123.clear();
        this.alfn.clear();
        this.aled.clear();
        this.alalt.clear();
        this.allg.clear();
        this.allo.clear();
        this.alemj.clear();
        this.alsc.clear();
        this.alsc2.clear();
        this.altr.clear();
    }

    public void s(int i) {
        ModernKit.onNativeLayoutSelected();
        s(this.ul[i], i);
    }

    public void s(int i, int i2) {
        if (i == 255) {
            return;
        }
        int[] iArr = this.ul;
        System.arraycopy(iArr, 0, iArr, 1, i2);
        this.ul[0] = i;
        ul();
        if (M.sg != null) {
            M.sg.changeParam();
        }
        S.s.s(snl(), tl());
    }

    public void sd123() {
        if (this.ul[0] >= DIY_) {
            S.s.s(DIY123D, snd(this.dl[this.ul[0] - DIY_]));
            M.l.d123 = '3';
            S.s.s("L.d123", "3");
        }
    }

    public void snl(int i) {
        int iF = f(i);
        if (iF == 0) {
            ul();
        } else {
            s(i, iF);
            M.v.iv();
        }
    }

    public boolean t33() {
        return (this.t9 == null || koN()) ? false : true;
    }

    public String t9(int i) {
        String[] strArr = M.k.uc() ? this.t9u : this.t9;
        return strArr[i % strArr.length];
    }

    public boolean t9() {
        return false;
    }

    public CharSequence ts(char c) {
        return (this.f9 == null || c < 63744) ? Character.toString(c) : f9(c);
    }

    void ua(int i, int i2, String str) {
        String[] strArrSplit = str.split(DIYD);
        for (int i3 = 0; i3 < strArrSplit.length; i3++) {
            if (strArrSplit[i3].length() > 0) {
                int i4 = i3 % 4;
                this.r[i][i4] = strArrSplit[i3].toCharArray();
                if (i2 != -1) {
                    this.r[i2][i4] = tu(strArrSplit[i3]);
                }
            }
        }
    }

    public void ul() {
        boolean z;
        rs();
        M.w.t9 = (byte) 0;
        M.k.mt.b = (byte) 0;
        try {
            S.s.l();
            this.hw = false;
            M.k.ra();
            this.r1 = null;
            ll();
            M.k.csr();
            Old.dicParam();
            aue();
            M.lc.cc();
            BinaryDictionary.sf();
            if (this.r[0][0] != es && this.r1 == null) {
                this.sd = (rn(0, 1) >= rn(0, 3) || t9()) ? 3 : 1;
                M.k.skb = M.k.skb1 && !t9();
                int iRn1 = rn1(0, 1);
                if (iRn1 == 0 || iRn1 == rn1(0, 3) || M.k.hbs) {
                    M.k.skb = true;
                    this.sd = -1;
                }
                M.k.sl();
            }
            M.v.update();
            M.i.us();
            S.s.l2();
            if (M.h != null) {
                M.h.zhFlag();
            }
            try {
                z = this.r1 == null;
                if (z) {
                    this.js.rr1();
                }
                this.js.xl();
                this.js.tl();
                if (z) {
                    this.js.cc();
                }
            } catch (Throwable th) {
                th = th;
                S.s.s(snl(), -1L);
                M.l(th);
            }
        } catch (Throwable th2) {
            try {
                th2.printStackTrace();
                snl(1);
                M.lc.cc();
                BinaryDictionary.sf();
                if (this.r[0][0] != es && this.r1 == null) {
                    this.sd = (rn(0, 1) >= rn(0, 3) || t9()) ? 3 : 1;
                    M.k.skb = M.k.skb1 && !t9();
                    int iRn2 = rn1(0, 1);
                    if (iRn2 == 0 || iRn2 == rn1(0, 3) || M.k.hbs) {
                        M.k.skb = true;
                        this.sd = -1;
                    }
                    M.k.sl();
                }
                M.v.update();
                M.i.us();
                S.s.l2();
                if (M.h != null) {
                    M.h.zhFlag();
                }
                try {
                    z = this.r1 == null;
                    if (z) {
                        this.js.rr1();
                    }
                    this.js.xl();
                    this.js.tl();
                    if (z) {
                        this.js.cc();
                    }
                } catch (Throwable th3) {
                    th = th3;
                    S.s.s(snl(), -1L);
                    M.l(th);
                }
            } catch (Throwable th4) {
                M.lc.cc();
                BinaryDictionary.sf();
                if (this.r[0][0] != es && this.r1 == null) {
                    this.sd = (rn(0, 1) >= rn(0, 3) || t9()) ? 3 : 1;
                    M.k.skb = M.k.skb1 && !t9();
                    int iRn3 = rn1(0, 1);
                    if (iRn3 == 0 || iRn3 == rn1(0, 3) || M.k.hbs) {
                        M.k.skb = true;
                        this.sd = -1;
                    }
                    M.k.sl();
                }
                M.v.update();
                M.i.us();
                S.s.l2();
                if (M.h != null) {
                    M.h.zhFlag();
                }
                try {
                    z = this.r1 == null;
                    if (z) {
                        this.js.rr1();
                    }
                    this.js.xl();
                    this.js.tl();
                    if (z) {
                        this.js.cc();
                    }
                } catch (Throwable th5) {
                    S.s.s(snl(), -1L);
                    M.l(th5);
                }
                M.k.d1.rs1();
                M.k.ra();
                throw th4;
            }
        }
        M.k.d1.rs1();
        M.k.ra();
        ModernKit.onLayoutLoaded();
    }

    void un(String str) {
        if (this.ul[0] < DIY_) {
            this.r[0][0] = str.toCharArray();
            this.r[1][0] = tu(str);
        }
    }

    void ur(String str, int i, int i2) {
        this.r[i][i2] = str.toCharArray();
    }

    void xk(int i, int i2, char[][][] cArr) {
        int i3 = 0;
        while (true) {
            char[][] cArr2 = cArr[0];
            if (i3 >= cArr2.length) {
                return;
            }
            int i4 = i3 + 1;
            int i5 = i4 % 4;
            char[][][] cArr3 = this.rx;
            cArr3[i][i5] = cArr2[i3];
            if (i2 != -1) {
                cArr3[i2][i5] = cArr.length == 2 ? cArr[1][i3] : cArr[0][i3];
            }
            i3 = i4;
        }
    }

    void xkc() {
        for (int i = 0; i < this.rx.length; i++) {
            int i2 = 0;
            while (true) {
                char[][] cArr = this.rx[i];
                if (i2 < cArr.length) {
                    cArr[i2] = es;
                    i2++;
                }
            }
        }
    }

    public boolean zy() {
        return this.t9 == null && M.lc.l(X.zh_ZY);
    }
}
