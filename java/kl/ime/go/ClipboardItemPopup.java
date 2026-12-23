package kl.ime.go;

import android.content.ClipData;
import android.os.Handler;
import android.os.Looper;
import java.util.LinkedList;
import kl.ime.oh.CM;
import kl.ime.oh.V;

/* JADX INFO: loaded from: classes.dex */
public final class ClipboardItemPopup {
    private static boolean sFired;
    private static final Handler sHandler = new Handler(Looper.getMainLooper());
    private static Runnable sPending;

    class HoldTask implements Runnable {
        final CM val$cm;
        final int val$idx;
        final V val$v;

        HoldTask(CM cm, V v, int i) {
            this.val$cm = cm;
            this.val$v = v;
            this.val$idx = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            ClipboardItemPopup.onHoldFired(this.val$cm, this.val$v, this.val$idx);
        }
    }

    public static void cancel() {
        Runnable runnable = sPending;
        if (runnable != null) {
            sHandler.removeCallbacks(runnable);
            sPending = null;
        }
    }

    public static boolean consumeLongPress() {
        cancel();
        boolean z = sFired;
        sFired = false;
        return z;
    }

    public static void onDown(CM cm, V v, int i) {
        cancel();
        sFired = false;
        if (cm == null || v == null || i < 0) {
            return;
        }
        HoldTask holdTask = new HoldTask(cm, v, i);
        sPending = holdTask;
        sHandler.postDelayed(holdTask, 450L);
    }

    static void onHoldFired(CM cm, V v, int i) {
        sPending = null;
        sFired = true;
        if (cm != null) {
            try {
                LinkedList<ClipData> linkedList = cm.l;
                if (linkedList == null || i < 0 || i >= linkedList.size()) {
                    return;
                }
                linkedList.remove(i);
                ModernKit.persistClipboardList(cm);
                if (v != null) {
                    v.iv();
                }
            } catch (Throwable unused) {
            }
        }
    }
}
