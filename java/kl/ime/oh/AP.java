package kl.ime.oh;

/* JADX INFO: loaded from: classes.dex */
public class AP {
    private static boolean ra = false;
    static boolean seq = true;

    public static String aad(CharSequence charSequence) {
        if (charSequence == null) {
            return null;
        }
        StringBuilder sbGsb = M.gsb();
        int length = charSequence.length();
        int i = 0;
        while (i < length) {
            char cCa = ca(charSequence, i, length);
            int i2 = i + 1;
            char cCa2 = ca(charSequence, i2, length);
            String strLkp = S.s.mdr.lkp(cCa, cCa2);
            if (strLkp != null) {
                sbGsb.append(strLkp);
            } else {
                char cPdk = pdk(cCa, cCa2);
                if (cPdk != 0) {
                    cCa = cPdk;
                    cCa2 = 0;
                }
                sbGsb.append(cCa);
                if (cCa2 != 0) {
                    i = i2;
                }
            }
            i += 2;
        }
        return sbGsb.toString();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:1007:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:1008:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:1014:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:1015:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:780:0x0527 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:781:0x0529 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:782:0x052b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:783:0x052d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:784:0x052f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:785:0x0531 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:786:0x0533 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:787:0x0535 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:788:0x0537 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:790:0x053b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:792:0x053e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:794:0x0541 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:796:0x0544 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:798:0x0547 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:800:0x054a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:802:0x054d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:804:0x0550 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:806:0x0553 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:807:0x0555 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:808:0x0557 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:809:0x0559 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:810:0x055b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:811:0x055d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:812:0x055f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:813:0x0561 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:814:0x0563 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:816:0x0567 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:818:0x056a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:820:0x056d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:822:0x0570 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:824:0x0573 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:826:0x0576 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:828:0x0579 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:830:0x057c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:938:0x062b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:939:0x062d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:940:0x062f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:941:0x0631 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:942:0x0633 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:943:0x0635 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:944:0x0637 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:945:0x0639 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:946:0x063b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:948:0x063e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:950:0x0641 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:952:0x0644 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:954:0x0647 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:956:0x064a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:958:0x064d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:960:0x0650 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:962:0x0653 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:964:0x0656 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:965:0x0658 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:966:0x065a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:967:0x065c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:968:0x065e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:969:0x0660 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:970:0x0662 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:971:0x0664 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:972:0x0666 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:973:0x0667 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:975:0x066a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:977:0x066d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:979:0x0670 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:981:0x0673 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:983:0x0676 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:985:0x0679 A[RETURN] */
    public static char am(char c, char c2) {
        if (c2 == 'W') {
            c2 = 'U';
        }
        switch (c) {
            case '\'':
                if (c2 != '1') {
                    return (char) 4816;
                }
                if (c2 != 'a') {
                    return (char) 4819;
                }
                if (c2 != 'e') {
                    return (char) 4821;
                }
                if (c2 != 'i') {
                    return (char) 4818;
                }
                if (c2 != 'o') {
                    return (char) 4822;
                }
                if (c2 != 'u') {
                    return (char) 4817;
                }
                if (c2 != 248) {
                    return (char) 4820;
                }
                if (c2 != 305) {
                    return c;
                }
                return (char) 4818;
            case '-':
                if (c2 != '1') {
                    return (char) 4768;
                }
                if (c2 != 'A') {
                    return (char) 4775;
                }
                if (c2 != 'a') {
                    return (char) 4771;
                }
                if (c2 != 'e') {
                    return (char) 4773;
                }
                if (c2 != 'i') {
                    return (char) 4770;
                }
                if (c2 != 'o') {
                    return (char) 4774;
                }
                if (c2 != 'u') {
                    return (char) 4769;
                }
                if (c2 != 248) {
                    return (char) 4772;
                }
                if (c2 != 305) {
                    return c;
                }
                return (char) 4770;
            case 'J':
                switch (c2) {
                    case '1':
                        return (char) 4736;
                    case 'A':
                        return (char) 4747;
                    case 'E':
                        return (char) 4748;
                    case 'I':
                        return (char) 4746;
                    case 'O':
                        return (char) 4749;
                    case 'U':
                        return (char) 4744;
                    case 'a':
                        return (char) 4739;
                    case 'e':
                        return (char) 4741;
                    case 'i':
                    case 305:
                        return (char) 4738;
                    case 'o':
                        return (char) 4742;
                    case 'u':
                        return (char) 4737;
                    case 248:
                        return (char) 4740;
                    default:
                        return c;
                }
            case 'K':
                switch (c2) {
                    case '1':
                        return (char) 4792;
                    case 'A':
                        return (char) 4803;
                    case 'E':
                        return (char) 4804;
                    case 'I':
                        return (char) 4802;
                    case 'O':
                        return (char) 4805;
                    case 'U':
                        return (char) 4800;
                    case 'a':
                        return (char) 4795;
                    case 'e':
                        return (char) 4797;
                    case 'i':
                    case 305:
                        return (char) 4794;
                    case 'o':
                        return (char) 4798;
                    case 'u':
                        return (char) 4793;
                    case 248:
                        return (char) 4796;
                    default:
                        return c;
                }
            case 'L':
            case 231:
                if (c2 == '1') {
                    return (char) 4928;
                }
                if (c2 == 'A') {
                    return (char) 4935;
                }
                if (c2 == 'a') {
                    return (char) 4931;
                }
                if (c2 == 'e') {
                    return (char) 4933;
                }
                if (c2 == 'i') {
                    return (char) 4930;
                }
                if (c2 == 'o') {
                    return (char) 4934;
                }
                if (c2 == 'u') {
                    return (char) 4929;
                }
                if (c2 == 248) {
                    return (char) 4932;
                }
                if (c2 != 305) {
                    return c;
                }
                return (char) 4930;
            case 'M':
            case 209:
            case 222:
            case 352:
            case 7778:
            case 7788:
                return ' ';
            case 'N':
            case 241:
                if (c2 == '1') {
                    return (char) 4760;
                }
                if (c2 == 'A') {
                    return (char) 4767;
                }
                if (c2 == 'a') {
                    return (char) 4763;
                }
                if (c2 == 'e') {
                    return (char) 4765;
                }
                if (c2 == 'i') {
                    return (char) 4762;
                }
                if (c2 == 'o') {
                    return (char) 4766;
                }
                if (c2 == 'u') {
                    return (char) 4761;
                }
                if (c2 == 248) {
                    return (char) 4764;
                }
                if (c2 != 305) {
                    return c;
                }
                return (char) 4762;
            case 199:
                if (c2 != '1') {
                    return (char) 4920;
                }
                if (c2 != 'A') {
                    return (char) 4927;
                }
                if (c2 != 'a') {
                    return (char) 4923;
                }
                if (c2 != 'e') {
                    return (char) 4925;
                }
                if (c2 != 'i') {
                    return (char) 4922;
                }
                if (c2 != 'o') {
                    return (char) 4926;
                }
                if (c2 != 'u') {
                    return (char) 4921;
                }
                if (c2 != 248) {
                    return (char) 4924;
                }
                if (c2 != 305) {
                    return c;
                }
                return (char) 4922;
            case 254:
                if (c2 != '1') {
                    return (char) 4912;
                }
                if (c2 != 'A') {
                    return (char) 4919;
                }
                if (c2 != 'a') {
                    return (char) 4915;
                }
                if (c2 != 'e') {
                    return (char) 4917;
                }
                if (c2 != 'i') {
                    return (char) 4914;
                }
                if (c2 != 'o') {
                    return (char) 4918;
                }
                if (c2 != 'u') {
                    return (char) 4913;
                }
                if (c2 != 248) {
                    return (char) 4916;
                }
                if (c2 != 305) {
                    return c;
                }
                return (char) 4914;
            default:
                switch (c) {
                    case 'B':
                        if (c2 != '1') {
                            return (char) 4920;
                        }
                        if (c2 != 'A') {
                            return (char) 4927;
                        }
                        if (c2 != 'a') {
                            return (char) 4923;
                        }
                        if (c2 != 'e') {
                            return (char) 4925;
                        }
                        if (c2 != 'i') {
                            return (char) 4922;
                        }
                        if (c2 != 'o') {
                            return (char) 4926;
                        }
                        if (c2 != 'u') {
                            return (char) 4921;
                        }
                        if (c2 != 248) {
                            return (char) 4924;
                        }
                        if (c2 != 305) {
                            return c;
                        }
                        return (char) 4922;
                    case 'C':
                        if (c2 == '1') {
                            return (char) 4728;
                        }
                        if (c2 == 'A') {
                            return (char) 4735;
                        }
                        if (c2 == 'a') {
                            return (char) 4731;
                        }
                        if (c2 == 'e') {
                            return (char) 4733;
                        }
                        if (c2 == 'i') {
                            return (char) 4730;
                        }
                        if (c2 == 'o') {
                            return (char) 4734;
                        }
                        if (c2 == 'u') {
                            return (char) 4729;
                        }
                        if (c2 == 248) {
                            return (char) 4732;
                        }
                        if (c2 != 305) {
                            return c;
                        }
                        return (char) 4730;
                    case 'D':
                        if (c2 == '1') {
                            return (char) 4856;
                        }
                        if (c2 == 'A') {
                            return (char) 4863;
                        }
                        if (c2 == 'a') {
                            return (char) 4859;
                        }
                        if (c2 == 'e') {
                            return (char) 4861;
                        }
                        if (c2 == 'i') {
                            return (char) 4858;
                        }
                        if (c2 == 'o') {
                            return (char) 4862;
                        }
                        if (c2 == 'u') {
                            return (char) 4857;
                        }
                        if (c2 == 248) {
                            return (char) 4860;
                        }
                        if (c2 != 305) {
                            return c;
                        }
                        return (char) 4858;
                    default:
                        switch (c) {
                            case 'F':
                                return ' ';
                            case 'G':
                                switch (c2) {
                                    case '1':
                                        return (char) 4888;
                                    case 'A':
                                        return (char) 4895;
                                    case 'E':
                                        return (char) 11669;
                                    case 'I':
                                        return (char) 11668;
                                    case 'O':
                                        return (char) 11670;
                                    case 'U':
                                        return (char) 11667;
                                    case 'a':
                                        return (char) 4891;
                                    case 'e':
                                        return (char) 4893;
                                    case 'i':
                                    case 305:
                                        return (char) 4890;
                                    case 'o':
                                        return (char) 4894;
                                    case 'u':
                                        return (char) 4889;
                                    case 248:
                                        return (char) 4892;
                                    default:
                                        return c;
                                }
                            case 'H':
                                if (c2 == '1') {
                                    return (char) 4624;
                                }
                                if (c2 == 'A') {
                                    return (char) 4631;
                                }
                                if (c2 == 'a') {
                                    return (char) 4627;
                                }
                                if (c2 == 'e') {
                                    return (char) 4629;
                                }
                                if (c2 == 'i') {
                                    return (char) 4626;
                                }
                                if (c2 == 'o') {
                                    return (char) 4630;
                                }
                                if (c2 == 'u') {
                                    return (char) 4625;
                                }
                                if (c2 == 248) {
                                    return (char) 4628;
                                }
                                if (c2 != 305) {
                                    return c;
                                }
                                return (char) 4626;
                            default:
                                switch (c) {
                                    case 'P':
                                        if (c2 != '1') {
                                            return (char) 4912;
                                        }
                                        if (c2 != 'A') {
                                            return (char) 4919;
                                        }
                                        if (c2 != 'a') {
                                            return (char) 4915;
                                        }
                                        if (c2 != 'e') {
                                            return (char) 4917;
                                        }
                                        if (c2 != 'i') {
                                            return (char) 4914;
                                        }
                                        if (c2 != 'o') {
                                            return (char) 4918;
                                        }
                                        if (c2 != 'u') {
                                            return (char) 4913;
                                        }
                                        if (c2 != 248) {
                                            return (char) 4916;
                                        }
                                        if (c2 != 305) {
                                            return c;
                                        }
                                        return (char) 4914;
                                    case 'Q':
                                        switch (c2) {
                                            case '1':
                                                return (char) 4688;
                                            case 'E':
                                                return (char) 4700;
                                            case 'I':
                                                return (char) 4699;
                                            case 'O':
                                                return (char) 4698;
                                            case 'U':
                                                return (char) 4696;
                                            case 'a':
                                                return (char) 4691;
                                            case 'e':
                                                return (char) 4693;
                                            case 'i':
                                            case 305:
                                                return (char) 4690;
                                            case 'o':
                                                return (char) 4694;
                                            case 'u':
                                                return (char) 4689;
                                            case 216:
                                                return (char) 4701;
                                            case 248:
                                                return (char) 4692;
                                            default:
                                                return c;
                                        }
                                    case 'R':
                                        return ' ';
                                    case 'S':
                                        if (c2 == '1') {
                                            return (char) 4640;
                                        }
                                        if (c2 == 'A') {
                                            return (char) 4647;
                                        }
                                        if (c2 == 'a') {
                                            return (char) 4643;
                                        }
                                        if (c2 == 'e') {
                                            return (char) 4645;
                                        }
                                        if (c2 == 'i') {
                                            return (char) 4642;
                                        }
                                        if (c2 == 'o') {
                                            return (char) 4646;
                                        }
                                        if (c2 == 'u') {
                                            return (char) 4641;
                                        }
                                        if (c2 == 248) {
                                            return (char) 4644;
                                        }
                                        if (c2 != 305) {
                                            return c;
                                        }
                                        return (char) 4642;
                                    case 'T':
                                        if (c2 == '1') {
                                            return (char) 4896;
                                        }
                                        if (c2 == 'A') {
                                            return (char) 4903;
                                        }
                                        if (c2 == 'a') {
                                            return (char) 4899;
                                        }
                                        if (c2 == 'e') {
                                            return (char) 4901;
                                        }
                                        if (c2 == 'i') {
                                            return (char) 4898;
                                        }
                                        if (c2 == 'o') {
                                            return (char) 4902;
                                        }
                                        if (c2 == 'u') {
                                            return (char) 4897;
                                        }
                                        if (c2 == 248) {
                                            return (char) 4900;
                                        }
                                        if (c2 != 305) {
                                            return c;
                                        }
                                        return (char) 4898;
                                    default:
                                        switch (c) {
                                            case 'V':
                                                if (c2 == '1') {
                                                    return (char) 4712;
                                                }
                                                if (c2 == 'A') {
                                                    return (char) 4719;
                                                }
                                                if (c2 == 'a') {
                                                    return (char) 4715;
                                                }
                                                if (c2 == 'e') {
                                                    return (char) 4717;
                                                }
                                                if (c2 == 'i') {
                                                    return (char) 4714;
                                                }
                                                if (c2 == 'o') {
                                                    return (char) 4718;
                                                }
                                                if (c2 == 'u') {
                                                    return (char) 4713;
                                                }
                                                if (c2 == 248) {
                                                    return (char) 4716;
                                                }
                                                if (c2 != 305) {
                                                    return c;
                                                }
                                                return (char) 4714;
                                            case 'W':
                                            case 'Y':
                                                return ' ';
                                            case 'X':
                                                if (c2 != '1') {
                                                    return (char) 4816;
                                                }
                                                if (c2 != 'a') {
                                                    return (char) 4819;
                                                }
                                                if (c2 != 'e') {
                                                    return (char) 4821;
                                                }
                                                if (c2 != 'i') {
                                                    return (char) 4818;
                                                }
                                                if (c2 != 'o') {
                                                    return (char) 4822;
                                                }
                                                if (c2 != 'u') {
                                                    return (char) 4817;
                                                }
                                                if (c2 != 248) {
                                                    return (char) 4820;
                                                }
                                                if (c2 != 305) {
                                                    return c;
                                                }
                                                return (char) 4818;
                                            case 'Z':
                                                if (c2 == '1') {
                                                    return (char) 4832;
                                                }
                                                if (c2 == 'A') {
                                                    return (char) 4839;
                                                }
                                                if (c2 == 'a') {
                                                    return (char) 4835;
                                                }
                                                if (c2 == 'e') {
                                                    return (char) 4837;
                                                }
                                                if (c2 == 'i') {
                                                    return (char) 4834;
                                                }
                                                if (c2 == 'o') {
                                                    return (char) 4838;
                                                }
                                                if (c2 == 'u') {
                                                    return (char) 4833;
                                                }
                                                if (c2 == 248) {
                                                    return (char) 4836;
                                                }
                                                if (c2 != 305) {
                                                    return c;
                                                }
                                                return (char) 4834;
                                            default:
                                                switch (c) {
                                                    case 'b':
                                                        switch (c2) {
                                                            case '1':
                                                                return (char) 4704;
                                                            case 'A':
                                                                return (char) 4711;
                                                            case 'E':
                                                                return (char) 4998;
                                                            case 'I':
                                                                return (char) 4997;
                                                            case 'O':
                                                                return (char) 4999;
                                                            case 'U':
                                                                return (char) 4996;
                                                            case 'a':
                                                                return (char) 4707;
                                                            case 'e':
                                                                return (char) 4709;
                                                            case 'i':
                                                            case 305:
                                                                return (char) 4706;
                                                            case 'o':
                                                                return (char) 4710;
                                                            case 'u':
                                                                return (char) 4705;
                                                            case 248:
                                                                return (char) 4708;
                                                            default:
                                                                return c;
                                                        }
                                                    case 'c':
                                                        if (c2 == '1') {
                                                            return (char) 4904;
                                                        }
                                                        if (c2 == 'A') {
                                                            return (char) 4911;
                                                        }
                                                        if (c2 == 'a') {
                                                            return (char) 4907;
                                                        }
                                                        if (c2 == 'e') {
                                                            return (char) 4909;
                                                        }
                                                        if (c2 == 'i') {
                                                            return (char) 4906;
                                                        }
                                                        if (c2 == 'o') {
                                                            return (char) 4910;
                                                        }
                                                        if (c2 == 'u') {
                                                            return (char) 4905;
                                                        }
                                                        if (c2 == 248) {
                                                            return (char) 4908;
                                                        }
                                                        if (c2 != 305) {
                                                            return c;
                                                        }
                                                        return (char) 4906;
                                                    case 'd':
                                                        if (c2 == '1') {
                                                            return (char) 4848;
                                                        }
                                                        if (c2 == 'A') {
                                                            return (char) 4855;
                                                        }
                                                        if (c2 == 'a') {
                                                            return (char) 4851;
                                                        }
                                                        if (c2 == 'e') {
                                                            return (char) 4853;
                                                        }
                                                        if (c2 == 'i') {
                                                            return (char) 4850;
                                                        }
                                                        if (c2 == 'o') {
                                                            return (char) 4854;
                                                        }
                                                        if (c2 == 'u') {
                                                            return (char) 4849;
                                                        }
                                                        if (c2 == 248) {
                                                            return (char) 4852;
                                                        }
                                                        if (c2 != 305) {
                                                            return c;
                                                        }
                                                        return (char) 4850;
                                                    default:
                                                        switch (c) {
                                                            case 'f':
                                                                switch (c2) {
                                                                    case '1':
                                                                        return (char) 4936;
                                                                    case 'A':
                                                                        return (char) 4943;
                                                                    case 'E':
                                                                        return (char) 5002;
                                                                    case 'I':
                                                                        return (char) 5001;
                                                                    case 'O':
                                                                        return (char) 5003;
                                                                    case 'U':
                                                                        return (char) 5000;
                                                                    case 'Y':
                                                                        return (char) 4954;
                                                                    case 'a':
                                                                        return (char) 4939;
                                                                    case 'e':
                                                                        return (char) 4941;
                                                                    case 'i':
                                                                    case 305:
                                                                        return (char) 4938;
                                                                    case 'o':
                                                                        return (char) 4942;
                                                                    case 'u':
                                                                        return (char) 4937;
                                                                    case 248:
                                                                        return (char) 4940;
                                                                    default:
                                                                        return c;
                                                                }
                                                            case 'g':
                                                                switch (c2) {
                                                                    case '1':
                                                                        return (char) 4872;
                                                                    case 'A':
                                                                        return (char) 4883;
                                                                    case 'E':
                                                                        return (char) 4884;
                                                                    case 'I':
                                                                        return (char) 4882;
                                                                    case 'O':
                                                                        return (char) 4885;
                                                                    case 'U':
                                                                        return (char) 4880;
                                                                    case 'a':
                                                                        return (char) 4875;
                                                                    case 'e':
                                                                        return (char) 4877;
                                                                    case 'i':
                                                                    case 305:
                                                                        return (char) 4874;
                                                                    case 'o':
                                                                        return (char) 4878;
                                                                    case 'u':
                                                                        return (char) 4873;
                                                                    case 248:
                                                                        return (char) 4876;
                                                                    default:
                                                                        return c;
                                                                }
                                                            case 'h':
                                                                if (c2 == '1') {
                                                                    return (char) 4608;
                                                                }
                                                                if (c2 == 'A') {
                                                                    return (char) 4615;
                                                                }
                                                                if (c2 == 'a') {
                                                                    return (char) 4611;
                                                                }
                                                                if (c2 == 'e') {
                                                                    return (char) 4613;
                                                                }
                                                                if (c2 == 'i') {
                                                                    return (char) 4610;
                                                                }
                                                                if (c2 == 'o') {
                                                                    return (char) 4614;
                                                                }
                                                                if (c2 == 'u') {
                                                                    return (char) 4609;
                                                                }
                                                                if (c2 == 248) {
                                                                    return (char) 4612;
                                                                }
                                                                if (c2 != 305) {
                                                                    return c;
                                                                }
                                                                return (char) 4610;
                                                            default:
                                                                switch (c) {
                                                                    case 'j':
                                                                        if (c2 == '1') {
                                                                            return (char) 4864;
                                                                        }
                                                                        if (c2 == 'A') {
                                                                            return (char) 4871;
                                                                        }
                                                                        if (c2 == 'a') {
                                                                            return (char) 4867;
                                                                        }
                                                                        if (c2 == 'e') {
                                                                            return (char) 4869;
                                                                        }
                                                                        if (c2 == 'i') {
                                                                            return (char) 4866;
                                                                        }
                                                                        if (c2 == 'o') {
                                                                            return (char) 4870;
                                                                        }
                                                                        if (c2 == 'u') {
                                                                            return (char) 4865;
                                                                        }
                                                                        if (c2 == 248) {
                                                                            return (char) 4868;
                                                                        }
                                                                        if (c2 != 305) {
                                                                            return c;
                                                                        }
                                                                        return (char) 4866;
                                                                    case 'k':
                                                                        switch (c2) {
                                                                            case '1':
                                                                                return (char) 4776;
                                                                            case 'A':
                                                                                return (char) 4787;
                                                                            case 'E':
                                                                                return (char) 4788;
                                                                            case 'I':
                                                                                return (char) 4786;
                                                                            case 'O':
                                                                                return (char) 4789;
                                                                            case 'U':
                                                                                return (char) 4784;
                                                                            case 'a':
                                                                                return (char) 4779;
                                                                            case 'e':
                                                                                return (char) 4781;
                                                                            case 'i':
                                                                            case 305:
                                                                                return (char) 4778;
                                                                            case 'o':
                                                                                return (char) 4782;
                                                                            case 'u':
                                                                                return (char) 4777;
                                                                            case 248:
                                                                                return (char) 4780;
                                                                            default:
                                                                                return c;
                                                                        }
                                                                    case 'l':
                                                                        if (c2 == '1') {
                                                                            return (char) 4616;
                                                                        }
                                                                        if (c2 == 'A') {
                                                                            return (char) 4623;
                                                                        }
                                                                        if (c2 == 'a') {
                                                                            return (char) 4619;
                                                                        }
                                                                        if (c2 == 'e') {
                                                                            return (char) 4621;
                                                                        }
                                                                        if (c2 == 'i') {
                                                                            return (char) 4618;
                                                                        }
                                                                        if (c2 == 'o') {
                                                                            return (char) 4622;
                                                                        }
                                                                        if (c2 == 'u') {
                                                                            return (char) 4617;
                                                                        }
                                                                        if (c2 == 248) {
                                                                            return (char) 4620;
                                                                        }
                                                                        if (c2 != 305) {
                                                                            return c;
                                                                        }
                                                                        return (char) 4618;
                                                                    case 'm':
                                                                        switch (c2) {
                                                                            case '1':
                                                                                return (char) 4632;
                                                                            case 'A':
                                                                                return (char) 4639;
                                                                            case 'E':
                                                                                return (char) 4994;
                                                                            case 'I':
                                                                                return (char) 4993;
                                                                            case 'O':
                                                                                return (char) 4995;
                                                                            case 'U':
                                                                                return (char) 4992;
                                                                            case 'Y':
                                                                                return (char) 4953;
                                                                            case 'a':
                                                                                return (char) 4635;
                                                                            case 'e':
                                                                                return (char) 4637;
                                                                            case 'i':
                                                                            case 305:
                                                                                return (char) 4634;
                                                                            case 'o':
                                                                                return (char) 4638;
                                                                            case 'u':
                                                                                return (char) 4633;
                                                                            case 248:
                                                                                return (char) 4636;
                                                                            default:
                                                                                return c;
                                                                        }
                                                                    case 'n':
                                                                        if (c2 == '1') {
                                                                            return (char) 4752;
                                                                        }
                                                                        if (c2 == 'A') {
                                                                            return (char) 4759;
                                                                        }
                                                                        if (c2 == 'a') {
                                                                            return (char) 4755;
                                                                        }
                                                                        if (c2 == 'e') {
                                                                            return (char) 4757;
                                                                        }
                                                                        if (c2 == 'i') {
                                                                            return (char) 4754;
                                                                        }
                                                                        if (c2 == 'o') {
                                                                            return (char) 4758;
                                                                        }
                                                                        if (c2 == 'u') {
                                                                            return (char) 4753;
                                                                        }
                                                                        if (c2 == 248) {
                                                                            return (char) 4756;
                                                                        }
                                                                        if (c2 != 305) {
                                                                            return c;
                                                                        }
                                                                        return (char) 4754;
                                                                    default:
                                                                        switch (c) {
                                                                            case 'p':
                                                                                switch (c2) {
                                                                                    case '1':
                                                                                        return (char) 4944;
                                                                                    case 'A':
                                                                                        return (char) 4951;
                                                                                    case 'E':
                                                                                        return (char) 5006;
                                                                                    case 'I':
                                                                                        return (char) 5005;
                                                                                    case 'O':
                                                                                        return (char) 5007;
                                                                                    case 'U':
                                                                                        return (char) 5004;
                                                                                    case 'a':
                                                                                        return (char) 4947;
                                                                                    case 'e':
                                                                                        return (char) 4949;
                                                                                    case 'i':
                                                                                    case 305:
                                                                                        return (char) 4946;
                                                                                    case 'o':
                                                                                        return (char) 4950;
                                                                                    case 'u':
                                                                                        return (char) 4945;
                                                                                    case 248:
                                                                                        return (char) 4948;
                                                                                    default:
                                                                                        return c;
                                                                                }
                                                                            case 'q':
                                                                                switch (c2) {
                                                                                    case '1':
                                                                                        return (char) 4672;
                                                                                    case 'A':
                                                                                        return (char) 4683;
                                                                                    case 'E':
                                                                                        return (char) 4684;
                                                                                    case 'I':
                                                                                        return (char) 4682;
                                                                                    case 'O':
                                                                                        return (char) 4685;
                                                                                    case 'U':
                                                                                        return (char) 4680;
                                                                                    case 'a':
                                                                                        return (char) 4675;
                                                                                    case 'e':
                                                                                        return (char) 4677;
                                                                                    case 'i':
                                                                                    case 305:
                                                                                        return (char) 4674;
                                                                                    case 'o':
                                                                                        return (char) 4678;
                                                                                    case 'u':
                                                                                        return (char) 4673;
                                                                                    case 248:
                                                                                        return (char) 4676;
                                                                                    default:
                                                                                        return c;
                                                                                }
                                                                            case 'r':
                                                                                if (c2 == '1') {
                                                                                    return (char) 4648;
                                                                                }
                                                                                if (c2 == 'A') {
                                                                                    return (char) 4655;
                                                                                }
                                                                                if (c2 == 'Y') {
                                                                                    return (char) 4952;
                                                                                }
                                                                                if (c2 == 'a') {
                                                                                    return (char) 4651;
                                                                                }
                                                                                if (c2 == 'e') {
                                                                                    return (char) 4653;
                                                                                }
                                                                                if (c2 == 'i') {
                                                                                    return (char) 4650;
                                                                                }
                                                                                if (c2 == 'o') {
                                                                                    return (char) 4654;
                                                                                }
                                                                                if (c2 == 'u') {
                                                                                    return (char) 4649;
                                                                                }
                                                                                if (c2 == 248) {
                                                                                    return (char) 4652;
                                                                                }
                                                                                if (c2 != 305) {
                                                                                    return c;
                                                                                }
                                                                                return (char) 4650;
                                                                            case 's':
                                                                                if (c2 == '1') {
                                                                                    return (char) 4656;
                                                                                }
                                                                                if (c2 == 'A') {
                                                                                    return (char) 4663;
                                                                                }
                                                                                if (c2 == 'a') {
                                                                                    return (char) 4659;
                                                                                }
                                                                                if (c2 == 'e') {
                                                                                    return (char) 4661;
                                                                                }
                                                                                if (c2 == 'i') {
                                                                                    return (char) 4658;
                                                                                }
                                                                                if (c2 == 'o') {
                                                                                    return (char) 4662;
                                                                                }
                                                                                if (c2 == 'u') {
                                                                                    return (char) 4657;
                                                                                }
                                                                                if (c2 == 248) {
                                                                                    return (char) 4660;
                                                                                }
                                                                                if (c2 != 305) {
                                                                                    return c;
                                                                                }
                                                                                return (char) 4658;
                                                                            case 't':
                                                                                if (c2 == '1') {
                                                                                    return (char) 4720;
                                                                                }
                                                                                if (c2 == 'A') {
                                                                                    return (char) 4727;
                                                                                }
                                                                                if (c2 == 'a') {
                                                                                    return (char) 4723;
                                                                                }
                                                                                if (c2 == 'e') {
                                                                                    return (char) 4725;
                                                                                }
                                                                                if (c2 == 'i') {
                                                                                    return (char) 4722;
                                                                                }
                                                                                if (c2 == 'o') {
                                                                                    return (char) 4726;
                                                                                }
                                                                                if (c2 == 'u') {
                                                                                    return (char) 4721;
                                                                                }
                                                                                if (c2 == 248) {
                                                                                    return (char) 4724;
                                                                                }
                                                                                if (c2 != 305) {
                                                                                    return c;
                                                                                }
                                                                                return (char) 4722;
                                                                            default:
                                                                                switch (c) {
                                                                                    case 'v':
                                                                                        if (c2 == '1') {
                                                                                            return (char) 4664;
                                                                                        }
                                                                                        if (c2 == 'A') {
                                                                                            return (char) 4671;
                                                                                        }
                                                                                        if (c2 == 'a') {
                                                                                            return (char) 4667;
                                                                                        }
                                                                                        if (c2 == 'e') {
                                                                                            return (char) 4669;
                                                                                        }
                                                                                        if (c2 == 'i') {
                                                                                            return (char) 4666;
                                                                                        }
                                                                                        if (c2 == 'o') {
                                                                                            return (char) 4670;
                                                                                        }
                                                                                        if (c2 == 'u') {
                                                                                            return (char) 4665;
                                                                                        }
                                                                                        if (c2 == 248) {
                                                                                            return (char) 4668;
                                                                                        }
                                                                                        if (c2 != 305) {
                                                                                            return c;
                                                                                        }
                                                                                        return (char) 4666;
                                                                                    case 'w':
                                                                                        if (c2 == '1') {
                                                                                            return (char) 4808;
                                                                                        }
                                                                                        if (c2 == 'A') {
                                                                                            return (char) 4815;
                                                                                        }
                                                                                        if (c2 == 'a') {
                                                                                            return (char) 4811;
                                                                                        }
                                                                                        if (c2 == 'e') {
                                                                                            return (char) 4813;
                                                                                        }
                                                                                        if (c2 == 'i') {
                                                                                            return (char) 4810;
                                                                                        }
                                                                                        if (c2 == 'o') {
                                                                                            return (char) 4814;
                                                                                        }
                                                                                        if (c2 == 'u') {
                                                                                            return (char) 4809;
                                                                                        }
                                                                                        if (c2 == 248) {
                                                                                            return (char) 4812;
                                                                                        }
                                                                                        if (c2 != 305) {
                                                                                            return c;
                                                                                        }
                                                                                        return (char) 4810;
                                                                                    case 'x':
                                                                                        if (c2 != '1') {
                                                                                            return (char) 4768;
                                                                                        }
                                                                                        if (c2 != 'A') {
                                                                                            return (char) 4775;
                                                                                        }
                                                                                        if (c2 != 'a') {
                                                                                            return (char) 4771;
                                                                                        }
                                                                                        if (c2 != 'e') {
                                                                                            return (char) 4773;
                                                                                        }
                                                                                        if (c2 != 'i') {
                                                                                            return (char) 4770;
                                                                                        }
                                                                                        if (c2 != 'o') {
                                                                                            return (char) 4774;
                                                                                        }
                                                                                        if (c2 != 'u') {
                                                                                            return (char) 4769;
                                                                                        }
                                                                                        if (c2 != 248) {
                                                                                            return (char) 4772;
                                                                                        }
                                                                                        if (c2 != 305) {
                                                                                            return c;
                                                                                        }
                                                                                        return (char) 4770;
                                                                                    case 'y':
                                                                                        if (c2 == '1') {
                                                                                            return (char) 4840;
                                                                                        }
                                                                                        if (c2 == 'A') {
                                                                                            return (char) 4847;
                                                                                        }
                                                                                        if (c2 == 'a') {
                                                                                            return (char) 4843;
                                                                                        }
                                                                                        if (c2 == 'e') {
                                                                                            return (char) 4845;
                                                                                        }
                                                                                        if (c2 == 'i') {
                                                                                            return (char) 4842;
                                                                                        }
                                                                                        if (c2 == 'o') {
                                                                                            return (char) 4846;
                                                                                        }
                                                                                        if (c2 == 'u') {
                                                                                            return (char) 4841;
                                                                                        }
                                                                                        if (c2 == 248) {
                                                                                            return (char) 4844;
                                                                                        }
                                                                                        if (c2 != 305) {
                                                                                            return c;
                                                                                        }
                                                                                        return (char) 4842;
                                                                                    case 'z':
                                                                                        if (c2 == '1') {
                                                                                            return (char) 4824;
                                                                                        }
                                                                                        if (c2 == 'A') {
                                                                                            return (char) 4831;
                                                                                        }
                                                                                        if (c2 == 'a') {
                                                                                            return (char) 4827;
                                                                                        }
                                                                                        if (c2 == 'e') {
                                                                                            return (char) 4829;
                                                                                        }
                                                                                        if (c2 == 'i') {
                                                                                            return (char) 4826;
                                                                                        }
                                                                                        if (c2 == 'o') {
                                                                                            return (char) 4830;
                                                                                        }
                                                                                        if (c2 == 'u') {
                                                                                            return (char) 4825;
                                                                                        }
                                                                                        if (c2 == 248) {
                                                                                            return (char) 4828;
                                                                                        }
                                                                                        if (c2 != 305) {
                                                                                            return c;
                                                                                        }
                                                                                        return (char) 4826;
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
        }
    }

    public static char am1(char c) {
        char cEthd = ethd(c);
        if (!ev(cEthd)) {
            return am(cEthd, '1');
        }
        char cLc = M.w.lc();
        char cAm = (cLc == 0 || ev(cLc)) ? ' ' : am(cLc, cEthd);
        if (cAm < 256) {
            return ' ';
        }
        return cAm;
    }

    public static String amIme(CharSequence charSequence) {
        StringBuilder sb = new StringBuilder();
        int length = charSequence.length();
        int i = 0;
        while (i < length) {
            char cCa = ca(charSequence, i, length);
            int i2 = i + 1;
            char cCa2 = ca(charSequence, i2, length);
            char cAm = am(cCa, cCa2);
            if (cAm == cCa) {
                char cAm2 = am(cCa2, ca(charSequence, i + 2, length));
                if (cAm2 != cCa2) {
                    char cAm3 = am(cCa, cAm2);
                    if (cAm3 != cCa) {
                        sb.append(cAm3);
                    } else {
                        sb.append(am1(cCa));
                        sb.append(cAm2);
                    }
                    i2 = i + 3;
                } else {
                    sb.append(am1(cCa));
                }
                i = i2;
            } else {
                sb.append(cAm);
                i += 2;
            }
        }
        return sb.toString();
    }

    public static char ca(CharSequence charSequence, int i, int i2) {
        if (i < i2) {
            return charSequence.charAt(i);
        }
        return (char) 0;
    }

    public static boolean ela(char c) {
        if (c == '`' || c == 168 || c == 180 || c == 953 || c == 8125 || c == 8173 || c == 8190 || c == 900 || c == 901) {
            return true;
        }
        switch (c) {
            case 8127:
            case 8128:
            case 8129:
                return true;
            default:
                switch (c) {
                    case 8141:
                    case 8142:
                    case 8143:
                        return true;
                    default:
                        switch (c) {
                            case 8157:
                            case 8158:
                            case 8159:
                                return true;
                            default:
                                return UR.ir(c, 688, 767);
                        }
                }
        }
    }

    public static char ethd(char c) {
        if (c == 353) {
            return (char) 223;
        }
        if (c == 7717) {
            return (char) 253;
        }
        if (c == 7779) {
            return (char) 231;
        }
        if (c != 7789) {
            return c;
        }
        return 'T';
    }

    static boolean ev(char c) {
        char lowerCase = Character.toLowerCase(c);
        return lowerCase == 'a' || lowerCase == 'e' || lowerCase == 'i' || lowerCase == 'o' || lowerCase == 'u' || lowerCase == 248 || lowerCase == 305;
    }

    public static CharSequence ime(CharSequence charSequence) {
        switch (M.lc.ul[0]) {
            case X.s4 /* 13427 */:
                return s4Ime(charSequence);
            case X.yi /* 27001 */:
                return yif(charSequence);
            case X.el /* 27749 */:
            case X.ja1 /* 3236202 */:
            case X.sa1 /* 3236211 */:
            case X.zh1 /* 3238010 */:
            case X.hi1 /* 3238248 */:
            case X.pi1 /* 3238256 */:
            case X.bo1 /* 3239778 */:
            case X.ko1 /* 3239787 */:
            case X.ar1 /* 3240545 */:
            case X.grc /* 6517351 */:
                String strAad = aad(charSequence);
                return strAad.length() == charSequence.length() ? charSequence : aad(strAad);
            case X.my /* 31085 */:
                return M.i.zw ? zw(aad(charSequence)) : charSequence;
            default:
                if (M.l.ls1) {
                    return lsIme(charSequence);
                }
                return M.l.am1 ? amIme(charSequence) : aad(charSequence);
        }
    }

    public static CharSequence ime(CharSequence charSequence, boolean z) {
        CharSequence charSequenceIme = M.lc.ul[0] != 29793 ? ime(charSequence) : sud(charSequence);
        return (ra && z) ? Old.to(charSequenceIme, 229) : charSequenceIme;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0041  */
    /* JADX WARN: Code duplicated, block: B:26:0x0045  */
    /* JADX WARN: Code duplicated, block: B:27:0x0048  */
    /* JADX WARN: Code duplicated, block: B:28:0x004b  */
    /* JADX WARN: Code duplicated, block: B:29:0x004e  */
    /* JADX WARN: Code duplicated, block: B:30:0x0051  */
    /* JADX WARN: Code duplicated, block: B:31:0x0054  */
    /* JADX WARN: Code duplicated, block: B:32:0x0057  */
    /* JADX WARN: Code duplicated, block: B:33:0x005a  */
    /* JADX WARN: Code duplicated, block: B:35:0x005e  */
    public static String lsIme(CharSequence charSequence) {
        if (charSequence == null) {
            return null;
        }
        StringBuilder sbGsb = M.gsb();
        int length = charSequence.length();
        int i = 0;
        while (i < length) {
            char cCa = ca(charSequence, i, length);
            int i2 = i + 1;
            char cCa2 = ca(charSequence, i2, length);
            if (cCa2 != '\'') {
                if (cCa2 != '/') {
                    if (cCa2 == 180) {
                        switch (cCa) {
                            case '\'':
                                cCa2 = '\'';
                                break;
                            case 'E':
                                cCa = 233;
                                cCa2 = 0;
                                break;
                            case 'a':
                                cCa = 225;
                                cCa2 = 0;
                                break;
                            case 'c':
                            case 'g':
                            case 'k':
                            case 'm':
                            case 'n':
                            case 'p':
                            case 'q':
                            case 'w':
                            case 'y':
                            case 711:
                                cCa2 = 787;
                                break;
                            case 'e':
                                cCa2 = 769;
                                break;
                            case 'i':
                            case 305:
                                cCa = 237;
                                cCa2 = 0;
                                break;
                            case 'l':
                                cCa = 318;
                                cCa2 = 0;
                                break;
                            case 't':
                                cCa = 357;
                                cCa2 = 0;
                                break;
                            case 'u':
                                cCa = 250;
                                cCa2 = 0;
                                break;
                        }
                    }
                } else {
                    if (cCa == 'a') {
                        cCa = 11365;
                    } else if (cCa == 'c') {
                        cCa = 572;
                    } else if (cCa == 't') {
                        cCa2 = 11366;
                    }
                    cCa2 = 0;
                }
            } else {
                switch (cCa) {
                    case '\'':
                        cCa2 = '\'';
                        break;
                    case 'E':
                        cCa = 233;
                        cCa2 = 0;
                        break;
                    case 'a':
                        cCa = 225;
                        cCa2 = 0;
                        break;
                    case 'c':
                    case 'g':
                    case 'k':
                    case 'm':
                    case 'n':
                    case 'p':
                    case 'q':
                    case 'w':
                    case 'y':
                    case 711:
                        cCa2 = 787;
                        break;
                    case 'e':
                        cCa2 = 769;
                        break;
                    case 'i':
                    case 305:
                        cCa = 237;
                        cCa2 = 0;
                        break;
                    case 'l':
                        cCa = 318;
                        cCa2 = 0;
                        break;
                    case 't':
                        cCa = 357;
                        cCa2 = 0;
                        break;
                    case 'u':
                        cCa = 250;
                        cCa2 = 0;
                        break;
                }
            }
            switch (cCa) {
                case 'B':
                    cCa = 768;
                    break;
                case 'C':
                    cCa = 784;
                    break;
                case 'E':
                    if (M.lc.l(X.cl)) {
                        cCa = 'e';
                    }
                    break;
                case 'J':
                    if (M.lc.l(X.hm)) {
                        cCa = 7615;
                    }
                    break;
                case 'W':
                    cCa = 695;
                    break;
                case 'e':
                    cCa = 601;
                    break;
                case 'f':
                    cCa = 660;
                    break;
                case 'g':
                    if (M.lc.l(X.cl)) {
                        cCa = 331;
                    }
                    break;
                case 'j':
                    int i3 = M.lc.ul[0];
                    if (i3 == 28008) {
                        cCa = 952;
                    } else if (i3 == 29548) {
                        cCa = 496;
                    }
                    break;
                case 'z':
                    int i4 = M.lc.ul[0];
                    if (i4 == 27747) {
                        cCa = 'x';
                        cCa2 = 803;
                    } else if (i4 == 28008) {
                        cCa = 967;
                    } else {
                        cCa = 7611;
                    }
                    break;
                case 180:
                    cCa = 769;
                    break;
                case 208:
                case 240:
                    cCa = 620;
                    break;
                case 222:
                case 254:
                    cCa = 411;
                    cCa2 = 789;
                    break;
                case 711:
                    cCa = 780;
                    break;
                case 10004:
                    cCa = 8730;
                    break;
            }
            sbGsb.append(cCa);
            if (cCa2 != 0) {
                if (cCa2 == 769 || cCa2 == 787) {
                    sbGsb.append(cCa2);
                } else {
                    if (cCa2 == 789 || cCa2 == 803) {
                        sbGsb.append(cCa2);
                    }
                    i = i2;
                }
            }
            i += 2;
        }
        return sbGsb.toString();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:100:0x0142  */
    /* JADX WARN: Code duplicated, block: B:1019:0x0d10  */
    /* JADX WARN: Code duplicated, block: B:101:0x0146  */
    /* JADX WARN: Code duplicated, block: B:1021:0x0d14  */
    /* JADX WARN: Code duplicated, block: B:1023:0x0d18  */
    /* JADX WARN: Code duplicated, block: B:1025:0x0d1c  */
    /* JADX WARN: Code duplicated, block: B:1026:0x0d1e  */
    /* JADX WARN: Code duplicated, block: B:1028:0x0d22  */
    /* JADX WARN: Code duplicated, block: B:102:0x014a  */
    /* JADX WARN: Code duplicated, block: B:1030:0x0d26  */
    /* JADX WARN: Code duplicated, block: B:1031:0x0d29  */
    /* JADX WARN: Code duplicated, block: B:1032:0x0d2c  */
    /* JADX WARN: Code duplicated, block: B:1034:0x0d31  */
    /* JADX WARN: Code duplicated, block: B:1037:0x0d3d  */
    /* JADX WARN: Code duplicated, block: B:1038:0x0d41  */
    /* JADX WARN: Code duplicated, block: B:1039:0x0d45  */
    /* JADX WARN: Code duplicated, block: B:103:0x014e  */
    /* JADX WARN: Code duplicated, block: B:1040:0x0d49  */
    /* JADX WARN: Code duplicated, block: B:1041:0x0d4d  */
    /* JADX WARN: Code duplicated, block: B:1042:0x0d51  */
    /* JADX WARN: Code duplicated, block: B:1043:0x0d55  */
    /* JADX WARN: Code duplicated, block: B:1044:0x0d59  */
    /* JADX WARN: Code duplicated, block: B:1045:0x0d5d  */
    /* JADX WARN: Code duplicated, block: B:1046:0x0d61  */
    /* JADX WARN: Code duplicated, block: B:1049:0x0d6d  */
    /* JADX WARN: Code duplicated, block: B:104:0x0152  */
    /* JADX WARN: Code duplicated, block: B:1050:0x0d71  */
    /* JADX WARN: Code duplicated, block: B:1051:0x0d75  */
    /* JADX WARN: Code duplicated, block: B:1052:0x0d79  */
    /* JADX WARN: Code duplicated, block: B:1053:0x0d7d  */
    /* JADX WARN: Code duplicated, block: B:1054:0x0d81  */
    /* JADX WARN: Code duplicated, block: B:1055:0x0d85  */
    /* JADX WARN: Code duplicated, block: B:1056:0x0d89  */
    /* JADX WARN: Code duplicated, block: B:1057:0x0d8d  */
    /* JADX WARN: Code duplicated, block: B:1058:0x0d91  */
    /* JADX WARN: Code duplicated, block: B:105:0x0156  */
    /* JADX WARN: Code duplicated, block: B:106:0x015a  */
    /* JADX WARN: Code duplicated, block: B:107:0x015e  */
    /* JADX WARN: Code duplicated, block: B:108:0x0162  */
    /* JADX WARN: Code duplicated, block: B:109:0x0166  */
    /* JADX WARN: Code duplicated, block: B:110:0x016a  */
    /* JADX WARN: Code duplicated, block: B:111:0x016e  */
    /* JADX WARN: Code duplicated, block: B:112:0x0172  */
    /* JADX WARN: Code duplicated, block: B:113:0x0176  */
    /* JADX WARN: Code duplicated, block: B:114:0x017a  */
    /* JADX WARN: Code duplicated, block: B:115:0x017e  */
    /* JADX WARN: Code duplicated, block: B:116:0x0182  */
    /* JADX WARN: Code duplicated, block: B:120:0x0192  */
    /* JADX WARN: Code duplicated, block: B:121:0x0196  */
    /* JADX WARN: Code duplicated, block: B:244:0x031c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:245:0x031e  */
    /* JADX WARN: Code duplicated, block: B:247:0x0322  */
    /* JADX WARN: Code duplicated, block: B:249:0x0326  */
    /* JADX WARN: Code duplicated, block: B:251:0x032a  */
    /* JADX WARN: Code duplicated, block: B:252:0x032c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:253:0x032e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:254:0x0330 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:255:0x0332  */
    /* JADX WARN: Code duplicated, block: B:257:0x0336  */
    /* JADX WARN: Code duplicated, block: B:259:0x033a  */
    /* JADX WARN: Code duplicated, block: B:261:0x033e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:262:0x0340 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:263:0x0342  */
    /* JADX WARN: Code duplicated, block: B:265:0x0346  */
    /* JADX WARN: Code duplicated, block: B:267:0x034a  */
    /* JADX WARN: Code duplicated, block: B:269:0x034e  */
    /* JADX WARN: Code duplicated, block: B:271:0x0352  */
    /* JADX WARN: Code duplicated, block: B:272:0x0355  */
    /* JADX WARN: Code duplicated, block: B:273:0x0358  */
    /* JADX WARN: Code duplicated, block: B:275:0x035d  */
    /* JADX WARN: Code duplicated, block: B:276:0x0361  */
    /* JADX WARN: Code duplicated, block: B:277:0x0365  */
    /* JADX WARN: Code duplicated, block: B:278:0x0369  */
    /* JADX WARN: Code duplicated, block: B:279:0x036d  */
    /* JADX WARN: Code duplicated, block: B:280:0x0371  */
    /* JADX WARN: Code duplicated, block: B:281:0x0375  */
    /* JADX WARN: Code duplicated, block: B:282:0x0379  */
    /* JADX WARN: Code duplicated, block: B:283:0x037d  */
    /* JADX WARN: Code duplicated, block: B:284:0x0381  */
    /* JADX WARN: Code duplicated, block: B:285:0x0385  */
    /* JADX WARN: Code duplicated, block: B:287:0x038f  */
    /* JADX WARN: Code duplicated, block: B:288:0x0393  */
    /* JADX WARN: Code duplicated, block: B:289:0x0397  */
    /* JADX WARN: Code duplicated, block: B:290:0x039b  */
    /* JADX WARN: Code duplicated, block: B:291:0x039f  */
    /* JADX WARN: Code duplicated, block: B:292:0x03a3  */
    /* JADX WARN: Code duplicated, block: B:293:0x03a7  */
    /* JADX WARN: Code duplicated, block: B:294:0x03ab  */
    /* JADX WARN: Code duplicated, block: B:295:0x03af  */
    /* JADX WARN: Code duplicated, block: B:296:0x03b3  */
    /* JADX WARN: Code duplicated, block: B:297:0x03b7  */
    /* JADX WARN: Code duplicated, block: B:298:0x03bb  */
    /* JADX WARN: Code duplicated, block: B:299:0x03bf  */
    /* JADX WARN: Code duplicated, block: B:318:0x03e6  */
    /* JADX WARN: Code duplicated, block: B:319:0x03ea  */
    /* JADX WARN: Code duplicated, block: B:320:0x03ee  */
    /* JADX WARN: Code duplicated, block: B:321:0x03f2  */
    /* JADX WARN: Code duplicated, block: B:322:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:323:0x03fa  */
    /* JADX WARN: Code duplicated, block: B:324:0x03fe  */
    /* JADX WARN: Code duplicated, block: B:325:0x0402  */
    /* JADX WARN: Code duplicated, block: B:326:0x0406  */
    /* JADX WARN: Code duplicated, block: B:327:0x040a  */
    /* JADX WARN: Code duplicated, block: B:328:0x040e  */
    /* JADX WARN: Code duplicated, block: B:334:0x0420  */
    /* JADX WARN: Code duplicated, block: B:336:0x0425  */
    /* JADX WARN: Code duplicated, block: B:337:0x0429  */
    /* JADX WARN: Code duplicated, block: B:338:0x042d  */
    /* JADX WARN: Code duplicated, block: B:339:0x0431  */
    /* JADX WARN: Code duplicated, block: B:340:0x0435  */
    /* JADX WARN: Code duplicated, block: B:341:0x0439  */
    /* JADX WARN: Code duplicated, block: B:342:0x043d  */
    /* JADX WARN: Code duplicated, block: B:343:0x0441  */
    /* JADX WARN: Code duplicated, block: B:344:0x0445  */
    /* JADX WARN: Code duplicated, block: B:345:0x0449  */
    /* JADX WARN: Code duplicated, block: B:346:0x044d  */
    /* JADX WARN: Code duplicated, block: B:347:0x0451  */
    /* JADX WARN: Code duplicated, block: B:348:0x0455  */
    /* JADX WARN: Code duplicated, block: B:349:0x0459  */
    /* JADX WARN: Code duplicated, block: B:350:0x045d  */
    /* JADX WARN: Code duplicated, block: B:351:0x0461  */
    /* JADX WARN: Code duplicated, block: B:352:0x0465  */
    /* JADX WARN: Code duplicated, block: B:353:0x0469  */
    /* JADX WARN: Code duplicated, block: B:354:0x046d  */
    /* JADX WARN: Code duplicated, block: B:355:0x0471  */
    /* JADX WARN: Code duplicated, block: B:356:0x0475  */
    /* JADX WARN: Code duplicated, block: B:357:0x0479  */
    /* JADX WARN: Code duplicated, block: B:364:0x0492  */
    /* JADX WARN: Code duplicated, block: B:365:0x0496  */
    /* JADX WARN: Code duplicated, block: B:374:0x04b4  */
    /* JADX WARN: Code duplicated, block: B:377:0x04be  */
    /* JADX WARN: Code duplicated, block: B:380:0x04c8  */
    /* JADX WARN: Code duplicated, block: B:383:0x04d4  */
    /* JADX WARN: Code duplicated, block: B:412:0x0524  */
    /* JADX WARN: Code duplicated, block: B:431:0x0553  */
    /* JADX WARN: Code duplicated, block: B:433:0x055b  */
    /* JADX WARN: Code duplicated, block: B:434:0x055f  */
    /* JADX WARN: Code duplicated, block: B:438:0x056f  */
    /* JADX WARN: Code duplicated, block: B:441:0x057b  */
    /* JADX WARN: Code duplicated, block: B:442:0x057f  */
    /* JADX WARN: Code duplicated, block: B:443:0x0583  */
    /* JADX WARN: Code duplicated, block: B:444:0x0587  */
    /* JADX WARN: Code duplicated, block: B:445:0x058b  */
    /* JADX WARN: Code duplicated, block: B:446:0x058f  */
    /* JADX WARN: Code duplicated, block: B:449:0x059b  */
    /* JADX WARN: Code duplicated, block: B:458:0x05bf  */
    /* JADX WARN: Code duplicated, block: B:46:0x0089  */
    /* JADX WARN: Code duplicated, block: B:479:0x05f1  */
    /* JADX WARN: Code duplicated, block: B:47:0x008d  */
    /* JADX WARN: Code duplicated, block: B:480:0x05f5  */
    /* JADX WARN: Code duplicated, block: B:484:0x0603  */
    /* JADX WARN: Code duplicated, block: B:485:0x0607  */
    /* JADX WARN: Code duplicated, block: B:489:0x0612  */
    /* JADX WARN: Code duplicated, block: B:48:0x0091  */
    /* JADX WARN: Code duplicated, block: B:490:0x0616  */
    /* JADX WARN: Code duplicated, block: B:493:0x061f  */
    /* JADX WARN: Code duplicated, block: B:494:0x0623  */
    /* JADX WARN: Code duplicated, block: B:508:0x065b  */
    /* JADX WARN: Code duplicated, block: B:509:0x065f  */
    /* JADX WARN: Code duplicated, block: B:510:0x0663  */
    /* JADX WARN: Code duplicated, block: B:515:0x0677  */
    /* JADX WARN: Code duplicated, block: B:517:0x067b  */
    /* JADX WARN: Code duplicated, block: B:519:0x067f  */
    /* JADX WARN: Code duplicated, block: B:51:0x009d  */
    /* JADX WARN: Code duplicated, block: B:521:0x0683  */
    /* JADX WARN: Code duplicated, block: B:523:0x0687  */
    /* JADX WARN: Code duplicated, block: B:525:0x068c  */
    /* JADX WARN: Code duplicated, block: B:526:0x0690  */
    /* JADX WARN: Code duplicated, block: B:527:0x0694  */
    /* JADX WARN: Code duplicated, block: B:528:0x0698  */
    /* JADX WARN: Code duplicated, block: B:529:0x069c  */
    /* JADX WARN: Code duplicated, block: B:530:0x06a0  */
    /* JADX WARN: Code duplicated, block: B:531:0x06a4  */
    /* JADX WARN: Code duplicated, block: B:532:0x06a8  */
    /* JADX WARN: Code duplicated, block: B:533:0x06ac  */
    /* JADX WARN: Code duplicated, block: B:534:0x06b0  */
    /* JADX WARN: Code duplicated, block: B:535:0x06b4  */
    /* JADX WARN: Code duplicated, block: B:537:0x06b9  */
    /* JADX WARN: Code duplicated, block: B:538:0x06bd  */
    /* JADX WARN: Code duplicated, block: B:539:0x06c1  */
    /* JADX WARN: Code duplicated, block: B:540:0x06c5  */
    /* JADX WARN: Code duplicated, block: B:541:0x06c9  */
    /* JADX WARN: Code duplicated, block: B:542:0x06cd  */
    /* JADX WARN: Code duplicated, block: B:543:0x06d1  */
    /* JADX WARN: Code duplicated, block: B:544:0x06d5  */
    /* JADX WARN: Code duplicated, block: B:545:0x06d9  */
    /* JADX WARN: Code duplicated, block: B:546:0x06dd  */
    /* JADX WARN: Code duplicated, block: B:547:0x06e1  */
    /* JADX WARN: Code duplicated, block: B:548:0x06e5  */
    /* JADX WARN: Code duplicated, block: B:549:0x06e9  */
    /* JADX WARN: Code duplicated, block: B:54:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:550:0x06ed  */
    /* JADX WARN: Code duplicated, block: B:551:0x06f1  */
    /* JADX WARN: Code duplicated, block: B:552:0x06f5  */
    /* JADX WARN: Code duplicated, block: B:553:0x06f9  */
    /* JADX WARN: Code duplicated, block: B:554:0x06fd  */
    /* JADX WARN: Code duplicated, block: B:555:0x0701  */
    /* JADX WARN: Code duplicated, block: B:558:0x070e  */
    /* JADX WARN: Code duplicated, block: B:559:0x0712  */
    /* JADX WARN: Code duplicated, block: B:560:0x0716  */
    /* JADX WARN: Code duplicated, block: B:561:0x071a  */
    /* JADX WARN: Code duplicated, block: B:564:0x0727  */
    /* JADX WARN: Code duplicated, block: B:567:0x072f  */
    /* JADX WARN: Code duplicated, block: B:568:0x0733  */
    /* JADX WARN: Code duplicated, block: B:569:0x0737 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:56:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:570:0x0739  */
    /* JADX WARN: Code duplicated, block: B:571:0x073d  */
    /* JADX WARN: Code duplicated, block: B:572:0x0741  */
    /* JADX WARN: Code duplicated, block: B:573:0x0745 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:574:0x0747  */
    /* JADX WARN: Code duplicated, block: B:575:0x074b  */
    /* JADX WARN: Code duplicated, block: B:576:0x074f  */
    /* JADX WARN: Code duplicated, block: B:577:0x0753 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:578:0x0755  */
    /* JADX WARN: Code duplicated, block: B:593:0x077b  */
    /* JADX WARN: Code duplicated, block: B:594:0x077f  */
    /* JADX WARN: Code duplicated, block: B:595:0x0783  */
    /* JADX WARN: Code duplicated, block: B:596:0x0787  */
    /* JADX WARN: Code duplicated, block: B:597:0x078b  */
    /* JADX WARN: Code duplicated, block: B:59:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:60:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:61:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:621:0x07cb  */
    /* JADX WARN: Code duplicated, block: B:623:0x07d0  */
    /* JADX WARN: Code duplicated, block: B:624:0x07d4  */
    /* JADX WARN: Code duplicated, block: B:625:0x07d8  */
    /* JADX WARN: Code duplicated, block: B:626:0x07dc  */
    /* JADX WARN: Code duplicated, block: B:627:0x07e0  */
    /* JADX WARN: Code duplicated, block: B:628:0x07e4  */
    /* JADX WARN: Code duplicated, block: B:629:0x07e8  */
    /* JADX WARN: Code duplicated, block: B:630:0x07ec  */
    /* JADX WARN: Code duplicated, block: B:631:0x07f0  */
    /* JADX WARN: Code duplicated, block: B:632:0x07f4  */
    /* JADX WARN: Code duplicated, block: B:633:0x07f8  */
    /* JADX WARN: Code duplicated, block: B:634:0x07fc  */
    /* JADX WARN: Code duplicated, block: B:635:0x0800  */
    /* JADX WARN: Code duplicated, block: B:636:0x0804  */
    /* JADX WARN: Code duplicated, block: B:637:0x0808  */
    /* JADX WARN: Code duplicated, block: B:638:0x080c  */
    /* JADX WARN: Code duplicated, block: B:639:0x0810  */
    /* JADX WARN: Code duplicated, block: B:640:0x0814  */
    /* JADX WARN: Code duplicated, block: B:641:0x0818  */
    /* JADX WARN: Code duplicated, block: B:642:0x081c  */
    /* JADX WARN: Code duplicated, block: B:643:0x0820  */
    /* JADX WARN: Code duplicated, block: B:644:0x0824  */
    /* JADX WARN: Code duplicated, block: B:647:0x0831  */
    /* JADX WARN: Code duplicated, block: B:648:0x0835  */
    /* JADX WARN: Code duplicated, block: B:649:0x0839  */
    /* JADX WARN: Code duplicated, block: B:652:0x0845  */
    /* JADX WARN: Code duplicated, block: B:655:0x0852  */
    /* JADX WARN: Code duplicated, block: B:656:0x0856  */
    /* JADX WARN: Code duplicated, block: B:659:0x0862  */
    /* JADX WARN: Code duplicated, block: B:662:0x086b  */
    /* JADX WARN: Code duplicated, block: B:663:0x086f  */
    /* JADX WARN: Code duplicated, block: B:664:0x0873  */
    /* JADX WARN: Code duplicated, block: B:671:0x088f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:672:0x0891 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:673:0x0893 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:674:0x0895  */
    /* JADX WARN: Code duplicated, block: B:676:0x0899  */
    /* JADX WARN: Code duplicated, block: B:677:0x089c  */
    /* JADX WARN: Code duplicated, block: B:678:0x089f  */
    /* JADX WARN: Code duplicated, block: B:679:0x08a2  */
    /* JADX WARN: Code duplicated, block: B:680:0x08a5  */
    /* JADX WARN: Code duplicated, block: B:682:0x08aa  */
    /* JADX WARN: Code duplicated, block: B:683:0x08ae  */
    /* JADX WARN: Code duplicated, block: B:684:0x08b2  */
    /* JADX WARN: Code duplicated, block: B:685:0x08b6  */
    /* JADX WARN: Code duplicated, block: B:686:0x08ba  */
    /* JADX WARN: Code duplicated, block: B:687:0x08be  */
    /* JADX WARN: Code duplicated, block: B:688:0x08c2  */
    /* JADX WARN: Code duplicated, block: B:689:0x08c6  */
    /* JADX WARN: Code duplicated, block: B:690:0x08ca  */
    /* JADX WARN: Code duplicated, block: B:691:0x08ce A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:692:0x08d0  */
    /* JADX WARN: Code duplicated, block: B:693:0x08d3  */
    /* JADX WARN: Code duplicated, block: B:694:0x08d6  */
    /* JADX WARN: Code duplicated, block: B:695:0x08d9  */
    /* JADX WARN: Code duplicated, block: B:696:0x08dc  */
    /* JADX WARN: Code duplicated, block: B:697:0x08df  */
    /* JADX WARN: Code duplicated, block: B:698:0x08e2  */
    /* JADX WARN: Code duplicated, block: B:699:0x08e5  */
    /* JADX WARN: Code duplicated, block: B:700:0x08e8  */
    /* JADX WARN: Code duplicated, block: B:701:0x08eb  */
    /* JADX WARN: Code duplicated, block: B:702:0x08ee  */
    /* JADX WARN: Code duplicated, block: B:703:0x08f1  */
    /* JADX WARN: Code duplicated, block: B:704:0x08f4  */
    /* JADX WARN: Code duplicated, block: B:705:0x08f7  */
    /* JADX WARN: Code duplicated, block: B:706:0x08fa  */
    /* JADX WARN: Code duplicated, block: B:707:0x08fd  */
    /* JADX WARN: Code duplicated, block: B:708:0x0900  */
    /* JADX WARN: Code duplicated, block: B:709:0x0903  */
    /* JADX WARN: Code duplicated, block: B:710:0x0906  */
    /* JADX WARN: Code duplicated, block: B:711:0x0909  */
    /* JADX WARN: Code duplicated, block: B:712:0x090c  */
    /* JADX WARN: Code duplicated, block: B:713:0x090f  */
    /* JADX WARN: Code duplicated, block: B:714:0x0912  */
    /* JADX WARN: Code duplicated, block: B:715:0x0915  */
    /* JADX WARN: Code duplicated, block: B:717:0x0920  */
    /* JADX WARN: Code duplicated, block: B:719:0x0924  */
    /* JADX WARN: Code duplicated, block: B:71:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:722:0x0930  */
    /* JADX WARN: Code duplicated, block: B:723:0x0932  */
    /* JADX WARN: Code duplicated, block: B:725:0x0936 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:726:0x0938  */
    /* JADX WARN: Code duplicated, block: B:728:0x093c  */
    /* JADX WARN: Code duplicated, block: B:72:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:730:0x0940  */
    /* JADX WARN: Code duplicated, block: B:732:0x0944  */
    /* JADX WARN: Code duplicated, block: B:734:0x0948 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:735:0x094a  */
    /* JADX WARN: Code duplicated, block: B:737:0x094e  */
    /* JADX WARN: Code duplicated, block: B:738:0x0951  */
    /* JADX WARN: Code duplicated, block: B:739:0x0954  */
    /* JADX WARN: Code duplicated, block: B:73:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:740:0x0957  */
    /* JADX WARN: Code duplicated, block: B:743:0x095d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:744:0x095f  */
    /* JADX WARN: Code duplicated, block: B:745:0x0962  */
    /* JADX WARN: Code duplicated, block: B:746:0x0965 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:747:0x0967  */
    /* JADX WARN: Code duplicated, block: B:748:0x096a  */
    /* JADX WARN: Code duplicated, block: B:749:0x096d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:750:0x096f  */
    /* JADX WARN: Code duplicated, block: B:751:0x0972  */
    /* JADX WARN: Code duplicated, block: B:752:0x0975 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:753:0x0977  */
    /* JADX WARN: Code duplicated, block: B:754:0x097a  */
    /* JADX WARN: Code duplicated, block: B:755:0x097d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:756:0x097f  */
    /* JADX WARN: Code duplicated, block: B:757:0x0982  */
    /* JADX WARN: Code duplicated, block: B:758:0x0985 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:759:0x0987  */
    /* JADX WARN: Code duplicated, block: B:760:0x098a  */
    /* JADX WARN: Code duplicated, block: B:761:0x098d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:762:0x098f  */
    /* JADX WARN: Code duplicated, block: B:763:0x0992  */
    /* JADX WARN: Code duplicated, block: B:764:0x0995  */
    /* JADX WARN: Code duplicated, block: B:767:0x09a0  */
    /* JADX WARN: Code duplicated, block: B:768:0x09a4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:770:0x09a7  */
    /* JADX WARN: Code duplicated, block: B:771:0x09aa A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:772:0x09ac  */
    /* JADX WARN: Code duplicated, block: B:773:0x09b0  */
    /* JADX WARN: Code duplicated, block: B:775:0x09bb  */
    /* JADX WARN: Code duplicated, block: B:776:0x09bf  */
    /* JADX WARN: Code duplicated, block: B:777:0x09c3  */
    /* JADX WARN: Code duplicated, block: B:779:0x09cd  */
    /* JADX WARN: Code duplicated, block: B:780:0x09d0  */
    /* JADX WARN: Code duplicated, block: B:782:0x09db  */
    /* JADX WARN: Code duplicated, block: B:783:0x09de  */
    /* JADX WARN: Code duplicated, block: B:785:0x09e3  */
    /* JADX WARN: Code duplicated, block: B:787:0x09ed  */
    /* JADX WARN: Code duplicated, block: B:788:0x09f1  */
    /* JADX WARN: Code duplicated, block: B:789:0x09f5  */
    /* JADX WARN: Code duplicated, block: B:790:0x09f9  */
    /* JADX WARN: Code duplicated, block: B:792:0x0a03  */
    /* JADX WARN: Code duplicated, block: B:793:0x0a06  */
    /* JADX WARN: Code duplicated, block: B:795:0x0a11  */
    /* JADX WARN: Code duplicated, block: B:797:0x0a16  */
    /* JADX WARN: Code duplicated, block: B:799:0x0a21  */
    /* JADX WARN: Code duplicated, block: B:800:0x0a24  */
    /* JADX WARN: Code duplicated, block: B:802:0x0a2e  */
    /* JADX WARN: Code duplicated, block: B:803:0x0a31  */
    /* JADX WARN: Code duplicated, block: B:804:0x0a33  */
    /* JADX WARN: Code duplicated, block: B:808:0x0a42  */
    /* JADX WARN: Code duplicated, block: B:810:0x0a47 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:811:0x0a49 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:812:0x0a4b  */
    /* JADX WARN: Code duplicated, block: B:813:0x0a4f  */
    /* JADX WARN: Code duplicated, block: B:814:0x0a53  */
    /* JADX WARN: Code duplicated, block: B:816:0x0a5d  */
    /* JADX WARN: Code duplicated, block: B:825:0x0a87  */
    /* JADX WARN: Code duplicated, block: B:828:0x0a94  */
    /* JADX WARN: Code duplicated, block: B:831:0x0aa1  */
    /* JADX WARN: Code duplicated, block: B:834:0x0aae  */
    /* JADX WARN: Code duplicated, block: B:835:0x0ab2  */
    /* JADX WARN: Code duplicated, block: B:838:0x0abe  */
    /* JADX WARN: Code duplicated, block: B:839:0x0ac2  */
    /* JADX WARN: Code duplicated, block: B:840:0x0ac6  */
    /* JADX WARN: Code duplicated, block: B:842:0x0ad0  */
    /* JADX WARN: Code duplicated, block: B:846:0x0adf  */
    /* JADX WARN: Code duplicated, block: B:848:0x0ae4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:849:0x0ae6  */
    /* JADX WARN: Code duplicated, block: B:850:0x0aea  */
    /* JADX WARN: Code duplicated, block: B:851:0x0aee  */
    /* JADX WARN: Code duplicated, block: B:852:0x0af2 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:853:0x0af4  */
    /* JADX WARN: Code duplicated, block: B:855:0x0af9  */
    /* JADX WARN: Code duplicated, block: B:856:0x0afd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:857:0x0aff  */
    /* JADX WARN: Code duplicated, block: B:858:0x0b03  */
    /* JADX WARN: Code duplicated, block: B:859:0x0b07 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:860:0x0b09  */
    /* JADX WARN: Code duplicated, block: B:861:0x0b0d  */
    /* JADX WARN: Code duplicated, block: B:863:0x0b17  */
    /* JADX WARN: Code duplicated, block: B:864:0x0b1a  */
    /* JADX WARN: Code duplicated, block: B:866:0x0b25  */
    /* JADX WARN: Code duplicated, block: B:867:0x0b28  */
    /* JADX WARN: Code duplicated, block: B:869:0x0b2d  */
    /* JADX WARN: Code duplicated, block: B:923:0x0bd5  */
    /* JADX WARN: Code duplicated, block: B:945:0x0c0c  */
    /* JADX WARN: Code duplicated, block: B:946:0x0c10  */
    /* JADX WARN: Code duplicated, block: B:947:0x0c14  */
    /* JADX WARN: Code duplicated, block: B:948:0x0c18  */
    /* JADX WARN: Code duplicated, block: B:949:0x0c1c  */
    /* JADX WARN: Code duplicated, block: B:950:0x0c20  */
    /* JADX WARN: Code duplicated, block: B:951:0x0c24  */
    /* JADX WARN: Code duplicated, block: B:952:0x0c28  */
    /* JADX WARN: Code duplicated, block: B:953:0x0c2c  */
    /* JADX WARN: Code duplicated, block: B:955:0x0c2f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:956:0x0c31  */
    /* JADX WARN: Code duplicated, block: B:958:0x0c35  */
    /* JADX WARN: Code duplicated, block: B:95:0x012e  */
    /* JADX WARN: Code duplicated, block: B:960:0x0c39  */
    /* JADX WARN: Code duplicated, block: B:962:0x0c3d  */
    /* JADX WARN: Code duplicated, block: B:964:0x0c41 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:965:0x0c43 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:966:0x0c45  */
    /* JADX WARN: Code duplicated, block: B:967:0x0c48  */
    /* JADX WARN: Code duplicated, block: B:968:0x0c4b  */
    /* JADX WARN: Code duplicated, block: B:96:0x0132  */
    /* JADX WARN: Code duplicated, block: B:970:0x0c50  */
    /* JADX WARN: Code duplicated, block: B:971:0x0c54  */
    /* JADX WARN: Code duplicated, block: B:972:0x0c58  */
    /* JADX WARN: Code duplicated, block: B:973:0x0c5c  */
    /* JADX WARN: Code duplicated, block: B:974:0x0c60  */
    /* JADX WARN: Code duplicated, block: B:975:0x0c64  */
    /* JADX WARN: Code duplicated, block: B:976:0x0c68  */
    /* JADX WARN: Code duplicated, block: B:977:0x0c6c  */
    /* JADX WARN: Code duplicated, block: B:978:0x0c70  */
    /* JADX WARN: Code duplicated, block: B:97:0x0136  */
    /* JADX WARN: Code duplicated, block: B:981:0x0c7d  */
    /* JADX WARN: Code duplicated, block: B:984:0x0c8a  */
    /* JADX WARN: Code duplicated, block: B:987:0x0c97  */
    /* JADX WARN: Code duplicated, block: B:988:0x0c9b  */
    /* JADX WARN: Code duplicated, block: B:989:0x0c9f  */
    /* JADX WARN: Code duplicated, block: B:98:0x013a  */
    /* JADX WARN: Code duplicated, block: B:99:0x013e  */
    public static char pdk(char c, char c2) {
        char c3;
        char c4;
        char c5;
        char c6;
        char c7;
        char c8;
        char c9;
        char c10;
        char c11;
        if (M.lc.l(X.om)) {
            return (char) 0;
        }
        if (seq && M.lc.seq()) {
            c4 = c;
            c3 = c2;
        } else {
            c3 = c;
            c4 = c2;
        }
        char lowerCase = Character.toLowerCase(c3);
        boolean z = lowerCase != c3;
        boolean zEs = M.lc.es();
        if (c4 != 183) {
            if (c4 == 184) {
                switch (lowerCase) {
                    case 'a':
                        c5 = 230;
                        break;
                    case 'c':
                        c5 = 231;
                        break;
                    case 'e':
                        if (!M.lc.l(X.di)) {
                            c5 = 553;
                        } else {
                            c5 = 234;
                        }
                        break;
                    case 'h':
                        c5 = 7721;
                        break;
                    case 'i':
                        c5 = 303;
                        break;
                    case 'k':
                        c5 = 311;
                        break;
                    case 'l':
                        c5 = 316;
                        break;
                    case 'o':
                        c5 = !M.lc.l(X.di) ? (char) 339 : (char) 629;
                        break;
                    case 'r':
                        c5 = 343;
                        break;
                    case 's':
                        c5 = 351;
                        break;
                    case 't':
                        c5 = 355;
                        break;
                    case 'x':
                        c5 = 7689;
                        break;
                    case 1072:
                        c5 = 1237;
                        break;
                    case 1075:
                        c5 = 1173;
                        break;
                    case 1077:
                        c5 = 1108;
                        break;
                    case 1079:
                        c5 = 1177;
                        break;
                    case 1082:
                        c5 = 1220;
                        break;
                    case 1083:
                        c5 = 1299;
                        break;
                    case 1085:
                        c5 = 1224;
                        break;
                    case 1089:
                        c5 = 1195;
                        break;
                    case 1093:
                        c5 = 1277;
                        break;
                    case 1095:
                        c5 = 1213;
                        break;
                    case 1103:
                        c5 = 1305;
                        break;
                    default:
                        c5 = 0;
                        break;
                }
            } else {
                char c12 = 243;
                if (c4 != 710) {
                    c5 = 'i';
                    if (c4 == 711) {
                        if (lowerCase == 'a') {
                            c6 = 462;
                        } else if (lowerCase == 'l') {
                            c6 = 318;
                        } else if (lowerCase == 'z') {
                            c6 = 382;
                        } else if (lowerCase == 252) {
                            c6 = 474;
                        } else if (lowerCase == 305) {
                            c6 = 464;
                        } else if (lowerCase == 1080) {
                            c6 = 1143;
                        } else if (lowerCase == 'n') {
                            c6 = M.lc.l(X.did) ? (char) 331 : (char) 328;
                        } else if (lowerCase == 'o') {
                            c6 = 466;
                        } else if (lowerCase == 1082) {
                            c6 = 1135;
                        } else if (lowerCase == 1083) {
                            c6 = 1301;
                        } else if (lowerCase == 1091) {
                            c6 = 1309;
                        } else if (lowerCase != 1092) {
                            switch (lowerCase) {
                                case 'c':
                                    c6 = 269;
                                    break;
                                case 'd':
                                    c6 = 271;
                                    break;
                                case 'e':
                                    c6 = 283;
                                    break;
                                default:
                                    switch (lowerCase) {
                                        case 'g':
                                            c6 = !M.lc.l(X.bl1) ? (char) 487 : (char) 285;
                                            break;
                                        case 'h':
                                            c6 = 543;
                                            break;
                                        case 'i':
                                            c6 = 464;
                                            break;
                                        default:
                                            switch (lowerCase) {
                                                case 'r':
                                                    c6 = 345;
                                                    break;
                                                case 's':
                                                    c6 = 353;
                                                    break;
                                                case 't':
                                                    c6 = 357;
                                                    break;
                                                case 'u':
                                                    c6 = !M.lc.l(X.cs) ? (char) 468 : (char) 367;
                                                    break;
                                                default:
                                                    switch (lowerCase) {
                                                        case 1086:
                                                            c6 = 1121;
                                                            break;
                                                        case 1087:
                                                            c6 = 1137;
                                                            break;
                                                        case 1088:
                                                            c6 = 1303;
                                                            break;
                                                        default:
                                                            c6 = 0;
                                                            break;
                                                    }
                                                    break;
                                            }
                                            break;
                                    }
                                    break;
                            }
                        } else {
                            c6 = 1139;
                        }
                        if (M.lc.ul[0] == 30316) {
                            if (lowerCase == 'a') {
                                c5 = 257;
                            } else if (lowerCase == 'e') {
                                c5 = 275;
                            } else if (lowerCase != 'g') {
                                if (lowerCase != 'i') {
                                    if (lowerCase == 'n') {
                                        c5 = 326;
                                    } else if (lowerCase == 'u') {
                                        c5 = 363;
                                    } else if (lowerCase != 305) {
                                        if (lowerCase == 'k') {
                                            c5 = 311;
                                        } else if (lowerCase == 'l') {
                                            c5 = 316;
                                        }
                                    }
                                }
                                c5 = 299;
                            } else {
                                c5 = 291;
                            }
                        }
                        c5 = c6;
                    } else if (c4 == 769) {
                        c7 = 0;
                        if (!M.lc.l(X.pdu)) {
                            c5 = c7;
                        } else if (lowerCase != 'y') {
                            if (lowerCase != 'z') {
                                if (M.lc.l(X.di)) {
                                    c8 = 382;
                                } else if (M.lc.l(X.did)) {
                                    c8 = 380;
                                } else {
                                    c8 = 378;
                                }
                                c5 = c8;
                            } else if (lowerCase != 225) {
                                if (lowerCase != 226) {
                                    c5 = 7845;
                                } else if (lowerCase != 233) {
                                    if (lowerCase != 234) {
                                        c5 = 7871;
                                    } else if (lowerCase != 243) {
                                        c5 = z ? (char) 210 : (char) 242;
                                    } else if (lowerCase != 244) {
                                        switch (lowerCase) {
                                            case 'a':
                                                if (z) {
                                                    c5 = 225;
                                                } else {
                                                    c5 = 193;
                                                }
                                                break;
                                            case 'b':
                                                c5 = 384;
                                                break;
                                            case 'c':
                                                if (M.lc.l(X.fr) || M.lc.l(X.vec)) {
                                                    c9 = 231;
                                                } else {
                                                    c9 = 263;
                                                }
                                                c5 = c9;
                                                break;
                                            case 'd':
                                                c5 = 273;
                                                break;
                                            case 'e':
                                                c5 = 233;
                                                break;
                                            case 'f':
                                                c5 = 402;
                                                break;
                                            case 'g':
                                                if (M.lc.l(X.di)) {
                                                    c5 = 291;
                                                } else {
                                                    c5 = 287;
                                                }
                                                break;
                                            case 'h':
                                                if (M.lc.l(X.sa1)) {
                                                    c5 = 7717;
                                                } else {
                                                    c5 = 7715;
                                                }
                                                break;
                                            case 'i':
                                                if (M.lc.l(X.did)) {
                                                    c5 = 237;
                                                } else {
                                                    c5 = 297;
                                                }
                                                break;
                                            case 'j':
                                                if (M.lc.l(X.did)) {
                                                    c5 = 331;
                                                } else {
                                                    c5 = 309;
                                                }
                                                break;
                                            default:
                                                switch (lowerCase) {
                                                    case 'l':
                                                        if (zEs) {
                                                            if (!M.lc.l(X.pl) || M.lc.l(X.szl) || M.lc.l(X.di)) {
                                                                c5 = 322;
                                                            } else {
                                                                c5 = !M.lc.l(X.oka) ? (char) 314 : (char) 411;
                                                            }
                                                        } else if (z) {
                                                            c5 = 7735;
                                                        } else {
                                                            c5 = 7734;
                                                        }
                                                        break;
                                                    case 'm':
                                                        c5 = 7745;
                                                        break;
                                                    case 'n':
                                                        if (M.lc.l(X.sa1)) {
                                                            c10 = 7749;
                                                        } else if (M.lc.l(X.wo)) {
                                                            c10 = 331;
                                                        } else if (zEs || M.lc.l(X.did)) {
                                                            c10 = 241;
                                                        } else {
                                                            c10 = 324;
                                                        }
                                                        c5 = c10;
                                                        break;
                                                    case 'o':
                                                        if (M.lc.l(X.di)) {
                                                            c12 = 596;
                                                        } else if (M.lc.l(X.did)) {
                                                            c12 = 245;
                                                        }
                                                        c5 = c12;
                                                        break;
                                                    default:
                                                        switch (lowerCase) {
                                                            case 'r':
                                                                c5 = 341;
                                                                break;
                                                            case 's':
                                                                c5 = 347;
                                                                break;
                                                            case 't':
                                                                if (M.lc.l(X.di)) {
                                                                    c5 = 359;
                                                                } else {
                                                                    c5 = 357;
                                                                }
                                                                break;
                                                            case 'u':
                                                                if (M.lc.l(X.di)) {
                                                                    c11 = 252;
                                                                } else if (M.lc.l(X.did)) {
                                                                    c11 = 361;
                                                                } else {
                                                                    c11 = 250;
                                                                }
                                                                c5 = c11;
                                                                break;
                                                            default:
                                                                switch (lowerCase) {
                                                                    case 'w':
                                                                        if (M.lc.l(X.oka)) {
                                                                            c5 = 7811;
                                                                        } else {
                                                                            c5 = 695;
                                                                        }
                                                                        break;
                                                                    case 231:
                                                                        c5 = 7689;
                                                                        break;
                                                                    case 237:
                                                                        if (z) {
                                                                            c5 = 236;
                                                                        } else {
                                                                            c5 = 204;
                                                                        }
                                                                        break;
                                                                    case 250:
                                                                        if (zEs) {
                                                                            c11 = 252;
                                                                        } else {
                                                                            c11 = 249;
                                                                        }
                                                                        c5 = c11;
                                                                        break;
                                                                    case 252:
                                                                        c5 = 472;
                                                                        break;
                                                                    case 259:
                                                                        c5 = 7855;
                                                                        break;
                                                                    case 305:
                                                                        if (!M.lc.l(X.di)) {
                                                                            c5 = 237;
                                                                        }
                                                                        break;
                                                                    case 417:
                                                                        c5 = 7899;
                                                                        break;
                                                                    case 432:
                                                                        c5 = 7913;
                                                                        break;
                                                                    case 713:
                                                                    case 728:
                                                                        c5 = 1;
                                                                        break;
                                                                    case 945:
                                                                        if (c4 == 8189) {
                                                                            c5 = 940;
                                                                        } else {
                                                                            c5 = 8049;
                                                                        }
                                                                        break;
                                                                    case 949:
                                                                        if (c4 == 8189) {
                                                                            c5 = 941;
                                                                        } else {
                                                                            c5 = 8051;
                                                                        }
                                                                        break;
                                                                    case 951:
                                                                        if (c4 == 8189) {
                                                                            c5 = 942;
                                                                        } else {
                                                                            c5 = 8053;
                                                                        }
                                                                        break;
                                                                    case 953:
                                                                        if (c4 == 8189) {
                                                                            c5 = 943;
                                                                        } else {
                                                                            c5 = 8055;
                                                                        }
                                                                        break;
                                                                    case 959:
                                                                        if (c4 == 8189) {
                                                                            c5 = 972;
                                                                        } else {
                                                                            c5 = 8057;
                                                                        }
                                                                        break;
                                                                    case 965:
                                                                        if (c4 == 8189) {
                                                                            c5 = 973;
                                                                        } else {
                                                                            c5 = 8059;
                                                                        }
                                                                        break;
                                                                    case 969:
                                                                        if (c4 == 8189) {
                                                                            c5 = 974;
                                                                        } else {
                                                                            c5 = 8061;
                                                                        }
                                                                        break;
                                                                    case 8115:
                                                                        c5 = 8116;
                                                                        break;
                                                                    case 8131:
                                                                        c5 = 8132;
                                                                        break;
                                                                    case 8179:
                                                                        c5 = 8180;
                                                                        break;
                                                                    default:
                                                                        c5 = c7;
                                                                        break;
                                                                }
                                                                break;
                                                        }
                                                        break;
                                                }
                                                break;
                                        }
                                    } else {
                                        c5 = 7889;
                                    }
                                } else if (z) {
                                    c5 = 200;
                                } else {
                                    c5 = 232;
                                }
                            } else if (z) {
                                c5 = 192;
                            } else {
                                c5 = 224;
                            }
                        } else if (M.lc.l(X.did)) {
                            c5 = 255;
                        } else {
                            c5 = 253;
                        }
                    } else if (c4 != 770) {
                        if (c4 != 776) {
                            if (c4 == 777) {
                                switch (lowerCase) {
                                    case 'a':
                                        c5 = 7843;
                                        break;
                                    case 'e':
                                        c5 = 7867;
                                        break;
                                    case 'i':
                                        c5 = 7881;
                                        break;
                                    case 'o':
                                        c5 = 7887;
                                        break;
                                    case 'u':
                                        c5 = 7911;
                                        break;
                                    case 'y':
                                        c5 = 7927;
                                        break;
                                    case 226:
                                        c5 = 7849;
                                        break;
                                    case 234:
                                        c5 = 7875;
                                        break;
                                    case 244:
                                        c5 = 7893;
                                        break;
                                    case 259:
                                        c5 = 7859;
                                        break;
                                    case 417:
                                        c5 = 7903;
                                        break;
                                    case 432:
                                        c5 = 7917;
                                        break;
                                    default:
                                        c5 = 0;
                                        break;
                                }
                            } else if (c4 == 832) {
                                switch (lowerCase) {
                                    case 'a':
                                        c5 = 224;
                                        break;
                                    case 'c':
                                        if (M.lc.l(X.mt)) {
                                            c5 = 231;
                                        } else {
                                            c5 = 267;
                                        }
                                        break;
                                    case 'e':
                                        if (M.lc.l(X.oka)) {
                                            c5 = 232;
                                        } else {
                                            c5 = 601;
                                        }
                                        break;
                                    case 'g':
                                        c5 = 289;
                                        break;
                                    case 'h':
                                        if (M.lc.l(X.mt)) {
                                            c5 = 0;
                                        } else {
                                            c5 = 295;
                                        }
                                        break;
                                    case 'i':
                                    case 305:
                                        c5 = 236;
                                        break;
                                    case 'l':
                                        if (M.lc.l(X.vec)) {
                                            c5 = 620;
                                        } else {
                                            c5 = 322;
                                        }
                                        break;
                                    case 'n':
                                        c5 = 241;
                                        break;
                                    case 'o':
                                        c5 = 242;
                                        break;
                                    case 'u':
                                        c5 = 249;
                                        break;
                                    case 'w':
                                        c5 = 7809;
                                        break;
                                    case 'y':
                                        c5 = 7923;
                                        break;
                                    case 'z':
                                        c5 = 380;
                                        break;
                                    case 226:
                                        c5 = 7847;
                                        break;
                                    case 234:
                                        c5 = 7873;
                                        break;
                                    case 244:
                                        c5 = 7891;
                                        break;
                                    case 252:
                                        c5 = 476;
                                        break;
                                    case 259:
                                        c5 = 7857;
                                        break;
                                    case 417:
                                        c5 = 7901;
                                        break;
                                    case 432:
                                        c5 = 7915;
                                        break;
                                    case 713:
                                    case 728:
                                        c5 = 1;
                                        break;
                                    case 945:
                                        c5 = 8048;
                                        break;
                                    case 949:
                                        c5 = 8050;
                                        break;
                                    case 951:
                                        c5 = 8052;
                                        break;
                                    case 953:
                                        c5 = 8054;
                                        break;
                                    case 959:
                                        c5 = 8056;
                                        break;
                                    case 965:
                                        c5 = 8058;
                                        break;
                                    case 969:
                                        c5 = 8060;
                                        break;
                                    case 1077:
                                        c5 = 1104;
                                        break;
                                    case 1080:
                                        c5 = 1117;
                                        break;
                                    case 1082:
                                        c5 = 1311;
                                        break;
                                    case 1088:
                                        c5 = 1167;
                                        break;
                                    case 1095:
                                        c5 = 1209;
                                        break;
                                    case 1103:
                                        c5 = 1129;
                                        break;
                                    case 8115:
                                        c5 = 8114;
                                        break;
                                    case 8131:
                                        c5 = 8130;
                                        break;
                                    case 8179:
                                        c5 = 8178;
                                        break;
                                    default:
                                        c5 = 0;
                                        break;
                                }
                            } else if (c4 == 833) {
                                c7 = 0;
                                if (!M.lc.l(X.pdu)) {
                                    c5 = c7;
                                } else if (lowerCase != 'y') {
                                    if (lowerCase != 'z') {
                                        if (M.lc.l(X.di)) {
                                            c8 = 382;
                                        } else if (M.lc.l(X.did)) {
                                            c8 = 380;
                                        } else {
                                            c8 = 378;
                                        }
                                        c5 = c8;
                                    } else if (lowerCase != 225) {
                                        if (lowerCase != 226) {
                                            c5 = 7845;
                                        } else if (lowerCase != 233) {
                                            if (lowerCase != 234) {
                                                c5 = 7871;
                                            } else if (lowerCase != 243) {
                                                c5 = z ? (char) 210 : (char) 242;
                                            } else if (lowerCase != 244) {
                                                switch (lowerCase) {
                                                    case 'a':
                                                        if (z) {
                                                            c5 = 225;
                                                        } else {
                                                            c5 = 193;
                                                        }
                                                        break;
                                                    case 'b':
                                                        c5 = 384;
                                                        break;
                                                    case 'c':
                                                        if (M.lc.l(X.fr)) {
                                                            c9 = 231;
                                                        } else {
                                                            c9 = 231;
                                                        }
                                                        c5 = c9;
                                                        break;
                                                    case 'd':
                                                        c5 = 273;
                                                        break;
                                                    case 'e':
                                                        c5 = 233;
                                                        break;
                                                    case 'f':
                                                        c5 = 402;
                                                        break;
                                                    case 'g':
                                                        if (M.lc.l(X.di)) {
                                                            c5 = 291;
                                                        } else {
                                                            c5 = 287;
                                                        }
                                                        break;
                                                    case 'h':
                                                        if (M.lc.l(X.sa1)) {
                                                            c5 = 7717;
                                                        } else {
                                                            c5 = 7715;
                                                        }
                                                        break;
                                                    case 'i':
                                                        if (M.lc.l(X.did)) {
                                                            c5 = 237;
                                                        } else {
                                                            c5 = 297;
                                                        }
                                                        break;
                                                    case 'j':
                                                        if (M.lc.l(X.did)) {
                                                            c5 = 331;
                                                        } else {
                                                            c5 = 309;
                                                        }
                                                        break;
                                                    default:
                                                        switch (lowerCase) {
                                                            case 'l':
                                                                if (zEs) {
                                                                    if (!M.lc.l(X.pl)) {
                                                                        c5 = 322;
                                                                    } else {
                                                                        c5 = 322;
                                                                    }
                                                                } else if (z) {
                                                                    c5 = 7735;
                                                                } else {
                                                                    c5 = 7734;
                                                                }
                                                                break;
                                                            case 'm':
                                                                c5 = 7745;
                                                                break;
                                                            case 'n':
                                                                if (M.lc.l(X.sa1)) {
                                                                    c10 = 7749;
                                                                } else if (M.lc.l(X.wo)) {
                                                                    c10 = 331;
                                                                } else if (zEs) {
                                                                    c10 = 241;
                                                                } else {
                                                                    c10 = 241;
                                                                }
                                                                c5 = c10;
                                                                break;
                                                            case 'o':
                                                                if (M.lc.l(X.di)) {
                                                                    c12 = 596;
                                                                } else if (M.lc.l(X.did)) {
                                                                    c12 = 245;
                                                                }
                                                                c5 = c12;
                                                                break;
                                                            default:
                                                                switch (lowerCase) {
                                                                    case 'r':
                                                                        c5 = 341;
                                                                        break;
                                                                    case 's':
                                                                        c5 = 347;
                                                                        break;
                                                                    case 't':
                                                                        if (M.lc.l(X.di)) {
                                                                            c5 = 359;
                                                                        } else {
                                                                            c5 = 357;
                                                                        }
                                                                        break;
                                                                    case 'u':
                                                                        if (M.lc.l(X.di)) {
                                                                            c11 = 252;
                                                                        } else if (M.lc.l(X.did)) {
                                                                            c11 = 361;
                                                                        } else {
                                                                            c11 = 250;
                                                                        }
                                                                        c5 = c11;
                                                                        break;
                                                                    default:
                                                                        switch (lowerCase) {
                                                                            case 'w':
                                                                                if (M.lc.l(X.oka)) {
                                                                                    c5 = 7811;
                                                                                } else {
                                                                                    c5 = 695;
                                                                                }
                                                                                break;
                                                                            case 231:
                                                                                c5 = 7689;
                                                                                break;
                                                                            case 237:
                                                                                if (z) {
                                                                                    c5 = 236;
                                                                                } else {
                                                                                    c5 = 204;
                                                                                }
                                                                                break;
                                                                            case 250:
                                                                                if (zEs) {
                                                                                    c11 = 252;
                                                                                } else {
                                                                                    c11 = 249;
                                                                                }
                                                                                c5 = c11;
                                                                                break;
                                                                            case 252:
                                                                                c5 = 472;
                                                                                break;
                                                                            case 259:
                                                                                c5 = 7855;
                                                                                break;
                                                                            case 305:
                                                                                if (!M.lc.l(X.di)) {
                                                                                    c5 = 237;
                                                                                }
                                                                                break;
                                                                            case 417:
                                                                                c5 = 7899;
                                                                                break;
                                                                            case 432:
                                                                                c5 = 7913;
                                                                                break;
                                                                            case 713:
                                                                            case 728:
                                                                                c5 = 1;
                                                                                break;
                                                                            case 945:
                                                                                if (c4 == 8189) {
                                                                                    c5 = 940;
                                                                                } else {
                                                                                    c5 = 8049;
                                                                                }
                                                                                break;
                                                                            case 949:
                                                                                if (c4 == 8189) {
                                                                                    c5 = 941;
                                                                                } else {
                                                                                    c5 = 8051;
                                                                                }
                                                                                break;
                                                                            case 951:
                                                                                if (c4 == 8189) {
                                                                                    c5 = 942;
                                                                                } else {
                                                                                    c5 = 8053;
                                                                                }
                                                                                break;
                                                                            case 953:
                                                                                if (c4 == 8189) {
                                                                                    c5 = 943;
                                                                                } else {
                                                                                    c5 = 8055;
                                                                                }
                                                                                break;
                                                                            case 959:
                                                                                if (c4 == 8189) {
                                                                                    c5 = 972;
                                                                                } else {
                                                                                    c5 = 8057;
                                                                                }
                                                                                break;
                                                                            case 965:
                                                                                if (c4 == 8189) {
                                                                                    c5 = 973;
                                                                                } else {
                                                                                    c5 = 8059;
                                                                                }
                                                                                break;
                                                                            case 969:
                                                                                if (c4 == 8189) {
                                                                                    c5 = 974;
                                                                                } else {
                                                                                    c5 = 8061;
                                                                                }
                                                                                break;
                                                                            case 8115:
                                                                                c5 = 8116;
                                                                                break;
                                                                            case 8131:
                                                                                c5 = 8132;
                                                                                break;
                                                                            case 8179:
                                                                                c5 = 8180;
                                                                                break;
                                                                            default:
                                                                                c5 = c7;
                                                                                break;
                                                                        }
                                                                        break;
                                                                }
                                                                break;
                                                        }
                                                        break;
                                                }
                                            } else {
                                                c5 = 7889;
                                            }
                                        } else if (z) {
                                            c5 = 200;
                                        } else {
                                            c5 = 232;
                                        }
                                    } else if (z) {
                                        c5 = 192;
                                    } else {
                                        c5 = 224;
                                    }
                                } else if (M.lc.l(X.did)) {
                                    c5 = 255;
                                } else {
                                    c5 = 253;
                                }
                            } else if (c4 != 2674) {
                                if (c4 != 2675) {
                                    switch (c4) {
                                        case '^':
                                            if (M.l.pp) {
                                                if (M.lc.l(X.pdu)) {
                                                    if (lowerCase != 'n') {
                                                        if (lowerCase != 'o') {
                                                            if (lowerCase != 224) {
                                                                if (lowerCase != 225) {
                                                                    if (lowerCase != 232) {
                                                                        if (lowerCase != 233) {
                                                                            if (lowerCase != 242) {
                                                                                if (lowerCase != 243) {
                                                                                    switch (lowerCase) {
                                                                                        case 'a':
                                                                                            c5 = 226;
                                                                                            break;
                                                                                        case 'b':
                                                                                            if (M.lc.l(X.jra)) {
                                                                                                c5 = 384;
                                                                                            }
                                                                                            break;
                                                                                        case 'c':
                                                                                            if (!M.lc.l(X.jra)) {
                                                                                                c5 = 265;
                                                                                            } else {
                                                                                                c5 = 269;
                                                                                            }
                                                                                            break;
                                                                                        case 'd':
                                                                                            if (M.lc.l(X.jra)) {
                                                                                                c5 = 273;
                                                                                            }
                                                                                            break;
                                                                                        case 'e':
                                                                                            c5 = 234;
                                                                                            break;
                                                                                        default:
                                                                                            switch (lowerCase) {
                                                                                                case 'g':
                                                                                                    c5 = 285;
                                                                                                    break;
                                                                                                case 'h':
                                                                                                    c5 = 293;
                                                                                                    break;
                                                                                                case 'i':
                                                                                                    c5 = 238;
                                                                                                    break;
                                                                                                case 'j':
                                                                                                    c5 = 309;
                                                                                                    break;
                                                                                                default:
                                                                                                    switch (lowerCase) {
                                                                                                        case 's':
                                                                                                            c5 = 349;
                                                                                                            break;
                                                                                                        case 'u':
                                                                                                            c5 = 251;
                                                                                                            break;
                                                                                                        case 'w':
                                                                                                            c5 = 373;
                                                                                                            break;
                                                                                                        case 'y':
                                                                                                            c5 = 375;
                                                                                                            break;
                                                                                                        case 227:
                                                                                                            c5 = 7851;
                                                                                                            break;
                                                                                                        case 245:
                                                                                                            c5 = 7895;
                                                                                                            break;
                                                                                                        case 305:
                                                                                                            c5 = 238;
                                                                                                            break;
                                                                                                        case 1079:
                                                                                                            c5 = 1249;
                                                                                                            break;
                                                                                                        case 1086:
                                                                                                            c5 = 1259;
                                                                                                            break;
                                                                                                        case 1091:
                                                                                                            c5 = 1267;
                                                                                                            break;
                                                                                                        case 7843:
                                                                                                            c5 = 7849;
                                                                                                            break;
                                                                                                        case 7867:
                                                                                                            c5 = 7875;
                                                                                                            break;
                                                                                                        case 7869:
                                                                                                            c5 = 7877;
                                                                                                            break;
                                                                                                        case 7887:
                                                                                                            c5 = 7893;
                                                                                                            break;
                                                                                                    }
                                                                                                    break;
                                                                                            }
                                                                                            break;
                                                                                    }
                                                                                } else {
                                                                                    c5 = 7889;
                                                                                    break;
                                                                                }
                                                                            } else {
                                                                                c5 = 7891;
                                                                                break;
                                                                            }
                                                                        } else {
                                                                            c5 = 7871;
                                                                            break;
                                                                        }
                                                                    } else {
                                                                        c5 = 7873;
                                                                        break;
                                                                    }
                                                                } else {
                                                                    c5 = 7845;
                                                                    break;
                                                                }
                                                            } else {
                                                                c5 = 7847;
                                                                break;
                                                            }
                                                        } else {
                                                            c5 = 244;
                                                            break;
                                                        }
                                                    } else {
                                                        if (M.lc.l(X.jra)) {
                                                            c5 = 241;
                                                        }
                                                        break;
                                                    }
                                                }
                                            }
                                            c5 = 0;
                                            break;
                                        case '`':
                                            if (M.l.pp) {
                                                switch (lowerCase) {
                                                    case 'a':
                                                        c5 = 224;
                                                        break;
                                                    case 'c':
                                                        if (M.lc.l(X.mt)) {
                                                            c5 = 231;
                                                        } else {
                                                            c5 = 267;
                                                        }
                                                        break;
                                                    case 'e':
                                                        if (M.lc.l(X.oka)) {
                                                            c5 = 232;
                                                        } else {
                                                            c5 = 601;
                                                        }
                                                        break;
                                                    case 'g':
                                                        c5 = 289;
                                                        break;
                                                    case 'h':
                                                        if (M.lc.l(X.mt)) {
                                                            c5 = 0;
                                                        } else {
                                                            c5 = 295;
                                                        }
                                                        break;
                                                    case 'i':
                                                    case 305:
                                                        c5 = 236;
                                                        break;
                                                    case 'l':
                                                        if (M.lc.l(X.vec)) {
                                                            c5 = 620;
                                                        } else {
                                                            c5 = 322;
                                                        }
                                                        break;
                                                    case 'n':
                                                        c5 = 241;
                                                        break;
                                                    case 'o':
                                                        c5 = 242;
                                                        break;
                                                    case 'u':
                                                        c5 = 249;
                                                        break;
                                                    case 'w':
                                                        c5 = 7809;
                                                        break;
                                                    case 'y':
                                                        c5 = 7923;
                                                        break;
                                                    case 'z':
                                                        c5 = 380;
                                                        break;
                                                    case 226:
                                                        c5 = 7847;
                                                        break;
                                                    case 234:
                                                        c5 = 7873;
                                                        break;
                                                    case 244:
                                                        c5 = 7891;
                                                        break;
                                                    case 252:
                                                        c5 = 476;
                                                        break;
                                                    case 259:
                                                        c5 = 7857;
                                                        break;
                                                    case 417:
                                                        c5 = 7901;
                                                        break;
                                                    case 432:
                                                        c5 = 7915;
                                                        break;
                                                    case 713:
                                                    case 728:
                                                        c5 = 1;
                                                        break;
                                                    case 945:
                                                        c5 = 8048;
                                                        break;
                                                    case 949:
                                                        c5 = 8050;
                                                        break;
                                                    case 951:
                                                        c5 = 8052;
                                                        break;
                                                    case 953:
                                                        c5 = 8054;
                                                        break;
                                                    case 959:
                                                        c5 = 8056;
                                                        break;
                                                    case 965:
                                                        c5 = 8058;
                                                        break;
                                                    case 969:
                                                        c5 = 8060;
                                                        break;
                                                    case 1077:
                                                        c5 = 1104;
                                                        break;
                                                    case 1080:
                                                        c5 = 1117;
                                                        break;
                                                    case 1082:
                                                        c5 = 1311;
                                                        break;
                                                    case 1088:
                                                        c5 = 1167;
                                                        break;
                                                    case 1095:
                                                        c5 = 1209;
                                                        break;
                                                    case 1103:
                                                        c5 = 1129;
                                                        break;
                                                    case 8115:
                                                        c5 = 8114;
                                                        break;
                                                    case 8131:
                                                        c5 = 8130;
                                                        break;
                                                    case 8179:
                                                        c5 = 8178;
                                                        break;
                                                    default:
                                                        c5 = 0;
                                                        break;
                                                }
                                            } else {
                                                c5 = 0;
                                                break;
                                            }
                                            break;
                                        case 'x':
                                            if (M.lc.l(X.eo)) {
                                                if (lowerCase == 'c') {
                                                    c5 = 265;
                                                    break;
                                                } else if (lowerCase == 'j') {
                                                    c5 = 309;
                                                    break;
                                                } else if (lowerCase == 's') {
                                                    c5 = 349;
                                                    break;
                                                } else if (lowerCase == 'u') {
                                                    c5 = 365;
                                                    break;
                                                } else if (lowerCase == 'g') {
                                                    c5 = 285;
                                                    break;
                                                } else if (lowerCase == 'h') {
                                                    c5 = 293;
                                                    break;
                                                }
                                            }
                                            c5 = 0;
                                            break;
                                        case 168:
                                            if (lowerCase == 'n') {
                                                if (lowerCase == 'o') {
                                                    if (lowerCase == 249) {
                                                        if (lowerCase != 250) {
                                                            switch (lowerCase) {
                                                                case 'a':
                                                                    c5 = 228;
                                                                    break;
                                                                case 'e':
                                                                    c5 = 235;
                                                                    break;
                                                                case 'l':
                                                                    c5 = 320;
                                                                    break;
                                                                case 305:
                                                                    c5 = 239;
                                                                    break;
                                                                case 363:
                                                                    c5 = 470;
                                                                    break;
                                                                case 468:
                                                                    c5 = 474;
                                                                    break;
                                                                case 713:
                                                                case 728:
                                                                    c5 = 1;
                                                                    break;
                                                                case 953:
                                                                    c5 = 970;
                                                                    break;
                                                                case 965:
                                                                    c5 = 971;
                                                                    break;
                                                                case 1086:
                                                                    c5 = 1255;
                                                                    break;
                                                                case 1091:
                                                                    c5 = 1265;
                                                                    break;
                                                                case 1095:
                                                                    c5 = 1269;
                                                                    break;
                                                                case 1099:
                                                                    c5 = 1273;
                                                                    break;
                                                                case 1103:
                                                                    c5 = 1131;
                                                                    break;
                                                                case 1576:
                                                                    c5 = 1659;
                                                                    break;
                                                                case 1580:
                                                                case 1670:
                                                                    c5 = 1668;
                                                                    break;
                                                                case 1583:
                                                                    c5 = 1674;
                                                                    break;
                                                                case 1586:
                                                                    c5 = 1881;
                                                                    break;
                                                                case 1604:
                                                                    c5 = 1898;
                                                                    break;
                                                                case 1606:
                                                                    c5 = 1896;
                                                                    break;
                                                                case 1705:
                                                                    c5 = 1890;
                                                                    break;
                                                                case 1711:
                                                                    c5 = 1715;
                                                                    break;
                                                                default:
                                                                    switch (lowerCase) {
                                                                        case 'g':
                                                                            c5 = 289;
                                                                            break;
                                                                        case 'h':
                                                                            c5 = 7719;
                                                                            break;
                                                                        case 'i':
                                                                            c5 = 239;
                                                                            break;
                                                                        case 'j':
                                                                            c5 = 307;
                                                                            break;
                                                                        default:
                                                                            switch (lowerCase) {
                                                                                case 's':
                                                                                    if (z) {
                                                                                        c5 = 223;
                                                                                    } else {
                                                                                        c5 = 7838;
                                                                                    }
                                                                                    break;
                                                                                case 't':
                                                                                    c5 = 7831;
                                                                                    break;
                                                                                case 'u':
                                                                                    c5 = 252;
                                                                                    break;
                                                                                default:
                                                                                    switch (lowerCase) {
                                                                                        case 'w':
                                                                                            c5 = 7813;
                                                                                            break;
                                                                                        case 'x':
                                                                                            c5 = 7821;
                                                                                            break;
                                                                                        case 'y':
                                                                                            c5 = 255;
                                                                                            break;
                                                                                        case 'z':
                                                                                            c5 = 380;
                                                                                            break;
                                                                                        default:
                                                                                            switch (lowerCase) {
                                                                                                case 1077:
                                                                                                    c5 = 1105;
                                                                                                    break;
                                                                                                case 1078:
                                                                                                    c5 = 1245;
                                                                                                    break;
                                                                                                case 1079:
                                                                                                    c5 = 1247;
                                                                                                    break;
                                                                                                case 1080:
                                                                                                    c5 = 1253;
                                                                                                    break;
                                                                                                case 1081:
                                                                                                    c5 = 1111;
                                                                                                    break;
                                                                                                default:
                                                                                                    c5 = 0;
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
                                                            c5 = 472;
                                                            break;
                                                        }
                                                    } else {
                                                        c5 = 476;
                                                        break;
                                                    }
                                                } else {
                                                    c5 = 246;
                                                    break;
                                                }
                                            } else {
                                                c5 = 331;
                                                break;
                                            }
                                            break;
                                        case 175:
                                            switch (lowerCase) {
                                                case 'a':
                                                    if (z) {
                                                        c5 = 257;
                                                    } else {
                                                        c5 = 256;
                                                    }
                                                    break;
                                                case 'b':
                                                    c5 = 384;
                                                    break;
                                                case 'd':
                                                    c5 = 273;
                                                    break;
                                                case 'e':
                                                    if (z) {
                                                        c5 = 275;
                                                    } else {
                                                        c5 = 274;
                                                    }
                                                    break;
                                                case 'g':
                                                    c5 = 7713;
                                                    break;
                                                case 'h':
                                                    c5 = 295;
                                                    break;
                                                case 'i':
                                                case 305:
                                                    if (z) {
                                                        c5 = 299;
                                                    } else {
                                                        c5 = 298;
                                                    }
                                                    break;
                                                case 'k':
                                                    c5 = 7733;
                                                    break;
                                                case 'l':
                                                case 7735:
                                                    c5 = 7737;
                                                    break;
                                                case 'n':
                                                    if (M.l.iast) {
                                                        c5 = 7753;
                                                    } else {
                                                        c5 = 241;
                                                    }
                                                    break;
                                                case 'o':
                                                    if (M.lc.l(X.jra)) {
                                                        c5 = 333;
                                                    } else {
                                                        c5 = 417;
                                                    }
                                                    break;
                                                case 'r':
                                                case 7771:
                                                    c5 = 7773;
                                                    break;
                                                case 's':
                                                    c5 = 347;
                                                    break;
                                                case 't':
                                                    c5 = 7791;
                                                    break;
                                                case 'u':
                                                    if (M.lc.l(X.jra)) {
                                                        c5 = 363;
                                                    } else {
                                                        c5 = 432;
                                                    }
                                                    break;
                                                case 'y':
                                                    c5 = 563;
                                                    break;
                                                case 230:
                                                    c5 = 483;
                                                    break;
                                                case 252:
                                                    c5 = 470;
                                                    break;
                                                case 945:
                                                    c5 = 8113;
                                                    break;
                                                case 953:
                                                    c5 = 8145;
                                                    break;
                                                case 965:
                                                    c5 = 8161;
                                                    break;
                                                case 1075:
                                                    c5 = 1275;
                                                    break;
                                                case 1076:
                                                    c5 = 1106;
                                                    break;
                                                case 1077:
                                                    c5 = 1123;
                                                    break;
                                                case 1080:
                                                    c5 = 1251;
                                                    break;
                                                case 1082:
                                                    c5 = 1183;
                                                    break;
                                                case 1085:
                                                    c5 = 1189;
                                                    break;
                                                case 1086:
                                                    c5 = 1151;
                                                    break;
                                                case 1089:
                                                    c5 = 1293;
                                                    break;
                                                case 1091:
                                                    c5 = 1263;
                                                    break;
                                                case 1093:
                                                    c5 = 1279;
                                                    break;
                                                case 1095:
                                                    c5 = 1115;
                                                    break;
                                                case 1103:
                                                    c5 = 1127;
                                                    break;
                                                default:
                                                    c5 = 0;
                                                    break;
                                            }
                                            break;
                                        case 180:
                                        case 8189:
                                            if (lowerCase != 1075) {
                                                c7 = 1107;
                                            } else if (lowerCase != 1090) {
                                                c7 = 1205;
                                            } else if (lowerCase != 1095) {
                                                c7 = 1228;
                                            } else if (lowerCase != 1096) {
                                                switch (lowerCase) {
                                                    case 1080:
                                                        c7 = 1141;
                                                        break;
                                                    case 1081:
                                                        c7 = 1163;
                                                        break;
                                                    case 1082:
                                                        c7 = 1116;
                                                        break;
                                                    case 1083:
                                                        c7 = 1222;
                                                        break;
                                                    case 1084:
                                                        c7 = 1230;
                                                        break;
                                                    case 1085:
                                                        c7 = 1226;
                                                        break;
                                                    default:
                                                        c7 = 0;
                                                        break;
                                                }
                                            } else {
                                                c7 = 1211;
                                            }
                                            if (!M.lc.l(X.pdu)) {
                                                if (lowerCase != 'y') {
                                                    if (lowerCase != 'z') {
                                                        if (lowerCase != 225) {
                                                            if (lowerCase != 226) {
                                                                if (lowerCase != 233) {
                                                                    if (lowerCase != 234) {
                                                                        if (lowerCase != 243) {
                                                                            if (lowerCase != 244) {
                                                                                switch (lowerCase) {
                                                                                    case 'a':
                                                                                        if (z) {
                                                                                            c5 = 225;
                                                                                        } else {
                                                                                            c5 = 193;
                                                                                        }
                                                                                        break;
                                                                                    case 'b':
                                                                                        c5 = 384;
                                                                                        break;
                                                                                    case 'c':
                                                                                        if (M.lc.l(X.fr)) {
                                                                                            c9 = 231;
                                                                                        } else {
                                                                                            c9 = 231;
                                                                                        }
                                                                                        c5 = c9;
                                                                                        break;
                                                                                    case 'd':
                                                                                        c5 = 273;
                                                                                        break;
                                                                                    case 'e':
                                                                                        c5 = 233;
                                                                                        break;
                                                                                    case 'f':
                                                                                        c5 = 402;
                                                                                        break;
                                                                                    case 'g':
                                                                                        if (M.lc.l(X.di)) {
                                                                                            c5 = 291;
                                                                                        } else {
                                                                                            c5 = 287;
                                                                                        }
                                                                                        break;
                                                                                    case 'h':
                                                                                        if (M.lc.l(X.sa1)) {
                                                                                            c5 = 7717;
                                                                                        } else {
                                                                                            c5 = 7715;
                                                                                        }
                                                                                        break;
                                                                                    case 'i':
                                                                                        if (M.lc.l(X.did)) {
                                                                                            c5 = 237;
                                                                                        } else {
                                                                                            c5 = 297;
                                                                                        }
                                                                                        break;
                                                                                    case 'j':
                                                                                        if (M.lc.l(X.did)) {
                                                                                            c5 = 331;
                                                                                        } else {
                                                                                            c5 = 309;
                                                                                        }
                                                                                        break;
                                                                                    default:
                                                                                        switch (lowerCase) {
                                                                                            case 'l':
                                                                                                if (zEs) {
                                                                                                    if (!M.lc.l(X.pl)) {
                                                                                                        c5 = 322;
                                                                                                    } else {
                                                                                                        c5 = 322;
                                                                                                    }
                                                                                                } else if (z) {
                                                                                                    c5 = 7735;
                                                                                                } else {
                                                                                                    c5 = 7734;
                                                                                                }
                                                                                                break;
                                                                                            case 'm':
                                                                                                c5 = 7745;
                                                                                                break;
                                                                                            case 'n':
                                                                                                if (M.lc.l(X.sa1)) {
                                                                                                    c10 = 7749;
                                                                                                } else if (M.lc.l(X.wo)) {
                                                                                                    c10 = 331;
                                                                                                } else if (zEs) {
                                                                                                    c10 = 241;
                                                                                                } else {
                                                                                                    c10 = 241;
                                                                                                }
                                                                                                c5 = c10;
                                                                                                break;
                                                                                            case 'o':
                                                                                                if (M.lc.l(X.di)) {
                                                                                                    c12 = 596;
                                                                                                } else if (M.lc.l(X.did)) {
                                                                                                    c12 = 245;
                                                                                                }
                                                                                                c5 = c12;
                                                                                                break;
                                                                                            default:
                                                                                                switch (lowerCase) {
                                                                                                    case 'r':
                                                                                                        c5 = 341;
                                                                                                        break;
                                                                                                    case 's':
                                                                                                        c5 = 347;
                                                                                                        break;
                                                                                                    case 't':
                                                                                                        if (M.lc.l(X.di)) {
                                                                                                            c5 = 359;
                                                                                                        } else {
                                                                                                            c5 = 357;
                                                                                                        }
                                                                                                        break;
                                                                                                    case 'u':
                                                                                                        if (M.lc.l(X.di)) {
                                                                                                            c11 = 252;
                                                                                                        } else if (M.lc.l(X.did)) {
                                                                                                            c11 = 361;
                                                                                                        } else {
                                                                                                            c11 = 250;
                                                                                                        }
                                                                                                        c5 = c11;
                                                                                                        break;
                                                                                                    default:
                                                                                                        switch (lowerCase) {
                                                                                                            case 'w':
                                                                                                                if (M.lc.l(X.oka)) {
                                                                                                                    c5 = 7811;
                                                                                                                } else {
                                                                                                                    c5 = 695;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 231:
                                                                                                                c5 = 7689;
                                                                                                                break;
                                                                                                            case 237:
                                                                                                                if (z) {
                                                                                                                    c5 = 236;
                                                                                                                } else {
                                                                                                                    c5 = 204;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 250:
                                                                                                                if (zEs) {
                                                                                                                    c11 = 252;
                                                                                                                } else {
                                                                                                                    c11 = 249;
                                                                                                                }
                                                                                                                c5 = c11;
                                                                                                                break;
                                                                                                            case 252:
                                                                                                                c5 = 472;
                                                                                                                break;
                                                                                                            case 259:
                                                                                                                c5 = 7855;
                                                                                                                break;
                                                                                                            case 305:
                                                                                                                if (!M.lc.l(X.di)) {
                                                                                                                    c5 = 237;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 417:
                                                                                                                c5 = 7899;
                                                                                                                break;
                                                                                                            case 432:
                                                                                                                c5 = 7913;
                                                                                                                break;
                                                                                                            case 713:
                                                                                                            case 728:
                                                                                                                c5 = 1;
                                                                                                                break;
                                                                                                            case 945:
                                                                                                                if (c4 == 8189) {
                                                                                                                    c5 = 940;
                                                                                                                } else {
                                                                                                                    c5 = 8049;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 949:
                                                                                                                if (c4 == 8189) {
                                                                                                                    c5 = 941;
                                                                                                                } else {
                                                                                                                    c5 = 8051;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 951:
                                                                                                                if (c4 == 8189) {
                                                                                                                    c5 = 942;
                                                                                                                } else {
                                                                                                                    c5 = 8053;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 953:
                                                                                                                if (c4 == 8189) {
                                                                                                                    c5 = 943;
                                                                                                                } else {
                                                                                                                    c5 = 8055;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 959:
                                                                                                                if (c4 == 8189) {
                                                                                                                    c5 = 972;
                                                                                                                } else {
                                                                                                                    c5 = 8057;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 965:
                                                                                                                if (c4 == 8189) {
                                                                                                                    c5 = 973;
                                                                                                                } else {
                                                                                                                    c5 = 8059;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 969:
                                                                                                                if (c4 == 8189) {
                                                                                                                    c5 = 974;
                                                                                                                } else {
                                                                                                                    c5 = 8061;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 8115:
                                                                                                                c5 = 8116;
                                                                                                                break;
                                                                                                            case 8131:
                                                                                                                c5 = 8132;
                                                                                                                break;
                                                                                                            case 8179:
                                                                                                                c5 = 8180;
                                                                                                                break;
                                                                                                            default:
                                                                                                                c5 = c7;
                                                                                                                break;
                                                                                                        }
                                                                                                        break;
                                                                                                }
                                                                                                break;
                                                                                        }
                                                                                        break;
                                                                                }
                                                                            } else {
                                                                                c5 = 7889;
                                                                                break;
                                                                            }
                                                                        } else {
                                                                            c5 = z ? (char) 210 : (char) 242;
                                                                            break;
                                                                        }
                                                                    } else {
                                                                        c5 = 7871;
                                                                        break;
                                                                    }
                                                                } else {
                                                                    if (z) {
                                                                        c5 = 232;
                                                                    } else {
                                                                        c5 = 200;
                                                                    }
                                                                    break;
                                                                }
                                                            } else {
                                                                c5 = 7845;
                                                                break;
                                                            }
                                                        } else {
                                                            if (z) {
                                                                c5 = 224;
                                                            } else {
                                                                c5 = 192;
                                                            }
                                                            break;
                                                        }
                                                    } else {
                                                        if (M.lc.l(X.di)) {
                                                            c8 = 382;
                                                        } else if (M.lc.l(X.did)) {
                                                            c8 = 380;
                                                        } else {
                                                            c8 = 378;
                                                        }
                                                        c5 = c8;
                                                        break;
                                                    }
                                                } else {
                                                    if (M.lc.l(X.did)) {
                                                        c5 = 253;
                                                    } else {
                                                        c5 = 255;
                                                    }
                                                    break;
                                                }
                                            } else {
                                                c5 = c7;
                                                break;
                                            }
                                            break;
                                        case 728:
                                            if (M.lc.l(X.tk)) {
                                                if (lowerCase == 'a') {
                                                    c5 = 228;
                                                } else if (lowerCase == 'c') {
                                                    c5 = 231;
                                                } else if (lowerCase == 'e') {
                                                    c5 = 601;
                                                } else if (lowerCase == 'g') {
                                                    c5 = 287;
                                                } else if (lowerCase == 'i') {
                                                    c5 = z ? (char) 304 : (char) 305;
                                                } else if (lowerCase == 's') {
                                                    c5 = 351;
                                                } else if (lowerCase == 'u') {
                                                    c5 = 252;
                                                } else if (lowerCase == 305) {
                                                    if (z) {
                                                        c5 = 304;
                                                    }
                                                } else if (lowerCase == 'n') {
                                                    c5 = 328;
                                                } else if (lowerCase == 'o') {
                                                    c5 = 246;
                                                } else if (lowerCase == 'y') {
                                                    c5 = 253;
                                                } else if (lowerCase == 'z') {
                                                    c5 = 382;
                                                } else {
                                                    c5 = 0;
                                                }
                                                break;
                                            } else {
                                                switch (lowerCase) {
                                                    case 'a':
                                                        c5 = 259;
                                                        break;
                                                    case 'e':
                                                        c5 = 277;
                                                        break;
                                                    case 'g':
                                                        c5 = 287;
                                                        break;
                                                    case 'i':
                                                    case 305:
                                                        c5 = 301;
                                                        break;
                                                    case 'o':
                                                        c5 = 335;
                                                        break;
                                                    case 'u':
                                                        c5 = 365;
                                                        break;
                                                    case 224:
                                                        c5 = 7857;
                                                        break;
                                                    case 225:
                                                        c5 = 7855;
                                                        break;
                                                    case 227:
                                                        c5 = 7861;
                                                        break;
                                                    case 713:
                                                    case 728:
                                                        c5 = 1;
                                                        break;
                                                    case 945:
                                                        c5 = 8112;
                                                        break;
                                                    case 953:
                                                        c5 = 8144;
                                                        break;
                                                    case 965:
                                                        c5 = 8160;
                                                        break;
                                                    case 1072:
                                                        c5 = 1233;
                                                        break;
                                                    case 1076:
                                                        c5 = 1283;
                                                        break;
                                                    case 1077:
                                                        c5 = 1239;
                                                        break;
                                                    case 1078:
                                                        c5 = 1218;
                                                        break;
                                                    case 1079:
                                                        c5 = 1297;
                                                        break;
                                                    case 1083:
                                                        c5 = 1289;
                                                        break;
                                                    case 1085:
                                                        c5 = 1291;
                                                        break;
                                                    case 1086:
                                                        c5 = 1149;
                                                        break;
                                                    case 1090:
                                                        c5 = 1295;
                                                        break;
                                                    case 1091:
                                                        c5 = 1118;
                                                        break;
                                                    case 7841:
                                                        c5 = 7863;
                                                        break;
                                                    case 7843:
                                                        c5 = 7859;
                                                        break;
                                                    default:
                                                        c5 = 0;
                                                        break;
                                                }
                                            }
                                            break;
                                        case 729:
                                            if (lowerCase == 305) {
                                                c5 = 305;
                                                break;
                                            } else if (lowerCase != 1072) {
                                                if (lowerCase != 1075) {
                                                    if (lowerCase != 1078) {
                                                        if (lowerCase != 1080) {
                                                            if (lowerCase != 1082) {
                                                                if (lowerCase != 1103) {
                                                                    switch (lowerCase) {
                                                                        case 'a':
                                                                            c5 = 551;
                                                                            break;
                                                                        case 'b':
                                                                            c5 = 7683;
                                                                            break;
                                                                        case 'c':
                                                                            c5 = 267;
                                                                            break;
                                                                        case 'd':
                                                                            c5 = 7691;
                                                                            break;
                                                                        case 'e':
                                                                            c5 = 279;
                                                                            break;
                                                                        case 'f':
                                                                            c5 = 7711;
                                                                            break;
                                                                        case 'g':
                                                                            c5 = 289;
                                                                            break;
                                                                        case 'h':
                                                                            c5 = 7715;
                                                                            break;
                                                                        case 'i':
                                                                            c5 = 305;
                                                                            break;
                                                                        case 'j':
                                                                            c5 = 307;
                                                                            break;
                                                                        default:
                                                                            switch (lowerCase) {
                                                                                case 'l':
                                                                                    c5 = 320;
                                                                                    break;
                                                                                case 'm':
                                                                                    c5 = 7745;
                                                                                    break;
                                                                                case 'n':
                                                                                    c5 = 7749;
                                                                                    break;
                                                                                case 'o':
                                                                                    c5 = 559;
                                                                                    break;
                                                                                case 'p':
                                                                                    c5 = 7767;
                                                                                    break;
                                                                                default:
                                                                                    switch (lowerCase) {
                                                                                        case 'r':
                                                                                            c5 = 7769;
                                                                                            break;
                                                                                        case 's':
                                                                                            c5 = 7777;
                                                                                            break;
                                                                                        case 't':
                                                                                            c5 = 7787;
                                                                                            break;
                                                                                        case 'u':
                                                                                            c5 = 7909;
                                                                                            break;
                                                                                        case 'v':
                                                                                            c5 = 7807;
                                                                                            break;
                                                                                        case 'w':
                                                                                            c5 = 7815;
                                                                                            break;
                                                                                        case 'x':
                                                                                            c5 = 7819;
                                                                                            break;
                                                                                        case 'y':
                                                                                            c5 = 7823;
                                                                                            break;
                                                                                        case 'z':
                                                                                            c5 = 380;
                                                                                            break;
                                                                                        default:
                                                                                            c5 = 0;
                                                                                            break;
                                                                                    }
                                                                                    break;
                                                                            }
                                                                            break;
                                                                    }
                                                                } else {
                                                                    c5 = 1133;
                                                                    break;
                                                                }
                                                            } else {
                                                                c5 = 1181;
                                                                break;
                                                            }
                                                        } else {
                                                            c5 = 1110;
                                                            break;
                                                        }
                                                    } else {
                                                        c5 = 1112;
                                                        break;
                                                    }
                                                } else {
                                                    c5 = 1169;
                                                    break;
                                                }
                                            } else {
                                                c5 = 1241;
                                                break;
                                            }
                                            break;
                                        case 730:
                                            if (lowerCase == 'a') {
                                                c5 = 229;
                                            } else if (lowerCase == 'e') {
                                                c5 = 601;
                                            } else if (lowerCase == 'o') {
                                                c5 = 248;
                                            } else if (lowerCase == 'u') {
                                                c5 = 367;
                                            } else if (lowerCase == 1072) {
                                                c5 = 1243;
                                            } else if (lowerCase == 1078) {
                                                c5 = 1119;
                                            } else if (lowerCase == 1085) {
                                                c5 = 1114;
                                            } else if (lowerCase == 1091) {
                                                c5 = 1145;
                                            } else if (lowerCase == 1082) {
                                                c5 = 1307;
                                            } else if (lowerCase == 1083) {
                                                c5 = 1113;
                                            } else {
                                                c5 = 0;
                                            }
                                            break;
                                        case 731:
                                        case 808:
                                            switch (lowerCase) {
                                                case 'a':
                                                    c5 = !z ? (char) 261 : (char) 260;
                                                    break;
                                                case 'c':
                                                    c5 = 231;
                                                    break;
                                                case 'd':
                                                    c5 = 7697;
                                                    break;
                                                case 'e':
                                                    c5 = 281;
                                                    break;
                                                case 'i':
                                                case 305:
                                                    if (!z) {
                                                        c5 = 303;
                                                    } else {
                                                        c5 = 302;
                                                    }
                                                    break;
                                                case 'l':
                                                    if (!z) {
                                                        c5 = 322;
                                                    } else {
                                                        c5 = 321;
                                                    }
                                                    break;
                                                case 'n':
                                                    if (!z) {
                                                        c5 = 7753;
                                                    } else {
                                                        c5 = 7752;
                                                    }
                                                    break;
                                                case 'o':
                                                    c5 = !z ? (char) 491 : (char) 490;
                                                    break;
                                                case 'u':
                                                    c5 = !z ? (char) 371 : (char) 370;
                                                    break;
                                                case 'x':
                                                    c5 = 7689;
                                                    break;
                                                case 'z':
                                                    c5 = 380;
                                                    break;
                                                case 1079:
                                                    c5 = 1285;
                                                    break;
                                                case 1082:
                                                    c5 = 1153;
                                                    break;
                                                case 1093:
                                                    c5 = 1193;
                                                    break;
                                                case 1095:
                                                    c5 = 1215;
                                                    break;
                                                default:
                                                    c5 = 0;
                                                    break;
                                            }
                                            break;
                                        case 732:
                                            switch (lowerCase) {
                                                case 'a':
                                                    c5 = 227;
                                                    break;
                                                case 'i':
                                                case 305:
                                                    c5 = 297;
                                                    break;
                                                case 'l':
                                                    c5 = 619;
                                                    break;
                                                case 'n':
                                                    c5 = 241;
                                                    break;
                                                case 'o':
                                                    c5 = 245;
                                                    break;
                                                case 'u':
                                                    c5 = 361;
                                                    break;
                                                case 226:
                                                    c5 = 7851;
                                                    break;
                                                case 234:
                                                    c5 = 7877;
                                                    break;
                                                case 244:
                                                    c5 = 7895;
                                                    break;
                                                case 259:
                                                    c5 = 7861;
                                                    break;
                                                case 417:
                                                    c5 = 7905;
                                                    break;
                                                case 432:
                                                    c5 = 7919;
                                                    break;
                                                case 945:
                                                    c5 = 8118;
                                                    break;
                                                case 951:
                                                    c5 = 8134;
                                                    break;
                                                case 953:
                                                    c5 = 8150;
                                                    break;
                                                case 965:
                                                    c5 = 8166;
                                                    break;
                                                case 969:
                                                    c5 = 8182;
                                                    break;
                                                case 1079:
                                                    c5 = 1109;
                                                    break;
                                                case 1082:
                                                    c5 = 1185;
                                                    break;
                                                case 1083:
                                                    c5 = 1313;
                                                    break;
                                                case 1085:
                                                    c5 = 1315;
                                                    break;
                                                case 1086:
                                                    c5 = 1257;
                                                    break;
                                                case 1087:
                                                    c5 = 1191;
                                                    break;
                                                case 1091:
                                                    c5 = 1201;
                                                    break;
                                                case 8115:
                                                    c5 = 8119;
                                                    break;
                                                case 8131:
                                                    c5 = 8135;
                                                    break;
                                                case 8179:
                                                    c5 = 8183;
                                                    break;
                                                default:
                                                    c5 = 0;
                                                    break;
                                            }
                                            break;
                                        case 733:
                                            if (lowerCase == 'o') {
                                                c5 = 337;
                                            } else if (lowerCase == 'u') {
                                                c5 = 369;
                                            } else {
                                                c5 = 0;
                                            }
                                            break;
                                        case 795:
                                            if (lowerCase == 'o') {
                                                c5 = 417;
                                            } else if (lowerCase == 'u') {
                                                c5 = 432;
                                            } else if (lowerCase == 245) {
                                                c5 = 7905;
                                            } else if (lowerCase == 361) {
                                                c5 = 7919;
                                            } else if (lowerCase == 7885) {
                                                c5 = 7907;
                                            } else if (lowerCase == 7887) {
                                                c5 = 7903;
                                            } else if (lowerCase == 7911) {
                                                c5 = 7917;
                                            } else if (lowerCase == 242) {
                                                c5 = 7901;
                                            } else if (lowerCase == 243) {
                                                c5 = 7899;
                                            } else if (lowerCase == 249) {
                                                c5 = 7915;
                                            } else if (lowerCase == 250) {
                                                c5 = 7913;
                                            } else {
                                                c5 = 0;
                                            }
                                            break;
                                        case 803:
                                            if (lowerCase == 226) {
                                                if (lowerCase == 234) {
                                                    if (lowerCase == 244) {
                                                        if (lowerCase == 259) {
                                                            if (lowerCase == 305) {
                                                                c5 = 7883;
                                                                break;
                                                            } else if (lowerCase == 417) {
                                                                if (lowerCase != 432) {
                                                                    switch (lowerCase) {
                                                                        case 'a':
                                                                            c5 = 7841;
                                                                            break;
                                                                        case 'b':
                                                                            c5 = 7685;
                                                                            break;
                                                                        case 'c':
                                                                            c5 = 267;
                                                                            break;
                                                                        case 'd':
                                                                            c5 = 7693;
                                                                            break;
                                                                        case 'e':
                                                                            c5 = 7865;
                                                                            break;
                                                                        case 'f':
                                                                            c5 = 7711;
                                                                            break;
                                                                        case 'g':
                                                                            c5 = 289;
                                                                            break;
                                                                        case 'h':
                                                                            c5 = 7717;
                                                                            break;
                                                                        case 'i':
                                                                            c5 = 7883;
                                                                            break;
                                                                        default:
                                                                            switch (lowerCase) {
                                                                                case 'k':
                                                                                    c5 = 7731;
                                                                                    break;
                                                                                case 'l':
                                                                                    if (M.lc.l(X.ca)) {
                                                                                        c5 = 7735;
                                                                                    } else {
                                                                                        c5 = 0;
                                                                                    }
                                                                                    break;
                                                                                case 'm':
                                                                                    c5 = 7747;
                                                                                    break;
                                                                                case 'n':
                                                                                    c5 = 7751;
                                                                                    break;
                                                                                case 'o':
                                                                                    c5 = 7885;
                                                                                    break;
                                                                                case 'p':
                                                                                    c5 = 7767;
                                                                                    break;
                                                                                default:
                                                                                    switch (lowerCase) {
                                                                                        case 'r':
                                                                                            c5 = 7771;
                                                                                            break;
                                                                                        case 's':
                                                                                            c5 = 7779;
                                                                                            break;
                                                                                        case 't':
                                                                                            c5 = 7789;
                                                                                            break;
                                                                                        case 'u':
                                                                                            c5 = 7909;
                                                                                            break;
                                                                                        case 'v':
                                                                                            c5 = 7807;
                                                                                            break;
                                                                                        case 'w':
                                                                                            c5 = 7817;
                                                                                            break;
                                                                                        case 'x':
                                                                                            c5 = 7819;
                                                                                            break;
                                                                                        case 'y':
                                                                                            c5 = 7925;
                                                                                            break;
                                                                                        case 'z':
                                                                                            if (M.lc.l(X.mt)) {
                                                                                                c5 = 7827;
                                                                                            } else {
                                                                                                c5 = 380;
                                                                                            }
                                                                                            break;
                                                                                        default:
                                                                                            c5 = 0;
                                                                                            break;
                                                                                    }
                                                                                    break;
                                                                            }
                                                                            break;
                                                                    }
                                                                } else {
                                                                    c5 = 7921;
                                                                    break;
                                                                }
                                                            } else {
                                                                c5 = 7907;
                                                                break;
                                                            }
                                                        } else {
                                                            c5 = 7863;
                                                            break;
                                                        }
                                                    } else {
                                                        c5 = 7897;
                                                        break;
                                                    }
                                                } else {
                                                    c5 = 7879;
                                                    break;
                                                }
                                            } else {
                                                c5 = 7853;
                                                break;
                                            }
                                            break;
                                        case 806:
                                        case 65104:
                                            if (lowerCase != 'a') {
                                                if (lowerCase != 'c') {
                                                    if (lowerCase != 'e') {
                                                        if (lowerCase != 'g') {
                                                            if (lowerCase == 'i') {
                                                                c5 = 299;
                                                                break;
                                                            } else if (lowerCase != 'z') {
                                                                if (lowerCase != 305) {
                                                                    if (lowerCase != 1082) {
                                                                        if (lowerCase != 1093) {
                                                                            if (lowerCase != 'k') {
                                                                                if (lowerCase != 'l') {
                                                                                    if (lowerCase != 'n') {
                                                                                        if (lowerCase != 'o') {
                                                                                            if (lowerCase != 1090) {
                                                                                                if (lowerCase != 1091) {
                                                                                                    if (lowerCase != 1095) {
                                                                                                        if (lowerCase != 1096) {
                                                                                                            switch (lowerCase) {
                                                                                                                case 'r':
                                                                                                                    c5 = 343;
                                                                                                                    break;
                                                                                                                case 's':
                                                                                                                    if (M.lc.l(X.lv)) {
                                                                                                                        c5 = 537;
                                                                                                                    } else {
                                                                                                                        c5 = 353;
                                                                                                                    }
                                                                                                                    break;
                                                                                                                case 't':
                                                                                                                    c5 = 539;
                                                                                                                    break;
                                                                                                                case 'u':
                                                                                                                    c5 = 363;
                                                                                                                    break;
                                                                                                                default:
                                                                                                                    switch (lowerCase) {
                                                                                                                        case 1075:
                                                                                                                            c5 = 1271;
                                                                                                                            break;
                                                                                                                        case 1076:
                                                                                                                            c5 = 1281;
                                                                                                                            break;
                                                                                                                        case 1077:
                                                                                                                            c5 = 1125;
                                                                                                                            break;
                                                                                                                        case 1078:
                                                                                                                            c5 = 1175;
                                                                                                                            break;
                                                                                                                        case 1079:
                                                                                                                            c5 = 1287;
                                                                                                                            break;
                                                                                                                        case 1080:
                                                                                                                            c5 = 1231;
                                                                                                                            break;
                                                                                                                        default:
                                                                                                                            switch (lowerCase) {
                                                                                                                                case 1085:
                                                                                                                                    c5 = 1187;
                                                                                                                                    break;
                                                                                                                                case 1086:
                                                                                                                                    c5 = 1147;
                                                                                                                                    break;
                                                                                                                                case 1087:
                                                                                                                                    c5 = 1317;
                                                                                                                                    break;
                                                                                                                                default:
                                                                                                                                    c5 = 0;
                                                                                                                                    break;
                                                                                                                            }
                                                                                                                            break;
                                                                                                                    }
                                                                                                                    break;
                                                                                                            }
                                                                                                        } else {
                                                                                                            c5 = 1319;
                                                                                                            break;
                                                                                                        }
                                                                                                    } else {
                                                                                                        c5 = 1207;
                                                                                                        break;
                                                                                                    }
                                                                                                } else {
                                                                                                    c5 = 1199;
                                                                                                    break;
                                                                                                }
                                                                                            } else {
                                                                                                c5 = 1197;
                                                                                                break;
                                                                                            }
                                                                                        } else {
                                                                                            c5 = 333;
                                                                                            break;
                                                                                        }
                                                                                    } else {
                                                                                        c5 = 326;
                                                                                        break;
                                                                                    }
                                                                                } else {
                                                                                    c5 = 316;
                                                                                    break;
                                                                                }
                                                                            } else {
                                                                                c5 = 311;
                                                                                break;
                                                                            }
                                                                        } else {
                                                                            c5 = 1203;
                                                                            break;
                                                                        }
                                                                    } else {
                                                                        c5 = 1179;
                                                                        break;
                                                                    }
                                                                } else {
                                                                    c5 = 299;
                                                                    break;
                                                                }
                                                            } else {
                                                                c5 = 382;
                                                                break;
                                                            }
                                                        } else {
                                                            c5 = 291;
                                                            break;
                                                        }
                                                    } else {
                                                        c5 = 275;
                                                        break;
                                                    }
                                                } else {
                                                    c5 = 269;
                                                    break;
                                                }
                                            } else {
                                                c5 = 257;
                                                break;
                                            }
                                            break;
                                        case 1468:
                                            switch (lowerCase) {
                                                case 64298:
                                                    c5 = 64301;
                                                    break;
                                                case 64299:
                                                    c5 = 64300;
                                                    break;
                                                default:
                                                    c5 = 0;
                                                    break;
                                            }
                                            break;
                                        case 2565:
                                            if (lowerCase == 2622) {
                                                c5 = 2566;
                                            } else if (lowerCase == 2632) {
                                                c5 = 2576;
                                            } else if (lowerCase == 2636) {
                                                c5 = 2580;
                                            } else {
                                                c5 = 0;
                                            }
                                            break;
                                        case 4153:
                                            if (M.i.zw) {
                                                switch (lowerCase) {
                                                    case 4096:
                                                        c5 = 4192;
                                                        break;
                                                    case 4097:
                                                        c5 = 4193;
                                                        break;
                                                    case 4098:
                                                        c5 = 4194;
                                                        break;
                                                    case 4099:
                                                        c5 = 4195;
                                                        break;
                                                    case 4100:
                                                    case 4105:
                                                    case 4106:
                                                    case 4109:
                                                    case 4110:
                                                    case 4122:
                                                    case 4123:
                                                    default:
                                                        c5 = 0;
                                                        break;
                                                    case 4101:
                                                        c5 = 4197;
                                                        break;
                                                    case 4102:
                                                        c5 = 4198;
                                                        break;
                                                    case 4103:
                                                        c5 = 4200;
                                                        break;
                                                    case 4104:
                                                        c5 = 4201;
                                                        break;
                                                    case 4107:
                                                        c5 = 4204;
                                                        break;
                                                    case 4108:
                                                        c5 = 4205;
                                                        break;
                                                    case 4111:
                                                        c5 = 4208;
                                                        break;
                                                    case 4112:
                                                        c5 = 4209;
                                                        break;
                                                    case 4113:
                                                        c5 = 4211;
                                                        break;
                                                    case 4114:
                                                        c5 = 4213;
                                                        break;
                                                    case 4115:
                                                        c5 = 4214;
                                                        break;
                                                    case 4116:
                                                        c5 = 4215;
                                                        break;
                                                    case 4117:
                                                        c5 = 4216;
                                                        break;
                                                    case 4118:
                                                        c5 = 4217;
                                                        break;
                                                    case 4119:
                                                        c5 = 4218;
                                                        break;
                                                    case 4120:
                                                        c5 = 4219;
                                                        break;
                                                    case 4121:
                                                        c5 = 4220;
                                                        break;
                                                    case 4124:
                                                        c5 = 4229;
                                                        break;
                                                }
                                            } else {
                                                c5 = 0;
                                                break;
                                            }
                                            break;
                                        case 8157:
                                            switch (lowerCase) {
                                                case 713:
                                                case 728:
                                                    c5 = 1;
                                                    break;
                                                case 945:
                                                    c5 = 7939;
                                                    break;
                                                case 949:
                                                    c5 = 7955;
                                                    break;
                                                case 951:
                                                    c5 = 7971;
                                                    break;
                                                case 953:
                                                    c5 = 7987;
                                                    break;
                                                case 959:
                                                    c5 = 8003;
                                                    break;
                                                case 965:
                                                    c5 = 8019;
                                                    break;
                                                case 969:
                                                    c5 = 8035;
                                                    break;
                                                case 8115:
                                                    c5 = 8067;
                                                    break;
                                                case 8131:
                                                    c5 = 8083;
                                                    break;
                                                case 8179:
                                                    c5 = 8099;
                                                    break;
                                                default:
                                                    c5 = 0;
                                                    break;
                                            }
                                            break;
                                        case 8158:
                                            switch (lowerCase) {
                                                case 713:
                                                case 728:
                                                    c5 = 1;
                                                    break;
                                                case 945:
                                                    c5 = 7941;
                                                    break;
                                                case 949:
                                                    c5 = 7957;
                                                    break;
                                                case 951:
                                                    c5 = 7973;
                                                    break;
                                                case 953:
                                                    c5 = 7989;
                                                    break;
                                                case 959:
                                                    c5 = 8005;
                                                    break;
                                                case 965:
                                                    c5 = 8021;
                                                    break;
                                                case 969:
                                                    c5 = 8037;
                                                    break;
                                                case 8115:
                                                    c5 = 8069;
                                                    break;
                                                case 8131:
                                                    c5 = 8085;
                                                    break;
                                                case 8179:
                                                    c5 = 8101;
                                                    break;
                                                default:
                                                    c5 = 0;
                                                    break;
                                            }
                                            break;
                                        case 8159:
                                            if (lowerCase == 713 || lowerCase == 728) {
                                                c5 = 1;
                                            } else if (lowerCase == 945) {
                                                c5 = 7943;
                                            } else if (lowerCase == 951) {
                                                c5 = 7975;
                                            } else if (lowerCase == 953) {
                                                c5 = 7991;
                                            } else if (lowerCase == 965) {
                                                c5 = 8023;
                                            } else if (lowerCase == 969) {
                                                c5 = 8039;
                                            } else if (lowerCase == 8115) {
                                                c5 = 8071;
                                            } else if (lowerCase == 8131) {
                                                c5 = 8087;
                                            } else if (lowerCase == 8179) {
                                                c5 = 8103;
                                            } else {
                                                c5 = 0;
                                            }
                                            break;
                                        case 8173:
                                            if (lowerCase == 713 || lowerCase == 728) {
                                                c5 = 1;
                                            } else if (lowerCase == 953) {
                                                c5 = 8146;
                                            } else if (lowerCase == 965) {
                                                c5 = 8162;
                                            } else {
                                                c5 = 0;
                                            }
                                            break;
                                        case 8174:
                                            if (lowerCase == 953) {
                                                c5 = 912;
                                            } else if (lowerCase == 965) {
                                                c5 = 944;
                                            } else {
                                                c5 = 0;
                                            }
                                            break;
                                        case 8175:
                                            switch (lowerCase) {
                                                case 'a':
                                                    c5 = 224;
                                                    break;
                                                case 'c':
                                                    if (M.lc.l(X.mt)) {
                                                        c5 = 231;
                                                    } else {
                                                        c5 = 267;
                                                    }
                                                    break;
                                                case 'e':
                                                    if (M.lc.l(X.oka)) {
                                                        c5 = 232;
                                                    } else {
                                                        c5 = 601;
                                                    }
                                                    break;
                                                case 'g':
                                                    c5 = 289;
                                                    break;
                                                case 'h':
                                                    if (M.lc.l(X.mt)) {
                                                        c5 = 0;
                                                    } else {
                                                        c5 = 295;
                                                    }
                                                    break;
                                                case 'i':
                                                case 305:
                                                    c5 = 236;
                                                    break;
                                                case 'l':
                                                    if (M.lc.l(X.vec)) {
                                                        c5 = 620;
                                                    } else {
                                                        c5 = 322;
                                                    }
                                                    break;
                                                case 'n':
                                                    c5 = 241;
                                                    break;
                                                case 'o':
                                                    c5 = 242;
                                                    break;
                                                case 'u':
                                                    c5 = 249;
                                                    break;
                                                case 'w':
                                                    c5 = 7809;
                                                    break;
                                                case 'y':
                                                    c5 = 7923;
                                                    break;
                                                case 'z':
                                                    c5 = 380;
                                                    break;
                                                case 226:
                                                    c5 = 7847;
                                                    break;
                                                case 234:
                                                    c5 = 7873;
                                                    break;
                                                case 244:
                                                    c5 = 7891;
                                                    break;
                                                case 252:
                                                    c5 = 476;
                                                    break;
                                                case 259:
                                                    c5 = 7857;
                                                    break;
                                                case 417:
                                                    c5 = 7901;
                                                    break;
                                                case 432:
                                                    c5 = 7915;
                                                    break;
                                                case 713:
                                                case 728:
                                                    c5 = 1;
                                                    break;
                                                case 945:
                                                    c5 = 8048;
                                                    break;
                                                case 949:
                                                    c5 = 8050;
                                                    break;
                                                case 951:
                                                    c5 = 8052;
                                                    break;
                                                case 953:
                                                    c5 = 8054;
                                                    break;
                                                case 959:
                                                    c5 = 8056;
                                                    break;
                                                case 965:
                                                    c5 = 8058;
                                                    break;
                                                case 969:
                                                    c5 = 8060;
                                                    break;
                                                case 1077:
                                                    c5 = 1104;
                                                    break;
                                                case 1080:
                                                    c5 = 1117;
                                                    break;
                                                case 1082:
                                                    c5 = 1311;
                                                    break;
                                                case 1088:
                                                    c5 = 1167;
                                                    break;
                                                case 1095:
                                                    c5 = 1209;
                                                    break;
                                                case 1103:
                                                    c5 = 1129;
                                                    break;
                                                case 8115:
                                                    c5 = 8114;
                                                    break;
                                                case 8131:
                                                    c5 = 8130;
                                                    break;
                                                case 8179:
                                                    c5 = 8178;
                                                    break;
                                                default:
                                                    c5 = 0;
                                                    break;
                                            }
                                            break;
                                        case 8190:
                                            switch (lowerCase) {
                                                case 713:
                                                case 728:
                                                    c5 = 1;
                                                    break;
                                                case 945:
                                                    c5 = 7937;
                                                    break;
                                                case 949:
                                                    c5 = 7953;
                                                    break;
                                                case 951:
                                                    c5 = 7969;
                                                    break;
                                                case 953:
                                                    c5 = 7985;
                                                    break;
                                                case 959:
                                                    c5 = 8001;
                                                    break;
                                                case 961:
                                                    c5 = 8165;
                                                    break;
                                                case 965:
                                                    c5 = 8017;
                                                    break;
                                                case 969:
                                                    c5 = 8033;
                                                    break;
                                                case 8115:
                                                    c5 = 8065;
                                                    break;
                                                case 8131:
                                                    c5 = 8081;
                                                    break;
                                                case 8179:
                                                    c5 = 8097;
                                                    break;
                                                default:
                                                    c5 = 0;
                                                    break;
                                            }
                                            break;
                                        default:
                                            switch (c4) {
                                                case 713:
                                                    switch (lowerCase) {
                                                        case 'a':
                                                            if (z) {
                                                                c5 = 257;
                                                            } else {
                                                                c5 = 256;
                                                            }
                                                            break;
                                                        case 'b':
                                                            c5 = 384;
                                                            break;
                                                        case 'd':
                                                            c5 = 273;
                                                            break;
                                                        case 'e':
                                                            if (z) {
                                                                c5 = 275;
                                                            } else {
                                                                c5 = 274;
                                                            }
                                                            break;
                                                        case 'g':
                                                            c5 = 7713;
                                                            break;
                                                        case 'h':
                                                            c5 = 295;
                                                            break;
                                                        case 'i':
                                                        case 305:
                                                            if (z) {
                                                                c5 = 299;
                                                            } else {
                                                                c5 = 298;
                                                            }
                                                            break;
                                                        case 'k':
                                                            c5 = 7733;
                                                            break;
                                                        case 'l':
                                                        case 7735:
                                                            c5 = 7737;
                                                            break;
                                                        case 'n':
                                                            if (M.l.iast) {
                                                                c5 = 7753;
                                                            } else {
                                                                c5 = 241;
                                                            }
                                                            break;
                                                        case 'o':
                                                            if (M.lc.l(X.jra)) {
                                                                c5 = 333;
                                                            } else {
                                                                c5 = 417;
                                                            }
                                                            break;
                                                        case 'r':
                                                        case 7771:
                                                            c5 = 7773;
                                                            break;
                                                        case 's':
                                                            c5 = 347;
                                                            break;
                                                        case 't':
                                                            c5 = 7791;
                                                            break;
                                                        case 'u':
                                                            if (M.lc.l(X.jra)) {
                                                                c5 = 363;
                                                            } else {
                                                                c5 = 432;
                                                            }
                                                            break;
                                                        case 'y':
                                                            c5 = 563;
                                                            break;
                                                        case 230:
                                                            c5 = 483;
                                                            break;
                                                        case 252:
                                                            c5 = 470;
                                                            break;
                                                        case 945:
                                                            c5 = 8113;
                                                            break;
                                                        case 953:
                                                            c5 = 8145;
                                                            break;
                                                        case 965:
                                                            c5 = 8161;
                                                            break;
                                                        case 1075:
                                                            c5 = 1275;
                                                            break;
                                                        case 1076:
                                                            c5 = 1106;
                                                            break;
                                                        case 1077:
                                                            c5 = 1123;
                                                            break;
                                                        case 1080:
                                                            c5 = 1251;
                                                            break;
                                                        case 1082:
                                                            c5 = 1183;
                                                            break;
                                                        case 1085:
                                                            c5 = 1189;
                                                            break;
                                                        case 1086:
                                                            c5 = 1151;
                                                            break;
                                                        case 1089:
                                                            c5 = 1293;
                                                            break;
                                                        case 1091:
                                                            c5 = 1263;
                                                            break;
                                                        case 1093:
                                                            c5 = 1279;
                                                            break;
                                                        case 1095:
                                                            c5 = 1115;
                                                            break;
                                                        case 1103:
                                                            c5 = 1127;
                                                            break;
                                                        default:
                                                            c5 = 0;
                                                            break;
                                                    }
                                                    break;
                                                case 714:
                                                    if (lowerCase != 1075) {
                                                        c7 = 1107;
                                                    } else if (lowerCase != 1090) {
                                                        c7 = 1205;
                                                    } else if (lowerCase != 1095) {
                                                        c7 = 1228;
                                                    } else if (lowerCase != 1096) {
                                                        switch (lowerCase) {
                                                            case 1080:
                                                                c7 = 1141;
                                                                break;
                                                            case 1081:
                                                                c7 = 1163;
                                                                break;
                                                            case 1082:
                                                                c7 = 1116;
                                                                break;
                                                            case 1083:
                                                                c7 = 1222;
                                                                break;
                                                            case 1084:
                                                                c7 = 1230;
                                                                break;
                                                            case 1085:
                                                                c7 = 1226;
                                                                break;
                                                            default:
                                                                c7 = 0;
                                                                break;
                                                        }
                                                    } else {
                                                        c7 = 1211;
                                                    }
                                                    if (!M.lc.l(X.pdu)) {
                                                        if (lowerCase != 'y') {
                                                            if (lowerCase != 'z') {
                                                                if (lowerCase != 225) {
                                                                    if (lowerCase != 226) {
                                                                        if (lowerCase != 233) {
                                                                            if (lowerCase != 234) {
                                                                                if (lowerCase != 243) {
                                                                                    if (lowerCase != 244) {
                                                                                        switch (lowerCase) {
                                                                                            case 'a':
                                                                                                if (z) {
                                                                                                    c5 = 225;
                                                                                                } else {
                                                                                                    c5 = 193;
                                                                                                }
                                                                                                break;
                                                                                            case 'b':
                                                                                                c5 = 384;
                                                                                                break;
                                                                                            case 'c':
                                                                                                if (M.lc.l(X.fr)) {
                                                                                                    c9 = 231;
                                                                                                } else {
                                                                                                    c9 = 231;
                                                                                                }
                                                                                                c5 = c9;
                                                                                                break;
                                                                                            case 'd':
                                                                                                c5 = 273;
                                                                                                break;
                                                                                            case 'e':
                                                                                                c5 = 233;
                                                                                                break;
                                                                                            case 'f':
                                                                                                c5 = 402;
                                                                                                break;
                                                                                            case 'g':
                                                                                                if (M.lc.l(X.di)) {
                                                                                                    c5 = 291;
                                                                                                } else {
                                                                                                    c5 = 287;
                                                                                                }
                                                                                                break;
                                                                                            case 'h':
                                                                                                if (M.lc.l(X.sa1)) {
                                                                                                    c5 = 7717;
                                                                                                } else {
                                                                                                    c5 = 7715;
                                                                                                }
                                                                                                break;
                                                                                            case 'i':
                                                                                                if (M.lc.l(X.did)) {
                                                                                                    c5 = 237;
                                                                                                } else {
                                                                                                    c5 = 297;
                                                                                                }
                                                                                                break;
                                                                                            case 'j':
                                                                                                if (M.lc.l(X.did)) {
                                                                                                    c5 = 331;
                                                                                                } else {
                                                                                                    c5 = 309;
                                                                                                }
                                                                                                break;
                                                                                            default:
                                                                                                switch (lowerCase) {
                                                                                                    case 'l':
                                                                                                        if (zEs) {
                                                                                                            if (!M.lc.l(X.pl)) {
                                                                                                                c5 = 322;
                                                                                                            } else {
                                                                                                                c5 = 322;
                                                                                                            }
                                                                                                        } else if (z) {
                                                                                                            c5 = 7735;
                                                                                                        } else {
                                                                                                            c5 = 7734;
                                                                                                        }
                                                                                                        break;
                                                                                                    case 'm':
                                                                                                        c5 = 7745;
                                                                                                        break;
                                                                                                    case 'n':
                                                                                                        if (M.lc.l(X.sa1)) {
                                                                                                            c10 = 7749;
                                                                                                        } else if (M.lc.l(X.wo)) {
                                                                                                            c10 = 331;
                                                                                                        } else if (zEs) {
                                                                                                            c10 = 241;
                                                                                                        } else {
                                                                                                            c10 = 241;
                                                                                                        }
                                                                                                        c5 = c10;
                                                                                                        break;
                                                                                                    case 'o':
                                                                                                        if (M.lc.l(X.di)) {
                                                                                                            c12 = 596;
                                                                                                        } else if (M.lc.l(X.did)) {
                                                                                                            c12 = 245;
                                                                                                        }
                                                                                                        c5 = c12;
                                                                                                        break;
                                                                                                    default:
                                                                                                        switch (lowerCase) {
                                                                                                            case 'r':
                                                                                                                c5 = 341;
                                                                                                                break;
                                                                                                            case 's':
                                                                                                                c5 = 347;
                                                                                                                break;
                                                                                                            case 't':
                                                                                                                if (M.lc.l(X.di)) {
                                                                                                                    c5 = 359;
                                                                                                                } else {
                                                                                                                    c5 = 357;
                                                                                                                }
                                                                                                                break;
                                                                                                            case 'u':
                                                                                                                if (M.lc.l(X.di)) {
                                                                                                                    c11 = 252;
                                                                                                                } else if (M.lc.l(X.did)) {
                                                                                                                    c11 = 361;
                                                                                                                } else {
                                                                                                                    c11 = 250;
                                                                                                                }
                                                                                                                c5 = c11;
                                                                                                                break;
                                                                                                            default:
                                                                                                                switch (lowerCase) {
                                                                                                                    case 'w':
                                                                                                                        if (M.lc.l(X.oka)) {
                                                                                                                            c5 = 7811;
                                                                                                                        } else {
                                                                                                                            c5 = 695;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 231:
                                                                                                                        c5 = 7689;
                                                                                                                        break;
                                                                                                                    case 237:
                                                                                                                        if (z) {
                                                                                                                            c5 = 236;
                                                                                                                        } else {
                                                                                                                            c5 = 204;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 250:
                                                                                                                        if (zEs) {
                                                                                                                            c11 = 252;
                                                                                                                        } else {
                                                                                                                            c11 = 249;
                                                                                                                        }
                                                                                                                        c5 = c11;
                                                                                                                        break;
                                                                                                                    case 252:
                                                                                                                        c5 = 472;
                                                                                                                        break;
                                                                                                                    case 259:
                                                                                                                        c5 = 7855;
                                                                                                                        break;
                                                                                                                    case 305:
                                                                                                                        if (!M.lc.l(X.di)) {
                                                                                                                            c5 = 237;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 417:
                                                                                                                        c5 = 7899;
                                                                                                                        break;
                                                                                                                    case 432:
                                                                                                                        c5 = 7913;
                                                                                                                        break;
                                                                                                                    case 713:
                                                                                                                    case 728:
                                                                                                                        c5 = 1;
                                                                                                                        break;
                                                                                                                    case 945:
                                                                                                                        if (c4 == 8189) {
                                                                                                                            c5 = 940;
                                                                                                                        } else {
                                                                                                                            c5 = 8049;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 949:
                                                                                                                        if (c4 == 8189) {
                                                                                                                            c5 = 941;
                                                                                                                        } else {
                                                                                                                            c5 = 8051;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 951:
                                                                                                                        if (c4 == 8189) {
                                                                                                                            c5 = 942;
                                                                                                                        } else {
                                                                                                                            c5 = 8053;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 953:
                                                                                                                        if (c4 == 8189) {
                                                                                                                            c5 = 943;
                                                                                                                        } else {
                                                                                                                            c5 = 8055;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 959:
                                                                                                                        if (c4 == 8189) {
                                                                                                                            c5 = 972;
                                                                                                                        } else {
                                                                                                                            c5 = 8057;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 965:
                                                                                                                        if (c4 == 8189) {
                                                                                                                            c5 = 973;
                                                                                                                        } else {
                                                                                                                            c5 = 8059;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 969:
                                                                                                                        if (c4 == 8189) {
                                                                                                                            c5 = 974;
                                                                                                                        } else {
                                                                                                                            c5 = 8061;
                                                                                                                        }
                                                                                                                        break;
                                                                                                                    case 8115:
                                                                                                                        c5 = 8116;
                                                                                                                        break;
                                                                                                                    case 8131:
                                                                                                                        c5 = 8132;
                                                                                                                        break;
                                                                                                                    case 8179:
                                                                                                                        c5 = 8180;
                                                                                                                        break;
                                                                                                                    default:
                                                                                                                        c5 = c7;
                                                                                                                        break;
                                                                                                                }
                                                                                                                break;
                                                                                                        }
                                                                                                        break;
                                                                                                }
                                                                                                break;
                                                                                        }
                                                                                    } else {
                                                                                        c5 = 7889;
                                                                                        break;
                                                                                    }
                                                                                } else {
                                                                                    c5 = z ? (char) 210 : (char) 242;
                                                                                    break;
                                                                                }
                                                                            } else {
                                                                                c5 = 7871;
                                                                                break;
                                                                            }
                                                                        } else {
                                                                            if (z) {
                                                                                c5 = 232;
                                                                            } else {
                                                                                c5 = 200;
                                                                            }
                                                                            break;
                                                                        }
                                                                    } else {
                                                                        c5 = 7845;
                                                                        break;
                                                                    }
                                                                } else {
                                                                    if (z) {
                                                                        c5 = 224;
                                                                    } else {
                                                                        c5 = 192;
                                                                    }
                                                                    break;
                                                                }
                                                            } else {
                                                                if (M.lc.l(X.di)) {
                                                                    c8 = 382;
                                                                } else if (M.lc.l(X.did)) {
                                                                    c8 = 380;
                                                                } else {
                                                                    c8 = 378;
                                                                }
                                                                c5 = c8;
                                                                break;
                                                            }
                                                        } else {
                                                            if (M.lc.l(X.did)) {
                                                                c5 = 253;
                                                            } else {
                                                                c5 = 255;
                                                            }
                                                            break;
                                                        }
                                                    } else {
                                                        c5 = c7;
                                                        break;
                                                    }
                                                    break;
                                                case 715:
                                                    switch (lowerCase) {
                                                        case 'a':
                                                            c5 = 224;
                                                            break;
                                                        case 'c':
                                                            if (M.lc.l(X.mt)) {
                                                                c5 = 231;
                                                            } else {
                                                                c5 = 267;
                                                            }
                                                            break;
                                                        case 'e':
                                                            if (M.lc.l(X.oka)) {
                                                                c5 = 232;
                                                            } else {
                                                                c5 = 601;
                                                            }
                                                            break;
                                                        case 'g':
                                                            c5 = 289;
                                                            break;
                                                        case 'h':
                                                            if (M.lc.l(X.mt)) {
                                                                c5 = 0;
                                                            } else {
                                                                c5 = 295;
                                                            }
                                                            break;
                                                        case 'i':
                                                        case 305:
                                                            c5 = 236;
                                                            break;
                                                        case 'l':
                                                            if (M.lc.l(X.vec)) {
                                                                c5 = 620;
                                                            } else {
                                                                c5 = 322;
                                                            }
                                                            break;
                                                        case 'n':
                                                            c5 = 241;
                                                            break;
                                                        case 'o':
                                                            c5 = 242;
                                                            break;
                                                        case 'u':
                                                            c5 = 249;
                                                            break;
                                                        case 'w':
                                                            c5 = 7809;
                                                            break;
                                                        case 'y':
                                                            c5 = 7923;
                                                            break;
                                                        case 'z':
                                                            c5 = 380;
                                                            break;
                                                        case 226:
                                                            c5 = 7847;
                                                            break;
                                                        case 234:
                                                            c5 = 7873;
                                                            break;
                                                        case 244:
                                                            c5 = 7891;
                                                            break;
                                                        case 252:
                                                            c5 = 476;
                                                            break;
                                                        case 259:
                                                            c5 = 7857;
                                                            break;
                                                        case 417:
                                                            c5 = 7901;
                                                            break;
                                                        case 432:
                                                            c5 = 7915;
                                                            break;
                                                        case 713:
                                                        case 728:
                                                            c5 = 1;
                                                            break;
                                                        case 945:
                                                            c5 = 8048;
                                                            break;
                                                        case 949:
                                                            c5 = 8050;
                                                            break;
                                                        case 951:
                                                            c5 = 8052;
                                                            break;
                                                        case 953:
                                                            c5 = 8054;
                                                            break;
                                                        case 959:
                                                            c5 = 8056;
                                                            break;
                                                        case 965:
                                                            c5 = 8058;
                                                            break;
                                                        case 969:
                                                            c5 = 8060;
                                                            break;
                                                        case 1077:
                                                            c5 = 1104;
                                                            break;
                                                        case 1080:
                                                            c5 = 1117;
                                                            break;
                                                        case 1082:
                                                            c5 = 1311;
                                                            break;
                                                        case 1088:
                                                            c5 = 1167;
                                                            break;
                                                        case 1095:
                                                            c5 = 1209;
                                                            break;
                                                        case 1103:
                                                            c5 = 1129;
                                                            break;
                                                        case 8115:
                                                            c5 = 8114;
                                                            break;
                                                        case 8131:
                                                            c5 = 8130;
                                                            break;
                                                        case 8179:
                                                            c5 = 8178;
                                                            break;
                                                        default:
                                                            c5 = 0;
                                                            break;
                                                    }
                                                    break;
                                                case 716:
                                                    if (lowerCase != 'a') {
                                                        if (lowerCase != 'c') {
                                                            if (lowerCase != 'e') {
                                                                if (lowerCase != 'g') {
                                                                    if (lowerCase == 'i') {
                                                                        c5 = 299;
                                                                        break;
                                                                    } else if (lowerCase != 'z') {
                                                                        if (lowerCase != 305) {
                                                                            if (lowerCase != 1082) {
                                                                                if (lowerCase != 1093) {
                                                                                    if (lowerCase != 'k') {
                                                                                        if (lowerCase != 'l') {
                                                                                            if (lowerCase != 'n') {
                                                                                                if (lowerCase != 'o') {
                                                                                                    if (lowerCase != 1090) {
                                                                                                        if (lowerCase != 1091) {
                                                                                                            if (lowerCase != 1095) {
                                                                                                                if (lowerCase != 1096) {
                                                                                                                    switch (lowerCase) {
                                                                                                                        case 'r':
                                                                                                                            c5 = 343;
                                                                                                                            break;
                                                                                                                        case 's':
                                                                                                                            if (M.lc.l(X.lv)) {
                                                                                                                                c5 = 537;
                                                                                                                            } else {
                                                                                                                                c5 = 353;
                                                                                                                            }
                                                                                                                            break;
                                                                                                                        case 't':
                                                                                                                            c5 = 539;
                                                                                                                            break;
                                                                                                                        case 'u':
                                                                                                                            c5 = 363;
                                                                                                                            break;
                                                                                                                        default:
                                                                                                                            switch (lowerCase) {
                                                                                                                                case 1075:
                                                                                                                                    c5 = 1271;
                                                                                                                                    break;
                                                                                                                                case 1076:
                                                                                                                                    c5 = 1281;
                                                                                                                                    break;
                                                                                                                                case 1077:
                                                                                                                                    c5 = 1125;
                                                                                                                                    break;
                                                                                                                                case 1078:
                                                                                                                                    c5 = 1175;
                                                                                                                                    break;
                                                                                                                                case 1079:
                                                                                                                                    c5 = 1287;
                                                                                                                                    break;
                                                                                                                                case 1080:
                                                                                                                                    c5 = 1231;
                                                                                                                                    break;
                                                                                                                                default:
                                                                                                                                    switch (lowerCase) {
                                                                                                                                        case 1085:
                                                                                                                                            c5 = 1187;
                                                                                                                                            break;
                                                                                                                                        case 1086:
                                                                                                                                            c5 = 1147;
                                                                                                                                            break;
                                                                                                                                        case 1087:
                                                                                                                                            c5 = 1317;
                                                                                                                                            break;
                                                                                                                                        default:
                                                                                                                                            c5 = 0;
                                                                                                                                            break;
                                                                                                                                    }
                                                                                                                                    break;
                                                                                                                            }
                                                                                                                            break;
                                                                                                                    }
                                                                                                                } else {
                                                                                                                    c5 = 1319;
                                                                                                                    break;
                                                                                                                }
                                                                                                            } else {
                                                                                                                c5 = 1207;
                                                                                                                break;
                                                                                                            }
                                                                                                        } else {
                                                                                                            c5 = 1199;
                                                                                                            break;
                                                                                                        }
                                                                                                    } else {
                                                                                                        c5 = 1197;
                                                                                                        break;
                                                                                                    }
                                                                                                } else {
                                                                                                    c5 = 333;
                                                                                                    break;
                                                                                                }
                                                                                            } else {
                                                                                                c5 = 326;
                                                                                                break;
                                                                                            }
                                                                                        } else {
                                                                                            c5 = 316;
                                                                                            break;
                                                                                        }
                                                                                    } else {
                                                                                        c5 = 311;
                                                                                        break;
                                                                                    }
                                                                                } else {
                                                                                    c5 = 1203;
                                                                                    break;
                                                                                }
                                                                            } else {
                                                                                c5 = 1179;
                                                                                break;
                                                                            }
                                                                        } else {
                                                                            c5 = 299;
                                                                            break;
                                                                        }
                                                                    } else {
                                                                        c5 = 382;
                                                                        break;
                                                                    }
                                                                } else {
                                                                    c5 = 291;
                                                                    break;
                                                                }
                                                            } else {
                                                                c5 = 275;
                                                                break;
                                                            }
                                                        } else {
                                                            c5 = 269;
                                                            break;
                                                        }
                                                    } else {
                                                        c5 = 257;
                                                        break;
                                                    }
                                                    break;
                                                default:
                                                    switch (c4) {
                                                        case 8125:
                                                        case 8127:
                                                            switch (lowerCase) {
                                                                case 713:
                                                                case 728:
                                                                    c5 = 1;
                                                                    break;
                                                                case 945:
                                                                    c5 = 7936;
                                                                    break;
                                                                case 949:
                                                                    c5 = 7952;
                                                                    break;
                                                                case 951:
                                                                    c5 = 7968;
                                                                    break;
                                                                case 953:
                                                                    c5 = 7984;
                                                                    break;
                                                                case 959:
                                                                    c5 = 8000;
                                                                    break;
                                                                case 961:
                                                                    c5 = 8164;
                                                                    break;
                                                                case 965:
                                                                    c5 = 8016;
                                                                    break;
                                                                case 969:
                                                                    c5 = 8032;
                                                                    break;
                                                                case 8115:
                                                                    c5 = 8064;
                                                                    break;
                                                                case 8131:
                                                                    c5 = 8080;
                                                                    break;
                                                                case 8179:
                                                                    c5 = 8096;
                                                                    break;
                                                                default:
                                                                    c5 = 0;
                                                                    break;
                                                            }
                                                            break;
                                                        case 8126:
                                                            switch (lowerCase) {
                                                                case 713:
                                                                case 728:
                                                                    c5 = 1;
                                                                    break;
                                                                case 940:
                                                                    c5 = 8116;
                                                                    break;
                                                                case 942:
                                                                    c5 = 8132;
                                                                    break;
                                                                case 945:
                                                                    c5 = 8115;
                                                                    break;
                                                                case 951:
                                                                    c5 = 8131;
                                                                    break;
                                                                case 969:
                                                                    c5 = 8179;
                                                                    break;
                                                                case 974:
                                                                    c5 = 8180;
                                                                    break;
                                                                case 8048:
                                                                    c5 = 8114;
                                                                    break;
                                                                case 8052:
                                                                    c5 = 8130;
                                                                    break;
                                                                case 8060:
                                                                    c5 = 8178;
                                                                    break;
                                                                case 8118:
                                                                    c5 = 8119;
                                                                    break;
                                                                case 8134:
                                                                    c5 = 8135;
                                                                    break;
                                                                case 8182:
                                                                    c5 = 8183;
                                                                    break;
                                                                default:
                                                                    switch (lowerCase) {
                                                                        case 7936:
                                                                            c5 = 8064;
                                                                            break;
                                                                        case 7937:
                                                                            c5 = 8065;
                                                                            break;
                                                                        case 7938:
                                                                            c5 = 8066;
                                                                            break;
                                                                        case 7939:
                                                                            c5 = 8067;
                                                                            break;
                                                                        case 7940:
                                                                            c5 = 8068;
                                                                            break;
                                                                        case 7941:
                                                                            c5 = 8069;
                                                                            break;
                                                                        case 7942:
                                                                            c5 = 8070;
                                                                            break;
                                                                        case 7943:
                                                                            c5 = 8071;
                                                                            break;
                                                                        default:
                                                                            switch (lowerCase) {
                                                                                case 7968:
                                                                                    c5 = 8080;
                                                                                    break;
                                                                                case 7969:
                                                                                    c5 = 8081;
                                                                                    break;
                                                                                case 7970:
                                                                                    c5 = 8082;
                                                                                    break;
                                                                                case 7971:
                                                                                    c5 = 8083;
                                                                                    break;
                                                                                case 7972:
                                                                                    c5 = 8100;
                                                                                    break;
                                                                                case 7973:
                                                                                    c5 = 8085;
                                                                                    break;
                                                                                case 7974:
                                                                                    c5 = 8086;
                                                                                    break;
                                                                                case 7975:
                                                                                    c5 = 8087;
                                                                                    break;
                                                                                default:
                                                                                    switch (lowerCase) {
                                                                                        case 8032:
                                                                                            c5 = 8096;
                                                                                            break;
                                                                                        case 8033:
                                                                                            c5 = 8097;
                                                                                            break;
                                                                                        case 8034:
                                                                                            c5 = 8098;
                                                                                            break;
                                                                                        case 8035:
                                                                                            c5 = 8099;
                                                                                            break;
                                                                                        case 8036:
                                                                                            c5 = 8084;
                                                                                            break;
                                                                                        case 8037:
                                                                                            c5 = 8101;
                                                                                            break;
                                                                                        case 8038:
                                                                                            c5 = 8102;
                                                                                            break;
                                                                                        case 8039:
                                                                                            c5 = 8103;
                                                                                            break;
                                                                                        default:
                                                                                            c5 = 0;
                                                                                            break;
                                                                                    }
                                                                                    break;
                                                                            }
                                                                            break;
                                                                    }
                                                                    break;
                                                            }
                                                            break;
                                                        case 8128:
                                                            switch (lowerCase) {
                                                                case 'a':
                                                                    c5 = 227;
                                                                    break;
                                                                case 'i':
                                                                case 305:
                                                                    c5 = 297;
                                                                    break;
                                                                case 'l':
                                                                    c5 = 619;
                                                                    break;
                                                                case 'n':
                                                                    c5 = 241;
                                                                    break;
                                                                case 'o':
                                                                    c5 = 245;
                                                                    break;
                                                                case 'u':
                                                                    c5 = 361;
                                                                    break;
                                                                case 226:
                                                                    c5 = 7851;
                                                                    break;
                                                                case 234:
                                                                    c5 = 7877;
                                                                    break;
                                                                case 244:
                                                                    c5 = 7895;
                                                                    break;
                                                                case 259:
                                                                    c5 = 7861;
                                                                    break;
                                                                case 417:
                                                                    c5 = 7905;
                                                                    break;
                                                                case 432:
                                                                    c5 = 7919;
                                                                    break;
                                                                case 945:
                                                                    c5 = 8118;
                                                                    break;
                                                                case 951:
                                                                    c5 = 8134;
                                                                    break;
                                                                case 953:
                                                                    c5 = 8150;
                                                                    break;
                                                                case 965:
                                                                    c5 = 8166;
                                                                    break;
                                                                case 969:
                                                                    c5 = 8182;
                                                                    break;
                                                                case 1079:
                                                                    c5 = 1109;
                                                                    break;
                                                                case 1082:
                                                                    c5 = 1185;
                                                                    break;
                                                                case 1083:
                                                                    c5 = 1313;
                                                                    break;
                                                                case 1085:
                                                                    c5 = 1315;
                                                                    break;
                                                                case 1086:
                                                                    c5 = 1257;
                                                                    break;
                                                                case 1087:
                                                                    c5 = 1191;
                                                                    break;
                                                                case 1091:
                                                                    c5 = 1201;
                                                                    break;
                                                                case 8115:
                                                                    c5 = 8119;
                                                                    break;
                                                                case 8131:
                                                                    c5 = 8135;
                                                                    break;
                                                                case 8179:
                                                                    c5 = 8183;
                                                                    break;
                                                                default:
                                                                    c5 = 0;
                                                                    break;
                                                            }
                                                            break;
                                                        case 8129:
                                                            if (lowerCase == 713 || lowerCase == 728) {
                                                                c5 = 1;
                                                            } else if (lowerCase == 953) {
                                                                c5 = 8151;
                                                            } else if (lowerCase == 965) {
                                                                c5 = 8167;
                                                            } else {
                                                                c5 = 0;
                                                            }
                                                            break;
                                                        default:
                                                            switch (c4) {
                                                                case 8141:
                                                                    switch (lowerCase) {
                                                                        case 713:
                                                                        case 728:
                                                                            c5 = 1;
                                                                            break;
                                                                        case 945:
                                                                            c5 = 7938;
                                                                            break;
                                                                        case 949:
                                                                            c5 = 7954;
                                                                            break;
                                                                        case 951:
                                                                            c5 = 7970;
                                                                            break;
                                                                        case 953:
                                                                            c5 = 7986;
                                                                            break;
                                                                        case 959:
                                                                            c5 = 8002;
                                                                            break;
                                                                        case 965:
                                                                            c5 = 8018;
                                                                            break;
                                                                        case 969:
                                                                            c5 = 8034;
                                                                            break;
                                                                        case 8115:
                                                                            c5 = 8066;
                                                                            break;
                                                                        case 8131:
                                                                            c5 = 8082;
                                                                            break;
                                                                        case 8179:
                                                                            c5 = 8098;
                                                                            break;
                                                                        default:
                                                                            c5 = 0;
                                                                            break;
                                                                    }
                                                                    break;
                                                                case 8142:
                                                                    switch (lowerCase) {
                                                                        case 713:
                                                                        case 728:
                                                                            c5 = 1;
                                                                            break;
                                                                        case 945:
                                                                            c5 = 7940;
                                                                            break;
                                                                        case 949:
                                                                            c5 = 7956;
                                                                            break;
                                                                        case 951:
                                                                            c5 = 7972;
                                                                            break;
                                                                        case 953:
                                                                            c5 = 7988;
                                                                            break;
                                                                        case 959:
                                                                            c5 = 8004;
                                                                            break;
                                                                        case 965:
                                                                            c5 = 8020;
                                                                            break;
                                                                        case 969:
                                                                            c5 = 8036;
                                                                            break;
                                                                        case 8115:
                                                                            c5 = 8068;
                                                                            break;
                                                                        case 8131:
                                                                            c5 = 8084;
                                                                            break;
                                                                        case 8179:
                                                                            c5 = 8100;
                                                                            break;
                                                                        default:
                                                                            c5 = 0;
                                                                            break;
                                                                    }
                                                                    break;
                                                                case 8143:
                                                                    switch (lowerCase) {
                                                                        case 713:
                                                                        case 728:
                                                                            c5 = 1;
                                                                            break;
                                                                        case 945:
                                                                            c5 = 7942;
                                                                            break;
                                                                        case 949:
                                                                            c5 = 7954;
                                                                            break;
                                                                        case 951:
                                                                            c5 = 7974;
                                                                            break;
                                                                        case 953:
                                                                            c5 = 7990;
                                                                            break;
                                                                        case 959:
                                                                            c5 = 8002;
                                                                            break;
                                                                        case 965:
                                                                            c5 = 8022;
                                                                            break;
                                                                        case 969:
                                                                            c5 = 8038;
                                                                            break;
                                                                        case 8115:
                                                                            c5 = 8070;
                                                                            break;
                                                                        case 8131:
                                                                            c5 = 8086;
                                                                            break;
                                                                        case 8179:
                                                                            c5 = 8102;
                                                                            break;
                                                                        default:
                                                                            c5 = 0;
                                                                            break;
                                                                    }
                                                                    break;
                                                                default:
                                                                    c5 = 0;
                                                                    break;
                                                            }
                                                            break;
                                                    }
                                                    break;
                                            }
                                            break;
                                    }
                                } else if (lowerCase == 2625) {
                                    c5 = 2569;
                                } else if (lowerCase != 2626) {
                                    c5 = 0;
                                } else {
                                    c5 = 2570;
                                }
                            } else if (lowerCase == 2623) {
                                c5 = 2567;
                            } else if (lowerCase == 2624) {
                                c5 = 2568;
                            } else if (lowerCase != 2631) {
                                c5 = 0;
                            } else {
                                c5 = 2575;
                            }
                        } else if (lowerCase == 'n') {
                            c5 = 331;
                        } else if (lowerCase == 'o') {
                            c5 = 246;
                        } else if (lowerCase == 249) {
                            c5 = 476;
                        } else if (lowerCase != 250) {
                            switch (lowerCase) {
                                case 'a':
                                    c5 = 228;
                                    break;
                                case 'e':
                                    c5 = 235;
                                    break;
                                case 'l':
                                    c5 = 320;
                                    break;
                                case 305:
                                    c5 = 239;
                                    break;
                                case 363:
                                    c5 = 470;
                                    break;
                                case 468:
                                    c5 = 474;
                                    break;
                                case 713:
                                case 728:
                                    c5 = 1;
                                    break;
                                case 953:
                                    c5 = 970;
                                    break;
                                case 965:
                                    c5 = 971;
                                    break;
                                case 1086:
                                    c5 = 1255;
                                    break;
                                case 1091:
                                    c5 = 1265;
                                    break;
                                case 1095:
                                    c5 = 1269;
                                    break;
                                case 1099:
                                    c5 = 1273;
                                    break;
                                case 1103:
                                    c5 = 1131;
                                    break;
                                case 1576:
                                    c5 = 1659;
                                    break;
                                case 1580:
                                case 1670:
                                    c5 = 1668;
                                    break;
                                case 1583:
                                    c5 = 1674;
                                    break;
                                case 1586:
                                    c5 = 1881;
                                    break;
                                case 1604:
                                    c5 = 1898;
                                    break;
                                case 1606:
                                    c5 = 1896;
                                    break;
                                case 1705:
                                    c5 = 1890;
                                    break;
                                case 1711:
                                    c5 = 1715;
                                    break;
                                default:
                                    switch (lowerCase) {
                                        case 'g':
                                            c5 = 289;
                                            break;
                                        case 'h':
                                            c5 = 7719;
                                            break;
                                        case 'i':
                                            c5 = 239;
                                            break;
                                        case 'j':
                                            c5 = 307;
                                            break;
                                        default:
                                            switch (lowerCase) {
                                                case 's':
                                                    if (z) {
                                                        c5 = 223;
                                                    } else {
                                                        c5 = 7838;
                                                    }
                                                    break;
                                                case 't':
                                                    c5 = 7831;
                                                    break;
                                                case 'u':
                                                    c5 = 252;
                                                    break;
                                                default:
                                                    switch (lowerCase) {
                                                        case 'w':
                                                            c5 = 7813;
                                                            break;
                                                        case 'x':
                                                            c5 = 7821;
                                                            break;
                                                        case 'y':
                                                            c5 = 255;
                                                            break;
                                                        case 'z':
                                                            c5 = 380;
                                                            break;
                                                        default:
                                                            switch (lowerCase) {
                                                                case 1077:
                                                                    c5 = 1105;
                                                                    break;
                                                                case 1078:
                                                                    c5 = 1245;
                                                                    break;
                                                                case 1079:
                                                                    c5 = 1247;
                                                                    break;
                                                                case 1080:
                                                                    c5 = 1253;
                                                                    break;
                                                                case 1081:
                                                                    c5 = 1111;
                                                                    break;
                                                                default:
                                                                    c5 = 0;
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
                            c5 = 472;
                        }
                    } else if (M.lc.l(X.pdu)) {
                        if (lowerCase != 'n') {
                            if (lowerCase != 'o') {
                                c5 = 244;
                            } else if (lowerCase != 224) {
                                c5 = 7847;
                            } else if (lowerCase != 225) {
                                c5 = 7845;
                            } else if (lowerCase != 232) {
                                c5 = 7873;
                            } else if (lowerCase != 233) {
                                c5 = 7871;
                            } else if (lowerCase != 242) {
                                c5 = 7891;
                            } else if (lowerCase != 243) {
                                switch (lowerCase) {
                                    case 'a':
                                        c5 = 226;
                                        break;
                                    case 'b':
                                        if (M.lc.l(X.jra)) {
                                            c5 = 384;
                                        }
                                        break;
                                    case 'c':
                                        if (!M.lc.l(X.jra)) {
                                            c5 = 265;
                                        } else {
                                            c5 = 269;
                                        }
                                        break;
                                    case 'd':
                                        if (M.lc.l(X.jra)) {
                                            c5 = 273;
                                        }
                                        break;
                                    case 'e':
                                        c5 = 234;
                                        break;
                                    default:
                                        switch (lowerCase) {
                                            case 'g':
                                                c5 = 285;
                                                break;
                                            case 'h':
                                                c5 = 293;
                                                break;
                                            case 'i':
                                                c5 = 238;
                                                break;
                                            case 'j':
                                                c5 = 309;
                                                break;
                                            default:
                                                switch (lowerCase) {
                                                    case 's':
                                                        c5 = 349;
                                                        break;
                                                    case 'u':
                                                        c5 = 251;
                                                        break;
                                                    case 'w':
                                                        c5 = 373;
                                                        break;
                                                    case 'y':
                                                        c5 = 375;
                                                        break;
                                                    case 227:
                                                        c5 = 7851;
                                                        break;
                                                    case 245:
                                                        c5 = 7895;
                                                        break;
                                                    case 305:
                                                        c5 = 238;
                                                        break;
                                                    case 1079:
                                                        c5 = 1249;
                                                        break;
                                                    case 1086:
                                                        c5 = 1259;
                                                        break;
                                                    case 1091:
                                                        c5 = 1267;
                                                        break;
                                                    case 7843:
                                                        c5 = 7849;
                                                        break;
                                                    case 7867:
                                                        c5 = 7875;
                                                        break;
                                                    case 7869:
                                                        c5 = 7877;
                                                        break;
                                                    case 7887:
                                                        c5 = 7893;
                                                        break;
                                                }
                                                break;
                                        }
                                        break;
                                }
                            } else {
                                c5 = 7889;
                            }
                        } else if (M.lc.l(X.jra)) {
                            c5 = 241;
                        }
                        c5 = 0;
                    } else {
                        c5 = 0;
                    }
                } else {
                    if (lowerCase != 'n') {
                        if (lowerCase != 'o') {
                            c5 = 244;
                        } else if (lowerCase != 224) {
                            c5 = 7847;
                        } else if (lowerCase != 225) {
                            c5 = 7845;
                        } else if (lowerCase != 232) {
                            c5 = 7873;
                        } else if (lowerCase != 233) {
                            c5 = 7871;
                        } else if (lowerCase != 242) {
                            c5 = 7891;
                        } else if (lowerCase != 243) {
                            switch (lowerCase) {
                                case 'a':
                                    c5 = 226;
                                    break;
                                case 'b':
                                    if (M.lc.l(X.jra)) {
                                        c5 = 384;
                                    }
                                    break;
                                case 'c':
                                    if (!M.lc.l(X.jra)) {
                                        c5 = 265;
                                    } else {
                                        c5 = 269;
                                    }
                                    break;
                                case 'd':
                                    if (M.lc.l(X.jra)) {
                                        c5 = 273;
                                    }
                                    break;
                                case 'e':
                                    c5 = 234;
                                    break;
                                default:
                                    switch (lowerCase) {
                                        case 'g':
                                            c5 = 285;
                                            break;
                                        case 'h':
                                            c5 = 293;
                                            break;
                                        case 'i':
                                            c5 = 238;
                                            break;
                                        case 'j':
                                            c5 = 309;
                                            break;
                                        default:
                                            switch (lowerCase) {
                                                case 's':
                                                    c5 = 349;
                                                    break;
                                                case 'u':
                                                    c5 = 251;
                                                    break;
                                                case 'w':
                                                    c5 = 373;
                                                    break;
                                                case 'y':
                                                    c5 = 375;
                                                    break;
                                                case 227:
                                                    c5 = 7851;
                                                    break;
                                                case 245:
                                                    c5 = 7895;
                                                    break;
                                                case 305:
                                                    c5 = 238;
                                                    break;
                                                case 1079:
                                                    c5 = 1249;
                                                    break;
                                                case 1086:
                                                    c5 = 1259;
                                                    break;
                                                case 1091:
                                                    c5 = 1267;
                                                    break;
                                                case 7843:
                                                    c5 = 7849;
                                                    break;
                                                case 7867:
                                                    c5 = 7875;
                                                    break;
                                                case 7869:
                                                    c5 = 7877;
                                                    break;
                                                case 7887:
                                                    c5 = 7893;
                                                    break;
                                            }
                                            break;
                                    }
                                    break;
                            }
                        } else {
                            c5 = 7889;
                        }
                    } else if (M.lc.l(X.jra)) {
                        c5 = 241;
                    }
                    c5 = 0;
                }
            }
        } else if (lowerCase == 226) {
            c5 = 7853;
        } else if (lowerCase == 234) {
            c5 = 7879;
        } else if (lowerCase == 244) {
            c5 = 7897;
        } else if (lowerCase == 259) {
            c5 = 7863;
        } else if (lowerCase == 305) {
            c5 = 7883;
        } else if (lowerCase == 417) {
            c5 = 7907;
        } else if (lowerCase != 432) {
            switch (lowerCase) {
                case 'a':
                    c5 = 7841;
                    break;
                case 'b':
                    c5 = 7685;
                    break;
                case 'c':
                    c5 = 267;
                    break;
                case 'd':
                    c5 = 7693;
                    break;
                case 'e':
                    c5 = 7865;
                    break;
                case 'f':
                    c5 = 7711;
                    break;
                case 'g':
                    c5 = 289;
                    break;
                case 'h':
                    c5 = 7717;
                    break;
                case 'i':
                    c5 = 7883;
                    break;
                default:
                    switch (lowerCase) {
                        case 'k':
                            c5 = 7731;
                            break;
                        case 'l':
                            if (M.lc.l(X.ca)) {
                                c5 = 0;
                            } else {
                                c5 = 7735;
                            }
                            break;
                        case 'm':
                            c5 = 7747;
                            break;
                        case 'n':
                            c5 = 7751;
                            break;
                        case 'o':
                            c5 = 7885;
                            break;
                        case 'p':
                            c5 = 7767;
                            break;
                        default:
                            switch (lowerCase) {
                                case 'r':
                                    c5 = 7771;
                                    break;
                                case 's':
                                    c5 = 7779;
                                    break;
                                case 't':
                                    c5 = 7789;
                                    break;
                                case 'u':
                                    c5 = 7909;
                                    break;
                                case 'v':
                                    c5 = 7807;
                                    break;
                                case 'w':
                                    c5 = 7817;
                                    break;
                                case 'x':
                                    c5 = 7819;
                                    break;
                                case 'y':
                                    c5 = 7925;
                                    break;
                                case 'z':
                                    if (M.lc.l(X.mt)) {
                                        c5 = 7827;
                                    } else {
                                        c5 = 380;
                                    }
                                    break;
                                default:
                                    c5 = 0;
                                    break;
                            }
                            break;
                    }
                    break;
            }
        } else {
            c5 = 7921;
        }
        if (c5 <= 1 || !z) {
            return c5;
        }
        char upperCase = Character.toUpperCase(c5);
        if (upperCase != c5) {
            return upperCase;
        }
        return (UR.ir(c5, 8064, 8071) || UR.ir(c5, 8096, 8103) || UR.ir(c5, 8080, 8087)) ? (char) (c5 + '\b') : c5;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0053 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:29:0x0055  */
    /* JADX WARN: Code duplicated, block: B:31:0x0059 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:32:0x005b  */
    /* JADX WARN: Code duplicated, block: B:37:0x0065  */
    /* JADX WARN: Code duplicated, block: B:38:0x0069  */
    /* JADX WARN: Code duplicated, block: B:39:0x006d  */
    /* JADX WARN: Code duplicated, block: B:40:0x0070  */
    /* JADX WARN: Code duplicated, block: B:56:0x0095 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:57:0x0097 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:58:0x0099 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:59:0x009b  */
    /* JADX WARN: Code duplicated, block: B:61:0x009f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:62:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:64:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:66:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:69:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:70:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:71:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:72:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:73:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:74:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:76:0x00c1  */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x00ab, code lost:
    
        if (r5 != 305) goto L77;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.CharSequence s4Ime(java.lang.CharSequence r15) {
        /*
            Method dump skipped, instruction units count: 227
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: kl.ime.oh.AP.s4Ime(java.lang.CharSequence):java.lang.CharSequence");
    }

    private static char sud(char c) {
        if (c == 7716) {
            return 'H';
        }
        if (c == 7717) {
            return 'h';
        }
        if (c == 7734) {
            return 'L';
        }
        if (c != 7735) {
            return c;
        }
        return 'l';
    }

    private static CharSequence sud(CharSequence charSequence) {
        int length = charSequence.length();
        StringBuilder sbGsb = M.gsb();
        if (sbGsb == charSequence) {
            return charSequence;
        }
        for (int i = 0; i < length; i++) {
            char cCharAt = charSequence.charAt(i);
            char cSud = sud(cCharAt);
            sbGsb.append(cSud);
            if (cCharAt != cSud) {
                sbGsb.append((char) 803);
            }
        }
        return sbGsb;
    }

    public static CharSequence yif(CharSequence charSequence) {
        return charSequence == null ? charSequence : charSequence.toString().replace("בֿ", "בֿ").replace("פֿ", "פֿ").replace("ײַ", "ײַ");
    }

    public static char zw(char c) {
        if (c == 4136) {
            return (char) 4241;
        }
        if (c == 4147) {
            return (char) 4238;
        }
        if (c == 4148) {
            return (char) 4234;
        }
        switch (c) {
            case 4153:
                return (char) 184;
            case 4154:
                return (char) 4153;
            case 4155:
                return (char) 4154;
            case 4156:
                return (char) 4155;
            case 4157:
                return (char) 4156;
            case 4158:
                return (char) 4157;
            case 4159:
                return (char) 4230;
            default:
                switch (c) {
                    case 4186:
                        return (char) 4196;
                    case 4187:
                        return (char) 4247;
                    case 4188:
                        return (char) 4242;
                    case 4189:
                        return (char) 4206;
                    case 4190:
                        return (char) 4207;
                    default:
                        return c;
                }
        }
    }

    private static CharSequence zw(CharSequence charSequence) {
        if (charSequence == null) {
            return null;
        }
        StringBuilder sbGsb = M.gsb();
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            sbGsb.append(zw(charSequence.charAt(i)));
        }
        return sbGsb.toString();
    }
}
