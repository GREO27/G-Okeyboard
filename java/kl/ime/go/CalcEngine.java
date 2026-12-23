package kl.ime.go;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.MotionEvent;
import android.view.inputmethod.InputConnection;
import kl.ime.oh.L;
import kl.ime.oh.M;

/* JADX INFO: loaded from: classes.dex */
public final class CalcEngine {
    private static volatile boolean sActive = false;
    private static String sExpr = "";
    private static boolean sJustEvaluated = false;
    private static volatile int sLastTopY = 0;
    private static volatile boolean sOpening = false;
    private static String sResult = "";
    private static volatile float sRow0Bottom;

    private static final class Parser {
        int pos = 0;
        final String s;

        Parser(String str) {
            this.s = str;
        }

        double parseExpression() {
            double term = parseTerm();
            while (this.pos < this.s.length()) {
                char cCharAt = this.s.charAt(this.pos);
                if (cCharAt != '+') {
                    if (cCharAt != '-') {
                        break;
                    }
                    this.pos++;
                    term -= parseTerm();
                } else {
                    this.pos++;
                    term += parseTerm();
                }
            }
            return term;
        }

        double parsePostfix() {
            double primary = parsePrimary();
            while (this.pos < this.s.length() && this.s.charAt(this.pos) == '%') {
                this.pos++;
                primary /= 100.0d;
            }
            return primary;
        }

        double parsePrimary() {
            if (this.pos >= this.s.length()) {
                return Double.NaN;
            }
            if (this.s.charAt(this.pos) == '(') {
                this.pos++;
                double expression = parseExpression();
                if (this.pos < this.s.length() && this.s.charAt(this.pos) == ')') {
                    this.pos++;
                }
                return expression;
            }
            int i = this.pos;
            while (this.pos < this.s.length() && (Character.isDigit(this.s.charAt(this.pos)) || this.s.charAt(this.pos) == '.')) {
                this.pos++;
            }
            int i2 = this.pos;
            if (i == i2) {
                return Double.NaN;
            }
            return Double.parseDouble(this.s.substring(i, i2));
        }

        double parseTerm() {
            double unary = parseUnary();
            while (this.pos < this.s.length()) {
                char cCharAt = this.s.charAt(this.pos);
                if (cCharAt != '*') {
                    if (cCharAt != '/') {
                        break;
                    }
                    this.pos++;
                    double unary2 = parseUnary();
                    if (unary2 == 0.0d) {
                        return Double.NaN;
                    }
                    unary /= unary2;
                } else {
                    this.pos++;
                    unary *= parseUnary();
                }
            }
            return unary;
        }

        double parseUnary() {
            if (this.pos < this.s.length()) {
                char cCharAt = this.s.charAt(this.pos);
                if (cCharAt == '+') {
                    this.pos++;
                    return parseUnary();
                }
                if (cCharAt == '-') {
                    this.pos++;
                    return -parseUnary();
                }
                if (cCharAt == 8730) {
                    this.pos++;
                    double unary = parseUnary();
                    if (unary < 0.0d) {
                        return Double.NaN;
                    }
                    return Math.sqrt(unary);
                }
            }
            return parsePostfix();
        }
    }

    private CalcEngine() {
    }

    /* JADX WARN: Code duplicated, block: B:22:0x006c  */
    /* JADX WARN: Instruction removed from duplicated block: B:22:0x006c, please report this as an issue */
    private static void appendDot() {
        if (sJustEvaluated) {
            sExpr = "0.";
            sJustEvaluated = false;
            updatePreview();
            return;
        }
        for (int length = sExpr.length() - 1; length >= 0 && (Character.isDigit(sExpr.charAt(length)) || sExpr.charAt(length) == '.'); length--) {
            if (sExpr.charAt(length) == '.') {
                return;
            }
        }
        if (sExpr.isEmpty()) {
            sExpr += "0.";
        } else {
            String str = sExpr;
            if (Character.isDigit(str.charAt(str.length() - 1))) {
                sExpr += ".";
            } else {
                sExpr += "0.";
            }
        }
        updatePreview();
    }

    private static void appendOp(char c) {
        sJustEvaluated = false;
        if (sExpr.isEmpty()) {
            if (c == '-') {
                sExpr = "-";
                return;
            }
            return;
        }
        String str = sExpr;
        if (isOp(str.charAt(str.length() - 1))) {
            StringBuilder sb = new StringBuilder();
            String str2 = sExpr;
            sb.append(str2.substring(0, str2.length() - 1));
            sb.append(c);
            sExpr = sb.toString();
        } else {
            sExpr += c;
        }
        updatePreview();
    }

