package kl.ime.go;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.provider.UserDictionary;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import kl.ime.oh.I;
import kl.ime.oh.M;
import kl.ime.oh.Suggest;
import kl.ime.oh.W;

/* JADX INFO: loaded from: classes.dex */
public class UserDictAutoText {
    private static final String[] PROJECTION = {"word", "shortcut"};

    private UserDictAutoText() {
    }

    private static String getTyped(W w) {
        if (w == null) {
            return null;
        }
        try {
            String strGac = w.gac();
            if (strGac != null) {
                String strTrim = strGac.trim();
                if (strTrim.length() > 0) {
                    return strTrim;
                }
            }
            String strOt = w.ot();
            if (strOt != null) {
                String strTrim2 = strOt.trim();
                if (strTrim2.length() > 0) {
                    return strTrim2;
                }
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    public static List<CharSequence> injectIntoList(W w, List<CharSequence> list) {
        if (w == null) {
            return list;
        }
        try {
            String typed = getTyped(w);
            if (typed == null) {
                return list;
            }
            ArrayList<String> arrayListQueryMatches = queryMatches(M.i, typed);
            if (arrayListQueryMatches.isEmpty()) {
                return list;
            }
            ArrayList arrayList = list == null ? new ArrayList(arrayListQueryMatches.size() + 1) : list instanceof ArrayList ? (ArrayList) list : new ArrayList(list);
            for (int size = arrayListQueryMatches.size() - 1; size >= 0; size--) {
                String str = arrayListQueryMatches.get(size);
                for (int size2 = arrayList.size() - 1; size2 >= 0; size2--) {
                    CharSequence charSequence = (CharSequence) arrayList.get(size2);
                    if (charSequence != null && charSequence.toString().equalsIgnoreCase(str)) {
                        arrayList.remove(size2);
                    }
                }
            }
            if (arrayList.isEmpty()) {
                arrayList.add(0, typed);
            } else {
                CharSequence charSequence2 = (CharSequence) arrayList.get(0);
                if (charSequence2 != null && !charSequence2.toString().equalsIgnoreCase(typed)) {
                    arrayList.add(0, typed);
                }
            }
            for (int size3 = arrayListQueryMatches.size() - 1; size3 >= 0; size3--) {
                arrayList.add(1, arrayListQueryMatches.get(size3));
            }
            return arrayList;
        } catch (Throwable unused) {
            return list;
        }
    }

    public static boolean injectIntoSuggest(W w, Suggest suggest) {
        ArrayList<String> arrayListQueryMatches;
        int size;
        if (w != null && suggest != null) {
            try {
                String typed = getTyped(w);
                if (typed == null || (size = (arrayListQueryMatches = queryMatches(M.i, typed)).size()) == 0) {
                    return false;
                }
                for (int i = size - 1; i >= 0; i--) {
                    suggest.addWord(arrayListQueryMatches.get(i), 60000 - i);
                }
                return true;
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    public static ArrayList<String> queryMatches(Context context, String str) {
        Context contextResolveContext;
        ArrayList<String> arrayList = new ArrayList<>();
        if (str == null) {
            return arrayList;
        }
        String lowerCase = str.trim().toLowerCase(Locale.ROOT);
        if (lowerCase.length() == 0 || (contextResolveContext = resolveContext(context)) == null) {
            return arrayList;
        }
        ArrayList arrayList2 = new ArrayList();
        Cursor cursorQuery = null;
        try {
            try {
                ContentResolver contentResolver = contextResolveContext.getContentResolver();
                if (contentResolver == null) {
                    return arrayList;
                }
                cursorQuery = contentResolver.query(UserDictionary.Words.CONTENT_URI, PROJECTION, null, null, null);
                if (cursorQuery != null && cursorQuery.moveToFirst()) {
                    int columnIndex = cursorQuery.getColumnIndex("word");
                    int columnIndex2 = cursorQuery.getColumnIndex("shortcut");
                    if (columnIndex >= 0 && columnIndex2 >= 0) {
                        while (!cursorQuery.isAfterLast()) {
                            String string = cursorQuery.getString(columnIndex);
                            String string2 = cursorQuery.getString(columnIndex2);
                            if (string != null && string2 != null) {
                                String strTrim = string.trim();
                                String lowerCase2 = string2.trim().toLowerCase(Locale.ROOT);
                                if (strTrim.length() > 0 && lowerCase2.length() > 0 && lowerCase2.equals(lowerCase) && !arrayList.contains(strTrim)) {
                                    arrayList.add(strTrim);
                                }
                            }
                            cursorQuery.moveToNext();
                        }
                    }
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            } catch (Throwable unused) {
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            }
        } catch (Throwable unused2) {
        }
        int size = arrayList2.size();
        for (int i = 0; i < size; i++) {
            String str2 = (String) arrayList2.get(i);
            if (!arrayList.contains(str2)) {
                arrayList.add(str2);
            }
        }
        return arrayList;
    }

    private static Context resolveContext(Context context) {
        if (context != null) {
            return context;
        }
        I i = M.i;
        return i != null ? i : GOKSettingsUI.sAppContext;
    }
}
