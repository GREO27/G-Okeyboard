package kl.ime.oh;

import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import kl.ime.go.UserDictAutoText;

/* JADX INFO: loaded from: classes.dex */
public class Suggest implements Dictionary.WordCallback {
    public static final int APPROX_MAX_WORD_LENGTH = 32;
    public static final int CORRECTION_FULL = 2;
    public static final int CORRECTION_FULL_BIGRAM = 3;
    public static final int DIC_MAIN = 1;
    public static final int DIC_USER = 2;
    static final int LARGE_DICTIONARY_THRESHOLD = 100000;
    private static final int PREF_MAX_BIGRAMS = 1;
    private boolean gl;
    private boolean mHaveCorrection;
    private W mWC;
    private String ow;
    private String owl;
    private int mPrefMaxSuggestions = 80;
    private int[] mPriorities = new int[80];
    private int[] mBigramPriorities = new int[1];
    private int[] mNextLettersFrequencies = null;
    ArrayList<CharSequence> mS = new ArrayList<>();
    ArrayList<CharSequence> mBigramS = new ArrayList<>();
    private int mCorrectionMode = 2;
    boolean ivw = false;

    public Suggest(Context context, int[] iArr) {
        Old.dicParam();
        Old.dicM = new BinaryDictionary(context, iArr, 1, Old.TYPED_LETTER_MULTIPLIER, Old.FULL_WORD_FREQ_MULTIPLIER);
        BinaryDictionary.toAccentLess(0);
    }

    private void add(ArrayList<CharSequence> arrayList, int i, String str) {
        arrayList.add(Math.min(i, arrayList.size()), str);
    }

    private void collectGarbage(ArrayList<CharSequence> arrayList, int i) {
        arrayList.clear();
    }

    private boolean compareCaseInsensitive(String str, char[] cArr, int i, int i2) {
        int length;
        if (str == null || (length = str.length()) != i2) {
            return false;
        }
        for (int i3 = 0; i3 < length; i3++) {
            if (str.charAt(i3) != Character.toLowerCase(cArr[i + i3])) {
                return false;
            }
        }
        return true;
    }

    private boolean eq(String str, String str2) {
        int length = str2.length();
        for (int i = 0; i < length; i++) {
            if (str2.charAt(i) != str.charAt(i)) {
                return false;
            }
        }
        return true;
    }

    private boolean haveSufficientCommonality(String str, CharSequence charSequence) {
        int length = str.length();
        int length2 = charSequence.length();
        int iMin = Math.min(length, length2);
        if (iMin <= 2) {
            return true;
        }
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < iMin; i3++) {
            char lowerCase = ExpandableDictionary.toLowerCase(str.charAt(i3));
            if (lowerCase == ExpandableDictionary.toLowerCase(charSequence.charAt(i3))) {
                i++;
            } else {
                int i4 = i3 + 1;
                if (i4 >= length2 || lowerCase != ExpandableDictionary.toLowerCase(charSequence.charAt(i4))) {
                }
            }
            i2++;
        }
        int iMax = Math.max(i, i2);
        if (iMin <= 4) {
            return iMax >= 2;
        }
        return iMax > iMin / 2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void rd(boolean z) {
        int i;
        int size = this.mS.size();
        if (size < 2) {
            return;
        }
        CharSequence charSequence = null;
        long jH = 0;
        int i2 = 1;
        while (true) {
            i = 0;
            if (i2 >= size) {
                break;
            }
            CharSequence charSequence2 = this.mS.get(i2);
            if (Old.dicU2 == null || Old.dicU2.getFreq(charSequence2) != 1) {
                if (M.c.nw != null && charSequence == null) {
                    jH = M.c.nw.h(charSequence2);
                    if (8 < jH) {
                        removeFromS(i2);
                        size--;
                        charSequence = charSequence2;
                    }
                }
                while (i < i2) {
                    CharSequence charSequence3 = this.mS.get(i);
                    if (i == 0) {
                        charSequence3 = Old.to(charSequence3, M.lc.zt());
                    }
                    if (TextUtils.equals(charSequence2, charSequence3)) {
                        removeFromS(i2);
                        size--;
                        if (i == 0 && z) {
                            this.ivw = true;
                        }
                        i2--;
                        break;
                    }
                    i++;
                }
                i2++;
            } else {
                removeFromS(i2);
                size--;
            }
        }
        boolean zNs = M.w.ns();
        CharSequence charSequence4 = this.mS.get(0);
        if (Old.dicU2 != null && Old.dicU2.getFreq(charSequence4) == 1) {
            if (zNs) {
                this.ivw = false;
            } else {
                this.mS.remove(0);
            }
        }
        if (charSequence != null) {
            if (!zNs) {
                if (jH > 100 && jH > M.c.nw.h(charSequence4) * 101) {
                    i = 1;
                }
                this.mS.add(i ^ 1, charSequence);
                return;
            }
            this.mS.add(1, charSequence);
            this.mHaveCorrection = true;
            if (jH > 1000 && jH > M.c.nw.h(charSequence4) * 101) {
                i = 1;
            }
            this.ivw = (this.ivw ? 1 : 0) & (i ^ 1);
        }
    }

    private void removeFromS(int i) {
        this.mS.remove(i);
    }

    private int searchBigramSuggestion(char[] cArr, int i, int i2) {
        int size = this.mBigramS.size();
        for (int i3 = 0; i3 < size; i3++) {
            CharSequence charSequence = this.mBigramS.get(i3);
            int length = charSequence.length() - i2;
            if (length < 3 && length >= 0) {
                for (int i4 = 0; i4 < i2; i4++) {
                    if (Character.toLowerCase(charSequence.charAt(i4)) == Character.toLowerCase(cArr[i + i4])) {
                    }
                }
                return i3;
            }
        }
        return -1;
    }

    private CharSequence ss(int i) {
        return null;
    }

    private boolean url(String str) {
        String str2 = (String) (M.w.ns() ? this.owl : (CharSequence) this.mS.get(0));
        if (str2 == null || str.indexOf(str2) != 0) {
            return false;
        }
        ArrayList<CharSequence> arrayList = this.mS;
        arrayList.add(Math.min(arrayList.size(), 2), "\u200b\u200b←" + M.i.prw.toString().toLowerCase() + "." + str);
        return true;
    }

    protected void addBigramToSuggestions(CharSequence charSequence) {
        this.mS.add(charSequence);
    }

    @Override // kl.ime.oh.Dictionary.WordCallback
    public boolean addWord(String str, int i) {
        int i2;
        L l = M.l;
        int i3 = 0;
        if (L.s == L.sJa) {
            this.mS.add(0, str);
            return true;
        }
        if (this.mPriorities[this.mPrefMaxSuggestions - 1] >= i) {
            return true;
        }
        while (true) {
            i2 = this.mPrefMaxSuggestions;
            if (i3 >= i2 || this.mPriorities[i3] <= i) {
                break;
            }
            i3++;
        }
        if (i3 >= i2) {
            return true;
        }
        int[] iArr = this.mPriorities;
        System.arraycopy(iArr, i3, iArr, i3 + 1, (i2 - i3) - 1);
        this.mPriorities[i3] = i;
        this.mS.add(i3, str);
        return true;
    }

    @Override // kl.ime.oh.Dictionary.WordCallback
    public boolean addWord(char[] cArr, int i, int i2, int i3, int i4, Dictionary.DataType dataType) {
        return M.lc.dsw() ? addWordCJ(cArr, i, i2, i3, i4, dataType) : addWordNormal(cArr, i, i2, i3, i4, dataType);
    }

    public boolean addWordCJ(char[] cArr, int i, int i2, int i3, int i4, Dictionary.DataType dataType) {
        int i5 = 0;
        if (i2 == 0) {
            return false;
        }
        int[] iArr = this.mPriorities;
        int i6 = this.mPrefMaxSuggestions;
        StringBuilder sb = new StringBuilder(getApproxMaxWordLength());
        sb.append(cArr, i, i2);
        boolean zL = M.lc.l(X.ko);
        if (zL) {
            Ko.a2j(sb, i2);
            Ko.ime(sb, i2);
        }
        int iIndexOf = sb.indexOf(".");
        if (iIndexOf == -1) {
            i3 >>= 1;
            iIndexOf = i2;
        }
        if (iIndexOf != i2) {
            String strSubstring = sb.substring(iIndexOf + 1);
            if (!zL) {
                sb.setLength(0);
                sb.append(strSubstring);
            } else if (Ko.h) {
                int iIndexOf2 = strSubstring.indexOf("-");
                if (iIndexOf2 > 0) {
                    String strSubstring2 = strSubstring.substring(0, iIndexOf2);
                    String strSubstring3 = sb.substring(iIndexOf2, iIndexOf);
                    sb.setLength(iIndexOf2);
                    sb.append('(');
                    sb.append(strSubstring2);
                    sb.append(')');
                    sb.append(strSubstring3);
                } else if (iIndexOf2 == 0) {
                    String strSubstring4 = strSubstring.substring(1);
                    sb.setLength(iIndexOf);
                    sb.append('(');
                    sb.append(strSubstring4);
                    sb.append(')');
                } else {
                    sb.setLength(iIndexOf);
                    sb.append('(');
                    sb.append(strSubstring);
                    sb.append(')');
                }
                iIndexOf = sb.length();
            } else {
                sb.setLength(iIndexOf);
            }
        }
        if (sb.length() == 0) {
            return false;
        }
        if (M.lc.jfs()) {
            if (Zh.hz == 2) {
                Zh.toSimp(sb);
            } else if (M.l.zt == 67 && Zh.is(sb.charAt(0)) && Zh.gl) {
                return false;
            }
        }
        if (iArr[i6 - 1] >= i3) {
            return false;
        }
        while (i5 < i6) {
            int i7 = iArr[i5];
            if (i7 < i3 || (i7 == i3 && iIndexOf < this.mS.get(i5).length())) {
                break;
            }
            i5++;
        }
        if (i5 >= i6) {
            return true;
        }
        System.arraycopy(iArr, i5, iArr, i5 + 1, (i6 - i5) - 1);
        iArr[i5] = i3;
        this.mS.add(i5, sb);
        return true;
    }

    public boolean addWordNormal(char[] cArr, int i, int i2, int i3, int i4, Dictionary.DataType dataType) {
        ArrayList<CharSequence> arrayList;
        int[] iArr;
        int i5;
        if (dataType == Dictionary.DataType.BIGRAM) {
            arrayList = this.mBigramS;
            iArr = this.mBigramPriorities;
            i5 = 1;
        } else {
            arrayList = this.mS;
            iArr = this.mPriorities;
            i5 = this.mPrefMaxSuggestions;
        }
        String str = new String(cArr, i, i2);
        String str2 = this.ow;
        boolean z = str2 != null && str2.equals(str);
        this.ivw |= z;
        if (dataType == Dictionary.DataType.UNIGRAM) {
            if (this.mWC != null) {
                if ((!M.lc.l(X.en) && !M.lc.l(X.en_GB)) || cArr[i] != 'I' || cArr[i + 1] != '\'') {
                    this.mWC.size();
                }
                if (z && Old.TYPED_LETTER_MULTIPLIER != 1 && !M.w.ml()) {
                    i3 += i3 + 8888;
                }
            }
            int iSearchBigramSuggestion = searchBigramSuggestion(cArr, i, i2);
            if (iSearchBigramSuggestion >= 0) {
                i3 *= this.mBigramPriorities[iSearchBigramSuggestion] + 1;
            }
        }
        if (iArr[i5 - 1] >= i3) {
            return true;
        }
        int i6 = 0;
        while (i6 < i5) {
            int i7 = iArr[i6];
            if (i7 < i3 || (i7 == i3 && i2 < arrayList.get(i6).length())) {
                break;
            }
            i6++;
        }
        if (i6 >= i5) {
            return true;
        }
        System.arraycopy(iArr, i6, iArr, i6 + 1, (i5 - i6) - 1);
        iArr[i6] = i3;
        if (i4 == 1) {
            boolean z2 = AP.seq;
            AP.seq = false;
            if (M.lc.l(X.vi)) {
                str = str.replace('\'', ' ');
            }
            AP.seq = z2;
        }
        if (M.w.ac() || (M.k.lck && (M.l.t9() || M.w.ml()))) {
            str = str.toUpperCase();
        }
        arrayList.add(i6, str);
        return true;
    }

    public void changeParam() {
        Old.dicParam();
    }

    public List<CharSequence> clearSuggestions() {
        this.mHaveCorrection = false;
        collectGarbage(this.mS, this.mPrefMaxSuggestions);
        Arrays.fill(this.mPriorities, 0);
        return this.mS;
    }

    public void close() {
        if (Old.dicM != null) {
            Old.dicM.close();
        }
    }

    public int getApproxMaxWordLength() {
        return 32;
    }

    public int getCorrectionMode() {
        return this.mCorrectionMode;
    }