    private static void appendPercent() {
        if (sExpr.isEmpty()) {
            return;
        }
        sJustEvaluated = false;
        String str = sExpr;
        char cCharAt = str.charAt(str.length() - 1);
        if ((cCharAt < '0' || cCharAt > '9') && cCharAt != ')') {
            return;
        }
        sExpr += '%';
        updatePreview();
    }

    private static void appendRaw(char c) {
        if (sJustEvaluated && c == '(') {
            sExpr = "(";
            sJustEvaluated = false;
            updatePreview();
        } else {
            sJustEvaluated = false;
            sExpr += c;
            updatePreview();
        }
    }

    private static void appendSqrt() {
        if (sJustEvaluated) {
            if (!sExpr.isEmpty() && !sExpr.equals("Error")) {
                sExpr = "√(" + sExpr + ")";
                sJustEvaluated = false;
                updatePreview();
                return;
            }
            sExpr = M.N;
            sJustEvaluated = false;
        }
        sExpr += "√(";
        updatePreview();
    }

    private static void backspace() {
        if (sJustEvaluated) {
            clearAll();
        } else {
            if (sExpr.isEmpty()) {
                return;
            }
            String str = sExpr;
            sExpr = str.substring(0, str.length() - 1);
            updatePreview();
        }
    }

    private static void clearAll() {
        sExpr = M.N;
        sResult = M.N;
        sJustEvaluated = false;
    }

    private static void clearComposing() {
        InputConnection currentInputConnection;
        try {
            if (M.w != null) {
                M.w.rs();
            }
            if (M.i == null || (currentInputConnection = M.i.getCurrentInputConnection()) == null) {
                return;
            }
            currentInputConnection.finishComposingText();
        } catch (Throwable unused) {
        }
    }

    public static void close() {
        boolean z = sActive;
        sActive = false;
        sRow0Bottom = 0.0f;
        clearComposing();
        if (z && M.k != null) {
            sOpening = true;
            try {
                M.k.setCalcNumMode(false);
                sOpening = false;
            } catch (Throwable th) {
                sOpening = false;
                throw th;
            }
        }
        if (M.v != null) {
            M.v.iv();
        }
    }

    private static void commitOutput() {
        String strEvaluate;
        InputConnection currentInputConnection;
        if (!sResult.isEmpty() && !sResult.equals("Error")) {
            strEvaluate = sResult;
        } else if (sExpr.isEmpty()) {
            strEvaluate = M.N;
        } else {
            strEvaluate = evaluate(sExpr);
            if (strEvaluate == null || strEvaluate.equals("Error")) {
                strEvaluate = sExpr;
            }
        }
        clearComposing();
        if (strEvaluate.isEmpty() || M.i == null || (currentInputConnection = M.i.getCurrentInputConnection()) == null) {
            return;
        }
        currentInputConnection.commitText(strEvaluate, 1);
    }

