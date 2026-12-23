package kl.ime.go;

import android.content.SharedPreferences;
import android.preference.PreferenceActivity;
import android.preference.PreferenceGroup;
import android.view.View;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class GOKSettingsUI$$ExternalSyntheticLambda31 implements View.OnClickListener {
    public final /* synthetic */ PreferenceActivity f$0;
    public final /* synthetic */ int f$1;
    public final /* synthetic */ String f$2;
    public final /* synthetic */ GOKSettingsUI.Palette f$3;
    public final /* synthetic */ SharedPreferences f$4;
    public final /* synthetic */ PreferenceGroup f$5;

    public /* synthetic */ GOKSettingsUI$$ExternalSyntheticLambda31(PreferenceActivity preferenceActivity, int i, String str, GOKSettingsUI.Palette palette, SharedPreferences sharedPreferences, PreferenceGroup preferenceGroup) {
        this.f$0 = preferenceActivity;
        this.f$1 = i;
        this.f$2 = str;
        this.f$3 = palette;
        this.f$4 = sharedPreferences;
        this.f$5 = preferenceGroup;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        GOKSettingsUI.lambda$buildLayoutsTopSection$36(this.f$0, this.f$1, this.f$2, this.f$3, this.f$4, this.f$5, view);
    }
}
