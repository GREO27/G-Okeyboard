package kl.ime.oh;

import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Canvas;

/* JADX INFO: loaded from: classes.dex */
public class LC {
    private static final String SS = "lc";
    private static final CharSequence[] cat = {"1. Latin (abc)", "2. Cyrillic (абвгд)", "3. Middle Eastern/Central Asian (أ\u200bب\u200bج)", "4. East Asian (한中日)", "5. South Asian (অअभગहಕമଓਪසதత)", "6. South East Asian (ខ្មែរไทยབོမြ)", "7. Others (ማՀᏣᓀქάע)", "8. Transliteration", "- Clear -"};
    boolean isCJ;
    boolean ncmd;
    boolean ns;
    public boolean nsp;
    int[] ul = X.ul;
    char[] tx = {1, 0, 0, 0, 6127};
    char gc = 1;
    private int ztL = 80;
    private CharSequence[][] cats = new CharSequence[X.catid.length][];

    LC() {
        for (int i = 0; i < X.catid.length; i++) {
            int length = X.catid[i].length;
            this.cats[i] = new CharSequence[length];
            for (int i2 = 0; i2 < length; i2++) {
                this.cats[i][i2] = X.dn(X.catid[i][i2]);
            }
        }
        ls();
    }

    public static String cd(String str, int i) {
        StringBuilder sbGsb = M.gsb();
        sbGsb.append(str);
        ts(sbGsb, i);
        return sbGsb.toString();
    }

    private void ed() {
        char cGc = gc();
        this.gc = cGc;
        if (cGc > 1) {
            this.gc = gc(cGc);
        }
        if (this.gc == 0) {
            int iMe = me();
            if (iMe == 24936 || iMe == 27747 || iMe == 28008 || iMe == 28268 || iMe == 29548 || iMe == 3236211 || iMe == 6384495 || iMe == 7042923) {
                iMe = 14712;
            }
            String strPn = pn(iMe);
            try {
                M.i.lf(strPn);
                M.i.sb = 1;
                M.k.sa(strPn);
            } catch (Throwable th) {
                th.printStackTrace();
                M.i.ul = strPn.substring(12, strPn.length());
                M.k.hl = "\u200b↓Download font↓\n" + X.dn(iMe);
            }
        }
    }

    private int f(int i) {
        int i2 = 0;
        while (true) {
            int[] iArr = this.ul;
            if (i2 >= iArr.length) {
                return i2 - 1;
            }
            if (iArr[i2] == i) {
                return i2;
            }
            i2++;
        }
    }

    private char gc(char c) {
        this.tx[0] = c;
        float f = 30;
        V.p2.setTextSize(f);
        V.p2.setColor(-16711681);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(30, 30, Bitmap.Config.RGB_565);
        Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(30, 30, Bitmap.Config.RGB_565);
        try {
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            Canvas canvas2 = new Canvas(bitmapCreateBitmap2);
            char[] cArr = this.tx;
            if (cArr[1] == 0) {
                canvas.drawText(cArr, 0, 1, 0.0f, f, V.p2);
                canvas2.drawText(this.tx, 4, 1, 0.0f, f, V.p2);
            } else {
                canvas.drawText(cArr, 0, 2, 0.0f, f, V.p2);
                canvas2.drawText(this.tx, 2, 2, 0.0f, f, V.p2);
            }
            for (int i = 0; i < 30; i++) {
                for (int i2 = 0; i2 < 30; i2++) {
                    if (bitmapCreateBitmap.getPixel(i, i2) != bitmapCreateBitmap2.getPixel(i, i2)) {
                        return (char) 1;
                    }
                }
            }
            return (char) 0;
        } finally {
            bitmapCreateBitmap.recycle();
            bitmapCreateBitmap2.recycle();
        }
    }

    private String ts() {
        StringBuilder sbGsb = M.gsb();
        int i = 0;
        while (true) {
            int[] iArr = this.ul;
            if (i >= iArr.length) {
                return sbGsb.toString();
            }
            ts(sbGsb, iArr[i]);
            sbGsb.append(",");
            i++;
        }
    }

    private static void ts(StringBuilder sb, int i) {
        int i2 = 0;
        boolean z = i > 16777215;
        while (i > 0) {
            char c = (char) (i & 255);
            if (z && i2 == 2) {
                sb.append('_');
            }
            sb.append(c);
            i >>= 8;
            i2++;
        }
    }

