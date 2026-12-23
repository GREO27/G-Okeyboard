package kl.ime.go;

import android.R;
import android.app.AlertDialog;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.view.Window;

/* JADX INFO: loaded from: classes.dex */
public class MenuPerfHelper {
    private static int sLastDivider;
    private static int sLastInputBg;
    private static int sLastRadius;
    private static Drawable.ConstantState sTemplate;

    public static void disableAnim(AlertDialog alertDialog) {
        if (alertDialog == null) {
            return;
        }
        try {
            Window window = alertDialog.getWindow();
            if (window != null) {
                window.setWindowAnimations(0);
            }
        } catch (Throwable unused) {
        }
    }

    public static Drawable getRowBg(Context context, int i, int i2, int i3) {
        Drawable.ConstantState constantState = sTemplate;
        if (constantState != null && sLastInputBg == i && sLastDivider == i2 && sLastRadius == i3) {
            return constantState.newDrawable();
        }
        float f = i3;
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(f);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(i2);
        gradientDrawable2.setCornerRadius(f);
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_pressed}, gradientDrawable2);
        stateListDrawable.addState(new int[0], gradientDrawable);
        Drawable.ConstantState constantState2 = stateListDrawable.getConstantState();
        if (constantState2 != null) {
            sTemplate = constantState2;
            sLastInputBg = i;
            sLastDivider = i2;
            sLastRadius = i3;
        }
        return stateListDrawable;
    }
}
