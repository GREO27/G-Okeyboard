package kl.ime.oh;

/* JADX INFO: loaded from: classes.dex */
public class UR {
    public static final char c14 = 61952;
    public static final char c32 = 62208;
    public static final char c4d = 64000;
    public static final char cTr = 58112;
    public static final char ced = 59136;
    public static final char cemj = 59648;
    public static final char cf8 = 63488;
    public static final char cf9 = 63744;
    public static final char cfn = 58368;
    public static final char cjksp = 12288;
    public static final char clg = 61696;
    public static final char clo = 61440;
    public static final char cmc = 62464;
    public static final char cmn = 58112;
    public static final char cmt = 58624;
    public static final char cs0 = 63232;
    public static final char cs1 = 62976;
    public static final char cs2 = 62720;
    public static final char csc = 61184;
    public static final char cxk = 58880;
    public static final char emsp = 8195;
    public static final char emsp13 = 8196;
    public static final char enmsp14 = 8197;
    public static final char ensp = 8194;
    public static final char esc = 27;
    public static final char hairsp = 8202;
    public static final char ltr = 8206;
    public static final char ltre = 8234;
    public static final char ltro = 8237;
    public static final char mmsp = 8287;
    public static final char mvsp = 6158;
    public static final char nbsp = 160;
    public static final char nnbsp = 8239;
    public static final char numsp = 8199;
    public static final char pdf = 8236;
    public static final char puncsp = 8200;
    public static final char rtl = 8207;
    public static final char rtle = 8235;
    public static final char rtlo = 8238;
    public static final char thinsp = 8201;
    public static final char wj = 8288;
    public static final char zwj = 8205;
    public static final char zwnb = 65279;
    public static final char zwnj = 8204;
    public static final char zwsp = 8203;

    static boolean ABC(char c) {
        return ir(c, 65, 90);
    }

    static boolean abc(char c) {
        return ir(c, 97, 122);
    }

    private static boolean am(char c) {
        return ir(c, 4608, 5023);
    }

    static boolean ar(char c) {
        return (c > 1536 && c < 1791) || (c > 1872 && c < 1919) || ((c > 64336 && c < 65023) || (c > 65136 && c < 65279));
    }

    static boolean arc(char c) {
        return ir(c, 2080, 2111);
    }

    static boolean ban(char c) {
        return ir(c, 6912, 7039);
    }

    private static boolean bmk(char c) {
        return ir(c, 3840, 4351);
    }

    static boolean bo(char c) {
        return ir(c, 3840, 4095);
    }

    public static boolean bu(char c) {
        return ir(c, 55296, 57343);
    }

    static boolean by(char c) {
        return ir(c, 5888, 5919);
    }

    public static double calc(String str) throws Exception {
        int length = str.length();
        StringBuilder sb = new StringBuilder();
        int i = 0;
        int i2 = 0;
        boolean z = false;
        while (true) {
            int i3 = 1;
            if (i2 >= length) {
                if (z) {
                    return calc(sb.toString());
                }
                String[] strArrSplit = str.split("\\+");
                if (strArrSplit.length > 1) {
                    double dCalc = 0.0d;
                    while (i < strArrSplit.length) {
                        dCalc += calc(strArrSplit[i]);
                        i++;
                    }
                    return dCalc;
                }
                String[] strArrSplit2 = str.split("－");
                if (strArrSplit2.length > 1) {
                    double dCalc2 = calc(strArrSplit2[0]);
                    while (i3 < strArrSplit2.length) {
                        dCalc2 -= calc(strArrSplit2[i3]);
                        i3++;
                    }
                    return dCalc2;
                }
                String[] strArrSplit3 = str.split("\\*");
                if (strArrSplit3.length > 1) {
                    double dCalc3 = 1.0d;
                    while (i < strArrSplit3.length) {
                        dCalc3 *= calc(strArrSplit3[i]);
                        i++;
                    }
                    return dCalc3;
                }
                String[] strArrSplit4 = str.split("[/÷]");
                if (strArrSplit4.length <= 1) {
                    return Double.parseDouble(str);
                }
                double dCalc4 = calc(strArrSplit4[0]);
                while (i3 < strArrSplit4.length) {
                    dCalc4 /= calc(strArrSplit4[i3]);
                    i3++;
                }
                return dCalc4;
            }
            char cCharAt = str.charAt(i2);
            if (cCharAt != '(') {
                sb.append(cCharAt);
            } else {
                int i4 = i2 + 1;
                int iFc = fc(str, i4, length);
                if (iFc == -1) {
                    throw new Exception("(");
                }
                if (iFc - 1 > i4) {
                    sb.append(Double.toString(calc(str.substring(i4, iFc))));
                    i2 = iFc;
                    z = true;
                }
            }
            i2++;
        }
    }

