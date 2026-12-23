package kl.ime.oh;

/* JADX INFO: loaded from: classes.dex */
public class W {
    static final int M1 = 88;
    private static final int N = 1056;
    private static final int NS = 65536;
    static final int am = 12;
    private static final int h = 0;
    boolean au;
    int[] buf2;
    private int cc1;
    private String gac1;
    int i;
    int j;
    private int j1;
    public byte ml;
    boolean nc;
    int ns;
    int[] buf = new int[1080];
    char[] dc = new char[89];
    private int cc = 0;
    String gac = null;
    private int i1 = -1;
    private int[] buf1 = new int[13];
    byte t9 = 0;

    W() {
        rs();
    }

    private boolean ie() {
        return this.buf[0] == -1;
    }

    private boolean nf() {
        return this.i < M1;
    }

    private String ts() {
        char c;
        String string = "W:";
        for (int i = 0; i < this.i; i++) {
            for (int i2 = 0; i2 < am && (c = c(i, i2)) != 0; i2++) {
                StringBuilder sb = new StringBuilder();
                sb.append(string);
                sb.append(c);
                string = sb.toString();
            }
            string = string + " | ";
        }
        return string;
    }

    public void ac(int i) {
        try {
            int i2 = this.j;
            if (i2 + 1 < am) {
                if (i2 == 0) {
                    int i3 = this.i;
                    char[] cArr = this.dc;
                    if (i3 < cArr.length) {
                        cArr[i3] = (char) i;
                        if (i == 64) {
                            this.nc = true;
                        } else if (Character.toLowerCase(i) != i) {
                            this.cc++;
                            if (this.i == 0 && M.k.au) {
                                this.au = true;
                            }
                        }
                    }
                } else if (i > 61440) {
                    return;
                }
                if (M.lc.isCJ) {
                    i = Character.toLowerCase(i);
                }
                int[] iArr = this.buf;
                int i4 = this.i;
                int i5 = i4 * am;
                int i6 = this.j;
                iArr[i5 + i6] = i;
                int i7 = i6 + 1;
                this.j = i7;
                iArr[(i4 * am) + i7] = -1;
            }
        } catch (Throwable th) {
            M.err(th);
        }
    }

    public boolean ac() {
        return this.cc >= this.i;
    }

    public void ap(CharSequence charSequence, int i, int i2) {
        this.gac = null;
        while (i < i2) {
            int i3 = this.i;
            char[] cArr = this.dc;
            if (i3 >= cArr.length) {
                return;
            }
            cArr[i3] = charSequence.charAt(i);
            int[] iArr = this.buf;
            int i4 = this.i;
            iArr[i4 * am] = this.dc[i4];
            iArr[(i4 * am) + 1] = -1;
            this.i = i4 + 1;
            i++;
        }
    }

    void bak() {
        if (!ns()) {
            fg();
            return;
        }
        this.cc1 = this.cc;
        this.i1 = this.i;
        this.j1 = this.j;
        System.arraycopy(this.buf, 0, this.buf1, 0, 13);
        this.gac1 = gac();
    }

    void bak2() {
        this.gac1 = this.gac;
        this.i1 = -1;
    }

    public void bh() {
        int i = 0;
        while (true) {
            char[] cArr = this.dc;
            if (i >= cArr.length) {
                return;
            }
            char c = cArr[i];
            if (c == 12494) {
                c = '3';
            } else if (c == 12541) {
                c = '4';
            } else if (c == 19968) {
                c = '1';
            } else if (c == 20008) {
                c = '2';
            } else if (c == 20057) {
                c = '5';
            }
            int[] iArr = this.buf;
            int i2 = i * am;
            iArr[i2] = c;
            iArr[i2 + 1] = -1;
            i++;
        }
    }

    public int[] buf() {
        int i;
        if (!M.l.ned) {
            return this.buf;
        }
        if (this.buf2 == null) {
            this.buf2 = new int[this.buf.length];
        }
        for (int i2 = 0; i2 < this.i; i2++) {
            int i3 = i2 * am;
            int i4 = 0;
            while (true) {
                try {
                    i = i3 + i4;
                    int i5 = this.buf[i];
                    if (i5 == -1) {
                        break;
                    }
                    this.buf2[i] = HKM.encode(i5, M.lc.ul[0]);
                    i4++;
                } catch (Throwable unused) {
                }
            }
            this.buf2[i] = -1;
        }
        return this.buf2;
    }

    char c(int i, int i2) {
        return (char) this.buf[(i * am) + i2];
    }

    char c1() {
        return this.dc[0];
    }

