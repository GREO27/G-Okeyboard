package kl.ime.oh;

/* JADX INFO: loaded from: classes.dex */
public class HK {
    private int i;
    private int r;
    int sc;

    private void tr(int i, int i2, int i3) {
        if (UR.ir(this.sc, i, i2)) {
            this.r = i3;
            this.i = this.sc - i;
        }
    }

    public char g() {
        int i = this.sc;
        if (i == 14) {
            return (char) 2;
        }
        if (i == 28) {
            return (char) 7;
        }
        if (i == 42 || i == 54) {
            return (char) 1;
        }
        if (i == 57) {
            return ' ';
        }
        tr();
        try {
            if (this.r != -1) {
                char cG = M.l.g(M.k.st, this.r, (M.l.g(M.k.st, this.r, 0) >> '\b') == 248 ? this.i + 1 : this.i);
                if ((cG >> '\b') == 248) {
                    return (char) 0;
                }
                return cG;
            }
        } catch (Throwable unused) {
        }
        return (char) 0;
    }

    void tr() {
        this.r = -1;
        tr(2, 14, 0);
        if (this.r == -1) {
            tr(16, 27, 1);
        }
        if (this.r == -1) {
            tr(30, 40, 2);
        }
        if (this.r == -1) {
            tr(44, 53, 3);
        }
    }
}