    public boolean abc() {
        return (nc() || l(X.hy) || cyr()) ? false : true;
    }

    boolean ar() {
        switch (this.ul[0]) {
            case X.s2 /* 12915 */:
            case X.fa /* 24934 */:
            case X.ma /* 24941 */:
            case X.sd /* 25715 */:
            case X.ug /* 26485 */:
            case X.pn /* 28272 */:
            case X.ar /* 29281 */:
            case X.ur /* 29301 */:
            case X.ks /* 29547 */:
            case X.ps /* 29552 */:
            case X.jw /* 30570 */:
            case X.mz /* 31341 */:
            case X.tk2 /* 3304308 */:
            case X.tr2 /* 3306100 */:
            case X.azb /* 6453857 */:
            case X.glk /* 7040103 */:
            case X.bal /* 7102818 */:
            case X.skr /* 7498611 */:
            case X.khw /* 7825515 */:
            case X.kk_CN /* 1313041259 */:
            case X.ky_CN /* 1313044843 */:
            case X.uz_AR /* 1381137013 */:
                return true;
            default:
                return false;
        }
    }

    public boolean as() {
        int i = this.ul[0];
        if (i == 26996 || i == 28001 || i == 28523 || i == 28777 || i == 31335) {
            return true;
        }
        return this.isCJ;
    }

    boolean bho() {
        int i = this.ul[0];
        return i == 28514 || i == 31332;
    }

    public void cc() {
        isCJ1();
        boolean zNcmd1 = ncmd1();
        this.ncmd = zNcmd1;
        this.ns = (!zNcmd1 || bho() || l(X.iw) || l(X.yi)) ? false : true;
        nsp();
    }

    public String cd(String str) {
        return cd(str, this.ul[0]);
    }

    public boolean cj() {
        switch (this.ul[0]) {
            case X.zh_T2 /* 844392570 */:
            case X.zh_C3 /* 860055674 */:
            case X.zh_W8 /* 945252474 */:
            case X.zh_WB /* 1113024634 */:
            case X.zh_CJ /* 1245931642 */:
            case X.zh_py /* 2037409914 */:
            case X.zh_zy /* 2038065274 */:
                return true;
            default:
                return false;
        }
    }

    public boolean cyr() {
        switch (this.ul[0]) {
            case X.ba /* 24930 */:
            case X.be /* 25954 */:
            case X.bg /* 26466 */:
            case X.tg /* 26484 */:
            case X.kk /* 27499 */:
            case X.mk /* 27501 */:
            case X.uk /* 27509 */:
            case X.mn /* 28269 */:
            case X.sr /* 29299 */:
            case X.tt /* 29812 */:
            case X.ru /* 30066 */:
            case X.cv /* 30307 */:
            case X.tv /* 30324 */:
            case X.ky /* 31083 */:
            case X.kaa /* 6381931 */:
            case X.sah /* 6840691 */:
            case X.orv /* 7762543 */:
            case X.sty /* 7959667 */:
            case X.uz_RU /* 1431468661 */:
                return true;
            default:
                return false;
        }
    }

    public String dn() {
        return X.dn(this.ul[0]);
    }