    static boolean cir(char c) {
        return ir(c, 9312, 9471);
    }

    static boolean cy(char c) {
        return ir(c, 1072, 1105);
    }

    private static boolean dv(char c) {
        return ir(c, 1920, 1983);
    }

    public static boolean dw(char c) {
        return c <= ' ';
    }

    public static boolean el(int i) {
        return ir(i, 880, 1023);
    }

    public static boolean emj(int i) {
        return ir(i, 55296, 55551) || ir(i, 8448, 9984);
    }

    public static boolean enclosed(char c) {
        return ir(c, 9312, 9471) || ir(c, 12800, 13055);
    }

    public static boolean f8(char c) {
        return ir(c, 63488, 63632);
    }

    private static int fc(String str, int i, int i2) {
        int i3 = 0;
        while (i < i2) {
            char cCharAt = str.charAt(i);
            if (cCharAt == '(') {
                i3++;
            } else if (cCharAt != ')') {
                continue;
            } else {
                if (i3 == 0) {
                    return i;
                }
                i3--;
            }
            i++;
        }
        return -1;
    }

    public static boolean fw(char c) {
        return H.IsCJKPunct(c) || H.isH(c) || H.isKana(c) || H.IsBopomofoAll(c);
    }

    public static char h2k(char c, int i) {
        return ir(c, 12353, 12438) ? (char) (c + (i - 12353)) : c;
    }

    public static boolean hs(char c) {
        return ir(c, 56320, 57343);
    }

    public static boolean hyv(char c) {
        char lowerCase = Character.toLowerCase(c);
        return lowerCase == 1377 || lowerCase == 1381 || lowerCase == 1383 || lowerCase == 1387 || lowerCase == 1400 || lowerCase == 1413;
    }

    public static boolean ias(char c) {
        if (c == ' ') {
            return true;
        }
        if (c != '!') {
            if (c == ')' || c == ',' || c == '.') {
                return true;
            }
            if (c != '?') {
                if (c == 1548 || c == 1563 || c == 1567 || c == 8230 || c == 8451 || c == 8457) {
                    return true;
                }
                if (c != ':' && c != ';') {
                    return c == 2404 || c == 2405;
                }
            }
        }
        return !M.lc.l(X.fr) || M.i.apfr;
    }

    static boolean in(char c) {
        return ir(c, 2304, 3583);
    }

    public static boolean ir(int i, int i2, int i3) {
        return i >= i2 && i <= i3;
    }

