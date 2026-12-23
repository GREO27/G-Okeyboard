package kl.ime.oh;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Vibrator;
import android.preference.PreferenceManager;
import android.provider.MediaStore;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public class S {
    static final String ABC2 = "K.2abc";
    static final String AT = "gmail.com\nyahoo.com\nhotmail.com";
    static final String CALC = "I.calc";
    static final String D123 = "L.d123";
    static final String ED = "[W.LEFT][REDO][ã→a][UNDO][W.RIGHT]\n[TRANSLATE][PASTE][UP][COPY][CUT]\n[TAB][LEFT][ALL][RIGHT][WDEL]\n[SHIFT][HOME][DOWN][END][DEL]\n[LOCK][PGUP][SPACE][PGDN][ENTER]";
    static final String F123 = "L.t9b";
    static final String GS = "I.gs";
    public static final String IAA = "I.aA";
    static final String IAC = "I.ac";
    static final String IAP = "I.AP";
    static final String IAPFR = "I.APFR";
    static final String ICC = "I.cc";
    static final String IP = "I.P";
    static final String IPS = "I.ps";
    static final String ISAS = "I.sw";
    static final String ISBS = "I.isbs";
    static final String ITLX = "I.TLX";
    static final String IVNI = "I.VNI";
    static final String KMT = "K.MT";
    private static final String KOH = "koh";
    static final String L123 = "L.123";
    static final String L123D = "=123/[4D:$    £¥€₹][Del]\n*456#[4D:%     ‰ ‱](\n+789[4D:- [MC:am] [MC:pm]][4D::    @℉;℃])\n[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]";
    static final String LED = "L.ed1";
    static final String LEMJ = "L.emj";
    static final String LEMJD = "[EMJ:36][EMJ:01][EMJ:02][EMJ:03][EMJ:04][EMJ:05][EMJ:06][EMJ:07][EMJ:08]\n[EMJ:09][EMJ:10][EMJ:11][EMJ:12][EMJ:13][EMJ:14][EMJ:15][EMJ:16][EMJ:17]\n[EMJ:18][EMJ:19][EMJ:20][EMJ:21][EMJ:22][EMJ:23][EMJ:24][EMJ:25][EMJ:26]\n[EMJ:27][EMJ:28][EMJ:29][EMJ:30][EMJ:31][EMJ:32][EMJ:33][EMJ:34][EMJ:35]\n[LOCK][EMJ:00][SPACE][][DEL][ENTER]";
    static final String LFN = "L.FN";
    static final String LFND = "[ESC][F1][F2][F3][INFO][APP:com.android.settings]\n[TAB][F4][F5][F6][MC:[CTRL]c:^C][MC:{{dd MMMM yyyy}} :date]\n[CAPS][F7][F8][F9][SYSRQ][MC:{{HH.mm}} :time]\n[INSERT][F10][F11][F12][SCRLCK][MC:find -iname :find]\n[Lock][CTRL][SPACE][ALT][NUMLCK][ENTER]";
    static final String LLANG = "L.lang";
    static final String LLANGD = "[LANGS][IME][LAYOUTS]\n[LANG:04][LANG:en][LAYOUT:04]\n[LANG:03][LANG:06][LAYOUT:03]\n[LANG:02][LANG:05][LAYOUT:02]\n[LANG:01][LANG:00][LAYOUT:01]";
    static final String MDFR = "MDFR";
    static final String MDFRD = "v+´=ǘ\n:+.=😶\ne+˜=ẽ\ny+˜=ỹ";
    private static final String MYZW = "myzw";
    static final String NWP = "I.nwp";
    static final String SS1 = "K.ss1";
    public static final String WPU = "S.WPU";
    private static final String ZHCJ = "Zh.cj";
    private static final String ZHHZ = "Zh.hz";
    private static final String ZHJL = "Zh.jl";
    private static final String ZHJT = "Zh.jt";
    static final String ZHMH = "Zh.mh";
    static final String ZHMH2 = "Zh.mh2";
    static final String ZHMH3 = "Zh.mh3";
    static final String ZHMH4 = "Zh.mh4";
    protected static final String awd = "I.awd";
    private static final String kmj = "<(`^´)>\n(๑•́ ₃ •̀๑)\n(ง°▼°)ง\n(っ´▽`)っ ♥\n(´︶`)\nㄟ(ツ)ㄏ\n(´◉◉`;)\n｡･ﾟﾟ･(>д<)･ﾟﾟ･｡\n╭(╯^╰)╮\n(✳¯︶¯✳)\n(◑︿◐)\n\n(〜￣▽￣)〜\n【><。】 \n┏(＾0＾)┛\n┗(＾0＾)┓\nヽ( ｀0´)ﾉ \nｏ( ><)o \no(-`д´- ｡) \no(；△；)o\no(>< )o \ns(・｀ヘ´・;)ゞ \n(ノ￣ー￣)ノ\n＼(＠O＠)／ \n＼(｀0´)／ \n＼(`O´θ／ \n▽･ｪ･▽\nθ＼(；￢_￢) \nΣ(-`Д´-ﾉ；)ﾉ \nΣ(▼□▼メ) \nヘ(￣ω￣ヘ)\n凸(-0-メ) \n凸(｀⌒´メ)凸 \n凸(｀△´＋）\n凸(｀0´)凸 \n凸(⊙▂⊙✖ )\n(⌒.−)＝★\n（⌒▽⌒）\n(T.T)\n(╥_╥)\n（▼へ▼メ） \n(▼皿▼#) \n(●ω<)\nಠ_ಠ\n(╯°□°)╯︵ ┻━┻\nಥ_ಥ\n(✌ﾟ∀ﾟ)👉\n۞_۞\n(◣_◢)\nఠ_ఠ\n(Ꙭ)\nt(-.-t)\n✧ *:･ﾟ(☻ᴥ☻)*:･ﾟ✧";
    public static S s;
    String[] DEDIT;
    String[] DEMJ;
    String[] DFN;
    String[] DLANG;
    String[] DNUM;
    public boolean agk;
    String[] at;
    protected Bitmap bm;
    String[] dm;
    Mdr mdr;
    String ool;
    boolean pk;
    public boolean pp;
    boolean rk;
    boolean sh;
    public float snd;
    public SharedPreferences sp;
    boolean t9;
    boolean tk;
    boolean tl;
    private Vibrator v;
    public long vb;
    boolean vk = true;
    public boolean ac = true;
    public int lk = 204;
    public SharedPreferences.Editor ed = spe();

    public S(Context context) {
        this.sp = PreferenceManager.getDefaultSharedPreferences(context);
    }

    private static void ap(StringBuilder sb, String str) {
        sb.append(str.replace("\n", " "));
        sb.append("\n");
    }

    static void bdb(Throwable th) {
        th.printStackTrace();
        M.msg(M.i, th.getMessage());
    }

    private int g(String str, int i, int i2, int i3) {
        boolean z;
        boolean z2 = true;
        try {
            i = Integer.valueOf(this.sp.getString(str, M.N)).intValue();
            z = false;
        } catch (Throwable unused) {
            z = true;
        }
        if (i < i2) {
            z = true;
        } else {
            i2 = i;
        }
        if (i2 <= i3) {
            i3 = i2;
            z2 = z;
        }
        if (z2) {
            this.ed.putString(str, Integer.toString(i3));
        }
        return i3;
    }

    private int i(String str) {
        if (str != null && str.length() > 0) {
            char cCharAt = str.charAt(0);
            if (cCharAt == 'F') {
                return 3;
            }
            if (cCharAt == 'H' || cCharAt == 'T') {
                return 1;
            }
            if (cCharAt == 'V') {
                return 2;
            }
        }
        try {
            return Integer.parseInt(str);
        } catch (Throwable unused) {
            return 0;
        }
    }

    public static void init(Context context) {
        if (s == null) {
            s = new S(context);
        }
    }

    public long g(String str, long j) {
        return this.sp.getLong(str, j);
    }

    String g(String str) {
        return this.sp.getString(str, null);
    }

    String g(String str, String str2) {
        String string = this.sp.getString(str, M.N);
        if (string.length() != 0) {
            return string;
        }
        if (str2 == null) {
            return str2;
        }
        this.ed.putString(str, str2);
        return str2;
    }

    boolean g(String str, boolean z) {
        boolean z2 = this.sp.getBoolean(str, z);
        this.ed.putBoolean(str, z2);
        return z2;
    }

    String g1(String str, String str2) {
        String string = this.sp.getString(str, null);
        if (string != null) {
            return string;
        }
        if (str2 == null) {
            return str2;
        }
        this.ed.putString(str, str2);
        return str2;
    }

    String gsd() {
        return g("C.p", "[SEARCH]\n?\n!\n:\n;\n'…'\n\"…\"\n(…)\n{…}\n¡…!\n¿…?\n<!--…-->\n[U+…]\n[…]\n‹…›\n«…»\n‚…’\n„…”\n♪…♪\n*…*\n-…-\n_…_\n‘…’\n“…”\n[INFO]\nDate:{{MMM dd, yyyy}}\nTime:{{HH.mm}}\n[COPY]\n[PASTE]\n★\n※\n™\n♥\n☺\n:)\n🙈🙉🙊\n❥\n『…』\n「…」\n【…】\n《…》\n❛…❜\n❝…❞\n[MC:[CTRL]z:undo]\n[MC:[SHIFT][CTRL]z:redo]\n〖…〗\n〘…〙\n〔…〕\n、\nD๑พทℓ๑α∂ Mบℓтïℓïทg👍OKεγв๑αя∂ https://play.google.com/store/apps/details?id=kl.ime.oh ⇦ԅ(ˆ。ˆԅ) 🆒🆕\u200c🐌🐚🇴\u200c🇰\u200c🇪\u200c🇾\u200c🇧\u200c🇴\u200c🇦\u200c🇷\u200c🇩🐞🐙🆓🆗 #Multiling #OKeyboard #Android\n•.¸¸.•♥•.¸¸.•♥♥•.¸¸.•♥•.¸¸.•\nø,¸¸,ø¤º°`°º¤\n¤\n˚\n♬…♬\n•\n·\nOKeyboard.M@gmail.com");
    }

    public String kip() {
        return "I.P." + M.lc.ts0();
    }

    public void l() {
        try {
            I.crc = this.sp.getBoolean("I.crc", true);
            Zh.ty = this.sp.getBoolean("Zh.ty", false);
            Zh.jl = this.sp.getBoolean(ZHJL, Zh.jl);
            boolean z = this.sp.getBoolean(ZHJT, false);
            Zh.cjo = this.sp.getInt(ZHCJ, 0);
            Zh.hz = this.sp.getInt(ZHHZ, z ? 2 : 0);
            M.i.zw = this.sp.getBoolean(MYZW, false);
            if (M.i.zw && M.lc.l(X.my)) {
                I i = M.i;
                I i2 = M.i;
                i.lf(I.MY);
            }
            Ko.h = this.sp.getBoolean(KOH, Ko.h);
            M.i.p = M.lc.l(X.vi) || (this.sp.getBoolean(IP, true) && g(kip(), true));
            V v = M.v;
            V.tlx = g(ITLX, true);
            V v2 = M.v;
            V.vni = g(IVNI, true);
            this.sh = g("S.sh", true);
            Zh.sy = g("Zh.sy", true);
            M.i.ihk = !g("I.hok", true);
            M.i.asw = g("I.asw", false);
            M.i.ap = g(IAP, true);
            M.i.apfr = g(IAPFR, false);
            M.i.isas = g(ISAS, true);
            M.i.isbs = !M.i.isas && g(ISBS, false);
            M.k.asw = !M.i.isbs && g("K.asw", false);
            M.k.sc1 = g("K.sc1", true);
            M.k.sc2 = g("K.sc2", false);
            M.k.sc3 = g("K.sc3", false);
            M.k.sm = g(GS, true);
            M.i.vo = g("I.vo", false);
            M.i.gml = g("I.gml", true);
            M.k.gs[0][0] = L.f8(g("K.gs00", "[CURSOR]"));
            M.k.gs[0][1] = L.f8(g("K.gs01", "[SHIFT-X]"));
            M.k.gs[0][2] = L.f8(g("K.gs02", "[RIGHT]"));
            M.k.gs[0][3] = L.f8(g("K.gs03", "[SYM-X]"));
            M.k.gs[1][0] = L.f8(g("K.gs10", "[HOME]"));
            M.k.gs[1][1] = L.f8(g("K.gs11", "[COPY]"));
            M.k.gs[1][2] = L.f8(g("K.gs12", "[END]"));
            M.k.gs[1][3] = L.f8(g("K.gs13", "[PASTE]"));
            M.k.gs[2][0] = L.f8(g("K.gs20", "[LEFT]"));
            M.k.gs[2][1] = L.f8(g("K.gs21", "[UP]"));
            M.k.gs[2][2] = L.f8(g("K.gs22", "[RIGHT]"));
            M.k.gs[2][3] = L.f8(g("K.gs23", "[DOWN]"));
            M.cn = g("CN", M.cn);
            String strG = g(LED, ED);
            if (strG.startsWith("εχ")) {
                strG = ED;
            }
            String strReplace = strG.replace("\nTab[", "\n[TAB][");
            this.ed.putString(LED, strReplace);
            this.DEDIT = M.l.edp(strReplace);
            this.DNUM = M.l.edp(g(L123, L123D));
            this.mdr = new Mdr(g(MDFR, MDFRD));
            this.DFN = M.l.edp(g(LFN, LFND));
            this.DLANG = M.l.edp(g(LLANG, LLANGD));
            this.DEMJ = M.l.edp(g(LEMJ, LEMJD));
            String strG2 = g("I.tr", "[SEARCH]\n[SAVE]\n[COPY]\n[CUT]\n[TR:abc-def]\n[TR:removeSpace]\n[TR:abc_def]\n[TR:[LEFTBRACKET]abc[RIGHTBRACKET]]\n[TR:'abc']\n[TR:\"abc\"]\n[TR:(abc)]\n[TR:exotic]\n[TR:wide]\n[TR:circle]\n[TR:lower]\n[TR:UPPER]\n[TR:BIG]\n[TR:upsidedown]\n[TR:1stlettercaps]\n[TR:removeaccent]\n[TR:blackcircle]\n[TR:strikethrough]\n[TR:underline]\n[TR:smallcaps]\n[TR:a|b|c]\n[TR:a.b.c]\n[TR:a~b~c]\n[TR:a_b_c]\n[TR:doublevision]\n[TR:canadian]\n[TR:🄰🄱🄲]\n[TR:🅰🅱🅲]\n[TR:{abc}]\n[TR:<abc>]\n[TR:《abc》]\n[TR:『abc』]\n[TR:「abc」]\n[TR:【abc】]\n[TR:丹乃匚刀モ下ム卄工ＪＫㄥ爪れ口ㄗＱ尺ち匕∪∨山メㄚ乙]\n[TR:ค๒ς๔єŦﻮђเןкl๓ภ๏קợгรtยשฬץאz]\n[TR:ᵃᵇᶜᵈᵉᶠᵍʰⁱʲᵏˡᵐⁿᵒᵖqʳˢᵗᵘᵛʷˣʸᶻᴬᴮᶜᴰᴱᶠᴳᴴᴵᴶᴷᴸᴹᴺᴼᴾQᴿˢᵀᵁⱽᵂˣʸᶻ]\n");
            StringBuilder sbGsb = M.gsb();
            ap(sbGsb, g1("I.bk", M.N));
            ap(sbGsb, g1("I.asp", "[LANG:01]"));
            ap(sbGsb, g1("I.acr", "[LANG:02]"));
            ap(sbGsb, g1("I.adel", "[HIDE]"));
            ap(sbGsb, g1("I.updn", M.N));
            ap(sbGsb, strG2.replace("\n", "\u0000"));
            ap(sbGsb, g("K.gs00", "[CURSOR]"));
            ap(sbGsb, g("K.gs01", "[SHIFT-X]"));
            ap(sbGsb, g("K.gs02", "[RIGHT]"));
            ap(sbGsb, g("K.gs03", "[SYM-X]"));
            ap(sbGsb, g("K.gs10", "[HOME]"));
            ap(sbGsb, g("K.gs11", "[COPY]"));
            ap(sbGsb, g("K.gs12", "[END]"));
            ap(sbGsb, g("K.gs13", "[PASTE]"));
            ap(sbGsb, g("K.gs20", "[LEFT]"));
            ap(sbGsb, g("K.gs21", "[UP]"));
            ap(sbGsb, g("K.gs22", "[RIGHT]"));
            ap(sbGsb, g("K.gs23", "[DOWN]"));
            ap(sbGsb, g1("I.hsb", "[RTOL:01]"));
            ap(sbGsb, " ");
            M.i.bk = M.l.edp(sbGsb.toString());
            this.at = g("S.at", AT).split("\n");
            M.i.ps = g(IPS, true);
            M.i.sp2_ = g1("I.sp2", ".?!:,…").trim();
            M.i.clc = g(CALC, true);
            M.i.nwp = g(NWP, false);
            M.i.nwp();
            M.lc.ls();
            M.i.shk(i(g("I.shk", "0")));
            M.k.gk = i(g("K.gi", "0"));
            M.k.scm1 = i(g("K.scm", "0"));
            M.k.gkd = i(g("K.gkd", "0"));
            M.k.del = i(g("K.del", "0"));
            M.c.sdi = g("C.sdi", false);
            M.c.oe = g("C.be", false);
            M.c.ios = g("EMJ.ios", false);
            M.k.sbl = g("K.sbl", true);
            M.i.aA = g(IAA, true);
            Zh.gl = g("Zh.gl", false);
            M.i.pr = g("I.pr", true);
            M.l.ncb = g("L.ncb", true);
            Zh.fw = g("Zh.hw", true);
            Zh.fws = g("Zh.fws", false);
            M.i.ac = g(IAC, true);
            Ja.as = g("Ja.as", false);
            M.i.acx = M.i.ac && g("I.acx", M.i.acx);
            M.i.acx2 = M.i.ac && g("I.acx2", M.i.acx2);
            M.i.cc = g(ICC, false);
            M.k.lp = g("K.lp", true);
            M.k.sfs = g("K.sfs", true);
            M.k.sh = g(SS1, M.k.lp || M.k.sfs);
            M.k.sal1 = g("K.sal", M.k.sal1);
            M.k.lpl = g("K.lpl", true);
            if (M.i.cm != null) {
                M.i.cm.sz = g("CM.sz", 2, 0, 16);
                CM.pp = g("CM.pp", true);
            }
            M.i.ud.rs(g("UD.sz", 1000, 500, 10000));
            V v3 = M.v;
            V.mt = g("V.mt", 25, 0, 100);
            TE.to = g("TE.to", TE.to, 150, 1000);
            TE.rt = g("TE.rt", TE.rt, 1, 1000);
            M.k.skb1 = g("K.skb", false);
            M.k.sa = g("K.sa", true);
            M.k.abc2 = g(ABC2, false);
            M.i.t9a = g("I.t9a", false);
            M.i.t9t = g("I.t9t", true);
            M.l.d123 = g(D123, "2").charAt(0);
            V v4 = M.v;
            V.ds = g("V.ds", true);
            M.v.dt = g("V.dt", true);
            V v5 = M.v;
            V.fd = g("V.fd", Math.min(M.dm.widthPixels, M.dm.heightPixels) * 2 > M.dm.densityDpi * 5);
            M.i.awd = this.sp.getInt(awd, M.i.awd);
            this.snd = g("K.snd", 0, 0, 100);
            M.k.mtt = g("K.mtt", 30, 0, 100);
            M.k.gs1 = g("K.gs1", 50, 0, 100);
            M.k.gs2 = g("K.gs2", 50, 0, 100);
            if (this.snd > 0.0f) {
                M.i.se();
                this.snd /= 100.0f;
            }
            M.i.shs = g("I.shs", 10, 0, 100);
            long jG = g("K.vb", 0, 0, 100);
            this.vb = jG;
            this.v = jG > 0 ? (Vibrator) M.i.getSystemService("vibrator") : null;
            M.i.es = g("I.es", false);
            M.k.el = g("K.el", true);
            boolean zG = g("PK.pk", true);
            this.pk = zG;
            this.vk = zG && g("PK.vk", true);
            this.rk = g("PK.rk", true);
            this.t9 = g("PK.t9", false);
            this.tk = g("PK.tk", true);
            this.tl = g("PK.tl", true);
            this.pp = g("K.pp", false);
            this.lk = g("PK.lk", this.lk, 0, 10000);
            this.agk = g("PK.agk", true);
            AP.seq = g("AP.seq", "a").charAt(0) != 'a';
            M.i.m.stk = g("PK.stk", false);
            M.i.as = g("I.as", M.i.as);
            M.i.pwp = g("I.pw", M.i.pwp);
            M.i.pwlm = (byte) g("I.pwlm", 3, 2, 120);
            M.i.ttc = g("I.ttc", false);
            M.i.obc = g("I.obc", true);
            this.dm = g("S.dm", "com\norg").split("\n");
            int i3 = 0;
            while (true) {
                String[] strArr = this.dm;
                if (i3 >= strArr.length) {
                    break;
                }
                strArr[i3] = strArr[i3].trim();
                i3++;
            }
            M.c.l(M.l.edp(gsd()));
            String[] strArr2 = new String[8];
            strArr2[0] = "★\n☆\n✦\n✧\n✩\n✪\n✫\n✬\n✭\n✮\n✯\n✰\n✱\n✲\n✳\n※\n✴\n✵\n✶\n✷\n✸\n✹\n✺\n✻\n✼\n✽\n✾\n✿\n❀\n❁\n❂\n❃\n❄\n❅\n❆\n❇\n❈\n❉\n❊\n❋\n☠\n☡\n☢\n☣\n☤\n☥\n☦\n☧\n☨\n☩\n☪\n☫\n☬\n☭\n☮\n☯";
            strArr2[1] = "←\n↚\n→\n↛\n↑\n↓\n↔\n↮\n↕\n↖\n↗\n↘\n↙\n↜\n↝\n↞\n↟\n↠\n↡\n↢\n↣\n↤\n↥\n↦\n↧\n↨\n↩\n↪\n↫\n↬\n↭\n↯\n↰\n↱\n↲\n↳\n↴\n↵\n↶\n↷\n↸\n↹\n↺\n↻\n↼\n↽\n↾\n↿\n⇀\n⇁\n⇂\n⇃\n⇄\n⇅\n⇆\n⇇\n⇈\n⇉\n⇊\n⇋\n⇌\n⇐\n⇍\n⇑\n⇒\n⇏\n⇓\n⇔\n⇎\n⇕";
            strArr2[2] = "⇖\n⇗\n⇘\n⇙\n⇚\n⇛\n⇜\n⇝\n⇞\n⇟\n⇠\n⇡\n⇢\n⇣\n⇤\n⇥\n⇦\n⇧\n⇨\n⇩\n⇪\n⇫\n⇬\n⇭\n⇮\n⇯\n⇰\n⇱\n⇲\n⇳\n⇴\n⇵\n⇶\n⇷\n⇸\n⇹\n⇺\n⇻\n⇼\n⇽\n⇾\n⇿\n➘\n➙\n➚\n➛\n➜\n➝\n➞\n➟\n➠\n➡\n➢\n➣\n➤\n➥\n➦\n➧\n➨\n➩\n➪\n➫\n➬\n➭\n➮\n➯\n➰\n➱\n➲\n➳\n➴\n➵\n➶\n➷\n➸\n➹\n➺\n➻\n➼\n➽\n➾\n➿\n";
            strArr2[3] = "♔\n♕\n♖\n♗\n♘\n♙\n♚\n♛\n♜\n♝\n♞\n♟\n♠\n♡\n♢\n♣\n♤\n♥\n♦\n♧\n♨\n♩\n♪\n♫\n♬\n♭\n♯\n⚀\n⚁\n⚂\n⚃\n⚄\n⚅\n⚆\n⚇\n⚈\n⚉\n⚊\n⚋\n⚌\n⚍\n⚎\n⚏\n⚐\n⚑\n⚒\n⚓\n⚔\n⚕\n⚖\n⚗\n⚘\n⚙\n⚚\n⚛\n⚜\n⚝\n⚞\n⚟\n⚠\n⚡\n⚢\n⚣\n⚤\n⚥\n⚦\n⚧\n⚨\n⚩\n⚪\n⚫\n⚬\n⚭\n⚮\n⚯\n⚰\n⚱\n⚲\n⚳\n⚴\n⚵\n⚶\n⚷\n⚸\n⚹\n⚺\n⚻\n⚼\n⚽\n⚾\n⚿\n⛀\n⛁\n⛂\n⛃";
            strArr2[4] = "¼\n½\n¾\n⅓\n¼\n⅛\n√\n℃\n℉\n∴\n∵\n∶\n∷\n⋮\n∞\n∝\n∃\n∟\n∠\n∧\n∨\n∀\n∩\n∪\n凵\n⊿\n∂\n∫\n∬\n∮\n∏\n∼\n∽\n≅\n≒\n≠\n≡\n≤\n≥\n≦\n≧\n≪\n≫\n⊕\n⊗\n⊙\n⋅\n×\n╭\n∑\n∗\n∙\n∣\n∥\n≈\n≌\n≢\n≣\n⊥\n∉\n∋\n∌\n⊂\n⊃\n⊄\n⊅\n⊆\n⊇\n⅕\n⅙";
            strArr2[5] = "$\n¢\n£\n¤\n¥\n₽\n֏\n؋\n৲\n৳\n৻\n૱\n௹\n฿\n៛\n₠\n₡\n₢\n₣\n₤\n₥\n₦\n₧\n₨\n₩\n₪\n₫\n€\n₭\n₮\n₯\n₰\n₱\n₲\n₳\n₴\n₵\n₶\n₷\n₸\n₹\n꠸\n﷼\n﹩\n＄\n￠\n￡\n￥\n￦\n✘\n✔\n✓\n√\n♩\n♪\n♭\n♯\n♬\nℒ\nℳ\n◀\n▶\n▼\n▲\n◣\n◥\n◢\n◤\n◆\n∆\n∇\n☜\n☞\n☏\n✆";
            strArr2[6] = ":)\n;P\n:P\n:D\nXD\n:-) \n:-! \n:-( \n;-) \n:-[ \n:-* \n:-\\\\\n:-$ \n:-D \n:-P \n:'( \n:O \"\n=-O \nB-) \nO:-) \n:^)\n:^(\n:^P\n:^D\n:^O";
            strArr2[7] = kmj;
            if (!M.jb()) {
                strArr2[6] = g("sml", strArr2[6]);
            }
            if (!M.jb()) {
                strArr2[7] = g("kmj", strArr2[7]);
            }
            sbGsb.setLength(0);
            for (int i4 = 0; i4 < 8; i4++) {
                if (!M.jb()) {
                    strArr2[i4] = g("kmj" + i4, strArr2[i4]);
                }
                if (i4 > 0) {
                    sbGsb.append("\n__NEXT__\n");
                }
                sbGsb.append(strArr2[i4]);
            }
            sbGsb.append(E.EMJ);
            E.p(sbGsb.toString());
            H.hwt = this.sp.getBoolean("HW.ar", true) ? g("HW.pt", H.hwt, 200, 2000) : 10000;
            this.ed.commit();
            E.ine();
            E.ine2();
        } catch (Throwable th) {
            bdb(th);
        }
    }

    void l2() {
        String str = M.l.zt == 89 ? "Y" : M.N;
        boolean z = false;
        Zh.mh = this.sp.getBoolean(ZHMH.concat(str), false);
        Zh.mhNL = this.sp.getBoolean(ZHMH2.concat(str), false);
        Zh.mhHuF = this.sp.getBoolean(ZHMH3.concat(str), false);
        Zh.mhNgN = this.sp.getBoolean(ZHMH4.concat(str), false);
        boolean z2 = this.sp.getBoolean(IP, true);
        I i = M.i;
        if (z2 && g(kip(), true)) {
            z = true;
        }
        i.p = z;
        if (M.lc.l(X.vi)) {
            M.i.p = true;
        }
        M.i.osi1();
    }

    public void s() {
        try {
            this.ed.putBoolean(MYZW, M.i.zw);
            this.ed.putInt(ZHCJ, Zh.cjo);
            this.ed.putInt(ZHHZ, Zh.hz);
            this.ed.putBoolean(ZHJL, Zh.jl);
            this.ed.putBoolean(KOH, Ko.h);
            this.ed.commit();
        } catch (Throwable th) {
            bdb(th);
        }
    }

    void s(String str, int i) {
        try {
            this.ed.putInt(str, i);
            this.ed.commit();
        } catch (Throwable th) {
            bdb(th);
        }
    }

    void s(String str, long j) {
        try {
            this.ed.putLong(str, j);
            this.ed.commit();
            g(str, j);
        } catch (Throwable th) {
            bdb(th);
        }
    }

    public void s(String str, String str2) {
        try {
            this.ed.putString(str, str2);
            this.ed.commit();
        } catch (Throwable th) {
            bdb(th);
        }
    }

    public void s(String str, boolean z) {
        try {
            this.ed.putBoolean(str, z);
            this.ed.commit();
            this.sp.getBoolean(str, true);
        } catch (Throwable th) {
            bdb(th);
        }
    }

    public SharedPreferences.Editor spe() {
        SharedPreferences.Editor editorEdit = this.sp.edit();
        this.ed = editorEdit;
        return editorEdit;
    }

    public void vb() {
        ModernKit.vibrateKey(this.v, this.vb);
    }

    void wp(Uri uri, Context context) {
        int height;
        int width;
        if (M.v == null) {
            return;
        }
        try {
            Bitmap bitmap = MediaStore.Images.Media.getBitmap(context.getContentResolver(), uri);
            if (bitmap.getWidth() > bitmap.getHeight()) {
                width = M.v.mW;
                height = (bitmap.getHeight() * width) / bitmap.getWidth();
            } else {
                height = M.v.mW;
                width = (bitmap.getWidth() * height) / bitmap.getHeight();
            }
            s.bm = Bitmap.createScaledBitmap(bitmap, width, height, true);
            bitmap.recycle();
        } catch (Throwable th) {
            M.l(th);
        }
    }
}
