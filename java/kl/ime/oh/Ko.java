package kl.ime.oh;

/* JADX INFO: loaded from: classes.dex */
public class Ko {
    static final char[] F = "ㄱㄲㄳㄴㄵㄶㄷㄹㄺㄻㄼㄽㄾㄿㅀㅁㅂㅄㅅㅆㅇㅈㅊㅋㅌㅍㅎ".toCharArray();
    static final char N1 = 769;
    static final char N2 = 770;
    static boolean cji;
    public static boolean h;
    static boolean nrg;

    private static char a2j(char c) {
        boolean zIr = UR.ir(c, 192, 255);
        int i = c;
        if (zIr) {
            i = c + 12400;
        }
        return (char) i;
    }

    static void a2j(StringBuilder sb, int i) {
        String string = sb.toString();
        sb.setLength(0);
        for (int i2 = 0; i2 < i; i2++) {
            sb.append(a2j(string.charAt(i2)));
        }
    }

    static void h2j(char c, StringBuilder sb) {
        if (!H.IsHangul(c)) {
            sb.append(c);
        }
        char c2 = (char) (c - 44032);
        sb.append(koI((c2 / 588) % 19));
        sb.append(koM((c2 / 28) % 21));
        int i = c2 % 28;
        if (i > 0) {
            char cKoF = koF(i);
            if (cKoF == 12594) {
                sb.append((char) 12593);
                sb.append((char) 12593);
                return;
            }
            if (cKoF == 12595) {
                sb.append((char) 12593);
                sb.append((char) 12613);
                return;
            }
            if (cKoF == 12597) {
                sb.append((char) 12596);
                sb.append((char) 12616);
                return;
            }
            if (cKoF == 12598) {
                sb.append((char) 12596);
                sb.append((char) 12622);
                return;
            }
            if (cKoF == 12612) {
                sb.append((char) 12610);
                sb.append((char) 12613);
                return;
            }
            if (cKoF == 12614) {
                sb.append((char) 12613);
                sb.append((char) 12613);
                return;
            }
            switch (cKoF) {
                case 12602:
                    sb.append((char) 12601);
                    sb.append((char) 12593);
                    break;
                case 12603:
                    sb.append((char) 12601);
                    sb.append((char) 12609);
                    break;
                case 12604:
                    sb.append((char) 12601);
                    sb.append((char) 12610);
                    break;
                case 12605:
                    sb.append((char) 12601);
                    sb.append((char) 12613);
                    break;
                case 12606:
                    sb.append((char) 12601);
                    sb.append((char) 12620);
                    break;
                case 12607:
                    sb.append((char) 12601);
                    sb.append((char) 12621);
                    break;
                case 12608:
                    sb.append((char) 12601);
                    sb.append((char) 12622);
                    break;
                default:
                    sb.append(cKoF);
                    break;
            }
        }
    }

    public static CharSequence ime(StringBuilder sb, int i) {
        StringBuilder sbKoIme1 = koIme1(sb, i);
        return koIme2(sbKoIme1, sbKoIme1.length());
    }

    private static int isKoF(char c) {
        int[] iArr = {1, 2, 3, 4, 5, 6, 7, -1, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, -1, 18, 19, 20, 21, 22, -1, 23, 24, 25, 26, 27};
        if (UR.ir(c, 12593, 12622)) {
            return iArr[c - 12593];
        }
        return -1;
    }

    private static int isKoI(char c) {
        int[] iArr = {0, 1, -1, 2, -1, -1, 3, 4, 5, -1, -1, -1, -1, -1, -1, -1, 6, 7, 8, -1, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18};
        if (UR.ir(c, 12593, 12622)) {
            return iArr[c - 12593];
        }
        if (UR.ir(c, 4352, 4370)) {
            return c - 4352;
        }
        return -1;
    }

