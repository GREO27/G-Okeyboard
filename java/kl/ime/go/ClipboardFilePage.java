package kl.ime.go;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceGroup;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.List;
import kl.ime.oh.M;

/* JADX INFO: loaded from: classes.dex */
public class ClipboardFilePage {
    public static final String CLIP_DELIM = "\n——————————————————————————\n";
    public static final String LEGACY_DELIM = "\n---GREO_CLIP---\n";

    class Action implements DialogInterface.OnClickListener {
        final Activity activity;
        final int index;
        final String text;

        Action(Activity activity, int i, String str, boolean z) {
            this.activity = activity;
            this.index = i;
            this.text = str;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            Activity activity = this.activity;
            if (i == 0) {
                try {
                    ClipboardManager clipboardManager = (ClipboardManager) activity.getSystemService("clipboard");
                    if (clipboardManager != null) {
                        clipboardManager.setPrimaryClip(ClipData.newPlainText("clip", this.text));
                    }
                    Toast.makeText(activity, "Copied", 0).show();
                    return;
                } catch (Throwable unused) {
                    return;
                }
            }
            List<String> clipboardTxt = ModernKit.readClipboardTxt(activity);
            int i2 = this.index;
            if (clipboardTxt == null || i2 < 0 || i2 >= clipboardTxt.size()) {
                return;
            }
            clipboardTxt.remove(i2);
            ClipboardFilePage.writeAllClips(activity, clipboardTxt);
            Toast.makeText(activity, "Deleted", 0).show();
            ClipboardFilePage.render(activity);
        }
    }

    public class Back implements Runnable {
        private final Activity act;

        public Back(Activity activity) {
            this.act = activity;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.act.onBackPressed();
        }
    }

    class LongPress implements View.OnLongClickListener {
        final Activity activity;
        final int index;
        final boolean isDeleted;
        final String text;

        LongPress(Activity activity, int i, String str, boolean z) {
            this.activity = activity;
            this.index = i;
            this.text = str;
            this.isDeleted = z;
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            Activity activity = this.activity;
            AlertDialog.Builder builder = DialogThemeHelper.builder(activity);
            CharSequence[] charSequenceArr = new CharSequence[2];
            charSequenceArr[0] = "Copy again";
            boolean z = this.isDeleted;
            charSequenceArr[1] = z ? "Delete permanently" : "Delete";
            builder.setItems(charSequenceArr, new Action(activity, this.index, this.text, z));
            DialogThemeHelper.styleDialog(builder.show());
            return true;
        }
    }

    public class Open implements View.OnClickListener {
        private final Activity act;

        public Open(Activity activity) {
            this.act = activity;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            GOKSettingsUI.openCustomPage(this.act, "clipboard_file");
        }
    }

    public class OpenClipboard implements View.OnClickListener {
        private final Activity act;

        public OpenClipboard(Activity activity) {
            this.act = activity;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            GOKSettingsUI.openCustomPage(this.act, "clipboard");
        }
    }

    private static void addClipRow(Activity activity, LinearLayout linearLayout, GOKSettingsUI.Palette palette, int i, String str, boolean z, int i2, int i3, float f) {
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(i2, i3, i2, i3);
        linearLayout2.setBackground(GOKSettingsUI.makeRectRipple(palette.ripple));
        linearLayout2.setClickable(true);
        linearLayout2.setFocusable(true);
        linearLayout2.setLongClickable(true);
        linearLayout2.setOnLongClickListener(new LongPress(activity, i, str, z));
        TextView textView = new TextView(activity);
        textView.setText(formatPreview(str));
        textView.setTextColor(palette.txtPrimary);
        textView.setTextSize(2, 15.5f);
        textView.setLineSpacing(f, 1.0f);
        linearLayout2.addView(textView);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        addDivider(activity, linearLayout, palette);
    }

    private static void addDivider(Activity activity, LinearLayout linearLayout, GOKSettingsUI.Palette palette) {
        View view = new View(activity);
        view.setBackgroundColor(palette.divider);
        linearLayout.addView(view, new LinearLayout.LayoutParams(-1, Math.max(1, GOKSettingsUI.dp(activity, 1))));
    }

