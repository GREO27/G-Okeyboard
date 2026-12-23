package kl.ime.oh;

import android.content.Context;
import android.os.Build;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class Old {
    static int FULL_WORD_FREQ_MULTIPLIER = 0;
    private static final int MAX_ALTERNATIVES = 16;
    private static final int MAX_WORD_LENGTH = 48;
    static int TYPED_LETTER_MULTIPLIER = 0;
    static CC dicJa = null;
    static BinaryDictionary dicM = null;
    static UserDictionary dicU = null;
    static BinaryDictionary dicU2 = null;
    static UText dicUt = new UText();
    public static boolean hat = false;
    static int mLC = 0;
    public static int zt = -1;

    public static void add(List<CharSequence> list, String[] strArr, int i) {
        int i2 = 0;
        boolean z = list.size() > 0;
        while (i < strArr.length) {
            String str = strArr[i];
            if (i >= 10 || !z) {
                list.add(str);
            } else {
                list.add(i2, str);
            }
            char cTfc = tfc(strArr[i]);
            if (cTfc != 0) {
                list.add(M.l.ts(cTfc));
            }
            i2++;
            i++;
        }
    }

    public static boolean api(int i) {
        return Build.VERSION.SDK_INT >= i;
    }

    public static void dicJa(Context context) {
        try {
            if (dicJa == null) {
                dicJa = new CC("content://klye.plugin.ja.dict", new String[]{"_id", "word"});
            }
            dicJa.init(context);
        } catch (Throwable unused) {
            M.k.hl = "\u200b↓Download↓\n" + M.lc.dn();
        }
    }

    static final void dicParam() {
        TYPED_LETTER_MULTIPLIER = 2;
        FULL_WORD_FREQ_MULTIPLIER = 15;
        int i = M.l.zt;
        if (i == -1) {
            L l = M.l;
            if (L.s != L.sJa) {
                if (M.l.t9() || M.k.tlo || M.w.ml()) {
                    TYPED_LETTER_MULTIPLIER = 1;
                    FULL_WORD_FREQ_MULTIPLIER = 50;
                    return;
                }
                return;
            }
        }
        if (i == 66) {
            TYPED_LETTER_MULTIPLIER = 1;
            FULL_WORD_FREQ_MULTIPLIER = 30;
        } else if (i == 67) {
            TYPED_LETTER_MULTIPLIER = 4;
            FULL_WORD_FREQ_MULTIPLIER = 30;
        } else if (i != 90) {
            TYPED_LETTER_MULTIPLIER = 3;
            FULL_WORD_FREQ_MULTIPLIER = 10;
        } else {
            TYPED_LETTER_MULTIPLIER = 6;
            FULL_WORD_FREQ_MULTIPLIER = 51;
        }
    }

    public static boolean g233() {
        return false;
    }

    public static char ivw(char c) {
        char lowerCase = Character.toLowerCase(c);
        char cIvw1 = ivw1(c, lowerCase);
        return lowerCase == c ? cIvw1 : Character.toUpperCase(cIvw1);
    }

    public static char ivw1(char c, char c2) {
        switch (M.lc.ul[0]) {
            case X.da /* 24932 */:
                if (c2 == 'a') {
                    return (char) 229;
                }
                if (c2 != 'i') {
                    return c2 != 'o' ? (char) 0 : (char) 248;
                }
                return c;
            case X.nb /* 25198 */:
            case X.nn /* 28270 */:
                if (c2 == 'a') {
                    return (char) 229;
                }
                if (c2 != 'i') {
                    return (char) 0;
                }
                return c;
            case X.el /* 27749 */:
                if (c2 != 949) {
                    if (c2 == 951) {
                        return (char) 942;
                    }
                    if (c2 != 967) {
                        if (c2 == 959) {
                            return (char) 972;
                        }
                        if (c2 != 960) {
                            return (char) 0;
                        }
                    }
                }
                return c;
            case X.nl /* 27758 */:
                if (c2 != 'u') {
                    return (char) 0;
                }
                return c;
            case X.pl /* 27760 */:
                if (c2 == 'a' || c2 == 'i' || c2 == 'o' || c2 == 'u' || c2 == 'w' || c2 == 'z') {
                    return c;
                }
                return (char) 0;
            case X.sl /* 27763 */:
                if (c2 != 'i' && c2 != 'k' && c2 != 's' && c2 != 'u' && c2 != 'v') {
                    switch (c2) {
                        case 'x':
                        case 'y':
                        case 'z':
                            break;
                        default:
                            return (char) 0;
                    }
                }
                return c;
            case X.tl /* 27764 */:
            case X.en /* 28261 */:
            case X.in /* 28265 */:
            case X.ms /* 29549 */:
            case X.iba /* 6382185 */:
            case X.en_GB /* 1111977573 */:
                if (c2 != 'a') {
                    return c2 != 'i' ? (char) 0 : 'I';
                }
                return c;
            case X.fr /* 29286 */:
                if (c2 == 'a') {
                    return (char) 224;
                }
                if (c2 == 'o' || c2 == 'y') {
                    return c;
                }
                return (char) 0;
            case X.sr /* 29299 */:
                if (c2 == 1072 || c2 == 1080 || c2 == 1086 || c2 == 1089 || c2 == 1091 || c2 == 1093) {
                    return c;
                }
                return (char) 0;
            case X.tr /* 29300 */:
                if (c2 != 'o') {
                    return (char) 0;
                }
                return c;
            case X.cs /* 29539 */:
                if (c2 == 'a' || c2 == 'i' || c2 == 'k' || c2 == 'o' || c2 == 's' || c2 == 'z' || c2 == 'u' || c2 == 'v') {
                    return c;
                }
                return (char) 0;
            case X.es /* 29541 */:
                if (c2 == 'a' || c2 == 'e' || c2 == 'o' || c2 == 'u' || c2 == 'y') {
                    return c;
                }
                return (char) 0;
            case X.it /* 29801 */:
                if (c2 != 'a') {
                    if (c2 != 'e') {
                        if (c2 != 'i' && c2 != 'o' && c2 != 'x') {
                            if (c2 != 232) {
                                return (char) 0;
                            }
                        }
                    }
                    return (char) 232;
                }
                return c;
            case X.lt /* 29804 */:
                if (c2 == 'i' || c2 == 'o') {
                    return c;
                }
                return (char) 0;
            case X.pt /* 29808 */:
            case X.pt_BR /* 1380086896 */:
                if (c2 != 'a') {
                    if (c2 == 'e') {
                        return (char) 233;
                    }
                    if (c2 != 'o') {
                        return (char) 0;
                    }
                }
                return c;
            case X.ru /* 30066 */:
                if (c2 == 1072 || c2 == 1074 || c2 == 1080 || c2 == 1082 || c2 == 1086 || c2 == 1089 || c2 == 1091 || c2 == 1103) {
                    return c;
                }
                return (char) 0;
            case X.sv /* 30323 */:
                if (c2 == 'a') {
                    return (char) 229;
                }
                if (c2 != 'i') {
                    return c2 != 'o' ? (char) 0 : (char) 246;
                }
                return c;
            default:
                return (char) 0;
        }
    }

    public static boolean sslw(ArrayList<CharSequence> arrayList, int[] iArr) {
        int i = 0;
        boolean z = false;
        int i2 = 1;
        while (true) {
            int i3 = iArr[i];
            if (i3 == -1) {
                return z;
            }
            char c = (char) i3;
            char cIvw = ivw(c);
            if (cIvw != 0 && arrayList.size() > 0) {
                int i4 = i2 + 1;
                arrayList.add(i2, M.l.ts(cIvw));
                if (cIvw != i3) {
                    arrayList.add(2, M.l.ts(c));
                }
                z |= true;
                i2 = i4;
            }
            i++;
        }
    }

    public static char tfc(String str) {
        if (str != null && str.length() == 2) {
            char cCharAt = str.charAt(0);
            if (cCharAt == 22863) {
                return (char) 39519;
            }
            if (cCharAt == 31449) {
                return (char) 26283;
            }
            if (cCharAt == 33674) {
                return (char) 24196;
            }
            if (cCharAt == 33879) {
                return (char) 30528;
            }
        }
        return (char) 0;
    }

    static CharSequence to(CharSequence charSequence, int i) {
        if (i == -1) {
            return charSequence;
        }
        int length = charSequence.length();
        String string = M.N;
        for (int i2 = 0; i2 < length; i2++) {
            char cCharAt = charSequence.charAt(i2);
            if (i == 67) {
                string = string + Zh.toCJ(cCharAt);
            } else if (i == 69) {
                char cAm1 = AP.am1(cCharAt);
                StringBuilder sb = new StringBuilder();
                sb.append(string);
                if (cAm1 != 0) {
                    cCharAt = cAm1;
                }
                sb.append(cCharAt);
                string = sb.toString();
            } else {
                if (i != 87) {
                    return charSequence;
                }
                char wb = Zh.toWB(cCharAt);
                StringBuilder sb2 = new StringBuilder();
                sb2.append(string);
                if (wb != 0) {
                    cCharAt = wb;
                }
                sb2.append(cCharAt);
                string = sb2.toString();
            }
        }
        return string;
    }
}
