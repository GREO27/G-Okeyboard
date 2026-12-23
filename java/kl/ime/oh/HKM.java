package kl.ime.oh;

/* JADX INFO: loaded from: classes.dex */
public class HKM {
    public static char[] cy2a = {'a', 'b', 'v', 'g', 'd', 'e', 231, 'z', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'r', 's', 't', 'u', 'f', 'x', 'c', 'h', 'w', 254, 253, 'y', 255, 233, 240, 'q', 232, 235, 245, 225, 234, 230, 238, 239, 237, 228, 241, 244, 229, 236, 251, 224};
    private static final char[][] map = {new char[]{1092, 1072, 1377, 945, 3944, 1575, 1570, 11591, 11592, 'u', 1100, 44003, 0, 4145, 4119, 6677, 5888, 'a', 1513, 3461, 3521, 12609}, new char[]{1080, 1073, 1378, 946, 3926, 1576, 1662, 11569, 11570, 231, 1092, 43979, 0, 4120, 4125, 6661, 5898, 'b', 1504, 3510, 3511, 12640}, new char[]{1089, 1094, 1409, 968, 3909, 1670, 1589, 11611, 11614, 'v', 1098, 43971, 43997, 4097, 4099, 6668, 5893, 'c', 1489, 3488, 3489, 12618}, new char[]{1074, 1076, 1380, 948, 3921, 1583, 1590, 11575, 11576, 'e', 1072, 43985, 44013, 4141, 4142, 6665, 5895, 's', 1490, 3497, 3498, 12615}, new char[]{1091, 1077, 1381, 949, 3962, 1593, 1594, 11579, 11607, 287, 1077, 44005, 0, 4116, 4131, 6681, 5906, 'f', 1511, 3473, 3486, 12599}, new char[]{1072, 1092, 1414, 966, 3908, 1601, 1571, 11580, 11616, 'a', 1086, 44004, 43983, 4153, 4154, 6658, 5897, 't', 1499, 3526, 3491, 12601}, new char[]{1087, 1075, 1379, 947, 3906, 1890, 1711, 11571, 11572, 252, 1078, 43982, 44008, 4157, 4175, 6657, 5892, 'd', 1506, 3484, 3485, 12622}, new char[]{1088, 1095, 1392, 951, 3943, 1569, 1581, 11584, 11585, 't', 1075, 43972, 43984, 4151, 4150, 6678, 5905, 'h', 1497, 3524, 3492, 12631}, new char[]{1096, 1080, 1387, 953, 3954, 1609, 1745, 11593, 11600, 'n', 1089, 43986, 43992, 4100, 4173, 6679, 5889, 'u', 1503, 3465, 3466, 12625}, new char[]{1086, 1081, 1397, 958, 3911, 1580, 1573, 11594, 11595, 'k', 1090, 43988, 43998, 4156, 4146, 6669, 5905, 'n', 1495, 3490, 3493, 12627}, new char[]{1083, 1082, 1391, 954, 3904, 1603, 1708, 11581, 11583, 'm', 1085, 43968, 43976, 4143, 4107, 6656, 5891, 'e', 1500, 3482, 3483, 12623}, new char[]{1076, 1083, 1388, 955, 3939, 1604, 1616, 11597, 11582, 'l', 1074, 43975, 43978, 4144, 4109, 6674, 5902, 'i', 1498, 3517, 3525, 12643}, new char[]{1100, 1084, 1396, 956, 3928, 1605, 1574, 11598, UR.nbsp, 's', 1087, 43969, 44001, 4140, 4139, 6662, 5899, 'm', 1510, 3512, 3513, 12641}, new char[]{1090, 1085, 1398, 957, 3923, 1606, 1725, 11599, 11601, 'z', 1093, 43970, 43996, 4106, 4098, 6666, 5896, 'k', 1502, 3505, 3499, 12636}, new char[]{1097, 1086, 1413, 959, 3964, 1607, 1577, 11588, 11586, 'h', 1076, 43991, 43993, 4126, 4105, 6682, 5907, 'y', 1501, 3476, 3476, 12624}, new char[]{1079, 1087, 1402, 960, 3924, 1662, 1617, 11587, 11602, 'p', 1079, 43990, 43987, 4101, 4111, 6660, 5897, 'o', 1508, 3508, 3509, 12628}, new char[]{1081, 1103, 1412, ';', 3940, 1602, 1618, 11568, 11574, 'f', 1099, 44007, 43995, 4102, 4135, 6659, 5908, 'q', '/', 3503, 3504, 12610}, new char[]{1082, 1088, 1408, 961, 3938, 1585, 1579, 11604, 11605, 305, 1080, 44012, 8377, 4121, 4174, 6673, 5901, 'p', 1512, 3515, 3469, 12593}, new char[]{1099, 1089, 1405, 963, 3942, 1587, 1588, 11609, 11610, 'i', 1103, 44006, 0, 4155, 4158, 6676, 5904, 'r', 1491, 3523, 3522, 12596}, new char[]{1077, 1090, 1407, 964, 3919, 1578, 1591, 11612, 11615, 'o', 1096, 43980, 44000, 4129, 4132, 6664, 5894, 'g', 1488, 3495, 3496, 12613}, new char[]{1075, 1091, 1410, 952, 3956, 1608, 1615, 11603, 11596, 'r', 1082, 43981, 43977, 4096, 4133, 6680, 5890, 'l', 1493, 3467, 3459, 12629}, new char[]{1084, 1074, 1406, 969, 3936, 1743, 1572, 11606, 11608, 'c', 1101, 43973, 43999, 4124, 4128, 6675, 5898, 'v', 1492, 3520, 3507, 12621}, new char[]{1094, 1096, 1400, 962, 3933, 1608, 1696, 11619, 11621, 'g', 1091, 44009, UR.zwnj, 4112, 4123, 6667, 5903, 'w', '\'', 3501, 3502, 12616}, new char[]{1095, 1093, 1394, 967, 3929, 1588, 1688, 11589, 11590, 246, 1081, 44010, UR.zwj, 4113, 4108, 6671, 5893, 'x', 1505, 3500, 3500, 12620}, new char[]{1085, 1099, 1384, 965, 3937, 1610, 1592, 11618, 11613, 'd', 1097, 43989, 43994, 4117, 4172, 6672, 5900, 'j', 1496, 3514, 3458, 12635}, new char[]{1103, 1079, 1382, 950, 3935, 1586, 1584, 11617, 11631, 'j', 1102, 44012, 44011, 4118, 4103, 6683, 5904, 'z', 1494, 3487, 3487, 12619}};

