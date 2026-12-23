package kl.ime.oh;

import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public class UD {
    static final byte CMT = 0;
    static final byte DEL = 1;
    static final byte DS = 2;
    static final byte FC = 3;
    static final byte IC = 4;
    static final byte IT = 5;
    static final byte PASTE = 13;
    static final byte SCT = 9;
    static final byte TTC = 10;
    static final byte UC = 11;
    int sz = 100000;
    int oss = 0;
    int ose = 0;
    int nss = 0;
    int nse = 0;
    int cs = 0;
    int ce = 0;
    boolean ns = false;
    LinkedList<I> ud = new LinkedList<>();
    LinkedList<I> rd = new LinkedList<>();

    class I {
        byte a;
        int p1;
        int p2;
        CharSequence s;

        I() {
        }
    }

    public void cmt(CharSequence charSequence) {
        if (!this.ns && charSequence != null) {
            if (this.cs == -1) {
                ds();
                I iNa = na(IT);
                iNa.s = charSequence;
                iNa.p1 = this.nss;
                iNa.p2 = charSequence.length();
                int i = this.nss + iNa.p2;
                this.nss = i;
                this.nse = i;
            } else {
                I iNa2 = na(CMT);
                iNa2.s = charSequence;
                iNa2.p1 = this.cs;
                iNa2.p2 = charSequence.length();
                int i2 = this.cs + iNa2.p2;
                this.nss = i2;
                this.nse = i2;
            }
        }
        M.i.cmt(charSequence);
    }

    public void del(CharSequence charSequence) {
        if (this.ns || charSequence == null) {
            return;
        }
        I iNa = na(DEL);
        iNa.s = charSequence;
        iNa.p1 = Math.min(this.nss, this.nse);
        if (iNa.p1 == -1) {
            iNa.p1 = 0;
        }
        iNa.p2 = charSequence.length();
    }

    public void ds() {
        if (this.nss != this.nse) {
            del(M.i.gst());
        }
    }

    public void fc() {
        if (this.cs != this.ce) {
            CharSequence charSequenceDf = M.c.df();
            if (this.ns || charSequenceDf == null) {
                return;
            }
            I iNa = na(CMT);
            iNa.s = charSequenceDf;
            iNa.p1 = this.cs;
            iNa.p2 = charSequenceDf.length();
            int i = this.cs + iNa.p2;
            this.nss = i;
            this.nse = i;
        }
    }

    public void ic(char c) {
        if (this.ns) {
            return;
        }
        ds();
        I iNa = na(IC);
        iNa.p1 = this.nss;
        iNa.p2 = c;
    }

    public I na(byte b) {
        I i = new I();
        i.a = b;
        this.ud.push(i);
        if (this.ud.size() > this.sz) {
            this.ud.poll();
        }
        this.rd.clear();
        return i;
    }

    public void ous(int i, int i2, int i3, int i4, int i5, int i6) {
        this.oss = i;
        this.ose = i2;
        this.nss = i3;
        this.nse = i4;
        this.cs = i5;
        this.ce = i6;
    }

    public void paste() {
    }

    void rd() {
        if (Old.api(24)) {
            M.i.sdu(true, true, false, 54);
            return;
        }
        if (this.rd.size() == 0) {
            return;
        }
        I iPop = this.rd.pop();
        this.ud.push(iPop);
        byte b = iPop.a;
        if (b == 0) {
            M.i.ic.setComposingText(M.N, 1);
            M.i.ic.setSelection(iPop.p1, iPop.p1);
            M.i.cmt(iPop.s);
            return;
        }
        if (b == 1) {
            M.i.ic.setSelection(iPop.p1, iPop.p1);
            M.i.ic.deleteSurroundingText(0, iPop.p2);
            return;
        }
        if (b == 4) {
            M.i.ic.setComposingText(M.N, 1);
            M.i.ic.setSelection(iPop.p1, iPop.p1);
            M.i.sendKeyChar((char) iPop.p2);
        } else if (b == 5) {
            M.i.ic.setComposingText(M.N, 1);
            M.i.ic.setSelection(iPop.p1, iPop.p1);
            M.i.cmt(iPop.s);
        } else {
            if (b != 11) {
                return;
            }
            M.i.ic.setComposingText(M.N, 1);
            M.i.ic.setSelection(iPop.p1, iPop.p1);
            M.i.ic.setComposingText(iPop.s, 1);
        }
    }

    void rs(int i) {
        this.ud.clear();
        this.rd.clear();
        this.sz = i;
    }

    public void sct() {
        ds();
    }

    public void ttc(CharSequence charSequence, int i, int i2) {
    }

    public void uc(String str) {
        if (this.ns || str == null) {
            return;
        }
        I iNa = na(UC);
        iNa.s = str;
        iNa.p1 = this.nss;
        iNa.p2 = str.length();
    }

    void ud() {
        if (Old.api(24)) {
            M.i.sdu(false, true, false, 54);
            return;
        }
        try {
            if (this.ns) {
                M.msg(M.i, "Undo only supported on Android version 2.3 or above");
            }
            if (this.ce != this.cs) {
                M.i.ic.setComposingText(M.N, 1);
            }
            if (this.ud.size() == 0) {
                return;
            }
            I iPop = this.ud.pop();
            this.rd.push(iPop);
            byte b = iPop.a;
            if (b == 0) {
                M.i.uc(iPop, true);
                return;
            }
            if (b == 1) {
                M.i.ic.setSelection(iPop.p1, iPop.p1);
                M.i.cmt(iPop.s);
                return;
            }
            if (b == 4) {
                M.i.ic.setSelection(iPop.p1, iPop.p1);
                M.i.ic.deleteSurroundingText(0, 1);
            } else if (b == 5) {
                M.i.uc(iPop, false);
            } else {
                if (b != 11) {
                    return;
                }
                M.i.ic.setSelection(iPop.p1, iPop.p1);
                M.i.cmt(iPop.s);
            }
        } catch (Throwable unused) {
        }
    }
}
