package kl.ime.oh;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import java.io.BufferedReader;
import java.io.FileReader;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class BQS extends Activity {
    static int bigH = 0;
    static int bigW = 0;
    static int mH = 0;
    static int mW = 0;
    static int minH = 0;
    static int minW = 0;
    static boolean touch = true;

    static void dsz() {
        try {
            minW = 485;
            minH = 261;
            bigW = 585;
            bigH = 361;
            BufferedReader bufferedReader = new BufferedReader(new FileReader("/system/etc/okeyboard"));
            while (true) {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                String[] strArrSplit = line.split(":");
                if (strArrSplit[0].equals("size")) {
                    String[] strArrSplit2 = strArrSplit[1].split("x");
                    minW = Integer.parseInt(strArrSplit2[0].trim());
                    minH = Integer.parseInt(strArrSplit2[1].trim());
                } else if (strArrSplit[0].equals("sizeBig")) {
                    String[] strArrSplit3 = strArrSplit[1].split("x");
                    bigW = Integer.parseInt(strArrSplit3[0].trim());
                    bigH = Integer.parseInt(strArrSplit3[1].trim());
                } else if (strArrSplit[0].equals("touch")) {
                    touch = strArrSplit[1].trim().toLowerCase().contains("true");
                }
            }
            if (touch) {
                return;
            }
            minW = M.dm.widthPixels;
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    static void lsz() {
        SharedPreferences sharedPreferences = S.s.sp;
        mW = sharedPreferences.getInt("V.W.L", 0);
        mH = sharedPreferences.getInt("V.H.L", 0);
    }

    public static void sz(Context context) {
        int i;
        final View viewInflate = View.inflate(context, R.layout.bqsz, null);
        lsz();
        dsz();
        int i2 = minH;
        int i3 = mH;
        if (i2 == i3) {
            i = R.id.sm;
        } else {
            i = i3 == bigH ? R.id.bg : R.id.any;
        }
        ((RadioButton) viewInflate.findViewById(i)).setChecked(true);
        V v = M.v;
        V.bqd(viewInflate, context.getResources().getString(R.string.sz), new DialogInterface.OnClickListener() { // from class: kl.ime.oh.BQS.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i4) {
                dialogInterface.dismiss();
                RadioGroup radioGroup = (RadioGroup) viewInflate.findViewById(R.id.sz);
                if (radioGroup.getCheckedRadioButtonId() == R.id.sm) {
                    S.s.s("V.H.L", BQS.minH);
                    S.s.s("V.W.L", BQS.minW);
                } else if (radioGroup.getCheckedRadioButtonId() == R.id.bg) {
                    S.s.s("V.H.L", BQS.bigH);
                    S.s.s("V.W.L", BQS.bigW);
                }
            }
        });
    }

    public static void thm(Context context) {
        View viewInflate = View.inflate(context, R.layout.bqthm, null);
        ((ImageView) viewInflate.findViewById(R.id.i1)).setImageDrawable(new Th(0));
        ((ImageView) viewInflate.findViewById(R.id.i2)).setImageDrawable(new Th(1));
        M.bq.ls();
        V v = M.v;
        final AlertDialog alertDialogBqd2 = V.bqd2(viewInflate, context.getResources().getString(R.string.thm));
        View.OnClickListener onClickListener = new View.OnClickListener() { // from class: kl.ime.oh.BQS.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SharedPreferences.Editor editorSpe = S.s.spe();
                int[] iArr = {-5251608, 2013265919, -13421773, 436207616, -16777216, -12255233, 0, 0, 0, 0, -1439471975, -1, -12896181, -1, -11180425, -12298906, 0, 0, 0};
                int id = view.getId();
                if (id == R.id.i2 || id == R.id.i3 || id == R.id.i4) {
                    iArr[0] = -14211289;
                    iArr[1] = -15658735;
                    iArr[2] = -1;
                    iArr[3] = -10461088;
                    iArr[4] = -1;
                } else {
                    iArr[0] = -1710619;
                }
                for (int i = 0; i < 19; i++) {
                    editorSpe.putInt("V.co" + i, iArr[i]);
                }
                editorSpe.commit();
                alertDialogBqd2.dismiss();
            }
        };
        viewInflate.findViewById(R.id.i1).setOnClickListener(onClickListener);
        viewInflate.findViewById(R.id.i2).setOnClickListener(onClickListener);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setTheme(android.R.style.Theme.DeviceDefault.Light);
        setContentView(R.layout.m);
        if (S.s == null) {
            S.s = new S(this);
        }
        sync();
    }

    void sync() {
        ListView listView = (ListView) findViewById(R.id.lv);
        M.bq.ls();
        ArrayList arrayList = new ArrayList();
        final int iGl = M.bq.gl(arrayList);
        arrayList.add(getString(R.string.aim));
        arrayList.add(getString(R.string.thm));
        if (touch) {
            arrayList.add(getString(R.string.sz));
        }
        listView.setAdapter((ListAdapter) new ArrayAdapter(this, android.R.layout.simple_list_item_1, arrayList));
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: kl.ime.oh.BQS.1
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                int i2 = i - iGl;
                if (i2 == 0) {
                    V v = M.v;
                    V.ld(BQS.this);
                } else if (i2 == 1) {
                    BQS.thm(BQS.this);
                } else {
                    if (i2 != 2) {
                        return;
                    }
                    BQS.sz(BQS.this);
                }
            }
        });
    }
}
