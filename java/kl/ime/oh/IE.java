package kl.ime.oh;

import android.app.Activity;
import android.text.ClipboardManager;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.text.SimpleDateFormat;
import java.util.Date;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public abstract class IE extends Activity implements View.OnClickListener, Runnable {
    public TextView et;
    public String s;
    protected Thread t;

    protected boolean ct() {
        Thread thread = this.t;
        if (thread == null || !thread.isAlive()) {
            return false;
        }
        M.msg(this, "Please wait...");
        return true;
    }

    protected String fn() {
        return new SimpleDateFormat("YYYYMMDD").format((Date) new java.sql.Date(System.currentTimeMillis()));
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        try {
            if (M.i != null && !ct()) {
                ClipboardManager clipboardManager = (ClipboardManager) getSystemService("clipboard");
                if (clipboardManager == null) {
                    M.msg(this, "Error: Can't open clipboard service");
                    return;
                }
                if (view.getId() == R.id.share) {
                    try {
                        V.sh(this.s, fn() + ".mok.txt");
                        return;
                    } catch (Throwable unused) {
                        V.sh(this.s, null);
                        return;
                    }
                }
                if (view.getId() == R.id.copy) {
                    clipboardManager.setText(this.s);
                    M.msg(this, "Copied");
                    return;
                }
                if (view.getId() != R.id.paste) {
                    if (view.getId() == R.id.save) {
                        if (!(this instanceof IESet)) {
                            M.msg(this, R.string.ie2);
                        }
                        onSave();
                        return;
                    }
                    return;
                }
                CharSequence text = clipboardManager.getText();
                if (text != null) {
                    String string = text.toString();
                    this.s = string;
                    this.et.setText(string);
                    M.msg(this, "Pasted");
                }
            }
        } catch (Throwable th) {
            M.err(th);
        }
    }

    @Override // android.app.Activity
    public void onPause() {
        if (ct()) {
            try {
                this.t.join();
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
        super.onPause();
    }

    public void onSave() {
        Thread thread = new Thread(this);
        this.t = thread;
        thread.run();
        if (M.i != null) {
            M.i.pn = null;
        }
    }

    @Override // java.lang.Runnable
    public void run() {
    }

    public void s() {
        View viewInflate = getLayoutInflater().inflate(R.layout.ie, (ViewGroup) null);
        setContentView(viewInflate);
        TextView textView = (TextView) findViewById(R.id.ebox);
        this.et = textView;
        textView.setText(this.s);
        viewInflate.findViewById(R.id.share).setOnClickListener(this);
        viewInflate.findViewById(R.id.copy).setOnClickListener(this);
        viewInflate.findViewById(R.id.paste).setOnClickListener(this);
        viewInflate.findViewById(R.id.save).setOnClickListener(this);
        ModernKit.setupIEActivity(this);
    }
}