    private static String formatPreview(String str) {
        if (str == null) {
            return M.N;
        }
        int i = 0;
        int i2 = 0;
        while (true) {
            int iIndexOf = str.indexOf(10, i2);
            if (iIndexOf < 0) {
                break;
            }
            i++;
            if (i == 9) {
                if (str.indexOf(10, iIndexOf + 1) < 0) {
                    break;
                }
                return str.substring(0, iIndexOf) + "\n................";
            }
            i2 = iIndexOf + 1;
        }
        return str;
    }

    public static ArrayList getOrderedPrefs(PreferenceGroup preferenceGroup) {
        ArrayList arrayList = new ArrayList();
        if (preferenceGroup == null) {
            return arrayList;
        }
        int preferenceCount = preferenceGroup.getPreferenceCount();
        Preference preference = null;
        Preference preference2 = null;
        for (int i = 0; i < preferenceCount; i++) {
            Preference preference3 = preferenceGroup.getPreference(i);
            if (preference3 != null) {
                String key = preference3.getKey();
                if ("I.as".equals(key)) {
                    preference = preference3;
                } else if ("I.cc".equals(key)) {
                    preference2 = preference3;
                } else {
                    if ("I.ac".equals(key)) {
                        preference3.setSummary("Force word correction; mismatches may occur");
                    }
                    arrayList.add(preference3);
                }
            }
        }
        if (preference != null) {
            int i2 = -1;
            for (int i3 = 0; i3 < arrayList.size(); i3++) {
                if ("I.P".equals(((Preference) arrayList.get(i3)).getKey())) {
                    i2 = i3;
                    break;
                }
            }
            if (i2 >= 0) {
                arrayList.add(i2 + 1, preference);
            } else {
                arrayList.add(preference);
            }
        }
        if (preference2 != null) {
            int i4 = -1;
            for (int i5 = 0; i5 < arrayList.size(); i5++) {
                if ("I.ac".equals(((Preference) arrayList.get(i5)).getKey())) {
                    i4 = i5;
                    break;
                }
            }
            if (i4 >= 0) {
                arrayList.add(i4 + 1, preference2);
            } else {
                arrayList.add(preference2);
            }
        }
        return arrayList;
    }

    public static ArrayList readDeletedClips(Context context) {
        return new ArrayList();
    }

    public static String readRawFile(Context context) {
        int iMin;
        if (context == null) {
            return M.N;
        }
        try {
            File appStorageDir = ModernKit.getAppStorageDir(context);
            if (appStorageDir == null) {
                return M.N;
            }
            File file = new File(appStorageDir, "clipboard.txt");
            if (!file.exists() || (iMin = (int) Math.min(file.length(), 2097152L)) <= 0) {
                return M.N;
            }
            byte[] bArr = new byte[iMin];
            FileInputStream fileInputStream = new FileInputStream(file);
            int i = fileInputStream.read(bArr);
            fileInputStream.close();
            if (i > 0) {
                return new String(bArr, 0, i, "UTF-8");
            }
        } catch (Throwable unused) {
        }
        return M.N;
    }

