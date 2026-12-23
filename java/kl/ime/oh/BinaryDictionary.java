package kl.ime.oh;

import android.content.Context;
import android.widget.Toast;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.channels.Channels;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class BinaryDictionary extends Dictionary {
    private static char f0;
    private static char f1;
    private static char f2;
    private static ByteBuffer sbuf;
    private int mDicTypeId;
    private int mDictLength;
    private ByteBuffer mNativeDictDirectBuffer;
    private static char[] mOutputChars = new char[7040];
    static final int MAX_WORDS = 80;
    private static int[] mFrequencies = new int[MAX_WORDS];

    static {
        try {
            System.loadLibrary("jni_ime");
        } catch (UnsatisfiedLinkError e) {
            M.l(e);
            System.exit(0);
        }
    }

    public BinaryDictionary(int i, ByteBuffer byteBuffer) {
        this.mDicTypeId = 1;
        this.mNativeDictDirectBuffer = byteBuffer;
        this.mDictLength = i;
    }

    public BinaryDictionary(Context context, int[] iArr, int i, int i2, int i3) {
        if ((!M.lc.phw() || !M.hwok()) && iArr != null && iArr.length > 0 && iArr[0] != 0) {
            loadDictionary(context, iArr, i2, i3);
        }
        this.mDicTypeId = i;
    }

    private ByteBuffer alc(int i) {
        ByteBuffer byteBuffer = sbuf;
        if (byteBuffer == null || byteBuffer.capacity() < i) {
            sbuf = ByteBuffer.allocateDirect(i).order(ByteOrder.nativeOrder());
        } else {
            sbuf.clear();
        }
        return sbuf;
    }

    private static void f2() {
        f2 = (char) 0;
        if (M.i.gml()) {
            f2 = (char) (f2 | 1);
        }
        if (M.i.vo) {
            f2 = (char) (f2 | 2);
        }
        if (M.i.aA) {
            return;
        }
        f1 = 'l';
    }

    private native int getFreq(ByteBuffer byteBuffer, char[] cArr, int i);

    private native int getSuggestionsNative(ByteBuffer byteBuffer, int i, int i2, int[] iArr, int i3, char[] cArr, int[] iArr2, int i4, int i5, int i6, int i7);

    private int getWords(int i, int[] iArr, boolean z, Dictionary.WordCallback wordCallback, int i2) {
        int[] iArr2;
        char[] cArr;
        char c;
        if (this.mNativeDictDirectBuffer == null) {
            return 0;
        }
        char[] cArr2 = mOutputChars;
        cArr2[0] = f0;
        cArr2[1] = f1;
        f2();
        char[] cArr3 = mOutputChars;
        cArr3[2] = f2;
        cArr3[3] = 0;
        Arrays.fill(mFrequencies, Integer.MIN_VALUE);
        int[] iArrBuf = M.w.buf();
        int length = M.w.gac.length();
        if (i <= length || !M.lc.l(X.vi)) {
            iArr2 = iArrBuf;
            length = i;
        } else {
            iArr2 = M.w.buf2;
        }
        if (length == 1 && M.lc.dsw()) {
            iArr2[length * 12] = M.lc.l(X.eh1) ? 48 : 46;
            length++;
        }
        int suggestionsNative = getSuggestionsNative(this.mNativeDictDirectBuffer, Old.TYPED_LETTER_MULTIPLIER, Old.FULL_WORD_FREQ_MULTIPLIER, iArr2, length, mOutputChars, mFrequencies, 88, MAX_WORDS, 12, i2);
        for (int i3 = 0; i3 < suggestionsNative && mFrequencies[i3] >= 1; i3++) {
            int i4 = i3 * 88;
            int i5 = 0;
            while (true) {
                int i6 = i4 + i5;
                cArr = mOutputChars;
                if (i6 >= cArr.length || (c = cArr[i6]) == 0) {
                    break;
                }
                if (z) {
                    cArr[i6] = (char) HKM.decode(c, M.lc.ul[0]);
                }
                i5++;
            }
            if (i5 > 0) {
                wordCallback.addWord(cArr, i4, i5, mFrequencies[i3], this.mDicTypeId, Dictionary.DataType.UNIGRAM);
            }
        }
        return suggestionsNative;
    }

    private native boolean isValidWordNative(ByteBuffer byteBuffer, char[] cArr, int i);

    private final void loadDictionary(Context context, int[] iArr, int i, int i2) {
        int i3 = 0;
        InputStream[] inputStreamArr = null;
        try {
            try {
                try {
                    int length = iArr.length;
                    inputStreamArr = new InputStream[length];
                    int iAvailable = 0;
                    for (int i4 = 0; i4 < iArr.length; i4++) {
                        InputStream inputStreamOpenRawResource = context.getResources().openRawResource(iArr[i4]);
                        inputStreamArr[i4] = inputStreamOpenRawResource;
                        iAvailable += inputStreamOpenRawResource.available();
                    }
                    this.mNativeDictDirectBuffer = alc(iAvailable);
                    int i5 = 0;
                    for (int i6 = 0; i6 < iArr.length; i6++) {
                        i5 += Channels.newChannel(inputStreamArr[i6]).read(this.mNativeDictDirectBuffer);
                    }
                    if (i5 == iAvailable) {
                        this.mDictLength = iAvailable;
                    }
                    while (i3 < length) {
                        inputStreamArr[i3].close();
                        i3++;
                    }
                } catch (Throwable th) {
                    if (inputStreamArr != null) {
                        while (i3 < inputStreamArr.length) {
                            try {
                                inputStreamArr[i3].close();
                                i3++;
                            } catch (Throwable th2) {
                                M.l(th2);
                            }
                        }
                    }
                    throw th;
                }
            } catch (Throwable unused) {
                Toast.makeText(context, "No available memory for binary dictionary", 1).show();
                if (inputStreamArr != null) {
                    while (i3 < inputStreamArr.length) {
                        inputStreamArr[i3].close();
                        i3++;
                    }
                }
            }
        } catch (Throwable th3) {
            M.l(th3);
        }
    }

    static void sf() {
        f2 = (char) 0;
        f1 = (char) 0;
        f0 = (char) 0;
        if (M.lc.ns) {
            f0 = 'i';
            return;
        }
        if (M.lc.cyr()) {
            f0 = 'c';
            f2();
        } else if (M.lc.dsw()) {
            f0 = '.';
        } else {
            f2();
        }
    }

    public static native int toAccentLess(int i);

    protected void finalize() throws Throwable {
        close();
        super.finalize();
    }

    public int getFreq(CharSequence charSequence) {
        if (this.mNativeDictDirectBuffer != null && charSequence != null) {
            try {
                char[] charArray = charSequence.toString().toCharArray();
                if (M.l.ned) {
                    for (int i = 0; i < charArray.length; i++) {
                        charArray[i] = (char) HKM.encode(charArray[i], M.lc.ul[0]);
                    }
                }
                int freq = getFreq(this.mNativeDictDirectBuffer, charArray, charArray.length);
                if (freq >= 0) {
                    return freq;
                }
                charArray[0] = Character.toLowerCase(charArray[0]);
                return getFreq(this.mNativeDictDirectBuffer, charArray, charArray.length);
            } catch (Throwable unused) {
            }
        }
        return -1;
    }

    public int getSize() {
        return this.mDictLength;
    }

    public int getWords(W w, Dictionary.WordCallback wordCallback, int[] iArr, boolean z, int i) {
        int size = w.size();
        if (size > 87) {
            return 0;
        }
        return getWords(size, iArr, z, wordCallback, i);
    }

    public void getWords(W w, Dictionary.WordCallback wordCallback, int[] iArr, int i) {
        getWords(w, wordCallback, iArr, M.l.ned, i);
    }

    public void getWords(String[] strArr, Dictionary.WordCallback wordCallback, int[] iArr) {
        int i;
        int i2;
        char[] cArr;
        if (this.mNativeDictDirectBuffer == null) {
            return;
        }
        int[] iArr2 = new int[88];
        int length = strArr.length;
        char c = 0;
        int i3 = 0;
        while (i3 < length) {
            String str = strArr[i3];
            if (str == null) {
                i = i3;
                i2 = length;
            } else {
                int length2 = str.length();
                for (int i4 = 0; i4 < length2; i4++) {
                    iArr2[i4] = str.charAt(i4);
                }
                Arrays.fill(mOutputChars, c);
                Arrays.fill(mFrequencies, Integer.MIN_VALUE);
                mOutputChars[c] = 'i';
                i = i3;
                i2 = length;
                int suggestionsNative = getSuggestionsNative(this.mNativeDictDirectBuffer, Old.TYPED_LETTER_MULTIPLIER, Old.FULL_WORD_FREQ_MULTIPLIER, iArr2, length2, mOutputChars, mFrequencies, 88, MAX_WORDS, 1, -1);
                for (int i5 = 0; i5 < suggestionsNative && mFrequencies[i5] >= 1; i5++) {
                    int i6 = i5 * 88;
                    int i7 = 0;
                    while (true) {
                        cArr = mOutputChars;
                        if (cArr[i6 + i7] == 0) {
                            break;
                        } else {
                            i7++;
                        }
                    }
                    if (i7 > 0) {
                        wordCallback.addWord(cArr, i6, i7, mFrequencies[i5], this.mDicTypeId, Dictionary.DataType.UNIGRAM);
                    }
                }
            }
            i3 = i + 1;
            length = i2;
            c = 0;
        }
    }

    @Override // kl.ime.oh.Dictionary
    public boolean isValidWord(CharSequence charSequence) {
        if (this.mNativeDictDirectBuffer == null || charSequence == null) {
            return false;
        }
        try {
            char[] charArray = charSequence.toString().toCharArray();
            if (M.l.ned) {
                for (int i = 0; i < charArray.length; i++) {
                    charArray[i] = (char) HKM.encode(charArray[i], M.lc.ul[0]);
                }
            }
            return isValidWordNative(this.mNativeDictDirectBuffer, charArray, charArray.length);
        } catch (Throwable unused) {
            return true;
        }
    }
}
