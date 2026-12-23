package kl.ime.oh;

import android.content.BroadcastReceiver;
import android.content.ClipData;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.res.AssetManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.inputmethodservice.AbstractInputMethodService;
import android.inputmethodservice.InputMethodService;
import android.media.AudioManager;
import android.media.AudioTrack;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.SystemClock;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.style.CharacterStyle;
import android.text.style.ForegroundColorSpan;
import android.text.style.UnderlineSpan;
import android.util.DisplayMetrics;
import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.CompletionInfo;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.ExtractedText;
import android.view.inputmethod.ExtractedTextRequest;
import android.view.inputmethod.InlineSuggestionsRequest;
import android.view.inputmethod.InlineSuggestionsResponse;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputMethodManager;
import android.widget.Toast;
import java.text.NumberFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import kl.ime.go.CalcEngine;
import kl.ime.go.GOKSettingsUI;
import kl.ime.go.ImeNavColor;
import kl.ime.go.ModernKit;
import kl.ime.go.UserDictAutoText;

/* JADX INFO: loaded from: classes.dex */
public class I extends InputMethodService {
    private static final String HO = "com.google.android.talk";
    static final String LSC = ".L";
    static final String MA = "kl.myscript";
    public static final String MY = "klye.plugin.my";
    private static final String ZW = "org.firstmm.browser";
    public static boolean crc = true;
    private static final String emj = "kl.emjdec";
    private static boolean okd = false;
    static long slp = 7;
    static final long slp_ = 7;
    private static final CharacterStyle spRed = new ForegroundColorSpan(-2293760);
    private static final CharacterStyle spul = new UnderlineSpan();
    boolean ap;
    boolean apfr;
    public String[] bk;
    CharSequence cl;
    protected boolean clc;
    public CM cm;
    public AssetManager ec;
    public boolean es;
    public boolean gml;
    public boolean ho;
    boolean hs;
    boolean hwk;
    public char hyp;
    InputConnection ic;
    boolean im;
    InputMethodManager imm;
    public String lc;
    private AudioManager mAudioManager;
    private boolean mSilentMode;
    IBinder mToken;
    public boolean nwp;
    boolean obc;
    char pc;
    public String pn;
    char ppc;
    CharSequence prw;
    CharSequence prw1;
    CharSequence prw2;
    int se;
    SE se1;
    int seb;
    int see;
    int shk;
    long shs;
    String sp2_;
    private SensorEventListener ss;
    private boolean ssg;
    TF tf;
    String ul;
    String ul2;
    public boolean vo;
    public MT m = new MT();
    boolean zw = false;
    boolean p1 = false;
    public boolean asw = false;
    UD ud = new UD();
    public boolean aA = true;
    public boolean pr = false;
    boolean p = true;
    boolean ttc = true;
    boolean as = true;
    boolean pwp = false;
    byte pwlm = 3;
    boolean sc = true;
    boolean em = false;
    boolean nm = false;
    boolean wb = false;
    boolean pw = false;
    boolean pw1 = false;
    public boolean ac = true;
    public boolean acx = false;
    public boolean acx2 = false;
    public boolean cc = false;
    HK hk = new HK();
    boolean ca = false;
    boolean ps = true;
    boolean hko = true;
    boolean ihk = false;
    int npc = 1;
    boolean sud = true;
    int sb = 0;
    ExtractedTextRequest etr = new ExtractedTextRequest();
    boolean scv = false;
    int awd = 10;
    int th = 300;
    T t = new T();
    boolean fs = false;
    int ous = 0;
    private String[] calc = {null, null, null};
    private BroadcastReceiver mReceiver = new BroadcastReceiver() { // from class: kl.ime.oh.I.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            I.this.updateRingerMode();
        }
    };
    private CharSequence ct = M.N;
    private int pcb = 50;
    public boolean t9a = false;
    public boolean t9t = true;
    private boolean isp = false;
    public boolean isbs = false;
    public boolean isas = true;
    byte vd = 0;
    boolean vud = false;
    boolean vdd = false;
    SpannableStringBuilder sps = new SpannableStringBuilder();

    public class MyInputMethodImpl extends InputMethodService.InputMethodImpl {
        public MyInputMethodImpl() {
            super(I.this);
        }

        @Override // android.inputmethodservice.InputMethodService.InputMethodImpl, android.view.inputmethod.InputMethod
        public void attachToken(IBinder iBinder) {
            super.attachToken(iBinder);
            if (I.this.mToken == null) {
                I.this.mToken = iBinder;
            }
        }
    }

    public class SE {
        final AudioTrack audioTrack;
        private final byte[] generatedSnd;
        private final int duration = 150;
        private final int sampleRate = 8000;
        private final int numSamples = 1200;
        private final double[] sample = new double[1200];
        private final double freqOfTone = 340.0d;
        int t = 8000;

        SE() {
            byte[] bArr = new byte[2400];
            this.generatedSnd = bArr;
            this.audioTrack = new AudioTrack(3, 8000, 4, 2, bArr.length, 0);
            for (int i = 0; i < 1200; i++) {
                this.sample[i] = Math.sin((((double) i) * 6.283185307179586d) / 23.529411764705884d);
            }
            int i2 = 0;
            for (double d : this.sample) {
                short s = (short) (d * 32767.0d);
                byte[] bArr2 = this.generatedSnd;
                int i3 = i2 + 1;
                bArr2[i2] = (byte) (s & 255);
                i2 += 2;
                bArr2[i3] = (byte) ((s & 65280) >>> 8);
            }
            AudioTrack audioTrack = this.audioTrack;
            byte[] bArr3 = this.generatedSnd;
            audioTrack.write(bArr3, 0, bArr3.length);
        }

        void ps(char c) {
            this.audioTrack.stop();
            this.audioTrack.reloadStaticData();
            this.audioTrack.setPlaybackRate(((c - 'a') * 1000) + 8000);
            this.audioTrack.play();
        }
    }

    class T extends Handler {
        private static final int C = 6;
        private static final int CA = 8;
        private static final int EX = 4;
        private static final int OFV = 10;
        private static final int OSI = 2;
        private static final int OUS = 3;
        private static final int P = 0;
        private static final int S = 7;
        private static final int SC = 9;
        private static final int VO = 5;

        T() {
        }

        public void c(int i) {
            removeMessages(i);
        }

        public void c1() {
            c(6);
            sendMessageDelayed(obtainMessage(6), 10L);
        }

        public void ca1() {
            c(CA);
            sendMessageDelayed(obtainMessage(CA), 50L);
        }

        public void cmw1(char c) {
            if (I.this.p1) {
                c(0);
                I.this.p1 = false;
                I.this.p();
            }
            I.this.cmw(c);
        }

        public void ex() {
            c(4);
            M.v.hb();
            sendMessageDelayed(obtainMessage(4), 500L);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                int i = message.what;
                if (i == 0) {
                    I.this.p1 = false;
                    I.this.p();
                } else if (i != 2) {
                    switch (i) {
                        case 4:
                            System.exit(0);
                            break;
                        case 5:
                            M.k.gk(I.this.shk);
                            break;
                        case 6:
                            I.this.rct(true);
                            break;
                        case 7:
                            I.this.pcma(android.R.id.selectAll);
                            break;
                        case CA /* 8 */:
                            I.this.pcma(android.R.id.selectAll);
                            I.this.pcma(android.R.id.copy);
                            break;
                        case SC /* 9 */:
                            I.this.pcma(android.R.id.selectAll);
                            I.this.pcma(android.R.id.cut);
                            break;
                        case OFV /* 10 */:
                            I.this.ofv();
                            break;
                    }
                } else {
                    I.this.osi(true);
                }
            } catch (Throwable th) {
                M.err(th);
            }
        }

        public void ofv1() {
            ofvc();
            sendMessageDelayed(obtainMessage(OFV), 50L);
        }

        public void ofvc() {
            c(OFV);
        }

        public void osi1() {
            ofvc();
            c(2);
            sendMessageDelayed(obtainMessage(2), 50L);
        }

        public void p1() {
            c(0);
            if (!M.w.ns() || M.w.size() == 1) {
                I.this.p();
            } else {
                I.this.p1 = true;
                sendMessageDelayed(obtainMessage(0), M.k.d1.cc <= 0 ? 50L : 10L);
            }
        }

        public void sa1() {
            c(7);
            sendMessageDelayed(obtainMessage(7), 10L);
        }

        public void sc1() {
            c(SC);
            sendMessageDelayed(obtainMessage(SC), 50L);
        }

        public void vo() {
            c(5);
            sendMessageDelayed(obtainMessage(5), 400L);
        }
    }

    private void bc(String str) {
        Intent intent = new Intent();
        intent.setAction("kl.ime.oh.STATE");
        intent.putExtra("state", str);
        sendBroadcast(intent);
    }

    private boolean bk(int i) {
        return this.bk[i].length() > 0 && this.bk[i].charAt(0) != ' ';
    }

    /* JADX WARN: Code duplicated, block: B:42:0x00c2 A[Catch: all -> 0x01d4, TRY_LEAVE, TryCatch #0 {all -> 0x01d4, blocks: (B:2:0x0000, B:4:0x0004, B:25:0x003e, B:27:0x0044, B:28:0x004f, B:32:0x0057, B:34:0x005d, B:35:0x0087, B:37:0x008d, B:39:0x0093, B:41:0x0099, B:42:0x00c2, B:45:0x00d5, B:47:0x00db, B:48:0x010f, B:50:0x0115, B:52:0x011b, B:53:0x0153, B:55:0x015d, B:57:0x0163, B:58:0x018c, B:60:0x0196, B:62:0x019c, B:63:0x01c3, B:65:0x01c9, B:67:0x01d1), top: B:70:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:45:0x00d5 A[Catch: all -> 0x01d4, TRY_ENTER, TryCatch #0 {all -> 0x01d4, blocks: (B:2:0x0000, B:4:0x0004, B:25:0x003e, B:27:0x0044, B:28:0x004f, B:32:0x0057, B:34:0x005d, B:35:0x0087, B:37:0x008d, B:39:0x0093, B:41:0x0099, B:42:0x00c2, B:45:0x00d5, B:47:0x00db, B:48:0x010f, B:50:0x0115, B:52:0x011b, B:53:0x0153, B:55:0x015d, B:57:0x0163, B:58:0x018c, B:60:0x0196, B:62:0x019c, B:63:0x01c3, B:65:0x01c9, B:67:0x01d1), top: B:70:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:47:0x00db A[Catch: all -> 0x01d4, TryCatch #0 {all -> 0x01d4, blocks: (B:2:0x0000, B:4:0x0004, B:25:0x003e, B:27:0x0044, B:28:0x004f, B:32:0x0057, B:34:0x005d, B:35:0x0087, B:37:0x008d, B:39:0x0093, B:41:0x0099, B:42:0x00c2, B:45:0x00d5, B:47:0x00db, B:48:0x010f, B:50:0x0115, B:52:0x011b, B:53:0x0153, B:55:0x015d, B:57:0x0163, B:58:0x018c, B:60:0x0196, B:62:0x019c, B:63:0x01c3, B:65:0x01c9, B:67:0x01d1), top: B:70:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:48:0x010f A[Catch: all -> 0x01d4, TryCatch #0 {all -> 0x01d4, blocks: (B:2:0x0000, B:4:0x0004, B:25:0x003e, B:27:0x0044, B:28:0x004f, B:32:0x0057, B:34:0x005d, B:35:0x0087, B:37:0x008d, B:39:0x0093, B:41:0x0099, B:42:0x00c2, B:45:0x00d5, B:47:0x00db, B:48:0x010f, B:50:0x0115, B:52:0x011b, B:53:0x0153, B:55:0x015d, B:57:0x0163, B:58:0x018c, B:60:0x0196, B:62:0x019c, B:63:0x01c3, B:65:0x01c9, B:67:0x01d1), top: B:70:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:53:0x0153 A[Catch: all -> 0x01d4, TryCatch #0 {all -> 0x01d4, blocks: (B:2:0x0000, B:4:0x0004, B:25:0x003e, B:27:0x0044, B:28:0x004f, B:32:0x0057, B:34:0x005d, B:35:0x0087, B:37:0x008d, B:39:0x0093, B:41:0x0099, B:42:0x00c2, B:45:0x00d5, B:47:0x00db, B:48:0x010f, B:50:0x0115, B:52:0x011b, B:53:0x0153, B:55:0x015d, B:57:0x0163, B:58:0x018c, B:60:0x0196, B:62:0x019c, B:63:0x01c3, B:65:0x01c9, B:67:0x01d1), top: B:70:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:58:0x018c A[Catch: all -> 0x01d4, TryCatch #0 {all -> 0x01d4, blocks: (B:2:0x0000, B:4:0x0004, B:25:0x003e, B:27:0x0044, B:28:0x004f, B:32:0x0057, B:34:0x005d, B:35:0x0087, B:37:0x008d, B:39:0x0093, B:41:0x0099, B:42:0x00c2, B:45:0x00d5, B:47:0x00db, B:48:0x010f, B:50:0x0115, B:52:0x011b, B:53:0x0153, B:55:0x015d, B:57:0x0163, B:58:0x018c, B:60:0x0196, B:62:0x019c, B:63:0x01c3, B:65:0x01c9, B:67:0x01d1), top: B:70:0x0000 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:47:0x00db, please report this as an issue */
    private void calc(char c) {
        CharSequence charSequenceGpw;
        CharSequence charSequenceGpw2;
        CharSequence charSequenceGpw3;
        CharSequence charSequenceGpw4;
        CharSequence charSequenceGpw5;
        try {
            if (this.clc) {
                if (!M.lc.nsp) {
                    int i = 2;
                    if (c == 'B') {
                        if (Character.toLowerCase(this.ppc) == 'l' && (charSequenceGpw = gpw(2)) != null) {
                            double d = Double.parseDouble(charSequenceGpw.toString().trim()) / 2.20462d;
                            this.prw = charSequenceGpw;
                            scr(nf(d) + "kg");
                        }
                    } else if (c == 'G') {
                        if (Character.toLowerCase(this.ppc) == 'k' && (charSequenceGpw2 = gpw(2)) != null) {
                            double d2 = Double.parseDouble(charSequenceGpw2.toString().trim()) * 2.20462d;
                            this.prw = charSequenceGpw2;
                            scr(nf(d2) + "lb");
                        }
                    } else if (c == 'M') {
                        if (UR.n(this.ppc)) {
                            charSequenceGpw4 = gpw(1);
                            if (charSequenceGpw4 != null) {
                                double d3 = Double.parseDouble(charSequenceGpw4.toString().trim()) * 12.0d * 3.28084d;
                                this.prw = charSequenceGpw4;
                                scr((((int) d3) / 12) + "'" + nf(d3 % 12.0d) + "\"");
                            }
                        } else if (this.ppc == 'c' && (charSequenceGpw3 = gpw(2)) != null) {
                            double d4 = Double.parseDouble(charSequenceGpw3.toString().trim()) * 0.12d * 3.28084d;
                            this.prw = charSequenceGpw3;
                            scr((((int) d4) / 12) + "'" + nf(d4 % 12.0d) + "\"");
                        }
                    } else if (c != 'b') {
                        if (c != 'g') {
                            if (c != 'm') {
                                if (c == 8451) {
                                    CharSequence charSequenceGpw6 = gpw(1);
                                    if (charSequenceGpw6 != null) {
                                        if (charSequenceGpw6.length() == 0) {
                                            charSequenceGpw6 = gpw(2);
                                        }
                                        if (charSequenceGpw6 != null) {
                                            scr(nf((Double.parseDouble(charSequenceGpw6.toString().trim()) * 1.8d) + 32.0d) + "℉");
                                        }
                                    }
                                } else if (c == 8457) {
                                    if (this.pc != ' ') {
                                        i = 1;
                                    }
                                    CharSequence charSequenceGpw7 = gpw(i);
                                    if (charSequenceGpw7 != null) {
                                        double d5 = (Double.parseDouble(charSequenceGpw7.toString().trim()) - 32.0d) / 1.8d;
                                        this.prw = charSequenceGpw7;
                                        scr(nf(d5) + "℃");
                                    }
                                } else if (c == 8663 && (charSequenceGpw5 = gpw(1)) != null) {
                                    this.prw = charSequenceGpw5;
                                    scr(test(charSequenceGpw5));
                                }
                            } else if (UR.n(this.ppc)) {
                                charSequenceGpw4 = gpw(1);
                                if (charSequenceGpw4 != null) {
                                    double d6 = Double.parseDouble(charSequenceGpw4.toString().trim()) * 12.0d * 3.28084d;
                                    this.prw = charSequenceGpw4;
                                    scr((((int) d6) / 12) + "'" + nf(d6 % 12.0d) + "\"");
                                }
                            } else if (this.ppc == 'c') {
                                double d7 = Double.parseDouble(charSequenceGpw3.toString().trim()) * 0.12d * 3.28084d;
                                this.prw = charSequenceGpw3;
                                scr((((int) d7) / 12) + "'" + nf(d7 % 12.0d) + "\"");
                            }
                        } else if (Character.toLowerCase(this.ppc) == 'k') {
                            double d8 = Double.parseDouble(charSequenceGpw2.toString().trim()) * 2.20462d;
                            this.prw = charSequenceGpw2;
                            scr(nf(d8) + "lb");
                        }
                    } else if (Character.toLowerCase(this.ppc) == 'l') {
                        double d9 = Double.parseDouble(charSequenceGpw.toString().trim()) / 2.20462d;
                        this.prw = charSequenceGpw;
                        scr(nf(d9) + "kg");
                    }
                }
                if (UR.m(c) && UR.m(this.pc)) {
                    rct(true);
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x004f  */
    private void cm1(CharSequence charSequence, int i) {
        CharSequence charSequenceDtr = dtr(charSequence);
        int length = charSequenceDtr.length();
        if (charSequenceDtr.charAt(0) == 8203) {
            int i2 = 2;
            if (length <= 2 || charSequenceDtr.charAt(2) != 8592) {
                charSequenceDtr = charSequenceDtr.subSequence(1, length);
            } else {
                int size = M.w.size() + 2;
                CharSequence textBeforeCursor = this.ic.getTextBeforeCursor(size, 0);
                if (charSequenceDtr.charAt(1) != 8203 || textBeforeCursor == null || textBeforeCursor.length() != size) {
                    i2 = 0;
                } else if (!UR.isWordSep(textBeforeCursor.charAt(0))) {
                    if (UR.isWordSep(textBeforeCursor.charAt(1))) {
                        i2 = 1;
                    } else {
                        i2 = 0;
                    }
                }
                CharSequence charSequence2 = this.prw;
                if (charSequence2 != null) {
                    this.ic.deleteSurroundingText(charSequence2.length() + i2, 0);
                } else {
                    CharSequence charSequenceGpw = gpw(0);
                    this.prw = charSequenceGpw;
                    if (charSequenceGpw != null) {
                        this.ic.deleteSurroundingText(charSequenceGpw.length(), 0);
                    }
                }
                charSequenceDtr = charSequenceDtr.subSequence(3, length);
            }
            this.ud.cmt(charSequenceDtr);
            nwc();
        } else {
            this.ud.cmt(charSequenceDtr);
        }
        prw(charSequenceDtr);
        this.prw = charSequenceDtr;
        this.ppc = this.pc;
        this.pc = charSequenceDtr.charAt(charSequenceDtr.length() - 1);
    }

    static Context cpc(Context context, String str) {
        try {
            return context.createPackageContext(str, 0);
        } catch (Throwable unused) {
            return null;
        }
    }

    private void cr() {
        this.ud.ic('\n');
        if ((this.im && !this.es) || M.k.st == 2 || M.k.st == 5) {
            cmt("\n");
        } else {
            skc('\n');
        }
    }

    private boolean ddd(CharSequence charSequence, int i) {
        int i2 = 0;
        if (i > 20 || i < 3) {
            return false;
        }
        int i3 = i - 2;
        boolean z = false;
        while (i3 > 0) {
            z = charSequence.charAt(i3) == 8230;
            if (z) {
                break;
            }
            i3--;
        }
        if (!z) {
            return false;
        }
        this.prw = null;
        this.pc = (char) 0;
        this.ppc = (char) 0;
        while (i2 < i3) {
            skc(fw(charSequence.charAt(i2)));
            i2++;
        }
        int i4 = i2 + 1;
        while (i4 < i) {
            skc(fw(charSequence.charAt(i4)));
            i4++;
        }
        while (true) {
            i4--;
            if (i4 <= i3) {
                return true;
            }
            sdu(21);
        }
    }

    static CharSequence dtr(CharSequence charSequence) {
        try {
            int length = charSequence.length();
            String string = charSequence.toString();
            int iIndexOf = string.indexOf("{{");
            if (iIndexOf == -1) {
                return charSequence;
            }
            int iIndexOf2 = string.indexOf("}}");
            String strSubstring = string.substring(iIndexOf, iIndexOf2 == -1 ? length : iIndexOf2 + 2);
            long jCurrentTimeMillis = System.currentTimeMillis();
            int i = iIndexOf + 2;
            if (iIndexOf2 != -1) {
                length = iIndexOf2;
            }
            return string.replace(strSubstring, new SimpleDateFormat(string.substring(i, length)).format((Date) new java.sql.Date(jCurrentTimeMillis)));
        } catch (Throwable unused) {
            return charSequence;
        }
    }

    private void fcc() {
        M.w.rs();
        M.w.fg();
        M.c.rs();
        this.pc = (char) 0;
        this.ppc = (char) 0;
        this.prw = null;
    }

    private static int fpm(String str, int i) {
        while (i >= 0) {
            char cCharAt = str.charAt(i);
            if (cCharAt == '*' || cCharAt == '+' || cCharAt == '/' || cCharAt == 65293) {
                return i;
            }
            i--;
        }
        return -1;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x001e  */
    private char fw(char c) {
        boolean z;
        if (!M.lc.isCJ()) {
            return c;
        }
        boolean zUc = M.k.uc();
        if (Zh.fw) {
            z = true;
        } else {
            L l = M.l;
            if (L.s == L.sJa) {
                z = true;
            } else {
                z = false;
            }
        }
        if (z && c == ' ' && M.l.zt != -1) {
            z = Zh.fws;
        }
        return (!(this.hwk && z) && (zUc || !z) && (!zUc || z)) ? c : Zh.toPuncCJK(c);
    }

    private int gcp() {
        ExtractedText extractedTextGxt = gxt();
        if (extractedTextGxt == null) {
            return -1;
        }
        return extractedTextGxt.startOffset + extractedTextGxt.selectionStart;
    }

    private void gdm() {
        M.dm = M.i.getResources().getDisplayMetrics();
        V.m = M.dm.widthPixels > M.dm.heightPixels ? LSC : M.N;
    }

    private CharSequence gpw(int i) {
        ExtractedText extractedTextGxt = gxt();
        if (extractedTextGxt == null) {
            return null;
        }
        CharSequence charSequence = extractedTextGxt.text;
        if (charSequence.length() <= 0) {
            return null;
        }
        int i2 = extractedTextGxt.selectionEnd - i;
        int i3 = i2 - 1;
        while (i3 >= 0 && !UR.isWordSep(charSequence.charAt(i3))) {
            i3--;
        }
        if (i2 < 0 || i3 == i2) {
            return null;
        }
        return charSequence.subSequence(i3 + 1, i2);
    }

    private ExtractedText gxt() {
        this.etr.token = 0;
        return this.ic.getExtractedText(this.etr, 0);
    }

    private int hyv(CharSequence charSequence, int i) {
        int i2 = i - 1;
        int i3 = 0;
        if (charSequence.charAt(i2) == 1381) {
            return (i > 4 && charSequence.charAt(i + (-2)) == 1409 && charSequence.charAt(i + (-3)) == 1410 && charSequence.charAt(i + (-4)) == 1400 && charSequence.charAt(i + (-5)) == 1379) ? 3 : 0;
        }
        if (charSequence.charAt(i2) == 1383) {
            return (i > 3 && charSequence.charAt(i + (-2)) == 1385 && charSequence.charAt(i + (-3)) == 1387 && charSequence.charAt(i - 4) == 1396) ? 2 : 0;
        }
        int i4 = 0;
        while (true) {
            int i5 = i - 1;
            if (i <= 0) {
                return i3;
            }
            if (UR.hyv(charSequence.charAt(i5))) {
                return i4;
            }
            if (charSequence.charAt(i5) == 1384 && i3 == 0) {
                i3 = i4;
            } else if (charSequence.charAt(i5) == ' ' && i4 > 1) {
                return i3;
            }
            i4++;
            i = i5;
        }
    }

    private void lis() {
        this.sc = true;
        this.ps = S.s.g("I.ps", true);
        this.ap = S.s.g("I.AP", true);
        this.ac = S.s.g("I.ac", true);
    }

    public static boolean na(String str, String[] strArr) {
        boolean z;
        int i = 0;
        while (true) {
            int i2 = i + 1;
            z = str.indexOf(strArr[i]) == -1;
            if (!z || i2 >= strArr.length) {
                break;
            }
            i = i2;
        }
        return z;
    }

    private char nc() {
        CharSequence textAfterCursor = this.ic.getTextAfterCursor(1, 0);
        if (textAfterCursor == null || textAfterCursor.length() <= 0) {
            return (char) 0;
        }
        return textAfterCursor.charAt(0);
    }

    private static String nf(double d) {
        NumberFormat numberFormat = NumberFormat.getInstance(new Locale("en", "US"));
        numberFormat.setMaximumFractionDigits(3);
        numberFormat.setMinimumFractionDigits(1);
        numberFormat.setGroupingUsed(false);
        return numberFormat.format(d);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:101:0x0134  */
    /* JADX WARN: Code duplicated, block: B:104:0x013b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:105:0x013c  */
    /* JADX WARN: Code duplicated, block: B:109:0x0155  */
    /* JADX WARN: Code duplicated, block: B:116:0x0170  */
    /* JADX WARN: Code duplicated, block: B:120:0x0178  */
    private boolean okd(int i, KeyEvent keyEvent) {
        char cGuc;
        char cG;
        if (i > 143) {
            return false;
        }
        if (vk(i, true) || (i == 4 && M.v.hb())) {
            updateRingerMode();
            return true;
        }
        boolean z = !S.s.pk || super.onKeyDown(i, keyEvent);
        if (!z) {
            if (this.m.kd(i)) {
                return z;
            }
            boolean zIsShiftPressed = keyEvent.isShiftPressed();
            if (keyEvent.isAltPressed()) {
                if (UR.ir(i, 7, 16)) {
                    int i2 = i - 8;
                    if (i2 < 0) {
                        i2 = 9;
                    }
                    M.c.te.mau(i2);
                    return true;
                }
                if (i != 21) {
                    if (i != 22) {
                        if (i != 62) {
                            if (i != 69) {
                                if (i != 81) {
                                    if (i != 66) {
                                        if (i == 67 && bk(3)) {
                                            M.k.gs(this.bk[3]);
                                            return true;
                                        }
                                    } else if (bk(2)) {
                                        M.k.gs(this.bk[2]);
                                        return true;
                                    }
                                }
                            }
                        } else if (bk(1)) {
                            M.k.gs(this.bk[1]);
                            return true;
                        }
                    }
                    M.c.scr(-10);
                    return true;
                }
                M.c.scr(10);
                return true;
            }
            if (zIsShiftPressed) {
                if (i != 62) {
                    if (i == 67 && S.s.tl) {
                        M.lc.s(1);
                        M.noti(this, M.lc.dn(), null, false);
                        return true;
                    }
                } else if (S.s.tk) {
                    M.v.t();
                    return true;
                }
            }
            if (i == S.s.lk) {
                M.lc.s(1);
                M.noti(this, M.lc.dn(), null, false);
                return true;
            }
            if (i != 59 && i != 60) {
                if (i == 66) {
                    etr();
                } else {
                    if (i == 67) {
                        M.w.ac(2);
                        M.w.n();
                        del();
                        return true;
                    }
                    switch (i) {
                        case 19:
                        case 20:
                            if (this.p) {
                                M.v.mPv.isShown();
                            }
                            if (this.p && M.v.mPv.isShown()) {
                                if (M.k.ks.mh(i == 22)) {
                                    return true;
                                }
                                M.c.sc(i);
                                return true;
                            }
                            M.k.ss();
                            cGuc = this.m.guc(keyEvent);
                            if (!this.m.alt() && cGuc <= 255 && M.l.rk) {
                                try {
                                    this.hk.sc = keyEvent.getScanCode();
                                    cG = this.hk.g();
                                    if (cG != 0) {
                                        cGuc = cG;
                                    }
                                } catch (Throwable th) {
                                    M.l(th);
                                }
                            }
                            if (cGuc != 0) {
                                M.w.ac(cGuc);
                                M.w.n();
                                scv(true);
                                p(this);
                                return true;
                            }
                            break;
                        case 21:
                        case 22:
                            if (this.p) {
                                if (M.k.ks.mh(i == 22)) {
                                    return true;
                                }
                                M.c.sc(i);
                                return true;
                            }
                            M.k.ss();
                            cGuc = this.m.guc(keyEvent);
                            if (!this.m.alt()) {
                                this.hk.sc = keyEvent.getScanCode();
                                cG = this.hk.g();
                                if (cG != 0) {
                                    cGuc = cG;
                                }
                            }
                            if (cGuc != 0) {
                                M.w.ac(cGuc);
                                M.w.n();
                                scv(true);
                                p(this);
                                return true;
                            }
                            break;
                        case 23:
                            return this.p && M.v.mPv.isShown();
                        default:
                            M.k.ss();
                            cGuc = this.m.guc(keyEvent);
                            if (!this.m.alt()) {
                                this.hk.sc = keyEvent.getScanCode();
                                cG = this.hk.g();
                                if (cG != 0) {
                                    cGuc = cG;
                                }
                            }
                            if (cGuc != 0) {
                                M.w.ac(cGuc);
                                M.w.n();
                                scv(true);
                                p(this);
                                return true;
                            }
                            break;
                    }
                }
            }
            return true;
        }
        fc();
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0060  */
    /* JADX WARN: Code duplicated, block: B:34:0x0066  */
    /* JADX WARN: Code duplicated, block: B:35:0x006d  */
    private void osi(EditorInfo editorInfo) {
        if (editorInfo == null) {
            return;
        }
        this.pw = false;
        this.pw1 = false;
        this.nm = false;
        this.wb = false;
        this.im = false;
        this.em = false;
        this.sc = true;
        int i = editorInfo.inputType & 15;
        if (i == 1) {
            int i2 = editorInfo.inputType & 4080;
            int i3 = editorInfo.inputType;
            if (i2 == 16) {
                this.ap = false;
            } else {
                if (i2 == 32) {
                    this.em = true;
                } else if (i2 == 64) {
                    this.im = true;
                } else if (i2 != 96) {
                    if (i2 == 128 || i2 == 144) {
                        this.pw1 = true;
                        if (this.pwp) {
                            this.ap = false;
                            this.ps = false;
                            this.ac = false;
                        } else {
                            this.pw = true;
                            this.ap = false;
                            this.ps = false;
                            this.sc = false;
                            M.k.ulck();
                        }
                    } else if (i2 == 160) {
                        this.wb = true;
                        this.ttc = false;
                    } else if (i2 == 224) {
                        this.pw1 = true;
                        if (this.pwp) {
                            this.ap = false;
                            this.ps = false;
                            this.ac = false;
                        } else {
                            this.pw = true;
                            this.ap = false;
                            this.ps = false;
                            this.sc = false;
                            M.k.ulck();
                        }
                    }
                }
                this.ap = false;
            }
            if ((editorInfo.inputType & 524288) != 0 && !M.l.ml && !M.lc.as()) {
                this.sc &= this.as;
            }
        } else if (i == 2 || i == 3 || i == 4) {
            this.nm = true;
            this.sc = false;
            this.ttc = false;
            M.k.gk(7);
        } else {
            this.sc = false;
        }
        this.ttc &= this.sc;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void osi(boolean z) {
        this.prw = null;
        M.c.mrs1();
        M.v.ds();
        M.w.fg();
        if (!M.lc.l(X.my)) {
            TF.xfc = cpc(MA);
        }
        this.ic = getCurrentInputConnection();
        nwc();
        gdm();
        M.w.rs();
        M.k.ulck2();
        M.v.ls();
        M.l.ls();
        if (!this.hko) {
            EditorInfo currentInputEditorInfo = getCurrentInputEditorInfo();
            osi(currentInputEditorInfo);
            ool(currentInputEditorInfo);
        }
        if (this.hko) {
            M.v.s();
            M.v.iv();
        } else {
            scv(S.s.pk);
        }
        if (z) {
            M.l.ul();
        }
        us();
        if (M.sg == null || M.sg.ttl() || (M.c.nw != null && this.sud)) {
            ld();
        }
        Old.dicUt.init(this);
        ec();
    }

    private void ous(int i, int i2, int i3, int i4, int i5, int i6) {
        boolean z;
        boolean z2 = i6 != -1 && i4 <= i6 && i5 <= i4;
        if (i4 == 0 || z2 || !(z = this.ttc)) {
            fc();
            return;
        }
        if (!this.p) {
            if (sp()) {
                return;
            }
            fc();
            return;
        }
        int i7 = i2 - i4;
        if (i4 == i6 || (i7 >= -1 && i7 <= 1)) {
            if (z) {
                fc();
            }
        } else {
            M.w.fg();
            M.i.prw = null;
            if (this.ttc) {
                rct(false);
            }
        }
    }

    private boolean pd() {
        if (M.w.size() <= 0) {
            return false;
        }
        if (M.lc.isCJ() || Zh.ty) {
            fc1();
            return true;
        }
        if (crc) {
            cm(M.c.df());
            return false;
        }
        fc1();
        return false;
    }

    private void pdk() {
        int length;
        CharSequence textBeforeCursor = this.ic.getTextBeforeCursor(2, 0);
        if (textBeforeCursor == null || (length = textBeforeCursor.length()) < 2) {
            return;
        }
        char cCharAt = textBeforeCursor.charAt(length - 2);
        char cCharAt2 = textBeforeCursor.charAt(length - 1);
        String strLkp = S.s.mdr.lkp(cCharAt, cCharAt2);
        if (strLkp != null) {
            this.ic.deleteSurroundingText(cCharAt == '\'' ? 3 : 2, 0);
            this.ic.commitText(strLkp, 1);
            return;
        }
        char cPdk = AP.pdk(cCharAt, cCharAt2);
        if (cPdk != 0) {
            this.ic.deleteSurroundingText(cCharAt == '\'' ? 3 : 2, 0);
            if (UR.ir(cPdk, 772, 774)) {
                skc(cCharAt2);
                skc(cPdk);
            } else if (cPdk != 1) {
                skc(cPdk);
            } else {
                skc(cCharAt2);
                skc(cCharAt);
            }
        }
    }

    private void performEditorAction(int i) {
        this.ic.performEditorAction(i);
    }

    private char ppc() {
        int length;
        CharSequence textBeforeCursor = this.ic.getTextBeforeCursor(2, 0);
        if (textBeforeCursor != null && (length = textBeforeCursor.length()) > 1) {
            this.pc = textBeforeCursor.charAt(length - 1);
            this.ppc = textBeforeCursor.charAt(length - 2);
        }
        return this.ppc;
    }

    private String prwC(CharSequence charSequence) {
        String string = this.prw1.toString();
        if (this.prw2 == null) {
            return string;
        }
        String str = ((Object) this.prw2) + string;
        if (charSequence == null) {
            return str;
        }
        return ((Object) charSequence) + str;
    }

    private static String rp(String str) {
        int iFpm;
        char cCharAt;
        int iIndexOf = str.indexOf(37);
        if (iIndexOf == -1 || (iFpm = fpm(str, iIndexOf)) == -1 || iFpm >= iIndexOf - 1 || !((cCharAt = str.charAt(iFpm)) == '+' || cCharAt == 65293)) {
            return str.replace("%", "/100");
        }
        return rp(str.replace(str.substring(iFpm, iIndexOf + 1), "*(100" + cCharAt + str.substring(iFpm + 1, iIndexOf) + ")/100"));
    }

    private void scr(CharSequence charSequence) {
        fc();
        M.c.zhnw = this.calc;
        this.calc[0] = "=" + ((Object) charSequence);
        this.calc[1] = "\u200b\u200c←" + ((Object) charSequence);
        this.calc[2] = null;
    }

    private void sct() {
        boolean zNs = M.w.ns();
        boolean z = M.lc.as() || !zNs || M.w.ml();
        if (((this.sc && this.p) || z) && zNs) {
            sct(M.w.gac());
        }
        if (this.p || z) {
            this.t.p1();
        } else {
            M.c.rs();
        }
    }

    static void slp() {
        slp(slp);
    }

    static void slp(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException unused) {
        }
    }

    private boolean sp() {
        return (this.sc && this.p) || ((M.lc.as() && !this.nm) || !M.w.ns());
    }

    private void ss0() {
        if (this.ss != null) {
            ((SensorManager) M.i.getSystemService("sensor")).unregisterListener(this.ss);
            this.ss = null;
        }
    }

    private void ss1() {
        if (this.ss != null) {
            return;
        }
        this.ss = new SensorEventListener() { // from class: kl.ime.oh.I.3
            private float mAccel = 0.0f;
            private float mAccelCurrent = 9.80665f;
            private float mAccelLast = 9.80665f;

            @Override // android.hardware.SensorEventListener
            public void onAccuracyChanged(Sensor sensor, int i) {
            }

            @Override // android.hardware.SensorEventListener
            public void onSensorChanged(SensorEvent sensorEvent) {
                float f = sensorEvent.values[0];
                float f2 = sensorEvent.values[1];
                this.mAccelLast = this.mAccelCurrent;
                float fSqrt = (float) Math.sqrt((f * f) + (f2 * f2));
                this.mAccelCurrent = fSqrt;
                float f3 = (this.mAccel * 0.9f) + (fSqrt - this.mAccelLast);
                this.mAccel = f3;
                float f4 = I.this.shs;
                if (f4 > 0.0f && f3 * f4 > 600.0f) {
                    M.i.t.vo();
                }
            }
        };
        SensorManager sensorManager = (SensorManager) M.i.getSystemService("sensor");
        sensorManager.registerListener(this.ss, sensorManager.getDefaultSensor(1), 3);
    }

    private CharSequence test(CharSequence charSequence) {
        StringBuilder sbGsb = M.gsb();
        StringBuilder sb = new StringBuilder();
        int i = 0;
        int i2 = 0;
        while (i < charSequence.length()) {
            int lowerCase = Character.toLowerCase(charSequence.charAt(i)) - '`';
            if (i > 0) {
                sb.append(lowerCase - i2);
                sb.append(",");
            }
            sbGsb.append(lowerCase);
            sbGsb.append(",");
            i++;
            i2 = lowerCase;
        }
        sbGsb.append(" | ");
        sbGsb.append((CharSequence) sb);
        return sbGsb;
    }

    private void trf(String str, List<CharSequence> list) {
        if (str == null || str.length() == 0) {
            return;
        }
        String str2 = str.charAt(0) == ' ' ? " " : M.N;
        if (str2 != M.N) {
            str = str.trim();
            if (str.length() == 0) {
                return;
            }
        }
        if (bk(5)) {
            for (String str3 : this.bk[5].split("\u0000")) {
                if (str3.length() > 0) {
                    char cCharAt = str3.charAt(0);
                    if ((cCharAt >> '\b') == 227) {
                        StringBuilder sbGsb = M.gsb();
                        TT.tt(cCharAt, str, sbGsb);
                        list.add(str2 + sbGsb.toString() + M.N);
                    } else {
                        list.add(Character.toString(cCharAt));
                    }
                }
            }
        }
        M.c.s(list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateRingerMode() {
        if (this.mAudioManager == null) {
            this.mAudioManager = (AudioManager) getSystemService("audio");
        }
        AudioManager audioManager = this.mAudioManager;
        if (audioManager != null) {
            this.mSilentMode = audioManager.getRingerMode() != 2;
        }
    }

    private boolean vk(int i, boolean z) {
        if (i == 24) {
            this.vud = z;
        } else {
            if (i != 25) {
                return false;
            }
            this.vdd = z;
        }
        if (this.vud && this.vdd) {
            if (bk(4)) {
                M.k.gs(this.bk[4]);
            }
            return true;
        }
        if (!z || !S.s.vk || M.v == null || !M.v.is()) {
            return false;
        }
        sdu(this.vud ? 21 : 22);
        return true;
    }

    public void addWordToDictionary(CharSequence charSequence, boolean z) {
        int freq;
        int i;
        if (charSequence == null || charSequence.charAt(0) == 8203) {
            return;
        }
        String strTrim = charSequence.toString().trim();
        if (Old.dicU2 != null) {
            freq = Old.dicU2.getFreq(strTrim);
            if (freq <= -1) {
                freq = Old.dicU2.getFreq(strTrim.toLowerCase());
            }
        } else {
            freq = -1;
        }
        if (z) {
            if (freq == 1) {
                i = 99;
            } else {
                i = freq <= -1 ? 100 : (freq + 255) >> 1;
            }
        } else if (freq >= 1) {
            return;
        } else {
            i = 1;
        }
        UserDictionary userDictionary = Old.dicU;
        if (userDictionary != null) {
            userDictionary.addWord(strTrim, i);
            this.t.p1();
        }
    }

    void cf(boolean z) {
        String str = this.pn;
        if (str != null) {
            if (z && str.startsWith("klye.hanwriting")) {
                M.lc.snl(X.zh_PY);
            }
            if (this.pn.startsWith("klye.plugin.") && lf(this.pn)) {
                int length = this.pn.length();
                M.l("len=" + this.pn.length());
                M.l("12=" + this.pn.charAt(12));
                M.l("13=" + this.pn.charAt(13));
                StringBuilder sb = new StringBuilder("13=");
                int i = length + (-2);
                sb.append(this.pn.charAt(i));
                M.l(sb.toString());
                StringBuilder sb2 = new StringBuilder("13=");
                int i2 = length - 1;
                sb2.append(this.pn.charAt(i2));
                M.l(sb2.toString());
                TF.pn = this.pn.charAt(12) | (this.pn.charAt(13) << '\b');
                char upperCase = Character.toUpperCase(this.pn.charAt(i));
                char upperCase2 = Character.toUpperCase(this.pn.charAt(i2));
                if (length > 14) {
                    TF.pn |= (upperCase2 << 24) | (upperCase << 16);
                }
                if (!z || M.lc.me() == TF.pn || upperCase == '9') {
                    return;
                }
                M.lc.snl(TF.pn);
            }
        }
    }

    public boolean cic() {
        if (this.ic != null) {
            return false;
        }
        this.ic = getCurrentInputConnection();
        return this.ic != null;
    }

    void cm(CharSequence charSequence) {
        if (charSequence == null) {
            this.ud.fc();
            this.ic.finishComposingText();
        } else {
            int length = charSequence.length();
            if (length > 0) {
                cm1(charSequence, length);
            }
        }
        M.c.rs1();
        ous(1);
        M.w.rs();
    }

    public boolean cm() {
        String[] strArr = {"k.mk.m.p", "k.mk.m.g", "k.mk.m.s", "k.mk.m.b"};
        for (int i = 0; i < 4; i++) {
            if (cpc(strArr[i]) != null) {
                return true;
            }
        }
        return false;
    }

    void cm2(CharSequence charSequence) {
        if (charSequence != null && charSequence.length() > 0) {
            this.ud.cmt(charSequence);
            M.c.rs();
            this.ppc = this.pc;
            this.pc = charSequence.charAt(charSequence.length() - 1);
        }
        ous(1);
        M.w.rs();
    }

    public void cmt(CharSequence charSequence) {
        this.ic.commitText(charSequence, 1);
    }

    void cmw(char c) {
        int iHyv;
        M.w.ns();
        CharSequence charSequenceDf = M.c.pe() ? null : M.c.df();
        if (M.l.zt != -1 && charSequenceDf != null) {
            zhps(charSequenceDf, charSequenceDf.length(), H.isH(charSequenceDf.charAt(0)));
            return;
        }
        char c2 = ' ';
        if (M.c.zhnw != null && !M.k.uc()) {
            Boolean boolValueOf = Boolean.valueOf(M.c.zhnw != this.calc);
            M.c.zhnw = null;
            nwc();
            if (c == ' ' && boolValueOf.booleanValue()) {
                return;
            }
        }
        L l = M.l;
        if (L.s == L.sJa) {
            if (c == ' ' && Ja.as && charSequenceDf != null) {
                cm(charSequenceDf);
                Old.dicJa.learnWord(charSequenceDf);
                return;
            } else if (c != ' ' || M.w.size() == 0 || M.w.c1() < '\n') {
                charSequenceDf = null;
            } else if (!Ja.as) {
                charSequenceDf = M.w.gac();
            }
        }
        cm(charSequenceDf);
        if (c != ' ') {
            nwc();
        }
        boolean z = M.lc.nsp() && this.ac;
        if (c == ' ' && z && charSequenceDf != null) {
            return;
        }
        boolean z2 = !M.k.eMC && this.sp2_.length() > 0 && c == ' ';
        boolean z3 = (this.ap && c != ' ') || z2;
        char cFw = fw(c);
        char cPpc = ppc();
        if (this.hyp == 0) {
            if (z3 && UR.ias(cFw) && !z && !M.k.num() && !UR.n(this.pc) && !UR.ss(cFw)) {
                if (this.pc == ' ') {
                    if (z2) {
                        int iIndexOf = this.sp2_.indexOf(cPpc);
                        if (iIndexOf != -1) {
                            this.ic.deleteSurroundingText(1, 0);
                        }
                        String str = this.sp2_;
                        cFw = str.charAt((iIndexOf + 1) % str.length());
                    }
                    this.ic.deleteSurroundingText(1, 0);
                }
                if (cFw != ' ') {
                    skc(cFw);
                }
            }
            skc(c2);
            M.c.rs();
            us();
        }
        this.hyp = (char) 0;
        String string = this.ic.getTextBeforeCursor(100, 0).toString();
        int length = string.length();
        if (length > 0 && (iHyv = hyv(string, length)) > 0) {
            this.ic.deleteSurroundingText(iHyv, 0);
            sendKeyChar(cFw);
            cmt(string.substring(length - iHyv, length));
            M.w.fg();
            if (this.pc != ' ') {
                skc(' ');
            } else {
                c2 = cFw;
            }
            this.prw = null;
            this.ppc = this.pc;
            this.pc = c2;
            M.c.rs();
            return;
        }
        c2 = cFw;
        skc(c2);
        M.c.rs();
        us();
    }

    public void cp() {
        CharSequence charSequenceGst = gst();
        if (charSequenceGst != null && charSequenceGst.length() != 0) {
            pcma(android.R.id.copy);
        } else {
            pcma(android.R.id.selectAll);
            this.t.ca1();
        }
    }

    public Context cpc(String str) {
        return cpc(this, str);
    }

    public void cut() {
        CharSequence charSequenceGst = gst();
        if (charSequenceGst == null || charSequenceGst.length() == 0) {
            pcma(android.R.id.selectAll);
        } else {
            this.ud.ds();
            pcma(android.R.id.cut);
        }
    }

    public void del() {
        this.ic.beginBatchEdit();
        this.ous = 0;
        try {
            M.w.cs();
            if (M.hw() && M.h.del()) {
                return;
            }
            if (sp() && !M.c.emj && M.k.te.d == 0) {
                if (!M.w.ns()) {
                    M.w.rs();
                    sct();
                } else if (M.w.size() < 1) {
                    rd();
                    this.pc = this.ppc;
                } else {
                    M.w.cs();
                    sct();
                }
            } else if (this.pw) {
                this.ic.deleteSurroundingText(1, 0);
            } else {
                sdel();
            }
        } finally {
            this.ic.endBatchEdit();
        }
    }

    public void del2() {
        this.ic.deleteSurroundingText(1, 0);
        this.prw1 = this.prw2;
        this.prw2 = null;
    }

    public void dw() {
        fc();
        if (M.lc.nsp() || rctd(false) < 2) {
            sdel();
        }
    }

    void ec() {
        Context contextCpc;
        if (!M.c.ios) {
            if (this.ec != null) {
                this.ec = null;
            }
        } else {
            if (this.ec != null || (contextCpc = cpc(emj)) == null) {
                return;
            }
            this.ec = contextCpc.getAssets();
        }
    }

    public boolean ela() {
        return (AP.seq && AP.ela(this.pc)) || this.pc == 0;
    }

    void etr() {
        try {
            if (M.hwok() && M.h.isw()) {
                M.h.process();
            } else {
                EditorInfo currentInputEditorInfo = getCurrentInputEditorInfo();
                if ((currentInputEditorInfo.imeOptions & 1073741824) == 0) {
                    if (currentInputEditorInfo.actionLabel != null) {
                        performEditorAction(currentInputEditorInfo.actionId);
                    } else if (!pd()) {
                        performEditorAction(currentInputEditorInfo.imeOptions & 255);
                    }
                }
                if (!pd()) {
                    this.pc = (char) 0;
                    this.ppc = (char) 0;
                    cr();
                }
            }
        } finally {
            nwc();
            this.isp = false;
        }
    }

    void fc() {
        ous(1);
        this.ud.fc();
        InputConnection inputConnection = this.ic;
        if (inputConnection != null) {
            inputConnection.finishComposingText();
        }
        fcc();
        nwc();
    }

    void fc1() {
        if (this.isas || M.lc.nsp()) {
            ous(1);
        }
        fc();
    }

    void fc2() {
        if (this.isas || M.lc.nsp()) {
            ous(1);
        }
        this.ud.fc();
        InputConnection inputConnection = this.ic;
        if (inputConnection != null) {
            inputConnection.finishComposingText();
        }
        fcc();
    }

    void fctest() {
        ous(1);
        cmw(' ');
        fcc();
    }

    public void fs() {
        EditorInfo currentInputEditorInfo = getCurrentInputEditorInfo();
        if (this.wb) {
            return;
        }
        if (currentInputEditorInfo == null || (currentInputEditorInfo.imeOptions & 268435456) == 0) {
            this.fs = !this.fs;
            S.s.s(M.v.fsk(), this.fs);
            M.i.updateFullscreenMode();
        }
    }

    public boolean gml() {
        return this.gml && M.w.ns();
    }

    public String gs(int i) {
        return getResources().getString(i);
    }

    CharSequence gst() {
        return this.ic.getSelectedText(0);
    }

    public void ld() {
        nwc();
        if (sp() || M.k.sm) {
            String strTs0 = M.lc.ts0();
            this.ul = strTs0;
            this.ul2 = strTs0.substring(0, 2);
            M.sg = null;
            if (M.lc.l(X.ip)) {
                return;
            }
            try {
                String strPn = M.lc.pn();
                L l = M.l;
                if (L.s == L.sJa) {
                    Old.dicJa(this);
                } else {
                    Old.dicJa = null;
                    if (M.lc.zt() != -1) {
                        if (M.h == null) {
                            M.h = new H();
                        }
                        if (M.lc.phw()) {
                            M.h.setV();
                            strPn = null;
                        } else if (this.pr) {
                            M.h.loadHW();
                        }
                        M.h.zhFlag();
                    }
                }
                if (strPn == null) {
                    M.sg = new Suggest(this, null);
                    return;
                }
                String[] strArr = {strPn};
                Context contextResolvePluginContext = GOKSettingsUI.resolvePluginContext(this, strArr);
                String str = strArr[0];
                int[] iArr = {0};
                if (contextResolvePluginContext != null) {
                    Resources resources = contextResolvePluginContext.getResources();
                    int identifier = resources.getIdentifier("m2", "raw", str);
                    iArr[0] = identifier;
                    if (identifier == 0) {
                        iArr[0] = resources.getIdentifier(M.l.trl ? "t" : "main", "raw", str);
                    }
                } else if (this.pr && M.lc.dr()) {
                    int i = this.npc;
                    if (i <= 0) {
                        M.k.hl = M.k.ds(M.lc.dn());
                        this.npc = 20;
                    } else {
                        this.npc = i - 1;
                    }
                    if (M.l.zt != -1) {
                        return;
                    }
                }
                String strSubstring = str.substring(12);
                if (Old.dicU2 != null) {
                    Old.dicU2.close();
                    Old.dicU2 = null;
                }
                if (Old.dicU != null) {
                    Old.dicU.close();
                }
                Old.dicU = new UserDictionary(this, strSubstring);
                M.sg = new Suggest(contextResolvePluginContext, iArr);
            } catch (Throwable unused) {
            }
        }
    }

    boolean lf() {
        if (this.tf != null) {
            return true;
        }
        this.tf = new TF();
        return true;
    }

    boolean lf(String str) {
        Context contextCpc = cpc(str);
        if (contextCpc == null) {
            return false;
        }
        this.tf = new TF(contextCpc);
        int length = str.length();
        this.tf.asc = true;
        this.tf.sf = str.charAt(length - 1) == '9';
        return true;
    }

    public byte lp(final CharSequence charSequence) {
        if (charSequence != null && charSequence.length() > 0 && charSequence.charAt(0) != 8203) {
            M.v.md(charSequence, M.i.getResources().getStringArray(R.array.sr), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.I.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    dialogInterface.dismiss();
                    I.this.addWordToDictionary(charSequence, i == 0);
                    if (I.this.awd > 0) {
                        M.msg(M.i, I.this.gs(R.string.dn));
                        I.this.awd--;
                        S.s.s("I.awd", I.this.awd);
                    }
                }
            });
        }
        return (byte) 0;
    }

    boolean lz() {
        this.zw = true;
        if (this.tf == null) {
            Context contextCpc = cpc(ZW);
            if (contextCpc == null) {
                return false;
            }
            this.tf = new TF(contextCpc);
        }
        return true;
    }

    public void m(int i) {
        m(gs(i));
    }

    public void m(String str) {
        try {
            Toast.makeText(this, str, 0).show();
        } catch (Throwable unused) {
        }
    }

    public void mcw(int i) {
        ExtractedText extractedTextGxt = gxt();
        if (extractedTextGxt == null) {
            return;
        }
        CharSequence charSequence = extractedTextGxt.text;
        int length = charSequence.length();
        this.ic.beginBatchEdit();
        slp = 0L;
        if (length > 0) {
            try {
                int i2 = extractedTextGxt.selectionEnd;
                int i3 = 0;
                while (true) {
                    i2 += i;
                    i3++;
                    ssdu(M.k.s1(), i == 1 ? 22 : 21);
                    if (length <= i2 || i2 <= 0 || (UR.rcs(charSequence.charAt(i2)) && i3 >= 2)) {
                        break;
                    }
                }
            } finally {
                this.ic.endBatchEdit();
                slp = slp_;
            }
        }
    }

    protected void nwc() {
        this.prw1 = null;
        this.prw2 = null;
        M.c.nwc();
    }

    protected void nwc1() {
        nwc();
        M.c.rs();
    }

    public void nwp() {
        if (!this.nwp) {
            M.c.nw = null;
        } else if (M.c.nw == null) {
            if (M.i.cpc("klye.usertext") == null) {
                K k = M.k;
                K k2 = M.k;
                String str = "\u200b" + M.i.gs(R.string.nwr);
                k2.hlnw = str;
                k.hl = str;
            } else {
                M.c.nw = new NW(M.i);
            }
        }
        M.v.iv();
    }

    void ofv() {
        try {
            int i = this.sb;
            if (i > 0) {
                this.sb = i - 1;
                return;
            }
            M.v.dbw();
            bc("off");
            if (M.lc.gc == 0) {
                char cCharAt = M.i.lc.charAt(0);
                char cCharAt2 = M.i.lc.charAt(1);
                char cCharAt3 = M.i.lc.length() > 3 ? M.i.lc.charAt(3) : (char) 0;
                int i2 = cCharAt | (cCharAt2 << '\b');
                if (i2 == 28261 && cCharAt3 == 'G') {
                    i2 = X.en_GB;
                }
                M.lc.snl(i2);
            }
        } catch (Throwable th) {
            M.err(th);
        }
    }

    public void oi() {
        try {
            M.v.d();
            this.imm.showInputMethodPicker();
        } catch (Throwable unused) {
        }
    }

    @Override // android.inputmethodservice.InputMethodService, android.inputmethodservice.AbstractInputMethodService, android.app.Service, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (TextUtils.equals(configuration.locale.toString(), this.lc)) {
            return;
        }
        M.v.hb();
    }

    @Override // android.inputmethodservice.InputMethodService, android.app.Service
    public void onCreate() {
        super.onCreate();
        this.mAudioManager = (AudioManager) getSystemService("audio");
        Locale locale = getResources().getConfiguration().locale;
        M.cn = "CN".indexOf(locale.getCountry()) != -1;
        this.lc = locale.toString();
        M.i = this;
        gdm();
        S.s = new S(this);
        ModernKit.ensureFirstTimeDefaults(this);
        M.lc = new LC();
        M.l = new L();
        this.imm = (InputMethodManager) getSystemService("input_method");
        this.ic = getCurrentInputConnection();
        M.k = new K();
        M.init();
        M.l.ul();
        ModernKit.onImeInitialized(this);
        ld();
        registerReceiver(this.mReceiver, new IntentFilter("android.media.RINGER_MODE_CHANGED"));
        try {
            int i = S.s.sp.getInt("ver", 0);
            PackageInfo packageInfo = getPackageManager().getPackageInfo(getPackageName(), 0);
            SharedPreferences.Editor editorEdit = S.s.sp.edit();
            int i2 = packageInfo.versionCode;
            editorEdit.putInt("ver", i2);
            editorEdit.commit();
            if (i < i2) {
                M.noti(this, "Updated! Please check out the change log", M.cl(), false);
            }
            if (Old.g233()) {
                return;
            }
            this.cm = new CM();
        } catch (Throwable unused) {
        }
    }

    @Override // android.inputmethodservice.InputMethodService
    public View onCreateCandidatesView() {
        return M.dv();
    }

    @Override // android.inputmethodservice.InputMethodService
    public InlineSuggestionsRequest onCreateInlineSuggestionsRequest(Bundle bundle) {
        return ModernKit.createInlineSuggestionsRequest(this, bundle);
    }

    @Override // android.inputmethodservice.InputMethodService, android.inputmethodservice.AbstractInputMethodService
    public AbstractInputMethodService.AbstractInputMethodImpl onCreateInputMethodInterface() {
        return new MyInputMethodImpl();
    }

    @Override // android.inputmethodservice.InputMethodService
    public View onCreateInputView() {
        return ModernKit.wrapInputView(this, M.init());
    }

    @Override // android.inputmethodservice.InputMethodService, android.inputmethodservice.AbstractInputMethodService, android.app.Service
    public void onDestroy() {
        ModernKit.logEvent("IME", "onDestroy");
        unregisterReceiver(this.mReceiver);
        super.onDestroy();
        S.s.s();
        CM cm = this.cm;
        if (cm != null) {
            cm.d();
        }
    }

    @Override // android.inputmethodservice.InputMethodService
    public void onDisplayCompletions(CompletionInfo[] completionInfoArr) {
        try {
            if (!this.fs) {
                M.c.ci2 = null;
                return;
            }
            M.c.ci2 = completionInfoArr;
            if (completionInfoArr != null && M.sg != null) {
                M.sg.ivw = true;
            }
            M.v.iv();
        } catch (Throwable th) {
            M.err(th);
        }
    }

    @Override // android.inputmethodservice.InputMethodService
    public boolean onEvaluateFullscreenMode() {
        return this.fs;
    }

    @Override // android.inputmethodservice.InputMethodService
    public boolean onEvaluateInputViewShown() {
        boolean zOnEvaluateInputViewShown = super.onEvaluateInputViewShown();
        return !zOnEvaluateInputViewShown ? this.hko : zOnEvaluateInputViewShown;
    }

    @Override // android.inputmethodservice.InputMethodService
    public boolean onExtractTextContextMenuItem(int i) {
        M.v.d();
        return super.onExtractTextContextMenuItem(i);
    }

    @Override // android.inputmethodservice.InputMethodService
    public void onFinishInput() {
        ModernKit.logEvent("IME", "onFinishInput");
        super.onFinishInput();
        C c = M.c;
        if (c == null || c.nw == null) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis > S.s.g("NW.mt", jCurrentTimeMillis) + 10368000000L) {
            M.c.nw.tdb();
            S.s.s("NW.mt", jCurrentTimeMillis);
        }
    }

    @Override // android.inputmethodservice.InputMethodService
    public void onFinishInputView(boolean z) {
        super.onFinishInputView(z);
        CalcEngine.close();
        ous(2);
        K k = M.k;
        if (k != null) {
            k.ulck1();
        }
        T t = this.t;
        if (t != null) {
            t.ofv1();
        }
        C c = M.c;
        if (c != null) {
            c.moved = false;
        }
        W w = M.w;
        if (w != null) {
            w.rs();
        }
        M.v.d();
    }

    @Override // android.inputmethodservice.InputMethodService
    public boolean onInlineSuggestionsResponse(InlineSuggestionsResponse inlineSuggestionsResponse) {
        return ModernKit.handleInlineSuggestionsResponse(this, inlineSuggestionsResponse);
    }

    @Override // android.inputmethodservice.InputMethodService, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (Old.api(11) && keyEvent.isCtrlPressed()) {
            return false;
        }
        try {
            ous(2);
            if (i != 4 || !bk(0)) {
                okd = okd(i, keyEvent);
                return okd;
            }
            if (!keyEvent.isLongPress()) {
                okd = false;
                return M.v.v;
            }
            M.k.gs(this.bk[0]);
            okd = true;
            return true;
        } catch (Throwable th) {
            M.err(th);
            okd = false;
        }
    }

    @Override // android.inputmethodservice.InputMethodService, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (Old.api(11) && keyEvent.isCtrlPressed()) {
            return false;
        }
        vk(i, false);
        if (i > 143) {
            return false;
        }
        boolean z = true;
        if (i == 4) {
            if (bk(0)) {
                if (okd) {
                    okd = false;
                    super.onKeyUp(i, keyEvent);
                    return true;
                }
                if (M.v.hb()) {
                    return true;
                }
            }
        } else if (!Old.api(14)) {
            this.ous = 0;
        }
        if (!okd && !super.onKeyUp(i, keyEvent)) {
            z = false;
        }
        okd = false;
        if (this.m.ku(i)) {
            return z;
        }
        this.m.aakp(this.ic);
        return z;
    }

    @Override // android.inputmethodservice.AbstractInputMethodService, android.app.Service, android.content.ComponentCallbacks
    public void onLowMemory() {
        K.D1 d1;
        this.tf = null;
        this.ec = null;
        K k = M.k;
        if (k == null || (d1 = k.d1) == null) {
            return;
        }
        d1.rs();
    }

    @Override // android.inputmethodservice.InputMethodService
    public void onStartInput(EditorInfo editorInfo, boolean z) {
        try {
            this.ic = getCurrentInputConnection();
            try {
                this.hko = this.ihk || super.onEvaluateInputViewShown();
            } catch (Throwable unused) {
            }
            if (!z) {
                ModernKit.scheduleClearAutofillBar();
                M.v.v = false;
            }
            if (S.s.pk || z || !this.hko) {
                osi(z);
            }
            ous(2);
            M.c.up();
        } catch (Throwable th) {
            M.err(th);
        }
    }

    @Override // android.inputmethodservice.InputMethodService
    public void onStartInputView(EditorInfo editorInfo, boolean z) {
        try {
            this.ic = getCurrentInputConnection();
            lis();
            this.cl = editorInfo.actionLabel;
            String str = editorInfo.packageName;
            String str2 = this.pn;
            if (str != str2) {
                if (str2 == null) {
                    osi(true);
                }
                ool(editorInfo);
            }
            osi(editorInfo);
            M.v.v = true;
            M.c.rs();
            if (!z) {
                DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
                M.dm = displayMetrics;
                String str3 = displayMetrics.widthPixels > displayMetrics.heightPixels ? LSC : M.N;
                boolean zEquals = str3.equals(V.m);
                V v = M.v;
                if (!zEquals) {
                    V.m = str3;
                    v.ls();
                    v.us();
                }
                v.snap();
                ImeNavColor.forceSync(v);
                us();
                this.ca = false;
                if (this.isbs) {
                    this.pc = ' ';
                }
                if (!this.wb && this.p && this.ttc) {
                    rct(false);
                }
            }
            bc("on");
        } catch (Throwable th) {
            M.err(th);
        }
        if (VO.r == null || this.pn.indexOf(VO.pn) == -1) {
            return;
        }
        M.c.s(VO.r);
        sct(VO.r[0]);
        VO.r = null;
    }

    @Override // android.inputmethodservice.InputMethodService
    public void onUpdateSelection(int i, int i2, int i3, int i4, int i5, int i6) {
        try {
            super.onUpdateSelection(i, i2, i3, i4, i5, i6);
        } catch (Throwable unused) {
        }
        if (i4 == 0) {
            try {
                M.w.rs();
            } catch (Throwable th) {
                M.err(th);
                return;
            }
        }
        if (i5 == -1 && this.ud.cs != -1 && M.k.te.d == 0 && M.sg != null) {
            M.sg.mS.clear();
            M.w.rs();
        }
        this.ud.ous(i, i2, i3, i4, i5, i6);
        this.hs = i4 != i3;
        if (M.l.zt == -1 && M.k.te.d <= 0 && !M.k.te.t.dr) {
            int i7 = i2 - i4;
            if (i4 != i6 && (i7 < -3 || i7 > 3)) {
                M.w.fg();
                this.prw = null;
            }
            if (i6 != -1 && i6 != i4) {
                this.ous = 0;
            }
            if (this.hs) {
                fc();
                if (Math.abs(i4 - i3) < 4000) {
                    trf();
                    return;
                }
                return;
            }
            if (i2 != i) {
                this.se = 10;
                this.see = i2;
                this.seb = i;
            } else {
                this.se--;
            }
            int i8 = this.ous;
            if (i8 > 0) {
                this.ous = i8 - 1;
            } else {
                us();
                ous(i, i2, i3, i4, i5, i6);
            }
        }
    }

    @Override // android.inputmethodservice.InputMethodService
    public void onViewClicked(boolean z) {
        this.ous = 0;
        super.onViewClicked(z);
        if (this.ttc) {
            return;
        }
        try {
            M.v.s();
            fc();
        } catch (Throwable th) {
            M.err(th);
        }
    }

    public void ool(EditorInfo editorInfo) {
        String str = editorInfo.packageName;
        this.pn = str;
        this.ho = false;
        if (str == null) {
            return;
        }
        this.ssg = Build.MANUFACTURER.indexOf("samsung") != -1;
        boolean z = !na(this.pn, new String[]{"com.android.email", "com.android.mms"}) && this.ssg;
        na(this.pn, new String[]{"com.whatsapp", "com.jb.gosms"});
        TF tf = this.tf;
        if (tf != null && tf.asc) {
            this.tf = null;
        }
        if (z) {
            this.obc = false;
            return;
        }
        if (this.pn.startsWith(MA) || this.pn.indexOf("com.geekycorp.TifnaghDictionary") != -1) {
            lf();
            return;
        }
        if (this.pn.startsWith(HO)) {
            this.ho = true;
            return;
        }
        if (this.pn.indexOf(ZW) != -1) {
            lz();
        } else if (this.pn.indexOf("kl.kbd.tool") != -1) {
            S.s.pk = false;
        } else {
            cf(true);
        }
    }

    void osi1() {
        osi(getCurrentInputEditorInfo());
    }

    public void ous(int i) {
        if (this.ous < i) {
            this.ous = i;
        }
    }

    void p() {
        List<CharSequence> listInjectIntoList;
        Suggest suggest;
        int i;
        String strGac;
        this.ic.beginBatchEdit();
        try {
            this.ca = false;
            int size = M.w.size();
            if (size > 86 && M.lc.l(X.ko) && (strGac = M.w.gac()) != null && (size = strGac.length()) > 3) {
                int i2 = size - 2;
                cm(strGac.substring(0, i2));
                StringBuilder sbGsb = M.gsb();
                while (i2 < size) {
                    Ko.h2j(strGac.charAt(i2), sbGsb);
                    i2++;
                }
                M.w.set(sbGsb);
                sct();
                size = 0;
            }
            if (size < 1) {
                M.c.rs();
            } else if (M.lc.l(X.ip)) {
                char cLc = M.w.lc();
                if (cLc == 660) {
                    M.c.s(new String[]{"Ɂ", "ʕ", "ʡ", "ʢ", "ʖ", "ƾ", "ˀ", "ɂ"});
                } else if (cLc != 720) {
                    int lowerCase = Character.toLowerCase(cLc) - 'a';
                    if (lowerCase >= 0 && lowerCase < E.ipa.length) {
                        M.c.s(E.ipa[lowerCase]);
                    }
                } else {
                    M.c.s(new String[]{"ː", "|", "‖", "ˑ", "͡", "͜", "‿", "ˈ", "ˌ", "̆", "̬", "̩", "̯", "̝", "̞", "̟", "̠"});
                }
            } else if (size == 2 && UR.m1(M.w.c1()) && !UR.m(M.w.lc())) {
                this.ud.cmt(Character.toString(M.w.c1()));
                M.w.eat(1);
                sct();
            } else {
                char cC1 = M.w.c1();
                if (size > 0) {
                    H.isH(cC1);
                }
                if (M.sg == null) {
                    listInjectIntoList = UserDictAutoText.injectIntoList(M.w, null);
                } else {
                    Old.dicParam();
                    if (!M.w.ns() || (i = this.th) >= 500) {
                        this.th = 100;
                    } else {
                        this.th = i + 5;
                    }
                    Suggest suggest2 = M.sg;
                    W w = M.w;
                    listInjectIntoList = UserDictAutoText.injectIntoList(w, suggest2.getSuggestions(null, w, false, this.prw));
                    if (listInjectIntoList.size() == 0 && "PZY".indexOf(M.l.zt) == -1) {
                        M.k.ts.rs();
                        M.k.te.rs();
                    }
                    this.ca |= S.s.ac && (suggest = M.sg) != null && suggest.hasMinimalCorrection();
                }
                if (M.lc.phw()) {
                    String[] strArrSuggest = M.h.suggest(M.w.lc(), size);
                    if (strArrSuggest != null) {
                        this.ca = true;
                        if (listInjectIntoList != null) {
                            String str = strArrSuggest[0];
                            if (!M.w.ns() && str != null) {
                                M.i.sct(str.subSequence(0, str.length() - 1));
                            }
                            Old.add(listInjectIntoList, strArrSuggest, 0);
                        }
                    } else if (!M.w.ns()) {
                        M.w.rs();
                    }
                }
                int size2 = listInjectIntoList != null ? listInjectIntoList.size() : 0;
                if (size2 >= 2 || !M.lc.l(X.ko)) {
                    M.c.s(listInjectIntoList);
                    if (listInjectIntoList != null && size2 < 50 && M.w.ns()) {
                        trf(M.w.ot(), listInjectIntoList);
                    }
                }
            }
        } finally {
            this.ic.endBatchEdit();
            M.v.iv();
        }
    }

    /* JADX WARN: Code duplicated, block: B:59:0x00f0 A[Catch: all -> 0x016f, TryCatch #0 {all -> 0x016f, blocks: (B:18:0x0030, B:29:0x004d, B:31:0x0053, B:33:0x0059, B:36:0x0062, B:38:0x006c, B:40:0x0070, B:43:0x007a, B:44:0x007d, B:46:0x0092, B:48:0x0099, B:50:0x00a1, B:52:0x00a9, B:54:0x00b5, B:57:0x00d7, B:58:0x00e6, B:59:0x00f0, B:63:0x00fd, B:65:0x0105, B:66:0x0109, B:68:0x010d, B:70:0x0111, B:73:0x011b, B:75:0x0123, B:77:0x0131, B:78:0x0136, B:79:0x0143, B:81:0x014b, B:82:0x0154, B:85:0x0167, B:83:0x0160, B:84:0x0164), top: B:89:0x0030 }] */
    void p(Object obj) {
        this.hwk = obj == this;
        InputConnection currentInputConnection = getCurrentInputConnection();
        this.ic = currentInputConnection;
        if (currentInputConnection == null) {
            return;
        }
        currentInputConnection.beginBatchEdit();
        char cLc = M.w.lc();
        if (CalcEngine.interceptChar(cLc)) {
            W w = M.w;
            if (w != null) {
                w.rs();
            }
            InputConnection inputConnection = this.ic;
            if (inputConnection != null) {
                inputConnection.endBatchEdit();
                return;
            }
            return;
        }
        try {
            if (!sp()) {
                if (cLc == 2) {
                    del();
                } else if (cLc != 7) {
                    if (obj == this && this.m.uc()) {
                        cLc = Character.toUpperCase(cLc);
                    }
                    if (this.sc && this.p && this.sp2_.length() > 0 && cLc == ' ') {
                        char cPpc = ppc();
                        if (this.pc == ' ') {
                            this.ic.deleteSurroundingText(1, 0);
                            int iIndexOf = this.sp2_.indexOf(cPpc);
                            if (iIndexOf != -1) {
                                this.ic.deleteSurroundingText(1, 0);
                            }
                            String str = this.sp2_;
                            cLc = str.charAt((iIndexOf + 1) % str.length());
                        }
                    }
                    if (M.w.size() > 1) {
                        skc(M.w.lc(2));
                    }
                    skc(cLc);
                    pdk();
                    M.v.iv();
                } else {
                    cr();
                }
                M.w.rs();
                nwc1();
            } else if (cLc == 2) {
                del();
                this.isp = false;
            } else if (cLc != 7) {
                if (cLc == 63522) {
                    cLc = ' ';
                } else if (cLc == 63525) {
                    del();
                    this.isp = false;
                }
                if (cLc != ' ' && (!UR.isWordSep(cLc) || M.w.nc || M.k.mt.c > 0)) {
                    char cLcb = M.w.lcb();
                    if (this.isbs && this.isp && UR.isp(this.pc) && cLcb != 0) {
                        skc(' ');
                    }
                    this.ud.sct();
                    sct();
                    this.isp = !M.w.ns();
                    if (this.pw) {
                        fc();
                    }
                } else {
                    if (cLc == ' ' && M.l.zy() && M.w.size() > 1 && H.IsBopomofoAll(M.w.lc(2))) {
                        M.w.cs();
                        M.w.ac(175);
                        M.w.n();
                        this.ud.sct();
                        sct();
                        this.ic.endBatchEdit();
                        calc(cLc);
                        return;
                    }
                    M.w.cs();
                    this.t.cmw1(cLc);
                    pdk();
                }
            } else {
                M.w.cs();
                etr();
            }
        } catch (Throwable unused) {
        }
        this.ic.endBatchEdit();
        calc(cLc);
    }

    public void paste() {
        ous(1);
        this.ud.ds();
        pcma(android.R.id.paste);
        this.ud.paste();
    }

    public void pcb(int i) {
        if (i >= 0) {
            try {
                ClipData clipDataP = this.cm.p(i);
                if (Old.api(11)) {
                    cm2(clipDataP.getItemAt(0).getText());
                } else {
                    paste();
                }
            } catch (Throwable unused) {
            }
        }
    }

    public void pcma(int i) {
        InputConnection currentInputConnection = getCurrentInputConnection();
        if (currentInputConnection == null) {
            return;
        }
        currentInputConnection.performContextMenuAction(i);
    }

    public void prw(CharSequence charSequence) {
        String str;
        int i;
        StringBuilder sb;
        M.c.zhnw = null;
        if (charSequence == null) {
            return;
        }
        if (!UR.rcs1(charSequence.charAt(0))) {
            L l = M.l;
            if (L.s != L.sJa) {
                if (M.c.nw != null) {
                    NW nw = M.c.nw;
                    NW.nw.clear();
                    if (this.prw1 != null) {
                        NW nw2 = M.c.nw;
                        if (M.lc.nsp) {
                            sb = new StringBuilder();
                            sb.append(this.prw1.toString());
                        } else {
                            sb = new StringBuilder();
                            sb.append((Object) this.prw1);
                            sb.append(" ");
                        }
                        sb.append((Object) charSequence);
                        i = nw2.get(sb.toString());
                    } else {
                        i = 0;
                    }
                    if (i < 5) {
                        i += M.c.nw.get(charSequence);
                    }
                    if (i == 0) {
                        String[] strArrSplit = charSequence.toString().split(" ");
                        if (strArrSplit.length > 2) {
                            M.c.nw.get(strArrSplit[strArrSplit.length - 2] + " " + strArrSplit[strArrSplit.length - 1]);
                        }
                        CharSequence charSequence2 = this.prw1;
                        if (charSequence2 != null) {
                            String[] strArrSplit2 = charSequence2.toString().split(" ");
                            if (strArrSplit2.length > 1) {
                                M.c.nw.get(strArrSplit2[strArrSplit2.length - 1] + " " + ((Object) charSequence));
                            }
                        }
                    }
                }
                if (M.c.nw != null && this.prw1 != null) {
                    if (this.prw2 != null) {
                        NW nw3 = M.c.nw;
                        if (M.lc.nsp) {
                            str = this.prw2.toString() + ((Object) this.prw1);
                        } else {
                            str = ((Object) this.prw2) + " " + ((Object) this.prw1);
                        }
                        nw3.put(str, charSequence);
                        if (M.l.zt != -1 || Character.isUpperCase(this.prw1.charAt(0))) {
                            M.c.nw.put(this.prw1, charSequence);
                        }
                    } else {
                        M.c.nw.put(this.prw1, charSequence);
                    }
                }
                this.prw2 = this.prw1;
                this.prw1 = charSequence;
                ous(1);
                return;
            }
        }
        nwc();
    }

    void ps(CharSequence charSequence, int i, boolean z) {
        char cCharAt;
        M.k.ts.rs();
        M.k.te.rs();
        if (M.c.ci2 != null && i > 0 && i < M.c.ci2.length + 1) {
            this.ic.commitCompletion(M.c.ci2[i - 1]);
            return;
        }
        if (charSequence == null) {
            return;
        }
        S.s.vb();
        if (S.s.snd > 0.0f) {
            M.i.sef(6, S.s.snd);
        }
        int length = charSequence.length();
        if (length < 1) {
            return;
        }
        char cCharAt2 = charSequence.charAt(0);
        if (length == 1) {
            if (M.k.ll(cCharAt2)) {
                return;
            }
            if (UR.f8(cCharAt2)) {
                M.k.ed(false, cCharAt2, -1);
                return;
            } else if (UR.isWordSep(cCharAt2)) {
                cmw(fw(cCharAt2));
                return;
            }
        }
        boolean zIp = M.c.ip(i);
        if (zIp) {
            if (ddd(charSequence, length)) {
                return;
            }
            if (length > 2 && (((cCharAt = charSequence.charAt(0)) == '.' || cCharAt == '@') && this.pc == ' ')) {
                this.ic.deleteSurroundingText(1, 0);
            }
        }
        this.ic.beginBatchEdit();
        if (!zIp && z) {
            try {
                if (!M.c.emj) {
                    boolean zIsH = H.isH(cCharAt2);
                    if (M.l.zt != -1 && cCharAt2 != '=') {
                        if (cCharAt2 == 171) {
                            M.i.del2();
                        } else if (cCharAt2 != 8249) {
                            if (cCharAt2 != 8203 && !H.IsCJKPunct(cCharAt2) && !UR.enclosed(cCharAt2) && zhps(charSequence, length, zIsH)) {
                                this.ic.endBatchEdit();
                                return;
                            }
                        }
                        M.i.del2();
                        charSequence = charSequence.subSequence(1, length);
                        if (zhps(charSequence, length - 1, true)) {
                            this.ic.endBatchEdit();
                            return;
                        }
                    }
                }
            } catch (Throwable th) {
                this.ic.endBatchEdit();
                throw th;
            }
        }
        if (this.asw && !M.lc.udx() && M.c.s != null && charSequence.charAt(0) >= 'A' && M.sg != null && ((i == 0 && !M.sg.ivw) || !M.sg.hasMinimalCorrection())) {
            try {
                addWordToDictionary(charSequence, true);
            } catch (Throwable unused) {
            }
        }
        if (M.c.emj && M.c.moved) {
            pd();
            cm(charSequence);
            if (M.c.emj1) {
                E.rmb(charSequence);
            }
        } else {
            cm(charSequence);
            if (this.ps && !M.lc.nsp() && ("./".indexOf(charSequence.charAt(charSequence.length() - 1)) == -1 || charSequence.charAt(0) != 8203)) {
                this.ppc = this.pc;
                this.pc = ' ';
                skc(' ');
                if (nc() == ' ') {
                    this.ic.deleteSurroundingText(0, 1);
                }
            }
            L l = M.l;
            if (L.s == L.sJa) {
                Old.dicJa.learnWord(charSequence);
                M.c.s(M.sg.getSuggestions(new String[]{M.N}));
            }
        }
        this.ic.endBatchEdit();
        M.k.ulck3();
        if (M.l.am1) {
            M.v.iv();
        }
    }

    void rct(boolean z) {
        int length;
        CharSequence textAfterCursor;
        InputConnection currentInputConnection = getCurrentInputConnection();
        this.ic = currentInputConnection;
        if (currentInputConnection == null || gcp() <= 0) {
            return;
        }
        try {
            this.ic.beginBatchEdit();
            if (!z) {
                fc();
            }
            CharSequence textBeforeCursor = this.ic.getTextBeforeCursor(88, 0);
            if (textBeforeCursor != null && (length = textBeforeCursor.length()) > 0) {
                this.ppc = this.pc;
                this.pc = textBeforeCursor.charAt(length - 1);
                int i = 0;
                while (i < length) {
                    char cCharAt = textBeforeCursor.charAt((length - i) - 1);
                    if (z) {
                        if (!UR.m(cCharAt)) {
                            break;
                        } else {
                            i++;
                        }
                    } else if (UR.rcs(cCharAt)) {
                        break;
                    } else {
                        i++;
                    }
                }
                if (i != 0 && ((!M.lc.nbc() || z) && (textAfterCursor = this.ic.getTextAfterCursor(88, 0)) != null)) {
                    int length2 = textAfterCursor.length();
                    int i2 = 0;
                    while (i2 < length2) {
                        char cCharAt2 = textAfterCursor.charAt(i2);
                        if (z) {
                            if (!UR.m(cCharAt2)) {
                                break;
                            } else {
                                i2++;
                            }
                        } else if (UR.rcs(cCharAt2)) {
                            break;
                        } else {
                            i2++;
                        }
                        return;
                    }
                    int i3 = i2 + i;
                    if (i3 > 0) {
                        int i4 = length - i;
                        if (!UR.emj(textBeforeCursor.charAt(i4)) && i3 < 88) {
                            if (z) {
                                try {
                                    String str = textBeforeCursor.toString().substring(i4) + textAfterCursor.toString().substring(0, i2);
                                    String strRp = rp((M.lc.isCJ() ? str.replace((char) 65291, '+').replace((char) 65288, '(').replace((char) 65289, ')').replace((char) 65295, '/').replace((char) 65290, '*').replace((char) 65285, '%') : str).replace('#', '/').replace((char) 247, '/').replace((char) 215, '*').replace('-', (char) 65293));
                                    if (strRp.split("[\\+/÷－*]").length > 1) {
                                        String strNf = nf(UR.calc(strRp));
                                        int length3 = strNf.length();
                                        if (strNf.charAt(length3 - 1) == '0') {
                                            int i5 = length3 - 2;
                                            if (strNf.charAt(i5) == '.') {
                                                strNf = strNf.substring(0, i5);
                                            }
                                        }
                                        if (strNf.equalsIgnoreCase(strRp)) {
                                            M.c.zhnw = null;
                                        } else {
                                            ous(2);
                                            scr(strNf);
                                            this.prw = str;
                                        }
                                    }
                                } catch (Throwable unused) {
                                }
                            } else {
                                M.w.gac = null;
                                M.w.rs();
                                M.w.ap(textBeforeCursor, i4, length);
                                M.w.ap(textAfterCursor, 0, i2);
                                int iGcp = gcp();
                                int i6 = iGcp + i2;
                                this.ic.setSelection(i6, i6);
                                this.ic.setComposingRegion(iGcp - i, i6);
                                this.ct = M.w.gac();
                                p();
                                this.ud.ttc(textAfterCursor, i, i2);
                                ous(1);
                            }
                        }
                    }
                    return;
                }
            }
            this.ic.endBatchEdit();
        } catch (Throwable th) {
            try {
                th.printStackTrace();
            } finally {
                this.ic.endBatchEdit();
            }
        }
    }

    byte rctd(boolean z) {
        CharSequence charSequence;
        M.c.tdf = (byte) 2;
        try {
            ExtractedText extractedTextGxt = gxt();
            if (extractedTextGxt != null && extractedTextGxt.selectionStart == extractedTextGxt.selectionEnd) {
                CharSequence charSequence2 = extractedTextGxt.text;
                if (charSequence2.length() > 0) {
                    int i = extractedTextGxt.selectionEnd;
                    this.pc = i > 1 ? charSequence2.charAt(i - 1) : ' ';
                    this.ppc = i > 2 ? charSequence2.charAt(i - 2) : ' ';
                }
                CharSequence textBeforeCursor = this.ic.getTextBeforeCursor(88, 0);
                int length = textBeforeCursor.length();
                if (length <= 0 || UR.n(this.pc)) {
                    return (byte) 0;
                }
                int i2 = 0;
                if (!z) {
                    while (length > i2 && UR.dw(textBeforeCursor.charAt((length - i2) - 1))) {
                        i2++;
                    }
                    if (length > i2) {
                        i2++;
                    }
                }
                while (true) {
                    int i3 = length - i2;
                    if (i3 <= 0 || UR.rcs(textBeforeCursor.charAt(i3 - 1))) {
                        break;
                    }
                    i2++;
                }
                if (z && (charSequence = this.prw) != null) {
                    int length2 = charSequence.length();
                    if (i2 > 0) {
                        this.prw = null;
                        i2 = length2;
                    }
                }
                if (i2 > 0) {
                    int i4 = length - i2;
                    if (i4 >= 0 && UR.emj(textBeforeCursor.charAt(i4))) {
                        return (byte) 1;
                    }
                    this.ic.beginBatchEdit();
                    try {
                        this.ic.deleteSurroundingText(i2, 0);
                        String string = textBeforeCursor.subSequence(i4, length).toString();
                        if (z) {
                            this.ud.uc(string);
                            M.w.res();
                            if (M.w.gac == null) {
                                M.w.set(string);
                            }
                            ous(1);
                            sct();
                        } else {
                            this.ud.del(string);
                        }
                        return (byte) 2;
                    } finally {
                        this.ic.endBatchEdit();
                    }
                }
                return (byte) 0;
            }
            return (byte) 1;
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    void rd() {
        byte bRctd;
        nwc1();
        if (M.lc.nsp() || !this.obc) {
            bRctd = 1;
        } else {
            bRctd = rctd(true);
            if (2 <= bRctd) {
                return;
            }
        }
        if (!this.obc || bRctd != 0 || !M.w.hb()) {
            sdel();
            this.t.c1();
        } else {
            this.ic.deleteSurroundingText(1, 0);
            this.ud.del(" ");
            rctd(true);
            this.prw = null;
        }
    }

    boolean sa() {
        CharSequence charSequenceGst = gst();
        if (charSequenceGst != null && charSequenceGst.length() != 0) {
            return true;
        }
        sa1();
        CharSequence charSequenceGst2 = gst();
        return charSequenceGst2 != null && charSequenceGst2.length() > 0;
    }

    void sa1() {
        fc1();
        pcma(android.R.id.selectAll);
        this.t.sa1();
    }

    void sa2() {
        fc1();
        pcma(android.R.id.selectAll);
    }

    void sct(CharSequence charSequence) {
        if (charSequence == null) {
            charSequence = M.N;
        } else {
            int length = charSequence.length() - 1;
            if (length >= 0) {
                this.ppc = this.pc;
                this.pc = charSequence.charAt(length);
            }
            ous(this.pcb);
        }
        this.ct = charSequence;
        this.ic.setComposingText(charSequence, 1);
    }

    void sctc() {
        int length = this.ct.length();
        if (length <= 0) {
            this.ic.setComposingText(M.N, 1);
            return;
        }
        this.sps.clear();
        this.sps.append(this.ct);
        this.sps.setSpan(spRed, 0, length, 256);
        this.sps.setSpan(spul, 0, length, 256);
        this.ic.setComposingText(this.sps, 1);
    }

    void scv(boolean z) {
        boolean z2 = this.p && this.sc;
        setCandidatesViewShown(false);
        this.scv = z & z2;
    }

    public void sdel() {
        CharSequence charSequenceGst = gst();
        if (charSequenceGst == null) {
            charSequenceGst = this.ic.getTextBeforeCursor(1, 0);
            UD ud = this.ud;
            int i = ud.nss - 1;
            ud.nss = i;
            ud.nse = i;
        }
        sendDownUpKeyEvents(67);
        this.ud.del(charSequenceGst);
        M.w.fg();
    }

    void sdu(int i) {
        fc1();
        this.ic.sendKeyEvent(new KeyEvent(0, i));
        if (M.lc.l(X.lx)) {
            slp();
        }
        this.ic.sendKeyEvent(new KeyEvent(1, i));
    }

    void sdu(boolean z, boolean z2, boolean z3, int i) {
        if (this.wb || z2 || z3) {
            int i2 = z2 ? (z ? 1 : 0) | 4096 : z ? 1 : 0;
            if (z3) {
                i2 = (i2 == true ? 1 : 0) | 2;
            }
            int i3 = i2;
            long jUptimeMillis = SystemClock.uptimeMillis();
            if (z) {
                this.ic.sendKeyEvent(new KeyEvent(0, 59));
            }
            this.ic.sendKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 0, i, 0, i3 == true ? 1 : 0, -1, 0, 6));
            slp();
            this.ic.sendKeyEvent(new KeyEvent(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 1, i, 0, i3 == true ? 1 : 0, -1, 0, 6));
            if (z) {
                this.ic.sendKeyEvent(new KeyEvent(1, 59));
                return;
            }
            return;
        }
        if (z) {
            this.ic.sendKeyEvent(new KeyEvent(0, 59));
        }
        if (z2) {
            this.ic.sendKeyEvent(new KeyEvent(0, 113));
        }
        if (z3) {
            this.ic.sendKeyEvent(new KeyEvent(0, 57));
        }
        this.ic.sendKeyEvent(new KeyEvent(0, i));
        slp();
        this.ic.sendKeyEvent(new KeyEvent(1, i));
        if (z3) {
            this.ic.sendKeyEvent(new KeyEvent(1, 57));
        }
        if (z2) {
            this.ic.sendKeyEvent(new KeyEvent(1, 113));
        }
        if (z) {
            this.ic.sendKeyEvent(new KeyEvent(1, 59));
        }
    }

    public void se() {
        if (this.se1 == null) {
            this.se1 = new SE();
        }
    }

    public void sef(int i, float f) {
        ModernKit.playKeySound(this.mAudioManager, this.mSilentMode, i, f);
    }

    public String shk() {
        String[] strArr = {M.N, "[HIDE]", "[VOICE]"};
        int i = this.shk;
        return i < 3 ? strArr[i] : strArr[0];
    }

    public void shk(int i) {
        this.shk = i;
        if (i != 0) {
            ss1();
        } else {
            ss0();
        }
    }

    public void sk() {
        this.imm.showSoftInputFromInputMethod(this.mToken, 2);
    }

    void skc(char c) {
        ous(5);
        if (c == 0) {
            return;
        }
        String strG = M.l.g(c);
        if (strG != null) {
            cm1(strG, strG.length());
            return;
        }
        this.ud.ic(c);
        sendKeyChar(c);
        this.ppc = this.pc;
        this.pc = c;
    }

    void ssdu(boolean z, int i) {
        if (M.k.te.d > 0) {
            ous(1);
        }
        if (z) {
            sdu(true, false, false, i);
        } else {
            sdu(i);
        }
    }

    public void sw() {
        this.ic.finishComposingText();
        ExtractedText extractedTextGxt = gxt();
        if (extractedTextGxt == null) {
            return;
        }
        CharSequence charSequence = extractedTextGxt.text;
        int i = extractedTextGxt.selectionEnd - 1;
        if (i >= 0) {
            while (i < charSequence.length() && !UR.dw(charSequence.charAt(i))) {
                i++;
            }
        }
        int i2 = extractedTextGxt.selectionStart - 2;
        while (i2 > 0 && !UR.dw(charSequence.charAt(i2))) {
            i2--;
        }
        if (this.hs) {
            this.ic.setSelection(extractedTextGxt.startOffset + i2 + 1, extractedTextGxt.startOffset + i);
        } else {
            ssdu(true, 21);
        }
    }

    public Typeface tf(char c) {
        TF tf = this.tf;
        return tf != null ? tf.xtf(c) : M.v.tf;
    }

    public void tg() {
        if (M.i.isInputViewShown()) {
            requestHideSelf(0);
        } else {
            sk();
        }
    }

    void tr(CharSequence charSequence) {
        int length = charSequence.length();
        StringBuilder sbGsb = M.gsb();
        for (int i = 0; i < length; i++) {
            char cCharAt = charSequence.charAt(i);
            if (cCharAt == ' ') {
                if (sbGsb.length() > 0) {
                    prw(sbGsb.toString());
                }
                sbGsb.setLength(0);
            } else if (UR.isWordSep(cCharAt)) {
                if (sbGsb.length() > 0) {
                    prw(sbGsb.toString());
                }
                nwc();
                sbGsb.setLength(0);
            } else {
                sbGsb.append(cCharAt);
            }
        }
    }

    boolean trf() {
        CharSequence charSequenceGst = gst();
        if (charSequenceGst == null || charSequenceGst.length() <= 0 || M.sg == null) {
            return false;
        }
        M.sg.clearSuggestions();
        String string = charSequenceGst.toString();
        ArrayList<CharSequence> arrayList = NW.nw;
        arrayList.clear();
        trf(string, arrayList);
        return true;
    }

    void tz() {
        this.zw = !this.zw;
        this.tf = null;
        this.tf = new TF(cpc(MY));
        S.s.s();
    }

    public void uc(UD.I i, boolean z) {
        this.ic.beginBatchEdit();
        try {
            this.ic.setSelection(i.p1, i.p1);
            this.ic.deleteSurroundingText(0, i.p2);
            if (z) {
                M.w.set(i.s);
                sct();
            }
        } finally {
            this.ic.endBatchEdit();
        }
    }

    public void us() {
        char c;
        if (this.hs || M.k.te.t.mt || M.k.te.t.dr || M.k.lck || !this.aA || this.ic == null) {
            return;
        }
        M.k.rnl();
        EditorInfo currentInputEditorInfo = getCurrentInputEditorInfo();
        if (currentInputEditorInfo == null || this.pw || M.lc.nc()) {
            return;
        }
        if (this.pc == '\n' || (M.lc.l(X.el) && this.pc == ' ' && ((c = this.ppc) == ';' || c == 894))) {
            M.k.as();
        } else if (this.ic.getCursorCapsMode(currentInputEditorInfo.inputType) != 0) {
            M.k.as();
        }
    }

    boolean zhps(CharSequence charSequence, int i, boolean z) {
        int iCharAt = charSequence.charAt(i - 1);
        if (iCharAt <= M.w.i + 5) {
            i--;
            charSequence = charSequence.subSequence(0, i);
        } else {
            iCharAt = M.w.i;
        }
        if (i == 0) {
            return false;
        }
        if (!z) {
            if (!M.lc.zhen()) {
                char cCharAt = charSequence.charAt(0);
                if (!UR.n(cCharAt) && (cCharAt <= 255 || H.IsBopomofoAll(cCharAt))) {
                    M.w.setH(charSequence, iCharAt);
                }
            }
            cm(charSequence);
            return true;
        }
        CharSequence charSequence2 = this.prw2;
        cm1(charSequence, i);
        M.w.eat(iCharAt);
        if (M.w.i == 0) {
            ous(1);
            if (M.l.zt != -1 && M.c.nw() < 20 && this.prw1 != null) {
                String strPrwC = prwC(charSequence2);
                M.w.set(strPrwC);
                M.c.zhnw = M.h.suggest(strPrwC.charAt(strPrwC.length() - 1), strPrwC.length());
                try {
                    if (M.c.nw() == 1) {
                        NW nw = M.c.nw;
                        if (NW.nw.get(0).charAt(0) == M.c.zhnw[0].charAt(0)) {
                            NW nw2 = M.c.nw;
                            NW.nw.remove(0);
                        }
                    }
                } catch (Throwable unused) {
                }
                M.w.rs();
            }
        }
        sct();
        return true;
    }
}
