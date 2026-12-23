package kl.ime.go;

import android.R;
import android.app.AlertDialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.AbsListView;
import android.widget.Button;
import android.widget.CheckedTextView;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class DialogThemeHelper {
    private static void applyCardStyle(View view, int i) {
        try {
            Context context = view.getContext();
            view.setBackground(makeCardBg(context, i, 14));
            int iDp = dp(context, 14);
            int iDp2 = dp(context, 10);
            view.setPadding(iDp, iDp2, iDp, iDp2);
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (layoutParams instanceof LinearLayout.LayoutParams) {
                LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
                layoutParams2.setMargins(0, 0, 0, dp(context, 6));
                view.setLayoutParams(layoutParams2);
            }
        } catch (Throwable unused) {
        }
    }

    public static AlertDialog.Builder builder(Context context) {
        try {
            return new AlertDialog.Builder(context, ModernKit.isAppDarkMode(context) ? R.style.Theme.Material.Dialog.Alert : R.style.Theme.Material.Light);
        } catch (Throwable unused) {
            return new AlertDialog.Builder(context);
        }
    }

    private static int dp(Context context, int i) {
        return (int) ((i * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    private static GradientDrawable makeCardBg(Context context, int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(context, i2));
        return gradientDrawable;
    }

    public static void styleDialog(AlertDialog alertDialog) {
        int i;
        int i2;
        int i3;
        if (alertDialog == null) {
            return;
        }
        try {
            Context context = alertDialog.getContext();
            boolean zIsAppDarkMode = ModernKit.isAppDarkMode(context);
            if (zIsAppDarkMode) {
                i = -13946822;
                i2 = -920586;
                i3 = -12959668;
            } else {
                i = -723206;
                i2 = -15000028;
                i3 = -1512205;
            }
            int appAccent = ModernKit.getAppAccent(context, zIsAppDarkMode);
            Window window = alertDialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(makeCardBg(context, i, 22));
                styleRowTree(window.getDecorView(), i2, appAccent, i3);
            }
            ListView listView = alertDialog.getListView();
            if (listView != null) {
                listView.setOnHierarchyChangeListener(new RowStyler(i2, appAccent, i3));
                listView.setCacheColorHint(0);
                styleRowTree(listView, i2, appAccent, i3);
            }
            Button button = alertDialog.getButton(-1);
            if (button != null) {
                button.setTextColor(appAccent);
                button.setAllCaps(false);
                button.setTypeface(Typeface.DEFAULT_BOLD);
            }
            Button button2 = alertDialog.getButton(-2);
            if (button2 != null) {
                button2.setTextColor(appAccent);
                button2.setAllCaps(false);
                button2.setTypeface(Typeface.DEFAULT_BOLD);
            }
            Button button3 = alertDialog.getButton(-3);
            if (button3 != null) {
                button3.setTextColor(appAccent);
                button3.setAllCaps(false);
                button3.setTypeface(Typeface.DEFAULT_BOLD);
            }
        } catch (Throwable unused) {
        }
    }

    public static void styleRowTree(View view, int i, int i2, int i3) {
        if (view == null) {
            return;
        }
        if (view instanceof CheckedTextView) {
            CheckedTextView checkedTextView = (CheckedTextView) view;
            checkedTextView.setTextColor(i);
            try {
                checkedTextView.setCheckMarkTintList(ColorStateList.valueOf(i2));
            } catch (Throwable unused) {
            }
            applyCardStyle(checkedTextView, i3);
            return;
        }
        if (view instanceof CompoundButton) {
            CompoundButton compoundButton = (CompoundButton) view;
            compoundButton.setTextColor(i);
            try {
                compoundButton.setButtonTintList(ColorStateList.valueOf(i2));
            } catch (Throwable unused2) {
            }
            applyCardStyle(compoundButton, i3);
            return;
        }
        if (view instanceof Button) {
            return;
        }
        if (view instanceof TextView) {
            ((TextView) view).setTextColor(i);
            return;
        }
        if (view instanceof AbsListView) {
            ((AbsListView) view).setOnHierarchyChangeListener(new RowStyler(i, i2, i3));
            if (view instanceof ListView) {
                try {
                    ListView listView = (ListView) view;
                    listView.setDivider(new ColorDrawable(0));
                    listView.setDividerHeight(dp(view.getContext(), 6));
                    int iDp = dp(view.getContext(), 12);
                    int iDp2 = dp(view.getContext(), 4);
                    listView.setPadding(iDp, iDp2, iDp, iDp2);
                    listView.setClipToPadding(false);
                } catch (Throwable unused3) {
                }
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int childCount = viewGroup.getChildCount();
            for (int i4 = 0; i4 < childCount; i4++) {
                styleRowTree(viewGroup.getChildAt(i4), i, i2, i3);
            }
        }
    }
}