    public void cc() {
        int i = this.i;
        char[] cArr = this.dc;
        if (i < cArr.length) {
            if (Character.isUpperCase(cArr[i])) {
                this.cc--;
            }
            char[] cArr2 = this.dc;
            int i2 = this.i;
            cArr2[i2] = 0;
            this.j = 0;
            int[] iArr = this.buf;
            int i3 = i2 * am;
            iArr[(i2 * am) + 1] = -1;
            iArr[i3] = -1;
        }
    }

    public void cs() {
        int i = this.i;
        if (i > 0) {
            this.buf[i * am] = -1;
            int i2 = i - 1;
            this.i = i2;
            char c = this.dc[i2];
            if (c == '@') {
                this.nc = false;
            } else if (Character.isUpperCase(c)) {
                this.cc--;
            }
            if (UR.hs((char) this.buf[this.i * am])) {
                cs();
            }
        }
        this.j = 0;
    }

    public void df(char c) {
        cc();
        ac(c);
    }

    public void df(int i) {
        int i2 = this.j;
        if (i2 == 0) {
            return;
        }
        int i3 = i % i2;
        int[] iArr = this.buf;
        int i4 = this.i;
        int i5 = iArr[(i4 * am) + i3];
        if (i5 == -1 && i3 > 0) {
            i5 = iArr[(i4 * am) + (i3 - 1)];
        }
        char[] cArr = this.dc;
        iArr[i4 * am] = i5;
        cArr[i4] = (char) i5;
        iArr[(i4 * am) + 1] = -1;
    }

    public void df1(char c) {
        cc();
        ac(c);
    }

    public void df2(char c) {
        this.dc[this.i] = c;
    }

    public void eat(int i) {
        int i2 = this.i;
        if (i > i2) {
            i = i2;
        }
        int i3 = i2 - i;
        this.i = i3;
        int[] iArr = this.buf;
        System.arraycopy(iArr, i * am, iArr, 0, (i3 + 1) * am);
        char[] cArr = this.dc;
        System.arraycopy(cArr, i, cArr, 0, this.i + 1);
        this.gac = null;
    }

    public boolean fc(char c) {
        int[] iArr = this.buf;
        char lowerCase = Character.toLowerCase(c);
        for (int i = 0; i < am; i++) {
            if (iArr[i] == lowerCase) {
                return true;
            }
        }
        return false;
    }

    void fg() {
        this.gac1 = null;
        this.i1 = -1;
    }

