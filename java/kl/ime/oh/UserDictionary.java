package kl.ime.oh;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.database.ContentObserver;
import android.database.Cursor;
import android.net.Uri;
import java.nio.ByteBuffer;
import kl.ime.go.ImeNavColor;

/* JADX INFO: loaded from: classes.dex */
public class UserDictionary extends ExpandableDictionary {
    private static final int INDEX_FREQUENCY = 2;
    private static final int INDEX_WORD = 1;
    private static final String[] PROJECTION = {"_id", "word", "frequency", "shortcut"};
    private static final String[] PROJECTION2 = {"word", "frequency", "locale"};
    private String mLocale;
    private ContentObserver mObserver;

    public UserDictionary(Context context, String str) {
        super(context, 2);
        this.mLocale = str;
        ContentResolver contentResolver = context.getContentResolver();
        Uri uri = android.provider.UserDictionary.Words.CONTENT_URI;
        ContentObserver contentObserver = new ContentObserver(null) { // from class: kl.ime.oh.UserDictionary.1
            @Override // android.database.ContentObserver
            public void onChange(boolean z) {
                UserDictionary.this.setRequiresReload(true);
            }
        };
        this.mObserver = contentObserver;
        contentResolver.registerContentObserver(uri, true, contentObserver);
        ImeNavColor.invalidateShortcuts();
        loadDictionaryAsync();
        this.ratio1 = 130;
    }

    private void acw(Cursor cursor) {
        StringBuilder sb;
        if (cursor == null) {
            return;
        }
        if (cursor.moveToFirst()) {
            int i = 200;
            while (!cursor.isAfterLast()) {
                String string = cursor.getString(0);
                String string2 = cursor.getString(1);
                if (M.lc.nsp) {
                    sb = new StringBuilder();
                } else {
                    sb = new StringBuilder();
                    sb.append(string);
                    string = " ";
                }
                sb.append(string);
                sb.append(string2);
                super.addWord(sb.toString(), i >> 1);
                if (i > 6) {
                    i--;
                }
                cursor.moveToNext();
            }
        }
        cursor.close();
    }

    private void addWords(Cursor cursor) {
        if (cursor == null) {
            return;
        }
        clearDictionary();
        ImeNavColor.clearShortcuts();
        if (cursor.moveToFirst()) {
            while (!cursor.isAfterLast()) {
                String string = cursor.getString(1);
                int i = cursor.getInt(2);
                ImeNavColor.addShortcutFromCursor(cursor, string);
                super.addWord(string, i);
                cursor.moveToNext();
            }
        }
        cursor.close();
    }

    @Override // kl.ime.oh.ExpandableDictionary
    public synchronized void addWord(String str, int i) {
        if (str != null) {
            String strTrim = str.trim();
            if (strTrim.length() > 0) {
                ContentValues contentValues = new ContentValues(5);
                contentValues.put("word", strTrim);
                contentValues.put("frequency", Integer.valueOf(i));
                contentValues.put("locale", this.mLocale);
                contentValues.put("appid", (Integer) 0);
                ContentResolver contentResolver = getContext().getContentResolver();
                if (i != -1) {
                    try {
                        if (i != 1) {
                            if (i != 99) {
                                if (i != 100) {
                                    contentResolver.update(android.provider.UserDictionary.Words.CONTENT_URI, contentValues, "locale=? and word=? ", new String[]{this.mLocale, strTrim});
                                }
                            }
                            ImeNavColor.invalidateShortcuts();
                            loadDictionaryAsync();
                        }
                        contentResolver.insert(android.provider.UserDictionary.Words.CONTENT_URI, contentValues);
                    } catch (Throwable th) {
                        M.err(th);
                    }
                    ImeNavColor.invalidateShortcuts();
                    loadDictionaryAsync();
                }
                contentResolver.delete(android.provider.UserDictionary.Words.CONTENT_URI, "locale=? and word=? ", new String[]{this.mLocale, strTrim});
                if (M.c.nw != null) {
                    String[] strArrSplit = strTrim.split(" ");
                    if (strArrSplit.length > 1) {
                        M.c.nw.rm(strArrSplit[0], strArrSplit[1]);
                    }
                }
                if (Character.isUpperCase(strTrim.charAt(0))) {
                    addWord(strTrim.toLowerCase(), i);
                }
                ImeNavColor.invalidateShortcuts();
                loadDictionaryAsync();
            }
        }
    }

    @Override // kl.ime.oh.Dictionary
    public synchronized void close() {
        if (this.mObserver != null) {
            getContext().getContentResolver().unregisterContentObserver(this.mObserver);
            this.mObserver = null;
        }
        super.close();
    }

