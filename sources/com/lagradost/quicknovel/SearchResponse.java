package com.lagradost.quicknovel;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u001c\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001BY\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0016\b\u0002\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b¢\u0006\u0002\u0010\fJ\t\u0010#\u001a\u00020\u0003HÆ\u0003J\t\u0010$\u001a\u00020\u0003HÆ\u0003J\u000b\u0010%\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010&\u001a\u0004\u0018\u00010\u0007HÆ\u0003¢\u0006\u0002\u0010\u001eJ\u000b\u0010'\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010(\u001a\u00020\u0003HÆ\u0003J\u0017\u0010)\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000bHÆ\u0003Jh\u0010*\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\u0016\b\u0002\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000bHÆ\u0001¢\u0006\u0002\u0010+J\u0013\u0010,\u001a\u00020-2\b\u0010.\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010/\u001a\u00020\u0007HÖ\u0001J\t\u00100\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u000f\u001a\u00020\u00108F¢\u0006\u0006\u001a\u0004\b\u0011\u0010\u0012R\u001c\u0010\b\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u000e\"\u0004\b\u0014\u0010\u0015R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u000eR(\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0017\u0010\u0018\"\u0004\b\u0019\u0010\u001aR\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001b\u0010\u000e\"\u0004\b\u001c\u0010\u0015R\u001e\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0086\u000e¢\u0006\u0010\n\u0002\u0010!\u001a\u0004\b\u001d\u0010\u001e\"\u0004\b\u001f\u0010 R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u000e¨\u00061"}, d2 = {"Lcom/lagradost/quicknovel/SearchResponse;", "", "name", "", "url", "posterUrl", "rating", "", "latestChapter", "apiName", "posterHeaders", "", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V", "getApiName", "()Ljava/lang/String;", "image", "Lcom/lagradost/quicknovel/UiImage;", "getImage", "()Lcom/lagradost/quicknovel/UiImage;", "getLatestChapter", "setLatestChapter", "(Ljava/lang/String;)V", "getName", "getPosterHeaders", "()Ljava/util/Map;", "setPosterHeaders", "(Ljava/util/Map;)V", "getPosterUrl", "setPosterUrl", "getRating", "()Ljava/lang/Integer;", "setRating", "(Ljava/lang/Integer;)V", "Ljava/lang/Integer;", "getUrl", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/lagradost/quicknovel/SearchResponse;", "equals", "", "other", "hashCode", "toString", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final /* data */ class SearchResponse {
    private final String apiName;
    private String latestChapter;
    private final String name;
    private Map<String, String> posterHeaders;
    private String posterUrl;
    private Integer rating;
    private final String url;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ SearchResponse copy$default(SearchResponse searchResponse, String str, String str2, String str3, Integer num, String str4, String str5, Map map, int i, Object obj) {
        if ((i & 1) != 0) {
            str = searchResponse.name;
        }
        if ((i & 2) != 0) {
            str2 = searchResponse.url;
        }
        String str6 = str2;
        if ((i & 4) != 0) {
            str3 = searchResponse.posterUrl;
        }
        String str7 = str3;
        if ((i & 8) != 0) {
            num = searchResponse.rating;
        }
        Integer num2 = num;
        if ((i & 16) != 0) {
            str4 = searchResponse.latestChapter;
        }
        String str8 = str4;
        if ((i & 32) != 0) {
            str5 = searchResponse.apiName;
        }
        String str9 = str5;
        if ((i & 64) != 0) {
            map = searchResponse.posterHeaders;
        }
        return searchResponse.copy(str, str6, str7, num2, str8, str9, map);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final Integer getRating() {
        return this.rating;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getLatestChapter() {
        return this.latestChapter;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getApiName() {
        return this.apiName;
    }

    public final Map<String, String> component7() {
        return this.posterHeaders;
    }

    public final SearchResponse copy(String name, String url, String posterUrl, Integer rating, String latestChapter, String apiName, Map<String, String> posterHeaders) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(apiName, "apiName");
        return new SearchResponse(name, url, posterUrl, rating, latestChapter, apiName, posterHeaders);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof SearchResponse)) {
            return false;
        }
        SearchResponse searchResponse = (SearchResponse) other;
        return Intrinsics.areEqual(this.name, searchResponse.name) && Intrinsics.areEqual(this.url, searchResponse.url) && Intrinsics.areEqual(this.posterUrl, searchResponse.posterUrl) && Intrinsics.areEqual(this.rating, searchResponse.rating) && Intrinsics.areEqual(this.latestChapter, searchResponse.latestChapter) && Intrinsics.areEqual(this.apiName, searchResponse.apiName) && Intrinsics.areEqual(this.posterHeaders, searchResponse.posterHeaders);
    }

    public int hashCode() {
        int iHashCode = ((this.name.hashCode() * 31) + this.url.hashCode()) * 31;
        String str = this.posterUrl;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        Integer num = this.rating;
        int iHashCode3 = (iHashCode2 + (num == null ? 0 : num.hashCode())) * 31;
        String str2 = this.latestChapter;
        int iHashCode4 = (((iHashCode3 + (str2 == null ? 0 : str2.hashCode())) * 31) + this.apiName.hashCode()) * 31;
        Map<String, String> map = this.posterHeaders;
        return iHashCode4 + (map != null ? map.hashCode() : 0);
    }

    public String toString() {
        return "SearchResponse(name=" + this.name + ", url=" + this.url + ", posterUrl=" + this.posterUrl + ", rating=" + this.rating + ", latestChapter=" + this.latestChapter + ", apiName=" + this.apiName + ", posterHeaders=" + this.posterHeaders + ")";
    }

    public SearchResponse(String name, String url, String str, Integer num, String str2, String apiName, Map<String, String> map) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(apiName, "apiName");
        this.name = name;
        this.url = url;
        this.posterUrl = str;
        this.rating = num;
        this.latestChapter = str2;
        this.apiName = apiName;
        this.posterHeaders = map;
    }

    public /* synthetic */ SearchResponse(String str, String str2, String str3, Integer num, String str4, String str5, Map map, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : num, (i & 16) != 0 ? null : str4, str5, (i & 64) != 0 ? null : map);
    }

    public final String getName() {
        return this.name;
    }

    public final String getUrl() {
        return this.url;
    }

    public final String getPosterUrl() {
        return this.posterUrl;
    }

    public final void setPosterUrl(String str) {
        this.posterUrl = str;
    }

    public final Integer getRating() {
        return this.rating;
    }

    public final void setRating(Integer num) {
        this.rating = num;
    }

    public final String getLatestChapter() {
        return this.latestChapter;
    }

    public final void setLatestChapter(String str) {
        this.latestChapter = str;
    }

    public final String getApiName() {
        return this.apiName;
    }

    public final Map<String, String> getPosterHeaders() {
        return this.posterHeaders;
    }

    public final void setPosterHeaders(Map<String, String> map) {
        this.posterHeaders = map;
    }

    public final UiImage getImage() {
        return MainAPIKt.img(this.posterUrl, this.posterHeaders);
    }
}
