package kl.ime.oh;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.CheckBoxPreference;
import android.preference.ListPreference;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceGroup;
import android.preference.PreferenceScreen;
import kl.ime.go.GOKSettingsUI;
import kl.ime.go.ModernKit;

/* JADX INFO: loaded from: classes.dex */
public final class SA extends PreferenceActivity implements SharedPreferences.OnSharedPreferenceChangeListener {
    private void rm(String str, PreferenceGroup preferenceGroup) {
        preferenceGroup.removePreference(findPreference(str));
    }

    private void ss() {
        if (S.s != null) {
            if (M.i != null) {
                M.i.pn = null;
            }
            String strGsd = S.s.gsd();
            ss("C.p", strGsd.substring(0, Math.min(strGsd.length(), 160)).replace('\n', ' '));
            ss("L.ed1", S.s.g("L.ed1", "[W.LEFT][REDO][ã→a][UNDO][W.RIGHT]\n[TRANSLATE][PASTE][UP][COPY][CUT]\n[TAB][LEFT][ALL][RIGHT][WDEL]\n[SHIFT][HOME][DOWN][END][DEL]\n[LOCK][PGUP][SPACE][PGDN][ENTER]"));
            ss("L.123", S.s.g("L.123", "=123/[4D:$    £¥€₹][Del]\n*456#[4D:%     ‰ ‱](\n+789[4D:- [MC:am] [MC:pm]][4D::    @℉;℃])\n[Lock][ALTGR:,]0[SPACE][][SYM:.][Enter]"));
            ss("MDFR", S.s.g("MDFR", "v+´=ǘ\n:+.=😶\ne+˜=ẽ\ny+˜=ỹ"));
            ss("L.FN", S.s.g("L.FN", "[ESC][F1][F2][F3][INFO][APP:com.android.settings]\n[TAB][F4][F5][F6][MC:[CTRL]c:^C][MC:{{dd MMMM yyyy}} :date]\n[CAPS][F7][F8][F9][SYSRQ][MC:{{HH.mm}} :time]\n[INSERT][F10][F11][F12][SCRLCK][MC:find -iname :find]\n[Lock][CTRL][SPACE][ALT][NUMLCK][ENTER]"));
            ss("L.lang", S.s.g("L.lang", "[LANGS][IME][LAYOUTS]\n[LANG:04][LANG:en][LAYOUT:04]\n[LANG:03][LANG:06][LAYOUT:03]\n[LANG:02][LANG:05][LAYOUT:02]\n[LANG:01][LANG:00][LAYOUT:01]"));
            ss("L.emj", S.s.g("L.emj", "[EMJ:36][EMJ:01][EMJ:02][EMJ:03][EMJ:04][EMJ:05][EMJ:06][EMJ:07][EMJ:08]\n[EMJ:09][EMJ:10][EMJ:11][EMJ:12][EMJ:13][EMJ:14][EMJ:15][EMJ:16][EMJ:17]\n[EMJ:18][EMJ:19][EMJ:20][EMJ:21][EMJ:22][EMJ:23][EMJ:24][EMJ:25][EMJ:26]\n[EMJ:27][EMJ:28][EMJ:29][EMJ:30][EMJ:31][EMJ:32][EMJ:33][EMJ:34][EMJ:35]\n[LOCK][EMJ:00][SPACE][][DEL][ENTER]"));
            int length = M.jb() ? E.e1.length : 9;
            for (int i = 0; i < length; i++) {
                String str = "S.emj" + i;
                String strG = S.s.g(str);
                if (strG != null) {
                    int iIndexOf = strG.indexOf(10, 50);
                    if (iIndexOf > 0) {
                        strG = strG.substring(0, iIndexOf) + "...";
                    }
                    ss(str, strG.replace('\n', ' '));
                } else {
                    ss(str, M.N);
                }
            }
        }
    }