    public boolean dr() {
        switch (this.ul[0]) {
            case X.x1 /* 12664 */:
            case X.m2 /* 12909 */:
            case X.x2 /* 12920 */:
            case X.x3 /* 13176 */:
            case X.x6 /* 13944 */:
            case X.x7 /* 14200 */:
            case X.x8 /* 14456 */:
            case X.ba /* 24930 */:
            case X.za /* 24954 */:
            case X.kb /* 25195 */:
            case X.lb /* 25196 */:
            case X.oc /* 25455 */:
            case X.ee /* 25957 */:
            case X.ve /* 25974 */:
            case X.we /* 25975 */:
            case X.tf /* 26228 */:
            case X.lg /* 26476 */:
            case X.sg /* 26483 */:
            case X.xh /* 26744 */:
            case X.di /* 26980 */:
            case X.pi /* 26992 */:
            case X.fj /* 27238 */:
            case X.ak /* 27489 */:
            case X.bm /* 28002 */:
            case X.hm /* 28008 */:
            case X.mm /* 28013 */:
            case X.sm /* 28019 */:
            case X.gn /* 28263 */:
            case X.rn /* 28274 */:
            case X.fo /* 28518 */:
            case X.io /* 28521 */:
            case X.ko /* 28523 */:
            case X.to /* 28532 */:
            case X.ap /* 28769 */:
            case X.ip /* 28777 */:
            case X.kr /* 29291 */:
            case X.ks /* 29547 */:
            case X.ss /* 29555 */:
            case X.ts /* 29556 */:
            case X.st /* 29811 */:
            case X.cu /* 30051 */:
            case X.zu /* 30074 */:
            case X.mv /* 30317 */:
            case X.tv /* 30324 */:
            case X.aw /* 30561 */:
            case X.cw /* 30563 */:
            case X.tw /* 30580 */:
            case X.sx /* 30835 */:
            case X.ay /* 31073 */:
            case X.by /* 31074 */:
            case X.fy /* 31078 */:
            case X.ny /* 31086 */:
            case X.ty /* 31092 */:
            case X.ja1 /* 3236202 */:
            case X.sb1 /* 3236467 */:
            case X.sh1 /* 3238003 */:
            case X.zh1 /* 3238010 */:
            case X.bl1 /* 3239010 */:
            case X.mn1 /* 3239533 */:
            case X.bo1 /* 3239778 */:
            case X.ko1 /* 3239787 */:
            case X.ar1 /* 3240545 */:
            case X.brah /* 3240546 */:
            case X.be2 /* 3302754 */:
            case X.ff2 /* 3303014 */:
            case X.ug2 /* 3303285 */:
            case X.kk2 /* 3304299 */:
            case X.tk2 /* 3304308 */:
            case X.tr2 /* 3306100 */:
            case X.su2 /* 3306867 */:
            case X.ug3 /* 3368821 */:
            case X.csb /* 4354915 */:
            case X.haa /* 6381928 */:
            case X.kaa /* 6381931 */:
            case X.uga /* 6383477 */:
            case X.oka /* 6384495 */:
            case X.bla /* 6384738 */:
            case X.jra /* 6386282 */:
            case X.dta /* 6386788 */:
            case X.dua /* 6387044 */:
            case X.wya /* 6388087 */:
            case X.azb /* 6453857 */:
            case X.vec /* 6514038 */:
            case X.mnc /* 6516333 */:
            case X.grc /* 6517351 */:
            case 6578795:
            case X.did /* 6580580 */:
            case X.tce /* 6644596 */:
            case X.see /* 6645107 */:
            case X.one /* 6647407 */:
            case X.ave /* 6649441 */:
            case X.lif /* 6711660 */:
            case X.kxf /* 6715499 */:
            case X.pag /* 6775152 */:
            case X.alg /* 6777953 */:
            case X.cpg /* 6778979 */:
            case X.bug /* 6780258 */:
            case X.moh /* 6844269 */:
            case X.brh /* 6845026 */:
            case X.csh /* 6845283 */:
            case X.math /* 6845549 */:
            case X.hai /* 6906216 */:
            case X.tli /* 6909044 */:
            case X.kri /* 6910571 */:
            case X.rej /* 6972786 */:
            case X.lij /* 6973804 */:
            case X.dak /* 7037284 */:
            case X.btk /* 7042146 */:
            case X.otk /* 7042159 */:
            case X.buk /* 7042402 */:
            case X.kwk /* 7042923 */:
            case X.bal /* 7102818 */:
            case X.xal /* 7102840 */:
            case X.bcl /* 7103330 */:
            case X.kvl /* 7108203 */:
            case X.syl /* 7108979 */:
            case X.szl /* 7109235 */:
            case X.pam /* 7168368 */:
            case X.som /* 7171955 */:
            case X.ban /* 7233890 */:
            case X.man /* 7233901 */:
            case X.men /* 7234925 */:
            case X.shn /* 7235699 */:
            case X.ain /* 7235937 */:
            case 7235949:
            case X.hnn /* 7237224 */:
            case X.non /* 7237486 */:
            case X.arn /* 7238241 */:
            case X.myn /* 7240045 */:
            case X.aho /* 7301217 */:
            case X.sjo /* 7301747 */:
            case X.ilo /* 7302249 */:
            case X.ono /* 7302767 */:
            case X.nso /* 7304046 */:
            case X.oto /* 7304303 */:
            case X.pwo /* 7305072 */:
            case X.xwo /* 7305080 */:
            case X.kbp /* 7365227 */:
            case X.ccp /* 7365475 */:
            case X.lep /* 7365996 */:
            case X.cop /* 7368547 */:
            case X.skr /* 7498611 */:
            case X.lis /* 7563628 */:
            case X.nus /* 7566702 */:
            case X.tus /* 7566708 */:
            case X.sat /* 7627123 */:
            case X.tet /* 7628148 */:
            case X.blt /* 7629922 */:
            case X.pnt /* 7630448 */:
            case X.tau /* 7692660 */:
            case X.idu /* 7693417 */:
            case X.pdu /* 7693424 */:
            case X.bku /* 7695202 */:
            case X.anu /* 7695969 */:
            case X.kyu /* 7698795 */:
            case X.ryu /* 7698802 */:
            case X.orv /* 7762543 */:
            case X.khw /* 7825515 */:
            case X.mnw /* 7827053 */:
            case X.gsw /* 7828327 */:
            case X.sga /* 7828331 */:
            case X.cay /* 7954787 */:
            case X.lb1 /* 7957863 */:
            case X.rmy /* 7957874 */:
            case X.sty /* 7959667 */:
            case X.ar_LB /* 1112306273 */:
            case X.zh_ZM /* 1297770618 */:
            case X.mn_CN /* 1313042029 */:
            case X.uz_AR /* 1381137013 */:
            case X.tagb /* 1734828404 */:
                return false;
            default:
                return true;
        }
    }

