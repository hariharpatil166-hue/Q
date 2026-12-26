package com.lagradost.quicknovel;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b:\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\b\u0086\b\u0018\u00002\u00020\u0001BÇ\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\f\u0012\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\f\u0012\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\f\u0012\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0002\u0010\u0010\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0012\u0012\u0016\b\u0002\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0014\u0012\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u0007\u0012\u0010\b\u0002\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0017\u0018\u00010\u0006¢\u0006\u0002\u0010\u0018J\t\u0010@\u001a\u00020\u0003HÆ\u0003J\u000b\u0010A\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010B\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0006HÆ\u0003J\u000b\u0010C\u001a\u0004\u0018\u00010\u0012HÆ\u0003J\u0017\u0010D\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0014HÆ\u0003J\u000b\u0010E\u001a\u0004\u0018\u00010\u0007HÆ\u0003J\u0011\u0010F\u001a\n\u0012\u0004\u0012\u00020\u0017\u0018\u00010\u0006HÆ\u0003J\t\u0010G\u001a\u00020\u0003HÆ\u0003J\u000f\u0010H\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0003J\t\u0010I\u001a\u00020\u0003HÆ\u0003J\u000b\u0010J\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010K\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010L\u001a\u0004\u0018\u00010\fHÆ\u0003¢\u0006\u0002\u0010&J\u0010\u0010M\u001a\u0004\u0018\u00010\fHÆ\u0003¢\u0006\u0002\u0010&J\u0010\u0010N\u001a\u0004\u0018\u00010\fHÆ\u0003¢\u0006\u0002\u0010&JØ\u0001\u0010O\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u00062\b\b\u0002\u0010\b\u001a\u00020\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\f2\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\f2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\f2\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\u0010\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u00062\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0016\b\u0002\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u00142\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00072\u0010\b\u0002\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0017\u0018\u00010\u0006HÆ\u0001¢\u0006\u0002\u0010PJ\u0013\u0010Q\u001a\u00020R2\b\u0010S\u001a\u0004\u0018\u00010THÖ\u0003J\t\u0010U\u001a\u00020\fHÖ\u0001J\t\u0010V\u001a\u00020\u0003HÖ\u0001R\u0014\u0010\b\u001a\u00020\u0003X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u001c\u0010\t\u001a\u0004\u0018\u00010\u0003X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001b\u0010\u001a\"\u0004\b\u001c\u0010\u001dR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001fR\u0014\u0010\u0004\u001a\u00020\u0003X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u001aR\u001c\u0010\u0015\u001a\u0004\u0018\u00010\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b!\u0010\"\"\u0004\b#\u0010$R\u001e\u0010\r\u001a\u0004\u0018\u00010\fX\u0096\u000e¢\u0006\u0010\n\u0002\u0010)\u001a\u0004\b%\u0010&\"\u0004\b'\u0010(R(\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0014X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b*\u0010+\"\u0004\b,\u0010-R\u001c\u0010\n\u001a\u0004\u0018\u00010\u0003X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b.\u0010\u001a\"\u0004\b/\u0010\u001dR\u001e\u0010\u000b\u001a\u0004\u0018\u00010\fX\u0096\u000e¢\u0006\u0010\n\u0002\u0010)\u001a\u0004\b0\u0010&\"\u0004\b1\u0010(R\"\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0017\u0018\u00010\u0006X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b2\u0010\u001f\"\u0004\b3\u00104R\u001c\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b5\u00106\"\u0004\b7\u00108R\u001c\u0010\u000f\u001a\u0004\u0018\u00010\u0003X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b9\u0010\u001a\"\u0004\b:\u0010\u001dR\"\u0010\u0010\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0006X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b;\u0010\u001f\"\u0004\b<\u00104R\u0014\u0010\u0002\u001a\u00020\u0003X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b=\u0010\u001aR\u001e\u0010\u000e\u001a\u0004\u0018\u00010\fX\u0096\u000e¢\u0006\u0010\n\u0002\u0010)\u001a\u0004\b>\u0010&\"\u0004\b?\u0010(¨\u0006W"}, d2 = {"Lcom/lagradost/quicknovel/StreamResponse;", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "", "name", "data", "", "Lcom/lagradost/quicknovel/ChapterData;", "apiName", "author", "posterUrl", "rating", "", "peopleVoted", "views", "synopsis", "tags", NotificationCompat.CATEGORY_STATUS, "Lcom/lagradost/quicknovel/ReleaseStatus;", "posterHeaders", "", "nextChapter", "related", "Lcom/lagradost/quicknovel/SearchResponse;", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Ljava/util/Map;Lcom/lagradost/quicknovel/ChapterData;Ljava/util/List;)V", "getApiName", "()Ljava/lang/String;", "getAuthor", "setAuthor", "(Ljava/lang/String;)V", "getData", "()Ljava/util/List;", "getName", "getNextChapter", "()Lcom/lagradost/quicknovel/ChapterData;", "setNextChapter", "(Lcom/lagradost/quicknovel/ChapterData;)V", "getPeopleVoted", "()Ljava/lang/Integer;", "setPeopleVoted", "(Ljava/lang/Integer;)V", "Ljava/lang/Integer;", "getPosterHeaders", "()Ljava/util/Map;", "setPosterHeaders", "(Ljava/util/Map;)V", "getPosterUrl", "setPosterUrl", "getRating", "setRating", "getRelated", "setRelated", "(Ljava/util/List;)V", "getStatus", "()Lcom/lagradost/quicknovel/ReleaseStatus;", "setStatus", "(Lcom/lagradost/quicknovel/ReleaseStatus;)V", "getSynopsis", "setSynopsis", "getTags", "setTags", "getUrl", "getViews", "setViews", "component1", "component10", "component11", "component12", "component13", "component14", "component15", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Ljava/util/Map;Lcom/lagradost/quicknovel/ChapterData;Ljava/util/List;)Lcom/lagradost/quicknovel/StreamResponse;", "equals", "", "other", "", "hashCode", "toString", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final /* data */ class StreamResponse implements LoadResponse {
    private final String apiName;
    private String author;
    private final List<ChapterData> data;
    private final String name;
    private ChapterData nextChapter;
    private Integer peopleVoted;
    private Map<String, String> posterHeaders;
    private String posterUrl;
    private Integer rating;
    private List<SearchResponse> related;
    private ReleaseStatus status;
    private String synopsis;
    private List<String> tags;
    private final String url;
    private Integer views;

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final String getSynopsis() {
        return this.synopsis;
    }

    public final List<String> component11() {
        return this.tags;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final ReleaseStatus getStatus() {
        return this.status;
    }

    public final Map<String, String> component13() {
        return this.posterHeaders;
    }

    /* JADX INFO: renamed from: component14, reason: from getter */
    public final ChapterData getNextChapter() {
        return this.nextChapter;
    }

    public final List<SearchResponse> component15() {
        return this.related;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    public final List<ChapterData> component3() {
        return this.data;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getApiName() {
        return this.apiName;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getAuthor() {
        return this.author;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getPosterUrl() {
        return this.posterUrl;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final Integer getRating() {
        return this.rating;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final Integer getPeopleVoted() {
        return this.peopleVoted;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final Integer getViews() {
        return this.views;
    }

    public final StreamResponse copy(String url, String name, List<ChapterData> data, String apiName, String author, String posterUrl, Integer rating, Integer peopleVoted, Integer views, String synopsis, List<String> tags, ReleaseStatus status, Map<String, String> posterHeaders, ChapterData nextChapter, List<SearchResponse> related) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(data, "data");
        Intrinsics.checkNotNullParameter(apiName, "apiName");
        return new StreamResponse(url, name, data, apiName, author, posterUrl, rating, peopleVoted, views, synopsis, tags, status, posterHeaders, nextChapter, related);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof StreamResponse)) {
            return false;
        }
        StreamResponse streamResponse = (StreamResponse) other;
        return Intrinsics.areEqual(this.url, streamResponse.url) && Intrinsics.areEqual(this.name, streamResponse.name) && Intrinsics.areEqual(this.data, streamResponse.data) && Intrinsics.areEqual(this.apiName, streamResponse.apiName) && Intrinsics.areEqual(this.author, streamResponse.author) && Intrinsics.areEqual(this.posterUrl, streamResponse.posterUrl) && Intrinsics.areEqual(this.rating, streamResponse.rating) && Intrinsics.areEqual(this.peopleVoted, streamResponse.peopleVoted) && Intrinsics.areEqual(this.views, streamResponse.views) && Intrinsics.areEqual(this.synopsis, streamResponse.synopsis) && Intrinsics.areEqual(this.tags, streamResponse.tags) && this.status == streamResponse.status && Intrinsics.areEqual(this.posterHeaders, streamResponse.posterHeaders) && Intrinsics.areEqual(this.nextChapter, streamResponse.nextChapter) && Intrinsics.areEqual(this.related, streamResponse.related);
    }

    public int hashCode() {
        int iHashCode = ((((((this.url.hashCode() * 31) + this.name.hashCode()) * 31) + this.data.hashCode()) * 31) + this.apiName.hashCode()) * 31;
        String str = this.author;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.posterUrl;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        Integer num = this.rating;
        int iHashCode4 = (iHashCode3 + (num == null ? 0 : num.hashCode())) * 31;
        Integer num2 = this.peopleVoted;
        int iHashCode5 = (iHashCode4 + (num2 == null ? 0 : num2.hashCode())) * 31;
        Integer num3 = this.views;
        int iHashCode6 = (iHashCode5 + (num3 == null ? 0 : num3.hashCode())) * 31;
        String str3 = this.synopsis;
        int iHashCode7 = (iHashCode6 + (str3 == null ? 0 : str3.hashCode())) * 31;
        List<String> list = this.tags;
        int iHashCode8 = (iHashCode7 + (list == null ? 0 : list.hashCode())) * 31;
        ReleaseStatus releaseStatus = this.status;
        int iHashCode9 = (iHashCode8 + (releaseStatus == null ? 0 : releaseStatus.hashCode())) * 31;
        Map<String, String> map = this.posterHeaders;
        int iHashCode10 = (iHashCode9 + (map == null ? 0 : map.hashCode())) * 31;
        ChapterData chapterData = this.nextChapter;
        int iHashCode11 = (iHashCode10 + (chapterData == null ? 0 : chapterData.hashCode())) * 31;
        List<SearchResponse> list2 = this.related;
        return iHashCode11 + (list2 != null ? list2.hashCode() : 0);
    }

    public String toString() {
        return "StreamResponse(url=" + this.url + ", name=" + this.name + ", data=" + this.data + ", apiName=" + this.apiName + ", author=" + this.author + ", posterUrl=" + this.posterUrl + ", rating=" + this.rating + ", peopleVoted=" + this.peopleVoted + ", views=" + this.views + ", synopsis=" + this.synopsis + ", tags=" + this.tags + ", status=" + this.status + ", posterHeaders=" + this.posterHeaders + ", nextChapter=" + this.nextChapter + ", related=" + this.related + ")";
    }

    public StreamResponse(String url, String name, List<ChapterData> data, String apiName, String str, String str2, Integer num, Integer num2, Integer num3, String str3, List<String> list, ReleaseStatus releaseStatus, Map<String, String> map, ChapterData chapterData, List<SearchResponse> list2) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(data, "data");
        Intrinsics.checkNotNullParameter(apiName, "apiName");
        this.url = url;
        this.name = name;
        this.data = data;
        this.apiName = apiName;
        this.author = str;
        this.posterUrl = str2;
        this.rating = num;
        this.peopleVoted = num2;
        this.views = num3;
        this.synopsis = str3;
        this.tags = list;
        this.status = releaseStatus;
        this.posterHeaders = map;
        this.nextChapter = chapterData;
        this.related = list2;
    }

    public /* synthetic */ StreamResponse(String str, String str2, List list, String str3, String str4, String str5, Integer num, Integer num2, Integer num3, String str6, List list2, ReleaseStatus releaseStatus, Map map, ChapterData chapterData, List list3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, list, str3, (i & 16) != 0 ? null : str4, (i & 32) != 0 ? null : str5, (i & 64) != 0 ? null : num, (i & 128) != 0 ? null : num2, (i & 256) != 0 ? null : num3, (i & 512) != 0 ? null : str6, (i & 1024) != 0 ? null : list2, (i & 2048) != 0 ? null : releaseStatus, (i & 4096) != 0 ? null : map, (i & 8192) != 0 ? null : chapterData, (i & 16384) != 0 ? null : list3);
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public String getUrl() {
        return this.url;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public String getName() {
        return this.name;
    }

    public final List<ChapterData> getData() {
        return this.data;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public String getApiName() {
        return this.apiName;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public String getAuthor() {
        return this.author;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setAuthor(String str) {
        this.author = str;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public String getPosterUrl() {
        return this.posterUrl;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setPosterUrl(String str) {
        this.posterUrl = str;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public Integer getRating() {
        return this.rating;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setRating(Integer num) {
        this.rating = num;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public Integer getPeopleVoted() {
        return this.peopleVoted;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setPeopleVoted(Integer num) {
        this.peopleVoted = num;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public Integer getViews() {
        return this.views;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setViews(Integer num) {
        this.views = num;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public String getSynopsis() {
        return this.synopsis;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setSynopsis(String str) {
        this.synopsis = str;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public List<String> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setTags(List<String> list) {
        this.tags = list;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public ReleaseStatus getStatus() {
        return this.status;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setStatus(ReleaseStatus releaseStatus) {
        this.status = releaseStatus;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public Map<String, String> getPosterHeaders() {
        return this.posterHeaders;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setPosterHeaders(Map<String, String> map) {
        this.posterHeaders = map;
    }

    public final ChapterData getNextChapter() {
        return this.nextChapter;
    }

    public final void setNextChapter(ChapterData chapterData) {
        this.nextChapter = chapterData;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public List<SearchResponse> getRelated() {
        return this.related;
    }

    @Override // com.lagradost.quicknovel.LoadResponse
    public void setRelated(List<SearchResponse> list) {
        this.related = list;
    }
}
