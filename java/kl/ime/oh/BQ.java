package kl.ime.oh;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BQ {
    static final String BQlg = "BQ.lg";
    static final String BQlgJa = "BQ.ja";
    static final String BQlgZh = "BQ.zh";
    int[] id = {R.id.i0, R.id.i1, R.id.i2, R.id.i3, R.id.i4, R.id.i5, R.id.i6, R.id.i7, R.id.i8, R.id.i9, R.id.i10, R.id.i11, R.id.i12, R.id.i13, R.id.i14, R.id.i15, R.id.i16, R.id.i17, R.id.i18, R.id.i19, R.id.i20, R.id.i21, R.id.i22};
    int j;
    boolean[] lg;
    boolean[] lgJa;
    boolean[] lgZh;
    int[] xid;
    int[] xidja;
    int[] xidzh;

    public BQ() {
        int[] iArr = {X.en, X.zh, X.ja, X.cs, X.da, X.de, X.es, X.fr, X.it, X.hu, X.nl, X.nb, X.pl, X.pt, X.ro, X.fi, X.sv, X.vi, X.el, X.ru, X.ar, X.fa, X.th};
        this.xid = iArr;
        int[] iArr2 = {X.zh_PY, X.zh_ZY, X.zh_C3, X.zh_BH, X.zh_YP};
        this.xidzh = iArr2;
        int[] iArr3 = {X.jabq1, X.jabq2};
        this.xidja = iArr3;
        this.lg = new boolean[iArr.length];
        this.lgZh = new boolean[iArr2.length];
        this.lgJa = new boolean[iArr3.length];
        this.j = 0;
    }

    void ex() {
        this.j = 0;
        for (int i = 0; i < this.id.length; i++) {
            if (M.bq.lg[i]) {
                int i2 = M.bq.xid[i];
                if (i2 == 24938) {
                    int i3 = 0;
                    while (true) {
                        boolean[] zArr = this.lgJa;
                        if (i3 < zArr.length) {
                            if (zArr[i3]) {
                                int[] iArr = M.lc.ul;
                                int i4 = this.j;
                                this.j = i4 + 1;
                                iArr[i4] = M.bq.xidja[i3];
                            }
                            i3++;
                        }
                    }
                } else if (i2 != 26746) {
                    int[] iArr2 = M.lc.ul;
                    int i5 = this.j;
                    this.j = i5 + 1;
                    iArr2[i5] = M.bq.xid[i];
                } else {
                    for (int i6 = 0; i6 < this.lgZh.length; i6++) {
                        if (M.bq.lgZh[i6]) {
                            int[] iArr3 = M.lc.ul;
                            int i7 = this.j;
                            this.j = i7 + 1;
                            iArr3[i7] = M.bq.xidzh[i6];
                        }
                    }
                }
            }
        }
        if (this.j == 0) {
            int[] iArr4 = M.lc.ul;
            int i8 = this.j;
            this.j = i8 + 1;
            iArr4[i8] = 28261;
        }
        M.lc.ul[this.j] = 0;
    }

    public int gl(List<String> list) {
        for (int i = 0; i < this.id.length; i++) {
            if (M.bq.lg[i]) {
                int i2 = M.bq.xid[i];
                if (i2 == 24938) {
                    int i3 = 0;
                    while (true) {
                        boolean[] zArr = this.lgJa;
                        if (i3 < zArr.length) {
                            if (zArr[i3]) {
                                list.add(M.bq.xidja[i3] == 3367274 ? "日本語がな" : X.dn(M.bq.xidja[i3]));
                            }
                            i3++;
                        }
                    }
                } else if (i2 != 26746) {
                    list.add(X.dn(M.bq.xid[i]));
                } else {
                    for (int i4 = 0; i4 < this.lgZh.length; i4++) {
                        if (M.bq.lgZh[i4]) {
                            list.add(X.dn(M.bq.xidzh[i4]));
                        }
                    }
                }
            }
        }
        return list.size();
    }

    boolean hs(boolean[] zArr) {
        for (boolean z : zArr) {
            if (z) {
                return true;
            }
        }
        return false;
    }

    public void init() {
        if (this.j != 0) {
            return;
        }
        ls();
        ex();
    }

    void ls() {
        ls(BQlg, "1---", this.lg);
        ls(BQlgZh, "----", this.lgZh);
        ls(BQlgJa, "--", this.lgJa);
    }

    void ls(String str, String str2, boolean[] zArr) {
        ls(S.s.g(str, str2), zArr);
    }

    void ls(String str, boolean[] zArr) {
        for (int i = 0; i < str.length(); i++) {
            zArr[i] = str.charAt(i) == '1';
        }
    }

    void ss(String str) {
        S.s.s(BQlg, str);
        ls(str, this.lg);
    }

    void ssLg(String str, String str2, boolean[] zArr) {
        S.s.s(str, str2);
        ls(str2, zArr);
    }
}