    public static char cy2a(char c) {
        if (UR.ir(c, 1040, 1071)) {
            return Character.toUpperCase(cy2a[c - 1040]);
        }
        if (UR.ir(c, 1024, 1039)) {
            return Character.toUpperCase(cy2a[c - 992]);
        }
        return UR.ir(c, 1072, 1119) ? cy2a[c - 1072] : c;
    }

    public static int decode(int i, int i2) {
        if (M.lc.ncmd) {
            return decode1(i, i2);
        }
        int lowerCase = Character.toLowerCase(i);
        boolean z = lowerCase != i;
        int iDecode1 = decode1(lowerCase, i2);
        return z ? Character.toUpperCase(iDecode1) : iDecode1;
    }

    public static int decode1(int i, int i2) {
        switch (i2) {
            case X.pa /* 24944 */:
                return enc1(i, 2560);
            case X.ta /* 24948 */:
                return enc1(i, 2944);
            case X.te /* 25972 */:
            case X.ggo /* 7300967 */:
                return enc1(i, 3072);
            case X.si /* 26995 */:
                return enc1(i, 3456);
            case X.yi /* 27001 */:
                return enc1yi(i);
            case X.ck /* 27491 */:
                return enc1(i, 5024);
            case X.uk /* 27509 */:
                return enc1uk(i);
            case X.el /* 27749 */:
            case X.grc /* 6517351 */:
            case X.cpg /* 6778979 */:
            case X.pnt /* 7630448 */:
                return ela1(i);
            case X.ml /* 27757 */:
                return enc1(i, 3328);
            case X.mm /* 28013 */:
                return enc1(i, 43968);
            case X.bn /* 28258 */:
            case X.bp /* 28770 */:
            case X.as /* 29537 */:
                return enc1(i, 2432);
            case X.kn /* 28267 */:
                return enc1(i, 3200);
            case X.lo /* 28524 */:
                return enc1(i, 3712);
            case X.ro /* 28530 */:
                return en1ro(i);
            case X.yo /* 28537 */:
                return enc1yo(i);
            case X.or /* 29295 */:
                return enc1(i, 2816);
            case X.gu /* 30055 */:
                return encgu1(i);
            case X.dv /* 30308 */:
                return enc1(i, 1920);
            case X.jw /* 30570 */:
                if (i == 203) {
                    return 1890;
                }
                return enc1(i, 1569, 64);
            case X.hy /* 31080 */:
                return enchy1(i);
            case X.my /* 31085 */:
            case X.csh /* 6845283 */:
            case X.shn /* 7235699 */:
            case X.pwo /* 7305072 */:
            case X.mnw /* 7827053 */:
            case X.sga /* 7828331 */:
                return enc1(i, 4096);
            case X.az /* 31329 */:
                return enc1az(i);
            case X.jv2 /* 3307114 */:
                return enc1(i, 43392);
            case X.lis /* 7563628 */:
                return enc1(i, 42192);
            default:
                if (M.lc.cyr()) {
                    return enc1ru(i);
                }
                if (M.l.am1) {
                    return enc1gz(i);
                }
                if (M.lc.dvn()) {
                    return M.l.trl ? i : enc1(i, 2304);
                }
                if (M.l.ar) {
                    return enc1(i, 1569, 64);
                }
                if (i == 175) {
                    return 713;
                }
                return i;
        }
    }

