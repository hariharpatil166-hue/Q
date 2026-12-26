package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.util.Separators;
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
import com.lagradost.quicknovel.UserReview;
import com.lagradost.quicknovel.common.R;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Deferred;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: FenrirRealmProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\r\u0018\u00002\u00020\u0001:\u0007@ABCDEFB\u0005¢\u0006\u0002\u0010\u0002J\u001c\u0010+\u001a\b\u0012\u0004\u0012\u00020,0\u00112\u0006\u0010-\u001a\u00020\u000fH\u0086@¢\u0006\u0002\u0010.J\u0016\u0010/\u001a\u0002002\u0006\u0010-\u001a\u00020\u000fH\u0096@¢\u0006\u0002\u0010.J\u0018\u00101\u001a\u0004\u0018\u00010\u000f2\u0006\u0010-\u001a\u00020\u000fH\u0096@¢\u0006\u0002\u0010.J4\u00102\u001a\u0002032\u0006\u00104\u001a\u00020\n2\b\u00105\u001a\u0004\u0018\u00010\u000f2\b\u00106\u001a\u0004\u0018\u00010\u000f2\b\u00107\u001a\u0004\u0018\u00010\u000fH\u0096@¢\u0006\u0002\u00108J,\u00109\u001a\b\u0012\u0004\u0012\u00020:0\u00112\u0006\u0010-\u001a\u00020\u000f2\u0006\u00104\u001a\u00020\n2\u0006\u0010;\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010<J\u001c\u0010=\u001a\b\u0012\u0004\u0012\u00020,0\u00112\u0006\u0010>\u001a\u00020\u000fH\u0096@¢\u0006\u0002\u0010.J\n\u0010?\u001a\u00020\u000f*\u00020\u000fR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f0\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\u0010\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f0\u00120\u0011X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0014\u0010\u0015\u001a\u00020\u000fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R#\u0010\u0018\u001a\n \u001a*\u0004\u0018\u00010\u00190\u00198BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001d\u0010\u001e\u001a\u0004\b\u001b\u0010\u001cR\u0014\u0010\u001f\u001a\u00020\u000fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0017R&\u0010!\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f0\u00120\u0011X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u0014R\u0014\u0010#\u001a\u00020$X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b%\u0010&R&\u0010'\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f0\u00120\u0011X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b(\u0010\u0014R\u0014\u0010)\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b*\u0010\u0006¨\u0006G"}, d2 = {"Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "libraryIdRequired", "Ljava/util/concurrent/ConcurrentHashMap;", "", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "orderBys", "getOrderBys", "rateLimitTime", "", "getRateLimitTime", "()J", "tags", "getTags", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "getSlugFromUrl", "ChapterInf", "CommentData", "CommentUser", "CommentsResponse", "Daum", "FenrirMainPageResponse", "Locked", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class FenrirRealmProvider extends MainAPI {
    private final String name = "FenrirRealm";
    private final String mainUrl = "https://fenrirealm.com";
    private final int iconId = R.drawable.fenrirrealm;
    private final boolean hasMainPage = true;
    private final long rateLimitTime = 500;
    private final boolean hasReviews = true;
    private final boolean usesCloudFlareKiller = true;
    private final ConcurrentHashMap<String, String> libraryIdRequired = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.FenrirRealmProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "any"), TuplesKt.to("Completed", "completed"), TuplesKt.to("Ongoing", "on-going")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Popular", "popular"), TuplesKt.to("Latest", "latest"), TuplesKt.to("Updated", "updated")});
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "0"), TuplesKt.to("Action", "1"), TuplesKt.to("Adult", "2"), TuplesKt.to("Adventure", "3"), TuplesKt.to("Comedy", "4"), TuplesKt.to("Drama", "5"), TuplesKt.to("Ecchi", "6"), TuplesKt.to("Fantasy", "7"), TuplesKt.to("Gender Bender", "8"), TuplesKt.to("Harem", "9"), TuplesKt.to("Historical", "10"), TuplesKt.to("Horror", "11"), TuplesKt.to("Josei", "12"), TuplesKt.to("Martial Arts", "13"), TuplesKt.to("Mature", "14"), TuplesKt.to("Mecha", "15"), TuplesKt.to("Mystery", "16"), TuplesKt.to("Psychological", "17"), TuplesKt.to("Romance", "18"), TuplesKt.to("School Life", "19"), TuplesKt.to("Sci-fi", "20"), TuplesKt.to("Seinen", "21"), TuplesKt.to("Shoujo", "22"), TuplesKt.to("Shoujo Ai", "23"), TuplesKt.to("Shounen", "24"), TuplesKt.to("Shounen Ai", "25"), TuplesKt.to("Slice of Life", "26"), TuplesKt.to("Smut", "27"), TuplesKt.to("Sports", "28"), TuplesKt.to("Supernatural", "29"), TuplesKt.to("Tragedy", "30"), TuplesKt.to("Wuxia", "31"), TuplesKt.to("Xianxia", "32"), TuplesKt.to("Xuanhuan", "33"), TuplesKt.to("Yaoi", "34"), TuplesKt.to("Yuri", "35")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FenrirRealmProvider$getRelated$1, reason: invalid class name */
    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FenrirRealmProvider", f = "FenrirRealmProvider.kt", i = {0}, l = {117}, m = "getRelated", n = {"this"}, s = {"L$0"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FenrirRealmProvider.this.getRelated(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FenrirRealmProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FenrirRealmProvider", f = "FenrirRealmProvider.kt", i = {}, l = {HttpStatusCodesKt.HTTP_CREATED}, m = "loadHtml", n = {}, s = {})
    static final class C00601 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00601(Continuation<? super C00601> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FenrirRealmProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FenrirRealmProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FenrirRealmProvider", f = "FenrirRealmProvider.kt", i = {0, 0}, l = {HttpStatusCodesKt.HTTP_SWITCHING_PROTOCOLS}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00611 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00611(Continuation<? super C00611> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FenrirRealmProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FenrirRealmProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FenrirRealmProvider", f = "FenrirRealmProvider.kt", i = {0}, l = {183}, m = "loadReviews", n = {"this"}, s = {"L$0"})
    static final class C00621 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00621(Continuation<? super C00621> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FenrirRealmProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FenrirRealmProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FenrirRealmProvider", f = "FenrirRealmProvider.kt", i = {0}, l = {223}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00631 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00631(Continuation<? super C00631> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FenrirRealmProvider.this.search(null, this);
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
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public long getRateLimitTime() {
        return this.rateLimitTime;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasReviews() {
        return this.hasReviews;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    public final String getSlugFromUrl(String str) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        return StringsKt.replace$default(str, getMainUrl() + "/series/", "", false, 4, (Object) null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00611 c00611;
        String str4;
        final FenrirRealmProvider fenrirRealmProvider;
        String str5;
        if (continuation instanceof C00611) {
            c00611 = (C00611) continuation;
            if ((c00611.label & Integer.MIN_VALUE) != 0) {
                c00611.label -= Integer.MIN_VALUE;
            } else {
                c00611 = new C00611(continuation);
            }
        } else {
            c00611 = new C00611(continuation);
        }
        Object obj = c00611.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00611.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (Intrinsics.areEqual(str3, "0") || (str5 = str3) == null || StringsKt.isBlank(str5)) {
                str4 = getMainUrl() + "/api/new/v2/series?page=" + i + "&per_page=24&status=" + (str != null ? str : "any") + "&sort=" + (str2 != null ? str2 : "popular");
            } else {
                str4 = getMainUrl() + "/api/new/v2/series?page=" + i + "&per_page=12&status=" + (str != null ? str : "any") + "&sort=" + (str2 != null ? str2 : "popular") + "&tags%5B%5D=" + str3;
            }
            Requests app = MainActivity.INSTANCE.getApp();
            c00611.L$0 = this;
            c00611.L$1 = str4;
            c00611.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00611, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            fenrirRealmProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00611.L$1;
            fenrirRealmProvider = (FenrirRealmProvider) c00611.L$0;
            ResultKt.throwOnFailure(obj);
        }
        List<Daum> data = ((FenrirMainPageResponse) fenrirRealmProvider.getMapper().readValue(((NiceResponse) obj).getText(), FenrirMainPageResponse.class)).getData();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(data, 10));
        for (final Daum daum : data) {
            arrayList.add(MainAPIKt.newSearchResponse$default(fenrirRealmProvider, daum.getTitle(), fenrirRealmProvider.getMainUrl() + "/series/" + daum.getSlug(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FenrirRealmProvider$loadMainPage$returnValue$1$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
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
                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, daum.getCover()));
                }
            }, 4, null));
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object getRelated(String str, Continuation<? super List<SearchResponse>> continuation) {
        AnonymousClass1 anonymousClass1;
        final FenrirRealmProvider fenrirRealmProvider;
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
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/api/new/v2/series/" + StringsKt.removeSuffix(StringsKt.substringAfter$default(str, "/series/", (String) null, 2, (Object) null), (CharSequence) "/") + "/recommendations?limit=10";
            Requests app = MainActivity.INSTANCE.getApp();
            anonymousClass1.L$0 = this;
            anonymousClass1.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            fenrirRealmProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            fenrirRealmProvider = (FenrirRealmProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(obj);
        }
        List<Daum> data = ((FenrirMainPageResponse) fenrirRealmProvider.getMapper().readValue(((NiceResponse) obj).getText(), FenrirMainPageResponse.class)).getData();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(data, 10));
        for (final Daum daum : data) {
            FenrirRealmProvider fenrirRealmProvider2 = fenrirRealmProvider;
            arrayList.add(MainAPIKt.newSearchResponse$default(fenrirRealmProvider2, daum.getTitle(), fenrirRealmProvider.getMainUrl() + "/series/" + daum.getSlug(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FenrirRealmProvider$getRelated$2$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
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
                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, daum.getCover()));
                }
            }, 4, null));
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "Lcom/lagradost/quicknovel/StreamResponse;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2", f = "FenrirRealmProvider.kt", i = {0, 0, 1, 1, 1, 2, 2, 2, 2}, l = {139, 143, 157, 159}, m = "invokeSuspend", n = {"chaptersDeferred", "relatedDeferred", "relatedDeferred", "document", "infoDiv", "document", "infoDiv", "chapters", "title"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3"})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super StreamResponse>, Object> {
        final /* synthetic */ String $url;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$url = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = FenrirRealmProvider.this.new AnonymousClass2(this.$url, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super StreamResponse> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:26:0x011f  */
        /* JADX WARN: Code duplicated, block: B:28:0x012b  */
        /* JADX WARN: Code duplicated, block: B:29:0x012d  */
        /* JADX WARN: Code duplicated, block: B:37:0x01a0  */
        /* JADX WARN: Code duplicated, block: B:44:0x01bd  */
        /* JADX WARN: Code duplicated, block: B:46:0x01c0  */
        /* JADX WARN: Code duplicated, block: B:49:0x01d7  */
        /* JADX WARN: Code duplicated, block: B:55:0x01fc  */
        /* JADX WARN: Code duplicated, block: B:56:0x0201  */
        /* JADX WARN: Code duplicated, block: B:59:0x0205  */
        /* JADX WARN: Code duplicated, block: B:69:0x024b A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:70:0x024c  */
        /* JADX WARN: Code duplicated, block: B:78:0x028f A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:80:0x0291  */
        /* JADX WARN: Code duplicated, block: B:89:0x01ab A[EDGE_INSN: B:89:0x01ab->B:39:0x01ab BREAK  A[LOOP:0: B:24:0x011b->B:38:0x01a3], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:91:0x01a3 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:92:0x01f7 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:95:? A[RETURN, SYNTHETIC] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Exception {
            Deferred deferredAsync$default;
            Object objAwait;
            Deferred deferred;
            Document document;
            Element elementSelectFirst;
            Object objAwait2;
            ChapterInf[] chapterInfArr;
            FenrirRealmProvider fenrirRealmProvider;
            String str;
            ArrayList arrayList;
            int length;
            int i;
            String str2;
            ArrayList arrayList2;
            String strText;
            Iterator<Element> it;
            Element next;
            Element element;
            String strHtml;
            MatchResult matchResultFind$default;
            Element element2;
            String str3;
            Document document2;
            Object objAwait3;
            Element element3;
            List<String> groupValues;
            String str4;
            String strHtml2;
            Element elementSelectFirst2;
            final ChapterInf chapterInf;
            String title;
            ChapterData chapterDataNewChapterData$default;
            String str5;
            List list;
            List listEmptyList;
            Object objNewStreamResponse$default;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i2 = this.label;
            ChapterData chapterData = null;
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                String str6 = FenrirRealmProvider.this.getMainUrl() + "/api/new/v2/series/" + FenrirRealmProvider.this.getSlugFromUrl(this.$url) + "/chapters";
                Deferred deferredAsync$default2 = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new FenrirRealmProvider$load$2$docDeferred$1(this.$url, null), 3, null);
                deferredAsync$default = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new FenrirRealmProvider$load$2$chaptersDeferred$1(str6, null), 3, null);
                Deferred deferredAsync$default3 = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new FenrirRealmProvider$load$2$relatedDeferred$1(FenrirRealmProvider.this, this.$url, null), 3, null);
                this.L$0 = deferredAsync$default;
                this.L$1 = deferredAsync$default3;
                this.label = 1;
                objAwait = deferredAsync$default2.await(this);
                if (objAwait == coroutine_suspended) {
                    return coroutine_suspended;
                }
                deferred = deferredAsync$default3;
            } else {
                if (i2 != 1) {
                    if (i2 != 2) {
                        if (i2 != 3) {
                            if (i2 != 4) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            ResultKt.throwOnFailure(obj);
                            return obj;
                        }
                        str3 = (String) this.L$3;
                        arrayList2 = (List) this.L$2;
                        element2 = (Element) this.L$1;
                        document2 = (Document) this.L$0;
                        try {
                            ResultKt.throwOnFailure(obj);
                            element3 = element2;
                            objAwait3 = obj;
                            try {
                                listEmptyList = (List) objAwait3;
                                str5 = str3;
                                list = arrayList2;
                            } catch (Exception unused) {
                                element2 = element3;
                                str5 = str3;
                                list = arrayList2;
                                Element element4 = element2;
                                listEmptyList = CollectionsKt.emptyList();
                                element3 = element4;
                            }
                        } catch (Exception unused2) {
                            str5 = str3;
                            list = arrayList2;
                            Element element5 = element2;
                            listEmptyList = CollectionsKt.emptyList();
                            element3 = element5;
                            this.L$0 = null;
                            this.L$1 = null;
                            this.L$2 = null;
                            this.L$3 = null;
                            this.label = 4;
                            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(FenrirRealmProvider.this, str5, this.$url, list, false, new C00042(element3, document2, listEmptyList, null), this, 8, null);
                            if (objNewStreamResponse$default == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            return objNewStreamResponse$default;
                        }
                        this.L$0 = null;
                        this.L$1 = null;
                        this.L$2 = null;
                        this.L$3 = null;
                        this.label = 4;
                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(FenrirRealmProvider.this, str5, this.$url, list, false, new C00042(element3, document2, listEmptyList, null), this, 8, null);
                        if (objNewStreamResponse$default == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        return objNewStreamResponse$default;
                    }
                    elementSelectFirst = (Element) this.L$2;
                    document = (Document) this.L$1;
                    deferred = (Deferred) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    objAwait2 = obj;
                    chapterInfArr = (ChapterInf[]) FenrirRealmProvider.this.getMapper().readValue((String) objAwait2, ChapterInf[].class);
                    Intrinsics.checkNotNull(chapterInfArr);
                    fenrirRealmProvider = FenrirRealmProvider.this;
                    str = this.$url;
                    arrayList = new ArrayList();
                    length = chapterInfArr.length;
                    i = 0;
                    while (true) {
                        str2 = "";
                        if (i < length) {
                            break;
                        }
                        chapterInf = chapterInfArr[i];
                        if (chapterInf.getLocked().getPrice() > 0) {
                            chapterDataNewChapterData$default = chapterData;
                        } else {
                            FenrirRealmProvider fenrirRealmProvider2 = fenrirRealmProvider;
                            String name = chapterInf.getName();
                            title = chapterInf.getTitle();
                            if (title != null && title.length() != 0) {
                                str2 = "- " + chapterInf.getTitle();
                            }
                            chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(fenrirRealmProvider2, name + Separators.DEFAULT_ROOT_VALUE_SEPARATOR + str2, str + "/" + chapterInf.getSlug(), false, new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2$chapters$1$1
                                {
                                    super(1);
                                }

                                @Override // kotlin.jvm.functions.Function1
                                public /* bridge */ /* synthetic */ Unit invoke(ChapterData chapterData2) {
                                    invoke2(chapterData2);
                                    return Unit.INSTANCE;
                                }

                                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                                public final void invoke2(ChapterData newChapterData) {
                                    Intrinsics.checkNotNullParameter(newChapterData, "$this$newChapterData");
                                    newChapterData.setDateOfRelease((String) StringsKt.split$default((CharSequence) chapterInf.getUpdatedAt(), new String[]{"T"}, false, 0, 6, (Object) null).get(0));
                                }
                            }, 4, null);
                        }
                        if (chapterDataNewChapterData$default != null) {
                            arrayList.add(chapterDataNewChapterData$default);
                        }
                        i++;
                        chapterData = null;
                    }
                    arrayList2 = arrayList;
                    if (elementSelectFirst != null || (elementSelectFirst2 = elementSelectFirst.selectFirst("h1")) == null) {
                        strText = null;
                    } else {
                        strText = elementSelectFirst2.text();
                    }
                    if (strText != null) {
                        throw new Exception("Title not found");
                    }
                    Elements elementsSelect = document.select("script");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                    it = elementsSelect.iterator();
                    do {
                        if (it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        strHtml2 = next.html();
                        Intrinsics.checkNotNullExpressionValue(strHtml2, "html(...)");
                    } while (!StringsKt.contains$default((CharSequence) strHtml2, (CharSequence) "seriesData", false, 2, (Object) null));
                    element = next;
                    if (element != null) {
                        strHtml = element.html();
                    } else {
                        strHtml = null;
                    }
                    matchResultFind$default = Regex.find$default(new Regex("seriesData:\\{id:(\\d+)"), strHtml != null ? strHtml : "", 0, 2, null);
                    if (matchResultFind$default != null && (groupValues = matchResultFind$default.getGroupValues()) != null && (str4 = groupValues.get(1)) != null) {
                        FenrirRealmProvider.this.libraryIdRequired.put(this.$url, str4);
                    }
                    try {
                        this.L$0 = document;
                        this.L$1 = elementSelectFirst;
                        this.L$2 = arrayList2;
                        this.L$3 = strText;
                        this.label = 3;
                        objAwait3 = deferred.await(this);
                        if (objAwait3 == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        document2 = document;
                        String str7 = strText;
                        element3 = elementSelectFirst;
                        str3 = str7;
                        listEmptyList = (List) objAwait3;
                        str5 = str3;
                        list = arrayList2;
                        this.L$0 = null;
                        this.L$1 = null;
                        this.L$2 = null;
                        this.L$3 = null;
                        this.label = 4;
                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(FenrirRealmProvider.this, str5, this.$url, list, false, new C00042(element3, document2, listEmptyList, null), this, 8, null);
                        if (objNewStreamResponse$default == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        return objNewStreamResponse$default;
                    } catch (Exception unused3) {
                        element2 = elementSelectFirst;
                        str3 = strText;
                        document2 = document;
                        str5 = str3;
                        list = arrayList2;
                        Element element6 = element2;
                        listEmptyList = CollectionsKt.emptyList();
                        element3 = element6;
                        this.L$0 = null;
                        this.L$1 = null;
                        this.L$2 = null;
                        this.L$3 = null;
                        this.label = 4;
                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(FenrirRealmProvider.this, str5, this.$url, list, false, new C00042(element3, document2, listEmptyList, null), this, 8, null);
                        if (objNewStreamResponse$default == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        return objNewStreamResponse$default;
                    }
                }
                Deferred deferred2 = (Deferred) this.L$1;
                Deferred deferred3 = (Deferred) this.L$0;
                ResultKt.throwOnFailure(obj);
                deferred = deferred2;
                deferredAsync$default = deferred3;
                objAwait = obj;
            }
            document = (Document) objAwait;
            document.select("style, iframe, svg, noscript").remove();
            elementSelectFirst = document.selectFirst("div.flex.flex-col.items-center.gap-5 div.flex-1");
            this.L$0 = deferred;
            this.L$1 = document;
            this.L$2 = elementSelectFirst;
            this.label = 2;
            objAwait2 = deferredAsync$default.await(this);
            if (objAwait2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            chapterInfArr = (ChapterInf[]) FenrirRealmProvider.this.getMapper().readValue((String) objAwait2, ChapterInf[].class);
            Intrinsics.checkNotNull(chapterInfArr);
            fenrirRealmProvider = FenrirRealmProvider.this;
            str = this.$url;
            arrayList = new ArrayList();
            length = chapterInfArr.length;
            i = 0;
            while (true) {
                str2 = "";
                if (i < length) {
                    break;
                    break;
                }
                chapterInf = chapterInfArr[i];
                if (chapterInf.getLocked().getPrice() > 0) {
                    chapterDataNewChapterData$default = chapterData;
                } else {
                    FenrirRealmProvider fenrirRealmProvider3 = fenrirRealmProvider;
                    String name2 = chapterInf.getName();
                    title = chapterInf.getTitle();
                    if (title != null) {
                        str2 = "- " + chapterInf.getTitle();
                    }
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(fenrirRealmProvider3, name2 + Separators.DEFAULT_ROOT_VALUE_SEPARATOR + str2, str + "/" + chapterInf.getSlug(), false, new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2$chapters$1$1
                        {
                            super(1);
                        }

                        @Override // kotlin.jvm.functions.Function1
                        public /* bridge */ /* synthetic */ Unit invoke(ChapterData chapterData2) {
                            invoke2(chapterData2);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                        public final void invoke2(ChapterData newChapterData) {
                            Intrinsics.checkNotNullParameter(newChapterData, "$this$newChapterData");
                            newChapterData.setDateOfRelease((String) StringsKt.split$default((CharSequence) chapterInf.getUpdatedAt(), new String[]{"T"}, false, 0, 6, (Object) null).get(0));
                        }
                    }, 4, null);
                }
                if (chapterDataNewChapterData$default != null) {
                    arrayList.add(chapterDataNewChapterData$default);
                }
                i++;
                chapterData = null;
            }
            arrayList2 = arrayList;
            if (elementSelectFirst != null) {
                strText = null;
            } else {
                strText = null;
            }
            if (strText != null) {
                throw new Exception("Title not found");
            }
            Elements elementsSelect2 = document.select("script");
            Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
            it = elementsSelect2.iterator();
            do {
                if (it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                strHtml2 = next.html();
                Intrinsics.checkNotNullExpressionValue(strHtml2, "html(...)");
            } while (!StringsKt.contains$default((CharSequence) strHtml2, (CharSequence) "seriesData", false, 2, (Object) null));
            element = next;
            if (element != null) {
                strHtml = element.html();
            } else {
                strHtml = null;
            }
            matchResultFind$default = Regex.find$default(new Regex("seriesData:\\{id:(\\d+)"), strHtml != null ? strHtml : "", 0, 2, null);
            if (matchResultFind$default != null) {
                FenrirRealmProvider.this.libraryIdRequired.put(this.$url, str4);
            }
            this.L$0 = document;
            this.L$1 = elementSelectFirst;
            this.L$2 = arrayList2;
            this.L$3 = strText;
            this.label = 3;
            objAwait3 = deferred.await(this);
            if (objAwait3 == coroutine_suspended) {
                return coroutine_suspended;
            }
            document2 = document;
            String str8 = strText;
            element3 = elementSelectFirst;
            str3 = str8;
            listEmptyList = (List) objAwait3;
            str5 = str3;
            list = arrayList2;
            this.L$0 = null;
            this.L$1 = null;
            this.L$2 = null;
            this.L$3 = null;
            this.label = 4;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(FenrirRealmProvider.this, str5, this.$url, list, false, new C00042(element3, document2, listEmptyList, null), this, 8, null);
            if (objNewStreamResponse$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            return objNewStreamResponse$default;
        }

        /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2$2, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: FenrirRealmProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
        @DebugMetadata(c = "com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2$2", f = "FenrirRealmProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class C00042 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
            final /* synthetic */ Document $document;
            final /* synthetic */ Element $infoDiv;
            final /* synthetic */ List<SearchResponse> $relatedList;
            private /* synthetic */ Object L$0;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C00042(Element element, Document document, List<SearchResponse> list, Continuation<? super C00042> continuation) {
                super(2, continuation);
                this.$infoDiv = element;
                this.$document = document;
                this.$relatedList = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                C00042 c00042 = new C00042(this.$infoDiv, this.$document, this.$relatedList, continuation);
                c00042.L$0 = obj;
                return c00042;
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
                return ((C00042) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) throws Throwable {
                Elements elementsSelect;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                StreamResponse streamResponse = (StreamResponse) this.L$0;
                Element element = this.$infoDiv;
                if (element != null && (elementsSelect = element.select(" > div")) != null) {
                    Element element2 = this.$infoDiv;
                    int i = 0;
                    for (Element element3 : elementsSelect) {
                        int i2 = i + 1;
                        if (i < 0) {
                            CollectionsKt.throwIndexOverflow();
                        }
                        Element element4 = element3;
                        if (i == 1) {
                            StreamResponse streamResponse2 = streamResponse;
                            Element elementSelectFirst = element4.selectFirst("span");
                            MainAPIKt.setStatus(streamResponse2, elementSelectFirst != null ? elementSelectFirst.text() : null);
                        } else if (i == 2) {
                            Element elementSelectFirst2 = element4.selectFirst("a");
                            streamResponse.setAuthor(elementSelectFirst2 != null ? elementSelectFirst2.text() : null);
                        } else if (i == 3) {
                            Elements elementsSelect2 = element2.select("a");
                            Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                            ArrayList arrayList = new ArrayList();
                            Iterator<Element> it = elementsSelect2.iterator();
                            while (it.hasNext()) {
                                String strText = it.next().text();
                                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                                String string = StringsKt.trim((CharSequence) strText).toString();
                                if (string.length() <= 0) {
                                    string = null;
                                }
                                if (string != null) {
                                    arrayList.add(string);
                                }
                            }
                            streamResponse.setTags(arrayList);
                        }
                        i = i2;
                    }
                }
                Element elementSelectFirst3 = this.$document.selectFirst("div.synopsis");
                streamResponse.setSynopsis(elementSelectFirst3 != null ? elementSelectFirst3.text() : null);
                Element elementSelectFirst4 = this.$document.selectFirst("meta[property=og:image]");
                streamResponse.setPosterUrl(elementSelectFirst4 != null ? elementSelectFirst4.attr("content") : null);
                streamResponse.setRelated(this.$relatedList);
                return Unit.INSTANCE;
            }
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) {
        return CoroutineScopeKt.coroutineScope(new AnonymousClass2(str, null), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadReviews(String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) throws Throwable {
        C00621 c00621;
        FenrirRealmProvider fenrirRealmProvider;
        if (continuation instanceof C00621) {
            c00621 = (C00621) continuation;
            if ((c00621.label & Integer.MIN_VALUE) != 0) {
                c00621.label -= Integer.MIN_VALUE;
            } else {
                c00621 = new C00621(continuation);
            }
        } else {
            c00621 = new C00621(continuation);
        }
        Object obj = c00621.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00621.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = this.libraryIdRequired.get(str);
            if (str2 == null) {
                return CollectionsKt.emptyList();
            }
            String str3 = getMainUrl() + "/api/new/v2/comments/series/" + str2 + "?page=" + i + "&sort=latest";
            Requests app = MainActivity.INSTANCE.getApp();
            c00621.L$0 = this;
            c00621.label = 1;
            obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c00621, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            fenrirRealmProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            fenrirRealmProvider = (FenrirRealmProvider) c00621.L$0;
            ResultKt.throwOnFailure(obj);
        }
        List<CommentData> data = ((CommentsResponse) fenrirRealmProvider.getMapper().readValue(((NiceResponse) obj).getText(), CommentsResponse.class)).getData();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(data, 10));
        for (CommentData commentData : data) {
            arrayList.add(new UserReview(commentData.getContent(), null, commentData.getUser().getUsername(), (String) CollectionsKt.firstOrNull(StringsKt.split$default((CharSequence) commentData.getCreatedAt(), new String[]{"T"}, false, 0, 6, (Object) null)), MainAPIKt.fixUrlNull(fenrirRealmProvider, commentData.getUser().getAvatar()), null, null));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00601 c00601;
        if (continuation instanceof C00601) {
            c00601 = (C00601) continuation;
            if ((c00601.label & Integer.MIN_VALUE) != 0) {
                c00601.label -= Integer.MIN_VALUE;
            } else {
                c00601 = new C00601(continuation);
            }
        } else {
            c00601 = new C00601(continuation);
        }
        Object obj = c00601.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00601.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00601.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00601, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        Document document = ((NiceResponse) obj).getDocument();
        document.select("script, style, iframe, svg, noscript").remove();
        Element elementSelectFirst = document.selectFirst("div.reader-area[role=region]");
        if (elementSelectFirst == null && (elementSelectFirst = document.selectFirst("div.main-area div.chapter-view div.content-area")) == null && (elementSelectFirst = document.selectFirst("div.chapter-view")) == null) {
            elementSelectFirst = document.selectFirst(".reader-area");
        }
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select("[aria-hidden=true], [style*=display:none], [style*=clip:rect], [style*=width:1px], [style*=height:1px], .reader-attribution").remove();
        String strHtml = elementSelectFirst.html();
        Intrinsics.checkNotNull(strHtml);
        String strReplace = new Regex("[\u200b-\u200d\ufeff\u200e\u200f\u202a-\u202e\u2060-\u206f]").replace(strHtml, "");
        document.empty();
        return strReplace;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00631 c00631;
        final FenrirRealmProvider fenrirRealmProvider;
        if (continuation instanceof C00631) {
            c00631 = (C00631) continuation;
            if ((c00631.label & Integer.MIN_VALUE) != 0) {
                c00631.label -= Integer.MIN_VALUE;
            } else {
                c00631 = new C00631(continuation);
            }
        } else {
            c00631 = new C00631(continuation);
        }
        Object obj = c00631.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00631.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/api/new/v2/series?page=1&per_page=5&search=" + URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            c00631.L$0 = this;
            c00631.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c00631, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            fenrirRealmProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            fenrirRealmProvider = (FenrirRealmProvider) c00631.L$0;
            ResultKt.throwOnFailure(obj);
        }
        List<Daum> data = ((FenrirMainPageResponse) fenrirRealmProvider.getMapper().readValue(((NiceResponse) obj).getText(), FenrirMainPageResponse.class)).getData();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(data, 10));
        for (final Daum daum : data) {
            arrayList.add(MainAPIKt.newSearchResponse$default(fenrirRealmProvider, daum.getTitle(), fenrirRealmProvider.getMainUrl() + "/series/" + daum.getSlug(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FenrirRealmProvider$search$2$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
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
                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, daum.getCover()));
                }
            }, 4, null));
        }
        return arrayList;
    }

    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\b\u0001\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0002\u0010\u0005J\u000f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\b\u0003\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;", "", "data", "", "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;", "(Ljava/util/List;)V", "getData", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class FenrirMainPageResponse {
        private final List<Daum> data;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ FenrirMainPageResponse copy$default(FenrirMainPageResponse fenrirMainPageResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = fenrirMainPageResponse.data;
            }
            return fenrirMainPageResponse.copy(list);
        }

        public final List<Daum> component1() {
            return this.data;
        }

        public final FenrirMainPageResponse copy(@JsonProperty("data") List<Daum> data) {
            Intrinsics.checkNotNullParameter(data, "data");
            return new FenrirMainPageResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof FenrirMainPageResponse) && Intrinsics.areEqual(this.data, ((FenrirMainPageResponse) other).data);
        }

        public int hashCode() {
            return this.data.hashCode();
        }

        public String toString() {
            return "FenrirMainPageResponse(data=" + this.data + ")";
        }

        public FenrirMainPageResponse(@JsonProperty("data") List<Daum> data) {
            Intrinsics.checkNotNullParameter(data, "data");
            this.data = data;
        }

        public final List<Daum> getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B#\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J'\u0010\u000e\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00032\b\b\u0003\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;", "", "title", "", "slug", "cover", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCover", "()Ljava/lang/String;", "getSlug", "getTitle", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class Daum {
        private final String cover;
        private final String slug;
        private final String title;

        public static /* synthetic */ Daum copy$default(Daum daum, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = daum.title;
            }
            if ((i & 2) != 0) {
                str2 = daum.slug;
            }
            if ((i & 4) != 0) {
                str3 = daum.cover;
            }
            return daum.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getCover() {
            return this.cover;
        }

        public final Daum copy(@JsonProperty("title") String title, @JsonProperty("slug") String slug, @JsonProperty("cover") String cover) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(slug, "slug");
            Intrinsics.checkNotNullParameter(cover, "cover");
            return new Daum(title, slug, cover);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Daum)) {
                return false;
            }
            Daum daum = (Daum) other;
            return Intrinsics.areEqual(this.title, daum.title) && Intrinsics.areEqual(this.slug, daum.slug) && Intrinsics.areEqual(this.cover, daum.cover);
        }

        public int hashCode() {
            return (((this.title.hashCode() * 31) + this.slug.hashCode()) * 31) + this.cover.hashCode();
        }

        public String toString() {
            return "Daum(title=" + this.title + ", slug=" + this.slug + ", cover=" + this.cover + ")";
        }

        public Daum(@JsonProperty("title") String title, @JsonProperty("slug") String slug, @JsonProperty("cover") String cover) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(slug, "slug");
            Intrinsics.checkNotNullParameter(cover, "cover");
            this.title = title;
            this.slug = slug;
            this.cover = cover;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getCover() {
            return this.cover;
        }
    }

    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B9\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0001\u0010\u0006\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0007\u001a\u00020\b¢\u0006\u0002\u0010\tJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\bHÆ\u0003J=\u0010\u0016\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00032\b\b\u0003\u0010\u0006\u001a\u00020\u00032\b\b\u0003\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\r¨\u0006\u001d"}, d2 = {"Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;", "", "slug", "", "name", "title", "updatedAt", "locked", "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;)V", "getLocked", "()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;", "getName", "()Ljava/lang/String;", "getSlug", "getTitle", "getUpdatedAt", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class ChapterInf {
        private final Locked locked;
        private final String name;
        private final String slug;
        private final String title;
        private final String updatedAt;

        public static /* synthetic */ ChapterInf copy$default(ChapterInf chapterInf, String str, String str2, String str3, String str4, Locked locked, int i, Object obj) {
            if ((i & 1) != 0) {
                str = chapterInf.slug;
            }
            if ((i & 2) != 0) {
                str2 = chapterInf.name;
            }
            String str5 = str2;
            if ((i & 4) != 0) {
                str3 = chapterInf.title;
            }
            String str6 = str3;
            if ((i & 8) != 0) {
                str4 = chapterInf.updatedAt;
            }
            String str7 = str4;
            if ((i & 16) != 0) {
                locked = chapterInf.locked;
            }
            return chapterInf.copy(str, str5, str6, str7, locked);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getUpdatedAt() {
            return this.updatedAt;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Locked getLocked() {
            return this.locked;
        }

        public final ChapterInf copy(@JsonProperty("slug") String slug, @JsonProperty("name") String name, @JsonProperty("title") String title, @JsonProperty("updated_at") String updatedAt, @JsonProperty("locked") Locked locked) {
            Intrinsics.checkNotNullParameter(slug, "slug");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(updatedAt, "updatedAt");
            Intrinsics.checkNotNullParameter(locked, "locked");
            return new ChapterInf(slug, name, title, updatedAt, locked);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ChapterInf)) {
                return false;
            }
            ChapterInf chapterInf = (ChapterInf) other;
            return Intrinsics.areEqual(this.slug, chapterInf.slug) && Intrinsics.areEqual(this.name, chapterInf.name) && Intrinsics.areEqual(this.title, chapterInf.title) && Intrinsics.areEqual(this.updatedAt, chapterInf.updatedAt) && Intrinsics.areEqual(this.locked, chapterInf.locked);
        }

        public int hashCode() {
            int iHashCode = ((this.slug.hashCode() * 31) + this.name.hashCode()) * 31;
            String str = this.title;
            return ((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.updatedAt.hashCode()) * 31) + this.locked.hashCode();
        }

        public String toString() {
            return "ChapterInf(slug=" + this.slug + ", name=" + this.name + ", title=" + this.title + ", updatedAt=" + this.updatedAt + ", locked=" + this.locked + ")";
        }

        public ChapterInf(@JsonProperty("slug") String slug, @JsonProperty("name") String name, @JsonProperty("title") String str, @JsonProperty("updated_at") String updatedAt, @JsonProperty("locked") Locked locked) {
            Intrinsics.checkNotNullParameter(slug, "slug");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(updatedAt, "updatedAt");
            Intrinsics.checkNotNullParameter(locked, "locked");
            this.slug = slug;
            this.name = name;
            this.title = str;
            this.updatedAt = updatedAt;
            this.locked = locked;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getName() {
            return this.name;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getUpdatedAt() {
            return this.updatedAt;
        }

        public final Locked getLocked() {
            return this.locked;
        }
    }

    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\b\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\u0003HÖ\u0001J\t\u0010\r\u001a\u00020\u000eHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;", "", "price", "", "(I)V", "getPrice", "()I", "component1", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class Locked {
        private final int price;

        public static /* synthetic */ Locked copy$default(Locked locked, int i, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = locked.price;
            }
            return locked.copy(i);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getPrice() {
            return this.price;
        }

        public final Locked copy(@JsonProperty("price") int price) {
            return new Locked(price);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof Locked) && this.price == ((Locked) other).price;
        }

        public int hashCode() {
            return Integer.hashCode(this.price);
        }

        public String toString() {
            return "Locked(price=" + this.price + ")";
        }

        public Locked(@JsonProperty("price") int i) {
            this.price = i;
        }

        public final int getPrice() {
            return this.price;
        }
    }

    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\b\u0001\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0002\u0010\u0005J\u000f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\b\u0003\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;", "", "data", "", "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;", "(Ljava/util/List;)V", "getData", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class CommentsResponse {
        private final List<CommentData> data;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ CommentsResponse copy$default(CommentsResponse commentsResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = commentsResponse.data;
            }
            return commentsResponse.copy(list);
        }

        public final List<CommentData> component1() {
            return this.data;
        }

        public final CommentsResponse copy(@JsonProperty("data") List<CommentData> data) {
            Intrinsics.checkNotNullParameter(data, "data");
            return new CommentsResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof CommentsResponse) && Intrinsics.areEqual(this.data, ((CommentsResponse) other).data);
        }

        public int hashCode() {
            return this.data.hashCode();
        }

        public String toString() {
            return "CommentsResponse(data=" + this.data + ")";
        }

        public CommentsResponse(@JsonProperty("data") List<CommentData> data) {
            Intrinsics.checkNotNullParameter(data, "data");
            this.data = data;
        }

        public final List<CommentData> getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B#\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0006HÆ\u0003J'\u0010\u0010\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00032\b\b\u0003\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0017"}, d2 = {"Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;", "", "content", "", "createdAt", "user", "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;", "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;)V", "getContent", "()Ljava/lang/String;", "getCreatedAt", "getUser", "()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class CommentData {
        private final String content;
        private final String createdAt;
        private final CommentUser user;

        public static /* synthetic */ CommentData copy$default(CommentData commentData, String str, String str2, CommentUser commentUser, int i, Object obj) {
            if ((i & 1) != 0) {
                str = commentData.content;
            }
            if ((i & 2) != 0) {
                str2 = commentData.createdAt;
            }
            if ((i & 4) != 0) {
                commentUser = commentData.user;
            }
            return commentData.copy(str, str2, commentUser);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getContent() {
            return this.content;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getCreatedAt() {
            return this.createdAt;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final CommentUser getUser() {
            return this.user;
        }

        public final CommentData copy(@JsonProperty("content") String content, @JsonProperty("created_at") String createdAt, @JsonProperty("user") CommentUser user) {
            Intrinsics.checkNotNullParameter(content, "content");
            Intrinsics.checkNotNullParameter(createdAt, "createdAt");
            Intrinsics.checkNotNullParameter(user, "user");
            return new CommentData(content, createdAt, user);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CommentData)) {
                return false;
            }
            CommentData commentData = (CommentData) other;
            return Intrinsics.areEqual(this.content, commentData.content) && Intrinsics.areEqual(this.createdAt, commentData.createdAt) && Intrinsics.areEqual(this.user, commentData.user);
        }

        public int hashCode() {
            return (((this.content.hashCode() * 31) + this.createdAt.hashCode()) * 31) + this.user.hashCode();
        }

        public String toString() {
            return "CommentData(content=" + this.content + ", createdAt=" + this.createdAt + ", user=" + this.user + ")";
        }

        public CommentData(@JsonProperty("content") String content, @JsonProperty("created_at") String createdAt, @JsonProperty("user") CommentUser user) {
            Intrinsics.checkNotNullParameter(content, "content");
            Intrinsics.checkNotNullParameter(createdAt, "createdAt");
            Intrinsics.checkNotNullParameter(user, "user");
            this.content = content;
            this.createdAt = createdAt;
            this.user = user;
        }

        public final String getContent() {
            return this.content;
        }

        public final String getCreatedAt() {
            return this.createdAt;
        }

        public final CommentUser getUser() {
            return this.user;
        }
    }

    /* JADX INFO: compiled from: FenrirRealmProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u001b\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u001f\u0010\u000b\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;", "", "username", "", "avatar", "(Ljava/lang/String;Ljava/lang/String;)V", "getAvatar", "()Ljava/lang/String;", "getUsername", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class CommentUser {
        private final String avatar;
        private final String username;

        public static /* synthetic */ CommentUser copy$default(CommentUser commentUser, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = commentUser.username;
            }
            if ((i & 2) != 0) {
                str2 = commentUser.avatar;
            }
            return commentUser.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUsername() {
            return this.username;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getAvatar() {
            return this.avatar;
        }

        public final CommentUser copy(@JsonProperty("username") String username, @JsonProperty("avatar") String avatar) {
            Intrinsics.checkNotNullParameter(username, "username");
            return new CommentUser(username, avatar);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CommentUser)) {
                return false;
            }
            CommentUser commentUser = (CommentUser) other;
            return Intrinsics.areEqual(this.username, commentUser.username) && Intrinsics.areEqual(this.avatar, commentUser.avatar);
        }

        public int hashCode() {
            int iHashCode = this.username.hashCode() * 31;
            String str = this.avatar;
            return iHashCode + (str == null ? 0 : str.hashCode());
        }

        public String toString() {
            return "CommentUser(username=" + this.username + ", avatar=" + this.avatar + ")";
        }

        public CommentUser(@JsonProperty("username") String username, @JsonProperty("avatar") String str) {
            Intrinsics.checkNotNullParameter(username, "username");
            this.username = username;
            this.avatar = str;
        }

        public final String getUsername() {
            return this.username;
        }

        public final String getAvatar() {
            return this.avatar;
        }
    }
}