    public static void render(Activity activity) {
        GOKSettingsUI.Palette paletteOf = GOKSettingsUI.Palette.of(activity, ModernKit.isAppDarkMode(activity));
        GOKSettingsUI.hideActionBar(activity);
        GOKSettingsUI.applySystemBars(activity, paletteOf);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(paletteOf.bgPage);
        linearLayout.setFitsSystemWindows(true);
        if (activity instanceof PreferenceActivity) {
            ListView listView = new ListView(activity);
            listView.setId(R.id.list);
            listView.setVisibility(8);
            linearLayout.addView(listView, new LinearLayout.LayoutParams(0, 0));
        }
        linearLayout.addView(GOKSettingsUI.buildTopAppBar(activity, paletteOf, new Back(activity)));
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setFillViewport(true);
        scrollView.setOverScrollMode(1);
        GOKSettingsUI.configureAutoHideScrollBar(scrollView);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(0, 0, 0, GOKSettingsUI.dp(activity, 32));
        TextView textView = new TextView(activity);
        textView.setText("Saved Copy History");
        textView.setTextColor(paletteOf.txtPrimary);
        textView.setTextSize(2, 22.0f);
        int iDp = GOKSettingsUI.dp(activity, 17);
        textView.setPadding(iDp, GOKSettingsUI.dp(activity, 8), iDp, GOKSettingsUI.dp(activity, 16));
        linearLayout2.addView(textView);
        addDivider(activity, linearLayout2, paletteOf);
        int iDp2 = GOKSettingsUI.dp(activity, 14);
        float fDp = GOKSettingsUI.dp(activity, 2);
        List<String> clipboardTxt = ModernKit.readClipboardTxt(activity);
        ArrayList deletedClips = readDeletedClips(activity);
        int size = clipboardTxt != null ? clipboardTxt.size() : 0;
        if (size <= 0) {
            if (deletedClips.size() <= 0) {
                TextView textView2 = new TextView(activity);
                textView2.setText("No entries in clipboard.txt yet.");
                textView2.setTextColor(paletteOf.txtSecondary);
                textView2.setTextSize(2, 14.0f);
                textView2.setGravity(17);
                int iDp3 = GOKSettingsUI.dp(activity, 24);
                textView2.setPadding(iDp3, GOKSettingsUI.dp(activity, 48), iDp3, iDp3);
                linearLayout2.addView(textView2);
            }
            scrollView.addView(linearLayout2);
            linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            GOKSettingsUI.applySlideAnimation(activity, linearLayout);
            activity.setContentView(linearLayout);
        }
        for (int i = 0; i < size; i++) {
            String str = clipboardTxt.get(i);
            if (str == null) {
                str = M.N;
            }
            addClipRow(activity, linearLayout2, paletteOf, i, str, false, iDp, iDp2, fDp);
        }
        int size2 = deletedClips.size();
        if (size2 > 0) {
            TextView textView3 = new TextView(activity);
            textView3.setText(M.N);
            textView3.setTextColor(paletteOf.accent);
            textView3.setTextSize(2, 13.0f);
            textView3.setPadding(iDp, GOKSettingsUI.dp(activity, 20), iDp, GOKSettingsUI.dp(activity, 10));
            linearLayout2.addView(textView3);
            addDivider(activity, linearLayout2, paletteOf);
            for (int i2 = 0; i2 < size2; i2++) {
                String str2 = (String) deletedClips.get(i2);
                if (str2 == null) {
                    str2 = M.N;
                }
                addClipRow(activity, linearLayout2, paletteOf, i2, str2, true, iDp, iDp2, fDp);
            }
        }
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        GOKSettingsUI.applySlideAnimation(activity, linearLayout);
        activity.setContentView(linearLayout);
    }

    public static String[] splitClips(String str) {
        return splitSection(str);
    }

    private static String[] splitSection(String str) {
        ArrayList arrayList = new ArrayList();
        if (str == null || str.trim().isEmpty()) {
            return new String[0];
        }
        String str2 = CLIP_DELIM;
        if (!str.contains(CLIP_DELIM)) {
            str2 = LEGACY_DELIM;
        }
        int length = str2.length();
        int i = 0;
        while (true) {
            int iIndexOf = str.indexOf(str2, i);
            if (iIndexOf < 0) {
                break;
            }
            String strSubstring = str.substring(i, iIndexOf);
            if (!strSubstring.isEmpty()) {
                arrayList.add(strSubstring);
            }
            i = iIndexOf + length;
        }
        String strSubstring2 = str.substring(i);
        if (!strSubstring2.isEmpty()) {
            arrayList.add(strSubstring2);
        }
        return (String[]) arrayList.toArray(new String[arrayList.size()]);
    }

    public static void writeAllClips(Context context, List list) {
        writeSections(context, list, readDeletedClips(context));
    }

    public static void writeSections(Context context, List list, List list2) {
        int size;
        if (context == null) {
            return;
        }
        try {
            File appStorageDir = ModernKit.getAppStorageDir(context);
            if (appStorageDir == null) {
                return;
            }
            File file = new File(appStorageDir, "clipboard.txt");
            StringBuilder sb = new StringBuilder();
            if (list != null) {
                int size2 = list.size();
                for (int i = 0; i < size2; i++) {
                    if (i > 0) {
                        sb.append(CLIP_DELIM);
                    }
                    String str = (String) list.get(i);
                    if (str != null) {
                        sb.append(str);
                    }
                }
            }
            if (list2 != null && (size = list2.size()) > 0) {
                for (int i2 = 0; i2 < size; i2++) {
                    if (i2 > 0) {
                        sb.append(CLIP_DELIM);
                    }
                    String str2 = (String) list2.get(i2);
                    if (str2 != null) {
                        sb.append(str2);
                    }
                }
            }
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            fileOutputStream.write(sb.toString().getBytes("UTF-8"));
            fileOutputStream.close();
        } catch (Throwable unused) {
        }
    }
}