    public static int ela(int i) {
        if (i == 181) {
            return 109;
        }
        if (i == 912) {
            return 238;
        }
        switch (i) {
            case 940:
                return 225;
            case 941:
                return 233;
            case 942:
                return 7717;
            case 943:
                return 237;
            default:
                switch (i) {
                    case 945:
                        return 97;
                    case 946:
                        return 98;
                    case 947:
                        return 103;
                    case 948:
                        return 100;
                    case 949:
                        return 101;
                    case 950:
                        return 122;
                    case 951:
                        return 104;
                    case 952:
                        return 119;
                    case 953:
                        return 105;
                    case 954:
                        return 99;
                    case 955:
                        return 108;
                    case 956:
                        return 109;
                    case 957:
                        return 110;
                    case 958:
                        return 120;
                    case 959:
                        return 111;
                    case 960:
                        return 112;
                    case 961:
                        return 114;
                    case 962:
                        return 106;
                    case 963:
                        return 115;
                    case 964:
                        return 116;
                    case 965:
                        return 121;
                    case 966:
                        return 102;
                    case 967:
                        return 107;
                    case 968:
                        return 113;
                    case 969:
                        return 117;
                    case 970:
                        return 239;
                    case 971:
                        return 255;
                    case 972:
                        return 243;
                    case 973:
                        return 253;
                    case 974:
                        return 250;
                    default:
                        return i;
                }
        }
    }

    public static int ela1(int i) {
        if (i == 225) {
            return 940;
        }
        if (i == 233) {
            return 941;
        }
        if (i == 243) {
            return 972;
        }
        if (i == 250) {
            return 974;
        }
        if (i == 253) {
            return 973;
        }
        if (i == 255) {
            return 971;
        }
        if (i == 7717) {
            return 942;
        }
        switch (i) {
            case 97:
                return 945;
            case 98:
                return 946;
            case 99:
                return 954;
            case 100:
                return 948;
            case 101:
                return 949;
            case 102:
            case 118:
                return 966;
            case 103:
                return 947;
            case 104:
                return 951;
            case 105:
                return 953;
            case 106:
                return 962;
            case 107:
                return 967;
            case 108:
                return 955;
            case 109:
                return 956;
            case 110:
                return 957;
            case 111:
                return 959;
            case 112:
                return 960;
            case 113:
                return 968;
            case 114:
                return 961;
            case 115:
                return 963;
            case 116:
                return 964;
            case 117:
                return 969;
            case 119:
                return 952;
            case 120:
                return 958;
            case 121:
                return 965;
            case 122:
                return 950;
            default:
                switch (i) {
                    case 237:
                        return 943;
                    case 238:
                        return 912;
                    case 239:
                        return 970;
                    default:
                        return i;
                }
        }
    }

    public static int en1ro(int i) {
        if (i == 537) {
            return 351;
        }
        if (i != 539) {
            return i;
        }
        return 355;
    }

    private static int enc(int i, int i2) {
        return enc(i, i2, 65);
    }

    private static int enc(int i, int i2, int i3) {
        if (i == 8204) {
            return 35;
        }
        if (i != 8205) {
            return i < i2 ? i : (i - i2) + i3;
        }
        return 36;
    }

    private static int enc1(int i, int i2) {
        return enc1(i, i2, 65);
    }

    private static int enc1(int i, int i2, int i3) {
        if (i == 35) {
            return 8204;
        }
        if (i != 36) {
            return i < i3 ? i : (i + i2) - i3;
        }
        return 8205;
    }

