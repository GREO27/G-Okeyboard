package kl.ime.oh;

/* JADX INFO: loaded from: classes.dex */
public class Ja {
    public static boolean as;
    StringBuilder mTW = new StringBuilder();

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:101:0x015f  */
    /* JADX WARN: Code duplicated, block: B:103:0x0163  */
    /* JADX WARN: Code duplicated, block: B:105:0x0167 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:106:0x0169  */
    /* JADX WARN: Code duplicated, block: B:108:0x016f  */
    /* JADX WARN: Code duplicated, block: B:109:0x0174  */
    /* JADX WARN: Code duplicated, block: B:110:0x0179  */
    /* JADX WARN: Code duplicated, block: B:111:0x017e  */
    /* JADX WARN: Code duplicated, block: B:112:0x0183  */
    /* JADX WARN: Code duplicated, block: B:124:0x01bd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:125:0x01bf  */
    /* JADX WARN: Code duplicated, block: B:127:0x01c3  */
    /* JADX WARN: Code duplicated, block: B:129:0x01c7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:131:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:132:0x01cf  */
    /* JADX WARN: Code duplicated, block: B:134:0x01d7  */
    /* JADX WARN: Code duplicated, block: B:135:0x01dc  */
    /* JADX WARN: Code duplicated, block: B:136:0x01df  */
    /* JADX WARN: Code duplicated, block: B:143:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:144:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:145:0x01f8  */
    /* JADX WARN: Code duplicated, block: B:149:0x0205  */
    /* JADX WARN: Code duplicated, block: B:151:0x020b  */
    /* JADX WARN: Code duplicated, block: B:153:0x020f  */
    /* JADX WARN: Code duplicated, block: B:155:0x0213  */
    /* JADX WARN: Code duplicated, block: B:157:0x0217 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:159:0x021b  */
    /* JADX WARN: Code duplicated, block: B:160:0x0222  */
    /* JADX WARN: Code duplicated, block: B:161:0x0229  */
    /* JADX WARN: Code duplicated, block: B:162:0x022e  */
    /* JADX WARN: Code duplicated, block: B:163:0x0233  */
    /* JADX WARN: Code duplicated, block: B:164:0x023a  */
    /* JADX WARN: Code duplicated, block: B:165:0x0241  */
    /* JADX WARN: Code duplicated, block: B:167:0x024a  */
    /* JADX WARN: Code duplicated, block: B:168:0x024f  */
    /* JADX WARN: Code duplicated, block: B:169:0x0255  */
    /* JADX WARN: Code duplicated, block: B:170:0x025b  */
    /* JADX WARN: Code duplicated, block: B:171:0x0261  */
    /* JADX WARN: Code duplicated, block: B:172:0x0267  */
    /* JADX WARN: Code duplicated, block: B:173:0x026d  */
    /* JADX WARN: Code duplicated, block: B:174:0x0273  */
    /* JADX WARN: Code duplicated, block: B:175:0x0277  */
    /* JADX WARN: Code duplicated, block: B:176:0x027d  */
    /* JADX WARN: Code duplicated, block: B:177:0x0283  */
    /* JADX WARN: Code duplicated, block: B:178:0x0287  */
    /* JADX WARN: Code duplicated, block: B:180:0x0290  */
    /* JADX WARN: Code duplicated, block: B:181:0x0293  */
    /* JADX WARN: Code duplicated, block: B:183:0x0298  */
    /* JADX WARN: Code duplicated, block: B:184:0x0299 A[PHI: r11
      0x0299: PHI (r11v16 char) = (r11v4 char), (r11v17 char) binds: [B:183:0x0298, B:166:0x0248] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:185:0x029e  */
    /* JADX WARN: Code duplicated, block: B:242:0x036e  */
    /* JADX WARN: Code duplicated, block: B:372:0x05b7  */
    /* JADX WARN: Code duplicated, block: B:46:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:72:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:89:0x0130  */
    /* JADX WARN: Code duplicated, block: B:99:0x015b  */
    /* JADX WARN: Failed to find 'out' block for switch in B:279:0x03f9. Please report as an issue. */
    /* JADX WARN: Failed to find 'out' block for switch in B:83:0x011b. Please report as an issue. */
    private void jaAdd(int i, int i2) {
        char c;
        char c2;
        char cCharAt;
        char c3;
        char c4;
        char cJaTog;
        char c5;
        char c6;
        char c7;
        char c8;
        char c9;
        char c10;
        StringBuilder sb = this.mTW;
        boolean zUc = M.k.uc();
        if (M.lc.l(X.ain)) {
            zUc = !zUc;
        }
        boolean z = false;
        for (int i3 = 0; i3 < M.w.size(); i3++) {
            int length = sb.length();
            char lowerCase = Character.toLowerCase(M.w.dc[i3]);
            int i4 = length;
            while (i4 > 0 && i4 > length - 2 && UR.abc(sb.charAt(i4 - 1))) {
                i4--;
            }
            if (length == i4) {
                if (lowerCase == 'a') {
                    lowerCase = 12354;
                } else if (lowerCase == 'e') {
                    lowerCase = 12360;
                } else if (lowerCase == 'i') {
                    lowerCase = 12356;
                } else if (lowerCase == 'o') {
                    lowerCase = 12362;
                } else if (lowerCase == 'u') {
                    lowerCase = 12358;
                } else if (lowerCase == 23567) {
                    i4--;
                }
                lowerCase = toKata(zUc, lowerCase);
                sb.append(lowerCase);
            } else {
                if (length - i4 == 2) {
                    char[] cArr = {0, 0};
                    int i5 = i4 + 1;
                    char cCharAt2 = sb.charAt(i5);
                    if (cCharAt2 == 'h') {
                        if (lowerCase != 'a') {
                            cArr[1] = 12419;
                        } else if (lowerCase != 'e') {
                            cArr[1] = 12359;
                        } else if (lowerCase != 'i') {
                            cCharAt = sb.charAt(i4);
                            if (cCharAt != 'd' || cCharAt == 't' || cCharAt == 'w') {
                                cArr[1] = 12355;
                            } else {
                                cArr[1] = ' ';
                            }
                        } else if (lowerCase != 'o') {
                            if (lowerCase == 'u') {
                                cArr[1] = 12421;
                            }
                        } else if (sb.charAt(i4) != 'w') {
                            cArr[1] = 12423;
                        } else {
                            cArr[1] = 12361;
                        }
                        switch (sb.charAt(i4)) {
                            case 'b':
                                c = 0;
                                cArr[0] = 12403;
                                break;
                            case 'c':
                                c = 0;
                                cArr[c] = 12385;
                                break;
                            case 'd':
                                c = 0;
                                if (sb.charAt(i5) == 'h') {
                                    c2 = 12391;
                                } else {
                                    c2 = 12386;
                                }
                                cArr[0] = c2;
                                break;
                            case 'e':
                            case 'i':
                            case 'l':
                            case 'o':
                            case 'q':
                            case 'u':
                            case 'v':
                            case 'y':
                            default:
                                c = 0;
                                break;
                            case 'f':
                                c = 0;
                                cArr[0] = 12405;
                                break;
                            case 'g':
                                c = 0;
                                cArr[0] = 12366;
                                break;
                            case 'h':
                                c = 0;
                                cArr[0] = 12402;
                                break;
                            case 'j':
                            case 'z':
                                c = 0;
                                cArr[0] = 12376;
                                break;
                            case 'k':
                                c = 0;
                                cArr[0] = 12365;
                                break;
                            case 'm':
                                c = 0;
                                cArr[0] = 12415;
                                break;
                            case 'n':
                                c = 0;
                                cArr[0] = 12395;
                                break;
                            case 'p':
                                c = 0;
                                cArr[0] = 12404;
                                break;
                            case 'r':
                                c = 0;
                                cArr[0] = 12426;
                                break;
                            case 's':
                                c = 0;
                                cArr[0] = 12375;
                                break;
                            case 't':
                                c = 0;
                                if (sb.charAt(i5) == 'h') {
                                    cArr[0] = 12390;
                                } else {
                                    cArr[c] = 12385;
                                }
                                break;
                            case 'w':
                                c = 0;
                                cArr[0] = 12358;
                                break;
                            case 'x':
                                cArr[1] = ' ';
                                if (lowerCase != 'a') {
                                    c = 0;
                                    cArr[0] = 12419;
                                } else if (lowerCase != 'e') {
                                    c = 0;
                                    cArr[0] = 12359;
                                } else if (lowerCase != 'i') {
                                    c = 0;
                                    cArr[0] = 12355;
                                } else if (lowerCase != 'o') {
                                    c = 0;
                                    cArr[0] = 12423;
                                } else if (lowerCase == 'u') {
                                    c = 0;
                                } else {
                                    c = 0;
                                    cArr[0] = 12421;
                                }
                                break;
                        }
                    } else {
                        if (cCharAt2 != 'k') {
                            if (cCharAt2 == 'w') {
                                char cCharAt3 = sb.charAt(i4);
                                if (cCharAt3 != 'c') {
                                    if (cCharAt3 == 'd') {
                                        cArr[0] = 12393;
                                    } else if (cCharAt3 == 'k') {
                                        cArr[0] = 12367;
                                    } else if (cCharAt3 == 'l') {
                                        cArr[0] = 12426;
                                    } else if (cCharAt3 != 'z') {
                                        switch (cCharAt3) {
                                            case 'f':
                                            case 'h':
                                                cArr[0] = 12405;
                                                break;
                                            case 'g':
                                                cArr[0] = 12368;
                                                break;
                                            default:
                                                switch (cCharAt3) {
                                                    case 'r':
                                                        cArr[0] = 12426;
                                                        break;
                                                    case 's':
                                                        cArr[0] = 12377;
                                                        break;
                                                    case 't':
                                                        c4 = 12392;
                                                        c3 = 0;
                                                        break;
                                                }
                                                break;
                                        }
                                        if (lowerCase == 'a') {
                                            cArr[1] = 12353;
                                        } else if (lowerCase == 'e') {
                                            cArr[1] = 12359;
                                        } else if (lowerCase == 'i') {
                                            cArr[1] = 12355;
                                        } else if (lowerCase == 'o') {
                                            cArr[1] = 12361;
                                        } else if (lowerCase == 'u') {
                                            cArr[1] = 12357;
                                        }
                                    } else {
                                        cArr[0] = 12378;
                                    }
                                    if (lowerCase == 'a') {
                                        cArr[1] = 12353;
                                    } else if (lowerCase == 'e') {
                                        cArr[1] = 12359;
                                    } else if (lowerCase == 'i') {
                                        cArr[1] = 12355;
                                    } else if (lowerCase == 'o') {
                                        cArr[1] = 12361;
                                    } else if (lowerCase == 'u') {
                                        cArr[1] = 12357;
                                    }
                                } else {
                                    c3 = 0;
                                    c4 = 12392;
                                }
                                cArr[c3] = c4;
                                if (lowerCase == 'a') {
                                    cArr[1] = 12353;
                                } else if (lowerCase == 'e') {
                                    cArr[1] = 12359;
                                } else if (lowerCase == 'i') {
                                    cArr[1] = 12355;
                                } else if (lowerCase == 'o') {
                                    cArr[1] = 12361;
                                } else if (lowerCase == 'u') {
                                    cArr[1] = 12357;
                                }
                            } else if (cCharAt2 == 'y') {
                                if (lowerCase != 'a') {
                                    cArr[1] = 12419;
                                } else if (lowerCase != 'e') {
                                    cArr[1] = 12359;
                                } else if (lowerCase != 'i') {
                                    cCharAt = sb.charAt(i4);
                                    if (cCharAt != 'd') {
                                        cArr[1] = 12355;
                                    } else {
                                        cArr[1] = 12355;
                                    }
                                } else if (lowerCase != 'o') {
                                    if (lowerCase == 'u') {
                                        cArr[1] = 12421;
                                    }
                                } else if (sb.charAt(i4) != 'w') {
                                    cArr[1] = 12423;
                                } else {
                                    cArr[1] = 12361;
                                }
                                switch (sb.charAt(i4)) {
                                    case 'b':
                                        c = 0;
                                        cArr[0] = 12403;
                                        break;
                                    case 'c':
                                        c = 0;
                                        cArr[c] = 12385;
                                        break;
                                    case 'd':
                                        c = 0;
                                        if (sb.charAt(i5) == 'h') {
                                            c2 = 12391;
                                        } else {
                                            c2 = 12386;
                                        }
                                        cArr[0] = c2;
                                        break;
                                    case 'f':
                                        c = 0;
                                        cArr[0] = 12405;
                                        break;
                                    case 'g':
                                        c = 0;
                                        cArr[0] = 12366;
                                        break;
                                    case 'h':
                                        c = 0;
                                        cArr[0] = 12402;
                                        break;
                                    case 'j':
                                    case 'z':
                                        c = 0;
                                        cArr[0] = 12376;
                                        break;
                                    case 'k':
                                        c = 0;
                                        cArr[0] = 12365;
                                        break;
                                    case 'm':
                                        c = 0;
                                        cArr[0] = 12415;
                                        break;
                                    case 'n':
                                        c = 0;
                                        cArr[0] = 12395;
                                        break;
                                    case 'p':
                                        c = 0;
                                        cArr[0] = 12404;
                                        break;
                                    case 'r':
                                        c = 0;
                                        cArr[0] = 12426;
                                        break;
                                    case 's':
                                        c = 0;
                                        cArr[0] = 12375;
                                        break;
                                    case 't':
                                        c = 0;
                                        if (sb.charAt(i5) == 'h') {
                                            cArr[0] = 12390;
                                        } else {
                                            cArr[c] = 12385;
                                        }
                                        break;
                                    case 'w':
                                        c = 0;
                                        cArr[0] = 12358;
                                        break;
                                    case 'x':
                                        cArr[1] = ' ';
                                        if (lowerCase != 'a') {
                                            c = 0;
                                            cArr[0] = 12419;
                                            break;
                                        } else if (lowerCase != 'e') {
                                            c = 0;
                                            cArr[0] = 12359;
                                            break;
                                        } else if (lowerCase != 'i') {
                                            c = 0;
                                            cArr[0] = 12355;
                                            break;
                                        } else if (lowerCase != 'o') {
                                            c = 0;
                                            cArr[0] = 12423;
                                            break;
                                        } else if (lowerCase == 'u') {
                                            c = 0;
                                            cArr[0] = 12421;
                                            break;
                                        }
                                        break;
                                }
                            } else if (cCharAt2 == 's') {
                                if (sb.charAt(i4) == 't') {
                                    cArr[0] = 12388;
                                }
                                if (lowerCase == 'a') {
                                    cArr[1] = 12353;
                                } else if (lowerCase == 'e') {
                                    cArr[1] = 12359;
                                } else if (lowerCase == 'i') {
                                    cArr[1] = 12355;
                                } else if (lowerCase == 'o') {
                                    cArr[1] = 12361;
                                } else if (lowerCase == 'u') {
                                    cArr[1] = ' ';
                                }
                            } else if (cCharAt2 == 't' && sb.charAt(i4) == 'x') {
                                cArr[1] = ' ';
                                if (lowerCase == 'u') {
                                    c = 0;
                                    cArr[0] = 12387;
                                }
                            }
                        } else if (sb.charAt(i4) == 'x') {
                            cArr[1] = ' ';
                            if (lowerCase == 'a') {
                                cArr[0] = 12437;
                            } else if (lowerCase == 'e') {
                                cArr[0] = 12438;
                            }
                        }
                        c = 0;
                    }
                    if (cArr[c] == 0 || cArr[1] == 0) {
                        i4 = i5;
                    } else {
                        sb.setLength(i4);
                        sb.append(toKata(zUc, cArr[c]));
                        char c11 = cArr[1];
                        if (c11 != ' ') {
                            sb.append(toKata(zUc, c11));
                        }
                    }
                }
                if (length - i4 != 1 && i4 >= 0) {
                    if (lowerCase == '\'') {
                        char cCharAt4 = sb.charAt(i4);
                        cJaTog = (cCharAt4 == 'm' || cCharAt4 == 'n') ? (char) 12435 : (char) 0;
                        c5 = 0;
                    } else if (lowerCase == 'a') {
                        switch (sb.charAt(i4)) {
                            case 'b':
                                cJaTog = 12400;
                                c6 = 0;
                                break;
                            case 'c':
                            case 'k':
                                cJaTog = 12363;
                                c6 = 0;
                                break;
                            case 'd':
                                cJaTog = 12384;
                                c6 = 0;
                                break;
                            case 'e':
                            case 'i':
                            case 'o':
                            case 'q':
                            case 'u':
                            default:
                                cJaTog = 0;
                                c6 = 0;
                                break;
                            case 'f':
                                cJaTog = 12405;
                                c6 = 12353;
                                break;
                            case 'g':
                                cJaTog = 12364;
                                c6 = 0;
                                break;
                            case 'h':
                                cJaTog = 12399;
                                c6 = 0;
                                break;
                            case 'j':
                                cJaTog = 12376;
                                c6 = 12419;
                                break;
                            case 'l':
                            case 'x':
                                cJaTog = 12353;
                                c6 = 0;
                                break;
                            case 'm':
                                cJaTog = 12414;
                                c6 = 0;
                                break;
                            case 'n':
                                cJaTog = 12394;
                                c6 = 0;
                                break;
                            case 'p':
                                cJaTog = 12401;
                                c6 = 0;
                                break;
                            case 'r':
                                cJaTog = 12425;
                                c6 = 0;
                                break;
                            case 's':
                                cJaTog = 12373;
                                c6 = 0;
                                break;
                            case 't':
                                cJaTog = 12383;
                                c6 = 0;
                                break;
                            case 'v':
                                cJaTog = 12436;
                                c6 = 12353;
                                break;
                            case 'w':
                                cJaTog = 12431;
                                c6 = 0;
                                break;
                            case 'y':
                                cJaTog = 12420;
                                c6 = 0;
                                break;
                            case 'z':
                                cJaTog = 12374;
                                c6 = 0;
                                break;
                        }
                        c5 = c6;
                    } else if (lowerCase == 'e') {
                        switch (sb.charAt(i4)) {
                            case 'b':
                                cJaTog = 12409;
                                c7 = 0;
                                break;
                            case 'c':
                                if (M.lc.l(X.ain)) {
                                    cJaTog = 12475;
                                    c7 = 12442;
                                } else {
                                    cJaTog = 12379;
                                    c7 = 0;
                                }
                                break;
                            case 'd':
                                cJaTog = 12391;
                                c7 = 0;
                                break;
                            case 'e':
                            case 'i':
                            case 'o':
                            case 'q':
                            case 'u':
                            default:
                                cJaTog = 0;
                                c7 = 0;
                                break;
                            case 'f':
                                cJaTog = 12405;
                                c7 = 12359;
                                break;
                            case 'g':
                                cJaTog = 12370;
                                c7 = 0;
                                break;
                            case 'h':
                                cJaTog = 12408;
                                c7 = 0;
                                break;
                            case 'j':
                                cJaTog = 12376;
                                c7 = 12359;
                                break;
                            case 'k':
                                cJaTog = 12369;
                                c7 = 0;
                                break;
                            case 'l':
                            case 'x':
                                cJaTog = 12359;
                                c7 = 0;
                                break;
                            case 'm':
                                cJaTog = 12417;
                                c7 = 0;
                                break;
                            case 'n':
                                cJaTog = 12397;
                                c7 = 0;
                                break;
                            case 'p':
                                cJaTog = 12410;
                                c7 = 0;
                                break;
                            case 'r':
                                cJaTog = 12428;
                                c7 = 0;
                                break;
                            case 's':
                                cJaTog = 12379;
                                c7 = 0;
                                break;
                            case 't':
                                cJaTog = 12390;
                                c7 = 0;
                                break;
                            case 'v':
                                cJaTog = 12436;
                                c7 = 12359;
                                break;
                            case 'w':
                                cJaTog = 12358;
                                c7 = 12359;
                                break;
                            case 'y':
                                cJaTog = 12356;
                                c7 = 12359;
                                break;
                            case 'z':
                                cJaTog = 12380;
                                c7 = 0;
                                break;
                        }
                        c5 = c7;
                    } else if (lowerCase == 'i') {
                        switch (sb.charAt(i4)) {
                            case 'b':
                                cJaTog = 12403;
                                c8 = 0;
                                break;
                            case 'c':
                                cJaTog = 12385;
                                c8 = 0;
                                break;
                            case 'd':
                                cJaTog = 12386;
                                c8 = 0;
                                break;
                            case 'e':
                            case 'i':
                            case 'o':
                            case 'q':
                            case 'u':
                            default:
                                cJaTog = 0;
                                c8 = 0;
                                break;
                            case 'f':
                                cJaTog = 12405;
                                c8 = 12355;
                                break;
                            case 'g':
                                cJaTog = 12366;
                                c8 = 0;
                                break;
                            case 'h':
                                cJaTog = 12402;
                                c8 = 0;
                                break;
                            case 'j':
                            case 'z':
                                cJaTog = 12376;
                                c8 = 0;
                                break;
                            case 'k':
                                cJaTog = 12365;
                                c8 = 0;
                                break;
                            case 'l':
                            case 'x':
                                cJaTog = 12355;
                                c8 = 0;
                                break;
                            case 'm':
                                cJaTog = 12415;
                                c8 = 0;
                                break;
                            case 'n':
                                cJaTog = 12395;
                                c8 = 0;
                                break;
                            case 'p':
                                cJaTog = 12404;
                                c8 = 0;
                                break;
                            case 'r':
                                cJaTog = 12426;
                                c8 = 0;
                                break;
                            case 's':
                                cJaTog = 12375;
                                c8 = 0;
                                break;
                            case 't':
                                int i6 = M.lc.ul[0];
                                if (i6 == 7235937 || i6 == 7698802) {
                                    cJaTog = 12390;
                                    c8 = 12355;
                                }
                                cJaTog = 12385;
                                c8 = 0;
                                break;
                            case 'v':
                                cJaTog = 12436;
                                c8 = 12355;
                                break;
                            case 'w':
                                cJaTog = 12358;
                                c8 = 12355;
                                break;
                            case 'y':
                                cJaTog = 12356;
                                c8 = 0;
                                break;
                        }
                        c5 = c8;
                    } else if (lowerCase != 'u') {
                        if (lowerCase == 'w') {
                            cJaTog = sb.charAt(i4) != 'x' ? (char) 0 : (char) 12430;
                        } else if (lowerCase != 23567) {
                            switch (lowerCase) {
                                case 'm':
                                case 'n':
                                    if (lowerCase == sb.charAt(i4)) {
                                        cJaTog = 12435;
                                    } else {
                                        c5 = 0;
                                        cJaTog = 0;
                                    }
                                    break;
                                case 'o':
                                    switch (sb.charAt(i4)) {
                                        case 'b':
                                            cJaTog = 12412;
                                            break;
                                        case 'c':
                                        case 'k':
                                            cJaTog = 12371;
                                            break;
                                        case 'd':
                                            cJaTog = 12393;
                                            break;
                                        case 'e':
                                        case 'i':
                                        case 'o':
                                        case 'q':
                                        case 'u':
                                        default:
                                            c5 = 0;
                                            cJaTog = 0;
                                            break;
                                        case 'f':
                                            c5 = 12361;
                                            cJaTog = 12405;
                                            break;
                                        case 'g':
                                            cJaTog = 12372;
                                            break;
                                        case 'h':
                                            cJaTog = 12411;
                                            break;
                                        case 'j':
                                            c5 = 12423;
                                            cJaTog = 12376;
                                            break;
                                        case 'l':
                                        case 'x':
                                            c5 = 0;
                                            cJaTog = 12361;
                                            break;
                                        case 'm':
                                            cJaTog = 12418;
                                            break;
                                        case 'n':
                                            cJaTog = 12398;
                                            break;
                                        case 'p':
                                            cJaTog = 12413;
                                            break;
                                        case 'r':
                                            cJaTog = 12429;
                                            break;
                                        case 's':
                                            cJaTog = 12381;
                                            break;
                                        case 't':
                                            c5 = 0;
                                            cJaTog = 12392;
                                            break;
                                        case 'v':
                                            c5 = 12361;
                                            cJaTog = 12436;
                                            break;
                                        case 'w':
                                            cJaTog = 12434;
                                            break;
                                        case 'y':
                                            cJaTog = 12424;
                                            break;
                                        case 'z':
                                            cJaTog = 12382;
                                            break;
                                    }
                                    break;
                                default:
                                    if (!M.lc.l(X.ain) && UR.abc(lowerCase) && lowerCase == sb.charAt(i4)) {
                                        cJaTog = 12387;
                                        c5 = lowerCase;
                                    } else {
                                        c5 = 0;
                                        cJaTog = 0;
                                    }
                                    break;
                            }
                        } else {
                            cJaTog = jaTog(sb.charAt(i4));
                        }
                        c5 = 0;
                    } else {
                        switch (sb.charAt(i4)) {
                            case 'b':
                                c9 = 12406;
                                c10 = 0;
                                break;
                            case 'c':
                            case 'k':
                                c9 = 12367;
                                c10 = 0;
                                break;
                            case 'd':
                                c9 = 12389;
                                c10 = 0;
                                break;
                            case 'e':
                            case 'i':
                            case 'o':
                            case 'q':
                            case 'u':
                            default:
                                c9 = 0;
                                c10 = 0;
                                break;
                            case 'f':
                            case 'h':
                                c9 = 12405;
                                c10 = 0;
                                break;
                            case 'g':
                                c9 = 12368;
                                c10 = 0;
                                break;
                            case 'j':
                                c9 = 12376;
                                c10 = 12421;
                                break;
                            case 'l':
                            case 'x':
                                c9 = 12357;
                                c10 = 0;
                                break;
                            case 'm':
                                c9 = 12416;
                                c10 = 0;
                                break;
                            case 'n':
                                c9 = 12396;
                                c10 = 0;
                                break;
                            case 'p':
                                c9 = 12407;
                                c10 = 0;
                                break;
                            case 'r':
                                c9 = 12427;
                                c10 = 0;
                                break;
                            case 's':
                                c9 = 12377;
                                c10 = 0;
                                break;
                            case 't':
                                int i7 = M.lc.ul[0];
                                if (i7 == 7235937) {
                                    c9 = 12392;
                                    c10 = 12442;
                                } else if (i7 != 7698802) {
                                    c9 = 12388;
                                    c10 = 0;
                                } else {
                                    c9 = 12392;
                                    c10 = 12357;
                                }
                                break;
                            case 'v':
                                c9 = 12436;
                                c10 = 0;
                                break;
                            case 'w':
                                c9 = 12358;
                                c10 = 0;
                                break;
                            case 'y':
                                c9 = 12422;
                                c10 = 0;
                                break;
                            case 'z':
                                c9 = 12378;
                                c10 = 0;
                                break;
                        }
                        cJaTog = c9;
                        c5 = c10;
                    }
                    if (cJaTog != 0) {
                        sb.setLength(i4);
                        sb.append(toKata(zUc, cJaTog));
                        if (c5 != 0) {
                            sb.append(toKata(zUc, c5));
                        }
                        z = true;
                    } else {
                        sb.append(lowerCase);
                    }
                }
            }
            z = true;
            if (length - i4 != 1) {
            }
        }
        if (z) {
            return;
        }
        sb.append(M.w.dc[0]);
    }

