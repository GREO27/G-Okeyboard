package kl.ime.oh;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Message;
import android.os.Process;
import android.view.GestureDetector;
import android.view.MotionEvent;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class H implements Runnable {
    private static final int DoneRec = 0;
    public static final int eMaxPt = 1600;
    static int fhch = 0;
    static final String hl = "\u200b↓下載中文插件↓\nDownload Chinese plugin";
    public static int hwt = 300;
    static Paint p = new Paint(1);
    static Paint p2 = new Paint(1);
    private Paint.FontMetrics fm2;
    private Paint.FontMetrics fm4;
    Method m1;
    Method m2;
    Method m3;
    Method m4;
    Method m5;
    private Paint mBitmapPaint;
    private int mTargetScrollX;
    private int mTargetScrollY;
    public int n;
    private float[] pt;
    private String[] sug;
    private Thread thread;
    private float xRem;
    private float yRem;
    private KanjiBoard[] yb;
    public Candy candy = new Candy();
    public int hwF = 255;
    private int nPad = 1;
    private int sPad = 0;
    boolean old = false;
    private Paint p3 = new Paint(1);
    private Paint p4 = new Paint(1);
    private EMode mode = EMode.eNull;
    private char[] defChr = {28450, 26360};
    private GestureDetector mGestureDetector = new GestureDetector(new GestureDetector.SimpleOnGestureListener() { // from class: kl.ime.oh.H.1
        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
            H.access$1416(H.this, f);
            H.access$916(H.this, f2);
            if (Math.abs(H.this.mTargetScrollY) <= 13) {
                return true;
            }
            H.this.invalidate();
            return true;
        }
    });
    private Handler hRefresh = new Handler() { // from class: kl.ime.oh.H.2
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            if (message.what != 0) {
                return;
            }
            if (H.this.sug != null && H.this.sug.length > 0) {
                M.c.s(H.this.sug);
            }
            H.this.candy.pg = 0;
            H.this.invalidate();
            H.this.mode = EMode.eNull;
        }
    };
    private Rect rt = new Rect();
    EState state = EState.eHibernate;
    private int pi = 0;

    /* JADX INFO: renamed from: kl.ime.oh.H$3, reason: invalid class name */
    static /* synthetic */ class AnonymousClass3 {
        static final /* synthetic */ int[] $SwitchMap$kl$ime$oh$H$EMode;
        static final /* synthetic */ int[] $SwitchMap$kl$ime$oh$H$EState;

        static {
            int[] iArr = new int[EMode.values().length];
            $SwitchMap$kl$ime$oh$H$EMode = iArr;
            try {
                iArr[EMode.eWrite.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$kl$ime$oh$H$EMode[EMode.eCandy.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            int[] iArr2 = new int[EState.values().length];
            $SwitchMap$kl$ime$oh$H$EState = iArr2;
            try {
                iArr2[EState.eHibernate.ordinal()] = 1;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$kl$ime$oh$H$EState[EState.eWaking.ordinal()] = 2;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$kl$ime$oh$H$EState[EState.eRun.ordinal()] = 3;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    private class Candy {
        int b;
        int cH;
        int cW;
        int h;
        private char[] list;
        int nCol;
        int nRow;
        int pad;
        int pg;
        int r;

        private Candy() {
            this.list = new char[]{25163, 23531, 36664, 20837, 9670, 25163, 26360, 12365, 20837, 21147, 54596, 44592, 51077, 47141, 9670, 25163, 20889, 36755, 20837, 9670, 28204, 35430, 29256, 9670, 9670, 12505, 12540, 12479, 29256, 9670, 48288, 53440, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 28450, 26360, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 28450, 26360, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 28450, 26360, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 28450, 26360, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 25163, 23531, 36664, 20837, 9670, 25163, 26360, 12365, 20837, 21147, 54596, 44592, 51077, 47141, 9670, 25163, 20889, 36755, 20837, 9670, 28204, 35430, 29256, 9670, 9670, 12505, 12540, 12479, 29256, 9670, 48288, 53440, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 28450, 26360, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 28450, 26360, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 28450, 26360, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 28450, 26360, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670, 9670};
            this.nRow = 4;
            this.pg = 0;
            this.b = 2;
            this.pad = 0;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void d(Canvas canvas) {
            int[] iArr;
            int i = this.nCol < 4 ? 12 : 6;
            for (int i2 = 0; i2 < this.nRow * 2; i2++) {
                try {
                    int i3 = 0;
                    while (true) {
                        int i4 = this.nCol;
                        if (i3 < i4) {
                            int i5 = (this.nRow * i3) + i2;
                            int i6 = ((i4 - 1) - i3) * this.cW;
                            int i7 = (((this.cH * i2) + (this.r / 2)) + this.pad) - H.this.mTargetScrollY;
                            int i8 = 239 - ((i2 + i3) * i);
                            if (i8 < 3) {
                                i8 = 3;
                            }
                            Paint paint = H.this.p3;
                            V v = M.v;
                            if (v != null && (iArr = v.co) != null && iArr.length > 1) {
                                paint.setColor(iArr[1]);
                            }
                            paint.setAlpha(i8);
                            int i9 = i5 + (this.nCol * this.nRow * this.pg);
                            K k = M.k;
                            int i10 = this.b;
                            k.drr(canvas, i6 + i10, i7 + i10, (this.cW + i6) - i10, (this.cH + i7) - i10, H.this.p3);
                            H.p2.setColor(H.charColor(this.list[i9]));
                            canvas.drawText(this.list, i9, 1, i6 + (this.cW / 2), i7 + ((H.fhch + this.cH) / 2), H.p2);
                            i3++;
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            H.this.p3.setAlpha(40);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public char get(int i, int i2) {
            int iPt2i = pt2i(i, i2);
            if (iPt2i < 0 || iPt2i > this.list.length) {
                iPt2i = 0;
            }
            return this.list[iPt2i];
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void pgDown(int i) {
            int i2 = this.pg + i;
            this.pg = i2;
            if (i2 < 0) {
                this.pg = 0;
            }
            char[] cArr = this.list;
            int i3 = this.nCol * this.nRow;
            int i4 = this.pg;
            if (9670 == cArr[i3 * i4]) {
                this.pg = i4 - 1;
            }
            if (this.pg < 0) {
                this.pg = 0;
            }
            H.this.mTargetScrollY = 0;
            H.this.invalidate();
        }

        private int pt2i(int i, int i2) {
            int i3 = this.nCol;
            return (this.nRow * i3 * this.pg) + (((i3 - x2i(i, this.cW)) - 1) * this.nRow) + x2i(i2, this.cH);
        }

        private int x2i(int i, int i2) {
            return (i - this.pad) / i2;
        }

        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            this.h = i2;
            int i5 = this.nRow;
            int i6 = i2 / i5;
            this.cH = i6;
            int i7 = (i6 * 5) / 6;
            this.cW = i7;
            this.r = i2 % i5;
            if (i7 == 0) {
                this.cW = 1;
            }
            int i8 = H.this.yb[0].xBM / this.cW;
            this.nCol = i8;
            if (i8 < 2) {
                this.nCol = 2;
            }
            int i9 = H.this.yb[0].xBM;
            int i10 = this.nCol;
            this.cW = i9 / i10;
            if (i10 > 10) {
                this.nCol = 10;
            }
        }

        public String[] xa() {
            char c;
            StringBuilder sb = new StringBuilder();
            int i = 0;
            int i2 = 0;
            while (true) {
                char[] cArr = this.list;
                if (i2 >= cArr.length || (c = cArr[i2]) == 9670) {
                    break;
                }
                if (UR.abc(c)) {
                    sb.append(this.list[i2]);
                }
                i2++;
            }
            int length = sb.length();
            String[] strArr = length > 0 ? new String[length] : null;
            while (i < length) {
                int i3 = i + 1;
                strArr[i] = sb.substring(i, i3);
                i = i3;
            }
            return strArr;
        }
    }

    private enum EMode {
        eNull,
        eWrite,
        eCandy
    }

    private enum EState {
        eHibernate,
        eWaking,
        eRun
    }

    private class KanjiBoard {
        private Bitmap mBitmap;
        private Canvas mCanvas;
        private int xBM;
        private final byte lenPy = 12;
        private final byte nPy = 8;
        private final byte lenJP = 7;
        private final byte nJP = 7;
        private final byte lenJa = 4;
        private final byte nJa = 8;
        private final byte lenKo = 1;
        private final byte nKo = 4;
        private char[] c = {28450};
        private char[] py = {'H', 'a', 'n', '4', ',', 12559, 12578, 715, ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', 'h', 'o', 'n', '2', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', 12363, 12435, ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', 54620, ' ', ' ', ' ', ' '};

        public KanjiBoard(int i, int i2, int i3) {
            CreateCanvas(i, i2);
            this.xBM = i3;
        }

        private void CreateCanvas(int i, int i2) {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas();
            canvas.setBitmap(bitmapCreateBitmap);
            canvas.setDensity(M.dm.densityDpi);
            Bitmap bitmap = this.mBitmap;
            if (bitmap != null) {
                canvas.drawBitmap(bitmap, 0.0f, 0.0f, (Paint) null);
            }
            this.mBitmap = bitmapCreateBitmap;
            this.mCanvas = canvas;
        }

        private int JP(int i) {
            return (i * 7) + 96;
        }

        private int Ja(int i) {
            return (i * 4) + 145;
        }

        private int Ko(int i) {
            return i + 177;
        }

        private int Py(int i) {
            return i * 12;
        }

        private void clear() {
            int length = this.py.length;
            while (true) {
                int i = length - 1;
                if (length <= 0) {
                    return;
                }
                this.py[i] = ' ';
                length = i;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void d(Canvas canvas) {
            Bitmap bitmap = this.mBitmap;
            if (bitmap != null) {
                canvas.drawBitmap(bitmap, this.xBM, 0.0f, H.this.mBitmapPaint);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public char get() {
            return this.c[0];
        }

        private void getYBiao() throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
            H.this.getYinBiao(this.py, get());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void set(char c, int i) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
            char[] cArr = this.c;
            if (cArr[0] == c) {
                return;
            }
            cArr[0] = c;
            clear();
            getYBiao();
            H h = H.this;
            h.convert(h.candy.list, (char) i, get());
        }

        int H() {
            return this.mCanvas.getHeight();
        }

        int W() {
            return this.mCanvas.getWidth();
        }

        float X(float f) {
            int iW = W();
            float f2 = f - this.xBM;
            if (f2 < 0.0f) {
                return 0.0f;
            }
            float f3 = iW;
            return f2 > f3 ? f3 : f2;
        }

        float Y(float f) {
            int iH = H();
            if (f < 0.0f) {
                return 0.0f;
            }
            float f2 = iH;
            return f > f2 ? f2 : f;
        }

        public void clearStrokes() {
            H.this.pi = 0;
            Canvas canvas = this.mCanvas;
            if (canvas != null) {
                int height = canvas.getHeight();
                int width = this.mCanvas.getWidth();
                int i = width / 50;
                this.mBitmap.eraseColor(0);
                M.k.ss(0, M.k.p);
                M.k.p.setColor(M.v.co[1]);
                M.k.drr(this.mCanvas, i, 0, width - i, height, M.k.p);
                int i2 = i << 1;
                H.this.p3.setColor(M.v.co[2]);
                H.this.p3.setAlpha(51);
                float f = width / 2;
                float f2 = i2;
                int i3 = height - i2;
                this.mCanvas.drawLine(f, f2, f, i3, H.this.p3);
                float f3 = height / 2;
                float f4 = width - i2;
                this.mCanvas.drawLine(f2, f3, f4, f3, H.this.p3);
                H.this.p3.setColor(0);
                H.p2.setColor(M.v.co[2]);
                H.p2.setAlpha(119);
                H.this.p4.setColor(M.v.co[2]);
                H.this.p4.setAlpha(51);
                this.mCanvas.drawText(this.c, 0, 1, f, ((height - H.this.fm4.ascent) - H.this.fm4.descent) / 2.0f, H.this.p4);
                H.p2.setTextAlign(Paint.Align.LEFT);
                int i4 = 0;
                while (i4 < 8) {
                    Canvas canvas2 = this.mCanvas;
                    char[] cArr = this.py;
                    int iPy = Py(i4);
                    i4++;
                    canvas2.drawText(cArr, iPy, 11, f2, (H.fhch * i4) + i2 + H.this.fm2.ascent + H.this.fm2.descent, H.p2);
                }
                for (int i5 = 0; i5 < 4; i5++) {
                    this.mCanvas.drawText(this.py, Ko(i5), 1, f2, i3 - (H.fhch * i5), H.p2);
                }
                H.p2.setTextAlign(Paint.Align.RIGHT);
                int i6 = 0;
                while (i6 < 7) {
                    Canvas canvas3 = this.mCanvas;
                    char[] cArr2 = this.py;
                    int iJP = JP(i6);
                    i6++;
                    canvas3.drawText(cArr2, iJP, 7, f4, (H.fhch * i6) + i2 + H.this.fm2.ascent + H.this.fm2.descent, H.p2);
                }
                for (int i7 = 0; i7 < 8; i7++) {
                    this.mCanvas.drawText(this.py, Ja(i7), 4, f4, i3 - (H.fhch * i7), H.p2);
                }
                H.p2.setTextAlign(Paint.Align.CENTER);
                H.this.invalidate();
            }
        }

        protected void finalize() throws Throwable {
            super.finalize();
            this.mBitmap.recycle();
        }
    }

    public H() {
        this.pt = null;
        float[] fArr = new float[1603];
        this.pt = fArr;
        fArr[0] = -1.0f;
        this.mBitmapPaint = new Paint(2);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth((M.dm.densityDpi * 3.0f) / 256.0f);
        p2.setColor(-1);
        p2.setAntiAlias(true);
        p2.setTextAlign(Paint.Align.CENTER);
        this.fm2 = p2.getFontMetrics();
        this.p3.setStyle(Paint.Style.FILL);
        this.p3.setStrokeWidth(0.0f);
        this.p3.setColor(1140850688);
        this.p4.setStyle(Paint.Style.FILL);
        this.p4.setStrokeWidth(2.0f);
        this.p4.setTextAlign(Paint.Align.CENTER);
        Process.setThreadPriority(-8);
        Thread thread = new Thread(this);
        this.thread = thread;
        thread.start();
    }

    private static boolean InRange(char c, char c2, char c3) {
        return c <= c2 && c2 <= c3;
    }

    static boolean IsAsciiPunct(char c) {
        return (!InRange(' ', c, '~') || IsEnglish(c) || IsHWDigit(c)) ? false : true;
    }

    static boolean IsBopomofoAll(char c) {
        return InRange((char) 12544, c, (char) 12591);
    }

    static boolean IsCJKPunct(char c) {
        return InRange(UR.cjksp, c, (char) 12351) || IsFWAscii(c);
    }

    private static boolean IsCJamu(char c) {
        return InRange((char) 12592, c, (char) 12687);
    }

    private static boolean IsEnclosed(char c) {
        return InRange((char) 12800, c, (char) 13054);
    }

    static boolean IsEnglish(char c) {
        return IsHWUpper(c) || IsHWLower(c);
    }

    static boolean IsFWAscii(char c) {
        return InRange((char) 65281, c, (char) 65374);
    }

    private static boolean IsHWAscii(char c) {
        return InRange((char) 0, c, (char) 255);
    }

    static boolean IsHWDigit(char c) {
        return InRange('0', c, '9');
    }

    private static boolean IsHWLower(char c) {
        return InRange('a', c, 'z');
    }

    private static boolean IsHWUpper(char c) {
        return InRange('A', c, 'Z');
    }

    static boolean IsHangul(char c) {
        return InRange((char) 44032, c, (char) 55215);
    }

    static boolean IsHangulAll(char c) {
        return IsCJamu(c) || IsJamu(c) || IsHangul(c);
    }

    static boolean IsHiragana(char c) {
        return InRange((char) 12352, c, (char) 12447);
    }

    private static boolean IsJamu(char c) {
        return InRange((char) 4352, c, (char) 4607);
    }

    private static boolean IsKatakana(char c) {
        return InRange((char) 12448, c, (char) 12543);
    }

    static boolean IsPunct(char c) {
        return IsCJKPunct(c) || IsAsciiPunct(c);
    }

    static /* synthetic */ int access$1416(H h, float f) {
        int i = (int) (h.mTargetScrollX + f);
        h.mTargetScrollX = i;
        return i;
    }

    static /* synthetic */ int access$916(H h, float f) {
        int i = (int) (h.mTargetScrollY + f);
        h.mTargetScrollY = i;
        return i;
    }

    private void add(float f, float f2) {
        KanjiBoard kanjiBoard = this.yb[this.sPad];
        float fX = kanjiBoard.X(f);
        float fY = kanjiBoard.Y(f2);
        int i = this.pi;
        if (i >= 1600) {
            return;
        }
        float[] fArr = this.pt;
        boolean z = fArr[i] != -1.0f;
        synchronized (fArr) {
            float[] fArr2 = this.pt;
            int i2 = this.pi;
            fArr2[i2 + 1] = fX;
            int i3 = i2 + 2;
            this.pi = i3;
            fArr2[i3] = fY;
        }
        p.setColor(M.v.co[2]);
        if (z) {
            Canvas canvas = this.yb[this.sPad].mCanvas;
            float[] fArr3 = this.pt;
            int i4 = this.pi;
            canvas.drawLine(fArr3[i4 - 3], fArr3[i4 - 2], fArr3[i4 - 1], fArr3[i4], p);
        } else {
            Canvas canvas2 = this.yb[this.sPad].mCanvas;
            float[] fArr4 = this.pt;
            int i5 = this.pi;
            canvas2.drawCircle(fArr4[i5 - 1], fArr4[i5], 1.0f, p);
        }
        invalidate();
        int iW = this.yb[this.sPad].W() / 3;
        int i6 = ((int) fX) + this.yb[this.sPad].xBM;
        int i7 = (int) fY;
        postInvalidateDelayed(100, fX > ((float) iW) ? (-iW) + i6 : i6, (-iW) + i7, iW + i6, iW + i7);
    }

    static int bits() {
        switch (M.lc.ul[0]) {
            case X.ja /* 24938 */:
            case X.ain /* 7235937 */:
            case X.ryu /* 7698802 */:
                return 37;
            case X.ko /* 28523 */:
                return 35;
            case X.zh_YG /* 1197041786 */:
            case X.zh_YP /* 1348036730 */:
            case X.zh_YY /* 1499031674 */:
                return 288;
            case X.zh_PY /* 1498441850 */:
                return 97;
            case X.zh_ZY /* 1499097210 */:
                return 41;
            default:
                return 49;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int charColor(char c) {
        if (IsBopomofoAll(c)) {
            return -11141121;
        }
        if (IsHiragana(c)) {
            return -17664;
        }
        if (IsKatakana(c)) {
            return -8913796;
        }
        if (IsCJKPunct(c)) {
            return -3372801;
        }
        if (IsEnclosed(c)) {
            return -239;
        }
        if (IsHangulAll(c)) {
            return -4540;
        }
        if (IsHWDigit(c)) {
            return -20836;
        }
        if (IsHWUpper(c)) {
            return -5570748;
        }
        if (IsHWLower(c)) {
            return -13227;
        }
        if (IsHWAscii(c)) {
            return -1114113;
        }
        return isH(c) ? -1 : -1118482;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void convert(char[] cArr, char c, char c2) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        if (this.m3 == null) {
            getHW();
        }
        this.m3.invoke(null, cArr, Character.valueOf(c), Character.valueOf(c2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void getYinBiao(char[] cArr, char c) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        if (isH(c)) {
            if (this.m4 == null) {
                getHW();
            }
            this.m4.invoke(null, cArr, Character.valueOf(c));
        }
    }

    private float howFarY(float f) {
        return Math.abs(this.yRem - f);
    }

    static boolean isH(char c) {
        return InRange((char) 13312, c, (char) 40959);
    }

    public static boolean isKana(char c) {
        return IsHiragana(c) || IsKatakana(c);
    }

    private void pgDown(int i) {
        this.candy.pgDown(i);
        invalidate();
    }

    private void postInvalidateDelayed(int i, int i2, int i3, int i4, int i5) {
        M.v.v1.postInvalidateDelayed(i, i2, i3, i4, i5);
    }

    private String[] recognize(char[] cArr, float[] fArr, int i, int i2, int i3, int i4, int i5, String str, char c, int i6) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        if (this.m2 == null) {
            getHW();
        }
        return (String[]) this.m2.invoke(null, cArr, fArr, Integer.valueOf(i), Integer.valueOf(i2), Integer.valueOf(i3), Integer.valueOf(i4), Integer.valueOf(i5), str, Character.valueOf(c), Integer.valueOf(i6));
    }

    private void remember(float f, float f2) {
        this.xRem = f;
        this.yRem = f2;
    }

    private void signalAbort() {
    }

    private void up() {
        if (this.pi >= 1600) {
            return;
        }
        synchronized (this.pt) {
            float[] fArr = this.pt;
            int i = this.pi + 1;
            this.pi = i;
            fArr[i] = -1.0f;
        }
    }

    public void clearStrokes() {
        try {
            this.mode = EMode.eNull;
            for (int i = 0; i < this.nPad; i++) {
                this.yb[i].clearStrokes();
            }
            invalidate();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public boolean del() {
        this.mTargetScrollX = 0;
        this.mTargetScrollY = 0;
        if (this.pi <= 0) {
            return false;
        }
        clearStrokes();
        return true;
    }

    void getHW() {
        if (loadHW()) {
            return;
        }
        M.k.hl = hl;
    }

    public int h() {
        return this.candy.h;
    }

    public void invalidate() {
        M.v.iv();
    }

    public boolean isOK() {
        return this.m1 != null;
    }

    public boolean iss() {
        return Math.abs(this.mTargetScrollY) > h() / 3;
    }

    boolean isw() {
        return this.state == EState.eWaking;
    }

    boolean loadHW() {
        try {
            if (M.i.getPackageManager().getPackageInfo("klye.hanwriting", 0).versionCode < 19) {
                return false;
            }
            Class<?> clsLoadClass = M.i.createPackageContext("klye.hanwriting", 3).getClassLoader().loadClass("klye.hanwriting.M");
            this.m1 = clsLoadClass.getMethod("predict", String.class, Character.TYPE, Integer.TYPE);
            this.m2 = clsLoadClass.getMethod("recognize", char[].class, float[].class, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE, String.class, Character.TYPE, Integer.TYPE);
            this.m3 = clsLoadClass.getMethod("convert", char[].class, Character.TYPE, Character.TYPE);
            this.m4 = clsLoadClass.getMethod("getYinBiao", char[].class, Character.TYPE);
            this.m5 = clsLoadClass.getMethod("predict2", int[].class, Integer.TYPE, Integer.TYPE, Character.TYPE, Integer.TYPE);
            return true;
        } catch (Throwable th) {
            M.l(th);
            return false;
        }
    }

    public void onDraw(Canvas canvas) {
        if (this.yb == null) {
            return;
        }
        canvas.save();
        canvas.getClipBounds(this.rt);
        int i = 0;
        canvas.clipRect(0, 0, M.dm.widthPixels, h());
        this.candy.d(canvas);
        while (true) {
            KanjiBoard[] kanjiBoardArr = this.yb;
            if (i >= kanjiBoardArr.length) {
                canvas.restore();
                return;
            } else {
                kanjiBoardArr[i].d(canvas);
                i++;
            }
        }
    }

    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        if (i == 0 || i2 == 0) {
            return;
        }
        try {
            int i5 = i2 / 10;
            fhch = i5;
            p2.setTextSize(i5);
            this.p4.setTextSize((i2 * 2) / 3);
            this.fm4 = this.p4.getFontMetrics();
            int i6 = (i * 75) / 100;
            this.yb = new KanjiBoard[this.nPad];
            for (int i7 = 0; i7 < this.nPad; i7++) {
                this.yb[i7] = new KanjiBoard(i6, i2, i - ((this.nPad - i7) * i6));
                this.yb[i7].clearStrokes();
            }
            this.candy.onSizeChanged(i, i2, i3, i4);
        } catch (Throwable th) {
            M.l(th);
        }
    }

    /* JADX WARN: Code duplicated, block: B:65:0x0129  */
    /* JADX WARN: Code duplicated, block: B:67:0x0134 A[LOOP:0: B:66:0x0132->B:67:0x0134, LOOP_END] */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int historySize;
        if (this.yb == null) {
            return false;
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        if (x < this.yb[0].xBM && this.mode != EMode.eWrite && this.mGestureDetector.onTouchEvent(motionEvent)) {
            return true;
        }
        int action = motionEvent.getAction();
        if (action == 0) {
            this.mTargetScrollX = 0;
            this.mTargetScrollY = 0;
            this.mode = EMode.eWrite;
            remember(x, y);
            if (x < this.yb[0].xBM) {
                this.mode = EMode.eCandy;
            } else {
                if (this.nPad <= 1 || x <= this.yb[1].xBM) {
                    this.sPad = 0;
                } else {
                    this.sPad = 1;
                }
                if (AnonymousClass3.$SwitchMap$kl$ime$oh$H$EMode[this.mode.ordinal()] == 1) {
                    signalAbort();
                    this.old = false;
                    historySize = motionEvent.getHistorySize();
                    for (int i = 0; i < historySize; i += 6) {
                        add(motionEvent.getHistoricalX(i), motionEvent.getHistoricalY(i));
                    }
                    add(x, y);
                }
            }
        } else if (action == 1) {
            int i2 = AnonymousClass3.$SwitchMap$kl$ime$oh$H$EMode[this.mode.ordinal()];
            if (i2 == 1) {
                add(x, y);
                up();
                process();
                this.mode = EMode.eNull;
            } else if (i2 == 2) {
                try {
                    int i3 = this.mTargetScrollY;
                    if (i3 < -33) {
                        pgDown(-1);
                    } else if (i3 > 33) {
                        pgDown(1);
                    } else if (howFarY(y) < this.candy.cH) {
                        char c = this.candy.get((int) x, (int) y);
                        if (c == this.yb[this.sPad].get() || IsHWDigit(c)) {
                            this.old = false;
                        } else {
                            this.yb[this.sPad].set(c, Zh.hz);
                        }
                        if (M.l.zt != -1) {
                            if (this.old) {
                                M.i.del2();
                            }
                            M.i.zhps(Character.toString(c), 1, true);
                        } else {
                            if (this.old) {
                                M.w.cs();
                            }
                            M.w.ac(c);
                            M.w.n();
                        }
                        M.i.p(this);
                        this.old = true;
                        this.candy.pg = 0;
                        clearStrokes();
                        this.mode = EMode.eNull;
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
                this.mode = EMode.eNull;
            }
        } else if (action == 2) {
            if (AnonymousClass3.$SwitchMap$kl$ime$oh$H$EMode[this.mode.ordinal()] == 1) {
                signalAbort();
                this.old = false;
                historySize = motionEvent.getHistorySize();
                while (i < historySize) {
                    add(motionEvent.getHistoricalX(i), motionEvent.getHistoricalY(i));
                }
                add(x, y);
            }
        }
        return true;
    }

    public String[] predict2(int[] iArr, int i, int i2, char c, int i3) {
        try {
            if (this.m5 == null) {
                loadHW();
            }
            if (this.m5 == null) {
                M.noti(M.i, "請更新插件", M.hp("hw.html"), true);
            }
            String[] strArr = (String[]) this.m5.invoke(null, iArr, Integer.valueOf(i), Integer.valueOf(i2 | 256), Character.valueOf(c), Integer.valueOf(i3));
            this.n = strArr.length;
            return strArr;
        } catch (Throwable th) {
            M.l(th);
            this.m1 = null;
            return null;
        }
    }

    void process() {
        synchronized (this.thread) {
            this.thread.notify();
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        int i = -1;
        while (true) {
            try {
                int i2 = AnonymousClass3.$SwitchMap$kl$ime$oh$H$EState[this.state.ordinal()];
                if (i2 == 1) {
                    synchronized (this.thread) {
                        try {
                            this.thread.wait();
                        } catch (Throwable th) {
                            throw th;
                        }
                    }
                    this.state = EState.eWaking;
                } else if (i2 == 2) {
                    while (true) {
                        int i3 = this.pi;
                        if (i == i3) {
                            break;
                        }
                        try {
                            synchronized (this.thread) {
                                try {
                                    this.thread.wait(hwt);
                                } catch (Throwable th2) {
                                    throw th2;
                                }
                            }
                            i = i3;
                        } catch (Throwable th3) {
                            th = th3;
                            i = i3;
                            th.printStackTrace();
                            this.state = EState.eHibernate;
                        }
                    }
                    this.state = EState.eRun;
                } else if (i2 == 3) {
                    KanjiBoard kanjiBoard = this.yb[this.sPad];
                    if (this.pi > 0) {
                        String strGac = M.w.gac();
                        if (strGac == null) {
                            strGac = M.N;
                        }
                        String str = strGac;
                        char[] cArr = this.candy.list;
                        float[] fArr = this.pt;
                        int i4 = this.pi;
                        int iW = kanjiBoard.W();
                        int iH = kanjiBoard.H();
                        L l = M.l;
                        this.sug = recognize(cArr, fArr, i4, 0, 0, iW, iH, str, (char) (L.s == L.sJa ? 26085 : Zh.hz), bits());
                        this.hRefresh.sendEmptyMessage(0);
                    }
                    this.state = i != this.pi ? EState.eWaking : EState.eHibernate;
                }
            } catch (Throwable th4) {
                th = th4;
                th.printStackTrace();
                this.state = EState.eHibernate;
            }
        }
    }

    void sb(char c) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        if (this.yb == null || !M.hw()) {
            return;
        }
        KanjiBoard kanjiBoard = this.yb[this.sPad];
        if (kanjiBoard != null) {
            kanjiBoard.set(c, Zh.hz);
        }
        clearStrokes();
    }

    public void setV() {
        if (this.m1 == null) {
            getHW();
        }
    }

    public String strokesCode() {
        KanjiBoard kanjiBoard = this.yb[this.sPad];
        String str = (new String() + "int w=" + kanjiBoard.W() + ",h=" + kanjiBoard.H() + ",n=" + this.pi + ";") + "float ft[]={";
        for (int i = 0; i < this.pi; i++) {
            str = (str + ((int) this.pt[i])) + ",";
        }
        return str + "};";
    }

    public String[] suggest(char c, int i) {
        char c2 = (char) Zh.hz;
        if (i <= 0) {
            return null;
        }
        try {
            sb(c);
            if (M.w.ml()) {
                this.hwF |= 128;
            }
            return predict2(M.w.buf, i, 12, c2, this.hwF);
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    public boolean td() {
        return this.mode != EMode.eNull;
    }

    public boolean wm() {
        return this.mode == EMode.eWrite;
    }

    public void zhFlag() {
        this.hwF = 39;
        int iZtL = M.lc.ztL();
        if (iZtL == 67) {
            this.hwF |= 2048;
        } else if (iZtL == 80) {
            this.hwF |= 64;
        } else if (iZtL == 89) {
            this.hwF |= 256;
        } else if (iZtL == 90) {
            this.hwF |= 8;
        }
        if (!M.hw()) {
            this.hwF &= -2;
        }
        if (Zh.mh) {
            this.hwF |= 4096;
        }
        if (Zh.mhNgN) {
            this.hwF |= 8192;
        }
        if (Zh.mhNL) {
            this.hwF |= 16384;
        }
        if (Zh.mhHuF) {
            this.hwF |= 32768;
        }
        if (Zh.sy) {
            this.hwF |= 1024;
        }
    }
}
