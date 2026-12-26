package com.lagradost.quicknovel;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010$\n\u0002\b\u000b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0010\bf\u0018\u00002\u00020\u0001R\u0012\u0010\u0002\u001a\u00020\u0003X¦\u0004¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0005R\u001a\u0010\u0006\u001a\u0004\u0018\u00010\u0003X¦\u000e¢\u0006\f\u001a\u0004\b\u0007\u0010\u0005\"\u0004\b\b\u0010\tR\u0012\u0010\n\u001a\u00020\u0003X¦\u0004¢\u0006\u0006\u001a\u0004\b\u000b\u0010\u0005R\u001a\u0010\f\u001a\u0004\u0018\u00010\rX¦\u000e¢\u0006\f\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R&\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0013X¦\u000e¢\u0006\f\u001a\u0004\b\u0014\u0010\u0015\"\u0004\b\u0016\u0010\u0017R\u001a\u0010\u0018\u001a\u0004\u0018\u00010\u0003X¦\u000e¢\u0006\f\u001a\u0004\b\u0019\u0010\u0005\"\u0004\b\u001a\u0010\tR\u001a\u0010\u001b\u001a\u0004\u0018\u00010\rX¦\u000e¢\u0006\f\u001a\u0004\b\u001c\u0010\u000f\"\u0004\b\u001d\u0010\u0011R \u0010\u001e\u001a\n\u0012\u0004\u0012\u00020 \u0018\u00010\u001fX¦\u000e¢\u0006\f\u001a\u0004\b!\u0010\"\"\u0004\b#\u0010$R\u001a\u0010%\u001a\u0004\u0018\u00010&X¦\u000e¢\u0006\f\u001a\u0004\b'\u0010(\"\u0004\b)\u0010*R\u001a\u0010+\u001a\u0004\u0018\u00010\u0003X¦\u000e¢\u0006\f\u001a\u0004\b,\u0010\u0005\"\u0004\b-\u0010\tR \u0010.\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u001fX¦\u000e¢\u0006\f\u001a\u0004\b/\u0010\"\"\u0004\b0\u0010$R\u0012\u00101\u001a\u00020\u0003X¦\u0004¢\u0006\u0006\u001a\u0004\b2\u0010\u0005R\u001a\u00103\u001a\u0004\u0018\u00010\rX¦\u000e¢\u0006\f\u001a\u0004\b4\u0010\u000f\"\u0004\b5\u0010\u0011¨\u00066"}, d2 = {"Lcom/lagradost/quicknovel/LoadResponse;", "", "apiName", "", "getApiName", "()Ljava/lang/String;", "author", "getAuthor", "setAuthor", "(Ljava/lang/String;)V", "name", "getName", "peopleVoted", "", "getPeopleVoted", "()Ljava/lang/Integer;", "setPeopleVoted", "(Ljava/lang/Integer;)V", "posterHeaders", "", "getPosterHeaders", "()Ljava/util/Map;", "setPosterHeaders", "(Ljava/util/Map;)V", "posterUrl", "getPosterUrl", "setPosterUrl", "rating", "getRating", "setRating", "related", "", "Lcom/lagradost/quicknovel/SearchResponse;", "getRelated", "()Ljava/util/List;", "setRelated", "(Ljava/util/List;)V", NotificationCompat.CATEGORY_STATUS, "Lcom/lagradost/quicknovel/ReleaseStatus;", "getStatus", "()Lcom/lagradost/quicknovel/ReleaseStatus;", "setStatus", "(Lcom/lagradost/quicknovel/ReleaseStatus;)V", "synopsis", "getSynopsis", "setSynopsis", "tags", "getTags", "setTags", "url", "getUrl", "views", "getViews", "setViews", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public interface LoadResponse {
    String getApiName();

    String getAuthor();

    String getName();

    Integer getPeopleVoted();

    Map<String, String> getPosterHeaders();

    String getPosterUrl();

    Integer getRating();

    List<SearchResponse> getRelated();

    ReleaseStatus getStatus();

    String getSynopsis();

    List<String> getTags();

    String getUrl();

    Integer getViews();

    void setAuthor(String str);

    void setPeopleVoted(Integer num);

    void setPosterHeaders(Map<String, String> map);

    void setPosterUrl(String str);

    void setRating(Integer num);

    void setRelated(List<SearchResponse> list);

    void setStatus(ReleaseStatus releaseStatus);

    void setSynopsis(String str);

    void setTags(List<String> list);

    void setViews(Integer num);
}