    public String gac() {
        if (this.gac == null) {
            String strGac1 = gac1();
            if (strGac1 != null) {
                if (M.l.zt == 80) {
                    strGac1 = Zh.pyt(strGac1);
                } else {
                    strGac1 = AP.ime(strGac1).toString();
                    if (!M.l.pp && M.w.ns() && this.i != strGac1.length()) {
                        if (M.lc.l(X.vi)) {
                            M.w.setVi(strGac1);
                        } else {
                            M.w.set(strGac1, false, false);
                        }
                    }
                }
            }
            this.gac = strGac1;
        }
        return this.gac;
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x0043, code lost:
    
        if (kl.ime.oh.V.vni != false) goto L18;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.String gac1() {
        /*
            r5 = this;
            int r0 = r5.i
            if (r0 == 0) goto L94
            char[] r0 = r5.dc
            r1 = 0
            char r0 = r0[r1]
            r2 = 32
            if (r0 > r2) goto Lf
            goto L94
        Lf:
            kl.ime.oh.LC r0 = kl.ime.oh.M.lc
            int[] r0 = r0.ul
            r0 = r0[r1]
            switch(r0) {
                case 24938: goto L4e;
                case 26998: goto L31;
                case 28523: goto L19;
                case 3301738: goto L4e;
                case 3367274: goto L4e;
                case 7235937: goto L4e;
                case 7698802: goto L4e;
                default: goto L18;
            }
        L18:
            goto L57
        L19:
            java.lang.StringBuilder r0 = kl.ime.oh.M.gsb()
            r5.lc()
            char[] r2 = r5.dc
            int r3 = r5.i
            r0.append(r2, r1, r3)
            int r1 = r5.i
            kl.ime.oh.Ko.ime(r0, r1)
            java.lang.String r0 = r0.toString()
            return r0
        L31:
            kl.ime.oh.W r0 = kl.ime.oh.M.w
            boolean r0 = r0.ns()
            if (r0 == 0) goto L57
            kl.ime.oh.V r0 = kl.ime.oh.M.v
            boolean r0 = kl.ime.oh.V.tlx
            if (r0 != 0) goto L45
            kl.ime.oh.V r0 = kl.ime.oh.M.v
            boolean r0 = kl.ime.oh.V.vni
            if (r0 == 0) goto L57
        L45:
            java.lang.CharSequence r0 = kl.ime.oh.Zh.viIme()
            java.lang.String r0 = r0.toString()
            return r0
        L4e:
            kl.ime.oh.CC r0 = kl.ime.oh.Old.dicJa
            kl.ime.oh.Ja r0 = r0.ja
            java.lang.String r0 = r0.jaIme()
            return r0
        L57:
            kl.ime.oh.L r0 = kl.ime.oh.M.l     // Catch: java.lang.Throwable -> L8b
            java.lang.String[] r0 = r0.f9     // Catch: java.lang.Throwable -> L8b
            if (r0 != 0) goto L67
            kl.ime.oh.L r0 = kl.ime.oh.M.l     // Catch: java.lang.Throwable -> L8b
            java.util.ArrayList<java.lang.String> r0 = r0.almc     // Catch: java.lang.Throwable -> L8b
            boolean r0 = r0.isEmpty()     // Catch: java.lang.Throwable -> L8b
            if (r0 != 0) goto L8b
        L67:
            java.lang.StringBuilder r0 = kl.ime.oh.M.gsb()     // Catch: java.lang.Throwable -> L8b
            r2 = 0
        L6c:
            int r3 = r5.i     // Catch: java.lang.Throwable -> L8b
            if (r2 >= r3) goto L86
            char[] r3 = r5.dc     // Catch: java.lang.Throwable -> L8b
            char r3 = r3[r2]     // Catch: java.lang.Throwable -> L8b
            kl.ime.oh.L r4 = kl.ime.oh.M.l     // Catch: java.lang.Throwable -> L8b
            java.lang.String r4 = r4.g(r3)     // Catch: java.lang.Throwable -> L8b
            if (r4 == 0) goto L80
            r0.append(r4)     // Catch: java.lang.Throwable -> L8b
            goto L83
        L80:
            r0.append(r3)     // Catch: java.lang.Throwable -> L8b
        L83:
            int r2 = r2 + 1
            goto L6c
        L86:
            java.lang.String r0 = r0.toString()     // Catch: java.lang.Throwable -> L8b
            return r0
        L8b:
            char[] r0 = r5.dc
            int r2 = r5.i
            java.lang.String r0 = java.lang.String.copyValueOf(r0, r1, r2)
            return r0
        L94:
            r0 = 0
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: kl.ime.oh.W.gac1():java.lang.String");
    }

    public String gacT() {
        return null;
    }

    public boolean hb() {
        return this.i1 != -1;
    }

    public boolean hc(int i) {
        return this.cc >= i;
    }

    public boolean htm() {
        return false;
    }

    char lc() {
        return lc(1);
    }

    char lc(int i) {
        int i2 = this.i;
        if (i2 - i < 0) {
            return (char) 0;
        }
        return this.dc[i2 - i];
    }

    char lcb() {
        try {
            return this.dc[this.i];
        } catch (Throwable unused) {
            return ' ';
        }
    }

    boolean lcs() {
        int i = this.i;
        return i >= 1 && (this.buf[(i - 1) * am] & NS) == NS;
    }

    public boolean mfc(char c) {
        int i;
        char lowerCase = Character.toLowerCase(c);
        for (int i2 = 0; i2 < am && (i = this.buf[i2]) != -1; i2++) {
            if (lowerCase == Character.toLowerCase(i)) {
                return true;
            }
        }
        return false;
    }

    public boolean ml() {
        byte b;
        byte b2 = this.t9;
        if (b2 != 1) {
            return b2 == 0 && (b = this.ml) > 0 && b >= this.i;
        }
        return true;
    }

    public void ms() {
        ac(65568);
        n();
    }

    public void n() {
        if (nf()) {
            int i = this.i + 1;
            this.i = i;
            this.buf[i * am] = -1;
        } else {
            this.i--;
        }
        this.gac = null;
        this.j = 0;
        if (this.i == 2) {
            fg();
        }
    }

    public boolean nr() {
        boolean z = Character.toLowerCase(lc()) != Character.toLowerCase(lcb());
        if (z) {
            n();
        } else {
            this.j = 0;
        }
        return z;
    }

    public boolean ns() {
        int i = this.i;
        if (i == 0) {
            return true;
        }
        int[] iArr = this.buf;
        return iArr[0] < NS && iArr[(i - 1) * am] < NS;
    }

    public String ot() {
        int i = this.i;
        if (i == 0) {
            return null;
        }
        return String.copyValueOf(this.dc, 0, i);
    }

    void res() {
        int i = this.i1;
        if (i != -1) {
            if (this.i < 1) {
                this.cc = this.cc1;
                this.i = i;
                this.j = this.j1;
                System.arraycopy(this.buf1, 0, this.buf, 0, 13);
                this.dc[0] = (char) this.buf[0];
            } else {
                set(this.gac1);
            }
            this.gac = this.gac1;
            if ((lcb() >> '\b') == 248) {
                cc();
            }
        }
        this.i1 = -1;
    }

    public void rs() {
        this.gac = null;
        this.buf[0] = -1;
        this.dc[0] = 0;
        this.ml = (byte) 0;
        this.j = 0;
        this.i = 0;
        this.cc = 0;
        this.ns = 0;
        this.nc = false;
        this.au = false;
    }

    public void set(char c) {
        if (nf()) {
            this.gac = null;
            this.dc[0] = c;
            int[] iArr = this.buf;
            iArr[0] = c;
            iArr[1] = -1;
            this.i = 1;
        }
    }

    public void set(CharSequence charSequence) {
        set(charSequence, false, true);
    }

    public void set(CharSequence charSequence, boolean z, boolean z2) {
        boolean zIv;
        this.gac = null;
        int iMin = Math.min(charSequence.length(), M1);
        int i = 0;
        if (iMin > 1) {
            zIv = UR.iv(charSequence.charAt(1));
            if (!zIv && iMin > 2) {
                zIv = UR.iv(charSequence.charAt(2));
            }
        } else {
            zIv = false;
        }
        while (i < iMin) {
            int iCharAt = charSequence.charAt(i);
            this.dc[i] = (char) iCharAt;
            if (z) {
                if (M.l.zt == 90) {
                    iCharAt &= 8191;
                } else if (zIv) {
                    iCharAt = Character.toUpperCase(iCharAt);
                }
                if (!ns()) {
                    iCharAt |= NS;
                }
            }
            int[] iArr = this.buf;
            int i2 = i * am;
            iArr[i2] = iCharAt;
            if (z2) {
                iArr[i2 + 1] = -1;
            }
            i++;
        }
        this.i = i;
    }

    public void setH(CharSequence charSequence, int i) {
        int length = charSequence.length();
        int i2 = this.i;
        int i3 = (i2 + length) - i;
        if (i3 < 0) {
            return;
        }
        if (i2 > i && M.l.zt != 67) {
            int[] iArr = this.buf;
            int i4 = length + 1;
            System.arraycopy(iArr, i * am, iArr, i4 * am, ((this.i - i) + 1) * am);
            char[] cArr = this.dc;
            System.arraycopy(cArr, i, cArr, i4, (this.i - i) + 1);
            this.dc[length] = ' ';
            int[] iArr2 = this.buf;
            int i5 = length * am;
            iArr2[i5] = 32;
            iArr2[i5 + 1] = -1;
            i3++;
        }
        set(charSequence, true, true);
        this.i = i3;
    }

    public void setVi(CharSequence charSequence) {
        this.gac = null;
        if (this.buf2 == null) {
            this.buf2 = new int[this.buf.length];
        }
        int[] iArr = this.buf2;
        int iMin = Math.min(charSequence.length(), M1);
        for (int i = 0; i < iMin; i++) {
            iArr[i * am] = charSequence.charAt(i);
        }
    }

    public int size() {
        return this.i;
    }

    public void tht() {
        int[] iArr = this.buf;
        iArr[0] = iArr[0] | NS;
        int i = (this.i - 1) * am;
        if (i < 0 || i >= iArr.length) {
            return;
        }
        iArr[i] = iArr[i] | NS;
    }

    public void tl() {
        int[] iArr = this.buf;
        int i = iArr[0];
        if (i < 255) {
            iArr[0] = Character.toLowerCase(i);
        }
    }

    public void tn(int i) {
        int i2 = (this.i - i) * am;
        if (i2 >= 0) {
            int[] iArr = this.buf;
            iArr[i2] = iArr[i2] | NS;
            this.ns++;
        }
    }

    public void u(boolean z) {
        if (this.i <= 0) {
            return;
        }
        int i = 0;
        while (true) {
            int[] iArr = this.buf;
            int i2 = iArr[i];
            if (i2 <= 0) {
                return;
            }
            iArr[i] = z ? Character.toUpperCase(i2) : Character.toLowerCase(i2);
            i++;
        }
    }

    public void up() {
        if (this.ns > 0) {
            return;
        }
        this.buf[am] = -1;
        for (int i = 0; i < am; i++) {
            int[] iArr = this.buf;
            int i2 = iArr[i];
            if (i2 == -1) {
                break;
            }
            iArr[i] = Character.toUpperCase(i2);
        }
        this.j = 0;
        this.cc = 1;
        this.i = 0;
    }
}
