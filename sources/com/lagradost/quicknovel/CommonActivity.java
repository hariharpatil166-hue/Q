package com.lagradost.quicknovel;

import android.content.Context;
import androidx.constraintlayout.widget.ConstraintLayout;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J#\u0010\n\u001a\u00020\u000b2\b\b\u0001\u0010\f\u001a\u00020\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\rH\u0007¢\u0006\u0002\u0010\u000fJ#\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u00102\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\rH\u0007¢\u0006\u0002\u0010\u0011R&\u0010\u0003\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e¢\u0006\u0014\n\u0000\u0012\u0004\b\u0005\u0010\u0002\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\t¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/CommonActivity;", "", "()V", "activity", "Landroid/content/Context;", "getActivity$annotations", "getActivity", "()Landroid/content/Context;", "setActivity", "(Landroid/content/Context;)V", "showToast", "", "message", "", "duration", "(ILjava/lang/Integer;)V", "", "(Ljava/lang/String;Ljava/lang/Integer;)V", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class CommonActivity {
    public static final CommonActivity INSTANCE = new CommonActivity();
    private static Context activity;

    @JvmStatic
    public static /* synthetic */ void getActivity$annotations() {
    }

    @JvmStatic
    public static final void showToast(int message, Integer duration) {
    }

    @JvmStatic
    public static final void showToast(String message, Integer duration) {
    }

    private CommonActivity() {
    }

    public static final Context getActivity() {
        return activity;
    }

    public static final void setActivity(Context context) {
        activity = context;
    }

    public static /* synthetic */ void showToast$default(String str, Integer num, int i, Object obj) {
        if ((i & 2) != 0) {
            num = null;
        }
        showToast(str, num);
    }

    public static /* synthetic */ void showToast$default(int i, Integer num, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            num = null;
        }
        showToast(i, num);
    }
}
