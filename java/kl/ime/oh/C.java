package kl.ime.oh;

import android.content.pm.PackageManager;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Message;
import android.view.MotionEvent;
import android.view.inputmethod.CompletionInfo;
import java.util.List;
import kl.ime.go.GOKSettingsUI;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public class C {
    static final int LM = 70;
    private static final int MAX = 2000;
    private static final int MWL = 18;
    CompletionInfo[] ci2;
    public CM cm;
    public boolean emj;
    boolean emj1;
    int fi;
    boolean ios;
    public int n;
    public NW nw;
    boolean oe;
    String[] p;
    int[] pa;
    int pi;
    public List<CharSequence> s;
    CharSequence[] sa;
    public boolean sdi;
    public TE1 te;
    String[] zhnw;
    private char[] buf = new char[MAX];
    private int[] bi = new int[200];
    public final float[] mWordX = new float[200];
    public boolean moved = false;
    private boolean down = false;
    public int ci = -1;
    char[] is = {'1', '2', '3', '4', '5', '6', '7', '8', '9', '0'};
    byte tdf = 0;

    /* JADX INFO: Access modifiers changed from: package-private */
    public class TE1 extends TE {
        TE1() {
        }

        @Override // kl.ime.oh.TE
        public void ad() {
            super.ad();
            this.d = (byte) 1;
            C.this.down = true;
            int i = this.x;
            this.x1 = i;
            this.x2 = i;
            int i2 = this.y;
            this.y1 = i2;
            this.y2 = i2;
            M.v.iv();
        }

        public void am() {
            if (this.d == 1) {
                if (this.x * 7 > M.v.mW && C.this.emj && !C.this.moved && fe(this.x, this.y) > M.k.thc) {
                    C.this.moved = true;
                    C c = C.this;
                    c.emj = false;
                    c.emj1 = false;
                }
                this.x1 = this.x;
                this.y1 = this.y;
                M.v.iv();
            }
        }

        /* JADX WARN: Code duplicated, block: B:17:0x0033  */
        @Override // kl.ime.oh.TE
        public void au() {
            boolean z;
            boolean z2;
            int iOsY = M.v.osY();
            if (!C.this.sdi || this.y >= iOsY) {
                z = true;
                z2 = false;
            } else {
                int i = this.x;
                int i2 = M.v.mW;
                if (C.this.emj) {
                    z = true;
                    if (i > i2 - iOsY) {
                        z2 = true;
                    } else {
                        z = true;
                        z2 = false;
                    }
                } else if (i < i2 / 10) {
                    z = true;
                    z2 = true;
                } else {
                    z = true;
                    if (i > i2 - (i2 / 10)) {
                        z2 = true;
                    } else {
                        z = true;
                        z2 = false;
                    }
                }
            }
            if (!C.this.emj && !z2) {
                C.this.moved = false;
                M.k.sl();
            }
            if (this.d != 0) {
                super.au();
                this.d = (byte) 0;
                if (z2) {
                    C.this.moved ^= z;
                } else {
                    M.w.bak2();
                    M.i.ps(C.this.ss(), C.this.ci, z);
                }
            }
            C.this.down = false;
            M.k.ra();
            M.v.iv();
            this.y1 = -1;
            this.x1 = -1;
        }

        @Override // kl.ime.oh.TE
        void hm(Message message) {
            if (!M.v.v || C.this.moved || message.what != 0 || C.this.pe() || M.v.ps.m || M.lc.udx()) {
                return;
            }
            CharSequence charSequenceSs = C.this.ss();
            if (charSequenceSs != null && charSequenceSs.length() == 1 && UR.f8(charSequenceSs.charAt(0))) {
                return;
            }
            this.d = M.i.lp(charSequenceSs);
        }

        public void mau(int i) {
            C.this.ci = i;
            this.d = (byte) 1;
            au();
            C c = C.this;
            this.d = (byte) 0;
            c.ci = 0;
        }
    }

    C() {
        TE1 te1 = new TE1();
        this.te = te1;
        this.pi = 0;
        te1.rs();
    }

    static void de(Canvas canvas, RectF rectF, Drawable drawable, int i) {
        int i2 = i / 4;
        drawable.setBounds(((int) rectF.left) + i2, ((int) rectF.top) + i2, (((int) rectF.left) + i) - i2, ((int) rectF.bottom) - i2);
        drawable.draw(canvas);
    }

    static boolean de(Canvas canvas, RectF rectF, CharSequence charSequence, int i) {
        try {
            if (M.i.ec == null) {
                return true;
            }
            StringBuilder sbGsb = M.gsb();
            E.ld(sbGsb, charSequence);
            de(canvas, rectF, Drawable.createFromStream(M.i.ec.open(sbGsb.toString()), null), i);
            return false;
        } catch (Throwable th) {
            M.l(th);
            return true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:77:0x015b  */
    private boolean di(int i, int[] iArr, float f, CharSequence charSequence, int i2, RectF rectF, Canvas canvas, int i3, int i4, float f2, int i5, int i6, int i7) {
        int length;
        int i8;
        CharSequence charSequencePyt = charSequence;
        if (charSequencePyt == null || (length = charSequence.length()) == 0) {
            return false;
        }
        char cCharAt = charSequencePyt.charAt(0);
        Drawable applicationIcon = null;
        if (length == 1) {
            int i9 = cCharAt >> '\b';
            if (i9 == 233) {
                char[] cArrGemj = M.l.gemj(cCharAt);
                if (UR.n(cArrGemj[1])) {
                    charSequencePyt = E.e1[K.num(cArrGemj)][0];
                }
                if (!de(canvas, rectF, charSequencePyt, (int) rectF.height())) {
                    charSequencePyt = M.N;
                }
            } else if (i9 == 244) {
                charSequencePyt = M.l.gmc2(cCharAt);
            } else if (i9 != 248) {
                switch (i9) {
                    case 239:
                        try {
                            applicationIcon = M.i.getPackageManager().getApplicationIcon(M.l.gsc(cCharAt).toString());
                            charSequencePyt = " ";
                        } catch (PackageManager.NameNotFoundException unused) {
                        }
                        break;
                    case 240:
                        char[] cArrGlo = M.l.glo(cCharAt);
                        if (UR.n(cArrGlo[1])) {
                            charSequencePyt = M.l.nm(K.num(cArrGlo));
                        }
                        break;
                    case 241:
                        char[] cArrGlg = M.l.glg(cCharAt);
                        charSequencePyt = !UR.n(cArrGlg[1]) ? X.dn(K.lc(cArrGlg)) : M.lc.nm(K.num(cArrGlg));
                        break;
                }
            } else {
                charSequencePyt = M.l.f8s(cCharAt);
            }
            length = charSequencePyt.length();
        } else {
            V.p.setTypeface(M.i.tf(cCharAt));
        }
        boolean z = M.i.pw1;
        int i10 = LM;
        byte b = (!z || this.moved) ? (byte) 70 : M.i.pwlm;
        if (length > b) {
            charSequencePyt = ((Object) charSequencePyt.subSequence(0, b)) + "…";
            length = charSequencePyt.length();
        }
        if (M.l.zt != -1) {
            if (H.isH(cCharAt) && charSequencePyt.charAt(length - 1) < 255) {
                length--;
            }
            String string = charSequencePyt.toString();
            if (Zh.pyt((CharSequence) string, length)) {
                charSequencePyt = Zh.pyt(string);
                length = charSequencePyt.length();
            }
        }
        CharSequence charSequence2 = charSequencePyt;
        if (length <= LM) {
            i10 = length;
        }
        if (M.w.nc || this.cm != null || !M.i.ca || this.sa == this.p || this.emj || charSequence2 == null) {
            i8 = i5;
        } else if ((this.sdi ? i - 1 : i) == dfi()) {
            i8 = M.v.co[MWL];
        } else {
            i8 = i5;
        }
        if (i8 == 0) {
            i8 = M.v.co[5];
        }
        V.p.setColor(i8);
        V.p2.setColor(i8);
        float fMeasureText = V.p.measureText(charSequence2, 0, i10) + f;
        if (fMeasureText < f2) {
            if (i != 0 || !this.sdi) {
                fMeasureText = f2;
            } else if (!this.emj) {
                fMeasureText = i3 / 10.0f;
            }
        }
        float f3 = i3 * 2;
        boolean z2 = fMeasureText * 3.0f > f3;
        if (z2) {
            fMeasureText = i3 / 2;
        }
        int i11 = iArr[1];
        int i12 = iArr[2];
        rectF.right = rectF.left + fMeasureText;
        float f4 = i3;
        if (rectF.right > f4 && rectF.left * 3.0f > f3) {
            rectF.right = f4;
            canvas.drawRect(rectF, M.k.p);
            rectF.left = 0.0f;
            rectF.right = rectF.left + fMeasureText;
            rectF.top = rectF.bottom;
            rectF.bottom += i2;
            if (rectF.bottom >= i4) {
                return true;
            }
            int i13 = iArr[0] + 1;
            iArr[0] = i13;
            i11 = i7 - (i13 * i12);
        }
        int i14 = i11;
        float[] fArr = this.mWordX;
        if (i < fArr.length) {
            fArr[i] = rectF.right;
        }
        boolean z3 = !(this.sdi && i == 0) && this.te.y1 > 0 && rectF.contains((float) this.te.x1, (float) this.te.y1);
        if (z3) {
            this.ci = i;
        }
        M.k.p.setColor(z3 ? M.v.co[5] : i6);
        canvas.drawRect(rectF, M.k.p);
        if (applicationIcon != null) {
            de(canvas, rectF, applicationIcon, (int) rectF.height());
        } else {
            dt(canvas, rectF, i2, cCharAt, charSequence2, i10, f, z2, i);
        }
        rectF.left = rectF.right;
        iArr[1] = i14 > i12 ? i14 - i12 : 0;
        return false;
    }

    private void dt(Canvas canvas, RectF rectF, int i, char c, CharSequence charSequence, int i2, float f, boolean z, int i3) {
        float f2;
        if (this.emj && !de(canvas, rectF, charSequence, i)) {
            return;
        }
        canvas.save();
        canvas.clipRect(rectF);
        if (M.l.so || z) {
            V.p2.setTypeface(M.i.tf(c));
            V v = M.v;
            Paint paint = V.p;
            if (this.cm != null) {
                f2 = 0.45f;
            } else {
                f2 = z ? 0.55f : 0.93f;
            }
            v.dt(canvas, charSequence, rectF, paint, f2, 0.0f, 0.0f);
        } else {
            canvas.drawText(charSequence, 0, i2, rectF.centerX(), rectF.centerY() + (f / 3.0f), V.p);
        }
        canvas.restore();
    }

    private void fk(int i, int i2, int i3) {
    }

    private CharSequence get(int i) {
        int i2 = i + this.fi;
        CM cm = this.cm;
        if (cm != null) {
            return cm.g(i2);
        }
        List<CharSequence> list = this.s;
        if (list != null) {
            CompletionInfo[] completionInfoArr = this.ci2;
            int length = completionInfoArr == null ? 0 : completionInfoArr.length;
            if (i2 > 0) {
                if (i2 < length + 1) {
                    return completionInfoArr[i2 - 1].getText();
                }
                i2 -= length;
            }
            return get(list, i2);
        }
        int iNw = nw();
        if (i2 < iNw) {
            return get(NW.nw, i2);
        }
        int iZhnw = zhnw() + iNw;
        if (i2 < iZhnw) {
            return this.zhnw[i2 - iNw];
        }
        CharSequence[] charSequenceArr = this.sa;
        if (charSequenceArr == null) {
            return M.k.ts.t ? M.N : M.w.gacT();
        }
        int i3 = i2 - iZhnw;
        if (i3 < charSequenceArr.length) {
            return charSequenceArr[i3];
        }
        return null;
    }

    private CharSequence get(List<CharSequence> list, int i) {
        int size = list.size();
        if (size <= 0 || i >= size) {
            return null;
        }
        CharSequence charSequence = list.get(i);
        return (!M.l.pp || charSequence == null || charSequence.length() <= 0 || charSequence.charAt(0) == 8203) ? charSequence : AP.ime(charSequence, false);
    }

    private CharSequence get2(int i) {
        int length;
        CharSequence charSequence = get(i);
        return (charSequence == null || (length = charSequence.length()) <= 0 || charSequence.charAt(length + (-1)) != ' ') ? charSequence : charSequence.toString().trim();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public CharSequence ss() {
        int i = this.ci;
        if (i == -1) {
            return null;
        }
        return get1(i);
    }

    private int sz() {
        int iSz1 = sz1();
        if (this.sdi) {
            iSz1++;
        }
        if (iSz1 == 0) {
            return 1;
        }
        return iSz1;
    }

    private int sz1() {
        int length;
        CM cm = this.cm;
        if (cm != null) {
            return cm.sz;
        }
        List<CharSequence> list = this.s;
        int iZhnw = 0;
        if (list != null) {
            length = list.size();
            CompletionInfo[] completionInfoArr = this.ci2;
            if (completionInfoArr != null) {
                iZhnw = completionInfoArr.length;
            }
        } else {
            CharSequence[] charSequenceArr = this.sa;
            if (charSequenceArr == null) {
                return 0;
            }
            length = charSequenceArr.length + nw();
            iZhnw = zhnw();
        }
        return length + iZhnw;
    }

    private int zhnw() {
        String[] strArr = this.zhnw;
        if (strArr == null) {
            return 0;
        }
        return strArr.length;
    }

    public boolean bu() {
        return this.moved || this.down;
    }

    public void d(Canvas canvas, int i, int i2, int i3) {
        if (!this.moved || this.emj || this.cm != null) {
            i2 -= i2 / LM;
        }
        M.k.sc();
        V.p.setTextAlign(Paint.Align.CENTER);
        M.k.p.clearShadowLayer();
        d2(canvas, i, i2, i3);
    }

    /* JADX WARN: Unreachable blocks removed: 1, instructions: 5 */
    public void d2(Canvas canvas, int i, int i2, int i3) {
        int i4;
        float f;
        RectF rectF;
        int i5;
        Canvas canvas2;
        float f2;
        int length;
        float f3;
        int i6;
        float f4;
        int i7;
        float f5;
        int i8 = i;
        int iOsY = M.v.osY() - ((M.v.mH * M.v.tm) / 1500);
        int iBrh = this.cm != null ? ((M.v.mH - M.k.brh()) * 2) / this.cm.sz : iOsY;
        if (this.moved && this.emj) {
            int i9 = (i2 - iOsY) - 1;
            iBrh = Math.max(iBrh, this.oe ? i9 / 3 : i9 / 5);
        }
        if (iBrh < 5) {
            return;
        }
        if (this.emj && this.oe) {
            iBrh = this.moved ? ((i2 - iOsY) - 1) / 3 : ((i2 - M.v.brh) * 97) / 300;
        }
        int expandedSugRowHeight = iBrh;
        float f6 = (expandedSugRowHeight * 3) / 7;
        M.k.sts(f6);
        if (this.moved && !this.emj && this.cm == null) {
            expandedSugRowHeight = GOKSettingsUI.getExpandedSugRowHeight(i2, expandedSugRowHeight);
        }
        RectF rectF2 = M.k.r;
        RectF rectF3 = M.k.r1;
        rectF2.top = 0.0f;
        float f7 = expandedSugRowHeight;
        rectF2.bottom = f7;
        rectF2.left = 0.0f;
        rectF2.right = 0.0f;
        this.n = sz();
        int i10 = M.v.co[12];
        if (i10 == 0) {
            i10 = M.v.co[3];
        }
        int i11 = i10;
        if (this.emj && this.moved) {
            if (this.sdi) {
                rectF2.bottom = iOsY;
            } else {
                rectF2.left = 0.0f;
                rectF2.top = 0.0f;
                rectF2.right = i;
                float f8 = iOsY;
                rectF2.bottom = f8;
                Paint paint = M.k.p;
                paint.setColor(i11);
                canvas.drawRect(rectF2, paint);
                rectF2.left = 0.0f;
                rectF2.right = 0.0f;
                rectF2.top = f8;
                rectF2.bottom = f8 + f7;
            }
        }
        int i12 = i11 >>> 24;
        int i13 = ((i8 >> 1) * 8) / M.dm.densityDpi;
        if (i13 == 0) {
            i13 = 1;
        }
        float f9 = i8 / i13;
        char c = 0;
        int[] iArr = {0, i12, i12 >> 5};
        this.ci = -1;
        int i14 = M.v.co[13];
        if (i14 == 0) {
            i14 = M.v.co[4];
        }
        int i15 = i14;
        int iDrawExpandedSuggestions = 0;
        while (true) {
            if (iDrawExpandedSuggestions >= this.n) {
                iDrawExpandedSuggestions = iDrawExpandedSuggestions;
                i4 = i11;
                f = f7;
                rectF = rectF2;
                i5 = expandedSugRowHeight;
                break;
            }
            if (this.moved && !this.emj && this.cm == null && (!this.sdi || iDrawExpandedSuggestions > 0)) {
                rectF = rectF2;
                i4 = i11;
                f = f7;
                i5 = expandedSugRowHeight;
                iDrawExpandedSuggestions = GOKSettingsUI.drawExpandedSuggestions(this, canvas, i, i2, iOsY, rectF2.left, iDrawExpandedSuggestions, f6, i4, i15);
                rectF.right = i;
                break;
            }
            try {
                int i16 = iDrawExpandedSuggestions;
                f4 = f9;
                i7 = i12;
                i4 = i11;
                f = f7;
                rectF = rectF2;
                f5 = f6;
                i5 = expandedSugRowHeight;
                try {
                    if (di(i16, iArr, ModernKit.getHeaderTextSizeForC(this, i16, iOsY, f6), get1(iDrawExpandedSuggestions), ModernKit.getHeaderRowHeightForC(this, i16, iOsY, expandedSugRowHeight), rectF2, canvas, (!this.sdi || (this.emj && this.moved) || iArr[c] != 0) ? i8 : i8 - iOsY, i2, f4, i15, i4, i7)) {
                        break;
                    }
                } catch (Throwable th) {
                    th = th;
                    M.l(th);
                }
            } catch (Throwable th2) {
                th = th2;
                iDrawExpandedSuggestions = iDrawExpandedSuggestions;
                f4 = f9;
                i7 = i12;
                i4 = i11;
                f = f7;
                rectF = rectF2;
                f5 = f6;
                i5 = expandedSugRowHeight;
            }
            ModernKit.restoreItemTextSizeForC(this, iDrawExpandedSuggestions, f5);
            if (iDrawExpandedSuggestions == 0 && this.emj && this.moved && this.sdi) {
                RectF rectF4 = rectF;
                rectF4.left = rectF4.right;
                rectF4.right = i;
                rectF4.top = 0.0f;
                float f10 = iOsY;
                rectF4.bottom = f10;
                Paint paint2 = M.k.p;
                paint2.setColor(i4);
                canvas.drawRect(rectF4, paint2);
                rectF4.left = 0.0f;
                rectF4.right = 0.0f;
                rectF4.top = f10;
                rectF4.bottom = f10 + f;
            }
            iDrawExpandedSuggestions++;
            i8 = i;
            i11 = i4;
            f6 = f5;
            f9 = f4;
            i12 = i7;
            f7 = f;
            rectF2 = rectF;
            expandedSugRowHeight = i5;
            c = 0;
        }
        if (this.moved) {
            int i17 = iDrawExpandedSuggestions + iDrawExpandedSuggestions + (this.n / iDrawExpandedSuggestions);
            int[] iArr2 = this.pa;
            if (iArr2 == null || (this.pi == 0 && iArr2.length < i17)) {
                this.pa = new int[i17];
            }
            this.pa[this.pi] = iDrawExpandedSuggestions;
        }
        RectF rectF5 = rectF;
        float f11 = i;
        if (rectF5.right < f11) {
            f2 = 0.0f;
            if (rectF5.left > 0.0f || iDrawExpandedSuggestions == 0) {
                rectF5.right = f11;
                int i18 = iArr[1];
                M.k.p.setColor(i4);
                canvas2 = canvas;
                canvas2.drawRect(rectF5, M.k.p);
            } else {
                canvas2 = canvas;
            }
        } else {
            canvas2 = canvas;
            f2 = 0.0f;
        }
        if (this.sdi) {
            rectF5.right = f11;
            float f12 = rectF5.right;
            if (this.emj && this.moved) {
                f3 = iOsY;
                i6 = iOsY;
            } else {
                f3 = f;
                i6 = i5;
            }
            rectF5.left = !this.emj ? f12 - (i / 10.0f) : f12 - f3;
            rectF5.top = f2;
            rectF5.bottom = f3;
            M.k.p.setColor(i4);
            canvas2.drawRect(rectF5, M.k.p);
            V.p.setAlpha(136);
            V.p.setTypeface(M.v.sf);
            canvas2.drawText(this.moved ? "x" : "▼", rectF5.centerX(), rectF5.bottom - (i6 / 3), V.p);
        }
        if (!this.moved || this.ci == -1) {
            return;
        }
        int i19 = M.v.mH / 9;
        rectF5.top = f2;
        int i20 = i19 * 2;
        rectF5.bottom = i20;
        rectF5.left = f2;
        M.k.p.setColor(855638016);
        float f13 = i19;
        V.p.setColor(-1);
        V.p.setTextSize(f13);
        CharSequence charSequence = get1(this.ci);
        if (charSequence == null || (length = charSequence.length()) <= 0) {
            return;
        }
        if (this.te.y < rectF5.bottom) {
            rectF5.offsetTo(f2, i2 - i20);
        }
        float f14 = i19 / 5;
        rectF5.inset(f14, f14);
        M.k.drr(canvas2, rectF5, M.k.p);
        V.p.setTypeface(M.i.tf(charSequence.charAt(0)));
        rectF5.inset(f14, f14);
        canvas.drawText(charSequence, 0, length, rectF5.centerX(), (f13 / 2.0f) + rectF5.centerY(), V.p);
    }

    public CharSequence df() {
        if (this.sa != null) {
            if (M.w.size() == 1) {
                return M.w.gac();
            }
            return null;
        }
        M.w.bak();
        if ((!M.i.p && this.fi == 0 && !M.lc.isCJ()) || NW.nw == this.s) {
            return null;
        }
        if (!pe() && sz1() != 0) {
            return get2((!M.w.nc && M.i.ac && this.tdf == 0 && M.i.ca && M.sg != null && M.sg.hasMainDictionary() && !M.sg.ivw && this.fi == 0 && this.p != this.sa) ? 1 : 0);
        }
        return M.w.gacT();
    }

    public int dfi() {
        return (M.sg == null || this.fi > 0 || M.sg.ivw || this.tdf != 0 || this.sa == this.p) ? 0 : 1;
    }

    public boolean fu(int i) {
        return this.te.y1 < i;
    }

    public CharSequence get1(int i) {
        if (this.sdi) {
            if (i == 0) {
                return "\uf85c";
            }
            i--;
        }
        return get(i);
    }

    public boolean hc() {
        return this.s != null || zhnw() + nw() > 0;
    }

    public boolean ip(int i) {
        return i >= nw() + zhnw() && this.sa == this.p;
    }

    public void l(String[] strArr) {
        this.p = strArr;
        this.sa = strArr;
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = strArr[i].trim();
        }
    }

    public void mrs() {
        this.down = false;
        this.te.rs();
        this.ci = -1;
    }

    public void mrs1() {
        this.moved = false;
        mrs();
    }

    public void np() {
        int i = this.pi;
        int[] iArr = this.pa;
        if (i < iArr.length - 1) {
            int i2 = this.fi;
            int i3 = iArr[i];
            if (i2 + i3 < this.n) {
                this.fi = i2 + i3;
                this.pi = i + 1;
            }
        }
    }

    int nw() {
        NW nw = this.nw;
        if (nw == null || this.emj) {
            return 0;
        }
        return nw.nw();
    }

    public void nwc() {
        if (this.nw == null) {
            return;
        }
        NW.nw.clear();
    }

    public boolean pe() {
        return this.s == null;
    }

    public boolean pp() {
        int i = this.pi;
        if (i <= 0) {
            return false;
        }
        int i2 = i - 1;
        this.pi = i2;
        int i3 = this.fi - this.pa[i2];
        this.fi = i3;
        if (i3 < 0) {
            this.fi = 0;
        }
        return true;
    }

    public void ps() {
        this.te.d = (byte) 1;
        M.c.ci = 1;
        M.c.te.au();
    }

    public void rs() {
        byte b = this.tdf;
        if (b > 0) {
            this.tdf = (byte) (b - 1);
        }
        if (this.moved && this.emj) {
            return;
        }
        this.sa = this.p;
        this.s = null;
        this.pi = 0;
        this.fi = 0;
        M.v.iv();
        this.cm = null;
    }

    public void rs1() {
        if (this.emj) {
            return;
        }
        rs();
    }

    public void s(List<CharSequence> list) {
        rs();
        if (list == null || list.size() == 0) {
            return;
        }
        this.s = list;
        this.sa = null;
    }

    public void s(CharSequence[] charSequenceArr) {
        M.i.ca = false;
        this.moved = false;
        rs();
        this.sa = charSequenceArr;
    }

    public void sc(int i) {
        if (i == 22 || i == 20) {
            this.fi++;
            return;
        }
        int i2 = this.fi;
        if (i2 > 0) {
            this.fi = i2 - 1;
        }
    }

    public void scr(int i) {
        int i2 = this.fi + i;
        this.fi = i2;
        if (i2 < 0) {
            this.fi = 0;
        }
    }

    public void te(MotionEvent motionEvent) {
        this.te.cp(motionEvent);
        int action = motionEvent.getAction() & 255;
        if (action == 0) {
            this.te.ad();
        } else if (action == 1) {
            this.te.au();
        } else {
            if (action != 2) {
                return;
            }
            this.te.am();
        }
    }

    public void up() {
        this.down = false;
        this.moved = false;
        this.cm = null;
        this.te.d = (byte) 0;
        M.k.sl();
        this.emj = false;
        this.emj1 = false;
    }
}