    private static int enc1az(int i) {
        if (i != 601) {
            return i;
        }
        return 1241;
    }

    private static int enc1gz(int i) {
        if (i == 39) {
            return 88;
        }
        if (i != 45) {
            return i;
        }
        return 120;
    }

    private static int enc1ru(int i) {
        return m(1, (char) i);
    }

    private static int enc1uk(int i) {
        if (i == 231) {
            return 1095;
        }
        switch (i) {
            case 97:
                return 1072;
            case 98:
                return 1073;
            case 99:
                return 1094;
            case 100:
                return 1076;
            case 101:
                return 1077;
            case 102:
                return 1092;
            case 103:
                return 1169;
            case 104:
                return 1075;
            case 105:
                return 1110;
            case 106:
                return 1108;
            case 107:
                return 1082;
            case 108:
                return 1083;
            case 109:
                return 1084;
            case 110:
                return 1085;
            case 111:
                return 1086;
            case 112:
                return 1087;
            case 113:
                return 1097;
            case 114:
                return 1088;
            case 115:
                return 1089;
            case 116:
                return 1090;
            case 117:
                return 1091;
            case 118:
                return 1074;
            case 119:
                return 1103;
            case 120:
                return 1093;
            case 121:
                return 1080;
            case 122:
                return 1079;
            default:
                switch (i) {
                    case 239:
                        return 1111;
                    case 240:
                        return 1078;
                    case 241:
                        return 1102;
                    default:
                        switch (i) {
                            case 253:
                                return 1081;
                            case 254:
                                return 1096;
                            case 255:
                                return 1100;
                            default:
                                return i;
                        }
                }
        }
    }

    private static int enc1yi(int i) {
        if (i == 34) {
            return 1524;
        }
        if (i == 91) {
            return 1520;
        }
        if (i == 123) {
            return 1522;
        }
        if (i == 93) {
            return 1521;
        }
        if (i == 94) {
            return 64334;
        }
        switch (i) {
            case 39:
                return 1523;
            case 40:
                return 64332;
            case 41:
                return 64287;
            default:
                switch (i) {
                    case 48:
                        return 64302;
                    case 49:
                        return 64303;
                    case 50:
                        return 64305;
                    case 51:
                        return 64309;
                    case 52:
                        return 64331;
                    case 53:
                        return 64285;
                    case 54:
                        return 64315;
                    case 55:
                        return 64324;
                    case 56:
                        return 64299;
                    case 57:
                        return 64330;
                    default:
                        if (UR.ir((char) i, 96, 122)) {
                            return i + 1392;
                        }
                        return 0;
                }
        }
    }

    private static int enc1yo(int i) {
        if (i == 96) {
            return 768;
        }
        if (i == 180) {
            return 769;
        }
        if (i != 183) {
            return i;
        }
        return 803;
    }

    private static int encaz(int i) {
        if (i != 1241) {
            return i;
        }
        return 601;
    }