    private static int isKoM(char c) {
        int[] iArr = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20};
        if (UR.ir(c, 12623, 12643)) {
            return iArr[c - 12623];
        }
        return -1;
    }

    private static String ko2A(String str) {
        int length = str.length();
        if (length == 0) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < length; i++) {
            ko2A(str.charAt(i), sb);
        }
        return sb.toString();
    }

    private static void ko2A(char c, StringBuilder sb) {
        if (UR.ko(c)) {
            sb.append(koB(c));
            return;
        }
        if (H.IsHangul(c)) {
            char c2 = (char) (c - 44032);
            sb.append(koB(koI((c2 / 588) % 19)));
            sb.append(koB(koM((c2 / 28) % 21)));
            int i = c2 % 28;
            if (i > 0) {
                sb.append(koB(koF(i)));
            }
        }
    }

    private static char koB(char c) {
        return (char) (c - 12400);
    }

    private static String koDC(char c) {
        if (c == 194) {
            return "ÁÁ";
        }
        if (c == 195) {
            return "ÁÕ";
        }
        if (c == 197) {
            return "ÄØ";
        }
        if (c == 198) {
            return "ÄÞ";
        }
        if (c == 212) {
            return "ÒÕ";
        }
        if (c == 214) {
            return "ÕÕ";
        }
        switch (c) {
            case 202:
                return "ÉÁ";
            case 203:
                return "ÉÑ";
            case 204:
                return "ÉÒ";
            case 205:
                return "ÉÕ";
            case 206:
                return "ÉÜ";
            case 207:
                return "ÉÝ";
            case 208:
                return "ÉÞ";
            default:
                return null;
        }
    }

    private static char koF(int i) {
        return F[i - 1];
    }

    private static char koI(int i) {
        return "ㄱㄲㄴㄷㄸㄹㅁㅂㅃㅅㅆㅇㅈㅉㅊㅋㅌㅍㅎ".charAt(i);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:101:0x0131  */
    /* JADX WARN: Code duplicated, block: B:109:0x0145  */
    /* JADX WARN: Code duplicated, block: B:110:0x0149  */
    /* JADX WARN: Code duplicated, block: B:114:0x0153  */
    /* JADX WARN: Code duplicated, block: B:115:0x0157  */
    /* JADX WARN: Code duplicated, block: B:149:0x01b3  */
    /* JADX WARN: Code duplicated, block: B:150:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:188:0x0211  */
    /* JADX WARN: Code duplicated, block: B:195:0x0222  */
    /* JADX WARN: Code duplicated, block: B:196:0x0226  */
    /* JADX WARN: Code duplicated, block: B:200:0x022f  */
    /* JADX WARN: Code duplicated, block: B:201:0x0233  */
    /* JADX WARN: Code duplicated, block: B:203:0x023b  */
    /* JADX WARN: Code duplicated, block: B:226:0x026a  */
    /* JADX WARN: Code duplicated, block: B:230:0x0277  */
    /* JADX WARN: Code duplicated, block: B:232:0x027d  */
    /* JADX WARN: Code duplicated, block: B:234:0x0287  */
    /* JADX WARN: Code duplicated, block: B:260:0x02c6  */
    /* JADX WARN: Code duplicated, block: B:261:0x02c9  */
    /* JADX WARN: Code duplicated, block: B:265:0x02d0  */
    /* JADX WARN: Code duplicated, block: B:58:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:59:0x00ce  */
    /* JADX WARN: Code duplicated, block: B:64:0x00da  */
    /* JADX WARN: Code duplicated, block: B:91:0x0113  */
    /* JADX WARN: Code duplicated, block: B:92:0x0117  */
    private static StringBuilder koIme1(StringBuilder sb, int i) {
        int length = i;
        while (length > 1) {
            int i2 = length - 2;
            char cCharAt = sb.charAt(i2);
            char cCharAt2 = sb.charAt(length - 1);
            if (length > 2) {
                int i3 = length - 3;
                int iIsKoI = isKoI(sb.charAt(i3));
                int iIsKoM = isKoM(cCharAt);
                int iIsKoF = isKoF(cCharAt2);
                if (iIsKoI != -1 && iIsKoM != -1 && iIsKoF != -1) {
                    sb.replace(i3, length, Character.toString((char) ((iIsKoI * 588) + (iIsKoM * 28) + iIsKoF + 44032)));
                    length = sb.length();
                }
            }
            int iIsKoI2 = isKoI(cCharAt);
            int iIsKoM2 = isKoM(cCharAt2);
            char c = (iIsKoI2 == -1 || iIsKoM2 == -1) ? (char) 0 : (char) ((iIsKoI2 * 588) + (iIsKoM2 * 28) + 44032);
            if (c == 0) {
                if (cCharAt != 12593) {
                    if (cCharAt != 12594) {
                        if (cCharAt != 12596) {
                            if (cCharAt == 12634) {
                                if (cCharAt2 != 12627 || cCharAt2 == 12643) {
                                    c = 12633;
                                }
                            } else if (cCharAt == 12639) {
                                if (cCharAt2 != 769 || cCharAt2 == 770 || cCharAt2 == 12643) {
                                    c = 12638;
                                }
                            } else if (cCharAt != 12641) {
                                if (cCharAt != 12643) {
                                    if (cCharAt != 12685) {
                                        if (cCharAt != 12631) {
                                            if (cCharAt != 12632) {
                                                if (cCharAt != 12636) {
                                                    if (cCharAt != 12637) {
                                                        switch (cCharAt) {
                                                            case 12599:
                                                                if (cCharAt2 == 769) {
                                                                    c = 12600;
                                                                } else if (cCharAt2 == 770) {
                                                                    c = 12620;
                                                                }
                                                                break;
                                                            case 12600:
                                                                if (cCharAt2 == 769) {
                                                                    cCharAt = 12599;
                                                                } else if (cCharAt2 != 770) {
                                                                    cCharAt = c;
                                                                }
                                                                c = cCharAt;
                                                                break;
                                                            case 12601:
                                                                if (cCharAt2 != 769 && cCharAt2 != 770) {
                                                                    if (cCharAt2 == 12593) {
                                                                        cCharAt = 12602;
                                                                    } else if (cCharAt2 == 12613) {
                                                                        cCharAt = 12605;
                                                                    } else if (cCharAt2 == 12609) {
                                                                        cCharAt = 12603;
                                                                    } else if (cCharAt2 != 12610) {
                                                                        switch (cCharAt2) {
                                                                            case 12620:
                                                                                cCharAt = 12606;
                                                                                break;
                                                                            case 12621:
                                                                                cCharAt = 12607;
                                                                                break;
                                                                            case 12622:
                                                                                cCharAt = 12608;
                                                                                break;
                                                                            default:
                                                                                cCharAt = c;
                                                                                break;
                                                                        }
                                                                    } else {
                                                                        cCharAt = 12604;
                                                                    }
                                                                }
                                                                c = cCharAt;
                                                                break;
                                                            default:
                                                                switch (cCharAt) {
                                                                    case 12609:
                                                                        if (cCharAt2 == 769) {
                                                                            c = 12611;
                                                                        } else if (cCharAt2 == 770) {
                                                                            c = 12610;
                                                                        }
                                                                        break;
                                                                    case 12610:
                                                                        if (cCharAt2 == 769) {
                                                                            c = 12611;
                                                                        } else if (cCharAt2 == 770) {
                                                                            c = 12621;
                                                                        } else if (cCharAt2 == 12613) {
                                                                            c = 12612;
                                                                        }
                                                                        break;
                                                                    case 12611:
                                                                        if (cCharAt2 == 769) {
                                                                            c = 12610;
                                                                        } else if (cCharAt2 == 770) {
                                                                            c = 12621;
                                                                        }
                                                                        break;
                                                                    default:
                                                                        switch (cCharAt) {
                                                                            case 12613:
                                                                                if (cCharAt2 != 769) {
                                                                                    if (cCharAt2 == 770) {
                                                                                        c = 12616;
                                                                                    } else if (cCharAt2 == 12613 && M.k.mt.b != 1 && length >= 3 && -1 != isKoM(sb.charAt(length - 3))) {
                                                                                    }
                                                                                }
                                                                                c = 12614;
                                                                                break;
                                                                            case 12614:
                                                                                if (cCharAt2 == 769) {
                                                                                    c = 12613;
                                                                                } else if (cCharAt2 == 770) {
                                                                                    c = 12617;
                                                                                }
                                                                                break;
                                                                            case 12615:
                                                                                if (cCharAt2 != 769) {
                                                                                    cCharAt = cCharAt2 != 770 ? c : (char) 12622;
                                                                                }
                                                                                c = cCharAt;
                                                                                break;
                                                                            case 12616:
                                                                                if (cCharAt2 == 769) {
                                                                                    c = 12617;
                                                                                } else if (cCharAt2 == 770) {
                                                                                    c = 12618;
                                                                                }
                                                                                break;
                                                                            case 12617:
                                                                                if (cCharAt2 == 769) {
                                                                                    c = 12616;
                                                                                } else if (cCharAt2 == 770) {
                                                                                    c = 12614;
                                                                                }
                                                                                break;
                                                                            case 12618:
                                                                                if (cCharAt2 == 769) {
                                                                                    c = 12617;
                                                                                } else if (cCharAt2 == 770) {
                                                                                    c = 12613;
                                                                                }
                                                                                break;
                                                                            case 12619:
                                                                                if (cCharAt2 == 769) {
                                                                                    c = 12594;
                                                                                } else if (cCharAt2 == 770) {
                                                                                    c = 12593;
                                                                                }
                                                                                break;
                                                                            case 12620:
                                                                                if (cCharAt2 != 769) {
                                                                                    cCharAt = cCharAt2 != 770 ? c : (char) 12596;
                                                                                }
                                                                                c = cCharAt;
                                                                                break;
                                                                            case 12621:
                                                                                if (cCharAt2 == 769) {
                                                                                    c = 12611;
                                                                                } else if (cCharAt2 == 770) {
                                                                                    c = 12609;
                                                                                }
                                                                                break;
                                                                            case 12622:
                                                                                if (cCharAt2 != 769) {
                                                                                    cCharAt = cCharAt2 != 770 ? c : (char) 12615;
                                                                                }
                                                                                c = cCharAt;
                                                                                break;
                                                                            case 12623:
                                                                                if (cCharAt2 != 769 && cCharAt2 != 770) {
                                                                                    if (cCharAt2 != 12643) {
                                                                                        if (cCharAt2 != 12685) {
                                                                                            switch (cCharAt2) {
                                                                                                case 12623:
                                                                                                    c = nrg ? (char) 12627 : (char) 12625;
                                                                                                    break;
                                                                                                case 12624:
                                                                                                    c = nrg ? (char) 12628 : (char) 12626;
                                                                                                    break;
                                                                                                case 12625:
                                                                                                    if (nrg) {
                                                                                                        c = 12629;
                                                                                                    }
                                                                                                    break;
                                                                                                case 12626:
                                                                                                    if (nrg) {
                                                                                                        c = 12630;
                                                                                                    }
                                                                                                    break;
                                                                                            }
                                                                                        } else {
                                                                                            c = 12625;
                                                                                            break;
                                                                                        }
                                                                                    } else {
                                                                                        c = 12624;
                                                                                        break;
                                                                                    }
                                                                                } else {
                                                                                    c = 12625;
                                                                                    break;
                                                                                }
                                                                                break;
                                                                            case 12624:
                                                                                if (cCharAt2 == 769 || cCharAt2 == 770 || cCharAt2 == 12624) {
                                                                                    c = 12626;
                                                                                }
                                                                                break;
                                                                            case 12625:
                                                                                if (cCharAt2 == 769 || cCharAt2 == 770 || cCharAt2 == 12643) {
                                                                                    c = 12626;
                                                                                }
                                                                                break;
                                                                            default:
                                                                                switch (cCharAt) {
                                                                                    case 12627:
                                                                                        if (cCharAt2 == 769 || cCharAt2 == 770 || cCharAt2 == 12627) {
                                                                                            c = 12629;
                                                                                        } else if (cCharAt2 == 12628) {
                                                                                            c = 12630;
                                                                                        } else if (cCharAt2 == 12643) {
                                                                                            c = 12628;
                                                                                        }
                                                                                        break;
                                                                                    case 12628:
                                                                                        if (cCharAt2 == 769 || cCharAt2 == 770 || cCharAt2 == 12628) {
                                                                                            c = 12630;
                                                                                        }
                                                                                        break;
                                                                                    case 12629:
                                                                                        if (cCharAt2 == 769 || cCharAt2 == 770 || cCharAt2 == 12643) {
                                                                                            c = 12630;
                                                                                        }
                                                                                        break;
                                                                                }
                                                                                break;
                                                                        }
                                                                        break;
                                                                }
                                                                break;
                                                        }
                                                    } else if (cCharAt2 != 769) {
                                                        c = 12638;
                                                    } else {
                                                        c = 12638;
                                                    }
                                                } else if (cCharAt2 == 770 || cCharAt2 == 12636) {
                                                    if (!M.l.koF()) {
                                                        c = 12640;
                                                    }
                                                } else if (cCharAt2 == 12643) {
                                                    c = 12639;
                                                } else if (cCharAt2 != 12685) {
                                                    switch (cCharAt2) {
                                                        case 12626:
                                                            if (nrg) {
                                                                c = 12638;
                                                            }
                                                            break;
                                                        case 12627:
                                                            c = 12637;
                                                            break;
                                                        case 12628:
                                                            c = 12638;
                                                            break;
                                                    }
                                                } else if (!M.l.koF()) {
                                                    c = 12640;
                                                }
                                            } else if (cCharAt2 != 12627) {
                                                c = 12633;
                                            } else {
                                                c = 12633;
                                            }
                                        } else if (cCharAt2 == 769 || cCharAt2 == 770) {
                                            c = 12635;
                                        } else if (cCharAt2 == 12623) {
                                            c = 12632;
                                        } else if (cCharAt2 == 12624) {
                                            c = 12633;
                                        } else if (cCharAt2 != 12643) {
                                            switch (cCharAt2) {
                                                case 12631:
                                                    if (nrg) {
                                                        c = 12636;
                                                    } else if (!M.l.koF()) {
                                                        c = 12635;
                                                    }
                                                    break;
                                                case 12632:
                                                    if (nrg) {
                                                        c = 12637;
                                                    }
                                                    break;
                                                case 12633:
                                                    if (nrg) {
                                                        c = 12638;
                                                    }
                                                    break;
                                                case 12634:
                                                    if (nrg) {
                                                        c = 12639;
                                                    }
                                                    break;
                                                case 12635:
                                                    if (nrg) {
                                                        c = 12640;
                                                    }
                                                    break;
                                            }
                                        } else {
                                            c = 12634;
                                        }
                                    } else if (cCharAt2 == 12627) {
                                        c = 12629;
                                    } else if (cCharAt2 == 12628) {
                                        c = 12630;
                                    } else if (cCharAt2 != 12631) {
                                        switch (cCharAt2) {
                                            case 12641:
                                                c = 12631;
                                                break;
                                            case 12642:
                                                c = 12634;
                                                break;
                                            case 12643:
                                                c = 12627;
                                                break;
                                        }
                                    } else {
                                        c = 12635;
                                    }
                                } else if (cCharAt2 == 769 || cCharAt2 == 770 || cCharAt2 == 12627) {
                                    c = 12624;
                                } else if (cCharAt2 == 12629) {
                                    c = 12626;
                                } else if (cCharAt2 == 12685) {
                                    c = 12623;
                                }
                            } else if (cCharAt2 == 769 || cCharAt2 == 770) {
                                c = 12642;
                            } else if (cCharAt2 == 12627) {
                                c = 12639;
                            } else if (cCharAt2 == 12643) {
                                c = 12642;
                            } else if (cCharAt2 == 12685) {
                                c = 12636;
                            } else if (cCharAt2 == 12629) {
                                c = 12637;
                            } else if (cCharAt2 == 12630) {
                                c = 12638;
                            }
                        } else if (cCharAt2 == 769) {
                            c = 12600;
                        } else if (cCharAt2 == 770) {
                            c = 12599;
                        } else if (cCharAt2 == 12616) {
                            c = 12597;
                        } else if (cCharAt2 == 12622) {
                            c = 12598;
                        }
                    } else if (cCharAt2 == 769) {
                        c = 12593;
                    } else if (cCharAt2 == 770) {
                        c = 12619;
                    }
                } else if (cCharAt2 == 769) {
                    c = 12594;
                } else if (cCharAt2 == 770) {
                    c = 12619;
                } else if (cCharAt2 != 12593) {
                    if (cCharAt2 == 12613) {
                        c = 12595;
                    }
                } else if (length >= 3 && -1 != isKoM(sb.charAt(length - 3))) {
                    c = 12594;
                }
            }
            if (c != 0) {
                sb.replace(i2, length, Character.toString(c));
                length = sb.length();
            } else {
                length--;
            }
        }
        return sb;
    }

    /* JADX WARN: Code duplicated, block: B:129:0x018a  */
    /* JADX WARN: Code duplicated, block: B:49:0x009c  */
    /* JADX WARN: Code duplicated, block: B:53:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:62:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:68:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:78:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:82:0x0100  */
    /* JADX WARN: Code duplicated, block: B:89:0x0114  */
    /* JADX WARN: Code duplicated, block: B:93:0x0124  */
    private static CharSequence koIme2(StringBuilder sb, int i) {
        while (i > 1) {
            int i2 = i - 2;
            char cCharAt = sb.charAt(i2);
            char cCharAt2 = sb.charAt(i - 1);
            char c = 0;
            if (cCharAt != 4352) {
                if (cCharAt != 4355) {
                    if (cCharAt != 4359) {
                        if (cCharAt != 4361) {
                            if (cCharAt != 4364) {
                                if (cCharAt != 12593) {
                                    if (cCharAt != 12599) {
                                        if (cCharAt != 12610) {
                                            if (cCharAt != 12613) {
                                                if (cCharAt != 12615) {
                                                    if (cCharAt == 12616) {
                                                        if (cCharAt2 != 12616) {
                                                            if (UR.ir(cCharAt2, 51088, 51675)) {
                                                                c = (char) (cCharAt2 + 588);
                                                            }
                                                        } else if (cji) {
                                                            c = 12618;
                                                        } else if (M.k.mt.b != 1) {
                                                            c = 12617;
                                                        }
                                                    }
                                                } else if (cCharAt2 == 12615 && cji) {
                                                    c = 12609;
                                                }
                                            } else if (cCharAt2 != 12613) {
                                                if (UR.ir(cCharAt2, 49324, 49911)) {
                                                    c = (char) (cCharAt2 + 588);
                                                }
                                            } else if (cji) {
                                                c = 12622;
                                            } else if (M.k.mt.b != 1) {
                                                c = 12614;
                                            }
                                        } else if (cCharAt2 != 12610) {
                                            if (cCharAt2 != 12611) {
                                                if (cCharAt2 != 12621) {
                                                    if (UR.ir(cCharAt2, 48148, 48735)) {
                                                        c = (char) (cCharAt2 + 588);
                                                    }
                                                } else if (cji) {
                                                    c = 12611;
                                                }
                                            } else if (cji) {
                                                c = 12610;
                                            }
                                        } else if (cji) {
                                            c = 12621;
                                        } else if (M.k.mt.b != 1) {
                                            c = 12611;
                                        }
                                    } else if (cCharAt2 != 12599) {
                                        if (UR.ir(cCharAt2, 45796, 46383)) {
                                            c = (char) (cCharAt2 + 588);
                                        }
                                    } else if (cji) {
                                        c = 12620;
                                    } else if (M.k.mt.b != 1) {
                                        c = 12600;
                                    }
                                } else if (cCharAt2 != 12593) {
                                    if (UR.ir(cCharAt2, 44032, 44619)) {
                                        c = (char) (cCharAt2 + 588);
                                    }
                                } else if (cji) {
                                    c = 12619;
                                } else if (M.k.mt.b != 1) {
                                    c = 12594;
                                }
                            } else if (cCharAt2 == 4364) {
                                c = 12617;
                            } else if (UR.ir(cCharAt2, 51088, 51675)) {
                                c = (char) (cCharAt2 + 588);
                            }
                        } else if (cCharAt2 != 4361) {
                            if (UR.ir(cCharAt2, 49324, 49911)) {
                                c = (char) (cCharAt2 + 588);
                            }
                        } else if (cji) {
                            c = 12622;
                        } else {
                            c = 12614;
                        }
                    } else if (cCharAt2 != 4359) {
                        if (UR.ir(cCharAt2, 48148, 48735)) {
                            c = (char) (cCharAt2 + 588);
                        }
                    } else if (cji) {
                        c = 12621;
                    } else if (M.k.mt.b != 1) {
                        c = 12611;
                    }
                } else if (cCharAt2 != 4355) {
                    if (UR.ir(cCharAt2, 45796, 46383)) {
                        c = (char) (cCharAt2 + 588);
                    }
                } else if (cji) {
                    c = 12620;
                } else if (M.k.mt.b != 1) {
                    c = 12600;
                }
            } else if (cCharAt2 != 4352) {
                if (UR.ir(cCharAt2, 44032, 44619)) {
                    c = (char) (cCharAt2 + 588);
                }
            } else if (cji) {
                c = 12619;
            } else if (M.k.mt.b != 1) {
                c = 12594;
            }
            if (c != 0) {
                sb.replace(i2, i, Character.toString(c));
                i = sb.length();
            } else {
                i--;
            }
        }
        return sb;
    }

    private static char koM(int i) {
        return "ㅏㅐㅑㅒㅓㅔㅕㅖㅗㅘㅙㅚㅛㅜㅝㅞㅟㅠㅡㅢㅣ".charAt(i);
    }

    public static String[] kogs(String str) {
        int length;
        String strKo2A = ko2A(str);
        if (strKo2A == null || (length = strKo2A.length()) == 0) {
            return null;
        }
        int i = length - 1;
        String strKoDC = koDC(strKo2A.charAt(i));
        String[] strArr = new String[strKoDC == null ? 1 : 2];
        strArr[0] = strKo2A;
        if (strKoDC != null) {
            strArr[1] = strKo2A.substring(0, i) + strKoDC;
        }
        return strArr;
    }
}