    public synchronized String exp() {
        try {
            String str = M.N;
            Context context = getContext();
            try {
                Cursor cursorQuery = context.getContentResolver().query(android.provider.UserDictionary.Words.CONTENT_URI, PROJECTION2, null, null, null);
                if (cursorQuery == null) {
                    return M.N;
                }
                if (cursorQuery.moveToFirst()) {
                    String str2 = "MLK_UDic_Begin\n";
                    cursorQuery.getColumnNames();
                    while (!cursorQuery.isAfterLast()) {
                        str2 = str2 + cursorQuery.getString(0) + "::" + cursorQuery.getString(1) + "::" + cursorQuery.getString(2) + "\n";
                        cursorQuery.moveToNext();
                    }
                    str = str2 + "MLK_UDic_End\n";
                }
                cursorQuery.close();
            } catch (Throwable th) {
                th.printStackTrace();
                M.msg(context, "User dictionary maybe currupted");
            }
            return str;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0048 A[Catch: all -> 0x0071, PHI: r8
      0x0048: PHI (r8v3 java.lang.String[]) = (r8v2 java.lang.String[]), (r8v8 java.lang.String[]) binds: [B:10:0x002f, B:15:0x0045] A[DONT_GENERATE, DONT_INLINE], TryCatch #0 {all -> 0x0071, blocks: (B:7:0x0023, B:9:0x0026, B:11:0x0031, B:13:0x003c, B:14:0x0044, B:18:0x0068, B:17:0x0048, B:19:0x006b), top: B:29:0x0023 }] */
    public void imp(String str) {
        Context context = getContext();
        String str2 = null;
        int i = 0;
        try {
            String[] strArrSplit = str.split("MLK_UDic_");
            if (strArrSplit.length < 3) {
                M.msg(context, "Missing MLK_UDic_Begin or MLK_UDic_End");
                M.msg(context, "Invalid data, aborted at line " + i + "\n" + str2);
                return;
            }
            String[] strArrSplit2 = strArrSplit[1].split("\n");
            ContentResolver contentResolver = context.getContentResolver();
            contentResolver.delete(android.provider.UserDictionary.Words.CONTENT_URI, null, null);
            for (int i2 = 1; i2 < strArrSplit2.length; i2++) {
                try {
                    str2 = strArrSplit2[i2];
                    String[] strArrSplit3 = str2.split("::", 3);
                    if (strArrSplit3.length != 3) {
                        strArrSplit3 = strArrSplit2[i2].split("\t", 3);
                        if (strArrSplit3.length != 3) {
                            strArrSplit3 = strArrSplit2[i2].split(" ", 3);
                        }
                        if (strArrSplit3.length == 3) {
                            ContentValues contentValues = new ContentValues();
                            contentValues.put("word", strArrSplit3[0]);
                            contentValues.put("frequency", strArrSplit3[1]);
                            contentValues.put("locale", strArrSplit3[2]);
                            contentResolver.insert(android.provider.UserDictionary.Words.CONTENT_URI, contentValues);
                        }
                    } else {
                        ContentValues contentValues2 = new ContentValues();
                        contentValues2.put("word", strArrSplit3[0]);
                        contentValues2.put("frequency", strArrSplit3[1]);
                        contentValues2.put("locale", strArrSplit3[2]);
                        contentResolver.insert(android.provider.UserDictionary.Words.CONTENT_URI, contentValues2);
                    }
                } catch (Throwable th) {
                    th = th;
                    i = i2;
                    M.l(th);
                    M.msg(context, "Invalid data, aborted at line " + i + "\n" + str2);
                    return;
                }
            }
            M.msg(context, "Saved");
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // kl.ime.oh.ExpandableDictionary
    public void loadDictionaryAsync() {
        try {
            boolean z = true;
            Cursor cursorQuery = getContext().getContentResolver().query(android.provider.UserDictionary.Words.CONTENT_URI, PROJECTION, "(locale IS NULL) or (locale=?)", new String[]{this.mLocale}, null);
            int count = cursorQuery.getCount();
            I i = M.i;
            if (count >= 400) {
                z = false;
            }
            i.sud = z;
            addWords(cursorQuery);
            if (M.c.nw != null && M.i.sud) {
                acw(M.c.nw.gcw(count));
            }
            this.bb = null;
            int iMb = mb();
            if (iMb > 0) {
                this.bb = ByteBuffer.allocateDirect(iMb);
                int iMb2 = mb();
                clearDictionary();
                Old.dicU2 = new BinaryDictionary(iMb2, this.bb);
            }
        } catch (Throwable th) {
            M.l(th);
        }
    }
}
