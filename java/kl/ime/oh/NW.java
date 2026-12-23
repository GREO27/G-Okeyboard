package kl.ime.oh;

import android.content.ContentProviderClient;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.RemoteException;
import android.provider.BaseColumns;
import android.text.TextUtils;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class NW {
    private static final String[] PROJECTION = {"w1", "w2", "c", "l"};
    public static ArrayList<CharSequence> nw = new ArrayList<>();
    private ContentProviderClient p;
    long[] sc = new long[40];

    public static final class Notes implements BaseColumns {
        public static final Uri CONTENT_URI = Uri.parse("content://klye.provider.usertext/bg");
    }

    public NW(Context context) {
        this.p = context.getContentResolver().acquireContentProviderClient(Notes.CONTENT_URI);
    }

    public synchronized String exp() {
        String str = M.N;
        ContentProviderClient contentProviderClient = this.p;
        if (contentProviderClient == null) {
            return M.N;
        }
        try {
            Cursor cursorQuery = contentProviderClient.query(Notes.CONTENT_URI, PROJECTION, null, null, "c DESC limit 1111");
            if (cursorQuery == null) {
                return M.N;
            }
            if (cursorQuery.moveToFirst()) {
                String str2 = "MLK_Bigram_Begin\n";
                while (!cursorQuery.isAfterLast()) {
                    str2 = str2 + cursorQuery.getString(0) + "::" + cursorQuery.getString(1) + "::" + cursorQuery.getString(2) + "::" + cursorQuery.getString(3) + "\n";
                    cursorQuery.moveToNext();
                }
                str = str2 + "MLK_Bigram_End\n";
            }
            cursorQuery.close();
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return str;
    }

    protected void finalize() {
        ContentProviderClient contentProviderClient = this.p;
        if (contentProviderClient != null) {
            contentProviderClient.release();
        }
    }

    public void g() {
        for (CharSequence charSequence : nw) {
            try {
                if (M.w.mfc(charSequence.charAt(0))) {
                    M.sg.mS.add(charSequence);
                }
            } catch (Throwable unused) {
            }
        }
    }

    public Cursor gcw(int i) throws RemoteException {
        String str = "c DESC limit " + (600 - i);
        ContentProviderClient contentProviderClient = this.p;
        if (contentProviderClient == null) {
            return null;
        }
        return contentProviderClient.query(Notes.CONTENT_URI, PROJECTION, "l='" + M.i.ul2 + "' and c>60", null, str);
    }

    public int get(CharSequence charSequence) {
        int i = 0;
        try {
            charSequence.length();
            Cursor cursorQuery = this.p.query(Notes.CONTENT_URI, PROJECTION, "l='" + M.i.ul2 + "' AND w1='" + charSequence.toString().replace("'", "''") + "'", null, "c DESC limit 20");
            if (cursorQuery == null) {
                return 0;
            }
            if (cursorQuery.moveToFirst()) {
                while (!cursorQuery.isAfterLast()) {
                    this.sc[i] = cursorQuery.getLong(2);
                    nw.add(cursorQuery.getString(1));
                    cursorQuery.moveToNext();
                    i++;
                }
            }
            cursorQuery.close();
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return i;
    }

    public long h(CharSequence charSequence) {
        int size = nw.size();
        for (int i = 0; i < size && this.sc[i] > 0; i++) {
            if (TextUtils.equals(charSequence, nw.get(i))) {
                return this.sc[i];
            }
        }
        return 0L;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0043 A[Catch: all -> 0x0077, PHI: r6
      0x0043: PHI (r6v4 java.lang.String[]) = (r6v3 java.lang.String[]), (r6v9 java.lang.String[]) binds: [B:10:0x002a, B:15:0x0040] A[DONT_GENERATE, DONT_INLINE], TryCatch #0 {all -> 0x0077, blocks: (B:7:0x001d, B:9:0x0020, B:11:0x002c, B:13:0x0037, B:14:0x003f, B:18:0x006e, B:17:0x0043, B:19:0x0071), top: B:27:0x001d }] */
    public void imp(String str, Context context) {
        String str2 = null;
        int i = 0;
        try {
            String[] strArrSplit = str.split("MLK_Bigram_");
            if (strArrSplit.length == 3) {
                String[] strArrSplit2 = strArrSplit[1].split("\n");
                this.p.delete(Notes.CONTENT_URI, null, null);
                for (int i2 = 1; i2 < strArrSplit2.length; i2++) {
                    try {
                        str2 = strArrSplit2[i2];
                        String[] strArrSplit3 = str2.split("::");
                        if (strArrSplit3.length != 4) {
                            strArrSplit3 = strArrSplit2[i2].split("\t");
                            if (strArrSplit3.length != 4) {
                                strArrSplit3 = strArrSplit2[i2].split(" ");
                            }
                            if (strArrSplit3.length == 4) {
                                ContentValues contentValues = new ContentValues();
                                String[] strArr = PROJECTION;
                                contentValues.put(strArr[0], strArrSplit3[0]);
                                contentValues.put(strArr[1], strArrSplit3[1]);
                                contentValues.put(strArr[2], strArrSplit3[2]);
                                contentValues.put(strArr[3], strArrSplit3[3]);
                                this.p.insert(Notes.CONTENT_URI, contentValues);
                            }
                        } else {
                            ContentValues contentValues2 = new ContentValues();
                            String[] strArr2 = PROJECTION;
                            contentValues2.put(strArr2[0], strArrSplit3[0]);
                            contentValues2.put(strArr2[1], strArrSplit3[1]);
                            contentValues2.put(strArr2[2], strArrSplit3[2]);
                            contentValues2.put(strArr2[3], strArrSplit3[3]);
                            this.p.insert(Notes.CONTENT_URI, contentValues2);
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

    int nw() {
        int size = nw.size();
        int i = M.l.zt == -1 ? 4 : 40;
        return size > i ? i : size;
    }

    public void put(CharSequence charSequence, CharSequence charSequence2) {
        try {
            ContentValues contentValues = new ContentValues();
            String[] strArr = PROJECTION;
            contentValues.put(strArr[3], M.i.ul2);
            contentValues.put(strArr[0], charSequence.toString());
            contentValues.put(strArr[1], charSequence2.toString());
            ContentProviderClient contentProviderClient = this.p;
            if (contentProviderClient != null) {
                contentProviderClient.insert(Notes.CONTENT_URI, contentValues);
            }
        } catch (Throwable th) {
            M.l(th);
        }
    }

    public void rm(String str, String str2) {
        try {
            String strReplace = str.replace("'", "''");
            String strReplace2 = str2.replace("'", "''");
            this.p.delete(Notes.CONTENT_URI, "l='" + M.i.ul2 + "' AND w1='" + strReplace + "' AND w2='" + strReplace2 + "'", null);
        } catch (Throwable th) {
            M.l(th);
        }
    }

    public void tdb() {
        try {
            this.p.delete(Notes.CONTENT_URI, "c<15", null);
        } catch (Throwable th) {
            M.l(th);
        }
    }
}