    private static int encgu(int i) {
        if (i == 2738) {
            return 108;
        }
        if (i == 2739) {
            return 76;
        }
        switch (i) {
            case 2689:
                return 126;
            case 2690:
                return 96;
            case 2691:
                return 58;
            default:
                switch (i) {
                    case 2693:
                        return 97;
                    case 2694:
                        return 196;
                    case 2695:
                        return 207;
                    case 2696:
                        return 206;
                    case 2697:
                        return 217;
                    case 2698:
                        return 220;
                    case 2699:
                        return 200;
                    default:
                        switch (i) {
                            case 2701:
                                return 194;
                            case 2707:
                                return 216;
                            case 2708:
                                return 219;
                            case 2709:
                                return 107;
                            case 2710:
                                return 75;
                            case 2711:
                                return 103;
                            case 2712:
                                return 71;
                            case 2713:
                                return 209;
                            case 2714:
                                return 99;
                            case 2715:
                                return 67;
                            case 2716:
                                return 106;
                            case 2717:
                                return 74;
                            case 2718:
                                return 241;
                            case 2719:
                                return 102;
                            case 2720:
                                return 70;
                            case 2721:
                                return 240;
                            case 2722:
                                return 208;
                            case 2723:
                                return 78;
                            case 2724:
                                return 116;
                            case 2725:
                                return 84;
                            case 2726:
                                return 100;
                            case 2727:
                                return 68;
                            case 2728:
                                return 110;
                            case 2768:
                                return 243;
                            case 2784:
                                return 81;
                            case 8217:
                                return 39;
                            default:
                                switch (i) {
                                    case 2703:
                                        return 201;
                                    case 2704:
                                        return 198;
                                    case 2705:
                                        return 212;
                                    default:
                                        switch (i) {
                                            case 2730:
                                                return 112;
                                            case 2731:
                                                return 80;
                                            case 2732:
                                                return 98;
                                            case 2733:
                                                return 66;
                                            case 2734:
                                                return 109;
                                            case 2735:
                                                return 121;
                                            case 2736:
                                                return 114;
                                            default:
                                                switch (i) {
                                                    case 2741:
                                                        return 118;
                                                    case 2742:
                                                        return 120;
                                                    case 2743:
                                                        return 83;
                                                    case 2744:
                                                        return 115;
                                                    case 2745:
                                                        return 104;
                                                    default:
                                                        switch (i) {
                                                            case 2748:
                                                                return 46;
                                                            case 2749:
                                                                return 124;
                                                            case 2750:
                                                                return 228;
                                                            case 2751:
                                                                return 239;
                                                            case 2752:
                                                                return 238;
                                                            case 2753:
                                                                return 249;
                                                            case 2754:
                                                                return 252;
                                                            case 2755:
                                                                return 232;
                                                            case 2756:
                                                                return 113;
                                                            case 2757:
                                                                return 226;
                                                            default:
                                                                switch (i) {
                                                                    case 2759:
                                                                        return 233;
                                                                    case 2760:
                                                                        return 230;
                                                                    case 2761:
                                                                        return 244;
                                                                    default:
                                                                        switch (i) {
                                                                            case 2763:
                                                                                return 248;
                                                                            case 2764:
                                                                                return 251;
                                                                            case 2765:
                                                                                return 172;
                                                                            default:
                                                                                return (i < 2790 || i > 2799) ? i : i - 2742;
                                                                        }
                                                                }
                                                        }
                                                }
                                        }
                                }
                        }
                }
        }
    }

    private static int encgu1(int i) {
        if (i == 70) {
            return 2720;
        }
        if (i == 71) {
            return 2712;
        }
        if (i == 80) {
            return 2731;
        }
        if (i == 81) {
            return 2784;
        }
        if (i == 83) {
            return 2743;
        }
        if (i == 84) {
            return 2725;
        }
        if (i == 120) {
            return 2742;
        }
        if (i == 121) {
            return 2735;
        }
        switch (i) {
            case 39:
                return 8217;
            case 46:
                return 2748;
            case 58:
                return 2691;
            case 78:
                return 2723;
            case 96:
                return 2690;
            case 97:
                return 2693;
            case 98:
                return 2732;
            case 99:
                return 2714;
            case 100:
                return 2726;
            case 118:
                return 2741;
            case 124:
                return 2749;
            case 126:
                return 2689;
            case 172:
                return 2765;
            case 194:
                return 2701;
            case 196:
                return 2694;
            case 198:
                return 2704;
            case 200:
                return 2699;
            case 201:
                return 2703;
            case 206:
                return 2696;
            case 207:
                return 2695;
            case 208:
                return 2722;
            case 209:
                return 2713;
            case 212:
                return 2705;
            case 216:
                return 2707;
            case 217:
                return 2697;
            case 219:
                return 2708;
            case 220:
                return 2698;
            case 226:
                return 2757;
            case 228:
                return 2750;
            case 230:
                return 2760;
            case 232:
                return 2755;
            case 233:
                return 2759;
            case 238:
                return 2752;
            case 239:
                return 2751;
            case 240:
                return 2721;
            case 241:
                return 2718;
            case 243:
                return 2768;
            case 244:
                return 2761;
            case 248:
                return 2763;
            case 249:
                return 2753;
            case 251:
                return 2764;
            case 252:
                return 2754;
            default:
                switch (i) {
                    case 66:
                        return 2733;
                    case 67:
                        return 2715;
                    case 68:
                        return 2727;
                    default:
                        switch (i) {
                            case 74:
                                return 2717;
                            case 75:
                                return 2710;
                            case 76:
                                return 2739;
                            default:
                                switch (i) {
                                    case 102:
                                        return 2719;
                                    case 103:
                                        return 2711;
                                    case 104:
                                        return 2745;
                                    default:
                                        switch (i) {
                                            case 106:
                                                return 2716;
                                            case 107:
                                                return 2709;
                                            case 108:
                                                return 2738;
                                            case 109:
                                                return 2734;
                                            case 110:
                                                return 2728;
                                            default:
                                                switch (i) {
                                                    case 112:
                                                        return 2730;
                                                    case 113:
                                                        return 2756;
                                                    case 114:
                                                        return 2736;
                                                    case 115:
                                                        return 2744;
                                                    case 116:
                                                        return 2724;
                                                    default:
                                                        return (i < 48 || i > 57) ? i : i + 2742;
                                                }
                                        }
                                }
                        }
                }
        }
    }

