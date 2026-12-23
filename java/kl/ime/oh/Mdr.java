package kl.ime.oh;

import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
class Mdr extends TreeMap<Integer, String> {
    public Mdr(String str) {
        p(str);
    }

    int key(char c, char c2) {
        return c | (c2 << 16);
    }

    String lkp(char c, char c2) {
        char lowerCase = Character.toLowerCase(c);
        char lowerCase2 = Character.toLowerCase(c2);
        String str = get(Integer.valueOf(key(lowerCase, lowerCase2)));
        if (str != null) {
            return (lowerCase == c && lowerCase2 == c2) ? str : str.toUpperCase();
        }
        return str;
    }

    void p(String str) {
        for (String str2 : str.split("\n")) {
            pl(str2.replace(" ", M.N));
        }
    }

    void pl(String str) {
        if (str.length() >= 5 && str.charAt(1) == '+' && str.charAt(3) == '=') {
            String[] strArrSplit = str.split("=");
            String lowerCase = strArrSplit[0].toLowerCase();
            strArrSplit[0] = lowerCase;
            put(Integer.valueOf(key(lowerCase.charAt(0), strArrSplit[0].charAt(2))), strArrSplit[1]);
        }
    }
}
