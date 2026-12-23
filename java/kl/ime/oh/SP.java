package kl.ime.oh;

import android.app.Activity;
import android.graphics.Paint;
import android.os.Bundle;
import android.text.ClipboardManager;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.SeekBar;
import android.widget.TextView;
import kl.ime.go.GOKSettingsUI;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public class SP extends Activity {
    private View.OnTouchListener sbotl = new View.OnTouchListener() { // from class: kl.ime.oh.SP.1
        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            if (motionEvent.getAction() != 1) {
                return false;
            }
            M.v.ss();
            return false;
        }
    };
    private View.OnClickListener ocl = new View.OnClickListener() { // from class: kl.ime.oh.SP.2
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            try {
                ClipboardManager clipboardManager = (ClipboardManager) SP.this.getSystemService("clipboard");
                int id = view.getId();
                if (id == R.id.i2) {
                    clipboardManager.setText(M.v.cc.getText());
                } else if (id == R.id.i3) {
                    M.v.co[M.v.ci] = (int) Long.parseLong(clipboardManager.getText().toString(), 16);
                    SP.this.ci();
                }
            } catch (Throwable unused) {
            }
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public void ci() {
        M.v.gc();
        osbcl(R.id.r, M.v.r);
        osbcl(R.id.g, M.v.g1);
        osbcl(R.id.b, M.v.b);
        osbcl(R.id.o, M.v.o);
        ib(R.id.i2);
        ib(R.id.i3);
        if (M.v.ci < 6 || M.v.ci > 9) {
            findViewById(R.id.ra1).setVisibility(4);
        } else {
            osbcl1(R.id.ra, M.k.ra[M.v.ci - 6] * 2);
        }
    }

    private Button ib(int i) {
        Button button = (Button) findViewById(i);
        button.setOnClickListener(this.ocl);
        return button;
    }

    private void osbcl(int i, int i2) {
        osbcl1(i, (i2 * 100) / 255);
    }

    private void osbcl1(int i, int i2) {
        SeekBar seekBar = (SeekBar) findViewById(i);
        if (seekBar == null) {
            return;
        }
        seekBar.setOnSeekBarChangeListener(M.v.sbcl);
        seekBar.setOnTouchListener(this.sbotl);
        seekBar.setProgress(i2);
    }

    private void stl() {
        cb(R.id.sal, M.k.sal1);
        cb(R.id.auc, M.k.auc);
        cb(R.id.wp, M.v.wp);
        cb(R.id.ss1, M.k.sh);
        int i = R.id.fb;
        V v = M.v;
        cb(i, V.fb);
        osbcl1(R.id.kh, M.k.gh);
        osbcl1(R.id.kw, M.k.gw);
        osbcl1(R.id.pd, M.k.pd);
        osbcl1(R.id.th, M.k.th1);
        osbcl1(R.id.bh, M.v.bh);
        osbcl1(R.id.bm, M.v.bm);
        osbcl1(R.id.tm, M.v.tm);
        osbcl1(R.id.brh, M.v.brh);
        osbcl1(R.id.kyrd, (int) ((M.k.rx * 100.0f) / 30.0f));
        osbcl1(R.id.fntsz, M.k.fs - 50);
        osbcl1(R.id.fntsz2, M.k.fs2 - 50);
    }

    void cb(int i, boolean z) {
        CheckBox checkBox = (CheckBox) findViewById(i);
        checkBox.setChecked(z);
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: kl.ime.oh.SP.3
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                int id = compoundButton.getId();
                if (id == R.id.ds) {
                    V v = M.v;
                    V.ds = z2;
                } else if (id == R.id.fd) {
                    V v2 = M.v;
                    V.fd = z2;
                } else if (id == R.id.wp) {
                    M.v.wp = z2;
                    M.v.mPv.swp();
                } else if (id == R.id.ss1) {
                    M.k.sh = z2;
                    M.v.iv();
                } else if (id == R.id.fb) {
                    V v3 = M.v;
                    V.fb = z2;
                    Paint paint = V.p;
                    V v4 = M.v;
                    paint.setFakeBoldText(V.fb);
                    M.v.iv();
                } else if (id == R.id.auc) {
                    M.k.auc = z2;
                    M.v.iv();
                } else if (id == R.id.sal) {
                    M.k.sal1 = z2;
                    M.v.iv();
                }
                M.v.ss();
            }
        });
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        GOKSettingsUI.finishWithFastSlide(this);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (ModernKit.handleCustomColorActivity(this)) {
            return;
        }
        try {
            Bundle extras = getIntent().getExtras();
            if (extras != null) {
                int i = extras.getInt("co");
                if (i > 0) {
                    setContentView(R.layout.co);
                    M.v.ci = i - 1;
                    M.v.cc = (TextView) findViewById(R.id.cc);
                    ci();
                    ModernKit.setupModernColorPicker(this);
                } else {
                    setContentView(R.layout.la1);
                    stl();
                }
            } else {
                setContentView(R.layout.sz1);
                stl();
                int i2 = R.id.ds;
                V v = M.v;
                cb(i2, V.ds);
                int i3 = R.id.fd;
                V v2 = M.v;
                cb(i3, V.fd);
                osbcl1(R.id.x, (M.v.mX * 100) / M.dm.widthPixels);
                osbcl1(R.id.y, (M.v.mY * 100) / M.dm.heightPixels);
                osbcl1(R.id.w, (M.v.mW * 100) / M.dm.widthPixels);
                osbcl1(R.id.h, (M.v.mH * 100) / M.dm.heightPixels);
            }
            M.i.sk();
        } catch (Throwable th) {
            if (M.i != null) {
                M.err(th);
            }
            finish();
        }
    }

    @Override // android.app.Activity
    public void onPause() {
        super.onPause();
        M.v.ss();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        GOKSettingsUI.applyResumeSlideIfNeeded(this);
    }
}
