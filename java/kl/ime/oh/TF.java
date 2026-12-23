package kl.ime.oh;

import android.content.Context;
import android.graphics.Typeface;

/* JADX INFO: loaded from: classes.dex */
public class TF {
    static int pn;
    static Context xfc;
    boolean asc = false;
    boolean sf = false;
    Typeface tf1;
    Typeface tf2;
    Typeface tf3;
    Typeface tf4;
    Typeface tf5;
    Typeface tf6;
    Typeface tf7;
    Typeface tf8;
    Typeface tf9;

    public TF() {
    }

    TF(Context context) {
        xfc = context;
    }

    public static Typeface gf(String str) {
        try {
            return Typeface.createFromAsset(xfc.getAssets(), str);
        } catch (Throwable unused) {
            M.i.tf = null;
            return Typeface.DEFAULT;
        }
    }

    public Typeface xtf(char c) {
        if (this.sf || (this.asc && M.lc.me() == pn)) {
            if (this.tf4 == null) {
                this.tf4 = gf("1.ttf");
            }
            return this.tf4;
        }
        if (c < 255) {
            return Typeface.DEFAULT;
        }
        if (M.lc.l(X.my)) {
            if (this.tf4 == null) {
                this.tf4 = gf(M.i.zw ? "Z.ttf" : "1.ttf");
            }
            return this.tf4;
        }
        if (UR.jv(c)) {
            if (this.tf5 == null) {
                this.tf5 = gf("fonts/jv.ttf");
            }
            return this.tf5;
        }
        if (UR.ban(c)) {
            if (this.tf6 == null) {
                this.tf6 = gf("fonts/ban.ttf");
            }
            return this.tf6;
        }
        if (UR.mn(c)) {
            if (this.tf7 == null) {
                this.tf7 = gf("fonts/mn.ttf");
            }
            return this.tf7;
        }
        if (UR.syr(c)) {
            if (this.tf8 == null) {
                this.tf8 = gf("fonts/src.ttf");
            }
            return this.tf8;
        }
        if (UR.lis(c)) {
            if (this.tf9 == null) {
                this.tf9 = gf("fonts/lis.ttf");
            }
            return this.tf9;
        }
        if (UR.xf1(c)) {
            if (this.tf2 == null) {
                this.tf2 = gf("fonts/in.ttf");
            }
            return this.tf2;
        }
        if (UR.xf2(c)) {
            if (this.tf1 == null) {
                this.tf1 = gf("fonts/iwArTh.ttf");
            }
            return this.tf1;
        }
        if (this.tf3 == null) {
            this.tf3 = gf("fonts/djv.ttf");
        }
        return this.tf3;
    }
}
