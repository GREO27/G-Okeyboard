package kl.ime.oh;

import android.graphics.Bitmap;
import android.graphics.Canvas;

/* JADX INFO: loaded from: classes.dex */
public class D {
    Bitmap b;
    Canvas c;
    Canvas c3;
    byte cc = 6;
    boolean nrd = true;

    void rs() {
        this.nrd = true;
        Bitmap bitmap = this.b;
        if (bitmap != null) {
            bitmap.recycle();
            this.b = null;
        }
    }

    public void rs1() {
        this.cc = (byte) 6;
        M.v.dha();
        rs();
    }
}
