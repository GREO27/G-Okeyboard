package kl.ime.oh;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public class Th extends Drawable {
    static int[][] co;
    private static final int[] co0;
    private static final int[] co1;
    private final int i;

    static {
        int[] iArr = {-536209122, 0, -1, 16777215, -10259076, -6695215, 0, 33554432, 0, 0, 1996488704, -1, 1023410176, -4210756, -1431452461, 0, 1066842052, 0, 0};
        co0 = iArr;
        int[] iArr2 = {-186062115, -16777216, -1, -1, -10921127, -35584, 0, 0, -16777216, 0, -35584, -1, 655360, 0, 0, 0, 0, 0, 0};
        co1 = iArr2;
        co = new int[][]{iArr, iArr2};
    }

    public Th(int i) {
        this.i = i;
    }

    static void set(int i) {
        M.v.set(co[i]);
        M.v.ss();
        M.v.iv();
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        M.v.sve();
        M.v.set(co[this.i], canvas.getHeight(), canvas.getWidth());
        M.k.d1.rs();
        M.v.d(canvas);
        M.k.d1.rs();
        M.v.res();
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return 255;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }
}