    public static void drawTextbox(Canvas canvas, int i, int i2) {
        float f;
        float f2;
        float f3;
        if (!sActive || canvas == null || i <= 0) {
            return;
        }
        try {
            sLastTopY = i2;
            float fKh = sRow0Bottom;
            if (fKh < 10.0f) {
                fKh = M.k != null ? (M.k.kh() * (M.k.th1 + 10)) / 50.0f : 96.0f;
                sRow0Bottom = fKh;
            }
            float f4 = (M.v == null || M.v.mH <= 0) ? 640.0f : M.v.mH;
            if (M.k != null) {
                f = M.k.gw;
                f2 = M.k.gh;
                f3 = M.k.pd;
            } else {
                f = 0.0f;
                f2 = 0.0f;
                f3 = 0.0f;
            }
            float f5 = i;
            float f6 = ((f * f5) / 2000.0f) + ((f5 * f3) / 2000.0f);
            float f7 = ((f2 * f4) / 2000.0f) + ((f4 * f3) / 2000.0f);
            float f8 = f5 - f6;
            float fMax = fKh - f7;
            if (fMax <= 8.0f + f7) {
                fMax = Math.max(10.0f, fKh - 2.0f);
                f7 = 2.0f;
            }
            RectF rectF = new RectF(f6, f7, f8, fMax);
            int i3 = -14012100;
            int i4 = -1248771;
            int i5 = -5985351;
            if (M.v != null && M.v.co != null) {
                int[] iArr = M.v.co;
                i3 = iArr.length > 1 ? iArr[1] : -14012100;
                i4 = iArr.length > 2 ? iArr[2] : -1248771;
                if (iArr.length > 14) {
                    i5 = iArr[14];
                }
            }
            Paint paint = new Paint(1);
            paint.setColor(i3);
            paint.setStyle(Paint.Style.FILL);
            if (M.k != null) {
                M.k.drr(canvas, rectF, paint);
            } else {
                canvas.drawRoundRect(rectF, 12.0f, 12.0f, paint);
            }
            float fHeight = rectF.height();
            float fMax2 = Math.max(18.0f, 0.4f * fHeight);
            float fMax3 = Math.max(15.0f, fHeight * 0.34f);
            paint.setTypeface(Typeface.SANS_SERIF);
            float fCenterY = rectF.centerY() + (fMax2 * 0.34f);
            float fCenterY2 = rectF.centerY() + (fMax3 * 0.34f);
            float fMax4 = Math.max(0.95f * fHeight, rectF.width() * 0.1f);
            float f9 = rectF.right - (0.5f * fMax4);
            float f10 = rectF.right - (1.45f * fMax4);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(fMax3);
            paint.setColor(i5);
            canvas.drawText("×", f9, fCenterY2, paint);
            canvas.drawText("C", f10, fCenterY2, paint);
            float fMeasureText = rectF.right - (fMax4 * 2.0f);
            float fMax5 = rectF.left + Math.max(16.0f, fHeight * 0.28f);
            if (!sResult.isEmpty() && !sJustEvaluated) {
                String str = "= " + sResult;
                paint.setTextAlign(Paint.Align.RIGHT);
                paint.setTextSize(fMax3);
                paint.setColor(i5);
                canvas.drawText(str, fMeasureText, fCenterY2, paint);
                fMeasureText -= paint.measureText(str) + 16.0f;
            }
            String str2 = sExpr.isEmpty() ? "0" : sExpr;
            if (sExpr.isEmpty()) {
                i4 = i5;
            }
            paint.setColor(i4);
            paint.setTextAlign(Paint.Align.LEFT);
            paint.setTextSize(fMax2);
            float fMax6 = Math.max(40.0f, fMeasureText - fMax5);
            float fMeasureText2 = paint.measureText(str2);
            if (fMeasureText2 > fMax6) {
                float fMax7 = Math.max(14.0f, fMax2 * (fMax6 / fMeasureText2));
                paint.setTextSize(fMax7);
                fCenterY = rectF.centerY() + (fMax7 * 0.34f);
            }
            canvas.drawText(str2, fMax5, fCenterY, paint);
        } catch (Throwable unused) {
        }
    }

    public static String evaluate(String str) {
        if (str == null) {
            return M.N;
        }
        String strReplaceAll = str.replace((char) 215, '*').replace((char) 247, '/').replace(',', '.').replaceAll("\\s+", M.N);
        if (strReplaceAll.isEmpty()) {
            return M.N;
        }
        int i = 0;
        for (int i2 = 0; i2 < strReplaceAll.length(); i2++) {
            try {
                char cCharAt = strReplaceAll.charAt(i2);
                if (cCharAt == '(') {
                    i++;
                } else if (cCharAt == ')' && i > 0) {
                    i--;
                }
            } catch (Throwable unused) {
            }
        }
        StringBuilder sb = new StringBuilder(strReplaceAll);
        while (true) {
            int i3 = i - 1;
            if (i <= 0) {
                break;
            }
            sb.append(')');
            i = i3;
        }
        Parser parser = new Parser(sb.toString());
        double expression = parser.parseExpression();
        if (parser.pos >= parser.s.length() && !Double.isNaN(expression) && !Double.isInfinite(expression)) {
            return formatNumber(expression);
        }
        return "Error";
    }

    private static void evaluateNow() {
        String strEvaluate;
        if (sExpr.isEmpty() || (strEvaluate = evaluate(sExpr)) == null) {
            return;
        }
        sExpr = strEvaluate;
        sResult = strEvaluate;
        sJustEvaluated = true;
    }

    private static String formatNumber(double d) {
        if (Math.abs(d) < 1.0E-12d) {
            return "0";
        }
        long jRound = Math.round(d);
        if (Math.abs(d - jRound) < 1.0E-9d && Math.abs(d) < 1.0E15d) {
            return Long.toString(jRound);
        }
        String string = Double.toString(Math.round(d * 1.0E10d) / 1.0E10d);
        return string.endsWith(".0") ? string.substring(0, string.length() - 2) : string;
    }