    private void ss(String str, String str2) {
        try {
            Preference preferenceFindPreference = findPreference(str);
            if (preferenceFindPreference != null) {
                preferenceFindPreference.setSummary(str2);
            }
        } catch (Throwable th) {
            M.lw = "ss s=" + str + " s2=" + str2;
            M.err(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tr() {
        M.k.tr(this);
    }

    private void us1(String str, int i) {
        try {
            ListPreference listPreference = (ListPreference) findPreference(str);
            listPreference.setSummary(getResources().getStringArray(i)[listPreference.findIndexOfValue(listPreference.getValue())]);
        } catch (Throwable unused) {
        }
    }

    @Override // android.preference.PreferenceActivity, android.app.Activity
    public void onBackPressed() {
        if (GOKSettingsUI.handleBackPressed(this)) {
            return;
        }
        super.onBackPressed();
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0083 A[Catch: all -> 0x0110, TryCatch #0 {all -> 0x0110, blocks: (B:3:0x0002, B:5:0x0006, B:6:0x000d, B:10:0x001d, B:12:0x002e, B:14:0x003a, B:16:0x006b, B:19:0x0077, B:21:0x007b, B:24:0x0088, B:26:0x008c, B:29:0x0099, B:33:0x00a4, B:28:0x0094, B:23:0x0083, B:18:0x0072), top: B:38:0x0002 }] */
    @Override // android.preference.PreferenceActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        try {
            if (S.s == null) {
                S.s = new S(this);
            }
            setTheme(!S.s.g("V.dt", true) ? android.R.style.Theme.DeviceDefault.Light : android.R.style.Theme.DeviceDefault);
            getListView().setLayoutDirection(1);
            super.onCreate(bundle);
            if (M.i == null) {
                M.msg(this, R.string.se);
                M.en(this);
                finish();
                return;
            }
            addPreferencesFromResource(R.xml.prefs);
            PreferenceScreen preferenceScreen = (PreferenceScreen) findPreference("Main");
            ((PreferenceScreen) preferenceScreen.findPreference("lg")).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: kl.ime.oh.SA.1
                @Override // android.preference.Preference.OnPreferenceClickListener
                public boolean onPreferenceClick(Preference preference) {
                    M.i.sk();
                    I.slp();
                    M.k.hl();
                    M.v.iv();
                    return false;
                }
            });
            ((PreferenceScreen) preferenceScreen.findPreference("lo")).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: kl.ime.oh.SA.2
                @Override // android.preference.Preference.OnPreferenceClickListener
                public boolean onPreferenceClick(Preference preference) {
                    M.k.hl2();
                    M.i.sk();
                    M.v.iv();
                    return false;
                }
            });
            if (M.l == null || M.l.zt == -1) {
                rm("Zh", preferenceScreen);
            }
            if (M.lc != null) {
                L l = M.l;
                if (L.s != L.sJa) {
                    rm("Ja", preferenceScreen);
                }
            } else {
                rm("Ja", preferenceScreen);
            }
            if (M.i == null || M.i.cm()) {
                rm("mbs", preferenceScreen);
            }
            rm(M.jb() ? "Sy2" : "Sy1", (PreferenceGroup) preferenceScreen.findPreference("lay"));
            ss();
            ((PreferenceScreen) preferenceScreen.findPreference("abt")).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: kl.ime.oh.SA.3
                @Override // android.preference.Preference.OnPreferenceClickListener
                public boolean onPreferenceClick(Preference preference) {
                    M.v.abt(SA.this);
                    return false;
                }
            });
            ((PreferenceScreen) preferenceScreen.findPreference("wp")).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: kl.ime.oh.SA.4
                @Override // android.preference.Preference.OnPreferenceClickListener
                public boolean onPreferenceClick(Preference preference) {
                    M.k.wp();
                    return false;
                }
            });
            ((PreferenceScreen) preferenceScreen.findPreference("sh")).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: kl.ime.oh.SA.5
                @Override // android.preference.Preference.OnPreferenceClickListener
                public boolean onPreferenceClick(Preference preference) {
                    return false;
                }
            });
            ((PreferenceScreen) preferenceScreen.findPreference("I.trn")).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: kl.ime.oh.SA.6
                @Override // android.preference.Preference.OnPreferenceClickListener
                public boolean onPreferenceClick(Preference preference) {
                    SA.this.tr();
                    return false;
                }
            });
            ((CheckBoxPreference) preferenceScreen.findPreference("V.dt")).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: kl.ime.oh.SA.7
                @Override // android.preference.Preference.OnPreferenceClickListener
                public boolean onPreferenceClick(Preference preference) {
                    SA.this.finish();
                    M.sa(new Intent(SA.this.getApplicationContext(), (Class<?>) SA.class));
                    return true;
                }
            });
            getPreferenceManager().getSharedPreferences().registerOnSharedPreferenceChangeListener(this);
            setSelection(2);
        } catch (Throwable th) {
            th.printStackTrace();
            M.err(th);
        }
    }

    @Override // android.preference.PreferenceActivity, android.app.ListActivity, android.app.Activity
    protected void onDestroy() {
        getPreferenceManager().getSharedPreferences().unregisterOnSharedPreferenceChangeListener(this);
        super.onDestroy();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        ModernKit.styleBasePreferenceActivity(this);
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        ss();
    }
}