    private static int encgz(int i) {
        if (i == 66) {
            return 199;
        }
        if (i == 76) {
            return 231;
        }
        if (i == 88) {
            return 39;
        }
        if (i == 120) {
            return 45;
        }
        switch (i) {
            case 78:
                return 241;
            case 79:
                return 216;
            case 80:
                return 254;
            default:
                return i;
        }
    }

    private static int enchy(int i) {
        char[] cArr = {'a', 'b', 'g', 'd', 'e', 'z', 234, 'y', 254, 246, 'i', 'l', 230, 231, 'k', 'h', 253, 'x', 248, 'm', 'j', 'n', 241, 'w', 236, 'p', 255, 252, 's', 'v', 't', 'r', 'c', 'u', 235, 'q', 'o', 'f', 240};
        if (i == 1417) {
            return 58;
        }
        if (i != 8228) {
            return UR.ir(i, 1377, 1415) ? cArr[i - 1377] : i;
        }
        return 46;
    }

    private static int enchy1(int i) {
        return m(2, (char) i);
    }

    static int encode(int i, int i2) {
        int upperCase;
        int i3 = 65536 & i;
        int i4 = i & 65535;
        if (M.lc.ncmd) {
            upperCase = encode1(i4, i2);
        } else {
            int lowerCase = Character.toLowerCase(i4);
            boolean z = lowerCase != i4;
            int iEncode1 = encode1(lowerCase, i2);
            upperCase = z ? Character.toUpperCase(iEncode1) : iEncode1;
        }
        return upperCase | i3;
    }

    private static int encode1(int i, int i2) {
        switch (i2) {
            case X.s2 /* 12915 */:
            case X.fa /* 24934 */:
            case X.ma /* 24941 */:
            case X.sd /* 25715 */:
            case X.ug /* 26485 */:
            case X.pn /* 28272 */:
            case X.ar /* 29281 */:
            case X.ur /* 29301 */:
            case X.ks /* 29547 */:
            case X.ps /* 29552 */:
            case X.mz /* 31341 */:
            case X.tk2 /* 3304308 */:
            case X.tr2 /* 3306100 */:
            case X.azb /* 6453857 */:
            case X.glk /* 7040103 */:
            case X.bal /* 7102818 */:
            case X.mzn /* 7240301 */:
            case X.skr /* 7498611 */:
            case X.khw /* 7825515 */:
            case X.kk_CN /* 1313041259 */:
            case X.ky_CN /* 1313044843 */:
            case X.uz_AR /* 1381137013 */:
                return enc(i, 1569, 64);
            case X.ba /* 24930 */:
            case X.be /* 25954 */:
            case X.bg /* 26466 */:
            case X.tg /* 26484 */:
            case X.kk /* 27499 */:
            case X.mk /* 27501 */:
            case X.mn /* 28269 */:
            case X.sr /* 29299 */:
            case X.tt /* 29812 */:
            case X.ru /* 30066 */:
            case X.cv /* 30307 */:
            case X.tv /* 30324 */:
            case X.ky /* 31083 */:
            case X.kaa /* 6381931 */:
            case X.sah /* 6840691 */:
            case X.orv /* 7762543 */:
            case X.sty /* 7959667 */:
            case X.uz_RU /* 1431468661 */:
                return encru(i);
            case X.pa /* 24944 */:
                return enc(i, 2560);
            case X.sa /* 24947 */:
            case X.ne /* 25966 */:
            case X.bh /* 26722 */:
            case X.hi /* 26984 */:
            case X.pi /* 26992 */:
            case X.mr /* 29293 */:
            case X.aw /* 30561 */:
            case X.nw /* 30574 */:
                return M.l.trl ? i : enc(i, 2304);
            case X.ta /* 24948 */:
                return enc(i, 2944);
            case X.te /* 25972 */:
            case X.ggo /* 7300967 */:
                return enc(i, 3072);
            case X.si /* 26995 */:
                return enc(i, 3456);
            case X.ti /* 26996 */:
            case X.am /* 28001 */:
            case X.gz /* 31335 */:
                return encgz(i);
            case X.yi /* 27001 */:
                return encyi(i);
            case X.ck /* 27491 */:
                return enc(i, 5024);
            case X.uk /* 27509 */:
                return encuk(i);
            case X.el /* 27749 */:
            case X.grc /* 6517351 */:
            case X.cpg /* 6778979 */:
            case X.pnt /* 7630448 */:
                return ela(i);
            case X.ml /* 27757 */:
                return enc(i, 3328);
            case X.mm /* 28013 */:
                return enc(i, 43968);
            case X.bn /* 28258 */:
            case X.bp /* 28770 */:
            case X.as /* 29537 */:
                return enc(i, 2432);
            case X.kn /* 28267 */:
                return enc(i, 3200);
            case X.lo /* 28524 */:
                return enc(i, 3712);
            case X.ro /* 28530 */:
                return enro(i);
            case X.yo /* 28537 */:
                return encyo(i);
            case X.or /* 29295 */:
                return enc(i, 2816);
            case X.gu /* 30055 */:
                return encgu(i);
            case X.dv /* 30308 */:
                return enc(i, 1920);
            case X.jw /* 30570 */:
                if (i == 1890) {
                    i = 1708;
                }
                return enc(i, 1569, 64);
            case X.hy /* 31080 */:
                return enchy(i);
            case X.my /* 31085 */:
            case X.csh /* 6845283 */:
            case X.shn /* 7235699 */:
            case X.pwo /* 7305072 */:
            case X.mnw /* 7827053 */:
            case X.sga /* 7828331 */:
                return enc(i, 4096);
            case X.az /* 31329 */:
                return encaz(i);
            case X.jv2 /* 3307114 */:
                return enc(i, 43392);
            case X.lis /* 7563628 */:
                return enc(i, 42192);
            case X.zh_BH /* 1212311674 */:
                if (i == 48) {
                    return 46;
                }
                break;
        }
        if (i == 713) {
            return 175;
        }
        return i;
    }