    private void jaIme(int i) {
        jaAdd(0, i);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:67:0x00de  */
    /* JADX WARN: Code duplicated, block: B:72:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:73:0x00f0  */
    static char jaTog(char c) {
        int i;
        if (c == 12430) {
            i = c + 1;
        } else if (c != 12431) {
            switch (c) {
                case 12353:
                case 12355:
                case 12359:
                case 12361:
                case 12363:
                case 12365:
                case 12367:
                case 12369:
                case 12371:
                case 12373:
                case 12375:
                case 12377:
                case 12379:
                case 12381:
                case 12383:
                case 12385:
                case 12387:
                case 12388:
                case 12390:
                case 12392:
                    i = c + 1;
                    break;
                case 12354:
                case 12356:
                case 12360:
                case 12362:
                case 12366:
                case 12368:
                case 12372:
                case 12374:
                case 12376:
                case 12378:
                case 12380:
                case 12382:
                case 12384:
                case 12386:
                case 12391:
                case 12393:
                    i = c - 1;
                    break;
                case 12357:
                    return (char) 12436;
                case 12358:
                    return (char) 12357;
                case 12364:
                    return (char) 12437;
                case 12370:
                    return (char) 12438;
                case 12389:
                    i = c - 2;
                    break;
                case 12492:
                    return (char) 12788;
                case 12512:
                    return (char) 12794;
                default:
                    switch (c) {
                        case 12399:
                        case 12400:
                        case 12402:
                        case 12403:
                        case 12405:
                        case 12406:
                        case 12408:
                        case 12409:
                        case 12411:
                        case 12412:
                            i = c + 1;
                            break;
                        case 12401:
                        case 12404:
                        case 12407:
                        case 12410:
                        case 12413:
                            i = c - 2;
                            break;
                        default:
                            switch (c) {
                                case 12419:
                                case 12421:
                                case 12423:
                                    i = c + 1;
                                    break;
                                case 12420:
                                case 12422:
                                case 12424:
                                    i = c - 1;
                                    break;
                                default:
                                    switch (c) {
                                        case 12436:
                                            return (char) 12358;
                                        case 12437:
                                            return (char) 12363;
                                        case 12438:
                                            return (char) 12369;
                                        default:
                                            switch (c) {
                                                case 12449:
                                                case 12451:
                                                case 12455:
                                                case 12457:
                                                case 12459:
                                                case 12461:
                                                case 12463:
                                                case 12465:
                                                case 12467:
                                                case 12469:
                                                case 12471:
                                                case 12473:
                                                case 12475:
                                                case 12477:
                                                case 12479:
                                                case 12481:
                                                case 12483:
                                                case 12484:
                                                case 12486:
                                                case 12488:
                                                    i = c + 1;
                                                    break;
                                                case 12450:
                                                case 12452:
                                                case 12456:
                                                case 12458:
                                                case 12462:
                                                case 12468:
                                                case 12470:
                                                case 12476:
                                                case 12478:
                                                case 12480:
                                                case 12482:
                                                case 12487:
                                                    i = c - 1;
                                                    break;
                                                case 12453:
                                                    return (char) 12454;
                                                case 12454:
                                                    return (char) 12532;
                                                case 12460:
                                                    return (char) 12533;
                                                case 12464:
                                                    return (char) 12784;
                                                case 12466:
                                                    return (char) 12534;
                                                case 12472:
                                                    return (char) 12785;
                                                case 12474:
                                                    return (char) 12786;
                                                case 12485:
                                                    i = c - 2;
                                                    break;
                                                case 12489:
                                                    return (char) 12787;
                                                default:
                                                    switch (c) {
                                                        case 12495:
                                                        case 12496:
                                                        case 12498:
                                                        case 12499:
                                                        case 12501:
                                                        case 12502:
                                                        case 12504:
                                                        case 12505:
                                                        case 12507:
                                                        case 12508:
                                                            i = c + 1;
                                                            break;
                                                        case 12497:
                                                            return (char) 12789;
                                                        case 12500:
                                                            return (char) 12790;
                                                        case 12503:
                                                            return (char) 12791;
                                                        case 12506:
                                                            return (char) 12792;
                                                        case 12509:
                                                            return (char) 12793;
                                                        default:
                                                            switch (c) {
                                                                case 12515:
                                                                case 12517:
                                                                case 12519:
                                                                    i = c + 1;
                                                                    break;
                                                                case 12516:
                                                                case 12518:
                                                                case 12520:
                                                                    i = c - 1;
                                                                    break;
                                                                case 12521:
                                                                    return (char) 12795;
                                                                case 12522:
                                                                    return (char) 12796;
                                                                case 12523:
                                                                    return (char) 12797;
                                                                case 12524:
                                                                    return (char) 12798;
                                                                case 12525:
                                                                    return (char) 12799;
                                                                case 12526:
                                                                    return (char) 12527;
                                                                case 12527:
                                                                    return (char) 12535;
                                                                case 12528:
                                                                    return (char) 12536;
                                                                case 12529:
                                                                    return (char) 12537;
                                                                case 12530:
                                                                    return (char) 12538;
                                                                default:
                                                                    switch (c) {
                                                                        case 12532:
                                                                            return (char) 12453;
                                                                        case 12533:
                                                                            return (char) 12459;
                                                                        case 12534:
                                                                            return (char) 12465;
                                                                        case 12535:
                                                                            return (char) 12526;
                                                                        case 12536:
                                                                            return (char) 12528;
                                                                        case 12537:
                                                                            return (char) 12529;
                                                                        case 12538:
                                                                            return (char) 12530;
                                                                        default:
                                                                            switch (c) {
                                                                                case 12784:
                                                                                    return (char) 12463;
                                                                                case 12785:
                                                                                    return (char) 12471;
                                                                                case 12786:
                                                                                    return (char) 12473;
                                                                                case 12787:
                                                                                    return (char) 12488;
                                                                                case 12788:
                                                                                    return (char) 12492;
                                                                                case 12789:
                                                                                    return (char) 12495;
                                                                                case 12790:
                                                                                    return (char) 12498;
                                                                                case 12791:
                                                                                    return (char) 12501;
                                                                                case 12792:
                                                                                    return (char) 12504;
                                                                                case 12793:
                                                                                    return (char) 12507;
                                                                                case 12794:
                                                                                    return (char) 12512;
                                                                                case 12795:
                                                                                    return (char) 12521;
                                                                                case 12796:
                                                                                    return (char) 12522;
                                                                                case 12797:
                                                                                    return (char) 12523;
                                                                                case 12798:
                                                                                    return (char) 12524;
                                                                                case 12799:
                                                                                    return (char) 12525;
                                                                                default:
                                                                                    return c;
                                                                            }
                                                                    }
                                                            }
                                                            break;
                                                    }
                                                    break;
                                            }
                                            break;
                                    }
                                    break;
                            }
                            break;
                    }
                    break;
            }
        } else {
            i = c - 1;
        }
        return (char) i;
    }

    static char toKata(boolean z, char c) {
        return z ? UR.h2k(c, 12449) : c;
    }

    public String jaIme() {
        W w = M.w;
        this.mTW.setLength(0);
        jaIme(0);
        jaMN();
        return this.mTW.toString();
    }

    public void jaK(StringBuilder sb, int i) {
        int length = this.mTW.length();
        sb.setLength(length);
        for (int i2 = 0; i2 < length; i2++) {
            sb.setCharAt(i2, UR.h2k(this.mTW.charAt(i2), i));
        }
    }

    /* JADX WARN: Code duplicated, block: B:68:0x0108 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:69:0x010a  */
    /* JADX WARN: Code duplicated, block: B:70:0x010d  */
    public void jaMN() {
        char c;
        StringBuilder sb = this.mTW;
        boolean zUc = M.k.uc();
        int length = sb.length();
        int i = 0;
        if (!M.lc.l(X.ain) || zUc) {
            if (M.lc.l(X.ain)) {
                zUc = !zUc;
            }
            while (i < length) {
                char cCharAt = sb.charAt(i);
                if (cCharAt == 'k' || cCharAt == 'p') {
                    if (zUc) {
                        c = 12484;
                    } else {
                        c = 12387;
                    }
                    sb.setCharAt(i, c);
                } else if (cCharAt == 'm' || cCharAt == 'n') {
                    sb.setCharAt(i, zUc ? (char) 12531 : (char) 12435);
                } else if (cCharAt == 's' || cCharAt == 't') {
                    if (zUc) {
                        c = 12484;
                    } else {
                        c = 12387;
                    }
                    sb.setCharAt(i, c);
                }
                i++;
            }
            return;
        }
        while (i < length) {
            char cCharAt2 = sb.charAt(i);
            if (cCharAt2 == 'h') {
                int i2 = i - 1;
                if (i2 >= 0) {
                    switch (sb.charAt(i2)) {
                        case 12452:
                        case 12461:
                        case 12462:
                        case 12471:
                        case 12472:
                        case 12481:
                        case 12482:
                        case 12491:
                        case 12498:
                        case 12499:
                        case 12500:
                        case 12511:
                        case 12522:
                        case 12528:
                            sb.setCharAt(i, (char) 12790);
                            break;
                        case 12453:
                        case 12455:
                        case 12457:
                        case 12459:
                        case 12460:
                        case 12469:
                        case 12470:
                        case 12479:
                        case 12480:
                        case 12483:
                        case 12490:
                        case 12495:
                        case 12496:
                        case 12497:
                        case 12510:
                        case 12515:
                        case 12516:
                        case 12517:
                        case 12519:
                        case 12521:
                        case 12526:
                        case 12527:
                        default:
                            sb.setCharAt(i, (char) 12789);
                            break;
                        case 12454:
                        case 12463:
                        case 12464:
                        case 12473:
                        case 12474:
                        case 12484:
                        case 12485:
                        case 12492:
                        case 12501:
                        case 12502:
                        case 12503:
                        case 12512:
                        case 12518:
                        case 12523:
                            sb.setCharAt(i, (char) 12791);
                            break;
                        case 12456:
                        case 12465:
                        case 12466:
                        case 12475:
                        case 12476:
                        case 12486:
                        case 12487:
                        case 12493:
                        case 12504:
                        case 12505:
                        case 12506:
                        case 12513:
                        case 12524:
                        case 12529:
                            sb.setCharAt(i, (char) 12792);
                            break;
                        case 12458:
                        case 12467:
                        case 12468:
                        case 12477:
                        case 12478:
                        case 12488:
                        case 12489:
                        case 12494:
                        case 12507:
                        case 12508:
                        case 12509:
                        case 12514:
                        case 12520:
                        case 12525:
                        case 12530:
                            sb.setCharAt(i, (char) 12793);
                            break;
                    }
                }
            } else if (cCharAt2 == 'k') {
                sb.setCharAt(i, (char) 12784);
            } else if (cCharAt2 == 'p') {
                sb.replace(i, i + 1, "ㇷ゚");
            } else if (cCharAt2 == 'w') {
                sb.setCharAt(i, (char) 12453);
            } else if (cCharAt2 == 'y') {
                sb.setCharAt(i, (char) 12451);
            } else if (cCharAt2 == 'm') {
                sb.setCharAt(i, (char) 12794);
            } else if (cCharAt2 != 'n') {
                switch (cCharAt2) {
                    case 'r':
                        int i3 = i - 1;
                        if (i3 >= 0) {
                            switch (sb.charAt(i3)) {
                                case 12452:
                                case 12461:
                                case 12462:
                                case 12471:
                                case 12472:
                                case 12481:
                                case 12482:
                                case 12491:
                                case 12498:
                                case 12499:
                                case 12500:
                                case 12511:
                                case 12522:
                                case 12528:
                                    sb.setCharAt(i, (char) 12796);
                                    break;
                                case 12453:
                                case 12455:
                                case 12457:
                                case 12459:
                                case 12460:
                                case 12469:
                                case 12470:
                                case 12479:
                                case 12480:
                                case 12483:
                                case 12490:
                                case 12495:
                                case 12496:
                                case 12497:
                                case 12510:
                                case 12515:
                                case 12516:
                                case 12517:
                                case 12519:
                                case 12521:
                                case 12526:
                                case 12527:
                                default:
                                    sb.setCharAt(i, (char) 12795);
                                    break;
                                case 12454:
                                case 12463:
                                case 12464:
                                case 12473:
                                case 12474:
                                case 12484:
                                case 12485:
                                case 12492:
                                case 12501:
                                case 12502:
                                case 12503:
                                case 12512:
                                case 12518:
                                case 12523:
                                    sb.setCharAt(i, (char) 12797);
                                    break;
                                case 12456:
                                case 12465:
                                case 12466:
                                case 12475:
                                case 12476:
                                case 12486:
                                case 12487:
                                case 12493:
                                case 12504:
                                case 12505:
                                case 12506:
                                case 12513:
                                case 12524:
                                case 12529:
                                    sb.setCharAt(i, (char) 12798);
                                    break;
                                case 12458:
                                case 12467:
                                case 12468:
                                case 12477:
                                case 12478:
                                case 12488:
                                case 12489:
                                case 12494:
                                case 12507:
                                case 12508:
                                case 12509:
                                case 12514:
                                case 12520:
                                case 12525:
                                case 12530:
                                    sb.setCharAt(i, (char) 12799);
                                    break;
                            }
                        } else {
                            break;
                        }
                        break;
                    case 's':
                        int i4 = i + 1;
                        if (i4 < length && sb.charAt(i4) == 'h') {
                            sb.replace(i, i4, "ㇲ");
                        } else {
                            sb.setCharAt(i, (char) 12785);
                        }
                        break;
                    case 't':
                        sb.setCharAt(i, (char) 12787);
                        break;
                }
            } else {
                sb.setCharAt(i, (char) 12788);
            }
            i++;
        }
    }
}