    boolean dsw() {
        int i = this.ul[0];
        return i == 26985 || i == 27247 || i == 28523 || i == 29283 || i == 30057 || i == 3237989 || zt() != -1;
    }

    boolean dvn() {
        int i = this.ul[0];
        return i == 24947 || i == 25966 || i == 26722 || i == 26984 || i == 26992 || i == 29293 || i == 30561 || i == 30574;
    }

    public boolean es() {
        int i = this.ul[0];
        return i == 24931 || i == 27751 || i == 29541 || i == 29793 || i == 30053;
    }

    char gc() {
        this.tx[1] = 0;
        switch (me()) {
            case X.x3 /* 13176 */:
            case X.x6 /* 13944 */:
            case X.x7 /* 14200 */:
            case X.x8 /* 14456 */:
            case X.ff2 /* 3303014 */:
                return (char) 0;
            case X.ha /* 24936 */:
                return (char) 408;
            case X.pa /* 24944 */:
                return (char) 2588;
            case X.ta /* 24948 */:
                return (char) 2980;
            case X.tf /* 26228 */:
                return (char) 11580;
            case X.ii /* 26985 */:
                return (char) 41760;
            case X.si /* 26995 */:
                return (char) 3524;
            case X.ck /* 27491 */:
                return (char) 5039;
            case X.cl /* 27747 */:
            case X.hm /* 28008 */:
            case X.ls /* 29548 */:
            case X.oka /* 6384495 */:
            case X.kwk /* 7042923 */:
                return (char) 955;
            case X.km /* 28011 */:
                return (char) 6040;
            case X.mm /* 28013 */:
                return (char) 44004;
            case X.ln /* 28268 */:
                return (char) 404;
            case X.bo /* 28514 */:
            case X.dz /* 31332 */:
                return (char) 3928;
            case X.lo /* 28524 */:
                return (char) 3742;
            case X.cr /* 29283 */:
                return (char) 5123;
            case X.or /* 29295 */:
                return (char) 2822;
            case X.cu /* 30051 */:
                return (char) 11264;
            case X.gu /* 30055 */:
                return (char) 2716;
            case X.dv /* 30308 */:
                return (char) 1928;
            case X.by /* 31074 */:
                return (char) 5900;
            case X.my /* 31085 */:
                return (char) 4126;
            case X.gz /* 31335 */:
                return (char) 4829;
            case X.sa1 /* 3236211 */:
                return (char) 7745;
            case X.eh1 /* 3237989 */:
                char[] cArr = this.tx;
                cArr[0] = 55308;
                cArr[2] = 55308;
                cArr[1] = 56323;
                cArr[3] = 56324;
                return (char) 55308;
            case X.sh1 /* 3238003 */:
                char[] cArr2 = this.tx;
                cArr2[0] = 55297;
                cArr2[2] = 55297;
                cArr2[1] = 56400;
                cArr2[3] = 56401;
                return (char) 55297;
            case X.brah /* 3240546 */:
                char[] cArr3 = this.tx;
                cArr3[0] = 55300;
                cArr3[2] = 55300;
                cArr3[1] = 56323;
                cArr3[3] = 56324;
                return (char) 55300;
            case X.su2 /* 3306867 */:
                return (char) 7043;
            case X.jv2 /* 3307114 */:
                return (char) 43441;
            case X.uga /* 6383477 */:
                char[] cArr4 = this.tx;
                cArr4[0] = 55296;
                cArr4[2] = 55296;
                cArr4[1] = 57216;
                cArr4[3] = 57217;
                return (char) 55296;
            case X.mnc /* 6516333 */:
                return (char) 6191;
            case X.syc /* 6519155 */:
                return (char) 1816;
            case X.ave /* 6649441 */:
                char[] cArr5 = this.tx;
                cArr5[0] = 55298;
                cArr5[2] = 55298;
                cArr5[1] = 57088;
                cArr5[3] = 56577;
                return (char) 55298;
            case X.lif /* 6711660 */:
                return (char) 6400;
            case X.bug /* 6780258 */:
                return (char) 6657;
            case X.rej /* 6972786 */:
                return (char) 43325;
            case X.btk /* 7042146 */:
                return (char) 7109;
            case X.otk /* 7042159 */:
                char[] cArr6 = this.tx;
                cArr6[0] = 55299;
                cArr6[2] = 55299;
                cArr6[1] = 56320;
                cArr6[3] = 56321;
                return (char) 55299;
            case X.syl /* 7108979 */:
                return (char) 43044;
            case X.som /* 7171955 */:
                char[] cArr7 = this.tx;
                cArr7[0] = 55297;
                cArr7[2] = 55297;
                cArr7[1] = 56481;
                cArr7[3] = 56482;
                return (char) 55297;
            case X.ban /* 7233890 */:
                return (char) 6953;
            case X.man /* 7233901 */:
                return (char) 2002;
            case X.aho /* 7301217 */:
                char[] cArr8 = this.tx;
                cArr8[0] = 55301;
                cArr8[2] = 55301;
                cArr8[1] = 57095;
                cArr8[3] = 57096;
                return (char) 55301;
            case X.ccp /* 7365475 */:
                char[] cArr9 = this.tx;
                cArr9[0] = 55300;
                cArr9[2] = 55300;
                cArr9[1] = 56579;
                cArr9[3] = 56580;
                return (char) 55300;
            case X.lep /* 7365996 */:
                return (char) 7168;
            case X.cop /* 7368547 */:
                return (char) 11416;
            case X.lis /* 7563628 */:
                return (char) 42200;
            case X.sat /* 7627123 */:
                return (char) 7248;
            case X.blt /* 7629922 */:
                return (char) 43706;
            case X.kyu /* 7698795 */:
                return (char) 43265;
            case X.lb1 /* 7957863 */:
                char[] cArr10 = this.tx;
                cArr10[0] = 55296;
                cArr10[2] = 55296;
                cArr10[1] = 56324;
                cArr10[3] = 56325;
                return (char) 55296;
            default:
                return (char) 1;
        }
    }

