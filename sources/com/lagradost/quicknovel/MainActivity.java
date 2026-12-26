package com.lagradost.quicknovel;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.nicehttp.Requests;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0004"}, d2 = {"Lcom/lagradost/quicknovel/MainActivity;", "", "()V", "Companion", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class MainActivity {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static Requests app = new Requests(null, null, null, null, null, 0, null, 0, null, 511, null);

    public static final Requests getApp() {
        return INSTANCE.getApp();
    }

    @JvmStatic
    public static final void loadPreviewPage(SearchResponse searchResponse) {
        INSTANCE.loadPreviewPage(searchResponse);
    }

    @JvmStatic
    public static final void loadResult(String str, String str2, int i, String str3) {
        INSTANCE.loadResult(str, str2, i, str3);
    }

    public static final void setApp(Requests requests) {
        INSTANCE.setApp(requests);
    }

    /* JADX INFO: compiled from: MainAPI.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rH\u0007J.\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\b\b\u0002\u0010\u0012\u001a\u00020\u00132\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0010H\u0007R$\u0010\u0003\u001a\u00020\u00048\u0006@\u0006X\u0087\u000e¢\u0006\u0014\n\u0000\u0012\u0004\b\u0005\u0010\u0002\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\t¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/MainActivity$Companion;", "", "()V", "app", "Lcom/lagradost/nicehttp/Requests;", "getApp$annotations", "getApp", "()Lcom/lagradost/nicehttp/Requests;", "setApp", "(Lcom/lagradost/nicehttp/Requests;)V", "loadPreviewPage", "", "searchResponse", "Lcom/lagradost/quicknovel/SearchResponse;", "loadResult", "url", "", "apiName", "startAction", "", "startChapterUrl", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        @JvmStatic
        public static /* synthetic */ void getApp$annotations() {
        }

        @JvmStatic
        public final void loadPreviewPage(SearchResponse searchResponse) {
            Intrinsics.checkNotNullParameter(searchResponse, "searchResponse");
        }

        @JvmStatic
        public final void loadResult(String url, String apiName, int startAction, String startChapterUrl) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(apiName, "apiName");
        }

        private Companion() {
        }

        public final Requests getApp() {
            return MainActivity.app;
        }

        public final void setApp(Requests requests) {
            Intrinsics.checkNotNullParameter(requests, "<set-?>");
            MainActivity.app = requests;
        }

        public static /* synthetic */ void loadResult$default(Companion companion, String str, String str2, int i, String str3, int i2, Object obj) {
            if ((i2 & 4) != 0) {
                i = 0;
            }
            if ((i2 & 8) != 0) {
                str3 = null;
            }
            companion.loadResult(str, str2, i, str3);
        }
    }
}
