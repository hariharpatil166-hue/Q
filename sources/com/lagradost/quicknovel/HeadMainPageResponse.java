package com.lagradost.quicknovel;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0002\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J#\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/HeadMainPageResponse;", "", "url", "", "list", "", "Lcom/lagradost/quicknovel/SearchResponse;", "(Ljava/lang/String;Ljava/util/List;)V", "getList", "()Ljava/util/List;", "getUrl", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final /* data */ class HeadMainPageResponse {
    private final List<SearchResponse> list;
    private final String url;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ HeadMainPageResponse copy$default(HeadMainPageResponse headMainPageResponse, String str, List list, int i, Object obj) {
        if ((i & 1) != 0) {
            str = headMainPageResponse.url;
        }
        if ((i & 2) != 0) {
            list = headMainPageResponse.list;
        }
        return headMainPageResponse.copy(str, list);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    public final List<SearchResponse> component2() {
        return this.list;
    }

    public final HeadMainPageResponse copy(String url, List<SearchResponse> list) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(list, "list");
        return new HeadMainPageResponse(url, list);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof HeadMainPageResponse)) {
            return false;
        }
        HeadMainPageResponse headMainPageResponse = (HeadMainPageResponse) other;
        return Intrinsics.areEqual(this.url, headMainPageResponse.url) && Intrinsics.areEqual(this.list, headMainPageResponse.list);
    }

    public int hashCode() {
        return (this.url.hashCode() * 31) + this.list.hashCode();
    }

    public String toString() {
        return "HeadMainPageResponse(url=" + this.url + ", list=" + this.list + ")";
    }

    public HeadMainPageResponse(String url, List<SearchResponse> list) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(list, "list");
        this.url = url;
        this.list = list;
    }

    public final String getUrl() {
        return this.url;
    }

    public final List<SearchResponse> getList() {
        return this.list;
    }
}
