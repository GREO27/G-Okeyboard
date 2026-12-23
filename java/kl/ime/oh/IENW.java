package kl.ime.oh;

import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public class IENW extends IE {
    private static final String d1 = "__";
    private static final String d2 = "::";

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        if (M.c.nw == null) {
            finish();
        } else {
            this.s = M.c.nw.exp();
        }
        super.onCreate(bundle);
        s();
    }

    @Override // kl.ime.oh.IE, java.lang.Runnable
    public void run() {
        M.c.nw.imp(this.s, getBaseContext());
    }
}
