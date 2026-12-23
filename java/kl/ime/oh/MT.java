package kl.ime.oh;

import android.text.method.MetaKeyKeyListener;
import android.view.KeyEvent;
import android.view.inputmethod.InputConnection;

/* JADX INFO: loaded from: classes.dex */
class MT extends MetaKeyKeyListener {
    private static final int LOCKED_SHIFT = 8;
    private static final int META_ALTR_LOCKED = 2048;
    private static final long META_ALTR_MASK = 8830586980360L;
    private static final int META_ALTR_ON = 8;
    private static final long META_ALTR_PRESSED = 34359738368L;
    private static final long META_ALTR_RELEASED = 8796093022208L;
    private static final long META_ALTR_USED = 134217728;
    private static final long META_ALT_MASK = 2207646745090L;
    private static final long META_ALT_PRESSED = 8589934592L;
    private static final long META_ALT_RELEASED = 2199023255552L;
    private static final long META_ALT_USED = 33554432;
    private static final long META_CAP_PRESSED = 4294967296L;
    private static final long META_CAP_RELEASED = 1099511627776L;
    private static final long META_CAP_USED = 16777216;
    private static final long META_SHIFT_MASK = 1103823372545L;
    private static final long META_SYM_MASK = 4415293490180L;
    private static final long META_SYM_PRESSED = 17179869184L;
    private static final long META_SYM_RELEASED = 4398046511104L;
    private static final long META_SYM_USED = 67108864;
    private static final int PRESSED_SHIFT = 32;
    private static final int RELEASED_SHIFT = 40;
    private static final int USED_SHIFT = 24;
    long st = 0;
    private boolean stky = true;
    private boolean ma = false;
    boolean stk = true;

    MT() {
    }

    private long handleKeyDown(long j, int i) {
        long j2;
        if (i == 63) {
            return press(j, 4, META_SYM_MASK);
        }
        if (i != 78) {
            if (i != 115) {
                switch (i) {
                    case 57:
                        break;
                    case 58:
                        j2 = 8;
                        break;
                    case 59:
                    case 60:
                        return press(j, 1, META_SHIFT_MASK);
                    default:
                        return j;
                }
            } else {
                j2 = 256;
                if ((j & 256) != 0) {
                    return j & (-257);
                }
            }
            return j | j2;
        }
        return press(j, 2, META_ALT_MASK);
    }

    private long handleKeyUp(long j, int i) {
        if (i == 59 || i == 60) {
            return release(j, 1, META_SHIFT_MASK);
        }
        if (i == 57 || i == 78) {
            return release(j, 2, META_ALT_MASK);
        }
        if (i == 58) {
            j &= -9;
            aakp(M.i.ic);
        }
        long j2 = j;
        return i == 63 ? release(j2, 4, META_SYM_MASK) : j2;
    }

    private long press(long j, int i, long j2) {
        if (!this.stk) {
            return j | ((long) i);
        }
        long j3 = i;
        long j4 = j3 << 32;
        if ((j & j4) == 0) {
            long j5 = j3 << 40;
            if ((j & j5) != 0) {
                return (j & (~j2)) | j3 | (j3 << 8);
            }
            if ((j & (j3 << 24)) == 0) {
                return (j & (j3 << 8)) != 0 ? j & (~j2) : (j | j3 | j4) & (~j5);
            }
        }
        return j;
    }

    private long release(long j, int i, long j2) {
        long j3;
        if (!this.stk) {
            long j4 = j & ((long) (~i));
            aakp(M.i.ic);
            return j4;
        }
        long j5 = i;
        if (((j5 << 24) & j) != 0) {
            j3 = ~j2;
        } else {
            long j6 = j5 << 32;
            if ((j & j6) == 0) {
                return j;
            }
            j = j | j5 | (j5 << 40);
            j3 = ~j6;
        }
        return j & j3;
    }

    public void aakp(InputConnection inputConnection) {
        if (this.stky) {
            long j = this.st;
            if ((META_ALTR_PRESSED & j) != 0) {
                this.st = (j & (-8830586980361L)) | 134217736;
            } else if ((META_ALTR_RELEASED & j) != 0) {
                this.st = j & (-8830586980361L);
            }
            this.st = adjustMetaAfterKeypress(this.st);
        } else {
            this.st = 0L;
        }
        if (inputConnection != null) {
            if (getMetaState(this.st, 1) == 0) {
                inputConnection.clearMetaKeyStates(1);
            }
            if (getMetaState(this.st, 2) == 0) {
                inputConnection.clearMetaKeyStates(2);
            }
        }
    }

    public boolean alt() {
        return b(514);
    }

    public boolean altr() {
        return b(8);
    }

    public boolean b(int i) {
        return 0 != (this.st & ((long) i));
    }

    public boolean g(int i) {
        return MetaKeyKeyListener.getMetaState(this.st, i) != 0;
    }

    public char guc(KeyEvent keyEvent) {
        return (char) keyEvent.getUnicodeChar(MetaKeyKeyListener.getMetaState(this.st));
    }

    public boolean kd(int i) {
        if (this.ma && i == 58) {
            i = 57;
        }
        long j = this.st;
        this.st = handleKeyDown(j, i);
        M.k.ss();
        return this.st != j;
    }

    public boolean ku(int i) {
        if (this.ma && i == 58) {
            i = 57;
        }
        long j = this.st;
        this.st = handleKeyUp(j, i);
        M.k.ss();
        return this.st != j;
    }

    public boolean uc() {
        return b(1048833);
    }
}