    static boolean isRTL(char c) {
        return iw(c) || ar(c) || dv(c);
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0047 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x0049 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:35:0x004a  */
    /* JADX WARN: Code duplicated, block: B:37:0x004e  */
    /* JADX WARN: Code duplicated, block: B:71:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    public static boolean isWordSep(char c) {
        int i = M.lc.ul[0];
        if (i == 13427) {
            if (c != ',' || c == '/' || c == '_') {
                return false;
            }
        } else if (i == 26989) {
            if (c == '\'') {
                return false;
            }
        } else if (i != 27244) {
            if (i == 27747 || i == 28008 || i == 29548) {
                if (c != ',') {
                    return false;
                }
                return false;
            }
            if (i != 30568) {
                if (i != 31080) {
                    if (i == 6384495) {
                        if (c != ',') {
                            return false;
                        }
                        return false;
                    }
                } else if (c == 1371 || c == 1372 || c == 1374) {
                    M.i.hyp = c;
                    return true;
                }
            } else if (c == '\'') {
                return false;
            }
        } else if (c == '.') {
            return false;
        }
        if (M.w.size() == 1 && (c == '\'' || c == '\"')) {
            return true;
        }
        if (ss(c)) {
            return false;
        }
        return iss(c) || lp(c) || ir(c, 65281, 65376) || ir(c, 65520, 65535) || ir(c, 1642, 1645) || ir(c, 1757, 1758) || ir(c, 1563, 1567) || ir(c, 12296, 12351) || ir(c, 12288, 12294) || ir(c, 8192, 8303);
    }

    public static boolean isp(char c) {
        switch (c) {
            case Suggest.APPROX_MAX_WORD_LENGTH /* 32 */:
            case '\"':
            case '\'':
            case '(':
            case '*':
            case '-':
            case '<':
            case '[':
            case '{':
            case 161:
            case 171:
            case 191:
            case 8218:
            case 8222:
            case 8249:
                return false;
            default:
                return true;
        }
    }

    public static boolean iss(char c) {
        if (c == '\t' || c == '\n' || c == ':' || c == ';' || c == '>' || c == '?' || c == 160 || c == 161 || c == 1566 || c == 1567) {
            return true;
        }
        switch (c) {
            case '!':
            case ')':
            case ']':
            case '}':
            case 171:
            case 187:
            case 191:
            case 1417:
            case 1548:
            case 1563:
            case 1748:
            case 2404:
            case 8212:
            case 8230:
            case 12299:
            case 12301:
            case 12303:
            case 12305:
            case 65377:
                return true;
            default:
                switch (c) {
                    case ',':
                    case '-':
                    case '.':
                        return true;
                    default:
                        switch (c) {
                            case 1369:
                            case 1370:
                            case 1371:
                            case 1372:
                            case 1373:
                            case 1374:
                                return true;
                            default:
                                return false;
                        }
                }
        }
    }

    public static boolean iv(char c) {
        return c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u' || c == 252;
    }

    private static boolean iw(char c) {
        return (c > 1424 && c < 1535) || (c > 64285 && c < 64335);
    }

    public static boolean ja(char c) {
        return ir(c, 12352, 12543);
    }

    static boolean jv(char c) {
        return ir(c, 43392, 43487);
    }

    static boolean kh(char c) {
        return ir(c, 6016, 6143);
    }

    static boolean kl(char c) {
        return ir(c, 43264, 43311);
    }

    public static boolean ko(char c) {
        return ir(c, 12592, 12687);
    }

    public static boolean ko1(char c) {
        return ir(c, 44032, 55203) || ko(c);
    }

    private static int lc(String str) {
        int length = str.length();
        if (length > 0) {
            return str.charAt(length - 1);
        }
        return 0;
    }

    static boolean lis(char c) {
        return ir(c, 42192, 42239);
    }

    public static boolean lp(char c) {
        return ir(c, 32, 47) || ir(c, 58, 63) || ir(c, 91, 96) || ir(c, 123, 126);
    }

    public static boolean m(int i) {
        return m1(i) || n(i);
    }

    public static boolean m1(int i) {
        char puncCJK = Zh.toPuncCJK((char) i);
        if (puncCJK == '.') {
            return true;
        }
        switch (puncCJK) {
            case 65288:
            case 65289:
                return true;
            default:
                return m2(puncCJK);
        }
    }

    public static boolean m2(int i) {
        switch (i) {
            case 35:
            case 37:
            case 42:
            case 43:
            case 45:
            case 47:
            case 215:
            case 247:
            case 65283:
            case 65285:
            case 65290:
            case 65291:
            case 65293:
            case 65295:
            case 65312:
                return true;
            default:
                return false;
        }
    }

    static boolean mm(char c) {
        return ir(c, 43968, 44025);
    }

    static boolean mn(char c) {
        return ir(c, 6144, 6319);
    }

    static boolean my(char c) {
        return ir(c, 4096, 4255) || ir(c, 43616, 43643);
    }

    static boolean n(int i) {
        return ir(i, 48, 57);
    }

    static boolean nko(char c) {
        return ir(c, 1984, 2047);
    }

    static boolean py(char c) {
        char lowerCase = Character.toLowerCase(c);
        return abc(lowerCase) || lowerCase == 252;
    }

    public static boolean rcs(char c) {
        return rcs1(c) || ir(c, 8192, 40959);
    }

    public static boolean rcs1(char c) {
        return ss1(c) || isWordSep(c);
    }

    private static boolean si(char c) {
        return ir(c, 3456, 3583);
    }

    public static boolean ss(int i) {
        return ss1(i) || n(i);
    }

    public static boolean ss1(int i) {
        if (i == 34) {
            return M.lc.l(X.iw);
        }
        if (i == 35 || i == 38 || i == 39) {
            return true;
        }
        if (i == 43) {
            return M.i.prw != null && M.i.prw.length() == 1 && Character.toUpperCase(M.i.prw.charAt(0)) == 'U';
        }
        if (i == 45) {
            return false;
        }
        if (i == 64 || i == 96 || i == 168 || i == 175 || i == 180 || i == 728 || i == 8228 || i == 65287 || i == 183 || i == 184 || i == 8204 || i == 8205) {
            return true;
        }
        return ir(i, 7936, 8190);
    }

    static boolean su(char c) {
        return ir(c, 7040, 7103);
    }

    static boolean syr(char c) {
        return ir(c, 1792, 1871);
    }

    static boolean thmy(char c) {
        return ir(c, 3584, 4255);
    }

    static boolean ugi(char c) {
        return ir(c, 6656, 6687);
    }

    public static boolean xf1(char c) {
        return in(c) || am(c) || mm(c);
    }

    public static boolean xf2(char c) {
        return by(c) || my(c) || kl(c) || su(c) || ugi(c) || ar(c) || dv(c) || isRTL(c);
    }
}