    public int[] getNextLettersFrequencies() {
        return this.mNextLettersFrequencies;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x02f1 A[PHI: r0 r4 r14
      0x02f1: PHI (r0v597 java.util.ArrayList<java.lang.CharSequence>) = (r0v500 java.util.ArrayList<java.lang.CharSequence>), (r0v662 java.util.ArrayList<java.lang.CharSequence>) binds: [B:46:0x00f5, B:1048:0x02f1] A[DONT_GENERATE, DONT_INLINE]
      0x02f1: PHI (r4v217 java.lang.String) = (r4v0 java.lang.String), (r4v261 java.lang.String) binds: [B:46:0x00f5, B:1048:0x02f1] A[DONT_GENERATE, DONT_INLINE]
      0x02f1: PHI (r14v31 char) = (r14v30 char), (r14v35 char) binds: [B:46:0x00f5, B:1048:0x02f1] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:1025:0x0307 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:104:0x0303  */
    /* JADX WARN: Code duplicated, block: B:108:0x0335  */
    /* JADX WARN: Code duplicated, block: B:110:0x0339 A[Catch: all -> 0x0332, TRY_LEAVE, TryCatch #11 {all -> 0x0332, blocks: (B:106:0x0307, B:110:0x0339), top: B:1025:0x0307 }] */
    /* JADX WARN: Code duplicated, block: B:113:0x0352 A[Catch: all -> 0x0477, TRY_ENTER, TryCatch #13 {all -> 0x0477, blocks: (B:102:0x02f7, B:113:0x0352, B:115:0x0358, B:117:0x035e), top: B:1028:0x02f7 }] */
    /* JADX WARN: Code duplicated, block: B:120:0x0384  */
    /* JADX WARN: Code duplicated, block: B:123:0x039e A[Catch: all -> 0x0479, TryCatch #14 {all -> 0x0479, blocks: (B:119:0x0369, B:121:0x0386, B:123:0x039e, B:127:0x03ad, B:130:0x03bc, B:132:0x03fc, B:134:0x0413, B:136:0x041b, B:139:0x0423, B:140:0x042c, B:141:0x045d, B:143:0x0467), top: B:1030:0x0369 }] */
    /* JADX WARN: Code duplicated, block: B:125:0x03a8  */
    /* JADX WARN: Code duplicated, block: B:126:0x03ab  */
    /* JADX WARN: Code duplicated, block: B:130:0x03bc A[Catch: all -> 0x0479, TryCatch #14 {all -> 0x0479, blocks: (B:119:0x0369, B:121:0x0386, B:123:0x039e, B:127:0x03ad, B:130:0x03bc, B:132:0x03fc, B:134:0x0413, B:136:0x041b, B:139:0x0423, B:140:0x042c, B:141:0x045d, B:143:0x0467), top: B:1030:0x0369 }] */
    /* JADX WARN: Code duplicated, block: B:132:0x03fc A[Catch: all -> 0x0479, TryCatch #14 {all -> 0x0479, blocks: (B:119:0x0369, B:121:0x0386, B:123:0x039e, B:127:0x03ad, B:130:0x03bc, B:132:0x03fc, B:134:0x0413, B:136:0x041b, B:139:0x0423, B:140:0x042c, B:141:0x045d, B:143:0x0467), top: B:1030:0x0369 }] */
    /* JADX WARN: Code duplicated, block: B:134:0x0413 A[Catch: all -> 0x0479, TryCatch #14 {all -> 0x0479, blocks: (B:119:0x0369, B:121:0x0386, B:123:0x039e, B:127:0x03ad, B:130:0x03bc, B:132:0x03fc, B:134:0x0413, B:136:0x041b, B:139:0x0423, B:140:0x042c, B:141:0x045d, B:143:0x0467), top: B:1030:0x0369 }] */
    /* JADX WARN: Code duplicated, block: B:136:0x041b A[Catch: all -> 0x0479, TryCatch #14 {all -> 0x0479, blocks: (B:119:0x0369, B:121:0x0386, B:123:0x039e, B:127:0x03ad, B:130:0x03bc, B:132:0x03fc, B:134:0x0413, B:136:0x041b, B:139:0x0423, B:140:0x042c, B:141:0x045d, B:143:0x0467), top: B:1030:0x0369 }] */
    /* JADX WARN: Code duplicated, block: B:139:0x0423 A[Catch: all -> 0x0479, TryCatch #14 {all -> 0x0479, blocks: (B:119:0x0369, B:121:0x0386, B:123:0x039e, B:127:0x03ad, B:130:0x03bc, B:132:0x03fc, B:134:0x0413, B:136:0x041b, B:139:0x0423, B:140:0x042c, B:141:0x045d, B:143:0x0467), top: B:1030:0x0369 }] */
    /* JADX WARN: Code duplicated, block: B:141:0x045d A[Catch: all -> 0x0479, TryCatch #14 {all -> 0x0479, blocks: (B:119:0x0369, B:121:0x0386, B:123:0x039e, B:127:0x03ad, B:130:0x03bc, B:132:0x03fc, B:134:0x0413, B:136:0x041b, B:139:0x0423, B:140:0x042c, B:141:0x045d, B:143:0x0467), top: B:1030:0x0369 }] */
    /* JADX WARN: Code duplicated, block: B:143:0x0467 A[Catch: all -> 0x0479, TRY_LEAVE, TryCatch #14 {all -> 0x0479, blocks: (B:119:0x0369, B:121:0x0386, B:123:0x039e, B:127:0x03ad, B:130:0x03bc, B:132:0x03fc, B:134:0x0413, B:136:0x041b, B:139:0x0423, B:140:0x042c, B:141:0x045d, B:143:0x0467), top: B:1030:0x0369 }] */
    /* JADX WARN: Code duplicated, block: B:145:0x0474  */
    /* JADX WARN: Code duplicated, block: B:148:0x047b  */
    /* JADX WARN: Code duplicated, block: B:151:0x0486  */
    /* JADX WARN: Code duplicated, block: B:153:0x048a  */
    /* JADX WARN: Code duplicated, block: B:155:0x048e A[Catch: all -> 0x0669, TRY_ENTER, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:157:0x0494  */
    /* JADX WARN: Code duplicated, block: B:160:0x049c A[Catch: all -> 0x0669, LOOP:2: B:158:0x0495->B:160:0x049c, LOOP_END, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:163:0x04c7 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:164:0x04e7 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:166:0x04f3 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:167:0x050b  */
    /* JADX WARN: Code duplicated, block: B:181:0x0550  */
    /* JADX WARN: Code duplicated, block: B:183:0x0556 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:185:0x055f  */
    /* JADX WARN: Code duplicated, block: B:186:0x0561  */
    /* JADX WARN: Code duplicated, block: B:190:0x0571 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:192:0x0578 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:193:0x0584 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:195:0x0591  */
    /* JADX WARN: Code duplicated, block: B:197:0x0595 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:199:0x059e  */
    /* JADX WARN: Code duplicated, block: B:200:0x05a0  */
    /* JADX WARN: Code duplicated, block: B:204:0x05ae A[Catch: all -> 0x0669, LOOP:5: B:202:0x05aa->B:204:0x05ae, LOOP_END, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:205:0x05bd  */
    /* JADX WARN: Code duplicated, block: B:208:0x05c5 A[Catch: all -> 0x0669, LOOP:6: B:206:0x05be->B:208:0x05c5, LOOP_END, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:209:0x05e5  */
    /* JADX WARN: Code duplicated, block: B:212:0x05ed A[Catch: all -> 0x0669, TRY_LEAVE, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:223:0x0632  */
    /* JADX WARN: Code duplicated, block: B:225:0x0639  */
    /* JADX WARN: Code duplicated, block: B:252:0x068f  */
    /* JADX WARN: Code duplicated, block: B:254:0x0696  */
    /* JADX WARN: Code duplicated, block: B:26:0x007c A[Catch: all -> 0x133f, TryCatch #16 {all -> 0x133f, blocks: (B:7:0x0025, B:9:0x0041, B:11:0x0047, B:13:0x004b, B:17:0x005d, B:18:0x005f, B:24:0x0078, B:26:0x007c, B:28:0x0084, B:31:0x0093, B:32:0x009a, B:271:0x06c9, B:273:0x06d3, B:512:0x0cfc, B:514:0x0d02, B:516:0x0d13, B:518:0x0d1b, B:521:0x0d22, B:522:0x0d27, B:515:0x0d0f, B:22:0x0070), top: B:1033:0x0025 }] */
    /* JADX WARN: Code duplicated, block: B:337:0x08d3 A[Catch: all -> 0x0c9c, TryCatch #22 {all -> 0x0c9c, blocks: (B:297:0x0744, B:298:0x0772, B:314:0x079a, B:315:0x079d, B:316:0x07a0, B:340:0x08ff, B:318:0x07a5, B:319:0x07b5, B:321:0x07c7, B:323:0x07d1, B:325:0x07dc, B:326:0x07fb, B:327:0x080b, B:328:0x0814, B:329:0x0832, B:330:0x0842, B:331:0x0859, B:332:0x088f, B:333:0x089e, B:334:0x08bb, B:335:0x08c3, B:336:0x08cb, B:337:0x08d3, B:338:0x08e2, B:339:0x08f8, B:396:0x0ac1, B:399:0x0ac8, B:401:0x0acf, B:402:0x0af2, B:404:0x0afa, B:405:0x0b1a, B:407:0x0b26, B:410:0x0b44, B:412:0x0b4d, B:416:0x0b5b, B:421:0x0b74, B:417:0x0b66, B:424:0x0b89, B:428:0x0b95, B:431:0x0ba4, B:433:0x0bab, B:435:0x0bbe, B:434:0x0bb7, B:438:0x0bc8, B:442:0x0bd4, B:445:0x0be1, B:447:0x0bf1, B:449:0x0bf8, B:451:0x0c19, B:453:0x0c20), top: B:1043:0x0719 }] */
    /* JADX WARN: Code duplicated, block: B:351:0x096c A[Catch: all -> 0x0965, TRY_LEAVE, TryCatch #1 {all -> 0x0965, blocks: (B:347:0x093a, B:351:0x096c), top: B:1008:0x093a }] */
    /* JADX WARN: Code duplicated, block: B:361:0x09b7  */
    /* JADX WARN: Code duplicated, block: B:364:0x09d1 A[Catch: all -> 0x0aac, TryCatch #7 {all -> 0x0aac, blocks: (B:360:0x099c, B:362:0x09b9, B:364:0x09d1, B:368:0x09e0, B:371:0x09ef, B:373:0x0a2f, B:375:0x0a46, B:377:0x0a4e, B:380:0x0a56, B:381:0x0a5f, B:382:0x0a90, B:384:0x0a9a), top: B:1019:0x099c }] */
    /* JADX WARN: Code duplicated, block: B:366:0x09db  */
    /* JADX WARN: Code duplicated, block: B:367:0x09de  */
    /* JADX WARN: Code duplicated, block: B:371:0x09ef A[Catch: all -> 0x0aac, TryCatch #7 {all -> 0x0aac, blocks: (B:360:0x099c, B:362:0x09b9, B:364:0x09d1, B:368:0x09e0, B:371:0x09ef, B:373:0x0a2f, B:375:0x0a46, B:377:0x0a4e, B:380:0x0a56, B:381:0x0a5f, B:382:0x0a90, B:384:0x0a9a), top: B:1019:0x099c }] */
    /* JADX WARN: Code duplicated, block: B:373:0x0a2f A[Catch: all -> 0x0aac, TryCatch #7 {all -> 0x0aac, blocks: (B:360:0x099c, B:362:0x09b9, B:364:0x09d1, B:368:0x09e0, B:371:0x09ef, B:373:0x0a2f, B:375:0x0a46, B:377:0x0a4e, B:380:0x0a56, B:381:0x0a5f, B:382:0x0a90, B:384:0x0a9a), top: B:1019:0x099c }] */
    /* JADX WARN: Code duplicated, block: B:375:0x0a46 A[Catch: all -> 0x0aac, TryCatch #7 {all -> 0x0aac, blocks: (B:360:0x099c, B:362:0x09b9, B:364:0x09d1, B:368:0x09e0, B:371:0x09ef, B:373:0x0a2f, B:375:0x0a46, B:377:0x0a4e, B:380:0x0a56, B:381:0x0a5f, B:382:0x0a90, B:384:0x0a9a), top: B:1019:0x099c }] */
    /* JADX WARN: Code duplicated, block: B:377:0x0a4e A[Catch: all -> 0x0aac, TryCatch #7 {all -> 0x0aac, blocks: (B:360:0x099c, B:362:0x09b9, B:364:0x09d1, B:368:0x09e0, B:371:0x09ef, B:373:0x0a2f, B:375:0x0a46, B:377:0x0a4e, B:380:0x0a56, B:381:0x0a5f, B:382:0x0a90, B:384:0x0a9a), top: B:1019:0x099c }] */
    /* JADX WARN: Code duplicated, block: B:380:0x0a56 A[Catch: all -> 0x0aac, TryCatch #7 {all -> 0x0aac, blocks: (B:360:0x099c, B:362:0x09b9, B:364:0x09d1, B:368:0x09e0, B:371:0x09ef, B:373:0x0a2f, B:375:0x0a46, B:377:0x0a4e, B:380:0x0a56, B:381:0x0a5f, B:382:0x0a90, B:384:0x0a9a), top: B:1019:0x099c }] */
    /* JADX WARN: Code duplicated, block: B:382:0x0a90 A[Catch: all -> 0x0aac, TryCatch #7 {all -> 0x0aac, blocks: (B:360:0x099c, B:362:0x09b9, B:364:0x09d1, B:368:0x09e0, B:371:0x09ef, B:373:0x0a2f, B:375:0x0a46, B:377:0x0a4e, B:380:0x0a56, B:381:0x0a5f, B:382:0x0a90, B:384:0x0a9a), top: B:1019:0x099c }] */
    /* JADX WARN: Code duplicated, block: B:384:0x0a9a A[Catch: all -> 0x0aac, TRY_LEAVE, TryCatch #7 {all -> 0x0aac, blocks: (B:360:0x099c, B:362:0x09b9, B:364:0x09d1, B:368:0x09e0, B:371:0x09ef, B:373:0x0a2f, B:375:0x0a46, B:377:0x0a4e, B:380:0x0a56, B:381:0x0a5f, B:382:0x0a90, B:384:0x0a9a), top: B:1019:0x099c }] */
    /* JADX WARN: Code duplicated, block: B:40:0x00d4 A[Catch: all -> 0x00e0, TRY_LEAVE, TryCatch #0 {all -> 0x00e0, blocks: (B:38:0x00cd, B:40:0x00d4), top: B:1006:0x00cd }] */
    /* JADX WARN: Code duplicated, block: B:45:0x00e8 A[Catch: all -> 0x0667, TRY_ENTER, TryCatch #2 {all -> 0x0667, blocks: (B:34:0x00bc, B:45:0x00e8, B:49:0x00fb, B:52:0x0102, B:54:0x0109), top: B:1010:0x00bc }] */
    /* JADX WARN: Code duplicated, block: B:47:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:493:0x0cc2  */
    /* JADX WARN: Code duplicated, block: B:495:0x0cc9  */
    /* JADX WARN: Code duplicated, block: B:586:0x0f16 A[Catch: all -> 0x12df, TryCatch #24 {all -> 0x12df, blocks: (B:546:0x0d87, B:547:0x0db5, B:563:0x0ddd, B:564:0x0de0, B:565:0x0de3, B:589:0x0f42, B:567:0x0de8, B:568:0x0df8, B:570:0x0e0a, B:572:0x0e14, B:574:0x0e1f, B:575:0x0e3e, B:576:0x0e4e, B:577:0x0e57, B:578:0x0e75, B:579:0x0e85, B:580:0x0e9c, B:581:0x0ed2, B:582:0x0ee1, B:583:0x0efe, B:584:0x0f06, B:585:0x0f0e, B:586:0x0f16, B:587:0x0f25, B:588:0x0f3b, B:645:0x1104, B:648:0x110b, B:650:0x1112, B:651:0x1135, B:653:0x113d, B:654:0x115d, B:656:0x1169, B:659:0x1187, B:661:0x1190, B:665:0x119e, B:670:0x11b7, B:666:0x11a9, B:673:0x11cc, B:677:0x11d8, B:680:0x11e7, B:682:0x11ee, B:684:0x1201, B:683:0x11fa, B:687:0x120b, B:691:0x1217, B:694:0x1224, B:696:0x1234, B:698:0x123b, B:700:0x125c, B:702:0x1263), top: B:1046:0x0d5c }] */
    /* JADX WARN: Code duplicated, block: B:59:0x014b  */
    /* JADX WARN: Code duplicated, block: B:600:0x0faf A[Catch: all -> 0x0fa8, TRY_LEAVE, TryCatch #3 {all -> 0x0fa8, blocks: (B:596:0x0f7d, B:600:0x0faf), top: B:1012:0x0f7d }] */
    /* JADX WARN: Code duplicated, block: B:610:0x0ffa  */
    /* JADX WARN: Code duplicated, block: B:613:0x1014 A[Catch: all -> 0x10ef, TryCatch #9 {all -> 0x10ef, blocks: (B:609:0x0fdf, B:611:0x0ffc, B:613:0x1014, B:617:0x1023, B:620:0x1032, B:622:0x1072, B:624:0x1089, B:626:0x1091, B:629:0x1099, B:630:0x10a2, B:631:0x10d3, B:633:0x10dd), top: B:1022:0x0fdf }] */
    /* JADX WARN: Code duplicated, block: B:615:0x101e  */
    /* JADX WARN: Code duplicated, block: B:616:0x1021  */
    /* JADX WARN: Code duplicated, block: B:61:0x014f  */
    /* JADX WARN: Code duplicated, block: B:620:0x1032 A[Catch: all -> 0x10ef, TryCatch #9 {all -> 0x10ef, blocks: (B:609:0x0fdf, B:611:0x0ffc, B:613:0x1014, B:617:0x1023, B:620:0x1032, B:622:0x1072, B:624:0x1089, B:626:0x1091, B:629:0x1099, B:630:0x10a2, B:631:0x10d3, B:633:0x10dd), top: B:1022:0x0fdf }] */
    /* JADX WARN: Code duplicated, block: B:622:0x1072 A[Catch: all -> 0x10ef, TryCatch #9 {all -> 0x10ef, blocks: (B:609:0x0fdf, B:611:0x0ffc, B:613:0x1014, B:617:0x1023, B:620:0x1032, B:622:0x1072, B:624:0x1089, B:626:0x1091, B:629:0x1099, B:630:0x10a2, B:631:0x10d3, B:633:0x10dd), top: B:1022:0x0fdf }] */
    /* JADX WARN: Code duplicated, block: B:624:0x1089 A[Catch: all -> 0x10ef, TryCatch #9 {all -> 0x10ef, blocks: (B:609:0x0fdf, B:611:0x0ffc, B:613:0x1014, B:617:0x1023, B:620:0x1032, B:622:0x1072, B:624:0x1089, B:626:0x1091, B:629:0x1099, B:630:0x10a2, B:631:0x10d3, B:633:0x10dd), top: B:1022:0x0fdf }] */
    /* JADX WARN: Code duplicated, block: B:626:0x1091 A[Catch: all -> 0x10ef, TryCatch #9 {all -> 0x10ef, blocks: (B:609:0x0fdf, B:611:0x0ffc, B:613:0x1014, B:617:0x1023, B:620:0x1032, B:622:0x1072, B:624:0x1089, B:626:0x1091, B:629:0x1099, B:630:0x10a2, B:631:0x10d3, B:633:0x10dd), top: B:1022:0x0fdf }] */
    /* JADX WARN: Code duplicated, block: B:629:0x1099 A[Catch: all -> 0x10ef, TryCatch #9 {all -> 0x10ef, blocks: (B:609:0x0fdf, B:611:0x0ffc, B:613:0x1014, B:617:0x1023, B:620:0x1032, B:622:0x1072, B:624:0x1089, B:626:0x1091, B:629:0x1099, B:630:0x10a2, B:631:0x10d3, B:633:0x10dd), top: B:1022:0x0fdf }] */
    /* JADX WARN: Code duplicated, block: B:631:0x10d3 A[Catch: all -> 0x10ef, TryCatch #9 {all -> 0x10ef, blocks: (B:609:0x0fdf, B:611:0x0ffc, B:613:0x1014, B:617:0x1023, B:620:0x1032, B:622:0x1072, B:624:0x1089, B:626:0x1091, B:629:0x1099, B:630:0x10a2, B:631:0x10d3, B:633:0x10dd), top: B:1022:0x0fdf }] */
    /* JADX WARN: Code duplicated, block: B:633:0x10dd A[Catch: all -> 0x10ef, TRY_LEAVE, TryCatch #9 {all -> 0x10ef, blocks: (B:609:0x0fdf, B:611:0x0ffc, B:613:0x1014, B:617:0x1023, B:620:0x1032, B:622:0x1072, B:624:0x1089, B:626:0x1091, B:629:0x1099, B:630:0x10a2, B:631:0x10d3, B:633:0x10dd), top: B:1022:0x0fdf }] */
    /* JADX WARN: Code duplicated, block: B:63:0x0153  */
    /* JADX WARN: Code duplicated, block: B:65:0x0157  */
    /* JADX WARN: Code duplicated, block: B:67:0x015b  */
    /* JADX WARN: Code duplicated, block: B:69:0x015f  */
    /* JADX WARN: Code duplicated, block: B:71:0x0163  */
    /* JADX WARN: Code duplicated, block: B:73:0x0167 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:742:0x1305  */
    /* JADX WARN: Code duplicated, block: B:744:0x130c  */
    /* JADX WARN: Code duplicated, block: B:74:0x016a A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:753:0x1329  */
    /* JADX WARN: Code duplicated, block: B:755:0x132d  */
    /* JADX WARN: Code duplicated, block: B:757:0x1333  */
    /* JADX WARN: Code duplicated, block: B:75:0x016d A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:76:0x0170 A[DONT_GENERATE] */
    /* JADX WARN: Code duplicated, block: B:77:0x0172 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:78:0x0182 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:825:0x152b A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:839:0x15c4 A[Catch: all -> 0x15bd, TRY_LEAVE, TryCatch #15 {all -> 0x15bd, blocks: (B:835:0x1592, B:839:0x15c4), top: B:1031:0x1592 }] */
    /* JADX WARN: Code duplicated, block: B:849:0x160f  */
    /* JADX WARN: Code duplicated, block: B:852:0x1629 A[Catch: all -> 0x1704, TryCatch #18 {all -> 0x1704, blocks: (B:848:0x15f4, B:850:0x1611, B:852:0x1629, B:856:0x1638, B:859:0x1647, B:861:0x1687, B:863:0x169e, B:865:0x16a6, B:868:0x16ae, B:869:0x16b7, B:870:0x16e8, B:872:0x16f2), top: B:1036:0x15f4 }] */
    /* JADX WARN: Code duplicated, block: B:854:0x1633  */
    /* JADX WARN: Code duplicated, block: B:855:0x1636  */
    /* JADX WARN: Code duplicated, block: B:859:0x1647 A[Catch: all -> 0x1704, TryCatch #18 {all -> 0x1704, blocks: (B:848:0x15f4, B:850:0x1611, B:852:0x1629, B:856:0x1638, B:859:0x1647, B:861:0x1687, B:863:0x169e, B:865:0x16a6, B:868:0x16ae, B:869:0x16b7, B:870:0x16e8, B:872:0x16f2), top: B:1036:0x15f4 }] */
    /* JADX WARN: Code duplicated, block: B:85:0x01c8 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:861:0x1687 A[Catch: all -> 0x1704, TryCatch #18 {all -> 0x1704, blocks: (B:848:0x15f4, B:850:0x1611, B:852:0x1629, B:856:0x1638, B:859:0x1647, B:861:0x1687, B:863:0x169e, B:865:0x16a6, B:868:0x16ae, B:869:0x16b7, B:870:0x16e8, B:872:0x16f2), top: B:1036:0x15f4 }] */
    /* JADX WARN: Code duplicated, block: B:863:0x169e A[Catch: all -> 0x1704, TryCatch #18 {all -> 0x1704, blocks: (B:848:0x15f4, B:850:0x1611, B:852:0x1629, B:856:0x1638, B:859:0x1647, B:861:0x1687, B:863:0x169e, B:865:0x16a6, B:868:0x16ae, B:869:0x16b7, B:870:0x16e8, B:872:0x16f2), top: B:1036:0x15f4 }] */
    /* JADX WARN: Code duplicated, block: B:865:0x16a6 A[Catch: all -> 0x1704, TryCatch #18 {all -> 0x1704, blocks: (B:848:0x15f4, B:850:0x1611, B:852:0x1629, B:856:0x1638, B:859:0x1647, B:861:0x1687, B:863:0x169e, B:865:0x16a6, B:868:0x16ae, B:869:0x16b7, B:870:0x16e8, B:872:0x16f2), top: B:1036:0x15f4 }] */
    /* JADX WARN: Code duplicated, block: B:868:0x16ae A[Catch: all -> 0x1704, TryCatch #18 {all -> 0x1704, blocks: (B:848:0x15f4, B:850:0x1611, B:852:0x1629, B:856:0x1638, B:859:0x1647, B:861:0x1687, B:863:0x169e, B:865:0x16a6, B:868:0x16ae, B:869:0x16b7, B:870:0x16e8, B:872:0x16f2), top: B:1036:0x15f4 }] */
    /* JADX WARN: Code duplicated, block: B:86:0x01d8 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:870:0x16e8 A[Catch: all -> 0x1704, TryCatch #18 {all -> 0x1704, blocks: (B:848:0x15f4, B:850:0x1611, B:852:0x1629, B:856:0x1638, B:859:0x1647, B:861:0x1687, B:863:0x169e, B:865:0x16a6, B:868:0x16ae, B:869:0x16b7, B:870:0x16e8, B:872:0x16f2), top: B:1036:0x15f4 }] */
    /* JADX WARN: Code duplicated, block: B:872:0x16f2 A[Catch: all -> 0x1704, TRY_LEAVE, TryCatch #18 {all -> 0x1704, blocks: (B:848:0x15f4, B:850:0x1611, B:852:0x1629, B:856:0x1638, B:859:0x1647, B:861:0x1687, B:863:0x169e, B:865:0x16a6, B:868:0x16ae, B:869:0x16b7, B:870:0x16e8, B:872:0x16f2), top: B:1036:0x15f4 }] */
    /* JADX WARN: Code duplicated, block: B:87:0x01e1 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:880:0x1711  */
    /* JADX WARN: Code duplicated, block: B:882:0x1715  */
    /* JADX WARN: Code duplicated, block: B:884:0x1719 A[Catch: all -> 0x18f4, TRY_ENTER, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:886:0x171f  */
    /* JADX WARN: Code duplicated, block: B:889:0x1727 A[Catch: all -> 0x18f4, LOOP:26: B:887:0x1720->B:889:0x1727, LOOP_END, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:88:0x01ff A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:892:0x1752 A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:893:0x1772 A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:895:0x177e A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:896:0x1796  */
    /* JADX WARN: Code duplicated, block: B:898:0x179c A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:89:0x020f A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:909:0x17db  */
    /* JADX WARN: Code duplicated, block: B:90:0x0226 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:911:0x17e1 A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:913:0x17ea  */
    /* JADX WARN: Code duplicated, block: B:914:0x17ec  */
    /* JADX WARN: Code duplicated, block: B:918:0x17fc A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:91:0x025c A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:920:0x1803 A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:921:0x180f A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:923:0x181c  */
    /* JADX WARN: Code duplicated, block: B:925:0x1820 A[Catch: all -> 0x18f4, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:927:0x1829  */
    /* JADX WARN: Code duplicated, block: B:928:0x182b  */
    /* JADX WARN: Code duplicated, block: B:92:0x026b A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:931:0x1839 A[Catch: all -> 0x18f4, LOOP:29: B:930:0x1837->B:931:0x1839, LOOP_END, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:932:0x1848  */
    /* JADX WARN: Code duplicated, block: B:935:0x1850 A[Catch: all -> 0x18f4, LOOP:30: B:933:0x1849->B:935:0x1850, LOOP_END, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:936:0x1870  */
    /* JADX WARN: Code duplicated, block: B:939:0x1878 A[Catch: all -> 0x18f4, TRY_LEAVE, TryCatch #12 {all -> 0x18f4, blocks: (B:785:0x139c, B:786:0x13ca, B:802:0x13f2, B:803:0x13f5, B:804:0x13f8, B:828:0x1557, B:806:0x13fd, B:807:0x140d, B:809:0x141f, B:811:0x1429, B:813:0x1434, B:814:0x1453, B:815:0x1463, B:816:0x146c, B:817:0x148a, B:818:0x149a, B:819:0x14b1, B:820:0x14e7, B:821:0x14f6, B:822:0x1513, B:823:0x151b, B:824:0x1523, B:825:0x152b, B:826:0x153a, B:827:0x1550, B:884:0x1719, B:887:0x1720, B:889:0x1727, B:890:0x174a, B:892:0x1752, B:893:0x1772, B:895:0x177e, B:898:0x179c, B:900:0x17a5, B:904:0x17b3, B:908:0x17cc, B:905:0x17be, B:911:0x17e1, B:915:0x17ed, B:918:0x17fc, B:920:0x1803, B:922:0x1816, B:921:0x180f, B:925:0x1820, B:929:0x182c, B:931:0x1839, B:933:0x1849, B:935:0x1850, B:937:0x1871, B:939:0x1878), top: B:1027:0x1371 }] */
    /* JADX WARN: Code duplicated, block: B:93:0x0288 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:943:0x189e  */
    /* JADX WARN: Code duplicated, block: B:94:0x0290 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:950:0x18bd  */
    /* JADX WARN: Code duplicated, block: B:952:0x18c4  */
    /* JADX WARN: Code duplicated, block: B:95:0x0298 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:961:0x18e1  */
    /* JADX WARN: Code duplicated, block: B:963:0x18e5  */
    /* JADX WARN: Code duplicated, block: B:965:0x18eb  */
    /* JADX WARN: Code duplicated, block: B:96:0x02a0 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:979:0x191a  */
    /* JADX WARN: Code duplicated, block: B:97:0x02af A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:981:0x1921  */
    /* JADX WARN: Code duplicated, block: B:98:0x02c5 A[Catch: all -> 0x0669, TryCatch #4 {all -> 0x0669, blocks: (B:56:0x0111, B:57:0x013f, B:73:0x0167, B:74:0x016a, B:75:0x016d, B:99:0x02cc, B:77:0x0172, B:78:0x0182, B:80:0x0194, B:82:0x019e, B:84:0x01a9, B:85:0x01c8, B:86:0x01d8, B:87:0x01e1, B:88:0x01ff, B:89:0x020f, B:90:0x0226, B:91:0x025c, B:92:0x026b, B:93:0x0288, B:94:0x0290, B:95:0x0298, B:96:0x02a0, B:97:0x02af, B:98:0x02c5, B:155:0x048e, B:158:0x0495, B:160:0x049c, B:161:0x04bf, B:163:0x04c7, B:164:0x04e7, B:166:0x04f3, B:169:0x0511, B:171:0x051a, B:175:0x0528, B:180:0x0541, B:176:0x0533, B:183:0x0556, B:187:0x0562, B:190:0x0571, B:192:0x0578, B:194:0x058b, B:193:0x0584, B:197:0x0595, B:201:0x05a1, B:204:0x05ae, B:206:0x05be, B:208:0x05c5, B:210:0x05e6, B:212:0x05ed), top: B:1014:0x00e6 }] */
    /* JADX WARN: Code duplicated, block: B:990:0x193e  */
    /* JADX WARN: Code duplicated, block: B:992:0x1942  */
    /* JADX WARN: Code duplicated, block: B:994:0x1948  */
    /* JADX WARN: Code duplicated, block: B:996:0x194e A[PHI: r19
      0x194e: PHI (r19v4 ??) = (r19v58 ??), (r19v59 ??) binds: [B:995:0x194c, B:966:0x18ef] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Instruction removed from duplicated block: B:110:0x0339, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:160:0x049c, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:208:0x05c5, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:212:0x05ed, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:351:0x096c, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:600:0x0faf, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:839:0x15c4, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:889:0x1727, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:935:0x1850, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:939:0x1878, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r19v0, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r19v1 */
    /* JADX WARN: Type inference failed for: r19v12 */
    /* JADX WARN: Type inference failed for: r19v13 */
    /* JADX WARN: Type inference failed for: r19v14 */
    /* JADX WARN: Type inference failed for: r19v15, types: [java.util.List<java.lang.CharSequence>] */
    /* JADX WARN: Type inference failed for: r19v16 */
    /* JADX WARN: Type inference failed for: r19v17 */
    /* JADX WARN: Type inference failed for: r19v2 */
    /* JADX WARN: Type inference failed for: r19v24 */
    /* JADX WARN: Type inference failed for: r19v3, types: [java.lang.Throwable] */
    /* JADX WARN: Type inference failed for: r19v37 */
    /* JADX WARN: Type inference failed for: r19v38 */
    /* JADX WARN: Type inference failed for: r19v39 */
    /* JADX WARN: Type inference failed for: r19v4 */
    /* JADX WARN: Type inference failed for: r19v40 */
    /* JADX WARN: Type inference failed for: r19v41 */
    /* JADX WARN: Type inference failed for: r19v42 */
    /* JADX WARN: Type inference failed for: r19v43 */
    /* JADX WARN: Type inference failed for: r19v44 */
    /* JADX WARN: Type inference failed for: r19v45 */
    /* JADX WARN: Type inference failed for: r19v46 */
    /* JADX WARN: Type inference failed for: r19v47 */
    /* JADX WARN: Type inference failed for: r19v48 */
    /* JADX WARN: Type inference failed for: r19v5 */
    /* JADX WARN: Type inference failed for: r19v57 */
    /* JADX WARN: Type inference failed for: r19v58 */
    /* JADX WARN: Type inference failed for: r19v59 */
    /* JADX WARN: Type inference failed for: r19v60 */
    /* JADX WARN: Type inference failed for: r19v61 */
    /* JADX WARN: Type inference failed for: r19v62 */
    /* JADX WARN: Type inference failed for: r19v63 */
    /* JADX WARN: Type inference failed for: r19v64 */
    /* JADX WARN: Type inference failed for: r19v65 */
    /* JADX WARN: Type inference failed for: r19v66 */
    /* JADX WARN: Type inference failed for: r19v67 */
    /* JADX WARN: Type inference failed for: r19v68 */
    public List<CharSequence> getSuggestions(View view, W w, boolean z, CharSequence charSequence) {
        ?? r19;
        ?? r110;
        ?? r111;
        Object obj;
        String str;
        char c;
        char c2;
        int i;
        int i2;
        String str2;
        char c3;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        String string;
        int i9;
        Object obj2;
        int i10;
        ?? r112;
        ?? r113;
        ?? r114;
        List<CharSequence> list;
        String str3;
        char c4;
        char c5;
        List<CharSequence> list2;
        int i11;
        ArrayList<CharSequence> arrayList;
        String str4;
        char c6;
        char c7;
        int i12;
        ArrayList<CharSequence> arrayList2;
        char cLc;
        ArrayList<CharSequence> arrayList3;
        char cCharAt;
        char lowerCase;
        String str5;
        char c8;
        char c9;
        int i13;
        int i14;
        String str6;
        char c10;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        String string2;
        int i21;
        int iMin;
        int i22;
        boolean zIsCJ;
        int i23;
        int i24;
        String str7 = "\u200bhttps://www.";
        String strGac = w.gac();
        this.ow = strGac;
        if (strGac == null) {
            return this.mS;
        }
        int length = strGac.length();
        try {
            clearSuggestions();
            this.mHaveCorrection = false;
            collectGarbage(this.mS, this.mPrefMaxSuggestions);
            Arrays.fill(this.mPriorities, 0);
            Old.hat = false;
            UserDictAutoText.injectIntoSuggest(w, this);
            if (w.size() > 1 && w.ns() && Old.dicUt != null) {
                Old.dicUt.getWords(w, this, this.mNextLettersFrequencies);
                Old.hat = this.mS.size() > 0;
            }
            boolean zIsHiragana = H.IsHiragana(strGac.charAt(0));
            if (!hasMainDictionary()) {
                L l = M.l;
                if (L.s == L.sJa) {
                    if (Old.dicJa != null) {
                        if (M.w.size() == 1) {
                            this.mS.add("ティー");
                        }
                        this.mS.add(M.w.ot());
                        Old.dicJa.getWords(w, this, this.mNextLettersFrequencies);
                        I i25 = M.i;
                        boolean z2 = Ja.as;
                        i25.ca = z2;
                        this.ivw = z2;
                        arrayList2 = this.mS;
                        cLc = M.w.lc();
                        cCharAt = strGac.charAt(0);
                        lowerCase = Character.toLowerCase(cCharAt);
                        if (M.i.prw != null) {
                            for (i24 = 0; i24 < S.s.dm.length; i24++) {
                                url(S.s.dm[i24]);
                            }
                        }
                        if (length <= 4) {
                            iMin = Math.min(this.mS.size(), 9);
                            if (length != 1) {
                                arrayList3 = arrayList2;
                                str5 = str7;
                                c9 = cCharAt;
                            } else {
                                if (cCharAt == '@') {
                                }
                                arrayList3 = arrayList2;
                                str5 = "\u200bhttps://www.";
                                c9 = cCharAt;
                                if (UR.abc(lowerCase)) {
                                    if (lowerCase != 'e') {
                                        this.mS.add("€");
                                    } else if (lowerCase != 'f') {
                                        this.mS.add("ƒ");
                                        this.mS.add("℉");
                                        this.mS.add("℻");
                                    } else if (lowerCase == 'p') {
                                        this.mS.add("₽");
                                        this.mS.add("㏘");
                                    } else if (lowerCase != 'w') {
                                        this.mS.add("₩");
                                    } else if (lowerCase != 1088) {
                                        this.mS.add("₽");
                                        this.mS.add("㏘");
                                    } else if (lowerCase != 'y') {
                                        this.mS.add("¥");
                                    } else if (lowerCase != 'z') {
                                        switch (lowerCase) {
                                            case 'a':
                                                this.mS.add("℀");
                                                this.mS.add("℁");
                                                this.mS.add("⅍");
                                                this.mS.add("㏂");
                                                break;
                                            case 'b':
                                                this.mS.add("฿");
                                                this.mS.add("㍴");
                                                break;
                                            case 'c':
                                                this.mS.add("℃");
                                                this.mS.add("¢");
                                                this.mS.add("℅");
                                                this.mS.add("℆");
                                                this.mS.add("㎈");
                                                this.mS.add("㎉");
                                                this.mS.add("㎝");
                                                this.mS.add("㎝");
                                                break;
                                            default:
                                                switch (lowerCase) {
                                                    case 'k':
                                                        this.mS.add("㎏");
                                                        this.mS.add("㎞");
                                                        this.mS.add("㎢");
                                                        break;
                                                    case 'l':
                                                        this.mS.add("£");
                                                        this.mS.add("₺");
                                                        break;
                                                    case 'm':
                                                        this.mS.add("㎜");
                                                        this.mS.add("㎟");
                                                        this.mS.add("㎡");
                                                        this.mS.add("㎣");
                                                        break;
                                                    case 'n':
                                                        this.mS.add("№");
                                                        break;
                                                    default:
                                                        switch (lowerCase) {
                                                            case 'r':
                                                                this.mS.add("₹");
                                                                this.mS.add("₨");
                                                                break;
                                                            case 's':
                                                                this.mS.add(iMin, "℠");
                                                                this.mS.add(iMin, "$");
                                                                if (M.i.prw != null) {
                                                                    this.mS.add(iMin, "\u200b\u200b←" + ((Object) M.i.prw) + "'s");
                                                                }
                                                                break;
                                                            case 't':
                                                                this.mS.add("℡");
                                                                this.mS.add("™");
                                                                break;
                                                        }
                                                        break;
                                                }
                                                break;
                                        }
                                    } else {
                                        this.mS.add("℥");
                                    }
                                    this.mS.add(Character.toString((char) (lowerCase + 9275)));
                                    this.mS.add(Character.toString((char) (lowerCase + 9327)));
                                    this.mS.add(Character.toString((char) (lowerCase + 9301)));
                                }
                            }
                            i22 = Integer.parseInt(strGac);
                            zIsCJ = M.lc.isCJ();
                            if (i22 >= 0) {
                                c8 = lowerCase;
                            } else if (i22 < 50) {
                                this.mS.add(iMin, strGac + ".");
                                this.mS.add(iMin, strGac + ")");
                                if (i22 < 1000) {
                                    this.mS.add(iMin, strGac + "%");
                                }
                                if (length == 4) {
                                    c8 = lowerCase;
                                } else {
                                    c8 = lowerCase;
                                }
                                this.mS.add(iMin, "$" + strGac);
                                if (i22 < 13) {
                                    ArrayList<CharSequence> arrayList4 = this.mS;
                                    if (M.k.uc()) {
                                        i23 = 8544;
                                    } else {
                                        i23 = 8560;
                                    }
                                    arrayList4.add(iMin, Character.toString((char) ((i23 + i22) - 1)));
                                }
                                if (i22 <= 20) {
                                    this.mS.add(iMin, Character.toString((char) (i22 + 9311)));
                                    this.mS.add(iMin, Character.toString((char) (i22 + 10101)));
                                    this.mS.add(iMin, Character.toString((char) (i22 + 9351)));
                                    this.mS.add(iMin, Character.toString((char) (i22 + 9331)));
                                    this.mS.add(iMin, Character.toString((char) (i22 + 9855)));
                                    if (i22 < 10) {
                                        this.mS.add(iMin, Character.toString((char) (i22 + 8320)));
                                        this.mS.add(M.ss[i22]);
                                    }
                                    if (zIsCJ) {
                                        L l2 = M.l;
                                        if (L.s == L.sJa) {
                                            rd(true);
                                        }
                                        if (i22 <= 10) {
                                            this.mS.add(iMin, Zh.hn[i22]);
                                        }
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12831)));
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12991)));
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12841)));
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12937)));
                                    } else if (M.lc.l(X.ko)) {
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12799)));
                                    }
                                }
                            } else {
                                if (i22 < 1000) {
                                    this.mS.add(iMin, strGac + "%");
                                }
                                if (length == 4) {
                                    c8 = lowerCase;
                                } else {
                                    c8 = lowerCase;
                                }
                                this.mS.add(iMin, "$" + strGac);
                                if (i22 < 13) {
                                    ArrayList<CharSequence> arrayList5 = this.mS;
                                    if (M.k.uc()) {
                                        i23 = 8544;
                                    } else {
                                        i23 = 8560;
                                    }
                                    arrayList5.add(iMin, Character.toString((char) ((i23 + i22) - 1)));
                                }
                                if (i22 <= 20) {
                                    this.mS.add(iMin, Character.toString((char) (i22 + 9311)));
                                    this.mS.add(iMin, Character.toString((char) (i22 + 10101)));
                                    this.mS.add(iMin, Character.toString((char) (i22 + 9351)));
                                    this.mS.add(iMin, Character.toString((char) (i22 + 9331)));
                                    this.mS.add(iMin, Character.toString((char) (i22 + 9855)));
                                    if (i22 < 10) {
                                        this.mS.add(iMin, Character.toString((char) (i22 + 8320)));
                                        this.mS.add(M.ss[i22]);
                                    }
                                    if (zIsCJ) {
                                        L l3 = M.l;
                                        if (L.s == L.sJa) {
                                            rd(true);
                                        }
                                        if (i22 <= 10) {
                                            this.mS.add(iMin, Zh.hn[i22]);
                                        }
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12831)));
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12991)));
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12841)));
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12937)));
                                    } else if (M.lc.l(X.ko)) {
                                        this.mS.add(iMin, Character.toString((char) (i22 + 12799)));
                                    }
                                }
                            }
                        } else {
                            arrayList3 = arrayList2;
                            str5 = "\u200bhttps://www.";
                            c8 = lowerCase;
                            c9 = cCharAt;
                        }
                        if (length > 2) {
                            if (cLc != '.') {
                                i13 = 0;
                                while (i13 < S.s.dm.length) {
                                    int i26 = i13 + 1;
                                    this.mS.add(i26, this.ow + S.s.dm[i13]);
                                    i13 = i26;
                                }
                            } else if (cLc != '@') {
                                if (M.w.nc) {
                                    i21 = 0;
                                    while (i21 < S.s.dm.length) {
                                        int i27 = i21 + 1;
                                        this.mS.add(i27, this.ow + "." + S.s.dm[i21]);
                                        i21 = i27;
                                    }
                                }
                                if (eq(this.owl, "htt")) {
                                    this.mS.add(1, "\u200bhttp://");
                                    this.mS.add(2, "\u200bhttps://");
                                    this.mS.add(3, "\u200bhttp://www.");
                                    this.mS.add(4, str5);
                                } else {
                                    str6 = str5;
                                    if (eq(this.owl, "www")) {
                                        this.mS.add(1, "\u200bwww.");
                                        this.mS.add(2, "\u200bhttp://www.");
                                        this.mS.add(3, str6);
                                        this.ivw = true;
                                    } else if (c9 == '&') {
                                        c10 = c8;
                                        if (c10 == 'u') {
                                            if (strGac.charAt(1) == '+') {
                                                i18 = 2;
                                            } else {
                                                i18 = 1;
                                            }
                                            i19 = Integer.parseInt(strGac.substring(i18), 16);
                                            for (i20 = 0; i20 < 255; i20++) {
                                                ArrayList<CharSequence> arrayList6 = this.mS;
                                                if (i19 > 65535) {
                                                    string2 = new String(Character.toChars(i19 + i20));
                                                } else {
                                                    string2 = Character.toString((char) (i19 + i20));
                                                }
                                                arrayList6.add(string2);
                                            }
                                        } else if (c10 == 'd') {
                                            if (strGac.charAt(1) == '+') {
                                                i15 = 2;
                                            } else {
                                                i15 = 1;
                                            }
                                            i16 = Integer.parseInt(strGac.substring(i15));
                                            for (i17 = 0; i17 < 255; i17++) {
                                                this.mS.add(Character.toString((char) (i16 + i17)));
                                            }
                                        }
                                    } else {
                                        c10 = c8;
                                        if (c10 == 'u') {
                                            if (strGac.charAt(1) == '+') {
                                                i18 = 2;
                                            } else {
                                                i18 = 1;
                                            }
                                            i19 = Integer.parseInt(strGac.substring(i18), 16);
                                            while (i20 < 255) {
                                                ArrayList<CharSequence> arrayList7 = this.mS;
                                                if (i19 > 65535) {
                                                    string2 = new String(Character.toChars(i19 + i20));
                                                } else {
                                                    string2 = Character.toString((char) (i19 + i20));
                                                }
                                                arrayList7.add(string2);
                                            }
                                        } else if (c10 == 'd') {
                                            if (strGac.charAt(1) == '+') {
                                                i15 = 2;
                                            } else {
                                                i15 = 1;
                                            }
                                            i16 = Integer.parseInt(strGac.substring(i15));
                                            while (i17 < 255) {
                                                this.mS.add(Character.toString((char) (i16 + i17)));
                                            }
                                        }
                                    }
                                }
                            } else {
                                i14 = 0;
                                while (i14 < S.s.at.length) {
                                    int i28 = i14 + 1;
                                    this.mS.add(i28, this.ow + S.s.at[i14]);
                                    i14 = i28;
                                }
                            }
                        }
                        if (!M.i.acx) {
                            if (M.i.acx2) {
                                this.ivw = true;
                            }
                        } else if (M.i.acx2) {
                            this.ivw = true;
                        }
                        if (!this.ivw) {
                            M.i.sctc();
                        }
                        return arrayList3;
                    }
                }
            } else if (zIsHiragana) {
                if (Old.dicJa != null) {
                    if (M.w.size() == 1 && Character.toLowerCase(M.w.dc[0]) == 't') {
                        this.mS.add("ティー");
                    }
                    this.mS.add(M.w.ot());
                    Old.dicJa.getWords(w, this, this.mNextLettersFrequencies);
                    I i29 = M.i;
                    boolean z3 = Ja.as;
                    i29.ca = z3;
                    this.ivw = z3;
                    arrayList2 = this.mS;
                    cLc = M.w.lc();
                    try {
                        cCharAt = strGac.charAt(0);
                        lowerCase = Character.toLowerCase(cCharAt);
                        if (M.i.prw != null && length < 30) {
                            while (i24 < S.s.dm.length) {
                                try {
                                    url(S.s.dm[i24]);
                                } catch (Throwable unused) {
                                    arrayList3 = arrayList2;
                                    if (!M.i.acx && !M.w.ml() && (UR.n(cLc) || UR.n(this.ow.charAt(0)))) {
                                        this.ivw = true;
                                    } else if (M.i.acx2 && (M.w.hc(2) || (M.w.hc(1) && !M.w.au))) {
                                        this.ivw = true;
                                    }
                                    if (!this.ivw && this.mHaveCorrection && M.i.ac && M.i.cc) {
                                    }
                                    return arrayList3;
                                }
                            }
                        }
                        try {
                            if (length <= 4) {
                                iMin = Math.min(this.mS.size(), 9);
                                if (length != 1) {
                                    arrayList3 = arrayList2;
                                    str5 = str7;
                                    c9 = cCharAt;
                                } else if (cCharAt == '@' || M.i.prw == null) {
                                    arrayList3 = arrayList2;
                                    str5 = "\u200bhttps://www.";
                                    c9 = cCharAt;
                                    if (UR.abc(lowerCase)) {
                                        if (lowerCase != 'e') {
                                            this.mS.add("€");
                                        } else if (lowerCase != 'f') {
                                            this.mS.add("ƒ");
                                            this.mS.add("℉");
                                            this.mS.add("℻");
                                        } else if (lowerCase == 'p') {
                                            this.mS.add("₽");
                                            this.mS.add("㏘");
                                        } else if (lowerCase != 'w') {
                                            this.mS.add("₩");
                                        } else if (lowerCase != 1088) {
                                            this.mS.add("₽");
                                            this.mS.add("㏘");
                                        } else if (lowerCase != 'y') {
                                            this.mS.add("¥");
                                        } else if (lowerCase != 'z') {
                                            switch (lowerCase) {
                                                case 'a':
                                                    this.mS.add("℀");
                                                    this.mS.add("℁");
                                                    this.mS.add("⅍");
                                                    this.mS.add("㏂");
                                                    break;
                                                case 'b':
                                                    this.mS.add("฿");
                                                    this.mS.add("㍴");
                                                    break;
                                                case 'c':
                                                    this.mS.add("℃");
                                                    this.mS.add("¢");
                                                    this.mS.add("℅");
                                                    this.mS.add("℆");
                                                    this.mS.add("㎈");
                                                    this.mS.add("㎉");
                                                    this.mS.add("㎝");
                                                    this.mS.add("㎝");
                                                    break;
                                                default:
                                                    switch (lowerCase) {
                                                        case 'k':
                                                            this.mS.add("㎏");
                                                            this.mS.add("㎞");
                                                            this.mS.add("㎢");
                                                            break;
                                                        case 'l':
                                                            this.mS.add("£");
                                                            this.mS.add("₺");
                                                            break;
                                                        case 'm':
                                                            this.mS.add("㎜");
                                                            this.mS.add("㎟");
                                                            this.mS.add("㎡");
                                                            this.mS.add("㎣");
                                                            break;
                                                        case 'n':
                                                            this.mS.add("№");
                                                            break;
                                                        default:
                                                            switch (lowerCase) {
                                                                case 'r':
                                                                    this.mS.add("₹");
                                                                    this.mS.add("₨");
                                                                    break;
                                                                case 's':
                                                                    this.mS.add(iMin, "℠");
                                                                    this.mS.add(iMin, "$");
                                                                    if (M.i.prw != null && (M.lc.l(X.en) || M.lc.l(X.en_GB))) {
                                                                        this.mS.add(iMin, "\u200b\u200b←" + ((Object) M.i.prw) + "'s");
                                                                    }
                                                                    break;
                                                                case 't':
                                                                    this.mS.add("℡");
                                                                    this.mS.add("™");
                                                                    break;
                                                            }
                                                            break;
                                                    }
                                                    break;
                                            }
                                        } else {
                                            this.mS.add("℥");
                                        }
                                        this.mS.add(Character.toString((char) (lowerCase + 9275)));
                                        this.mS.add(Character.toString((char) (lowerCase + 9327)));
                                        this.mS.add(Character.toString((char) (lowerCase + 9301)));
                                    }
                                } else {
                                    int i30 = 0;
                                    while (i30 < S.s.at.length) {
                                        ArrayList<CharSequence> arrayList8 = arrayList2;
                                        int i31 = i30 + 1;
                                        char c11 = cCharAt;
                                        this.mS.add(i31, "\u200b\u200b←" + ((Object) M.i.prw) + "@" + S.s.at[i30]);
                                        cCharAt = c11;
                                        i30 = i31;
                                        arrayList2 = arrayList8;
                                        str7 = str7;
                                    }
                                    arrayList3 = arrayList2;
                                    str5 = str7;
                                    c9 = cCharAt;
                                }
                                try {
                                    i22 = Integer.parseInt(strGac);
                                    zIsCJ = M.lc.isCJ();
                                    if (i22 >= 0) {
                                        c8 = lowerCase;
                                    } else if (i22 < 50) {
                                        try {
                                            this.mS.add(iMin, strGac + ".");
                                            this.mS.add(iMin, strGac + ")");
                                            if (i22 < 1000) {
                                                this.mS.add(iMin, strGac + "%");
                                            }
                                            if (length == 4 || i22 % 100 >= 60 || i22 / 100 >= 24) {
                                                c8 = lowerCase;
                                            } else {
                                                ArrayList<CharSequence> arrayList9 = this.mS;
                                                StringBuilder sb = new StringBuilder();
                                                c8 = lowerCase;
                                                try {
                                                    sb.append(strGac.substring(0, 2));
                                                    sb.append(":");
                                                    sb.append(strGac.substring(2));
                                                    arrayList9.add(iMin, sb.toString());
                                                } catch (Throwable unused2) {
                                                }
                                            }
                                            this.mS.add(iMin, "$" + strGac);
                                            if (i22 < 13) {
                                                ArrayList<CharSequence> arrayList10 = this.mS;
                                                if (M.k.uc()) {
                                                    i23 = 8544;
                                                } else {
                                                    i23 = 8560;
                                                }
                                                arrayList10.add(iMin, Character.toString((char) ((i23 + i22) - 1)));
                                            }
                                            if (i22 <= 20) {
                                                this.mS.add(iMin, Character.toString((char) (i22 + 9311)));
                                                this.mS.add(iMin, Character.toString((char) (i22 + 10101)));
                                                this.mS.add(iMin, Character.toString((char) (i22 + 9351)));
                                                this.mS.add(iMin, Character.toString((char) (i22 + 9331)));
                                                this.mS.add(iMin, Character.toString((char) (i22 + 9855)));
                                                if (i22 < 10) {
                                                    this.mS.add(iMin, Character.toString((char) (i22 + 8320)));
                                                    this.mS.add(M.ss[i22]);
                                                }
                                                if (zIsCJ) {
                                                    L l4 = M.l;
                                                    if (L.s == L.sJa) {
                                                        rd(true);
                                                    }
                                                    if (i22 <= 10) {
                                                        this.mS.add(iMin, Zh.hn[i22]);
                                                    }
                                                    this.mS.add(iMin, Character.toString((char) (i22 + 12831)));
                                                    this.mS.add(iMin, Character.toString((char) (i22 + 12991)));
                                                    this.mS.add(iMin, Character.toString((char) (i22 + 12841)));
                                                    this.mS.add(iMin, Character.toString((char) (i22 + 12937)));
                                                } else if (M.lc.l(X.ko)) {
                                                    this.mS.add(iMin, Character.toString((char) (i22 + 12799)));
                                                }
                                            }
                                        } catch (Throwable unused3) {
                                            c8 = lowerCase;
                                        }
                                    } else {
                                        if (i22 < 1000) {
                                            this.mS.add(iMin, strGac + "%");
                                        }
                                        if (length == 4) {
                                            c8 = lowerCase;
                                        } else {
                                            c8 = lowerCase;
                                        }
                                        this.mS.add(iMin, "$" + strGac);
                                        if (i22 < 13) {
                                            ArrayList<CharSequence> arrayList11 = this.mS;
                                            if (M.k.uc()) {
                                                i23 = 8544;
                                            } else {
                                                i23 = 8560;
                                            }
                                            arrayList11.add(iMin, Character.toString((char) ((i23 + i22) - 1)));
                                        }
                                        if (i22 <= 20) {
                                            this.mS.add(iMin, Character.toString((char) (i22 + 9311)));
                                            this.mS.add(iMin, Character.toString((char) (i22 + 10101)));
                                            this.mS.add(iMin, Character.toString((char) (i22 + 9351)));
                                            this.mS.add(iMin, Character.toString((char) (i22 + 9331)));
                                            this.mS.add(iMin, Character.toString((char) (i22 + 9855)));
                                            if (i22 < 10) {
                                                this.mS.add(iMin, Character.toString((char) (i22 + 8320)));
                                                this.mS.add(M.ss[i22]);
                                            }
                                            if (zIsCJ) {
                                                L l5 = M.l;
                                                if (L.s == L.sJa) {
                                                    rd(true);
                                                }
                                                if (i22 <= 10) {
                                                    this.mS.add(iMin, Zh.hn[i22]);
                                                }
                                                this.mS.add(iMin, Character.toString((char) (i22 + 12831)));
                                                this.mS.add(iMin, Character.toString((char) (i22 + 12991)));
                                                this.mS.add(iMin, Character.toString((char) (i22 + 12841)));
                                                this.mS.add(iMin, Character.toString((char) (i22 + 12937)));
                                            } else if (M.lc.l(X.ko)) {
                                                this.mS.add(iMin, Character.toString((char) (i22 + 12799)));
                                            }
                                        }
                                    }
                                } catch (Throwable unused4) {
                                    c8 = lowerCase;
                                }
                            } else {
                                arrayList3 = arrayList2;
                                str5 = "\u200bhttps://www.";
                                c8 = lowerCase;
                                c9 = cCharAt;
                            }
                            if (length > 2) {
                                if (cLc != '.') {
                                    i13 = 0;
                                    while (i13 < S.s.dm.length) {
                                        int i210 = i13 + 1;
                                        this.mS.add(i210, this.ow + S.s.dm[i13]);
                                        i13 = i210;
                                    }
                                } else if (cLc != '@') {
                                    if (M.w.nc) {
                                        i21 = 0;
                                        while (i21 < S.s.dm.length) {
                                            int i211 = i21 + 1;
                                            this.mS.add(i211, this.ow + "." + S.s.dm[i21]);
                                            i21 = i211;
                                        }
                                    }
                                    if (eq(this.owl, "htt")) {
                                        this.mS.add(1, "\u200bhttp://");
                                        this.mS.add(2, "\u200bhttps://");
                                        this.mS.add(3, "\u200bhttp://www.");
                                        this.mS.add(4, str5);
                                    } else {
                                        str6 = str5;
                                        if (eq(this.owl, "www")) {
                                            this.mS.add(1, "\u200bwww.");
                                            this.mS.add(2, "\u200bhttp://www.");
                                            this.mS.add(3, str6);
                                            this.ivw = true;
                                        } else if (c9 == '&' || strGac.charAt(1) != '#') {
                                            c10 = c8;
                                            if (c10 == 'u') {
                                                if (strGac.charAt(1) == '+') {
                                                    i18 = 2;
                                                } else {
                                                    i18 = 1;
                                                }
                                                i19 = Integer.parseInt(strGac.substring(i18), 16);
                                                while (i20 < 255) {
                                                    ArrayList<CharSequence> arrayList12 = this.mS;
                                                    if (i19 > 65535) {
                                                        string2 = new String(Character.toChars(i19 + i20));
                                                    } else {
                                                        string2 = Character.toString((char) (i19 + i20));
                                                    }
                                                    arrayList12.add(string2);
                                                }
                                            } else if (c10 == 'd') {
                                                if (strGac.charAt(1) == '+') {
                                                    i15 = 2;
                                                } else {
                                                    i15 = 1;
                                                }
                                                i16 = Integer.parseInt(strGac.substring(i15));
                                                while (i17 < 255) {
                                                    this.mS.add(Character.toString((char) (i16 + i17)));
                                                }
                                            }
                                        } else {
                                            int i32 = (this.ow.charAt(2) != 'x' || length <= 3) ? Integer.parseInt(strGac.substring(2)) : Integer.parseInt(strGac.substring(3), 16);
                                            for (int i33 = 0; i33 < 10; i33++) {
                                                this.mS.add(Character.toString((char) (i32 + i33)));
                                            }
                                        }
                                    }
                                } else {
                                    i14 = 0;
                                    while (i14 < S.s.at.length) {
                                        int i212 = i14 + 1;
                                        this.mS.add(i212, this.ow + S.s.at[i14]);
                                        i14 = i212;
                                    }
                                }
                            }
                            if (!M.i.acx && !M.w.ml() && (UR.n(cLc) || UR.n(this.ow.charAt(0)))) {
                                this.ivw = true;
                            } else if (M.i.acx2 && (M.w.hc(2) || (M.w.hc(1) && !M.w.au))) {
                                this.ivw = true;
                            }
                            if (!this.ivw && this.mHaveCorrection && M.i.ac && M.i.cc) {
                                M.i.sctc();
                            }
                        } catch (Throwable unused5) {
                            if (!M.i.acx) {
                                if (M.i.acx2) {
                                    this.ivw = true;
                                }
                            } else if (M.i.acx2) {
                                this.ivw = true;
                            }
                            if (!this.ivw) {
                            }
                            return arrayList3;
                        }
                    } catch (Throwable unused6) {
                        arrayList3 = arrayList2;
                    }
                    return arrayList3;
                }
            }
            if (M.lc.l(X.ko)) {
                String strGac2 = w.gac();
                getSuggestions(Ko.kogs(strGac2));
                this.mS.add(0, strGac2);
                this.ivw = true;
                ArrayList<CharSequence> arrayList13 = this.mS;
                char cLc2 = M.w.lc();
                try {
                    char cCharAt2 = strGac.charAt(0);
                    char lowerCase2 = Character.toLowerCase(cCharAt2);
                    if (M.i.prw != null && length < 30) {
                        for (int i34 = 0; i34 < S.s.dm.length; i34++) {
                            try {
                                url(S.s.dm[i34]);
                            } catch (Throwable unused7) {
                                arrayList = arrayList13;
                                if (!M.i.acx && !M.w.ml() && (UR.n(cLc2) || UR.n(this.ow.charAt(0)))) {
                                    this.ivw = true;
                                } else if (M.i.acx2 && (M.w.hc(2) || (M.w.hc(1) && !M.w.au))) {
                                    this.ivw = true;
                                }
                                if (!this.ivw && this.mHaveCorrection && M.i.ac && M.i.cc) {
                                }
                                return arrayList;
                            }
                        }
                    }
                    try {
                        if (length <= 4) {
                            int iMin2 = Math.min(this.mS.size(), 9);
                            if (length != 1) {
                                arrayList = arrayList13;
                                str4 = str7;
                                c7 = cCharAt2;
                            } else if (cCharAt2 != '@' || M.i.prw == null) {
                                arrayList = arrayList13;
                                str4 = "\u200bhttps://www.";
                                c7 = cCharAt2;
                                if (UR.abc(lowerCase2)) {
                                    if (lowerCase2 == 'e') {
                                        this.mS.add("€");
                                    } else if (lowerCase2 == 'f') {
                                        this.mS.add("ƒ");
                                        this.mS.add("℉");
                                        this.mS.add("℻");
                                    } else if (lowerCase2 == 'p') {
                                        this.mS.add("₽");
                                        this.mS.add("㏘");
                                    } else if (lowerCase2 == 'w') {
                                        this.mS.add("₩");
                                    } else if (lowerCase2 == 1088) {
                                        this.mS.add("₽");
                                        this.mS.add("㏘");
                                    } else if (lowerCase2 == 'y') {
                                        this.mS.add("¥");
                                    } else if (lowerCase2 != 'z') {
                                        switch (lowerCase2) {
                                            case 'a':
                                                this.mS.add("℀");
                                                this.mS.add("℁");
                                                this.mS.add("⅍");
                                                this.mS.add("㏂");
                                                break;
                                            case 'b':
                                                this.mS.add("฿");
                                                this.mS.add("㍴");
                                                break;
                                            case 'c':
                                                this.mS.add("℃");
                                                this.mS.add("¢");
                                                this.mS.add("℅");
                                                this.mS.add("℆");
                                                this.mS.add("㎈");
                                                this.mS.add("㎉");
                                                this.mS.add("㎝");
                                                this.mS.add("㎝");
                                                break;
                                            default:
                                                switch (lowerCase2) {
                                                    case 'k':
                                                        this.mS.add("㎏");
                                                        this.mS.add("㎞");
                                                        this.mS.add("㎢");
                                                        break;
                                                    case 'l':
                                                        this.mS.add("£");
                                                        this.mS.add("₺");
                                                        break;
                                                    case 'm':
                                                        this.mS.add("㎜");
                                                        this.mS.add("㎟");
                                                        this.mS.add("㎡");
                                                        this.mS.add("㎣");
                                                        break;
                                                    case 'n':
                                                        this.mS.add("№");
                                                        break;
                                                    default:
                                                        switch (lowerCase2) {
                                                            case 'r':
                                                                this.mS.add("₹");
                                                                this.mS.add("₨");
                                                                break;
                                                            case 's':
                                                                this.mS.add(iMin2, "℠");
                                                                this.mS.add(iMin2, "$");
                                                                if (M.i.prw != null && (M.lc.l(X.en) || M.lc.l(X.en_GB))) {
                                                                    this.mS.add(iMin2, "\u200b\u200b←" + ((Object) M.i.prw) + "'s");
                                                                }
                                                                break;
                                                            case 't':
                                                                this.mS.add("℡");
                                                                this.mS.add("™");
                                                                break;
                                                        }
                                                        break;
                                                }
                                                break;
                                        }
                                    } else {
                                        this.mS.add("℥");
                                    }
                                    this.mS.add(Character.toString((char) (lowerCase2 + 9275)));
                                    this.mS.add(Character.toString((char) (lowerCase2 + 9327)));
                                    this.mS.add(Character.toString((char) (lowerCase2 + 9301)));
                                }
                            } else {
                                int i35 = 0;
                                while (i35 < S.s.at.length) {
                                    ArrayList<CharSequence> arrayList14 = arrayList13;
                                    int i36 = i35 + 1;
                                    char c12 = cCharAt2;
                                    this.mS.add(i36, "\u200b\u200b←" + ((Object) M.i.prw) + "@" + S.s.at[i35]);
                                    cCharAt2 = c12;
                                    i35 = i36;
                                    arrayList13 = arrayList14;
                                    str7 = str7;
                                }
                                arrayList = arrayList13;
                                str4 = str7;
                                c7 = cCharAt2;
                            }
                            try {
                                int i37 = Integer.parseInt(strGac);
                                boolean zIsCJ2 = M.lc.isCJ();
                                if (i37 < 0) {
                                    c6 = lowerCase2;
                                } else if (i37 < 50) {
                                    try {
                                        this.mS.add(iMin2, strGac + ".");
                                        this.mS.add(iMin2, strGac + ")");
                                        if (i37 < 1000) {
                                            this.mS.add(iMin2, strGac + "%");
                                        }
                                        if (length == 4 || i37 % 100 >= 60 || i37 / 100 >= 24) {
                                            c6 = lowerCase2;
                                        } else {
                                            ArrayList<CharSequence> arrayList15 = this.mS;
                                            StringBuilder sb2 = new StringBuilder();
                                            c6 = lowerCase2;
                                            try {
                                                sb2.append(strGac.substring(0, 2));
                                                sb2.append(":");
                                                sb2.append(strGac.substring(2));
                                                arrayList15.add(iMin2, sb2.toString());
                                            } catch (Throwable unused8) {
                                            }
                                        }
                                        this.mS.add(iMin2, "$" + strGac);
                                        if (i37 < 13) {
                                            ArrayList<CharSequence> arrayList16 = this.mS;
                                            if (M.k.uc()) {
                                                i12 = 8544;
                                            } else {
                                                i12 = 8560;
                                            }
                                            arrayList16.add(iMin2, Character.toString((char) ((i12 + i37) - 1)));
                                        }
                                        if (i37 <= 20) {
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 9311)));
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 10101)));
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 9351)));
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 9331)));
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 9855)));
                                            if (i37 < 10) {
                                                this.mS.add(iMin2, Character.toString((char) (i37 + 8320)));
                                                this.mS.add(M.ss[i37]);
                                            }
                                            if (zIsCJ2) {
                                                L l6 = M.l;
                                                if (L.s == L.sJa) {
                                                    rd(true);
                                                }
                                                if (i37 <= 10) {
                                                    this.mS.add(iMin2, Zh.hn[i37]);
                                                }
                                                this.mS.add(iMin2, Character.toString((char) (i37 + 12831)));
                                                this.mS.add(iMin2, Character.toString((char) (i37 + 12991)));
                                                this.mS.add(iMin2, Character.toString((char) (i37 + 12841)));
                                                this.mS.add(iMin2, Character.toString((char) (i37 + 12937)));
                                            } else if (M.lc.l(X.ko)) {
                                                this.mS.add(iMin2, Character.toString((char) (i37 + 12799)));
                                            }
                                        }
                                    } catch (Throwable unused9) {
                                        c6 = lowerCase2;
                                    }
                                } else {
                                    if (i37 < 1000) {
                                        this.mS.add(iMin2, strGac + "%");
                                    }
                                    if (length == 4) {
                                        c6 = lowerCase2;
                                    } else {
                                        c6 = lowerCase2;
                                    }
                                    this.mS.add(iMin2, "$" + strGac);
                                    if (i37 < 13) {
                                        ArrayList<CharSequence> arrayList17 = this.mS;
                                        if (M.k.uc()) {
                                            i12 = 8544;
                                        } else {
                                            i12 = 8560;
                                        }
                                        arrayList17.add(iMin2, Character.toString((char) ((i12 + i37) - 1)));
                                    }
                                    if (i37 <= 20) {
                                        this.mS.add(iMin2, Character.toString((char) (i37 + 9311)));
                                        this.mS.add(iMin2, Character.toString((char) (i37 + 10101)));
                                        this.mS.add(iMin2, Character.toString((char) (i37 + 9351)));
                                        this.mS.add(iMin2, Character.toString((char) (i37 + 9331)));
                                        this.mS.add(iMin2, Character.toString((char) (i37 + 9855)));
                                        if (i37 < 10) {
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 8320)));
                                            this.mS.add(M.ss[i37]);
                                        }
                                        if (zIsCJ2) {
                                            L l7 = M.l;
                                            if (L.s == L.sJa) {
                                                rd(true);
                                            }
                                            if (i37 <= 10) {
                                                this.mS.add(iMin2, Zh.hn[i37]);
                                            }
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 12831)));
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 12991)));
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 12841)));
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 12937)));
                                        } else if (M.lc.l(X.ko)) {
                                            this.mS.add(iMin2, Character.toString((char) (i37 + 12799)));
                                        }
                                    }
                                }
                            } catch (Throwable unused10) {
                                c6 = lowerCase2;
                            }
                        } else {
                            arrayList = arrayList13;
                            str4 = "\u200bhttps://www.";
                            c6 = lowerCase2;
                            c7 = cCharAt2;
                        }
                        if (length > 2) {
                            if (cLc2 == '.') {
                                int i38 = 0;
                                while (i38 < S.s.dm.length) {
                                    int i39 = i38 + 1;
                                    this.mS.add(i39, this.ow + S.s.dm[i38]);
                                    i38 = i39;
                                }
                            } else if (cLc2 != '@') {
                                if (M.w.nc) {
                                    int i40 = 0;
                                    while (i40 < S.s.dm.length) {
                                        int i41 = i40 + 1;
                                        this.mS.add(i41, this.ow + "." + S.s.dm[i40]);
                                        i40 = i41;
                                    }
                                }
                                if (eq(this.owl, "htt")) {
                                    this.mS.add(1, "\u200bhttp://");
                                    this.mS.add(2, "\u200bhttps://");
                                    this.mS.add(3, "\u200bhttp://www.");
                                    this.mS.add(4, str4);
                                } else {
                                    String str8 = str4;
                                    if (eq(this.owl, "www")) {
                                        this.mS.add(1, "\u200bwww.");
                                        this.mS.add(2, "\u200bhttp://www.");
                                        this.mS.add(3, str8);
                                        this.ivw = true;
                                    } else if (c7 == '&' && strGac.charAt(1) == '#') {
                                        int i42 = (this.ow.charAt(2) != 'x' || length <= 3) ? Integer.parseInt(strGac.substring(2)) : Integer.parseInt(strGac.substring(3), 16);
                                        for (int i43 = 0; i43 < 10; i43++) {
                                            this.mS.add(Character.toString((char) (i42 + i43)));
                                        }
                                    } else {
                                        char c13 = c6;
                                        if (c13 == 'u') {
                                            int i44 = Integer.parseInt(strGac.substring(strGac.charAt(1) == '+' ? 2 : 1), 16);
                                            for (int i45 = 0; i45 < 255; i45++) {
                                                this.mS.add(i44 > 65535 ? new String(Character.toChars(i44 + i45)) : Character.toString((char) (i44 + i45)));
                                            }
                                        } else if (c13 == 'd') {
                                            int i46 = Integer.parseInt(strGac.substring(strGac.charAt(1) == '+' ? 2 : 1));
                                            for (int i47 = 0; i47 < 255; i47++) {
                                                this.mS.add(Character.toString((char) (i46 + i47)));
                                            }
                                        }
                                    }
                                }
                            } else {
                                int i48 = 0;
                                while (i48 < S.s.at.length) {
                                    int i49 = i48 + 1;
                                    this.mS.add(i49, this.ow + S.s.at[i48]);
                                    i48 = i49;
                                }
                            }
                        }
                        if (M.i.acx && !M.w.ml() && (UR.n(cLc2) || UR.n(this.ow.charAt(0)))) {
                            this.ivw = true;
                        } else if (M.i.acx2 && (M.w.hc(2) || (M.w.hc(1) && !M.w.au))) {
                            this.ivw = true;
                        }
                        if (!this.ivw && this.mHaveCorrection && M.i.ac && M.i.cc) {
                            M.i.sctc();
                        }
                    } catch (Throwable unused11) {
                        if (!M.i.acx) {
                            if (M.i.acx2) {
                                this.ivw = true;
                            }
                        } else if (M.i.acx2) {
                            this.ivw = true;
                        }
                        if (!this.ivw) {
                        }
                        return arrayList;
                    }
                } catch (Throwable unused12) {
                    arrayList = arrayList13;
                }
                return arrayList;
            }
            this.mWC = w;
            String str9 = this.ow;
            if (str9 != null) {
                String string3 = str9.toString();
                this.ow = string3;
                this.owl = string3.toLowerCase();
            } else {
                this.owl = M.N;
            }
            List<CharSequence> suggestionsCJ = (M.lc.dsw() || M.hw()) ? getSuggestionsCJ(view, w, z, charSequence) : gsn(view, w);
            char cLc3 = M.w.lc();
            try {
                char cCharAt3 = strGac.charAt(0);
                char lowerCase3 = Character.toLowerCase(cCharAt3);
                if (M.i.prw != null && length < 30) {
                    for (int i50 = 0; i50 < S.s.dm.length; i50++) {
                        try {
                            url(S.s.dm[i50]);
                        } catch (Throwable unused13) {
                            r114 = suggestionsCJ;
                            if (!M.i.acx && !M.w.ml() && (UR.n(cLc3) || UR.n(this.ow.charAt(0)))) {
                                this.ivw = true;
                            } else if (M.i.acx2 && (M.w.hc(2) || (M.w.hc(1) && !M.w.au))) {
                                this.ivw = true;
                            }
                            r112 = r114;
                            if (!this.ivw) {
                                r112 = r114;
                                if (this.mHaveCorrection) {
                                    r112 = r114;
                                    if (M.i.ac) {
                                        r113 = r114;
                                        r112 = r114;
                                        if (M.i.cc) {
                                        }
                                    }
                                }
                            }
                            return r112;
                        }
                    }
                }
                try {
                    if (length <= 4) {
                        int iMin3 = Math.min(this.mS.size(), 9);
                        if (length != 1) {
                            list2 = suggestionsCJ;
                            str3 = str7;
                            c5 = cCharAt3;
                        } else if (cCharAt3 != '@' || M.i.prw == null) {
                            List<CharSequence> list3 = suggestionsCJ;
                            str3 = "\u200bhttps://www.";
                            c5 = cCharAt3;
                            list2 = list3;
                            if (UR.abc(lowerCase3)) {
                                if (lowerCase3 == 'e') {
                                    this.mS.add("€");
                                } else if (lowerCase3 == 'f') {
                                    this.mS.add("ƒ");
                                    this.mS.add("℉");
                                    this.mS.add("℻");
                                } else if (lowerCase3 == 'p') {
                                    this.mS.add("₽");
                                    this.mS.add("㏘");
                                } else if (lowerCase3 == 'w') {
                                    this.mS.add("₩");
                                } else if (lowerCase3 == 1088) {
                                    this.mS.add("₽");
                                    this.mS.add("㏘");
                                } else if (lowerCase3 == 'y') {
                                    this.mS.add("¥");
                                } else if (lowerCase3 != 'z') {
                                    switch (lowerCase3) {
                                        case 'a':
                                            this.mS.add("℀");
                                            this.mS.add("℁");
                                            this.mS.add("⅍");
                                            this.mS.add("㏂");
                                            break;
                                        case 'b':
                                            this.mS.add("฿");
                                            this.mS.add("㍴");
                                            break;
                                        case 'c':
                                            this.mS.add("℃");
                                            this.mS.add("¢");
                                            this.mS.add("℅");
                                            this.mS.add("℆");
                                            this.mS.add("㎈");
                                            this.mS.add("㎉");
                                            this.mS.add("㎝");
                                            this.mS.add("㎝");
                                            break;
                                        default:
                                            switch (lowerCase3) {
                                                case 'k':
                                                    this.mS.add("㎏");
                                                    this.mS.add("㎞");
                                                    this.mS.add("㎢");
                                                    break;
                                                case 'l':
                                                    this.mS.add("£");
                                                    this.mS.add("₺");
                                                    break;
                                                case 'm':
                                                    this.mS.add("㎜");
                                                    this.mS.add("㎟");
                                                    this.mS.add("㎡");
                                                    this.mS.add("㎣");
                                                    break;
                                                case 'n':
                                                    this.mS.add("№");
                                                    break;
                                                default:
                                                    switch (lowerCase3) {
                                                        case 'r':
                                                            this.mS.add("₹");
                                                            this.mS.add("₨");
                                                            break;
                                                        case 's':
                                                            this.mS.add(iMin3, "℠");
                                                            this.mS.add(iMin3, "$");
                                                            if (M.i.prw != null && (M.lc.l(X.en) || M.lc.l(X.en_GB))) {
                                                                this.mS.add(iMin3, "\u200b\u200b←" + ((Object) M.i.prw) + "'s");
                                                            }
                                                            break;
                                                        case 't':
                                                            this.mS.add("℡");
                                                            this.mS.add("™");
                                                            break;
                                                    }
                                                    break;
                                            }
                                            break;
                                    }
                                } else {
                                    this.mS.add("℥");
                                }
                                this.mS.add(Character.toString((char) (lowerCase3 + 9275)));
                                this.mS.add(Character.toString((char) (lowerCase3 + 9327)));
                                this.mS.add(Character.toString((char) (lowerCase3 + 9301)));
                                list2 = list3;
                            }
                        } else {
                            int i51 = 0;
                            while (i51 < S.s.at.length) {
                                List<CharSequence> list4 = suggestionsCJ;
                                int i52 = i51 + 1;
                                char c14 = cCharAt3;
                                this.mS.add(i52, "\u200b\u200b←" + ((Object) M.i.prw) + "@" + S.s.at[i51]);
                                cCharAt3 = c14;
                                i51 = i52;
                                str7 = str7;
                                suggestionsCJ = list4;
                            }
                            list2 = suggestionsCJ;
                            str3 = str7;
                            c5 = cCharAt3;
                        }
                        try {
                            int i53 = Integer.parseInt(strGac);
                            boolean zIsCJ3 = M.lc.isCJ();
                            if (i53 < 0) {
                                c4 = lowerCase3;
                                list = list2;
                            } else if (i53 < 50) {
                                try {
                                    this.mS.add(iMin3, strGac + ".");
                                    this.mS.add(iMin3, strGac + ")");
                                    if (i53 < 1000) {
                                        this.mS.add(iMin3, strGac + "%");
                                    }
                                    if (length == 4 || i53 % 100 >= 60 || i53 / 100 >= 24) {
                                        c4 = lowerCase3;
                                    } else {
                                        ArrayList<CharSequence> arrayList18 = this.mS;
                                        StringBuilder sb3 = new StringBuilder();
                                        c4 = lowerCase3;
                                        try {
                                            sb3.append(strGac.substring(0, 2));
                                            sb3.append(":");
                                            sb3.append(strGac.substring(2));
                                            arrayList18.add(iMin3, sb3.toString());
                                        } catch (Throwable unused14) {
                                            list = list2;
                                        }
                                    }
                                    this.mS.add(iMin3, "$" + strGac);
                                    if (i53 < 13) {
                                        ArrayList<CharSequence> arrayList19 = this.mS;
                                        if (M.k.uc()) {
                                            i11 = 8544;
                                        } else {
                                            i11 = 8560;
                                        }
                                        arrayList19.add(iMin3, Character.toString((char) ((i11 + i53) - 1)));
                                    }
                                    list = list2;
                                    if (i53 <= 20) {
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 9311)));
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 10101)));
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 9351)));
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 9331)));
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 9855)));
                                        if (i53 < 10) {
                                            this.mS.add(iMin3, Character.toString((char) (i53 + 8320)));
                                            this.mS.add(M.ss[i53]);
                                        }
                                        if (zIsCJ3) {
                                            L l8 = M.l;
                                            if (L.s == L.sJa) {
                                                rd(true);
                                            }
                                            if (i53 <= 10) {
                                                this.mS.add(iMin3, Zh.hn[i53]);
                                            }
                                            this.mS.add(iMin3, Character.toString((char) (i53 + 12831)));
                                            this.mS.add(iMin3, Character.toString((char) (i53 + 12991)));
                                            this.mS.add(iMin3, Character.toString((char) (i53 + 12841)));
                                            this.mS.add(iMin3, Character.toString((char) (i53 + 12937)));
                                            list = list2;
                                        } else {
                                            list = list2;
                                            if (M.lc.l(X.ko)) {
                                                this.mS.add(iMin3, Character.toString((char) (i53 + 12799)));
                                                list = list2;
                                            }
                                        }
                                    }
                                } catch (Throwable unused15) {
                                    c4 = lowerCase3;
                                    list = list2;
                                }
                            } else {
                                if (i53 < 1000) {
                                    this.mS.add(iMin3, strGac + "%");
                                }
                                if (length == 4) {
                                    c4 = lowerCase3;
                                } else {
                                    c4 = lowerCase3;
                                }
                                this.mS.add(iMin3, "$" + strGac);
                                if (i53 < 13) {
                                    ArrayList<CharSequence> arrayList110 = this.mS;
                                    if (M.k.uc()) {
                                        i11 = 8544;
                                    } else {
                                        i11 = 8560;
                                    }
                                    arrayList110.add(iMin3, Character.toString((char) ((i11 + i53) - 1)));
                                }
                                list = list2;
                                if (i53 <= 20) {
                                    this.mS.add(iMin3, Character.toString((char) (i53 + 9311)));
                                    this.mS.add(iMin3, Character.toString((char) (i53 + 10101)));
                                    this.mS.add(iMin3, Character.toString((char) (i53 + 9351)));
                                    this.mS.add(iMin3, Character.toString((char) (i53 + 9331)));
                                    this.mS.add(iMin3, Character.toString((char) (i53 + 9855)));
                                    if (i53 < 10) {
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 8320)));
                                        this.mS.add(M.ss[i53]);
                                    }
                                    if (zIsCJ3) {
                                        L l9 = M.l;
                                        if (L.s == L.sJa) {
                                            rd(true);
                                        }
                                        if (i53 <= 10) {
                                            this.mS.add(iMin3, Zh.hn[i53]);
                                        }
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 12831)));
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 12991)));
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 12841)));
                                        this.mS.add(iMin3, Character.toString((char) (i53 + 12937)));
                                        list = list2;
                                    } else {
                                        list = list2;
                                        if (M.lc.l(X.ko)) {
                                            this.mS.add(iMin3, Character.toString((char) (i53 + 12799)));
                                            list = list2;
                                        }
                                    }
                                }
                            }
                        } catch (Throwable unused16) {
                            c4 = lowerCase3;
                        }
                    } else {
                        list = suggestionsCJ;
                        str3 = "\u200bhttps://www.";
                        c4 = lowerCase3;
                        c5 = cCharAt3;
                    }
                    if (length > 2) {
                        if (cLc3 == '.') {
                            int i54 = 0;
                            while (i54 < S.s.dm.length) {
                                int i55 = i54 + 1;
                                this.mS.add(i55, this.ow + S.s.dm[i54]);
                                i54 = i55;
                            }
                        } else if (cLc3 != '@') {
                            if (M.w.nc) {
                                int i56 = 0;
                                while (i56 < S.s.dm.length) {
                                    int i57 = i56 + 1;
                                    this.mS.add(i57, this.ow + "." + S.s.dm[i56]);
                                    i56 = i57;
                                }
                            }
                            if (eq(this.owl, "htt")) {
                                this.mS.add(1, "\u200bhttp://");
                                this.mS.add(2, "\u200bhttps://");
                                this.mS.add(3, "\u200bhttp://www.");
                                this.mS.add(4, str3);
                            } else {
                                String str10 = str3;
                                if (eq(this.owl, "www")) {
                                    this.mS.add(1, "\u200bwww.");
                                    this.mS.add(2, "\u200bhttp://www.");
                                    this.mS.add(3, str10);
                                    this.ivw = true;
                                } else if (c5 == '&' && strGac.charAt(1) == '#') {
                                    int i58 = (this.ow.charAt(2) != 'x' || length <= 3) ? Integer.parseInt(strGac.substring(2)) : Integer.parseInt(strGac.substring(3), 16);
                                    for (int i59 = 0; i59 < 10; i59++) {
                                        this.mS.add(Character.toString((char) (i58 + i59)));
                                    }
                                } else {
                                    char c15 = c4;
                                    if (c15 == 'u') {
                                        int i60 = Integer.parseInt(strGac.substring(strGac.charAt(1) == '+' ? 2 : 1), 16);
                                        for (int i61 = 0; i61 < 255; i61++) {
                                            this.mS.add(i60 > 65535 ? new String(Character.toChars(i60 + i61)) : Character.toString((char) (i60 + i61)));
                                        }
                                    } else if (c15 == 'd') {
                                        int i62 = Integer.parseInt(strGac.substring(strGac.charAt(1) == '+' ? 2 : 1));
                                        for (int i63 = 0; i63 < 255; i63++) {
                                            this.mS.add(Character.toString((char) (i62 + i63)));
                                        }
                                    }
                                }
                            }
                        } else {
                            int i64 = 0;
                            while (i64 < S.s.at.length) {
                                int i65 = i64 + 1;
                                this.mS.add(i65, this.ow + S.s.at[i64]);
                                i64 = i65;
                            }
                        }
                    }
                    if (M.i.acx && !M.w.ml() && (UR.n(cLc3) || UR.n(this.ow.charAt(0)))) {
                        this.ivw = true;
                    } else if (M.i.acx2 && (M.w.hc(2) || (M.w.hc(1) && !M.w.au))) {
                        this.ivw = true;
                    }
                    r112 = list;
                    if (!this.ivw) {
                        r112 = list;
                        if (this.mHaveCorrection) {
                            r112 = list;
                            if (M.i.ac) {
                                r113 = list;
                                r112 = list;
                                if (M.i.cc) {
                                    M.i.sctc();
                                    r112 = r113;
                                }
                            }
                        }
                    }
                } catch (Throwable unused17) {
                    r114 = view;
                    if (!M.i.acx) {
                        if (M.i.acx2) {
                            this.ivw = true;
                        }
                    } else if (M.i.acx2) {
                        this.ivw = true;
                    }
                    r112 = r114;
                    if (!this.ivw) {
                        r112 = r114;
                        if (this.mHaveCorrection) {
                            r112 = r114;
                            if (M.i.ac) {
                                r113 = r114;
                                r112 = r114;
                                if (M.i.cc) {
                                }
                            }
                        }
                    }
                    return r112;
                }
            } catch (Throwable unused18) {
                view = suggestionsCJ;
            }
            return r112;
        } catch (Throwable th) {
            th = th;
            char cLc4 = M.w.lc();
            try {
                char cCharAt4 = strGac.charAt(0);
                char lowerCase4 = Character.toLowerCase(cCharAt4);
                if (M.i.prw != null && length < 30) {
                    for (int i66 = 0; i66 < S.s.dm.length; i66++) {
                        try {
                            url(S.s.dm[i66]);
                        } catch (Throwable unused19) {
                            r111 = th;
                            if (!M.i.acx && !M.w.ml() && (UR.n(cLc4) || UR.n(this.ow.charAt(0)))) {
                                this.ivw = true;
                            } else if (M.i.acx2 && (M.w.hc(2) || (M.w.hc(1) && !M.w.au))) {
                                this.ivw = true;
                            }
                            r19 = r111;
                            if (!this.ivw) {
                                r19 = r111;
                                if (this.mHaveCorrection) {
                                    r19 = r111;
                                    if (M.i.ac) {
                                        r110 = r111;
                                        r19 = r111;
                                        if (M.i.cc) {
                                            M.i.sctc();
                                            r19 = r110;
                                        }
                                    }
                                }
                            }
                            throw r19;
                        }
                    }
                }
                try {
                    if (length <= 4) {
                        int iMin4 = Math.min(this.mS.size(), 9);
                        if (length != 1) {
                            obj2 = th;
                            str = str7;
                            c2 = cCharAt4;
                        } else if (cCharAt4 != '@' || M.i.prw == null) {
                            Object obj3 = th;
                            str = "\u200bhttps://www.";
                            c2 = cCharAt4;
                            obj2 = obj3;
                            if (UR.abc(lowerCase4)) {
                                if (lowerCase4 == 'e') {
                                    this.mS.add("€");
                                } else if (lowerCase4 == 'f') {
                                    this.mS.add("ƒ");
                                    this.mS.add("℉");
                                    this.mS.add("℻");
                                } else if (lowerCase4 == 'p') {
                                    this.mS.add("₽");
                                    this.mS.add("㏘");
                                } else if (lowerCase4 == 'w') {
                                    this.mS.add("₩");
                                } else if (lowerCase4 == 1088) {
                                    this.mS.add("₽");
                                    this.mS.add("㏘");
                                } else if (lowerCase4 == 'y') {
                                    this.mS.add("¥");
                                } else if (lowerCase4 != 'z') {
                                    switch (lowerCase4) {
                                        case 'a':
                                            this.mS.add("℀");
                                            this.mS.add("℁");
                                            this.mS.add("⅍");
                                            this.mS.add("㏂");
                                            break;
                                        case 'b':
                                            this.mS.add("฿");
                                            this.mS.add("㍴");
                                            break;
                                        case 'c':
                                            this.mS.add("℃");
                                            this.mS.add("¢");
                                            this.mS.add("℅");
                                            this.mS.add("℆");
                                            this.mS.add("㎈");
                                            this.mS.add("㎉");
                                            this.mS.add("㎝");
                                            this.mS.add("㎝");
                                            break;
                                        default:
                                            switch (lowerCase4) {
                                                case 'k':
                                                    this.mS.add("㎏");
                                                    this.mS.add("㎞");
                                                    this.mS.add("㎢");
                                                    break;
                                                case 'l':
                                                    this.mS.add("£");
                                                    this.mS.add("₺");
                                                    break;
                                                case 'm':
                                                    this.mS.add("㎜");
                                                    this.mS.add("㎟");
                                                    this.mS.add("㎡");
                                                    this.mS.add("㎣");
                                                    break;
                                                case 'n':
                                                    this.mS.add("№");
                                                    break;
                                                default:
                                                    switch (lowerCase4) {
                                                        case 'r':
                                                            this.mS.add("₹");
                                                            this.mS.add("₨");
                                                            break;
                                                        case 's':
                                                            this.mS.add(iMin4, "℠");
                                                            this.mS.add(iMin4, "$");
                                                            if (M.i.prw != null && (M.lc.l(X.en) || M.lc.l(X.en_GB))) {
                                                                this.mS.add(iMin4, "\u200b\u200b←" + ((Object) M.i.prw) + "'s");
                                                            }
                                                            break;
                                                        case 't':
                                                            this.mS.add("℡");
                                                            this.mS.add("™");
                                                            break;
                                                    }
                                                    break;
                                            }
                                            break;
                                    }
                                } else {
                                    this.mS.add("℥");
                                }
                                this.mS.add(Character.toString((char) (lowerCase4 + 9275)));
                                this.mS.add(Character.toString((char) (lowerCase4 + 9327)));
                                this.mS.add(Character.toString((char) (lowerCase4 + 9301)));
                                obj2 = obj3;
                            }
                        } else {
                            int i67 = 0;
                            while (i67 < S.s.at.length) {
                                Object obj4 = th;
                                int i68 = i67 + 1;
                                char c16 = cCharAt4;
                                this.mS.add(i68, "\u200b\u200b←" + ((Object) M.i.prw) + "@" + S.s.at[i67]);
                                cCharAt4 = c16;
                                i67 = i68;
                                str7 = str7;
                                th = obj4;
                            }
                            obj2 = th;
                            str = str7;
                            c2 = cCharAt4;
                        }
                        try {
                            int i69 = Integer.parseInt(strGac);
                            boolean zIsCJ4 = M.lc.isCJ();
                            if (i69 < 0) {
                                c = lowerCase4;
                                obj = obj2;
                            } else if (i69 < 50) {
                                try {
                                    this.mS.add(iMin4, strGac + ".");
                                    this.mS.add(iMin4, strGac + ")");
                                    if (i69 < 1000) {
                                        this.mS.add(iMin4, strGac + "%");
                                    }
                                    if (length == 4 || i69 % 100 >= 60 || i69 / 100 >= 24) {
                                        c = lowerCase4;
                                    } else {
                                        ArrayList<CharSequence> arrayList20 = this.mS;
                                        StringBuilder sb4 = new StringBuilder();
                                        c = lowerCase4;
                                        try {
                                            sb4.append(strGac.substring(0, 2));
                                            sb4.append(":");
                                            sb4.append(strGac.substring(2));
                                            arrayList20.add(iMin4, sb4.toString());
                                        } catch (Throwable unused20) {
                                            obj = obj2;
                                            if (length > 2) {
                                                if (cLc4 == '.') {
                                                    i = 0;
                                                    while (i < S.s.dm.length) {
                                                        int i70 = i + 1;
                                                        this.mS.add(i70, this.ow + S.s.dm[i]);
                                                        i = i70;
                                                    }
                                                } else if (cLc4 != '@') {
                                                    if (M.w.nc) {
                                                        i9 = 0;
                                                        while (i9 < S.s.dm.length) {
                                                            int i71 = i9 + 1;
                                                            this.mS.add(i71, this.ow + "." + S.s.dm[i9]);
                                                            i9 = i71;
                                                        }
                                                    }
                                                    if (eq(this.owl, "htt")) {
                                                        this.mS.add(1, "\u200bhttp://");
                                                        this.mS.add(2, "\u200bhttps://");
                                                        this.mS.add(3, "\u200bhttp://www.");
                                                        this.mS.add(4, str);
                                                    } else {
                                                        str2 = str;
                                                        if (eq(this.owl, "www")) {
                                                            this.mS.add(1, "\u200bwww.");
                                                            this.mS.add(2, "\u200bhttp://www.");
                                                            this.mS.add(3, str2);
                                                            this.ivw = true;
                                                        } else if (c2 == '&') {
                                                            c3 = c;
                                                            if (c3 == 'u') {
                                                                if (strGac.charAt(1) == '+') {
                                                                    i6 = 2;
                                                                } else {
                                                                    i6 = 1;
                                                                }
                                                                i7 = Integer.parseInt(strGac.substring(i6), 16);
                                                                for (i8 = 0; i8 < 255; i8++) {
                                                                    ArrayList<CharSequence> arrayList21 = this.mS;
                                                                    if (i7 > 65535) {
                                                                        string = new String(Character.toChars(i7 + i8));
                                                                    } else {
                                                                        string = Character.toString((char) (i7 + i8));
                                                                    }
                                                                    arrayList21.add(string);
                                                                }
                                                            } else if (c3 == 'd') {
                                                                if (strGac.charAt(1) == '+') {
                                                                    i3 = 2;
                                                                } else {
                                                                    i3 = 1;
                                                                }
                                                                i4 = Integer.parseInt(strGac.substring(i3));
                                                                for (i5 = 0; i5 < 255; i5++) {
                                                                    this.mS.add(Character.toString((char) (i4 + i5)));
                                                                }
                                                            }
                                                        } else {
                                                            c3 = c;
                                                            if (c3 == 'u') {
                                                                if (strGac.charAt(1) == '+') {
                                                                    i6 = 2;
                                                                } else {
                                                                    i6 = 1;
                                                                }
                                                                i7 = Integer.parseInt(strGac.substring(i6), 16);
                                                                while (i8 < 255) {
                                                                    ArrayList<CharSequence> arrayList22 = this.mS;
                                                                    if (i7 > 65535) {
                                                                        string = new String(Character.toChars(i7 + i8));
                                                                    } else {
                                                                        string = Character.toString((char) (i7 + i8));
                                                                    }
                                                                    arrayList22.add(string);
                                                                }
                                                            } else if (c3 == 'd') {
                                                                if (strGac.charAt(1) == '+') {
                                                                    i3 = 2;
                                                                } else {
                                                                    i3 = 1;
                                                                }
                                                                i4 = Integer.parseInt(strGac.substring(i3));
                                                                while (i5 < 255) {
                                                                    this.mS.add(Character.toString((char) (i4 + i5)));
                                                                }
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    i2 = 0;
                                                    while (i2 < S.s.at.length) {
                                                        int i72 = i2 + 1;
                                                        this.mS.add(i72, this.ow + S.s.at[i2]);
                                                        i2 = i72;
                                                    }
                                                }
                                            }
                                            if (!M.i.acx) {
                                                if (M.i.acx2) {
                                                    this.ivw = true;
                                                }
                                            } else if (M.i.acx2) {
                                                this.ivw = true;
                                            }
                                            r19 = obj;
                                            if (!this.ivw) {
                                                r19 = obj;
                                                if (this.mHaveCorrection) {
                                                    r19 = obj;
                                                    if (M.i.ac) {
                                                        r110 = obj;
                                                        r19 = obj;
                                                        if (M.i.cc) {
                                                            M.i.sctc();
                                                            r19 = r110;
                                                        }
                                                    }
                                                }
                                            }
                                            throw r19;
                                        }
                                    }
                                    this.mS.add(iMin4, "$" + strGac);
                                    if (i69 < 13) {
                                        ArrayList<CharSequence> arrayList23 = this.mS;
                                        if (M.k.uc()) {
                                            i10 = 8544;
                                        } else {
                                            i10 = 8560;
                                        }
                                        arrayList23.add(iMin4, Character.toString((char) ((i10 + i69) - 1)));
                                    }
                                    obj = obj2;
                                    if (i69 <= 20) {
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 9311)));
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 10101)));
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 9351)));
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 9331)));
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 9855)));
                                        if (i69 < 10) {
                                            this.mS.add(iMin4, Character.toString((char) (i69 + 8320)));
                                            this.mS.add(M.ss[i69]);
                                        }
                                        if (zIsCJ4) {
                                            L l10 = M.l;
                                            if (L.s == L.sJa) {
                                                rd(true);
                                            }
                                            if (i69 <= 10) {
                                                this.mS.add(iMin4, Zh.hn[i69]);
                                            }
                                            this.mS.add(iMin4, Character.toString((char) (i69 + 12831)));
                                            this.mS.add(iMin4, Character.toString((char) (i69 + 12991)));
                                            this.mS.add(iMin4, Character.toString((char) (i69 + 12841)));
                                            this.mS.add(iMin4, Character.toString((char) (i69 + 12937)));
                                            obj = obj2;
                                        } else {
                                            obj = obj2;
                                            if (M.lc.l(X.ko)) {
                                                this.mS.add(iMin4, Character.toString((char) (i69 + 12799)));
                                                obj = obj2;
                                            }
                                        }
                                    }
                                } catch (Throwable unused21) {
                                    c = lowerCase4;
                                    obj = obj2;
                                    if (length > 2) {
                                        if (cLc4 == '.') {
                                            i = 0;
                                            while (i < S.s.dm.length) {
                                                int i73 = i + 1;
                                                this.mS.add(i73, this.ow + S.s.dm[i]);
                                                i = i73;
                                            }
                                        } else if (cLc4 != '@') {
                                            if (M.w.nc) {
                                                i9 = 0;
                                                while (i9 < S.s.dm.length) {
                                                    int i74 = i9 + 1;
                                                    this.mS.add(i74, this.ow + "." + S.s.dm[i9]);
                                                    i9 = i74;
                                                }
                                            }
                                            if (eq(this.owl, "htt")) {
                                                this.mS.add(1, "\u200bhttp://");
                                                this.mS.add(2, "\u200bhttps://");
                                                this.mS.add(3, "\u200bhttp://www.");
                                                this.mS.add(4, str);
                                            } else {
                                                str2 = str;
                                                if (eq(this.owl, "www")) {
                                                    this.mS.add(1, "\u200bwww.");
                                                    this.mS.add(2, "\u200bhttp://www.");
                                                    this.mS.add(3, str2);
                                                    this.ivw = true;
                                                } else if (c2 == '&' || strGac.charAt(1) != '#') {
                                                    c3 = c;
                                                    if (c3 == 'u') {
                                                        if (strGac.charAt(1) == '+') {
                                                            i6 = 2;
                                                        } else {
                                                            i6 = 1;
                                                        }
                                                        i7 = Integer.parseInt(strGac.substring(i6), 16);
                                                        while (i8 < 255) {
                                                            ArrayList<CharSequence> arrayList24 = this.mS;
                                                            if (i7 > 65535) {
                                                                string = new String(Character.toChars(i7 + i8));
                                                            } else {
                                                                string = Character.toString((char) (i7 + i8));
                                                            }
                                                            arrayList24.add(string);
                                                        }
                                                    } else if (c3 == 'd') {
                                                        if (strGac.charAt(1) == '+') {
                                                            i3 = 2;
                                                        } else {
                                                            i3 = 1;
                                                        }
                                                        i4 = Integer.parseInt(strGac.substring(i3));
                                                        while (i5 < 255) {
                                                            this.mS.add(Character.toString((char) (i4 + i5)));
                                                        }
                                                    }
                                                } else {
                                                    int i75 = (this.ow.charAt(2) != 'x' || length <= 3) ? Integer.parseInt(strGac.substring(2)) : Integer.parseInt(strGac.substring(3), 16);
                                                    for (int i76 = 0; i76 < 10; i76++) {
                                                        this.mS.add(Character.toString((char) (i75 + i76)));
                                                    }
                                                }
                                            }
                                        } else {
                                            i2 = 0;
                                            while (i2 < S.s.at.length) {
                                                int i77 = i2 + 1;
                                                this.mS.add(i77, this.ow + S.s.at[i2]);
                                                i2 = i77;
                                            }
                                        }
                                    }
                                    if (!M.i.acx && !M.w.ml() && (UR.n(cLc4) || UR.n(this.ow.charAt(0)))) {
                                        this.ivw = true;
                                    } else if (M.i.acx2 && (M.w.hc(2) || (M.w.hc(1) && !M.w.au))) {
                                        this.ivw = true;
                                    }
                                    r19 = obj;
                                    if (!this.ivw) {
                                        r19 = obj;
                                        if (this.mHaveCorrection) {
                                            r19 = obj;
                                            if (M.i.ac) {
                                                r110 = obj;
                                                r19 = obj;
                                                if (M.i.cc) {
                                                    M.i.sctc();
                                                    r19 = r110;
                                                }
                                            }
                                        }
                                    }
                                    throw r19;
                                }
                            } else {
                                if (i69 < 1000) {
                                    this.mS.add(iMin4, strGac + "%");
                                }
                                if (length == 4) {
                                    c = lowerCase4;
                                } else {
                                    c = lowerCase4;
                                }
                                this.mS.add(iMin4, "$" + strGac);
                                if (i69 < 13) {
                                    ArrayList<CharSequence> arrayList25 = this.mS;
                                    if (M.k.uc()) {
                                        i10 = 8544;
                                    } else {
                                        i10 = 8560;
                                    }
                                    arrayList25.add(iMin4, Character.toString((char) ((i10 + i69) - 1)));
                                }
                                obj = obj2;
                                if (i69 <= 20) {
                                    this.mS.add(iMin4, Character.toString((char) (i69 + 9311)));
                                    this.mS.add(iMin4, Character.toString((char) (i69 + 10101)));
                                    this.mS.add(iMin4, Character.toString((char) (i69 + 9351)));
                                    this.mS.add(iMin4, Character.toString((char) (i69 + 9331)));
                                    this.mS.add(iMin4, Character.toString((char) (i69 + 9855)));
                                    if (i69 < 10) {
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 8320)));
                                        this.mS.add(M.ss[i69]);
                                    }
                                    if (zIsCJ4) {
                                        L l11 = M.l;
                                        if (L.s == L.sJa) {
                                            rd(true);
                                        }
                                        if (i69 <= 10) {
                                            this.mS.add(iMin4, Zh.hn[i69]);
                                        }
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 12831)));
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 12991)));
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 12841)));
                                        this.mS.add(iMin4, Character.toString((char) (i69 + 12937)));
                                        obj = obj2;
                                    } else {
                                        obj = obj2;
                                        if (M.lc.l(X.ko)) {
                                            this.mS.add(iMin4, Character.toString((char) (i69 + 12799)));
                                            obj = obj2;
                                        }
                                    }
                                }
                            }
                        } catch (Throwable unused22) {
                            c = lowerCase4;
                        }
                    } else {
                        obj = th;
                        str = "\u200bhttps://www.";
                        c = lowerCase4;
                        c2 = cCharAt4;
                    }
                    if (length > 2) {
                        if (cLc4 == '.') {
                            i = 0;
                            while (i < S.s.dm.length) {
                                int i78 = i + 1;
                                this.mS.add(i78, this.ow + S.s.dm[i]);
                                i = i78;
                            }
                        } else if (cLc4 != '@') {
                            if (M.w.nc) {
                                i9 = 0;
                                while (i9 < S.s.dm.length) {
                                    int i79 = i9 + 1;
                                    this.mS.add(i79, this.ow + "." + S.s.dm[i9]);
                                    i9 = i79;
                                }
                            }
                            if (eq(this.owl, "htt")) {
                                this.mS.add(1, "\u200bhttp://");
                                this.mS.add(2, "\u200bhttps://");
                                this.mS.add(3, "\u200bhttp://www.");
                                this.mS.add(4, str);
                            } else {
                                str2 = str;
                                if (eq(this.owl, "www")) {
                                    this.mS.add(1, "\u200bwww.");
                                    this.mS.add(2, "\u200bhttp://www.");
                                    this.mS.add(3, str2);
                                    this.ivw = true;
                                } else if (c2 == '&') {
                                    c3 = c;
                                    if (c3 == 'u') {
                                        if (strGac.charAt(1) == '+') {
                                            i6 = 2;
                                        } else {
                                            i6 = 1;
                                        }
                                        i7 = Integer.parseInt(strGac.substring(i6), 16);
                                        while (i8 < 255) {
                                            ArrayList<CharSequence> arrayList26 = this.mS;
                                            if (i7 > 65535) {
                                                string = new String(Character.toChars(i7 + i8));
                                            } else {
                                                string = Character.toString((char) (i7 + i8));
                                            }
                                            arrayList26.add(string);
                                        }
                                    } else if (c3 == 'd') {
                                        if (strGac.charAt(1) == '+') {
                                            i3 = 2;
                                        } else {
                                            i3 = 1;
                                        }
                                        i4 = Integer.parseInt(strGac.substring(i3));
                                        while (i5 < 255) {
                                            this.mS.add(Character.toString((char) (i4 + i5)));
                                        }
                                    }
                                } else {
                                    c3 = c;
                                    if (c3 == 'u') {
                                        if (strGac.charAt(1) == '+') {
                                            i6 = 2;
                                        } else {
                                            i6 = 1;
                                        }
                                        i7 = Integer.parseInt(strGac.substring(i6), 16);
                                        while (i8 < 255) {
                                            ArrayList<CharSequence> arrayList27 = this.mS;
                                            if (i7 > 65535) {
                                                string = new String(Character.toChars(i7 + i8));
                                            } else {
                                                string = Character.toString((char) (i7 + i8));
                                            }
                                            arrayList27.add(string);
                                        }
                                    } else if (c3 == 'd') {
                                        if (strGac.charAt(1) == '+') {
                                            i3 = 2;
                                        } else {
                                            i3 = 1;
                                        }
                                        i4 = Integer.parseInt(strGac.substring(i3));
                                        while (i5 < 255) {
                                            this.mS.add(Character.toString((char) (i4 + i5)));
                                        }
                                    }
                                }
                            }
                        } else {
                            i2 = 0;
                            while (i2 < S.s.at.length) {
                                int i710 = i2 + 1;
                                this.mS.add(i710, this.ow + S.s.at[i2]);
                                i2 = i710;
                            }
                        }
                    }
                    if (!M.i.acx) {
                        if (M.i.acx2) {
                            this.ivw = true;
                        }
                    } else if (M.i.acx2) {
                        this.ivw = true;
                    }
                    r19 = obj;
                    if (!this.ivw) {
                        r19 = obj;
                        if (this.mHaveCorrection) {
                            r19 = obj;
                            if (M.i.ac) {
                                r110 = obj;
                                r19 = obj;
                                if (M.i.cc) {
                                    M.i.sctc();
                                    r19 = r110;
                                }
                            }
                        }
                    }
                } catch (Throwable unused23) {
                    r111 = view;
                    if (!M.i.acx) {
                        if (M.i.acx2) {
                            this.ivw = true;
                        }
                    } else if (M.i.acx2) {
                        this.ivw = true;
                    }
                    r19 = r111;
                    if (!this.ivw) {
                        r19 = r111;
                        if (this.mHaveCorrection) {
                            r19 = r111;
                            if (M.i.ac) {
                                r110 = r111;
                                r19 = r111;
                                if (M.i.cc) {
                                    M.i.sctc();
                                    r19 = r110;
                                }
                            }
                        }
                    }
                    throw r19;
                }
            } catch (Throwable unused24) {
                view = th;
            }
            throw r19;
        }
    }

    public List<CharSequence> getSuggestions(String[] strArr) {
        if (strArr == null) {
            return null;
        }
        L l = M.l;
        if (L.s == L.sJa) {
            Old.dicJa.getWords(strArr, this, this.mNextLettersFrequencies);
        } else {
            Old.dicM.getWords(strArr, this, this.mNextLettersFrequencies);
        }
        int i = this.mCorrectionMode;
        if ((i == 2 || i == 3) && this.mS.size() > 0) {
            this.mHaveCorrection = true;
        }
        rd(false);
        return this.mS;
    }

    public List<CharSequence> getSuggestionsCJ(View view, W w, boolean z, CharSequence charSequence) {
        this.ivw = true;
        int size = w.size();
        if (M.l.zt == 66) {
            M.w.bh();
        }
        Old.dicM.getWords(w, this, this.mNextLettersFrequencies, -1);
        if (this.mS.size() > 0) {
            this.mHaveCorrection = true;
        }
        rd(size > 1);
        if (!M.w.ns()) {
            this.ivw = true;
            if (this.mS.size() > 0) {
                M.i.sct(this.mS.get(0));
                M.i.pc = ' ';
            } else {
                M.i.sct(M.N);
            }
        }
        if (this.mS.size() == 0 || UR.n(this.ow.charAt(0))) {
            this.mS.add(0, this.ow);
        }
        return this.mS;
    }

    public List<CharSequence> gsn(View view, W w) {
        int i;
        this.ivw = false;
        int i2 = this.mCorrectionMode;
        boolean z = i2 == 2 || i2 == 3;
        int size = w.size();
        if (size > 1) {
            if (Old.dicU2 != null) {
                Old.dicU2.getWords(w, this, this.mNextLettersFrequencies, -1);
            } else if (Old.dicU != null) {
                Old.dicU.getWords(w, this, this.mNextLettersFrequencies);
            }
            UserDictAutoText.injectIntoSuggest(w, this);
            if (M.l.pp) {
                Old.dicM.getWords(w, this, this.mNextLettersFrequencies, -2);
            }
            Old.dicM.getWords(w, this, this.mNextLettersFrequencies, -1);
            if (z && this.mS.size() > 0) {
                this.mHaveCorrection = true;
            }
        }
        if (M.w.ns()) {
            String str = this.ow;
            if (str != null && (!this.ivw || Old.hat || this.mS.size() == 0 || M.w.t9 == 3)) {
                this.mS.add(0, str);
            }
            rd(size > 1);
            if (!M.lc.ncmd) {
                if (this.ivw && (i = M.lc.ul[0]) != 26998 && i != 27749) {
                    StringBuilder sbGsb = M.gsb();
                    if (TT.ra(sbGsb, this.ow)) {
                        this.mS.add(1, sbGsb.toString());
                    }
                }
                char cCharAt = this.ow.charAt(0);
                char upperCase = Character.toUpperCase(cCharAt);
                if (M.k.uc()) {
                    if (size == 2 && UR.ABC(upperCase) && this.owl.length() == 2) {
                        StringBuilder sbGsb2 = M.gsb();
                        sbGsb2.append("\ud83c");
                        sbGsb2.append((char) (56741 + upperCase));
                        char cCharAt2 = this.owl.charAt(1);
                        sbGsb2.append("\ud83c");
                        sbGsb2.append((char) (cCharAt2 + 56709));
                        add(this.mS, 2, sbGsb2.toString());
                    }
                    this.mS.add(1, this.ow.toUpperCase());
                    if (cCharAt != upperCase) {
                        this.mS.add(1, upperCase + this.owl.substring(1));
                    }
                    rd(false);
                } else if ((this.ivw || this.mS.size() == 1) && this.ow.length() > 1 && upperCase == cCharAt) {
                    char lowerCase = Character.toLowerCase(cCharAt);
                    this.mS.add(1, lowerCase + this.owl.substring(1));
                }
                if (size == 1) {
                    if (M.c.nw != null) {
                        M.c.nw.g();
                    }
                    char cIvw = Old.ivw(cCharAt);
                    this.ivw = cIvw == cCharAt || !(cIvw <= 127 || M.lc.l(X.nn) || M.lc.l(X.nb)) || isValidWord(this.ow) || isValidWord(this.owl);
                    this.mHaveCorrection = (Old.sslw(this.mS, w.buf) && z) | this.mHaveCorrection;
                }
                if (M.i.t9a && w.ml()) {
                    ArrayList<CharSequence> arrayList = this.mS;
                    String string = arrayList.get((this.ivw || arrayList.size() < 2 || !this.mHaveCorrection) ? 0 : 1).toString();
                    I i3 = M.i;
                    if (M.i.t9t) {
                        string = string.substring(0, size);
                    }
                    i3.sct(string);
                }
            }
        } else {
            rd(size > 1);
            this.ivw = true;
            if (this.mS.size() > 0) {
                String string2 = this.mS.get(0).toString();
                if (!M.lc.ncmd) {
                    char cCharAt3 = string2.charAt(0);
                    char upperCase2 = Character.toUpperCase(cCharAt3);
                    if (M.k.uc()) {
                        this.mS.add(1, string2.toUpperCase());
                        if (cCharAt3 != upperCase2) {
                            this.mS.add(1, upperCase2 + string2.substring(1));
                        }
                    }
                }
                if (M.l.pp) {
                    string2 = AP.ime(string2, false).toString();
                } else if (M.l.am1) {
                    string2 = AP.amIme(string2);
                }
                if (!M.i.isas) {
                    M.i.sct(string2);
                } else if (M.lc.nsp()) {
                    M.i.sct(string2);
                    M.i.pc = ' ';
                } else {
                    StringBuilder sbGsb3 = M.gsb();
                    sbGsb3.append(string2);
                    sbGsb3.append(" ");
                    M.i.sct(sbGsb3);
                }
            } else {
                M.w.rs();
                M.i.sct(M.N);
            }
        }
        return this.mS;
    }

    public boolean hasMainDictionary() {
        return Old.dicM.getSize() > LARGE_DICTIONARY_THRESHOLD;
    }

    public boolean hasMinimalCorrection() {
        String str;
        return ((M.l.t9() || M.w.ml() || (str = this.ow) == null || !UR.n(str.charAt(str.length() - 1)) || !UR.n(this.ow.charAt(0))) && this.mHaveCorrection && Old.zt != 67) || Old.hat;
    }

    public boolean isValidWord(CharSequence charSequence) {
        if (charSequence == null || charSequence.length() == 0) {
            return false;
        }
        return Old.dicM.isValidWord(charSequence) || (Old.dicU2 != null && Old.dicU2.isValidWord(charSequence));
    }

    public void setCorrectionMode(int i) {
        this.mCorrectionMode = i;
    }

    public boolean ttl() {
        return Old.dicM.getSize() < 1000;
    }
}
