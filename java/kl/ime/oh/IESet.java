package kl.ime.oh;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.Map;
import kl.ime.go.GOKSettingsUI;

/* JADX INFO: loaded from: classes.dex */
public class IESet extends IE {
    private static final String d1 = "__";
    private static final String d2 = "::";
    private String ext;

    private boolean hi(Intent intent) {
        String type;
        Uri data = intent.getData();
        if (data == null) {
            return false;
        }
        try {
            if (data.getScheme().startsWith("content")) {
                if (intent != null && (type = intent.getType()) != null && type.startsWith("text/")) {
                    imc(data);
                } else if (M.i != null) {
                    SharedPreferences.Editor editorSpe = S.s.spe();
                    editorSpe.putString(S.WPU, data.toString());
                    int flags = intent.getFlags();
                    editorSpe.putBoolean("V.WP", (flags & 1) == 1);
                    editorSpe.putBoolean("V.WP.L", (flags & 2) == 2);
                    if (M.v.co[0] > -2013265920 && M.v.co[0] < 0) {
                        M.v.co[0] = (-2013265920) | (M.v.co[0] & 16777215);
                        editorSpe.putInt("V.co0", M.v.co[0]);
                    }
                    editorSpe.commit();
                    S.s.wp(data, this);
                    M.v.mPv.swp();
                    M.i.tg();
                    M.i.sk();
                } else {
                    M.msg(this, "Please use keyboard before setting its wallpaper");
                }
                finish();
                return true;
            }
        } catch (Throwable th) {
            M.err(th);
        }
        String lastPathSegment = data.getLastPathSegment();
        if (lastPathSegment != null && lastPathSegment.endsWith(".mok.txt")) {
            if (Old.api(23)) {
                View viewInflate = getLayoutInflater().inflate(R.layout.ie, (ViewGroup) null);
                setContentView(viewInflate);
                this.et = (TextView) findViewById(R.id.ebox);
                this.et.setText(this.s);
                viewInflate.findViewById(R.id.share).setOnClickListener(this);
                viewInflate.findViewById(R.id.copy).setOnClickListener(this);
                viewInflate.findViewById(R.id.paste).setOnClickListener(this);
                viewInflate.findViewById(R.id.save).setOnClickListener(this);
            } else {
                M.msg("Sorry import from external file only available for Android 6 or above");
                finish();
            }
            return true;
        }
        DialogInterface.OnDismissListener onDismissListener = new DialogInterface.OnDismissListener() { // from class: kl.ime.oh.IESet.1
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                IESet.this.finish();
            }
        };
        String schemeSpecificPart = data.getSchemeSpecificPart();
        if (schemeSpecificPart.startsWith("//okbdtheme.appspot.com/e.html?")) {
            schemeSpecificPart = schemeSpecificPart.substring(31);
        }
        final String str = schemeSpecificPart;
        if (str.charAt(3) == 'S') {
            AlertDialog.Builder builder = new AlertDialog.Builder(this);
            builder.setCancelable(true);
            DialogInterface.OnClickListener onClickListener = new DialogInterface.OnClickListener() { // from class: kl.ime.oh.IESet.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    if (i == -1) {
                        IESet.parse(str, IESet.this.getBaseContext(), true);
                    }
                    IESet.this.finish();
                    if (M.i != null) {
                        M.i.pn = null;
                    }
                    if (M.i != null) {
                        M.i.tg();
                        M.i.sk();
                    }
                }
            };
            builder.setPositiveButton(android.R.string.ok, onClickListener);
            builder.setNeutralButton(android.R.string.cancel, onClickListener);
            builder.setOnDismissListener(onDismissListener);
            builder.setMessage(getString(R.string.rpl));
            builder.show();
        } else if (M.i == null || M.i.ic == null) {
            finish();
        } else {
            M.l.pcd(str, onDismissListener, null, new AlertDialog.Builder(this), this);
            if (M.i != null) {
                M.i.tg();
                M.i.sk();
            }
        }
        return true;
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 7 */
    private void imc(Uri uri) {
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(getContentResolver().openInputStream(uri)));
            String line = bufferedReader.readLine();
            if (line != null) {
                if (!line.startsWith("OK_Settings_Begin")) {
                    M.msg("Unknown file");
                    return;
                }
                SharedPreferences.Editor editorEdit = PreferenceManager.getDefaultSharedPreferences(this).edit();
                for (String line2 = bufferedReader.readLine(); line2 != null && line2.startsWith(d1); line2 = bufferedReader.readLine()) {
                    pi(line2.substring(2), editorEdit);
                }
                editorEdit.commit();
                if (M.i != null) {
                    M.i.pn = null;
                }
                GOKSettingsUI.onSettingsImported(this);
                M.msg("Done");
            }
            while (bufferedReader.readLine() != null) {
            }
        } catch (Throwable th) {
            M.err(th);
        }
    }

    static String parse(String str, Context context, boolean z) {
        if (M.i != null) {
            M.i.pn = null;
        }
        SharedPreferences.Editor editorEdit = PreferenceManager.getDefaultSharedPreferences(context).edit();
        if (z) {
            editorEdit.putInt("V.co10", 1996488704);
            editorEdit.putInt("V.co11", -1);
            editorEdit.putInt("V.co12", 0);
            editorEdit.putInt("V.co13", 0);
            editorEdit.putInt("V.co14", 0);
            editorEdit.putInt("V.co15", 0);
        }
        String[] strArrSplit = str.split("OK_Settings_");
        if (strArrSplit.length != 3) {
            return "Invalid data / error";
        }
        String[] strArrSplit2 = strArrSplit[1].split(d1);
        for (int i = 1; i < strArrSplit2.length; i++) {
            String[] strArrSplit3 = strArrSplit2[i].split(d2, -1);
            if (strArrSplit3.length != 3) {
                return "error: " + strArrSplit2[i];
            }
            char cCharAt = strArrSplit3[2].charAt(0);
            if (cCharAt != 'B') {
                if (cCharAt == 'F') {
                    editorEdit.putFloat(strArrSplit3[0], Float.parseFloat(strArrSplit3[1]));
                } else if (cCharAt == 'I') {
                    editorEdit.putInt(strArrSplit3[0], Integer.parseInt(strArrSplit3[1]));
                } else if (cCharAt == 'L') {
                    editorEdit.putLong(strArrSplit3[0], Long.parseLong(strArrSplit3[1]));
                } else if (cCharAt == 'S') {
                    editorEdit.putString(strArrSplit3[0], strArrSplit3[1].replace(" ", M.N).replace("\n", M.N).replace("%0A", "\n").replace("%20", " ").replace("%5F%5F", d1).replace("%3A%3A", d2));
                } else {
                    if (cCharAt != 'X') {
                        return "unknown type: " + strArrSplit2[i];
                    }
                    editorEdit.putInt(strArrSplit3[0], (int) Long.parseLong(strArrSplit3[1], 16));
                }
            } else if (!z || !strArrSplit3[0].contains("V.WP")) {
                editorEdit.putBoolean(strArrSplit3[0], strArrSplit3[1].charAt(0) == 't');
            }
        }
        editorEdit.commit();
        GOKSettingsUI.onSettingsImported(context);
        return "Saved";
    }

    private void parse() {
        M.msg(this, parse(this.s.toString(), this, false));
    }

    private String pi(String str, SharedPreferences.Editor editor) {
        String[] strArrSplit = str.split(d2, -1);
        if (strArrSplit.length != 3) {
            return "error: ";
        }
        char cCharAt = strArrSplit[2].charAt(0);
        if (cCharAt == 'B') {
            editor.putBoolean(strArrSplit[0], strArrSplit[1].charAt(0) == 't');
            return null;
        }
        if (cCharAt == 'F') {
            editor.putFloat(strArrSplit[0], Float.parseFloat(strArrSplit[1]));
            return null;
        }
        if (cCharAt == 'I') {
            editor.putInt(strArrSplit[0], Integer.parseInt(strArrSplit[1]));
            return null;
        }
        if (cCharAt == 'L') {
            editor.putLong(strArrSplit[0], Long.parseLong(strArrSplit[1]));
            return null;
        }
        if (cCharAt == 'S') {
            editor.putString(strArrSplit[0], strArrSplit[1].replace(" ", M.N).replace("\n", M.N).replace("%0A", "\n").replace("%20", " ").replace("%5F%5F", d1).replace("%3A%3A", d2));
            return null;
        }
        if (cCharAt != 'X') {
            return "unknown type: ";
        }
        editor.putInt(strArrSplit[0], (int) Long.parseLong(strArrSplit[1], 16));
        return null;
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 8 */
    static String stg(boolean z, Context context) {
        char c;
        String string;
        String str = "OK_Settings_Begin";
        for (Map.Entry<String, ?> entry : PreferenceManager.getDefaultSharedPreferences(context).getAll().entrySet()) {
            String key = entry.getKey();
            if (!key.contains("Sy1") && !key.contains("kmj") && (!z || key.contains("V.co") || key.contains("K.ra") || key.contains("V.FB") || key.contains("K.fs") || key.contains("K.rx") || key.contains("K.gh") || key.contains("K.gw"))) {
                Object value = entry.getValue();
                if (value != null) {
                    char cCharAt = entry.getValue().getClass().getSimpleName().charAt(0);
                    if (key.contains("V.co")) {
                        string = Integer.toHexString(((Integer) value).intValue());
                        c = 'X';
                    } else {
                        c = cCharAt;
                        string = value.toString();
                    }
                    str = str + "\n__" + key + d2 + string.replace(" ", "%20").replace("\n", "%0A").replace(d1, "%5F%5F").replace(d2, "%3A%3A") + d2 + c;
                }
            }
        }
        return str + "\nOK_Settings_End\n";
    }

    @Override // kl.ime.oh.IE
    protected String fn() {
        return super.fn() + this.ext;
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Intent intent = getIntent();
        if (hi(intent)) {
            return;
        }
        Bundle extras = intent.getExtras();
        boolean z = extras != null && extras.getBoolean("thm");
        this.ext = z ? ".theme" : ".settings";
        this.s = stg(z, this);
        s();
    }

    @Override // kl.ime.oh.IE
    public void onSave() {
        try {
            parse();
            finish();
        } catch (Throwable th) {
            M.msg(this, "Invalid settings");
            M.l(th);
        }
    }
}
