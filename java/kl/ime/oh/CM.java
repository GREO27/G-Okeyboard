package kl.ime.oh;

import android.content.ClipData;
import android.content.ClipboardManager;
import java.util.LinkedList;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public class CM {
    private static final int CBLM = 200;
    private static final String DOTS = "…";
    public static boolean pp;
    private ClipboardManager.OnPrimaryClipChangedListener mPrimaryChangeListener;
    public int sz;
    public LinkedList<ClipData> l = new LinkedList<>();
    public long pt = 0;
    private ClipboardManager mClipboard = (ClipboardManager) M.i.getSystemService("clipboard");

    CM() {
        ClipboardManager.OnPrimaryClipChangedListener onPrimaryClipChangedListener = new ClipboardManager.OnPrimaryClipChangedListener() { // from class: kl.ime.oh.CM.1
            @Override // android.content.ClipboardManager.OnPrimaryClipChangedListener
            public void onPrimaryClipChanged() {
                try {
                    CM.this.updateClipData();
                } catch (Throwable unused) {
                }
            }
        };
        this.mPrimaryChangeListener = onPrimaryClipChangedListener;
        this.mClipboard.addPrimaryClipChangedListener(onPrimaryClipChangedListener);
        icb();
    }

    private void icb() {
        ModernKit.initClipboard(this, this.mClipboard);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateClipData() {
        ModernKit.onClipboardUpdated(this, this.mClipboard);
    }

    void d() {
        this.mClipboard.removePrimaryClipChangedListener(this.mPrimaryChangeListener);
    }

    public CharSequence g(int i) {
        ClipData clipData;
        if (i < this.l.size() && (clipData = this.l.get(i)) != null) {
            return clipData.getItemAt(0).getText();
        }
        return null;
    }

    public CharSequence[] g() {
        int size = this.l.size();
        CharSequence[] charSequenceArr = new CharSequence[size];
        StringBuilder sbGsb = M.gsb();
        for (int i = 0; i < size; i++) {
            CharSequence charSequenceG = g(i);
            charSequenceArr[i] = charSequenceG;
            if (charSequenceG == null) {
                charSequenceArr[i] = M.N;
            } else {
                sbGsb.setLength(0);
                sbGsb.append("\n");
                sbGsb.append(charSequenceArr[i]);
                if (sbGsb.length() > CBLM) {
                    sbGsb.setLength(CBLM);
                    sbGsb.append(DOTS);
                }
                sbGsb.append("\n");
                charSequenceArr[i] = sbGsb.toString();
            }
        }
        return charSequenceArr;
    }

    public ClipData p(int i) {
        return ModernKit.onClipboardPicked(this, this.mClipboard, i);
    }

    public void rs() {
        this.l.clear();
        ModernKit.clearClipboardHistory();
    }
}