    public static boolean handleRow0Touch(MotionEvent motionEvent) {
        boolean z = false;
        if (sActive && motionEvent != null) {
            if (M.k != null && M.k.st == 6) {
                float f = sLastTopY;
                float f2 = sRow0Bottom > 10.0f ? sRow0Bottom : 96.0f;
                float y = motionEvent.getY();
                if (y >= f && y < f + f2) {
                    z = true;
                    if (motionEvent.getActionMasked() == 1) {
                        float f3 = (M.v == null || M.v.mW <= 0) ? 1080.0f : M.v.mW;
                        float x = motionEvent.getX();
                        if (x >= 0.88f * f3) {
                            close();
                            return true;
                        }
                        if (x >= f3 * 0.76f) {
                            clearAll();
                            refresh();
                            return true;
                        }
                        evaluateNow();
                        refresh();
                    }
                }
                return z;
            }
            onLeftNumLayout();
        }
        return false;
    }

    public static boolean interceptChar(char c) {
        if (!sActive) {
            return false;
        }
        if (M.k == null || M.k.st != 6) {
            onLeftNumLayout();
            return false;
        }
        if (c >= 59648 && c <= 59903) {
            return false;
        }
        clearComposing();
        if (c == 2 || c == '\b') {
            backspace();
        } else if (c == 7 || c == '\n' || c == ' ' || c == 63522) {
            commitOutput();
        } else if (c == '=') {
            evaluateNow();
        } else if (c == 177) {
            toggleSign();
        } else if (c == 8730) {
            appendSqrt();
        } else if (c == '*' || c == 215) {
            appendOp((char) 215);
        } else if (c == '/' || c == 247) {
            appendOp((char) 247);
        } else if (c == '+' || c == '-') {
            appendOp(c);
        } else if (c == '%') {
            appendPercent();
        } else if (c == '(' || c == ')') {
            appendRaw(c);
        } else if (c == '.' || c == ',') {
            appendDot();
        } else if (c >= '0' && c <= '9') {
            if (sJustEvaluated) {
                sExpr = M.N;
                sJustEvaluated = false;
            }
            sExpr += c;
            updatePreview();
        }
        refresh();
        return true;
    }

    public static boolean isActive() {
        return sActive;
    }

    private static boolean isOp(char c) {
        return c == '+' || c == '-' || c == '*' || c == '/' || c == 215 || c == 247;
    }

    public static void onLeftNumLayout() {
        if (sOpening) {
            return;
        }
        if (sActive) {
            clearComposing();
        }
        sActive = false;
        sRow0Bottom = 0.0f;
    }

    public static void open() {
        sOpening = true;
        try {
            sActive = true;
            sExpr = M.N;
            sResult = M.N;
            sJustEvaluated = false;
            sRow0Bottom = 0.0f;
            clearComposing();
            if (M.c != null) {
                M.c.cm = null;
                M.c.emj = false;
            }
            if (M.k != null) {
                M.k.setCalcNumMode(true);
            }
            if (M.v != null) {
                M.v.iv();
            }
        } finally {
            sOpening = false;
        }
    }

    public static char overrideCalcKey(L l, int i, int i2, int i3, char c) {
        if (sActive && i == 6) {
            if (i2 == 1 && i3 == 5 && c == '/') {
                return '%';
            }
            if (i2 == 2 && i3 == 1 && c == '*') {
                return (char) 215;
            }
            if (i2 == 2 && i3 == 5 && c == '#') {
                return l != null ? l.getOrAddEmj20() : c;
            }
            if (i2 == 3 && i3 == 0 && c == '%') {
                return (char) 247;
            }
        }
        return c;
    }

    private static void refresh() {
        if (M.v != null) {
            M.v.iv();
        }
    }

    public static void setRow0Bottom(float f) {
        if (f > 10.0f) {
            sRow0Bottom = f;
        }
    }

    private static void toggleSign() {
        if (sExpr.isEmpty()) {
            sExpr = "-";
            return;
        }
        sJustEvaluated = false;
        if (!sExpr.startsWith("-") || sExpr.indexOf(43, 1) >= 0 || sExpr.indexOf(215, 1) >= 0 || sExpr.indexOf(247, 1) >= 0) {
            sExpr = "-(" + sExpr + ")";
        } else {
            sExpr = sExpr.substring(1);
        }
        updatePreview();
    }

    private static void updatePreview() {
        boolean zIsEmpty = sExpr.isEmpty();
        String str = M.N;
        if (zIsEmpty) {
            sResult = M.N;
            return;
        }
        String strEvaluate = evaluate(sExpr);
        if (strEvaluate != null && !strEvaluate.equals("Error")) {
            str = strEvaluate;
        }
        sResult = str;
    }
}
