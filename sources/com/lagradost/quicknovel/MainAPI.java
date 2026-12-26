package com.lagradost.quicknovel;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.List;
import kotlin.Metadata;
import kotlin.NotImplementedError;
import kotlin.Pair;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\b&\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010/\u001a\u0004\u0018\u0001002\u0006\u00101\u001a\u00020\u0015H\u0096@¢\u0006\u0002\u00102J\u0018\u00103\u001a\u0004\u0018\u00010\u00152\u0006\u00101\u001a\u00020\u0015H\u0096@¢\u0006\u0002\u00102J4\u00104\u001a\u0002052\u0006\u00106\u001a\u00020\f2\b\u00107\u001a\u0004\u0018\u00010\u00152\b\u00108\u001a\u0004\u0018\u00010\u00152\b\u00109\u001a\u0004\u0018\u00010\u0015H\u0096@¢\u0006\u0002\u0010:J.\u0010;\u001a\b\u0012\u0004\u0012\u00020<0\u00192\u0006\u00101\u001a\u00020\u00152\u0006\u00106\u001a\u00020\f2\b\b\u0002\u0010=\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010>J\u001e\u0010?\u001a\n\u0012\u0004\u0012\u00020@\u0018\u00010\u00192\u0006\u0010A\u001a\u00020\u0015H\u0096@¢\u0006\u0002\u00102R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\u00048F¢\u0006\u0006\u001a\u0004\b\b\u0010\u0006R\u0014\u0010\t\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u0006R\u0018\u0010\u000b\u001a\u0004\u0018\u00010\fX\u0096\u0004¢\u0006\n\n\u0002\u0010\u000f\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u0010\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0006R\u0018\u0010\u0012\u001a\u0004\u0018\u00010\fX\u0096\u0004¢\u0006\n\n\u0002\u0010\u000f\u001a\u0004\b\u0013\u0010\u000eR\u0014\u0010\u0014\u001a\u00020\u0015X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00150\u001a0\u0019X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0014\u0010\u001d\u001a\u00020\u0015X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0017R\u0014\u0010\u001f\u001a\u00020\u0015X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0017R&\u0010!\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00150\u001a0\u0019X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u001cR\u0011\u0010#\u001a\u00020$¢\u0006\b\n\u0000\u001a\u0004\b%\u0010&R\u0014\u0010'\u001a\u00020(X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b)\u0010*R&\u0010+\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00150\u001a0\u0019X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b,\u0010\u001cR\u0014\u0010-\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b.\u0010\u0006¨\u0006B"}, d2 = {"Lcom/lagradost/quicknovel/MainAPI;", "", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "hasRateLimit", "getHasRateLimit", "hasReviews", "getHasReviews", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "iconFullScreen", "getIconFullScreen", "iconId", "getIconId", "lang", "", "getLang", "()Ljava/lang/String;", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "name", "getName", "orderBys", "getOrderBys", "rateLimitMutex", "Lkotlinx/coroutines/sync/Mutex;", "getRateLimitMutex", "()Lkotlinx/coroutines/sync/Mutex;", "rateLimitTime", "", "getRateLimitTime", "()J", "tags", "getTags", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public abstract class MainAPI {
    private final boolean hasMainPage;
    private final boolean hasReviews;
    private final Integer iconBackgroundId;
    private final boolean iconFullScreen;
    private final Integer iconId;
    private final long rateLimitTime;
    private final boolean usesCloudFlareKiller;
    private final String name = "NONE";
    private final String mainUrl = "NONE";
    private final String lang = "en";
    private final Mutex rateLimitMutex = MutexKt.Mutex$default(false, 1, null);
    private final List<Pair<String, String>> mainCategories = CollectionsKt.emptyList();
    private final List<Pair<String, String>> orderBys = CollectionsKt.emptyList();
    private final List<Pair<String, String>> tags = CollectionsKt.emptyList();

    public Object load(String str, Continuation<? super LoadResponse> continuation) {
        return load$suspendImpl(this, str, continuation);
    }

    public Object loadHtml(String str, Continuation<? super String> continuation) {
        return loadHtml$suspendImpl(this, str, continuation);
    }

    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) {
        return loadMainPage$suspendImpl(this, i, str, str2, str3, continuation);
    }

    public Object loadReviews(String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) {
        return loadReviews$suspendImpl(this, str, i, z, continuation);
    }

    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) {
        return search$suspendImpl(this, str, continuation);
    }

    public String getName() {
        return this.name;
    }

    public String getMainUrl() {
        return this.mainUrl;
    }

    public String getLang() {
        return this.lang;
    }

    public long getRateLimitTime() {
        return this.rateLimitTime;
    }

    public final boolean getHasRateLimit() {
        return getRateLimitTime() > 0;
    }

    public final Mutex getRateLimitMutex() {
        return this.rateLimitMutex;
    }

    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
    }

    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    public Integer getIconId() {
        return this.iconId;
    }

    public Integer getIconBackgroundId() {
        return this.iconBackgroundId;
    }

    public boolean getIconFullScreen() {
        return this.iconFullScreen;
    }

    static /* synthetic */ Object loadMainPage$suspendImpl(MainAPI mainAPI, int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) {
        throw new NotImplementedError(null, 1, null);
    }

    public boolean getHasReviews() {
        return this.hasReviews;
    }

    public static /* synthetic */ Object loadReviews$default(MainAPI mainAPI, String str, int i, boolean z, Continuation continuation, int i2, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: loadReviews");
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return mainAPI.loadReviews(str, i, z, continuation);
    }

    static /* synthetic */ Object loadReviews$suspendImpl(MainAPI mainAPI, String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) {
        throw new NotImplementedError(null, 1, null);
    }

    static /* synthetic */ Object search$suspendImpl(MainAPI mainAPI, String str, Continuation<? super List<SearchResponse>> continuation) {
        throw new NotImplementedError(null, 1, null);
    }

    static /* synthetic */ Object load$suspendImpl(MainAPI mainAPI, String str, Continuation<? super LoadResponse> continuation) {
        throw new NotImplementedError(null, 1, null);
    }

    static /* synthetic */ Object loadHtml$suspendImpl(MainAPI mainAPI, String str, Continuation<? super String> continuation) {
        throw new NotImplementedError(null, 1, null);
    }
}