    private static int encru(int i) {
        switch (i) {
            case 1171:
                return 227;
            case 1175:
                return 246;
            case 1179:
                return 245;
            case 1187:
                return 241;
            case 1199:
                return 252;
            case 1201:
                return 246;
            case 1203:
                return 229;
            case 1207:
                return 246;
            case 1211:
                return 244;
            case 1241:
                return 228;
            case 1251:
            case 1257:
                return 248;
            case 1263:
                return 252;
            default:
                return cy2a((char) i);
        }
    }

    private static int encuk(int i) {
        if (i == 1100) {
            return 255;
        }
        if (i == 1108) {
            return 106;
        }
        if (i == 1169) {
            return 103;
        }
        if (i == 1102) {
            return 241;
        }
        if (i == 1103) {
            return 119;
        }
        if (i == 1110) {
            return 105;
        }
        if (i == 1111) {
            return 239;
        }
        switch (i) {
            case 1072:
                return 97;
            case 1073:
                return 98;
            case 1074:
                return 118;
            case 1075:
                return 104;
            case 1076:
                return 100;
            case 1077:
                return 101;
            case 1078:
                return 240;
            case 1079:
                return 122;
            case 1080:
                return 121;
            case 1081:
                return 253;
            case 1082:
                return 107;
            case 1083:
                return 108;
            case 1084:
                return 109;
            case 1085:
                return 110;
            case 1086:
                return 111;
            case 1087:
                return 112;
            case 1088:
                return 114;
            case 1089:
                return 115;
            case 1090:
                return 116;
            case 1091:
                return 117;
            case 1092:
                return 102;
            case 1093:
                return 120;
            case 1094:
                return 99;
            case 1095:
                return 231;
            case 1096:
                return 254;
            case 1097:
                return 113;
            default:
                return i;
        }
    }

    private static int encyi(int i) {
        switch (i) {
            case 1520:
                return 91;
            case 1521:
                return 93;
            case 1522:
                return 123;
            case 1523:
                return 39;
            case 1524:
                return 34;
            case 64285:
                return 53;
            case 64287:
                return 41;
            case 64299:
                return 56;
            case 64302:
                return 48;
            case 64303:
                return 49;
            case 64305:
                return 50;
            case 64309:
                return 51;
            case 64315:
                return 54;
            case 64324:
                return 55;
            case 64330:
                return 57;
            case 64331:
                return 52;
            case 64332:
                return 40;
            case 64334:
                return 94;
            default:
                return UR.ir((char) i, 1488, 1514) ? i - 1392 : i;
        }
    }

