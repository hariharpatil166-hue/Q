package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.ChapterData;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.LoadResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.math.BigInteger;
import java.time.Instant;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: MvlEmpyrProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u00002\u00020\u0001:\u0004789:B\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0002J\u0010\u0010$\u001a\u00020\u00072\u0006\u0010%\u001a\u00020\u0007H\u0002J\u0014\u0010&\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004H\u0082@¢\u0006\u0002\u0010'J\u0018\u0010(\u001a\u0004\u0018\u00010)2\u0006\u0010*\u001a\u00020\u0011H\u0096@¢\u0006\u0002\u0010+J\u0018\u0010,\u001a\u0004\u0018\u00010\u00112\u0006\u0010*\u001a\u00020\u0011H\u0096@¢\u0006\u0002\u0010+J4\u0010-\u001a\u00020.2\u0006\u0010/\u001a\u00020\r2\b\u00100\u001a\u0004\u0018\u00010\u00112\b\u00101\u001a\u0004\u0018\u00010\u00112\b\u00102\u001a\u0004\u0018\u00010\u0011H\u0096@¢\u0006\u0002\u00103J\u001c\u00104\u001a\b\u0012\u0004\u0012\u0002050\u00042\u0006\u00106\u001a\u00020\u0011H\u0096@¢\u0006\u0002\u0010+R\u0016\u0010\u0003\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\u00020\tX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0014\u0010\f\u001a\u00020\rX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0014\u0010\u0010\u001a\u00020\u0011X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0016\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u00020\u0011X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0013R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0007X\u0082D¢\u0006\u0002\n\u0000R&\u0010\u001c\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u00110\u001d0\u0004X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001f¨\u0006;"}, d2 = {"Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "cachedNovels", "", "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;", "cachedNovelsFetchedAt", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "name", "getName", "novelsCacheMutex", "Lkotlinx/coroutines/sync/Mutex;", "novelsCacheTtlMs", "orderBys", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "checkCaptcha", "", "document", "Lorg/jsoup/nodes/Document;", "convertNovelId", "e", "getNovelsList", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "CachedNovel", "MvlNovelItem", "WpPost", "WpPostAcf", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class MvlEmpyrProvider extends MainAPI {
    private List<CachedNovel> cachedNovels;
    private long cachedNovelsFetchedAt;
    private final String name = "MVLEMPYR";
    private final String mainUrl = "https://www.mvlempyr.io";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_mvlempyr;
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Most Reviewed", "reviews"), TuplesKt.to("Latest Added", "latest"), TuplesKt.to("Best Rated", "rating"), TuplesKt.to("Chapter Count", "chapters"), TuplesKt.to("Random", "random")});
    private final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
    private final Mutex novelsCacheMutex = MutexKt.Mutex$default(false, 1, null);
    private final long novelsCacheTtlMs = 3600000;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MvlEmpyrProvider$getNovelsList$1, reason: invalid class name */
    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider", f = "MvlEmpyrProvider.kt", i = {0, 0, 1, 2, 2, 2}, l = {253, 84, 267}, m = "getNovelsList", n = {"this", "$this$withLock_u24default$iv", "this", "this", "list", "$this$withLock_u24default$iv"}, s = {"L$0", "L$1", "L$0", "L$0", "L$1", "L$2"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MvlEmpyrProvider.this.getNovelsList(this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider", f = "MvlEmpyrProvider.kt", i = {0, 0, 1, 1, 1, 1, 2, 2, 2, 2}, l = {174, 183, 191, 231}, m = "load", n = {"this", "url", "this", "url", "loadedCheerio", "newNovelId", "this", "url", "loadedCheerio", "allPosts"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "J$0", "L$0", "L$1", "L$2", "L$3"})
    static final class C01201 extends ContinuationImpl {
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C01201(Continuation<? super C01201> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MvlEmpyrProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider", f = "MvlEmpyrProvider.kt", i = {0}, l = {241}, m = "loadHtml", n = {"this"}, s = {"L$0"})
    static final class C01211 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01211(Continuation<? super C01211> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MvlEmpyrProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider", f = "MvlEmpyrProvider.kt", i = {0, 0, 0}, l = {128}, m = "loadMainPage", n = {"this", "orderBy", "page"}, s = {"L$0", "L$1", "I$0"})
    static final class C01221 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01221(Continuation<? super C01221> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MvlEmpyrProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MvlEmpyrProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider", f = "MvlEmpyrProvider.kt", i = {0, 0}, l = {150}, m = "search", n = {"this", "query"}, s = {"L$0", "L$1"})
    static final class C01231 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01231(Continuation<? super C01231> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MvlEmpyrProvider.this.search(null, this);
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public String getName() {
        return this.name;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public String getMainUrl() {
        return this.mainUrl;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010 \n\u0002\b\u0018\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001Bm\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0005\u001a\u00020\u0003\u0012\n\b\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\u000e\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b\u0012\u000e\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b¢\u0006\u0002\u0010\rJ\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010 \u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000bHÆ\u0003J\u0011\u0010!\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000bHÆ\u0003J{\u0010\"\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0003\u0010\u0005\u001a\u00020\u00032\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b2\u0010\b\u0002\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000bHÆ\u0001J\u0013\u0010#\u001a\u00020$2\b\u0010%\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010&\u001a\u00020'HÖ\u0001J\t\u0010(\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0019\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000fR\u0019\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0012R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u000f¨\u0006)"}, d2 = {"Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;", "", "name", "", "slug", "novelCode", "averageReview", "totalReviews", "totalChapters", "createdOn", "genre", "", "tags", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V", "getAverageReview", "()Ljava/lang/String;", "getCreatedOn", "getGenre", "()Ljava/util/List;", "getName", "getNovelCode", "getSlug", "getTags", "getTotalChapters", "getTotalReviews", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class MvlNovelItem {
        private final String averageReview;
        private final String createdOn;
        private final List<String> genre;
        private final String name;
        private final String novelCode;
        private final String slug;
        private final List<String> tags;
        private final String totalChapters;
        private final String totalReviews;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getNovelCode() {
            return this.novelCode;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getAverageReview() {
            return this.averageReview;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getTotalReviews() {
            return this.totalReviews;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getTotalChapters() {
            return this.totalChapters;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getCreatedOn() {
            return this.createdOn;
        }

        public final List<String> component8() {
            return this.genre;
        }

        public final List<String> component9() {
            return this.tags;
        }

        public final MvlNovelItem copy(String name, String slug, @JsonProperty("novel-code") String novelCode, @JsonProperty("average-review") String averageReview, @JsonProperty("total-reviews") String totalReviews, @JsonProperty("total-chapters") String totalChapters, String createdOn, List<String> genre, List<String> tags) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(slug, "slug");
            Intrinsics.checkNotNullParameter(novelCode, "novelCode");
            return new MvlNovelItem(name, slug, novelCode, averageReview, totalReviews, totalChapters, createdOn, genre, tags);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MvlNovelItem)) {
                return false;
            }
            MvlNovelItem mvlNovelItem = (MvlNovelItem) other;
            return Intrinsics.areEqual(this.name, mvlNovelItem.name) && Intrinsics.areEqual(this.slug, mvlNovelItem.slug) && Intrinsics.areEqual(this.novelCode, mvlNovelItem.novelCode) && Intrinsics.areEqual(this.averageReview, mvlNovelItem.averageReview) && Intrinsics.areEqual(this.totalReviews, mvlNovelItem.totalReviews) && Intrinsics.areEqual(this.totalChapters, mvlNovelItem.totalChapters) && Intrinsics.areEqual(this.createdOn, mvlNovelItem.createdOn) && Intrinsics.areEqual(this.genre, mvlNovelItem.genre) && Intrinsics.areEqual(this.tags, mvlNovelItem.tags);
        }

        public int hashCode() {
            int iHashCode = ((((this.name.hashCode() * 31) + this.slug.hashCode()) * 31) + this.novelCode.hashCode()) * 31;
            String str = this.averageReview;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.totalReviews;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.totalChapters;
            int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.createdOn;
            int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
            List<String> list = this.genre;
            int iHashCode6 = (iHashCode5 + (list == null ? 0 : list.hashCode())) * 31;
            List<String> list2 = this.tags;
            return iHashCode6 + (list2 != null ? list2.hashCode() : 0);
        }

        public String toString() {
            return "MvlNovelItem(name=" + this.name + ", slug=" + this.slug + ", novelCode=" + this.novelCode + ", averageReview=" + this.averageReview + ", totalReviews=" + this.totalReviews + ", totalChapters=" + this.totalChapters + ", createdOn=" + this.createdOn + ", genre=" + this.genre + ", tags=" + this.tags + ")";
        }

        public MvlNovelItem(String name, String slug, @JsonProperty("novel-code") String novelCode, @JsonProperty("average-review") String str, @JsonProperty("total-reviews") String str2, @JsonProperty("total-chapters") String str3, String str4, List<String> list, List<String> list2) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(slug, "slug");
            Intrinsics.checkNotNullParameter(novelCode, "novelCode");
            this.name = name;
            this.slug = slug;
            this.novelCode = novelCode;
            this.averageReview = str;
            this.totalReviews = str2;
            this.totalChapters = str3;
            this.createdOn = str4;
            this.genre = list;
            this.tags = list2;
        }

        public final String getName() {
            return this.name;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getNovelCode() {
            return this.novelCode;
        }

        public final String getAverageReview() {
            return this.averageReview;
        }

        public final String getTotalReviews() {
            return this.totalReviews;
        }

        public final String getTotalChapters() {
            return this.totalChapters;
        }

        public final String getCreatedOn() {
            return this.createdOn;
        }

        public final List<String> getGenre() {
            return this.genre;
        }

        public final List<String> getTags() {
            return this.tags;
        }
    }

    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010 \n\u0002\b\u001e\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001Bc\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\t\u0012\u0006\u0010\u000b\u001a\u00020\f\u0012\f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00030\u000e\u0012\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00030\u000e\u0012\b\b\u0002\u0010\u0010\u001a\u00020\u0007¢\u0006\u0002\u0010\u0011J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\t\u0010\"\u001a\u00020\u0007HÆ\u0003J\t\u0010#\u001a\u00020\u0003HÆ\u0003J\t\u0010$\u001a\u00020\u0003HÆ\u0003J\t\u0010%\u001a\u00020\u0007HÆ\u0003J\t\u0010&\u001a\u00020\tHÆ\u0003J\t\u0010'\u001a\u00020\tHÆ\u0003J\t\u0010(\u001a\u00020\fHÆ\u0003J\u000f\u0010)\u001a\b\u0012\u0004\u0012\u00020\u00030\u000eHÆ\u0003J\u000f\u0010*\u001a\b\u0012\u0004\u0012\u00020\u00030\u000eHÆ\u0003Jy\u0010+\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\t2\b\b\u0002\u0010\u000b\u001a\u00020\f2\u000e\b\u0002\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00030\u000e2\u000e\b\u0002\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00030\u000e2\b\b\u0002\u0010\u0010\u001a\u00020\u0007HÆ\u0001J\u0013\u0010,\u001a\u00020-2\b\u0010.\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010/\u001a\u00020\tHÖ\u0001J\t\u00100\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\n\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\u000b\u001a\u00020\f¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0017\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00030\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001bR\u0011\u0010\u0010\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0013R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0015R\u0017\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00030\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0019R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u001b¨\u00061"}, d2 = {"Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;", "", "name", "", "url", "poster", "avgReview", "", "reviewCount", "", "chapterCount", "created", "", "genres", "", "tags", "random", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;D)V", "getAvgReview", "()D", "getChapterCount", "()I", "getCreated", "()J", "getGenres", "()Ljava/util/List;", "getName", "()Ljava/lang/String;", "getPoster", "getRandom", "getReviewCount", "getTags", "getUrl", "component1", "component10", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class CachedNovel {
        private final double avgReview;
        private final int chapterCount;
        private final long created;
        private final List<String> genres;
        private final String name;
        private final String poster;
        private final double random;
        private final int reviewCount;
        private final List<String> tags;
        private final String url;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final double getRandom() {
            return this.random;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getPoster() {
            return this.poster;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final double getAvgReview() {
            return this.avgReview;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getReviewCount() {
            return this.reviewCount;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final int getChapterCount() {
            return this.chapterCount;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final long getCreated() {
            return this.created;
        }

        public final List<String> component8() {
            return this.genres;
        }

        public final List<String> component9() {
            return this.tags;
        }

        public final CachedNovel copy(String name, String url, String poster, double avgReview, int reviewCount, int chapterCount, long created, List<String> genres, List<String> tags, double random) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(poster, "poster");
            Intrinsics.checkNotNullParameter(genres, "genres");
            Intrinsics.checkNotNullParameter(tags, "tags");
            return new CachedNovel(name, url, poster, avgReview, reviewCount, chapterCount, created, genres, tags, random);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CachedNovel)) {
                return false;
            }
            CachedNovel cachedNovel = (CachedNovel) other;
            return Intrinsics.areEqual(this.name, cachedNovel.name) && Intrinsics.areEqual(this.url, cachedNovel.url) && Intrinsics.areEqual(this.poster, cachedNovel.poster) && Double.compare(this.avgReview, cachedNovel.avgReview) == 0 && this.reviewCount == cachedNovel.reviewCount && this.chapterCount == cachedNovel.chapterCount && this.created == cachedNovel.created && Intrinsics.areEqual(this.genres, cachedNovel.genres) && Intrinsics.areEqual(this.tags, cachedNovel.tags) && Double.compare(this.random, cachedNovel.random) == 0;
        }

        public int hashCode() {
            return (((((((((((((((((this.name.hashCode() * 31) + this.url.hashCode()) * 31) + this.poster.hashCode()) * 31) + Double.hashCode(this.avgReview)) * 31) + Integer.hashCode(this.reviewCount)) * 31) + Integer.hashCode(this.chapterCount)) * 31) + Long.hashCode(this.created)) * 31) + this.genres.hashCode()) * 31) + this.tags.hashCode()) * 31) + Double.hashCode(this.random);
        }

        public String toString() {
            return "CachedNovel(name=" + this.name + ", url=" + this.url + ", poster=" + this.poster + ", avgReview=" + this.avgReview + ", reviewCount=" + this.reviewCount + ", chapterCount=" + this.chapterCount + ", created=" + this.created + ", genres=" + this.genres + ", tags=" + this.tags + ", random=" + this.random + ")";
        }

        public CachedNovel(String name, String url, String poster, double d, int i, int i2, long j, List<String> genres, List<String> tags, double d2) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(poster, "poster");
            Intrinsics.checkNotNullParameter(genres, "genres");
            Intrinsics.checkNotNullParameter(tags, "tags");
            this.name = name;
            this.url = url;
            this.poster = poster;
            this.avgReview = d;
            this.reviewCount = i;
            this.chapterCount = i2;
            this.created = j;
            this.genres = genres;
            this.tags = tags;
            this.random = d2;
        }

        public final String getName() {
            return this.name;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getPoster() {
            return this.poster;
        }

        public final double getAvgReview() {
            return this.avgReview;
        }

        public final int getReviewCount() {
            return this.reviewCount;
        }

        public final int getChapterCount() {
            return this.chapterCount;
        }

        public final long getCreated() {
            return this.created;
        }

        public final List<String> getGenres() {
            return this.genres;
        }

        public final List<String> getTags() {
            return this.tags;
        }

        public /* synthetic */ CachedNovel(String str, String str2, String str3, double d, int i, int i2, long j, List list, List list2, double d2, int i3, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, str3, d, i, i2, j, list, list2, (i3 & 512) != 0 ? Math.random() : d2);
        }

        public final double getRandom() {
            return this.random;
        }
    }

    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u0017\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0005HÆ\u0003J\u001f\u0010\r\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u0014"}, d2 = {"Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;", "", "date", "", "acf", "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;", "(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;)V", "getAcf", "()Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;", "getDate", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WpPost {
        private final WpPostAcf acf;
        private final String date;

        public static /* synthetic */ WpPost copy$default(WpPost wpPost, String str, WpPostAcf wpPostAcf, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wpPost.date;
            }
            if ((i & 2) != 0) {
                wpPostAcf = wpPost.acf;
            }
            return wpPost.copy(str, wpPostAcf);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getDate() {
            return this.date;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final WpPostAcf getAcf() {
            return this.acf;
        }

        public final WpPost copy(String date, WpPostAcf acf) {
            Intrinsics.checkNotNullParameter(acf, "acf");
            return new WpPost(date, acf);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WpPost)) {
                return false;
            }
            WpPost wpPost = (WpPost) other;
            return Intrinsics.areEqual(this.date, wpPost.date) && Intrinsics.areEqual(this.acf, wpPost.acf);
        }

        public int hashCode() {
            String str = this.date;
            return ((str == null ? 0 : str.hashCode()) * 31) + this.acf.hashCode();
        }

        public String toString() {
            return "WpPost(date=" + this.date + ", acf=" + this.acf + ")";
        }

        public WpPost(String str, WpPostAcf acf) {
            Intrinsics.checkNotNullParameter(acf, "acf");
            this.date = str;
            this.acf = acf;
        }

        public final String getDate() {
            return this.date;
        }

        public final WpPostAcf getAcf() {
            return this.acf;
        }
    }

    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B)\u0012\n\b\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J-\u0010\u000e\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;", "", "chName", "", "novelCode", "chapterNumber", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getChName", "()Ljava/lang/String;", "getChapterNumber", "getNovelCode", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WpPostAcf {
        private final String chName;
        private final String chapterNumber;
        private final String novelCode;

        public static /* synthetic */ WpPostAcf copy$default(WpPostAcf wpPostAcf, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wpPostAcf.chName;
            }
            if ((i & 2) != 0) {
                str2 = wpPostAcf.novelCode;
            }
            if ((i & 4) != 0) {
                str3 = wpPostAcf.chapterNumber;
            }
            return wpPostAcf.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getChName() {
            return this.chName;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getNovelCode() {
            return this.novelCode;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getChapterNumber() {
            return this.chapterNumber;
        }

        public final WpPostAcf copy(@JsonProperty("ch_name") String chName, @JsonProperty("novel_code") String novelCode, @JsonProperty("chapter_number") String chapterNumber) {
            return new WpPostAcf(chName, novelCode, chapterNumber);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WpPostAcf)) {
                return false;
            }
            WpPostAcf wpPostAcf = (WpPostAcf) other;
            return Intrinsics.areEqual(this.chName, wpPostAcf.chName) && Intrinsics.areEqual(this.novelCode, wpPostAcf.novelCode) && Intrinsics.areEqual(this.chapterNumber, wpPostAcf.chapterNumber);
        }

        public int hashCode() {
            String str = this.chName;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.novelCode;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.chapterNumber;
            return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "WpPostAcf(chName=" + this.chName + ", novelCode=" + this.novelCode + ", chapterNumber=" + this.chapterNumber + ")";
        }

        public WpPostAcf(@JsonProperty("ch_name") String str, @JsonProperty("novel_code") String str2, @JsonProperty("chapter_number") String str3) {
            this.chName = str;
            this.novelCode = str2;
            this.chapterNumber = str3;
        }

        public final String getChName() {
            return this.chName;
        }

        public final String getNovelCode() {
            return this.novelCode;
        }

        public final String getChapterNumber() {
            return this.chapterNumber;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:41:0x00e7 A[Catch: Exception -> 0x01e7, TryCatch #3 {Exception -> 0x01e7, blocks: (B:14:0x003d, B:77:0x01de, B:79:0x01e3, B:80:0x01e6, B:19:0x004f, B:39:0x00c7, B:41:0x00e7, B:43:0x00ef, B:45:0x00f5, B:47:0x00fc, B:49:0x0104, B:51:0x010a, B:53:0x0113, B:55:0x0119, B:57:0x011f, B:65:0x014f, B:67:0x0197, B:68:0x019b, B:70:0x01a3, B:71:0x01a7, B:72:0x01bb, B:35:0x008e, B:76:0x01d4), top: B:91:0x0029, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:46:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:52:0x0111  */
    /* JADX WARN: Code duplicated, block: B:59:0x0126  */
    /* JADX WARN: Code duplicated, block: B:67:0x0197 A[Catch: Exception -> 0x01e7, TryCatch #3 {Exception -> 0x01e7, blocks: (B:14:0x003d, B:77:0x01de, B:79:0x01e3, B:80:0x01e6, B:19:0x004f, B:39:0x00c7, B:41:0x00e7, B:43:0x00ef, B:45:0x00f5, B:47:0x00fc, B:49:0x0104, B:51:0x010a, B:53:0x0113, B:55:0x0119, B:57:0x011f, B:65:0x014f, B:67:0x0197, B:68:0x019b, B:70:0x01a3, B:71:0x01a7, B:72:0x01bb, B:35:0x008e, B:76:0x01d4), top: B:91:0x0029, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:70:0x01a3 A[Catch: Exception -> 0x01e7, TryCatch #3 {Exception -> 0x01e7, blocks: (B:14:0x003d, B:77:0x01de, B:79:0x01e3, B:80:0x01e6, B:19:0x004f, B:39:0x00c7, B:41:0x00e7, B:43:0x00ef, B:45:0x00f5, B:47:0x00fc, B:49:0x0104, B:51:0x010a, B:53:0x0113, B:55:0x0119, B:57:0x011f, B:65:0x014f, B:67:0x0197, B:68:0x019b, B:70:0x01a3, B:71:0x01a7, B:72:0x01bb, B:35:0x008e, B:76:0x01d4), top: B:91:0x0029, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:74:0x01d0 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:75:0x01d1  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:96:0x01a7 A[SYNTHETIC] */
    public final Object getNovelsList(Continuation<? super List<CachedNovel>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Mutex mutex;
        MvlEmpyrProvider mvlEmpyrProvider;
        MvlEmpyrProvider mvlEmpyrProvider2;
        MvlNovelItem[] mvlNovelItemArr;
        ArrayList arrayList;
        int i;
        ArrayList arrayList2;
        Mutex mutex2;
        Object obj;
        List<CachedNovel> list;
        MvlEmpyrProvider mvlEmpyrProvider3;
        Mutex mutex3;
        String averageReview;
        double dDoubleValue;
        String totalReviews;
        int iIntValue;
        String totalChapters;
        int iIntValue2;
        long epochMilli;
        List<String> genre;
        List<String> tags;
        Integer intOrNull;
        Integer intOrNull2;
        Double doubleOrNull;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object obj2 = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = anonymousClass1.label;
        try {
            try {
                if (i2 == 0) {
                    ResultKt.throwOnFailure(obj2);
                    mutex = this.novelsCacheMutex;
                    anonymousClass1.L$0 = this;
                    anonymousClass1.L$1 = mutex;
                    anonymousClass1.label = 1;
                    if (mutex.lock(null, anonymousClass1) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    mvlEmpyrProvider = this;
                } else {
                    if (i2 == 1) {
                        mutex = (Mutex) anonymousClass1.L$1;
                        MvlEmpyrProvider mvlEmpyrProvider4 = (MvlEmpyrProvider) anonymousClass1.L$0;
                        ResultKt.throwOnFailure(obj2);
                        mvlEmpyrProvider = mvlEmpyrProvider4;
                    } else if (i2 == 2) {
                        mvlEmpyrProvider2 = (MvlEmpyrProvider) anonymousClass1.L$0;
                        ResultKt.throwOnFailure(obj2);
                        mvlNovelItemArr = (MvlNovelItem[]) mvlEmpyrProvider2.mapper.readValue(((NiceResponse) obj2).getText(), MvlNovelItem[].class);
                        Intrinsics.checkNotNull(mvlNovelItemArr);
                        arrayList = new ArrayList(mvlNovelItemArr.length);
                        for (MvlNovelItem mvlNovelItem : mvlNovelItemArr) {
                            averageReview = mvlNovelItem.getAverageReview();
                            if (averageReview != null || (doubleOrNull = StringsKt.toDoubleOrNull(averageReview)) == null) {
                                dDoubleValue = 0.0d;
                            } else {
                                dDoubleValue = doubleOrNull.doubleValue();
                            }
                            double d = dDoubleValue;
                            totalReviews = mvlNovelItem.getTotalReviews();
                            if (totalReviews != null || (intOrNull2 = StringsKt.toIntOrNull(totalReviews)) == null) {
                                iIntValue = 0;
                            } else {
                                iIntValue = intOrNull2.intValue();
                            }
                            totalChapters = mvlNovelItem.getTotalChapters();
                            if (totalChapters != null || (intOrNull = StringsKt.toIntOrNull(totalChapters)) == null) {
                                iIntValue2 = 0;
                            } else {
                                iIntValue2 = intOrNull.intValue();
                            }
                            try {
                                try {
                                    epochMilli = OffsetDateTime.parse(mvlNovelItem.getCreatedOn()).toInstant().toEpochMilli();
                                } catch (Exception unused) {
                                    epochMilli = Instant.parse(mvlNovelItem.getCreatedOn()).toEpochMilli();
                                }
                            } catch (Exception unused2) {
                                epochMilli = 0;
                            }
                            long j = epochMilli;
                            String name = mvlNovelItem.getName();
                            String str = mvlEmpyrProvider2.getMainUrl() + "/novel/" + mvlNovelItem.getSlug();
                            String str2 = "https://assets.mvlempyr.app/images/600/" + mvlNovelItem.getNovelCode() + ".webp";
                            genre = mvlNovelItem.getGenre();
                            if (genre == null) {
                                genre = CollectionsKt.emptyList();
                            }
                            List<String> list2 = genre;
                            tags = mvlNovelItem.getTags();
                            if (tags == null) {
                                tags = CollectionsKt.emptyList();
                            }
                            arrayList.add(new CachedNovel(name, str, str2, d, iIntValue, iIntValue2, j, list2, tags, 0.0d, 512, null));
                        }
                        arrayList2 = arrayList;
                        mutex2 = mvlEmpyrProvider2.novelsCacheMutex;
                        anonymousClass1.L$0 = mvlEmpyrProvider2;
                        anonymousClass1.L$1 = arrayList2;
                        anonymousClass1.L$2 = mutex2;
                        anonymousClass1.label = 3;
                        obj = null;
                        if (mutex2.lock(null, anonymousClass1) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        list = arrayList2;
                        mvlEmpyrProvider3 = mvlEmpyrProvider2;
                        mutex3 = mutex2;
                    } else {
                        if (i2 != 3) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        mutex3 = (Mutex) anonymousClass1.L$2;
                        list = (List) anonymousClass1.L$1;
                        mvlEmpyrProvider3 = (MvlEmpyrProvider) anonymousClass1.L$0;
                        ResultKt.throwOnFailure(obj2);
                        obj = null;
                    }
                    try {
                        mvlEmpyrProvider3.cachedNovels = list;
                        mvlEmpyrProvider3.cachedNovelsFetchedAt = System.currentTimeMillis();
                        Unit unit = Unit.INSTANCE;
                        return list;
                    } finally {
                        mutex3.unlock(obj);
                    }
                }
                long jCurrentTimeMillis = System.currentTimeMillis();
                List<CachedNovel> list3 = mvlEmpyrProvider.cachedNovels;
                if (list3 == null || jCurrentTimeMillis - mvlEmpyrProvider.cachedNovelsFetchedAt >= mvlEmpyrProvider.novelsCacheTtlMs) {
                    Unit unit2 = Unit.INSTANCE;
                    mutex.unlock(null);
                    Requests app = MainActivity.INSTANCE.getApp();
                    anonymousClass1.L$0 = mvlEmpyrProvider;
                    anonymousClass1.L$1 = null;
                    anonymousClass1.label = 2;
                    Object obj3 = Requests.get$default(app, "https://chap.heliosarchive.online/wp-json/wp/v2/mvl-novels?per_page=10000", null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                    coroutine_suspended = coroutine_suspended;
                    if (obj3 == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    mvlEmpyrProvider2 = mvlEmpyrProvider;
                    obj2 = obj3;
                    mvlNovelItemArr = (MvlNovelItem[]) mvlEmpyrProvider2.mapper.readValue(((NiceResponse) obj2).getText(), MvlNovelItem[].class);
                    Intrinsics.checkNotNull(mvlNovelItemArr);
                    arrayList = new ArrayList(mvlNovelItemArr.length);
                    while (i < r6) {
                        averageReview = mvlNovelItem.getAverageReview();
                        if (averageReview != null) {
                            dDoubleValue = 0.0d;
                        } else {
                            dDoubleValue = 0.0d;
                        }
                        double d2 = dDoubleValue;
                        totalReviews = mvlNovelItem.getTotalReviews();
                        if (totalReviews != null) {
                            iIntValue = 0;
                        } else {
                            iIntValue = 0;
                        }
                        totalChapters = mvlNovelItem.getTotalChapters();
                        if (totalChapters != null) {
                            iIntValue2 = 0;
                        } else {
                            iIntValue2 = 0;
                        }
                        epochMilli = OffsetDateTime.parse(mvlNovelItem.getCreatedOn()).toInstant().toEpochMilli();
                        long j2 = epochMilli;
                        String name2 = mvlNovelItem.getName();
                        String str3 = mvlEmpyrProvider2.getMainUrl() + "/novel/" + mvlNovelItem.getSlug();
                        String str4 = "https://assets.mvlempyr.app/images/600/" + mvlNovelItem.getNovelCode() + ".webp";
                        genre = mvlNovelItem.getGenre();
                        if (genre == null) {
                            genre = CollectionsKt.emptyList();
                        }
                        List<String> list4 = genre;
                        tags = mvlNovelItem.getTags();
                        if (tags == null) {
                            tags = CollectionsKt.emptyList();
                        }
                        arrayList.add(new CachedNovel(name2, str3, str4, d2, iIntValue, iIntValue2, j2, list4, tags, 0.0d, 512, null));
                    }
                    arrayList2 = arrayList;
                    mutex2 = mvlEmpyrProvider2.novelsCacheMutex;
                    anonymousClass1.L$0 = mvlEmpyrProvider2;
                    anonymousClass1.L$1 = arrayList2;
                    anonymousClass1.L$2 = mutex2;
                    anonymousClass1.label = 3;
                    obj = null;
                    if (mutex2.lock(null, anonymousClass1) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    list = arrayList2;
                    mvlEmpyrProvider3 = mvlEmpyrProvider2;
                    mutex3 = mutex2;
                    mvlEmpyrProvider3.cachedNovels = list;
                    mvlEmpyrProvider3.cachedNovelsFetchedAt = System.currentTimeMillis();
                    Unit unit3 = Unit.INSTANCE;
                    return list;
                }
                mutex.unlock(null);
                return list3;
            } catch (Throwable th) {
                mutex.unlock(null);
                throw th;
            }
        } catch (Exception unused3) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:38:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01221 c01221;
        MvlEmpyrProvider mvlEmpyrProvider;
        List listSortedWith;
        if (continuation instanceof C01221) {
            c01221 = (C01221) continuation;
            if ((c01221.label & Integer.MIN_VALUE) != 0) {
                c01221.label -= Integer.MIN_VALUE;
            } else {
                c01221 = new C01221(continuation);
            }
        } else {
            c01221 = new C01221(continuation);
        }
        Object novelsList = c01221.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01221.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(novelsList);
            c01221.L$0 = this;
            c01221.L$1 = str2;
            c01221.I$0 = i;
            c01221.label = 1;
            novelsList = getNovelsList(c01221);
            if (novelsList == coroutine_suspended) {
                return coroutine_suspended;
            }
            mvlEmpyrProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i = c01221.I$0;
            str2 = (String) c01221.L$1;
            mvlEmpyrProvider = (MvlEmpyrProvider) c01221.L$0;
            ResultKt.throwOnFailure(novelsList);
        }
        List list = (List) novelsList;
        if (str2 != null) {
            switch (str2) {
                case "latest":
                    listSortedWith = CollectionsKt.sortedWith(list, new Comparator() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Long.valueOf(((MvlEmpyrProvider.CachedNovel) t2).getCreated()), Long.valueOf(((MvlEmpyrProvider.CachedNovel) t).getCreated()));
                        }
                    });
                    break;
                case "random":
                    listSortedWith = CollectionsKt.sortedWith(list, new Comparator() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$4
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Double.valueOf(((MvlEmpyrProvider.CachedNovel) t2).getRandom()), Double.valueOf(((MvlEmpyrProvider.CachedNovel) t).getRandom()));
                        }
                    });
                    break;
                case "rating":
                    listSortedWith = CollectionsKt.sortedWith(list, new Comparator() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$2
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Double.valueOf(((MvlEmpyrProvider.CachedNovel) t2).getAvgReview()), Double.valueOf(((MvlEmpyrProvider.CachedNovel) t).getAvgReview()));
                        }
                    });
                    break;
                case "chapters":
                    listSortedWith = CollectionsKt.sortedWith(list, new Comparator() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$3
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Integer.valueOf(((MvlEmpyrProvider.CachedNovel) t2).getChapterCount()), Integer.valueOf(((MvlEmpyrProvider.CachedNovel) t).getChapterCount()));
                        }
                    });
                    break;
                default:
                    listSortedWith = CollectionsKt.sortedWith(list, new Comparator() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$5
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Integer.valueOf(((MvlEmpyrProvider.CachedNovel) t2).getReviewCount()), Integer.valueOf(((MvlEmpyrProvider.CachedNovel) t).getReviewCount()));
                        }
                    });
                    break;
            }
        } else {
            listSortedWith = CollectionsKt.sortedWith(list, new Comparator() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$5
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Integer.valueOf(((MvlEmpyrProvider.CachedNovel) t2).getReviewCount()), Integer.valueOf(((MvlEmpyrProvider.CachedNovel) t).getReviewCount()));
                }
            });
        }
        int i3 = (i - 1) * 20;
        List<CachedNovel> listSubList = i3 < listSortedWith.size() ? listSortedWith.subList(i3, Math.min(i3 + 20, listSortedWith.size())) : CollectionsKt.emptyList();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSubList, 10));
        for (final CachedNovel cachedNovel : listSubList) {
            arrayList.add(MainAPIKt.newSearchResponse$default(mvlEmpyrProvider, cachedNovel.getName(), cachedNovel.getUrl(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$searchResponses$1$1
                {
                    super(1);
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(SearchResponse searchResponse) {
                    invoke2(searchResponse);
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(SearchResponse newSearchResponse) {
                    Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                    newSearchResponse.setPosterUrl(cachedNovel.getPoster());
                }
            }, 4, null));
        }
        return new HeadMainPageResponse(mvlEmpyrProvider.getMainUrl(), arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01231 c01231;
        MvlEmpyrProvider mvlEmpyrProvider;
        if (continuation instanceof C01231) {
            c01231 = (C01231) continuation;
            if ((c01231.label & Integer.MIN_VALUE) != 0) {
                c01231.label -= Integer.MIN_VALUE;
            } else {
                c01231 = new C01231(continuation);
            }
        } else {
            c01231 = new C01231(continuation);
        }
        Object novelsList = c01231.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01231.label;
        if (i == 0) {
            ResultKt.throwOnFailure(novelsList);
            c01231.L$0 = this;
            c01231.L$1 = str;
            c01231.label = 1;
            novelsList = getNovelsList(c01231);
            if (novelsList == coroutine_suspended) {
                return coroutine_suspended;
            }
            mvlEmpyrProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str = (String) c01231.L$1;
            mvlEmpyrProvider = (MvlEmpyrProvider) c01231.L$0;
            ResultKt.throwOnFailure(novelsList);
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : (List) novelsList) {
            if (StringsKt.contains((CharSequence) ((CachedNovel) obj).getName(), (CharSequence) str, true)) {
                arrayList.add(obj);
            }
        }
        ArrayList<CachedNovel> arrayList2 = arrayList;
        ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList2, 10));
        for (final CachedNovel cachedNovel : arrayList2) {
            arrayList3.add(MainAPIKt.newSearchResponse$default(mvlEmpyrProvider, cachedNovel.getName(), cachedNovel.getUrl(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$search$2$1
                {
                    super(1);
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(SearchResponse searchResponse) {
                    invoke2(searchResponse);
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(SearchResponse newSearchResponse) {
                    Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                    newSearchResponse.setPosterUrl(cachedNovel.getPoster());
                }
            }, 4, null));
        }
        return arrayList3;
    }

    private final long convertNovelId(long e) {
        return BigInteger.valueOf(7L).modPow(BigInteger.valueOf(e), BigInteger.valueOf(1999999997L)).longValue();
    }

    private final void checkCaptcha(Document document) throws Exception {
        String strTitle = document.title();
        if (Intrinsics.areEqual(strTitle, "Attention Required! | Cloudflare") || Intrinsics.areEqual(strTitle, "Just a moment...")) {
            throw new Exception("Captcha error, please open in webview");
        }
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0297 A[LOOP:1: B:100:0x0291->B:102:0x0297, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:106:0x02cd  */
    /* JADX WARN: Code duplicated, block: B:108:0x02dd  */
    /* JADX WARN: Code duplicated, block: B:112:0x0370 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:114:0x0249 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:120:0x02df A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:43:0x0166  */
    /* JADX WARN: Code duplicated, block: B:46:0x0189  */
    /* JADX WARN: Code duplicated, block: B:48:0x01a4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:49:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:51:0x01b3  */
    /* JADX WARN: Code duplicated, block: B:54:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:55:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:57:0x01c4  */
    /* JADX WARN: Code duplicated, block: B:60:0x01cf  */
    /* JADX WARN: Code duplicated, block: B:61:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:64:0x01db  */
    /* JADX WARN: Code duplicated, block: B:65:0x01de  */
    /* JADX WARN: Code duplicated, block: B:68:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:74:0x01fe  */
    /* JADX WARN: Code duplicated, block: B:77:0x0208  */
    /* JADX WARN: Code duplicated, block: B:78:0x020d  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:80:0x0210  */
    /* JADX WARN: Code duplicated, block: B:81:0x0213  */
    /* JADX WARN: Code duplicated, block: B:85:0x022e  */
    /* JADX WARN: Code duplicated, block: B:91:0x024e  */
    /* JADX WARN: Code duplicated, block: B:98:0x0271  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Exception {
        C01201 c01201;
        String str2;
        Object obj;
        Object obj2;
        MvlEmpyrProvider mvlEmpyrProvider;
        Object obj3;
        Document document;
        long j;
        MvlEmpyrProvider mvlEmpyrProvider2;
        String str3;
        String str4;
        int iIntValue;
        ArrayList arrayList;
        boolean z;
        String str5;
        Object objCoroutineScope;
        MvlEmpyrProvider mvlEmpyrProvider3;
        String str6;
        List list;
        Integer intOrNull;
        Element elementSelectFirst;
        String strText;
        Element elementSelectFirst2;
        String strAttr;
        String str7;
        Element elementSelectFirst3;
        String str8;
        Element elementSelectFirst4;
        String strText2;
        String str9;
        Iterator<Element> it;
        Element next;
        Element element;
        String string;
        ArrayList arrayList2;
        Iterator<Element> it2;
        ArrayList arrayList3;
        String chName;
        String strText3;
        String strReplace$default;
        String strText4;
        String strText5;
        String string2;
        if (continuation instanceof C01201) {
            c01201 = (C01201) continuation;
            if ((c01201.label & Integer.MIN_VALUE) != 0) {
                c01201.label -= Integer.MIN_VALUE;
            } else {
                c01201 = new C01201(continuation);
            }
        } else {
            c01201 = new C01201(continuation);
        }
        Object objNewStreamResponse$default = c01201.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01201.label;
        if (i != 0) {
            if (i == 1) {
                String str10 = (String) c01201.L$1;
                MvlEmpyrProvider mvlEmpyrProvider4 = (MvlEmpyrProvider) c01201.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                mvlEmpyrProvider = mvlEmpyrProvider4;
                obj = objNewStreamResponse$default;
                str2 = str10;
            } else if (i == 2) {
                long j2 = c01201.J$0;
                Document document2 = (Document) c01201.L$2;
                String str11 = (String) c01201.L$1;
                MvlEmpyrProvider mvlEmpyrProvider5 = (MvlEmpyrProvider) c01201.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj3 = coroutine_suspended;
                mvlEmpyrProvider2 = mvlEmpyrProvider5;
                j = j2;
                document = document2;
                str3 = str11;
                NiceResponse niceResponse = (NiceResponse) objNewStreamResponse$default;
                str4 = niceResponse.getHeaders().get("X-Wp-Totalpages");
                if (str4 != null || (intOrNull = StringsKt.toIntOrNull(str4)) == null) {
                    iIntValue = 1;
                } else {
                    iIntValue = intOrNull.intValue();
                }
                arrayList = new ArrayList();
                WpPost[] wpPostArr = (WpPost[]) mvlEmpyrProvider2.mapper.readValue(niceResponse.getText(), WpPost[].class);
                Intrinsics.checkNotNull(wpPostArr);
                CollectionsKt.addAll(arrayList, wpPostArr);
                z = true;
                if (iIntValue > 1) {
                    MvlEmpyrProvider$load$additionalPosts$1 mvlEmpyrProvider$load$additionalPosts$1 = new MvlEmpyrProvider$load$additionalPosts$1(iIntValue, j, mvlEmpyrProvider2, null);
                    c01201.L$0 = mvlEmpyrProvider2;
                    c01201.L$1 = str3;
                    c01201.L$2 = document;
                    c01201.L$3 = arrayList;
                    c01201.label = 3;
                    objCoroutineScope = CoroutineScopeKt.coroutineScope(mvlEmpyrProvider$load$additionalPosts$1, c01201);
                    if (objCoroutineScope == obj3) {
                        return obj3;
                    }
                    mvlEmpyrProvider3 = mvlEmpyrProvider2;
                    str6 = str3;
                    list = arrayList;
                    list.addAll((List) objCoroutineScope);
                    arrayList = list;
                    str5 = str6;
                    mvlEmpyrProvider2 = mvlEmpyrProvider3;
                } else {
                    str5 = str3;
                }
                elementSelectFirst = document.selectFirst("h1.novel-title");
                if (elementSelectFirst != null) {
                    strText = elementSelectFirst.text();
                } else {
                    strText = null;
                }
                if (strText == null) {
                    strText = "Untitled";
                }
                elementSelectFirst2 = document.selectFirst("img.novel-image");
                if (elementSelectFirst2 != null) {
                    strAttr = elementSelectFirst2.attr("src");
                } else {
                    strAttr = null;
                }
                if (strAttr == null) {
                    str7 = "";
                } else {
                    str7 = strAttr;
                }
                elementSelectFirst3 = document.selectFirst("div.synopsis.w-richtext");
                if (elementSelectFirst3 != null) {
                    str8 = "";
                } else {
                    str8 = "";
                }
                elementSelectFirst4 = document.selectFirst(".novelstatustextlarge");
                if (elementSelectFirst4 != null) {
                    strText2 = elementSelectFirst4.text();
                } else {
                    strText2 = null;
                }
                if (strText2 == null) {
                    str9 = "";
                } else {
                    str9 = strText2;
                }
                Elements elementsSelect = document.select("div.additionalinfo.tm10 > div.textwrapper");
                Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                it = elementsSelect.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    strText4 = next.text();
                    Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                } while (!StringsKt.contains(strText4, "Author:", z));
                element = next;
                if (element != null) {
                    string = "Unknown";
                } else {
                    string = "Unknown";
                }
                String str12 = string;
                Elements elementsSelect2 = document.select(".genre-tags");
                Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                Elements elements = elementsSelect2;
                arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
                it2 = elements.iterator();
                while (it2.hasNext()) {
                    String strText6 = it2.next().text();
                    Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
                    arrayList2.add(StringsKt.trim((CharSequence) strText6).toString());
                }
                ArrayList arrayList4 = arrayList2;
                List<WpPost> list2 = arrayList;
                arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                for (final WpPost wpPost : list2) {
                    chName = wpPost.getAcf().getChName();
                    if (chName == null) {
                        chName = "Chapter";
                    }
                    arrayList3.add(MainAPIKt.newChapterData$default(mvlEmpyrProvider2, chName, mvlEmpyrProvider2.getMainUrl() + "/" + ("chapter/" + wpPost.getAcf().getNovelCode() + "-" + wpPost.getAcf().getChapterNumber()), false, new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$chapters$1$1
                        {
                            super(1);
                        }

                        @Override // kotlin.jvm.functions.Function1
                        public /* bridge */ /* synthetic */ Unit invoke(ChapterData chapterData) {
                            invoke2(chapterData);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                        public final void invoke2(ChapterData newChapterData) {
                            String strSubstringBefore$default;
                            Intrinsics.checkNotNullParameter(newChapterData, "$this$newChapterData");
                            String date = wpPost.getDate();
                            if (date == null || (strSubstringBefore$default = StringsKt.substringBefore$default(date, "T", (String) null, 2, (Object) null)) == null) {
                                strSubstringBefore$default = "";
                            }
                            newChapterData.setDateOfRelease(strSubstringBefore$default);
                        }
                    }, 4, null));
                }
                List listReversed = CollectionsKt.reversed(arrayList3);
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(str7, str8, str12, arrayList4, str9, null);
                c01201.L$0 = null;
                c01201.L$1 = null;
                c01201.L$2 = null;
                c01201.L$3 = null;
                c01201.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(mvlEmpyrProvider2, strText, str5, listReversed, false, anonymousClass2, c01201, 8, null);
                if (objNewStreamResponse$default == obj3) {
                    return obj3;
                }
            } else if (i == 3) {
                list = (List) c01201.L$3;
                document = (Document) c01201.L$2;
                String str13 = (String) c01201.L$1;
                mvlEmpyrProvider3 = (MvlEmpyrProvider) c01201.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj3 = coroutine_suspended;
                str6 = str13;
                objCoroutineScope = objNewStreamResponse$default;
                z = true;
                list.addAll((List) objCoroutineScope);
                arrayList = list;
                str5 = str6;
                mvlEmpyrProvider2 = mvlEmpyrProvider3;
                elementSelectFirst = document.selectFirst("h1.novel-title");
                if (elementSelectFirst != null) {
                    strText = elementSelectFirst.text();
                } else {
                    strText = null;
                }
                if (strText == null) {
                    strText = "Untitled";
                }
                elementSelectFirst2 = document.selectFirst("img.novel-image");
                if (elementSelectFirst2 != null) {
                    strAttr = elementSelectFirst2.attr("src");
                } else {
                    strAttr = null;
                }
                if (strAttr == null) {
                    str7 = "";
                } else {
                    str7 = strAttr;
                }
                elementSelectFirst3 = document.selectFirst("div.synopsis.w-richtext");
                if (elementSelectFirst3 != null || (strText5 = elementSelectFirst3.text()) == null || (string2 = StringsKt.trim((CharSequence) strText5).toString()) == null) {
                    str8 = "";
                } else {
                    str8 = string2;
                }
                elementSelectFirst4 = document.selectFirst(".novelstatustextlarge");
                if (elementSelectFirst4 != null) {
                    strText2 = elementSelectFirst4.text();
                } else {
                    strText2 = null;
                }
                if (strText2 == null) {
                    str9 = "";
                } else {
                    str9 = strText2;
                }
                Elements elementsSelect3 = document.select("div.additionalinfo.tm10 > div.textwrapper");
                Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
                it = elementsSelect3.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    strText4 = next.text();
                    Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                } while (!StringsKt.contains(strText4, "Author:", z));
                element = next;
                if (element != null || (strText3 = element.text()) == null || (strReplace$default = StringsKt.replace$default(strText3, "Author:", "", false, 4, (Object) null)) == null || (string = StringsKt.trim((CharSequence) strReplace$default).toString()) == null) {
                    string = "Unknown";
                }
                String str14 = string;
                Elements elementsSelect4 = document.select(".genre-tags");
                Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
                Elements elements2 = elementsSelect4;
                arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements2, 10));
                it2 = elements2.iterator();
                while (it2.hasNext()) {
                    String strText7 = it2.next().text();
                    Intrinsics.checkNotNullExpressionValue(strText7, "text(...)");
                    arrayList2.add(StringsKt.trim((CharSequence) strText7).toString());
                }
                ArrayList arrayList5 = arrayList2;
                List<WpPost> list3 = arrayList;
                arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list3, 10));
                while (r3.hasNext()) {
                    chName = wpPost.getAcf().getChName();
                    if (chName == null) {
                        chName = "Chapter";
                    }
                    arrayList3.add(MainAPIKt.newChapterData$default(mvlEmpyrProvider2, chName, mvlEmpyrProvider2.getMainUrl() + "/" + ("chapter/" + wpPost.getAcf().getNovelCode() + "-" + wpPost.getAcf().getChapterNumber()), false, new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$chapters$1$1
                        {
                            super(1);
                        }

                        @Override // kotlin.jvm.functions.Function1
                        public /* bridge */ /* synthetic */ Unit invoke(ChapterData chapterData) {
                            invoke2(chapterData);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                        public final void invoke2(ChapterData newChapterData) {
                            String strSubstringBefore$default;
                            Intrinsics.checkNotNullParameter(newChapterData, "$this$newChapterData");
                            String date = wpPost.getDate();
                            if (date == null || (strSubstringBefore$default = StringsKt.substringBefore$default(date, "T", (String) null, 2, (Object) null)) == null) {
                                strSubstringBefore$default = "";
                            }
                            newChapterData.setDateOfRelease(strSubstringBefore$default);
                        }
                    }, 4, null));
                }
                List listReversed2 = CollectionsKt.reversed(arrayList3);
                AnonymousClass2 anonymousClass3 = new AnonymousClass2(str7, str8, str14, arrayList5, str9, null);
                c01201.L$0 = null;
                c01201.L$1 = null;
                c01201.L$2 = null;
                c01201.L$3 = null;
                c01201.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(mvlEmpyrProvider2, strText, str5, listReversed2, false, anonymousClass3, c01201, 8, null);
                if (objNewStreamResponse$default == obj3) {
                    return obj3;
                }
            } else {
                if (i != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
            return objNewStreamResponse$default;
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        c01201.L$0 = this;
        str2 = str;
        c01201.L$1 = str2;
        c01201.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01201, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        mvlEmpyrProvider = this;
        Document document3 = ((NiceResponse) obj).getDocument();
        mvlEmpyrProvider.checkCaptcha(document3);
        Element elementSelectFirst5 = document3.selectFirst("#novel-code");
        String strText8 = elementSelectFirst5 != null ? elementSelectFirst5.text() : null;
        if (strText8 == null) {
            strText8 = "0";
        }
        Long longOrNull = StringsKt.toLongOrNull(strText8);
        long jConvertNovelId = mvlEmpyrProvider.convertNovelId(longOrNull != null ? longOrNull.longValue() : 0L);
        Requests app2 = MainActivity.INSTANCE.getApp();
        c01201.L$0 = mvlEmpyrProvider;
        c01201.L$1 = str2;
        c01201.L$2 = document3;
        c01201.J$0 = jConvertNovelId;
        c01201.label = 2;
        MvlEmpyrProvider mvlEmpyrProvider6 = mvlEmpyrProvider;
        Object obj4 = Requests.get$default(app2, "https://chap.heliosarchive.online/wp-json/wp/v2/posts?tags=" + jConvertNovelId + "&per_page=500&page=1", null, null, null, null, false, 0, null, 0L, null, false, null, c01201, 4094, null);
        obj3 = obj2;
        if (obj4 == obj3) {
            return obj3;
        }
        document = document3;
        j = jConvertNovelId;
        mvlEmpyrProvider2 = mvlEmpyrProvider6;
        str3 = str2;
        objNewStreamResponse$default = obj4;
        NiceResponse niceResponse2 = (NiceResponse) objNewStreamResponse$default;
        str4 = niceResponse2.getHeaders().get("X-Wp-Totalpages");
        if (str4 != null) {
            iIntValue = 1;
        } else {
            iIntValue = 1;
        }
        arrayList = new ArrayList();
        WpPost[] wpPostArr2 = (WpPost[]) mvlEmpyrProvider2.mapper.readValue(niceResponse2.getText(), WpPost[].class);
        Intrinsics.checkNotNull(wpPostArr2);
        CollectionsKt.addAll(arrayList, wpPostArr2);
        z = true;
        if (iIntValue > 1) {
            MvlEmpyrProvider$load$additionalPosts$1 mvlEmpyrProvider$load$additionalPosts$2 = new MvlEmpyrProvider$load$additionalPosts$1(iIntValue, j, mvlEmpyrProvider2, null);
            c01201.L$0 = mvlEmpyrProvider2;
            c01201.L$1 = str3;
            c01201.L$2 = document;
            c01201.L$3 = arrayList;
            c01201.label = 3;
            objCoroutineScope = CoroutineScopeKt.coroutineScope(mvlEmpyrProvider$load$additionalPosts$2, c01201);
            if (objCoroutineScope == obj3) {
                return obj3;
            }
            mvlEmpyrProvider3 = mvlEmpyrProvider2;
            str6 = str3;
            list = arrayList;
            list.addAll((List) objCoroutineScope);
            arrayList = list;
            str5 = str6;
            mvlEmpyrProvider2 = mvlEmpyrProvider3;
        } else {
            str5 = str3;
        }
        elementSelectFirst = document.selectFirst("h1.novel-title");
        if (elementSelectFirst != null) {
            strText = elementSelectFirst.text();
        } else {
            strText = null;
        }
        if (strText == null) {
            strText = "Untitled";
        }
        elementSelectFirst2 = document.selectFirst("img.novel-image");
        if (elementSelectFirst2 != null) {
            strAttr = elementSelectFirst2.attr("src");
        } else {
            strAttr = null;
        }
        if (strAttr == null) {
            str7 = "";
        } else {
            str7 = strAttr;
        }
        elementSelectFirst3 = document.selectFirst("div.synopsis.w-richtext");
        if (elementSelectFirst3 != null) {
            str8 = "";
        } else {
            str8 = "";
        }
        elementSelectFirst4 = document.selectFirst(".novelstatustextlarge");
        if (elementSelectFirst4 != null) {
            strText2 = elementSelectFirst4.text();
        } else {
            strText2 = null;
        }
        if (strText2 == null) {
            str9 = "";
        } else {
            str9 = strText2;
        }
        Elements elementsSelect5 = document.select("div.additionalinfo.tm10 > div.textwrapper");
        Intrinsics.checkNotNullExpressionValue(elementsSelect5, "select(...)");
        it = elementsSelect5.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            strText4 = next.text();
            Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
        } while (!StringsKt.contains(strText4, "Author:", z));
        element = next;
        if (element != null) {
            string = "Unknown";
        } else {
            string = "Unknown";
        }
        String str15 = string;
        Elements elementsSelect6 = document.select(".genre-tags");
        Intrinsics.checkNotNullExpressionValue(elementsSelect6, "select(...)");
        Elements elements3 = elementsSelect6;
        arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements3, 10));
        it2 = elements3.iterator();
        while (it2.hasNext()) {
            String strText9 = it2.next().text();
            Intrinsics.checkNotNullExpressionValue(strText9, "text(...)");
            arrayList2.add(StringsKt.trim((CharSequence) strText9).toString());
        }
        ArrayList arrayList6 = arrayList2;
        List<WpPost> list4 = arrayList;
        arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list4, 10));
        while (r3.hasNext()) {
            chName = wpPost.getAcf().getChName();
            if (chName == null) {
                chName = "Chapter";
            }
            arrayList3.add(MainAPIKt.newChapterData$default(mvlEmpyrProvider2, chName, mvlEmpyrProvider2.getMainUrl() + "/" + ("chapter/" + wpPost.getAcf().getNovelCode() + "-" + wpPost.getAcf().getChapterNumber()), false, new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$chapters$1$1
                {
                    super(1);
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(ChapterData chapterData) {
                    invoke2(chapterData);
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(ChapterData newChapterData) {
                    String strSubstringBefore$default;
                    Intrinsics.checkNotNullParameter(newChapterData, "$this$newChapterData");
                    String date = wpPost.getDate();
                    if (date == null || (strSubstringBefore$default = StringsKt.substringBefore$default(date, "T", (String) null, 2, (Object) null)) == null) {
                        strSubstringBefore$default = "";
                    }
                    newChapterData.setDateOfRelease(strSubstringBefore$default);
                }
            }, 4, null));
        }
        List listReversed3 = CollectionsKt.reversed(arrayList3);
        AnonymousClass2 anonymousClass4 = new AnonymousClass2(str7, str8, str15, arrayList6, str9, null);
        c01201.L$0 = null;
        c01201.L$1 = null;
        c01201.L$2 = null;
        c01201.L$3 = null;
        c01201.label = 4;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(mvlEmpyrProvider2, strText, str5, listReversed3, false, anonymousClass4, c01201, 8, null);
        if (objNewStreamResponse$default == obj3) {
            return obj3;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: MvlEmpyrProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$2", f = "MvlEmpyrProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $authorText;
        final /* synthetic */ String $cover;
        final /* synthetic */ List<String> $genres;
        final /* synthetic */ String $statusText;
        final /* synthetic */ String $summaryText;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, String str3, List<String> list, String str4, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$summaryText = str2;
            this.$authorText = str3;
            this.$genres = list;
            this.$statusText = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$cover, this.$summaryText, this.$authorText, this.$genres, this.$statusText, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            streamResponse.setPosterUrl(this.$cover);
            streamResponse.setSynopsis(this.$summaryText);
            streamResponse.setAuthor(this.$authorText);
            streamResponse.setTags(this.$genres);
            MainAPIKt.setStatus(streamResponse, this.$statusText);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Exception {
        C01211 c01211;
        MvlEmpyrProvider mvlEmpyrProvider;
        String strHtml;
        if (continuation instanceof C01211) {
            c01211 = (C01211) continuation;
            if ((c01211.label & Integer.MIN_VALUE) != 0) {
                c01211.label -= Integer.MIN_VALUE;
            } else {
                c01211 = new C01211(continuation);
            }
        } else {
            c01211 = new C01211(continuation);
        }
        Object obj = c01211.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01211.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01211.L$0 = this;
            c01211.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01211, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            mvlEmpyrProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            mvlEmpyrProvider = (MvlEmpyrProvider) c01211.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = ((NiceResponse) obj).getDocument();
        mvlEmpyrProvider.checkCaptcha(document);
        Element elementSelectFirst = document.selectFirst("#chapter > span");
        return (elementSelectFirst == null || (strHtml = elementSelectFirst.html()) == null) ? "" : strHtml;
    }
}