    boolean in() {
        switch (this.ul[0]) {
            case X.pa /* 24944 */:
            case X.sa /* 24947 */:
            case X.ta /* 24948 */:
            case X.ne /* 25966 */:
            case X.te /* 25972 */:
            case X.bh /* 26722 */:
            case X.hi /* 26984 */:
            case X.pi /* 26992 */:
            case X.si /* 26995 */:
            case X.ml /* 27757 */:
            case X.bn /* 28258 */:
            case X.kn /* 28267 */:
            case X.bp /* 28770 */:
            case X.mr /* 29293 */:
            case X.or /* 29295 */:
            case X.as /* 29537 */:
            case X.gu /* 30055 */:
            case X.aw /* 30561 */:
            case X.nw /* 30574 */:
            case X.syl /* 7108979 */:
            case X.ggo /* 7300967 */:
                return true;
            default:
                return false;
        }
    }

    boolean isCJ() {
        return this.isCJ;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0012  */
    void isCJ1() {
        boolean z;
        if (zt() == -1) {
            L l = M.l;
            if (L.s == L.sJa) {
                z = true;
            } else {
                z = false;
            }
        } else {
            z = true;
        }
        this.isCJ = z;
    }

    public boolean jfs() {
        int iZt = zt();
        return (iZt == -1 || iZt == 87 || M.k.st != 0) ? false : true;
    }

    public boolean l(int i) {
        return this.ul[0] == i;
    }

    public void ls() {
        try {
            String strG = S.s.g(SS, M.N);
            S.s.ed.commit();
            if (strG.length() != 0) {
                char[] charArray = strG.toCharArray();
                int i = 0;
                int i2 = 0;
                int i3 = 0;
                for (char c : charArray) {
                    if (c == ',') {
                        int[] iArr = this.ul;
                        iArr[i] = i2;
                        i++;
                        if (i == iArr.length) {
                            i2 += c << i3;
                            i3 += 8;
                        } else {
                            i2 = 0;
                            i3 = 0;
                        }
                    } else if (c != '_') {
                        i2 += c << i3;
                        i3 += 8;
                    }
                }
                return;
            }
            Th.set(1);
            int iCharAt = M.i.lc.charAt(0) | (M.i.lc.charAt(1) << '\b');
            if (iCharAt == 26746) {
                this.ul[1] = 28261;
                if (M.i.lc.length() == 5 && M.i.lc.charAt(3) == 'C') {
                    Zh.hz = 2;
                    int[] iArr2 = this.ul;
                    iArr2[0] = 1498441850;
                    iArr2[2] = 1499097210;
                    iArr2[7] = 945252474;
                } else {
                    int[] iArr3 = this.ul;
                    iArr3[2] = 1498441850;
                    iArr3[0] = 1499097210;
                }
                int[] iArr4 = this.ul;
                iArr4[3] = 1396926586;
                iArr4[4] = 1212311674;
                iArr4[5] = 860055674;
                iArr4[6] = 1348036730;
            } else if (iCharAt == 28261) {
                if (M.i.lc.length() > 2 && M.i.lc.charAt(2) == 'G') {
                    this.ul[0] = 1111977573;
                }
            } else if (iCharAt != 28261 && X.dn(iCharAt) != M.N) {
                int[] iArr5 = this.ul;
                iArr5[0] = iCharAt;
                iArr5[1] = 28261;
            }
            S.s.s();
            S.s.s(SS, ts());
        } catch (Throwable unused) {
        }
    }

    void m() {
        M.v.md(null, cat, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.LC.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
                LC.this.m(i);
            }
        });
    }

    void m(final int i) {
        if (i != 8) {
            M.v.md(null, this.cats[i], new DialogInterface.OnClickListener() { // from class: kl.ime.oh.LC.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    dialogInterface.dismiss();
                    LC.this.m(i, i2);
                }
            });
            return;
        }
        int i2 = 1;
        while (true) {
            int[] iArr = this.ul;
            if (i2 >= iArr.length) {
                S.s.s(SS, ts());
                return;
            } else {
                iArr[i2] = 0;
                i2++;
            }
        }
    }

    protected void m(int i, int i2) {
        int i3 = X.catid[i][i2];
        if (i3 == 26746) {
            M.v.md(null, this.cats[8], new DialogInterface.OnClickListener() { // from class: kl.ime.oh.LC.3
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i4) {
                    dialogInterface.dismiss();
                    LC.this.snl(X.catzh[i4]);
                    M.v.iv();
                }
            });
            return;
        }
        snl(i3);
        ed();
        M.v.iv();
    }

    public int md() {
        int i = this.ul[0];
        switch (i) {
            case X.s1 /* 12659 */:
                return X.sr2;
            case X.bb /* 25186 */:
                return X.bbr;
            case X.oj /* 27247 */:
            case X.iu /* 30057 */:
                return X.cr;
            case X.bs /* 29538 */:
                return X.hr;
            case X.dz /* 31332 */:
                return X.bo;
            case X.jabq1 /* 3301738 */:
            case X.jabq2 /* 3367274 */:
            case X.ain /* 7235937 */:
            case X.ryu /* 7698802 */:
                return X.ja;
            case X.en_GB /* 1111977573 */:
                return X.en;
            default:
                return i;
        }
    }

    public int me() {
        switch (this.ul[0]) {
            case X.ti /* 26996 */:
            case X.am /* 28001 */:
                return X.gz;
            case X.oj /* 27247 */:
            case X.iu /* 30057 */:
                return X.cr;
            case X.dta /* 6386788 */:
            case X.mnc /* 6516333 */:
            case X.sjo /* 7301747 */:
            case X.xwo /* 7305080 */:
            case X.mn_CN /* 1313042029 */:
                return X.mnc;
            case X.csh /* 6845283 */:
            case X.shn /* 7235699 */:
            case X.pwo /* 7305072 */:
            case X.mnw /* 7827053 */:
            case X.sga /* 7828331 */:
                return X.my;
            default:
                return md();
        }
    }

    public boolean nbc() {
        return as() || nsp();
    }

    public boolean nc() {
        return isCJ() || M.l.ls1 || this.ncmd;
    }

    boolean ncmd1() {
        switch (this.ul[0]) {
            case X.m2 /* 12909 */:
            case X.ka /* 24939 */:
            case X.ii /* 26985 */:
            case X.yi /* 27001 */:
            case X.lj /* 27244 */:
            case X.oj /* 27247 */:
            case X.ko /* 28523 */:
            case X.ip /* 28777 */:
            case X.cr /* 29283 */:
            case X.iu /* 30057 */:
            case X.iw /* 30569 */:
            case X.eh1 /* 3237989 */:
            case X.tp1 /* 3240052 */:
                return true;
            default:
                return ncmd2();
        }
    }

    boolean ncmd2() {
        switch (this.ul[0]) {
            case X.tf /* 26228 */:
            case X.th /* 26740 */:
            case X.ck /* 27491 */:
            case X.km /* 28011 */:
            case X.mm /* 28013 */:
            case X.lo /* 28524 */:
            case X.cu /* 30051 */:
            case X.dv /* 30308 */:
            case X.by /* 31074 */:
            case X.my /* 31085 */:
            case X.sh1 /* 3238003 */:
            case X.brah /* 3240546 */:
            case X.su2 /* 3306867 */:
            case X.jv2 /* 3307114 */:
            case X.uga /* 6383477 */:
            case X.dta /* 6386788 */:
            case X.mnc /* 6516333 */:
            case X.syc /* 6519155 */:
            case X.lif /* 6711660 */:
            case X.bug /* 6780258 */:
            case X.csh /* 6845283 */:
            case X.rej /* 6972786 */:
            case X.btk /* 7042146 */:
            case X.pam /* 7168368 */:
            case X.som /* 7171955 */:
            case X.ban /* 7233890 */:
            case X.man /* 7233901 */:
            case X.shn /* 7235699 */:
            case X.hnn /* 7237224 */:
            case X.aho /* 7301217 */:
            case X.sjo /* 7301747 */:
            case X.pwo /* 7305072 */:
            case X.xwo /* 7305080 */:
            case X.lep /* 7365996 */:
            case X.lis /* 7563628 */:
            case X.sat /* 7627123 */:
            case X.blt /* 7629922 */:
            case X.bku /* 7695202 */:
            case X.kyu /* 7698795 */:
            case X.mnw /* 7827053 */:
            case X.sga /* 7828331 */:
            case X.lb1 /* 7957863 */:
            case X.mn_CN /* 1313042029 */:
            case X.tagb /* 1734828404 */:
                return true;
            default:
                return bho() || in() || ar() || M.l.am1;
        }
    }

    public boolean ned1() {
        switch (this.ul[0]) {
            case X.ti /* 26996 */:
            case X.yi /* 27001 */:
            case X.ck /* 27491 */:
            case X.el /* 27749 */:
            case X.am /* 28001 */:
            case X.km /* 28011 */:
            case X.mm /* 28013 */:
            case X.lo /* 28524 */:
            case X.yo /* 28537 */:
            case X.dv /* 30308 */:
            case X.hw /* 30568 */:
            case X.hy /* 31080 */:
            case X.my /* 31085 */:
            case X.gz /* 31335 */:
            case X.jv2 /* 3307114 */:
            case X.grc /* 6517351 */:
            case X.cpg /* 6778979 */:
            case X.csh /* 6845283 */:
            case X.shn /* 7235699 */:
            case X.pwo /* 7305072 */:
            case X.lis /* 7563628 */:
            case X.pnt /* 7630448 */:
            case X.mnw /* 7827053 */:
            case X.sga /* 7828331 */:
            case X.zh_BH /* 1212311674 */:
                return true;
            case X.az /* 31329 */:
                return Old.g233();
            default:
                return cyr() || in() || ar();
        }
    }

    public String nm(int i) {
        int[] iArr = this.ul;
        if (i < iArr.length) {
            return X.dn(iArr[i]);
        }
        return null;
    }

    public String nm1(int i) {
        String strNm = nm(i);
        if (M.l.zt == -1) {
            return strNm;
        }
        if (M.k.uc()) {
            StringBuilder sb = new StringBuilder();
            sb.append(strNm);
            sb.append(Zh.fw ? "(半)" : "(全)");
            strNm = sb.toString();
        }
        int i2 = Zh.hz;
        if (i2 == 1) {
            return strNm + "(台)";
        }
        if (i2 == 2) {
            return strNm + "(简)";
        }
        if (i2 != 3) {
            return strNm;
        }
        return strNm + "(日)";
    }

    public boolean nsp() {
        boolean z = nsp1() || zt() != -1 || M.i.em;
        this.nsp = z;
        return z;
    }

    public boolean nsp1() {
        switch (this.ul[0]) {
            case X.ja /* 24938 */:
            case X.th /* 26740 */:
            case X.ii /* 26985 */:
            case X.oj /* 27247 */:
            case X.km /* 28011 */:
            case X.bo /* 28514 */:
            case X.lo /* 28524 */:
            case X.ip /* 28777 */:
            case X.cr /* 29283 */:
            case X.iu /* 30057 */:
            case X.my /* 31085 */:
            case X.dz /* 31332 */:
            case X.eh1 /* 3237989 */:
            case X.jabq1 /* 3301738 */:
            case X.jabq2 /* 3367274 */:
            case X.csh /* 6845283 */:
            case X.shn /* 7235699 */:
            case X.ain /* 7235937 */:
            case X.pwo /* 7305072 */:
            case X.ryu /* 7698802 */:
            case X.mnw /* 7827053 */:
            case X.sga /* 7828331 */:
                return true;
            default:
                return false;
        }
    }

    public boolean phw() {
        switch (this.ul[0]) {
            case X.zh_YG /* 1197041786 */:
            case X.zh_YP /* 1348036730 */:
            case X.zh_CS /* 1396926586 */:
            case X.zh_PY /* 1498441850 */:
            case X.zh_YY /* 1499031674 */:
            case X.zh_ZY /* 1499097210 */:
                return true;
            default:
                return false;
        }
    }

    public String pn() {
        return pn(md());
    }

    public String pn(int i) {
        return cd("klye.plugin.", i).toLowerCase();
    }

    public void s(int i) {
        s(this.ul[i], i);
        ed();
    }

    public void s(int i, int i2) {
        if (i == 0) {
            return;
        }
        if (this.ncmd) {
            M.i.fc();
        }
        int[] iArr = this.ul;
        System.arraycopy(iArr, 0, iArr, 1, i2);
        this.ul[0] = i;
        S.s.s(SS, ts());
        M.l.olc();
        if (this.ncmd) {
            M.i.fc();
        }
        M.i.cf(false);
    }

    public boolean seq() {
        int i = this.ul[0];
        if (i == 24935 || i == 25703) {
            return false;
        }
        return !M.l.ls1;
    }

    public void snl(int i) {
        s(i, f(i));
    }

    String ts0() {
        StringBuilder sbGsb = M.gsb();
        ts(sbGsb, md());
        return sbGsb.toString();
    }

    public boolean udx() {
        return Old.dicU == null || as() || M.hw();
    }

    public String voIL() {
        return this.ul[0] == 29299 ? "sr" : ts().substring(0, 2);
    }

    public boolean zhen() {
        switch (this.ul[0]) {
            case X.zh_T2 /* 844392570 */:
            case X.zh_C3 /* 860055674 */:
            case X.zh_W8 /* 945252474 */:
            case X.zh_JB /* 1112172666 */:
            case X.zh_WB /* 1113024634 */:
            case X.zh_BH /* 1212311674 */:
            case X.zh_ZH /* 1213884538 */:
            case X.zh_CJ /* 1245931642 */:
                return true;
            default:
                return false;
        }
    }

    public int zt() {
        return M.l.zt;
    }

    public int zt1() {
        return (this.ul[0] >> 16) & 255;
    }

    public int ztL() {
        int iZt = zt();
        if (iZt != -1) {
            this.ztL = iZt;
        }
        return this.ztL;
    }
}