    private static int encyo(int i) {
        if (i == 768) {
            return 96;
        }
        if (i == 769) {
            return 180;
        }
        if (i != 803) {
            return i;
        }
        return 183;
    }

    public static int enro(int i) {
        if (i == 351) {
            return 537;
        }
        if (i != 355) {
            return i;
        }
        return 539;
    }

    public static char m(int i, char c) {
        if (i < 0) {
            return c;
        }
        char lowerCase = Character.toLowerCase(c);
        char cMxru = 0;
        boolean z = lowerCase != c;
        if (i == 1) {
            cMxru = mxru(lowerCase);
        } else if (i == 2) {
            cMxru = mxhy(lowerCase);
        }
        if (cMxru == 0) {
            if (!UR.abc(lowerCase)) {
                return lowerCase;
            }
            cMxru = map[lowerCase - 'a'][i];
        }
        return z ? Character.toUpperCase(cMxru) : cMxru;
    }

    public static char mis(char c, int i, boolean z) {
        switch (i) {
            case 71:
                return (char) 240;
            case 72:
                return (char) 246;
            case 73:
            default:
                return c;
            case 74:
                return (char) 230;
            case 75:
                return (char) 180;
            case 76:
                return (char) 254;
        }
    }

    private static char mxhy(char c) {
        if (c == '\'') {
            return (char) 1370;
        }
        if (c == ':') {
            return (char) 1417;
        }
        if (c == '`') {
            return (char) 1373;
        }
        if (c == 180) {
            return (char) 1371;
        }
        if (c == 246) {
            return (char) 1386;
        }
        if (c == 248) {
            return (char) 1395;
        }
        if (c == 230) {
            return (char) 1389;
        }
        if (c == 231) {
            return (char) 1390;
        }
        if (c == 240) {
            return (char) 1415;
        }
        if (c == 241) {
            return (char) 1399;
        }
        switch (c) {
            case 234:
                return (char) 1383;
            case 235:
                return (char) 1411;
            case 236:
                return (char) 1401;
            default:
                switch (c) {
                    case 252:
                        return (char) 1404;
                    case 253:
                        return (char) 1393;
                    case 254:
                        return (char) 1385;
                    case 255:
                        return (char) 1403;
                    default:
                        return (char) 0;
                }
        }
    }

    private static char mxru(char c) {
        switch (c) {
            case 224:
                return (char) 1119;
            case 225:
                return (char) 1107;
            case 226:
            case 242:
            case 243:
            case 247:
            case 249:
            case 250:
            default:
                return (char) 0;
            case 227:
                return (char) 1171;
            case 228:
                return (M.lc.l(X.sr) || M.lc.l(X.mk)) ? (char) 1113 : (char) 1241;
            case 229:
                int i = M.lc.ul[0];
                return (i == 26484 || i == 6381931 || i == 1431468661) ? (char) 1203 : (char) 1116;
            case 230:
                return (char) 1109;
            case 231:
                return (char) 1078;
            case 232:
                return (char) 1104;
            case 233:
                return (char) 1101;
            case 234:
                return (char) 1108;
            case 235:
                return (char) 1105;
            case 236:
                return (char) 1117;
            case 237:
                return (char) 1112;
            case 238:
                return (char) 1110;
            case 239:
                return (char) 1111;
            case 240:
                return (char) 1102;
            case 241:
                return (M.lc.l(X.sr) || M.lc.l(X.mk)) ? (char) 1114 : (char) 1187;
            case 244:
                return (M.lc.l(X.kk) || M.lc.l(X.tt) || M.lc.l(X.sah)) ? (char) 1211 : (char) 1115;
            case 245:
                return (M.lc.l(X.sr) || M.lc.l(X.mk)) ? (char) 1106 : (char) 1179;
            case 246:
                if (M.lc.l(X.tg)) {
                    return (char) 1207;
                }
                return (M.lc.l(X.kk) || M.lc.l(X.ky)) ? (char) 1201 : (char) 1175;
            case 248:
                return M.lc.l(X.tg) ? (char) 1251 : (char) 1257;
            case 251:
                return (char) 1118;
            case 252:
                return M.lc.l(X.tg) ? (char) 1263 : (char) 1199;
            case 253:
                return (char) 1098;
            case 254:
                return (char) 1097;
            case 255:
                return (char) 1100;
        }
    }
}
