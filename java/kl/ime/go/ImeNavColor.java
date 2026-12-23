package kl.ime.go;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Process;
import android.provider.UserDictionary;
import android.view.View;
import android.view.Window;
import android.view.WindowInsetsController;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import kl.ime.oh.I;
import kl.ime.oh.M;
import kl.ime.oh.Suggest;
import kl.ime.oh.V;
import kl.ime.oh.W;

/* JADX INFO: loaded from: classes.dex */
public final class ImeNavColor {
    private static boolean sHasLast;
    private static int sLastColor;
    private static Window sLastWindow;
    private static final Object sShortcutLock = new Object();
    private static final HashMap<String, ArrayList<String>> sShortcuts = new HashMap<>();
    private static volatile boolean sShortcutsLoaded = false;

    private ImeNavColor() {
    }

    /* JADX WARN: Code restructure failed: missing block: B:39:?, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void addShortcutFromCursor(android.database.Cursor r3, java.lang.String r4) {
        /*
            if (r3 == 0) goto L53
            if (r4 != 0) goto L5
            goto L53
        L5:
            java.lang.String r0 = "shortcut"
            int r0 = r3.getColumnIndex(r0)     // Catch: java.lang.Throwable -> L53
            if (r0 >= 0) goto Le
            return
        Le:
            java.lang.String r3 = r3.getString(r0)     // Catch: java.lang.Throwable -> L53
            if (r3 != 0) goto L15
            return
        L15:
            java.lang.String r3 = r3.trim()     // Catch: java.lang.Throwable -> L53
            java.util.Locale r0 = java.util.Locale.ROOT     // Catch: java.lang.Throwable -> L53
            java.lang.String r3 = r3.toLowerCase(r0)     // Catch: java.lang.Throwable -> L53
            java.lang.String r4 = r4.trim()     // Catch: java.lang.Throwable -> L53
            int r0 = r3.length()     // Catch: java.lang.Throwable -> L53
            if (r0 == 0) goto L53
            int r0 = r4.length()     // Catch: java.lang.Throwable -> L53
            if (r0 != 0) goto L30
            goto L53
        L30:
            java.lang.Object r0 = kl.ime.go.ImeNavColor.sShortcutLock     // Catch: java.lang.Throwable -> L53
            monitor-enter(r0)     // Catch: java.lang.Throwable -> L53
            java.util.HashMap<java.lang.String, java.util.ArrayList<java.lang.String>> r1 = kl.ime.go.ImeNavColor.sShortcuts     // Catch: java.lang.Throwable -> L50
            java.lang.Object r2 = r1.get(r3)     // Catch: java.lang.Throwable -> L50
            java.util.ArrayList r2 = (java.util.ArrayList) r2     // Catch: java.lang.Throwable -> L50
            if (r2 != 0) goto L45
            java.util.ArrayList r2 = new java.util.ArrayList     // Catch: java.lang.Throwable -> L50
            r2.<init>()     // Catch: java.lang.Throwable -> L50
            r1.put(r3, r2)     // Catch: java.lang.Throwable -> L50
        L45:
            boolean r3 = r2.contains(r4)     // Catch: java.lang.Throwable -> L50
            if (r3 != 0) goto L4e
            r2.add(r4)     // Catch: java.lang.Throwable -> L50
        L4e:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L50
            goto L53
        L50:
            r3 = move-exception
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L50
            throw r3     // Catch: java.lang.Throwable -> L53
        L53:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: kl.ime.go.ImeNavColor.addShortcutFromCursor(android.database.Cursor, java.lang.String):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void applyNow(V v, Window window, int i, boolean z) {
        if (window == null) {
            return;
        }
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                window.setNavigationBarContrastEnforced(false);
            }
            window.addFlags(Integer.MIN_VALUE);
            window.clearFlags(134217728);
            window.setNavigationBarColor(i);
            if (i == 0) {
                window.setBackgroundDrawable(new ColorDrawable(0));
            }
            View decorView = window.getDecorView();
            if (decorView != null) {
                if (i == 0) {
                    decorView.setBackgroundColor(0);
                    View viewFindViewById = decorView.findViewById(R.id.extractArea);
                    if (viewFindViewById != null) {
                        viewFindViewById.setBackgroundColor(0);
                    }
                    View viewFindViewById2 = decorView.findViewById(R.id.candidatesArea);
                    if (viewFindViewById2 != null) {
                        viewFindViewById2.setBackgroundColor(0);
                    }
                }
                View viewFindViewById3 = decorView.findViewById(R.id.navigationBarBackground);
                if (viewFindViewById3 != null) {
                    viewFindViewById3.setBackgroundColor(i);
                }
                View viewFindViewById4 = decorView.findViewById(R.id.inputArea);
                if (viewFindViewById4 != null) {
                    viewFindViewById4.setBackgroundColor(i);
                }
                if (Build.VERSION.SDK_INT >= 30) {
                    WindowInsetsController windowInsetsController = decorView.getWindowInsetsController();
                    if (windowInsetsController != null) {
                        windowInsetsController.setSystemBarsAppearance(z ? 16 : 0, 16);
                    }
                } else if (Build.VERSION.SDK_INT >= 26) {
                    int systemUiVisibility = decorView.getSystemUiVisibility();
                    decorView.setSystemUiVisibility(z ? systemUiVisibility | 16 : systemUiVisibility & (-17));
                }
            }
            if (v == null || v.mPv == null) {
                return;
            }
            Object parent = v.mPv.getParent();
            if (parent instanceof View) {
                ((View) parent).setBackgroundColor(i);
            }
        } catch (Throwable unused) {
        }
    }

    public static void clearShortcuts() {
        synchronized (sShortcutLock) {
            sShortcuts.clear();
            sShortcutsLoaded = true;
        }
    }

    public static void drawResetIcon(Canvas canvas, float f, Paint paint) {
        if (canvas == null || paint == null) {
            return;
        }
        float f2 = 12.0f * f;
        float f3 = 7.0f * f;
        float f4 = f2 - f3;
        float f5 = f2 + f3;
        canvas.drawArc(new RectF(f4, f4, f5, f5), -45.0f, 290.0f, false, paint);
        double radians = Math.toRadians(-45.0f);
        float fCos = (((float) Math.cos(radians)) * f3) + f2;
        float fSin = (((float) Math.sin(radians)) * f3) + f2;
        double radians2 = Math.toRadians(245.0f);
        float fCos2 = (((float) Math.cos(radians2)) * f3) + f2;
        float fSin2 = f2 + (f3 * ((float) Math.sin(radians2)));
        float f6 = (float) (-Math.sin(radians2));
        float fCos3 = (float) Math.cos(radians2);
        float f7 = f * 3.2f;
        double radians3 = Math.toRadians(38.0d);
        float fCos4 = (float) Math.cos(radians3);
        float fSin3 = (float) Math.sin(radians3);
        float f8 = -f6;
        float f9 = -fCos3;
        float f10 = f8 * fCos4;
        float f11 = f9 * fSin3;
        float f12 = ((f10 - f11) * f7) + fCos2;
        float f13 = f9 * fCos4;
        float f14 = (((f8 * fSin3) + f13) * f7) + fSin2;
        float f15 = ((f10 + f11) * f7) + fCos2;
        float f16 = (f7 * (((-f8) * fSin3) + f13)) + fSin2;
        Path path = new Path();
        path.moveTo(f12, f14);
        path.lineTo(fCos2, fSin2);
        path.lineTo(f15, f16);
        canvas.drawPath(path, paint);
        if (fCos >= -9999.0f || fSin >= -9999.0f) {
            return;
        }
        canvas.drawPoint(fCos, fSin, paint);
    }

    public static void forceSync(V v) {
        sHasLast = false;
        sLastWindow = null;
        sync(v);
    }

    public static void injectUserShortcuts(W w, Suggest suggest) {
        ArrayList arrayList;
        if (w == null || suggest == null) {
            return;
        }
        try {
            if (!sShortcutsLoaded && M.i != null) {
                reloadShortcuts(M.i);
            }
            String strOt = w.ot();
            if (strOt == null) {
                return;
            }
            String lowerCase = strOt.trim().toLowerCase(Locale.ROOT);
            if (lowerCase.length() == 0) {
                return;
            }
            synchronized (sShortcutLock) {
                ArrayList<String> arrayList2 = sShortcuts.get(lowerCase);
                arrayList = (arrayList2 == null || arrayList2.isEmpty()) ? null : new ArrayList(arrayList2);
            }
            if (arrayList == null) {
                return;
            }
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                suggest.addWord((String) arrayList.get(size), 50000 - size);
            }
        } catch (Throwable unused) {
        }
    }

    public static List<CharSequence> injectUserShortcutsIntoList(W w, List<CharSequence> list) {
        ArrayList arrayList;
        if (w == null) {
            return list;
        }
        try {
            if (!sShortcutsLoaded && M.i != null) {
                reloadShortcuts(M.i);
            }
            String strOt = w.ot();
            if (strOt == null) {
                return list;
            }
            String lowerCase = strOt.trim().toLowerCase(Locale.ROOT);
            if (lowerCase.length() == 0) {
                return list;
            }
            synchronized (sShortcutLock) {
                ArrayList<String> arrayList2 = sShortcuts.get(lowerCase);
                arrayList = (arrayList2 == null || arrayList2.isEmpty()) ? null : new ArrayList(arrayList2);
            }
            if (arrayList != null && !arrayList.isEmpty()) {
                ArrayList arrayList3 = list == null ? new ArrayList(arrayList.size()) : list instanceof ArrayList ? (ArrayList) list : new ArrayList(list);
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    String str = (String) arrayList.get(size);
                    for (int size2 = arrayList3.size() - 1; size2 >= 0; size2--) {
                        CharSequence charSequence = (CharSequence) arrayList3.get(size2);
                        if (charSequence != null && charSequence.toString().equalsIgnoreCase(str)) {
                            arrayList3.remove(size2);
                        }
                    }
                    arrayList3.add(0, str);
                }
                return arrayList3;
            }
            return list;
        } catch (Throwable unused) {
            return list;
        }
    }

    public static void invalidateShortcuts() {
        synchronized (sShortcutLock) {
            sShortcutsLoaded = false;
        }
    }

    public static void reloadShortcuts(Context context) {
        if (context == null) {
            return;
        }
        Cursor cursorQuery = null;
        try {
            cursorQuery = context.getContentResolver().query(UserDictionary.Words.CONTENT_URI, new String[]{"word", "shortcut"}, null, null, null);
            synchronized (sShortcutLock) {
                try {
                    sShortcuts.clear();
                    if (cursorQuery != null && cursorQuery.moveToFirst()) {
                        int columnIndex = cursorQuery.getColumnIndex("word");
                        int columnIndex2 = cursorQuery.getColumnIndex("shortcut");
                        if (columnIndex >= 0 && columnIndex2 >= 0) {
                            while (!cursorQuery.isAfterLast()) {
                                String string = cursorQuery.getString(columnIndex);
                                String string2 = cursorQuery.getString(columnIndex2);
                                if (string != null && string2 != null) {
                                    String strTrim = string.trim();
                                    String lowerCase = string2.trim().toLowerCase(Locale.ROOT);
                                    if (strTrim.length() > 0 && lowerCase.length() > 0) {
                                        HashMap<String, ArrayList<String>> map = sShortcuts;
                                        ArrayList<String> arrayList = map.get(lowerCase);
                                        if (arrayList == null) {
                                            arrayList = new ArrayList<>();
                                            map.put(lowerCase, arrayList);
                                        }
                                        if (!arrayList.contains(strTrim)) {
                                            arrayList.add(strTrim);
                                        }
                                    }
                                }
                                cursorQuery.moveToNext();
                            }
                        }
                    }
                    sShortcutsLoaded = true;
                } catch (Throwable th) {
                    throw th;
                }
            }
            if (cursorQuery == null) {
                return;
            }
        } catch (Throwable unused) {
            if (cursorQuery == null) {
                return;
            }
        }
        try {
            cursorQuery.close();
        } catch (Throwable unused2) {
        }
    }

    public static void restartApp(Activity activity) {
        if (activity != null) {
            try {
                Intent launchIntentForPackage = activity.getPackageManager().getLaunchIntentForPackage(activity.getPackageName());
                if (launchIntentForPackage != null) {
                    launchIntentForPackage.addFlags(268468224);
                    activity.startActivity(launchIntentForPackage);
                }
                activity.finishAffinity();
            } catch (Throwable unused) {
            }
        }
        try {
            Process.killProcess(Process.myPid());
        } catch (Throwable unused2) {
        }
    }

    public static View.OnClickListener restartClickListener(final Activity activity) {
        return new View.OnClickListener() { // from class: kl.ime.go.ImeNavColor.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImeNavColor.restartApp(activity);
            }
        };
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void sync(V v) {
        I i;
        final Window window;
        final boolean z;
        if (v == null || v.co == null || v.co.length == 0 || (i = M.i) == null) {
            return;
        }
        try {
            Dialog window2 = i.getWindow();
            if (window2 == null || (window = window2.getWindow()) == null) {
                return;
            }
            final int i2 = 0;
            int i3 = v.co[0];
            int iAlpha = Color.alpha(i3);
            if (v.mM == 0 || iAlpha == 0) {
                z = 0;
            } else if (iAlpha >= 128) {
                i2 = i3;
                z = ((((double) Color.red(i3)) * 0.299d) + (((double) Color.green(i3)) * 0.587d)) + (((double) Color.blue(i3)) * 0.114d) >= 150.0d ? 1 : 0;
            } else {
                i2 = i3;
                z = 0;
            }
            if (sHasLast && sLastColor == i2 && sLastWindow == window) {
                return;
            }
            sHasLast = true;
            sLastColor = i2;
            sLastWindow = window;
            applyNow(v, window, i2, z);
            View decorView = window.getDecorView();
            if (decorView != null) {
                decorView.post(new Runnable() { // from class: kl.ime.go.ImeNavColor.1
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            ImeNavColor.applyNow(M.v, window, i2, z);
                        } catch (Throwable unused) {
                        }
                    }
                });
            }
        } catch (Throwable unused) {
        }
    }
}
