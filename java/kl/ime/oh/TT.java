package kl.ime.oh;

import android.content.DialogInterface;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public class TT {
    static final String[] ca = {"ᗩᗅᕕᕔᕖᐂᐰᐱᐲᐽᐾᐿᗅᗋᗗ", "ᗷᗸᗹᗺᗽᗾᗿ", "ᑢᑡᑢᑣᑤᑥᙅ", "ᗞᗟᗬᗠᗤᗥᗦ", "ᗴᓬᕮ", "ᖴᒮᒯᖼ", "Ｇ", "ᕼ", "Ｉ", "ᒏᖽᒑ", "Ｋ", "ᒪᒫᘂᒝᒶᒷᒸᒹᒺ", "ᗰᘻᙏᗼ", "ᑍᘯᑎᑏᑙᑚᑛᑜᘞᘏᕠᕡᕬ", "ᗜ", "ᑭᑬᑮᑶᑷᑸᑹ", "ᖗᑴᑵ", "ᖇᒔᒕᒖᒗ", "Ｓ", "T", "ᑌᘎᘮᙀᙈᕫ", "ᐯᐺᐻ", "ᗯᘺᗻᙎᙔᙡ", "᙭", "Ｙ", "ᙆ"};
    private static final char[] USD = {8704, 'B', 8579, 'D', 398, 8498, 8513, 'H', 'I', 383, 670, 8514, 'W', 7438, 'O', 1280, 908, 7450, 'S', 8869, 'n', 7463, 'M', 'X', 8516, 'Z'};
    private static final char[] usd = {592, 'q', 596, 'p', 1241, 607, 387, 613, 305, 638, 670, 'l', 623, 'u', 'o', 'd', 'b', 633, 's', 647, 'n', 652, 653, 'x', 654, 'z'};
    private static final char[] sc = {7424, 665, 7428, 7429, 7431, 42800, 610, 668, 618, 7434, 7435, 671, 7437, 628, 7439, 7448, 491, 640, 's', 7451, 7452, 7456, 7457, 'x', 655, 7458};

    static void a_b(char c, StringBuilder sb, CharSequence charSequence) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length == 0) {
            return;
        }
        for (int i = 0; i < length; i++) {
            char cCharAt = charSequence.charAt(i);
            if (cCharAt != ' ' || i <= 0) {
                sb.append(cCharAt);
                sb.append(c);
            } else {
                sb.deleteCharAt(i - 1);
                sb.append(UR.cjksp);
            }
        }
    }

    private static void bc(StringBuilder sb, char c, char c2, char c3) {
        if (c == ' ') {
            sb.append("\u3000");
            return;
        }
        if (c == '!') {
            sb.append("❕");
            return;
        }
        if (c == ',') {
            sb.append("🔼");
            return;
        }
        if (c == '.') {
            sb.append("🔸");
            return;
        }
        if (c == '?') {
            sb.append("❔");
            return;
        }
        if (c == 9834) {
            sb.append("🎵");
            return;
        }
        char upperCase = Character.toUpperCase(c);
        if (!UR.ABC(upperCase)) {
            sb.append(Character.toString(upperCase));
        } else {
            sb.append(c2);
            sb.append((char) ((c3 + upperCase) - 65));
        }
    }

    static void bc(StringBuilder sb, CharSequence charSequence, String str) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length == 0) {
            return;
        }
        for (int i = 0; i < length; i++) {
            bc(sb, (char) BinaryDictionary.toAccentLess(charSequence.charAt(i)), str.charAt(0), str.charAt(1));
        }
    }

    private static void big(StringBuilder sb, char c) {
        if (c == ' ') {
            sb.append("\u3000");
            return;
        }
        if (c == '!') {
            sb.append("❕");
            return;
        }
        if (c == ',') {
            sb.append("🔼");
            return;
        }
        if (c == '.') {
            sb.append("🔸");
            return;
        }
        if (c == '?') {
            sb.append("❔");
            return;
        }
        if (c == 9834) {
            sb.append("🎵");
            return;
        }
        char upperCase = Character.toUpperCase(c);
        if (!UR.ABC(upperCase)) {
            sb.append(Character.toString(upperCase));
        } else {
            sb.append("\u200c\ud83c");
            sb.append((char) (upperCase + 56741));
        }
    }

    static void big(StringBuilder sb, CharSequence charSequence) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length == 0) {
            return;
        }
        for (int i = 0; i < length; i++) {
            big(sb, (char) BinaryDictionary.toAccentLess(charSequence.charAt(i)));
        }
    }

    static char ca(char c) {
        char lowerCase = Character.toLowerCase(c);
        if (UR.abc(lowerCase)) {
            return x(ca[lowerCase - 'a']);
        }
        return lowerCase == ' ' ? UR.cjksp : lowerCase;
    }

    private static char el(int i) {
        if (UR.el(i)) {
            i = Character.toUpperCase(i);
        }
        switch (i) {
            case 913:
                return 'A';
            case 914:
                return 'B';
            case 915:
            case 916:
            case 920:
            case 923:
            case 926:
            case 928:
            case 930:
            case 931:
            case 934:
            default:
                return (char) i;
            case 917:
                return 'E';
            case 918:
                return 'Z';
            case 919:
                return 'H';
            case 921:
                return 'I';
            case 922:
                return 'K';
            case 924:
                return 'M';
            case 925:
                return 'N';
            case 927:
                return 'O';
            case 929:
                return 'P';
            case 932:
                return 'T';
            case 933:
                return 'Y';
            case 935:
                return 'X';
        }
    }

    static void enc(char c, char c2, StringBuilder sb, CharSequence charSequence) {
        if (charSequence == null || charSequence.length() == 0) {
            return;
        }
        sb.append(c);
        sb.append(charSequence);
        sb.append(c2);
    }

    static char ex(char c) {
        if (c == 'B') {
            return (char) 946;
        }
        if (c == 'C') {
            return (char) 8834;
        }
        if (c == 'I') {
            return (char) 3652;
        }
        if (c == 'J') {
            return (char) 308;
        }
        switch (c) {
            case 'E':
                return (char) 958;
            case 'L':
                return (char) 163;
            case 'R':
                return (char) 1071;
            case 1571:
                return x("ٱٲٳٵ");
            case 1576:
                return x("ٻپڀﭖﭗﭘﭙﺑٹ");
            case 1578:
                return x("ټٿ");
            case 1579:
                return x("ﺚﺛٽ");
            case 1580:
                return x("ﺞﺟﭺﭻﭼﭽ");
            case 1581:
                return x("ﺢﺣځ");
            case 1582:
                return x("ﺦﺧڂڅ");
            case 1583:
                return x("ڈډڊڋ");
            case 1584:
                return x("ڎڏڐ");
            case 1585:
                return x("ڑڒړڔڕږ");
            case 1586:
                return x("ڗژڙ");
            case 1587:
                return x("ښڛﺳ");
            case 1588:
                return x("ﺷڜ");
            case 1589:
                return x("ﺻڝ");
            case 1590:
                return x("ﺿڞ");
            case 1608:
                return x("ٶٷۄۅۆۇۈۉۊۋ");
            case 1610:
                return x("ﮮﮯﮰﮱ");
            default:
                switch (c) {
                    case 'N':
                        return (char) 1048;
                    case 'O':
                        return (char) 920;
                    case 'P':
                        return (char) 8472;
                    default:
                        switch (c) {
                            case 'U':
                                return (char) 1062;
                            case 'V':
                                return (char) 3611;
                            case 'W':
                                return (char) 3615;
                            case 'X':
                                return (char) 1078;
                            case 'Y':
                                return (char) 1059;
                            case 'Z':
                                return (char) 950;
                            default:
                                switch (c) {
                                    case 'a':
                                        return (char) 945;
                                    case 'b':
                                        return (char) 1074;
                                    case 'c':
                                        return (char) 962;
                                    case 'd':
                                        return (char) 8706;
                                    case 'e':
                                        return (char) 949;
                                    case 'f':
                                        return (char) 402;
                                    default:
                                        switch (c) {
                                            case 'h':
                                                return (char) 1085;
                                            case 'i':
                                                return (char) 239;
                                            case 'j':
                                                return (char) 669;
                                            case 'k':
                                                return (char) 1082;
                                            case 'l':
                                                return (char) 8467;
                                            case 'm':
                                                return (char) 3667;
                                            case 'n':
                                                return (char) 3607;
                                            case 'o':
                                                return (char) 3665;
                                            case 'p':
                                                return (char) 961;
                                            default:
                                                switch (c) {
                                                    case 'r':
                                                        return (char) 1103;
                                                    case 's':
                                                        return (char) 3619;
                                                    case 't':
                                                        return (char) 1090;
                                                    case 'u':
                                                        return (char) 3610;
                                                    case 'v':
                                                        return (char) 957;
                                                    case 'w':
                                                        return (char) 3614;
                                                    case 'x':
                                                        return (char) 967;
                                                    case 'y':
                                                        return (char) 947;
                                                    default:
                                                        switch (c) {
                                                            case 1592:
                                                                return x("ڟ");
                                                            case 1593:
                                                                return x("ﻊﻋﻌξζ۶");
                                                            case 1594:
                                                                return x("ﻎﻏﻐڠ");
                                                            default:
                                                                switch (c) {
                                                                    case 1601:
                                                                        return x("ڡڢڣڤڥڦڧﻓ");
                                                                    case 1602:
                                                                        return x("ڨﻗﻘ");
                                                                    case 1603:
                                                                        return x("کڪګڬڭڮگڰﮑﮐﮏڲﮓﮔﮕ");
                                                                    case 1604:
                                                                        return x("ﻠڵڶڷ");
                                                                    case 1605:
                                                                        return x("ﻣﻣ̣̥̐ﻣ̲ﻣ̝̚ﻣ");
                                                                    case 1606:
                                                                        return x("ںﻧڻڼڽ");
                                                                    default:
                                                                        return c;
                                                                }
                                                        }
                                                }
                                        }
                                }
                        }
                }
        }
    }

    public static void ex(int i, CharSequence charSequence, int i2, int i3) {
        StringBuilder sbGsb = M.gsb();
        tr(i, sbGsb, charSequence);
        sd(sbGsb, i2, i3);
    }

    static boolean flu(StringBuilder sb, CharSequence charSequence) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length <= 1) {
            return false;
        }
        char cCharAt = charSequence.charAt(0);
        charSequence.charAt(1);
        if (Character.isUpperCase(cCharAt) && Character.isLowerCase(cCharAt)) {
            return false;
        }
        sb.append(Character.toUpperCase(cCharAt));
        for (int i = 1; i < length; i++) {
            sb.append(Character.toLowerCase(charSequence.charAt(i)));
        }
        return true;
    }

    static char fw(char c, char c2, char c3, char c4, char c5, char c6) {
        int i;
        char accentLess = (char) BinaryDictionary.toAccentLess(c);
        if (accentLess == ' ') {
            return c6;
        }
        if (accentLess == '.') {
            return c5;
        }
        if (UR.ABC(accentLess)) {
            i = (accentLess - 'A') + c3;
        } else if (UR.abc(accentLess)) {
            i = (accentLess - 'a') + c2;
        } else {
            if (!UR.n(accentLess)) {
                return c3 == 65313 ? Zh.toPuncCJK(accentLess) : accentLess;
            }
            i = (accentLess - '1') + c4;
        }
        return (char) i;
    }

    private static void fw(StringBuilder sb, CharSequence charSequence, char c, char c2, char c3, char c4, char c5) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length == 0) {
            return;
        }
        for (int i = 0; i < length; i++) {
            sb.append(fw(charSequence.charAt(i), c, c2, c3, c4, c5));
        }
    }

    static void fw(char[] cArr, char c, char c2, char c3, char c4, char c5) {
        int length = cArr == null ? 0 : cArr.length;
        if (length == 0) {
            return;
        }
        for (int i = 0; i < length; i++) {
            cArr[i] = fw(cArr[i], c, c2, c3, c4, c5);
        }
    }

    static boolean ra(StringBuilder sb, CharSequence charSequence) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length == 0) {
            return false;
        }
        boolean z = false;
        for (int i = 0; i < length; i++) {
            char cCharAt = charSequence.charAt(i);
            char cEl = el(BinaryDictionary.toAccentLess(cCharAt));
            sb.append(cEl);
            z |= cCharAt != cEl;
        }
        return z;
    }

    private static void sc(StringBuilder sb, CharSequence charSequence) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length == 0) {
            return;
        }
        for (int i = 0; i < length; i++) {
            char cCharAt = charSequence.charAt(i);
            if (UR.abc(cCharAt)) {
                sb.append(sc[cCharAt - 'a']);
            } else {
                sb.append(cCharAt);
            }
        }
    }

    static void sd(StringBuilder sb, final int i, final int i2) {
        final String string = sb.toString();
        M.v.ad(M.i.gs(R.string.tt), M.i.gs(android.R.string.ok), M.i.gs(android.R.string.cancel), null, sb, new DialogInterface.OnClickListener() { // from class: kl.ime.oh.TT.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i3) {
                if (i3 == -1) {
                    M.k.sa1(i, i2);
                    M.i.cm2(string);
                }
            }
        }, null);
    }

    static void sp(char c, StringBuilder sb, CharSequence charSequence) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length == 0) {
            return;
        }
        boolean z = false;
        for (int i = 0; i < length; i++) {
            char cCharAt = charSequence.charAt(i);
            if (cCharAt == ' ') {
                if (c != '*') {
                    sb.append(c);
                }
                z = true;
            } else {
                sb.append(cCharAt);
            }
        }
        if (z) {
            return;
        }
        sb.setLength(0);
    }

    private static void subs(StringBuilder sb, CharSequence charSequence, String str) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length == 0) {
            return;
        }
        for (int i = 0; i < length; i++) {
            char cCharAt = charSequence.charAt(i);
            if (UR.abc(cCharAt)) {
                sb.append(str.charAt(cCharAt - 'a'));
            } else if (UR.ABC(cCharAt)) {
                int i2 = cCharAt - 39;
                if (str.length() > i2) {
                    cCharAt = str.charAt(i2);
                }
                sb.append(cCharAt);
            } else {
                sb.append(cCharAt);
            }
        }
    }

    static void tr(int i, StringBuilder sb, CharSequence charSequence) {
        switch (i) {
            case ModernKit.THEME_GBOARD_LIGHT /* 0 */:
            case 1:
            case 2:
            case ModernKit.THEME_GREO_DEFAULT /* 5 */:
            case 17:
                tt(sb, charSequence, i);
                break;
            case 3:
                ra(sb, charSequence);
                break;
            case ModernKit.THEME_MATERIAL_YOU_LIGHT /* 6 */:
                big(sb, charSequence);
                break;
            case ModernKit.THEME_MATERIAL_YOU_DARK /* 7 */:
                usd(sb, charSequence);
                break;
            case 8:
                bc(sb, charSequence, "🅐");
                break;
            case 9:
                udl(sb, charSequence, (char) 822, (char) 0);
                break;
            case 10:
                udl(sb, charSequence, (char) 863, (char) 0);
                break;
            case 11:
                sc(sb, charSequence);
                break;
            case 12:
                udl(sb, charSequence, '|', ' ');
                break;
            case 13:
                udl(sb, charSequence, '.', ' ');
                break;
            case 14:
                udl(sb, charSequence, '~', ' ');
                break;
            case 15:
                udl(sb, charSequence, '_', ' ');
                break;
            case 16:
                udl(sb, charSequence, 'd', (char) 0);
                break;
        }
    }

    private static char tt(char c, int i) {
        if (i == 1) {
            return fw(c, (char) 65345, (char) 65313, (char) 65297, (char) 65294, UR.cjksp);
        }
        if (i == 2) {
            return fw(c, (char) 9424, (char) 9398, (char) 10102, '.', UR.cjksp);
        }
        if (i == 5) {
            return Character.toUpperCase(c);
        }
        if (i != 17) {
            return i != 18 ? ex(c) : Character.toLowerCase(c);
        }
        return ca(c);
    }

    static void tt(char c, CharSequence charSequence, StringBuilder sb) {
        String strGtr = M.l.gtr(c);
        sb.setLength(0);
        try {
            int length = strGtr.length();
            if (length >= 26) {
                subs(sb, charSequence, strGtr);
                return;
            }
            if (length > 2) {
                char cCharAt = strGtr.charAt(2);
                if (cCharAt == 'G') {
                    big(sb, charSequence);
                    return;
                }
                if (cCharAt == 'P') {
                    tt(sb, charSequence, 5);
                    return;
                }
                if (cCharAt == 'w') {
                    tt(sb, charSequence, 18);
                    return;
                }
                switch (cCharAt) {
                    case 'a':
                        char cCharAt2 = strGtr.charAt(0);
                        if (cCharAt2 == 'b') {
                            bc(sb, charSequence, "🅐");
                        } else if (cCharAt2 == 's') {
                            sc(sb, charSequence);
                        }
                        break;
                    case 'b':
                        char cCharAt3 = strGtr.charAt(0);
                        if (cCharAt3 == 'a') {
                            udl(sb, charSequence, strGtr.charAt(1), ' ');
                        } else if (strGtr.length() > 4) {
                            enc(cCharAt3, strGtr.charAt(4), sb, charSequence);
                        }
                        break;
                    case 'c':
                        sp(strGtr.charAt(3), sb, charSequence);
                        break;
                    case 'd':
                        char cCharAt4 = strGtr.charAt(0);
                        if (cCharAt4 == 'u') {
                            udl(sb, charSequence, (char) 863, (char) 0);
                        } else if (cCharAt4 == 'w') {
                            tt(sb, charSequence, 1);
                        }
                        break;
                    default:
                        switch (cCharAt) {
                            case 'm':
                                char cCharAt5 = strGtr.charAt(6);
                                if (cCharAt5 == 'A') {
                                    if (!ra(sb, charSequence)) {
                                        sb.setLength(0);
                                    }
                                } else if (cCharAt5 == 'S') {
                                    sp('*', sb, charSequence);
                                }
                                break;
                            case 'n':
                                tt(sb, charSequence, 17);
                                break;
                            case 'o':
                                tt(sb, charSequence, 0);
                                break;
                            default:
                                switch (cCharAt) {
                                    case 'r':
                                        char cCharAt6 = strGtr.charAt(0);
                                        if (cCharAt6 == 'c') {
                                            tt(sb, charSequence, 2);
                                        } else if (cCharAt6 == 's') {
                                            udl(sb, charSequence, (char) 822, (char) 0);
                                        }
                                        break;
                                    case 's':
                                        usd(sb, charSequence);
                                        break;
                                    case 't':
                                        if (!flu(sb, charSequence)) {
                                            sb.setLength(0);
                                        }
                                        break;
                                    case 'u':
                                        udl(sb, charSequence, 'd', (char) 0);
                                        break;
                                    default:
                                        if (length != 6) {
                                            sb.append("err:" + strGtr);
                                        } else {
                                            bc(sb, charSequence, strGtr);
                                        }
                                        break;
                                }
                                break;
                        }
                        break;
                }
            }
        } catch (Throwable unused) {
            sb.append("err:" + strGtr);
        }
    }

    private static void tt(StringBuilder sb, CharSequence charSequence, int i) {
        int length = charSequence == null ? 0 : charSequence.length();
        if (length == 0) {
            return;
        }
        boolean z = false;
        for (int i2 = 0; i2 < length; i2++) {
            char cCharAt = charSequence.charAt(i2);
            char cTt = tt(cCharAt, i);
            z |= cCharAt != cTt;
            sb.append(cTt);
        }
        if (z) {
            return;
        }
        sb.setLength(0);
    }

    private static void udl(StringBuilder sb, CharSequence charSequence, char c, char c2) {
        int length = charSequence.length();
        char c3 = c;
        for (int i = 0; i < length; i++) {
            char cCharAt = charSequence.charAt(i);
            if (cCharAt == c2 && i > 0) {
                sb.deleteCharAt(sb.length() - 1);
                cCharAt = UR.cjksp;
            }
            sb.append(cCharAt);
            if (c == 'd') {
                c3 = 869;
                switch (cCharAt) {
                    case 'a':
                        c3 = 867;
                        break;
                    case 'b':
                    case 'f':
                    case 'g':
                    case 'k':
                    case 'l':
                    case 'n':
                    case 'p':
                    case 'q':
                    case 's':
                    case 'w':
                    default:
                        c3 = 0;
                        break;
                    case 'c':
                        c3 = 872;
                        break;
                    case 'd':
                        c3 = 873;
                        break;
                    case 'e':
                        c3 = 868;
                        break;
                    case 'h':
                        c3 = 874;
                        break;
                    case 'i':
                    case 'j':
                        break;
                    case 'm':
                        c3 = 875;
                        break;
                    case 'o':
                        c3 = 870;
                        break;
                    case 'r':
                        c3 = 876;
                        break;
                    case 't':
                        c3 = 877;
                        break;
                    case 'u':
                        c3 = 871;
                        break;
                    case 'v':
                        c3 = 878;
                        break;
                    case 'x':
                        c3 = 879;
                        break;
                }
            }
            if (Character.isLetterOrDigit(cCharAt) && c3 != 0) {
                sb.append(c3);
            }
        }
        if (length <= 1 || c2 != ' ') {
            return;
        }
        sb.deleteCharAt(sb.length() - 1);
    }

    private static char usd(char c) {
        if (c == '!') {
            return (char) 161;
        }
        if (c == ',') {
            return (char) 8216;
        }
        if (c == '.') {
            return (char) 729;
        }
        if (c == ';') {
            return (char) 1563;
        }
        if (c == '?') {
            return (char) 191;
        }
        if (UR.ABC(c)) {
            return USD[c - 'A'];
        }
        return UR.abc(c) ? usd[c - 'a'] : c;
    }

    private static void usd(StringBuilder sb, CharSequence charSequence) {
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            sb.append(usd((char) BinaryDictionary.toAccentLess(charSequence.charAt(i))));
        }
        sb.reverse();
    }

    private static char x(String str) {
        return str.charAt((int) (((double) (str.length() - 1)) * Math.random()));
    }
}
