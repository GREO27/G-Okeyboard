package kl.ime.oh;

import android.os.Handler;
import android.os.Message;
import android.view.MotionEvent;

/* JADX INFO: loaded from: classes.dex */
public class TE {
    static int rt = 100;
    static int to = 400;
    byte d;
    protected int dxy2;
    public MotionEvent me;
    int to1;
    public int x;
    public int x3;
    public int y;
    public int y1;
    int y2;
    public int y3;
    public int x1 = -1;
    int x2 = -1;
    T t = new T();

    class T extends Handler {
        static final int LP = 0;
        static final int MT = 2;
        boolean dr;
        boolean lp;
        public boolean mt;

        T() {
        }

        public void c(int i) {
            removeMessages(i);
        }

        public void dr() {
            this.dr = true;
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                TE.this.hm(message);
            } catch (Throwable th) {
                M.err(th);
            }
        }

        public void lp(long j) {
            c(0);
            sendMessageDelayed(obtainMessage(0), j);
        }

        public void mt(int i) {
            c(2);
            sendMessageDelayed(obtainMessage(2), ((i * 400) / 100) + 200);
        }
    }

    private static int dr(int i, int i2, int i3, int i4, int i5, int i6) {
        if (i6 <= i) {
            return -1;
        }
        if (i4 > i5) {
            return i2 < 0 ? 0 : 2;
        }
        return i3 < 0 ? 1 : 3;
    }

    private static int dr8(int i, int i2, int i3, int i4, int i5, int i6, int i7) {
        if (i6 <= i) {
            return -1;
        }
        int i8 = i4 > i5 ? (i3 * 100) / i2 : (i2 * 100) / i3;
        if (i8 > i7) {
            return i2 > 0 ? 6 : 4;
        }
        if (i8 < (-i7)) {
            return i2 > 0 ? 5 : 7;
        }
        return -2;
    }

    public void ad() {
        this.d = (byte) (this.d + 1);
        this.to1 = rt;
        this.t.lp(to);
    }

    public void ad(float f, float f2) {
        this.x = (int) f;
        this.y = (int) f2;
        ad();
    }

    public void apd() {
        if (this.t.lp) {
            return;
        }
        this.t.mt = true;
        this.x = (int) this.me.getX(1);
        this.y = (int) this.me.getY(1);
        ad();
        this.t.c(0);
    }

    public void apu() {
        au();
    }

    public void au() {
        this.d = (byte) (this.d - 1);
        this.t.c(0);
    }

    void cp(MotionEvent motionEvent) {
        this.me = motionEvent;
        this.x = (int) motionEvent.getX();
        this.y = (int) this.me.getY();
    }

    public int dr(int i, char[] cArr) {
        int iDr;
        int i2 = this.x - this.x1;
        int i3 = this.y - this.y1;
        int i4 = i2 * i2;
        int i5 = i3 * i3;
        int i6 = i4 + i5;
        this.dxy2 = i6;
        if (cArr == null || cArr.length <= 6) {
            return dr(i, i2, i3, i4, i5, i6);
        }
        int iDr8 = dr8(i, i2, i3, i4, i5, i6, 38);
        if (iDr8 == -2 && (((iDr = (iDr8 = dr(i, i2, i3, i4, i5, this.dxy2)) + 2) >= cArr.length || cArr[iDr] == ' ') && (iDr8 = dr8(i, i2, i3, i4, i5, this.dxy2, 3)) == -2)) {
            return dr(i, i2, i3, i4, i5, this.dxy2);
        }
        int i7 = iDr8 + 2;
        return (i7 >= cArr.length || cArr[i7] == ' ') ? dr(i, i2, i3, i4, i5, this.dxy2) : iDr8;
    }

    int fe(int i, int i2) {
        int i3 = i - this.x2;
        int i4 = i2 - this.y2;
        return (i3 * i3) + (i4 * i4);
    }

    void hm(Message message) {
    }

    public void rs() {
        this.y1 = -1;
        this.x1 = -1;
        this.y2 = -1;
        this.x2 = -1;
        this.d = (byte) 0;
    }

    public void rs1() {
        this.y1 = -1;
        this.x1 = -1;
        this.y2 = -1;
        this.x2 = -1;
    }
}
