package kl.ime.oh;

import android.os.Bundle;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public class IEUD extends IE {
    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        this.s = ModernKit.exportUserDictionaryFast(this);
        super.onCreate(bundle);
        s();
    }

    @Override // kl.ime.oh.IE, java.lang.Runnable
    public void run() {
        ModernKit.importUserDictionaryFast(this, this.s);
    }
}
