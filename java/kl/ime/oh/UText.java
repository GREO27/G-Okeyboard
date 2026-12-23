package kl.ime.oh;

import android.content.ContentProviderClient;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.DeadObjectException;
import android.os.RemoteException;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes.dex */
public class UText extends Dictionary {
    private static final int INDEX_WORD = 1;
    private static final String[] PROJECTION = {"_id", Notes.TITLE, Notes.NOTE};
    private ContentProviderClient p;

    public static final class Notes implements BaseColumns {
        public static final Uri CONTENT_URI = Uri.parse("content://klye.provider.usertext/notes");
        public static final String NOTE = "note";
        public static final String TITLE = "title";

        private Notes() {
        }
    }

    public synchronized String exp() {
        String str = M.N;
        ContentProviderClient contentProviderClient = this.p;
        if (contentProviderClient == null) {
            return M.N;
        }
        try {
            Cursor cursorQuery = contentProviderClient.query(Notes.CONTENT_URI, PROJECTION, null, null, null);
            if (cursorQuery == null) {
                return M.N;
            }
            if (cursorQuery.moveToFirst()) {
                String str2 = "MLK_AText_Begin\n";
                while (!cursorQuery.isAfterLast()) {
                    str2 = str2 + cursorQuery.getString(1) + "::" + cursorQuery.getString(2).replace("\n", "\\n") + "\n";
                    cursorQuery.moveToNext();
                }
                str = str2 + "MLK_AText_End\n";
            }
            cursorQuery.close();
        } catch (RemoteException e) {
            e.printStackTrace();
        }
        return str;
    }

    protected void finalize() {
        ContentProviderClient contentProviderClient = this.p;
        if (contentProviderClient != null) {
            contentProviderClient.release();
        }
    }

    public synchronized void getWords(W w, Dictionary.WordCallback wordCallback, int[] iArr) {
        Cursor cursorQuery;
        try {
            if (this.p == null) {
                return;
            }
            try {
                String strGac = w.gac();
                int length = strGac.length();
                StringBuilder sbGsb = M.gsb();
                sbGsb.setLength(0);
                sbGsb.append(Notes.TITLE);
                sbGsb.append(" like '");
                sbGsb.append(strGac.replace("'", "''"));
                sbGsb.append("%'");
                String string = sbGsb.toString();
                try {
                    cursorQuery = this.p.query(Notes.CONTENT_URI, PROJECTION, string, null, null);
                } catch (DeadObjectException unused) {
                    this.p.release();
                    this.p = null;
                    init(M.i);
                    cursorQuery = this.p.query(Notes.CONTENT_URI, PROJECTION, string, null, null);
                } catch (Throwable th) {
                    M.err(th);
                    return;
                }
                if (cursorQuery == null) {
                    return;
                }
                if (cursorQuery.moveToFirst()) {
                    while (!cursorQuery.isAfterLast()) {
                        String string2 = cursorQuery.getString(2);
                        String string3 = cursorQuery.getString(1);
                        if (string2.length() == 0) {
                            string2 = string3;
                        }
                        int length2 = string3.length() - length;
                        if (length2 < 0) {
                            length2 = 0;
                        }
                        int i = length2 + 50;
                        if ((M.w.ac() && M.k.uc()) || M.k.lck) {
                            string2 = string2.toUpperCase();
                        } else if (M.w.hc(1) && !M.k.uc()) {
                            string2 = Character.toUpperCase(string2.charAt(0)) + string2.substring(1);
                        }
                        wordCallback.addWord(UR.zwsp + string2, 3888888 / i);
                        cursorQuery.moveToNext();
                    }
                }
                cursorQuery.close();
            } catch (Throwable th2) {
                this.p.release();
                this.p = null;
                init(M.i);
                M.err(th2);
            }
        } catch (Throwable th3) {
            throw th3;
        }
    }

    /* JADX WARN: Code duplicated, block: B:20:0x004c A[Catch: all -> 0x0075, PHI: r5
      0x004c: PHI (r5v5 java.lang.String[]) = (r5v4 java.lang.String[]), (r5v11 java.lang.String[]) binds: [B:13:0x0033, B:18:0x0049] A[DONT_GENERATE, DONT_INLINE], TryCatch #0 {all -> 0x0075, blocks: (B:7:0x001d, B:9:0x0020, B:21:0x006c, B:12:0x0029, B:14:0x0035, B:16:0x0040, B:17:0x0048, B:20:0x004c, B:22:0x006f), top: B:30:0x001d }] */
    public void imp(String str, Context context) {
        String str2 = null;
        int i = 0;
        try {
            String[] strArrSplit = str.split("MLK_AText_");
            if (strArrSplit.length == 3) {
                String[] strArrSplit2 = strArrSplit[1].split("\n");
                this.p.delete(Notes.CONTENT_URI, null, null);
                for (int i2 = 1; i2 < strArrSplit2.length; i2++) {
                    try {
                        str2 = strArrSplit2[i2];
                        if (str2.length() != 0) {
                            String[] strArrSplit3 = strArrSplit2[i2].split("::", 2);
                            if (strArrSplit3.length == 1) {
                                strArrSplit3 = strArrSplit2[i2].split("\t", 2);
                                if (strArrSplit3.length == 1) {
                                    strArrSplit3 = strArrSplit2[i2].split(" ", 2);
                                }
                                if (strArrSplit3.length != 1) {
                                    ContentValues contentValues = new ContentValues();
                                    contentValues.put(Notes.TITLE, strArrSplit3[0]);
                                    contentValues.put(Notes.NOTE, strArrSplit3[1].replace("\\n", "\n"));
                                    this.p.insert(Notes.CONTENT_URI, contentValues);
                                }
                            } else {
                                ContentValues contentValues2 = new ContentValues();
                                contentValues2.put(Notes.TITLE, strArrSplit3[0]);
                                contentValues2.put(Notes.NOTE, strArrSplit3[1].replace("\\n", "\n"));
                                this.p.insert(Notes.CONTENT_URI, contentValues2);
                            }
                        }
                    } catch (Throwable th) {
                        th = th;
                        i = i2;
                        M.l(th);
                        M.msg(context, "Invalid data, aborted at line " + i + "\n" + str2);
                    }
                }
                M.msg(context, "Saved");
                return;
            }
        } catch (Throwable th2) {
            th = th2;
        }
        M.msg(context, "Invalid data, aborted at line " + i + "\n" + str2);
    }

    public void init(Context context) {
        if (this.p == null) {
            ContentResolver contentResolver = context.getContentResolver();
            if (M.i.cpc("klye.usertext") != null) {
                this.p = contentResolver.acquireContentProviderClient(Notes.CONTENT_URI);
            }
        }
    }

    @Override // kl.ime.oh.Dictionary
    public synchronized boolean isValidWord(CharSequence charSequence) {
        return false;
    }
}
