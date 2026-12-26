package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.ChapterData;
import com.lagradost.quicknovel.ErrorLoadingException;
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
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.random.Random;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: PawReadProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u000b\u0018\u0000 92\u00020\u0001:\u00049:;<B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010!\u001a\b\u0012\u0004\u0012\u00020\"0\u00112\u0006\u0010#\u001a\u00020$H\u0002J\u0016\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010(J\u0018\u0010)\u001a\u0004\u0018\u00010\u00052\u0006\u0010'\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010(J4\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020\r2\b\u0010-\u001a\u0004\u0018\u00010\u00052\b\u0010.\u001a\u0004\u0018\u00010\u00052\b\u0010/\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u00100J,\u00101\u001a\b\u0012\u0004\u0012\u0002020\u00112\u0006\u0010'\u001a\u00020\u00052\u0006\u0010,\u001a\u00020\r2\u0006\u00103\u001a\u00020\u0007H\u0096@¢\u0006\u0002\u00104J\u0016\u00105\u001a\b\u0012\u0004\u0012\u00020\"0\u00112\u0006\u00106\u001a\u00020$H\u0002J\u001c\u00107\u001a\b\u0012\u0004\u0012\u00020\"0\u00112\u0006\u00108\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010(R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0014\u0010\n\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0014\u0010\f\u001a\u00020\rX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR&\u0010\u0010\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00120\u0011X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0014\u0010\u0015\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0014\u0010\u0018\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0017R\u001a\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\u001c\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00120\u0011X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0014R\u000e\u0010\u001e\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\u001f\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00120\u0011X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0014¨\u0006="}, d2 = {"Lcom/lagradost/quicknovel/providers/PawReadProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "baseHeaders", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "novelIdRequired", "Ljava/util/concurrent/ConcurrentHashMap;", "orderBys", "getOrderBys", "randomUserAgent", "tags", "getTags", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "dc", "Lorg/jsoup/nodes/Document;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseNovels", "doc", "search", "query", "Companion", "PawReadReviewItem", "PawReadReviewsResponse", "PawReadUser", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class PawReadProvider extends MainAPI {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final List<String> USER_AGENTS = CollectionsKt.listOf((Object[]) new String[]{"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36", "Mozilla/5.0 (Macintosh; Intel Mac OS X 14_4_1) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4.1 Safari/605.1.15", "Mozilla/5.0 (X11; Linux x86_64; rv:125.0) Gecko/20100101 Firefox/125.0", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 Edg/124.0.0.0"});
    private static final Lazy<ObjectMapper> mapper$delegate = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.PawReadProvider$Companion$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final Map<String, String> baseHeaders;
    private final boolean hasMainPage;
    private final boolean hasReviews;
    private final int iconId;
    private final List<Pair<String, String>> mainCategories;
    private final String mainUrl;
    private final String name;
    private final ConcurrentHashMap<String, String> novelIdRequired;
    private final List<Pair<String, String>> orderBys;
    private final String randomUserAgent;
    private final List<Pair<String, String>> tags;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.PawReadProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.PawReadProvider", f = "PawReadProvider.kt", i = {0, 0}, l = {121, 147}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PawReadProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.PawReadProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.PawReadProvider", f = "PawReadProvider.kt", i = {}, l = {209}, m = "loadHtml", n = {}, s = {})
    static final class C01601 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01601(Continuation<? super C01601> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PawReadProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.PawReadProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.PawReadProvider", f = "PawReadProvider.kt", i = {0, 0}, l = {110}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01611 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01611(Continuation<? super C01611> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PawReadProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.PawReadProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.PawReadProvider", f = "PawReadProvider.kt", i = {0}, l = {190}, m = "loadReviews", n = {"this"}, s = {"L$0"})
    static final class C01621 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01621(Continuation<? super C01621> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PawReadProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.PawReadProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.PawReadProvider", f = "PawReadProvider.kt", i = {0}, l = {116}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01631 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01631(Continuation<? super C01631> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PawReadProvider.this.search(null, this);
        }
    }

    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R#\u0010\u0006\u001a\n \b*\u0004\u0018\u00010\u00070\u00078BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000b\u0010\f\u001a\u0004\b\t\u0010\n¨\u0006\r"}, d2 = {"Lcom/lagradost/quicknovel/providers/PawReadProvider$Companion;", "", "()V", "USER_AGENTS", "", "", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ObjectMapper getMapper() {
            return (ObjectMapper) PawReadProvider.mapper$delegate.getValue();
        }
    }

    public PawReadProvider() {
        String str = (String) CollectionsKt.random(USER_AGENTS, Random.INSTANCE);
        this.randomUserAgent = str;
        this.baseHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", str));
        this.name = "PawRead";
        this.mainUrl = "https://pawread.com";
        this.iconId = R.drawable.icon_pawread;
        this.hasMainPage = true;
        this.hasReviews = true;
        this.novelIdRequired = new ConcurrentHashMap<>();
        this.mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "all-"), TuplesKt.to("Completed", "wanjie-"), TuplesKt.to("Ongoing", "lianzai-"), TuplesKt.to("Hiatus", "hiatus-")});
        this.orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Time updated", "update"), TuplesKt.to("Time Posted", "post"), TuplesKt.to("Clicks", "click")});
        this.tags = CollectionsKt.plus((Collection) CollectionsKt.listOf(TuplesKt.to("All", "")), (Iterable) CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Fantasy", "Fantasy"), TuplesKt.to("Action", "Action"), TuplesKt.to("Xuanhuan", "Xuanhuan"), TuplesKt.to("Romance", "Romance"), TuplesKt.to("Comedy", "Comedy"), TuplesKt.to("Mystery", "Mystery"), TuplesKt.to("Mature", "Mature"), TuplesKt.to("Harem", "Harem"), TuplesKt.to("Wuxia", "Wuxia"), TuplesKt.to("Xianxia", "Xianxia"), TuplesKt.to("Tragedy", "Tragedy"), TuplesKt.to("Sci-fi", "Scifi"), TuplesKt.to("Historical", "Historical"), TuplesKt.to("Ecchi", "Ecchi"), TuplesKt.to("Adventure", "Adventure"), TuplesKt.to("Adult", "Adult"), TuplesKt.to("Supernatural", "Supernatural"), TuplesKt.to("Psychological", "Psychological"), TuplesKt.to("Drama", "Drama"), TuplesKt.to("Horror", "Horror"), TuplesKt.to("Josei", "Josei"), TuplesKt.to("Mecha", "Mecha"), TuplesKt.to("Shounen", "Shounen"), TuplesKt.to("Smut", "Smut"), TuplesKt.to("Martial Arts", "MartialArts"), TuplesKt.to("School Life", "SchoolLife"), TuplesKt.to("Slice of Life", "SliceofLife"), TuplesKt.to("Gender Bender", "GenderBender"), TuplesKt.to("Sports", "Sports"), TuplesKt.to("Urban", "Urban"), TuplesKt.to("LitRPG", "LitRPG"), TuplesKt.to("Isekai", "Isekai")}));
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
    public boolean getHasReviews() {
        return this.hasReviews;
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

    private final List<SearchResponse> parseNovels(Document doc) {
        Elements elementsSelect = doc.select(".list-comic-thumbnail, .list-comic, .itemBox");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(".caption > h3 > a, a.txtA, a.title, h3 > a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr = elementSelectFirst.attr("href");
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    String strText = elementSelectFirst.text();
                    Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                    String string = StringsKt.trim((CharSequence) strText).toString();
                    Element elementSelectFirst2 = element.selectFirst(".image-link > img, img");
                    final String strAttr2 = elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, string, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.PawReadProvider$parseNovels$1$1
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr2));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01611 c01611;
        String str4;
        PawReadProvider pawReadProvider;
        String str5 = str3;
        if (continuation instanceof C01611) {
            c01611 = (C01611) continuation;
            if ((c01611.label & Integer.MIN_VALUE) != 0) {
                c01611.label -= Integer.MIN_VALUE;
            } else {
                c01611 = new C01611(continuation);
            }
        } else {
            c01611 = new C01611(continuation);
        }
        Object obj = c01611.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01611.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str6 = str == null ? "all-" : str;
            String str7 = str5;
            if (str7 == null || StringsKt.isBlank(str7) || Intrinsics.areEqual(str5, "All")) {
                str5 = "";
            }
            str4 = getMainUrl() + "/list/" + str6 + str5 + "/" + (str2 == null ? "update" : str2) + "/?page=" + i;
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.baseHeaders;
            c01611.L$0 = this;
            c01611.L$1 = str4;
            c01611.label = 1;
            obj = Requests.get$default(app, str4, map, null, null, null, false, 0, null, 0L, null, false, null, c01611, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            pawReadProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01611.L$1;
            pawReadProvider = (PawReadProvider) c01611.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return new HeadMainPageResponse(str4, pawReadProvider.parseNovels(((NiceResponse) obj).getDocument()));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01631 c01631;
        PawReadProvider pawReadProvider;
        if (continuation instanceof C01631) {
            c01631 = (C01631) continuation;
            if ((c01631.label & Integer.MIN_VALUE) != 0) {
                c01631.label -= Integer.MIN_VALUE;
            } else {
                c01631 = new C01631(continuation);
            }
        } else {
            c01631 = new C01631(continuation);
        }
        Object obj = c01631.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01631.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/search/?keywords=" + URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.baseHeaders;
            c01631.L$0 = this;
            c01631.label = 1;
            obj = Requests.get$default(app, str2, map, null, null, null, false, 0, null, 0L, null, false, null, c01631, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            pawReadProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            pawReadProvider = (PawReadProvider) c01631.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return pawReadProvider.parseNovels(((NiceResponse) obj).getDocument());
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01f5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:0x0107  */
    /* JADX WARN: Code duplicated, block: B:53:0x010f  */
    /* JADX WARN: Code duplicated, block: B:57:0x012e  */
    /* JADX WARN: Code duplicated, block: B:59:0x013d  */
    /* JADX WARN: Code duplicated, block: B:64:0x015a  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:86:0x01ec  */
    /* JADX WARN: Code duplicated, block: B:89:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:93:0x0220 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:94:0x0221 A[PHI: r1
      0x0221: PHI (r1v38 java.lang.Object) = (r1v21 java.lang.Object), (r1v1 java.lang.Object) binds: [B:92:0x021e, B:12:0x002d] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:97:0x0140 A[SYNTHETIC] */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        PawReadProvider pawReadProvider;
        String str2;
        String strText;
        Element elementSelectFirst;
        String strRemoveSuffix;
        ArrayList arrayList;
        ArrayList arrayList2;
        Iterator it;
        Element elementSelectFirst2;
        Iterator it2;
        ChapterData chapterDataNewChapterData$default;
        String strText2;
        String strReplace;
        List<String> groupValues;
        Element elementSelectFirst3;
        String strAttr;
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
        Object objNewStreamResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i != 0) {
            if (i == 1) {
                String str3 = (String) anonymousClass1.L$1;
                PawReadProvider pawReadProvider2 = (PawReadProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str3;
                obj = coroutine_suspended;
                pawReadProvider = pawReadProvider2;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
            return objNewStreamResponse$default;
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        Map<String, String> map = this.baseHeaders;
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
        obj = coroutine_suspended;
        if (obj2 == obj) {
            return obj;
        }
        pawReadProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj2;
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst4 = document.selectFirst("input[name=novel_id]");
        if (elementSelectFirst4 != null && (strAttr = elementSelectFirst4.attr("value")) != null) {
            pawReadProvider.novelIdRequired.put(str2, strAttr);
        }
        Element elementSelectFirst5 = document.selectFirst("#tab1_board");
        Element elementSelectFirst6 = document.selectFirst("div#Cover");
        if (elementSelectFirst6 != null && (elementSelectFirst3 = elementSelectFirst6.selectFirst("img")) != null && (strText = elementSelectFirst3.attr("title")) != null) {
            if (!(!StringsKt.isBlank(strText))) {
                strText = null;
            }
            if (strText == null) {
            }
            String str4 = strText;
            Regex regex = new Regex("'(\\d+)'");
            if (StringsKt.endsWith$default(str2, "/", false, 2, (Object) null)) {
                strRemoveSuffix = StringsKt.removeSuffix(str2, (CharSequence) "/");
            } else {
                strRemoveSuffix = str2;
            }
            Elements elementsSelect = document.select(".item-box");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            arrayList = new ArrayList();
            for (Element element : elementsSelect) {
                if (element.selectFirst("div > svg") == null) {
                    arrayList.add(element);
                }
            }
            arrayList2 = new ArrayList();
            it = arrayList.iterator();
            while (it.hasNext()) {
                Element element2 = (Element) it.next();
                elementSelectFirst2 = element2.selectFirst("div > span.c_title");
                if (elementSelectFirst2 != null || (strText2 = elementSelectFirst2.text()) == null) {
                    it2 = it;
                    chapterDataNewChapterData$default = null;
                } else {
                    Intrinsics.checkNotNull(strText2);
                    String string = StringsKt.trim((CharSequence) strText2).toString();
                    if (string == null) {
                        it2 = it;
                    } else {
                        String strAttr2 = element2.attr("onclick");
                        Intrinsics.checkNotNull(strAttr2);
                        String str5 = strAttr2;
                        it2 = it;
                        MatchResult matchResultFind$default = Regex.find$default(regex, str5, 0, 2, null);
                        if (matchResultFind$default != null && (groupValues = matchResultFind$default.getGroupValues()) != null) {
                            strReplace = groupValues.get(1);
                            if (strReplace == null) {
                            }
                            chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(pawReadProvider, string, strRemoveSuffix + "/" + strReplace + ".html", false, null, 12, null);
                        }
                        strReplace = new Regex("[^0-9]").replace(str5, "");
                        if (strReplace.length() <= 0) {
                            strReplace = null;
                        }
                        if (strReplace != null) {
                            chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(pawReadProvider, string, strRemoveSuffix + "/" + strReplace + ".html", false, null, 12, null);
                        }
                    }
                    chapterDataNewChapterData$default = null;
                }
                if (chapterDataNewChapterData$default != null) {
                    arrayList2.add(chapterDataNewChapterData$default);
                }
                it = it2;
            }
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(document, elementSelectFirst6, elementSelectFirst5, pawReadProvider, null);
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.label = 2;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(pawReadProvider, str4, str2, arrayList2, false, anonymousClass3, anonymousClass1, 8, null);
            if (objNewStreamResponse$default == obj) {
                return obj;
            }
            return objNewStreamResponse$default;
        }
        strText = (elementSelectFirst5 == null || (elementSelectFirst = elementSelectFirst5.selectFirst("div > h1")) == null) ? null : elementSelectFirst.text();
        if (strText == null) {
            Element elementSelectFirst7 = document.selectFirst("h1");
            strText = elementSelectFirst7 != null ? elementSelectFirst7.text() : null;
            if (strText == null) {
                strText = "Untitled";
            }
        }
        String str6 = strText;
        Regex regex2 = new Regex("'(\\d+)'");
        if (StringsKt.endsWith$default(str2, "/", false, 2, (Object) null)) {
            strRemoveSuffix = StringsKt.removeSuffix(str2, (CharSequence) "/");
        } else {
            strRemoveSuffix = str2;
        }
        Elements elementsSelect2 = document.select(".item-box");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        arrayList = new ArrayList();
        while (r10.hasNext()) {
            if (element.selectFirst("div > svg") == null) {
                arrayList.add(element);
            }
        }
        arrayList2 = new ArrayList();
        it = arrayList.iterator();
        while (it.hasNext()) {
            Element element3 = (Element) it.next();
            elementSelectFirst2 = element3.selectFirst("div > span.c_title");
            if (elementSelectFirst2 != null) {
                it2 = it;
                chapterDataNewChapterData$default = null;
            } else {
                it2 = it;
                chapterDataNewChapterData$default = null;
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList2.add(chapterDataNewChapterData$default);
            }
            it = it2;
        }
        AnonymousClass3 anonymousClass4 = new AnonymousClass3(document, elementSelectFirst6, elementSelectFirst5, pawReadProvider, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(pawReadProvider, str6, str2, arrayList2, false, anonymousClass4, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj) {
            return obj;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.PawReadProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.PawReadProvider$load$3", f = "PawReadProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Element $board;
        final /* synthetic */ Element $coverBox;
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ PawReadProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(Document document, Element element, Element element2, PawReadProvider pawReadProvider, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$document = document;
            this.$coverBox = element;
            this.$board = element2;
            this.this$0 = pawReadProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$document, this.$coverBox, this.$board, this.this$0, continuation);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Element next;
            String strText;
            String strAttr;
            List<String> groupValues;
            Element elementSelectFirst;
            String strText2;
            String strText3;
            String strText4;
            Float floatOrNull;
            Element elementSelectFirst2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            Elements elementsSelect = this.$document.select("#views_info > div");
            if (elementsSelect.size() > 1) {
                String strText5 = elementsSelect.get(1).text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                streamResponse.setViews(StringsKt.toIntOrNull(StringsKt.trimEnd((CharSequence) StringsKt.removeSuffix(StringsKt.trim((CharSequence) strText5).toString(), (CharSequence) "Views")).toString()));
            }
            String strText6 = null;
            if (elementsSelect.size() > 3) {
                String strText7 = elementsSelect.get(3).text();
                Intrinsics.checkNotNullExpressionValue(strText7, "text(...)");
                streamResponse.setAuthor(StringsKt.trim((CharSequence) strText7).toString());
            } else {
                Elements elementsSelect2 = this.$document.select("p.txtItme");
                Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                Iterator<Element> it = elementsSelect2.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    strText = next.text();
                    Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                } while (!StringsKt.contains((CharSequence) strText, (CharSequence) "Author", true));
                Element element = next;
                streamResponse.setAuthor(element != null ? element.text() : null);
            }
            Element element2 = this.$coverBox;
            if (element2 == null || (elementSelectFirst2 = element2.selectFirst("img")) == null || (strAttr = elementSelectFirst2.attr("src")) == null) {
                Regex regex = new Regex("image:url\\((.*)\\)");
                Element element3 = this.$board;
                String strAttr2 = (element3 == null || (elementSelectFirst = element3.selectFirst(">.col-md-3>div")) == null) ? null : elementSelectFirst.attr("style");
                if (strAttr2 == null) {
                    strAttr2 = "";
                }
                MatchResult matchResultFind$default = Regex.find$default(regex, strAttr2, 0, 2, null);
                strAttr = (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null) ? null : groupValues.get(1);
            }
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr));
            Elements elementsSelect3 = this.$document.select(".comic-score > span");
            Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
            Element element4 = (Element) CollectionsKt.getOrNull(elementsSelect3, 1);
            streamResponse.setRating((element4 == null || (strText4 = element4.text()) == null || (floatOrNull = StringsKt.toFloatOrNull(strText4)) == null) ? null : Boxing.boxInt(MathKt.roundToInt(((double) floatOrNull.floatValue()) * 200.0d)));
            Element elementSelectFirst3 = this.$document.selectFirst("#scoreCount");
            streamResponse.setPeopleVoted((elementSelectFirst3 == null || (strText3 = elementSelectFirst3.text()) == null) ? null : StringsKt.toIntOrNull(strText3));
            Elements elementsSelect4 = this.$document.select("div.col-md-9 > div.mt20 > a.btn, a.btn-default");
            Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
            Elements elements = elementsSelect4;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
            Iterator<Element> it2 = elements.iterator();
            while (it2.hasNext()) {
                String strText8 = it2.next().text();
                Intrinsics.checkNotNullExpressionValue(strText8, "text(...)");
                arrayList.add(StringsKt.trim((CharSequence) StringsKt.removePrefix(StringsKt.trim((CharSequence) strText8).toString(), (CharSequence) "#")).toString());
            }
            streamResponse.setTags(arrayList);
            Element elementSelectFirst4 = this.$document.selectFirst("#full-des");
            if (elementSelectFirst4 == null || (strText2 = elementSelectFirst4.text()) == null) {
                Element elementSelectFirst5 = this.$document.selectFirst("#simple-des");
                if (elementSelectFirst5 != null) {
                    strText6 = elementSelectFirst5.text();
                }
            } else {
                strText6 = strText2;
            }
            streamResponse.setSynopsis(strText6);
            streamResponse.setRelated(this.this$0.getRelated(this.$document));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<SearchResponse> getRelated(Document dc) {
        Elements elementsSelect = dc.select("div.comic-list > div.list-comic");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h3 > a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst2 = element.selectFirst("h3");
                String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.PawReadProvider$getRelated$1$1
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
                            PawReadProvider pawReadProvider = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(pawReadProvider, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadReviews(String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) throws Throwable {
        C01621 c01621;
        PawReadProvider pawReadProvider;
        String strJoinToString$default;
        String username;
        if (continuation instanceof C01621) {
            c01621 = (C01621) continuation;
            if ((c01621.label & Integer.MIN_VALUE) != 0) {
                c01621.label -= Integer.MIN_VALUE;
            } else {
                c01621 = new C01621(continuation);
            }
        } else {
            c01621 = new C01621(continuation);
        }
        Object obj = c01621.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01621.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = this.novelIdRequired.get(str);
            if (str2 == null) {
                return CollectionsKt.emptyList();
            }
            if (i > 1) {
                return CollectionsKt.emptyList();
            }
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.baseHeaders;
            c01621.L$0 = this;
            c01621.label = 1;
            obj = Requests.get$default(app, "https://api.pawread.com/user/review/list?access-token=undefined&novel_id=" + str2 + "&chapter_id=0", map, null, null, null, false, 0, null, 0L, null, false, null, c01621, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            pawReadProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            pawReadProvider = (PawReadProvider) c01621.L$0;
            ResultKt.throwOnFailure(obj);
        }
        List<PawReadReviewItem> items = ((PawReadReviewsResponse) INSTANCE.getMapper().readValue(((NiceResponse) obj).getText(), PawReadReviewsResponse.class)).getItems();
        if (items == null) {
            return CollectionsKt.emptyList();
        }
        List<PawReadReviewItem> list = items;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (PawReadReviewItem pawReadReviewItem : list) {
            List<String> content = pawReadReviewItem.getContent();
            if (content == null || (strJoinToString$default = CollectionsKt.joinToString$default(content, "\n", null, null, 0, null, null, 62, null)) == null) {
                strJoinToString$default = "";
            }
            String str3 = strJoinToString$default;
            PawReadUser user = pawReadReviewItem.getUser();
            if (user == null || (username = user.getUsername()) == null) {
                username = "Guest";
            }
            String str4 = username;
            String createdAt = pawReadReviewItem.getCreatedAt();
            PawReadProvider pawReadProvider2 = pawReadProvider;
            PawReadUser user2 = pawReadReviewItem.getUser();
            String strFixUrlNull = MainAPIKt.fixUrlNull(pawReadProvider2, user2 != null ? user2.getAvatar() : null);
            Integer rating = pawReadReviewItem.getRating();
            arrayList.add(new UserReview(str3, null, str4, createdAt, strFixUrlNull, rating != null ? Boxing.boxInt(rating.intValue() * 200) : null, null));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01601 c01601;
        if (continuation instanceof C01601) {
            c01601 = (C01601) continuation;
            if ((c01601.label & Integer.MIN_VALUE) != 0) {
                c01601.label -= Integer.MIN_VALUE;
            } else {
                c01601 = new C01601(continuation);
            }
        } else {
            c01601 = new C01601(continuation);
        }
        Object obj = c01601.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01601.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.baseHeaders;
            c01601.label = 1;
            Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, c01601, 4092, null);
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
        Element elementSelectFirst = document.selectFirst("#countdown");
        if (elementSelectFirst != null) {
            throw new ErrorLoadingException("Not released, time until released " + elementSelectFirst.text());
        }
        Element elementSelectFirst2 = document.selectFirst("#chapter_item, div.main");
        if (elementSelectFirst2 == null) {
            return null;
        }
        elementSelectFirst2.select(".google-auto-placed, ins, script, style, div[align=center], .adsbygoogle").remove();
        List listListOf = CollectionsKt.listOf((Object[]) new String[]{"pawread", "tinyurl", "bit.ly"});
        Elements elementsSelect = elementSelectFirst2.select("p, span, div");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        for (Element element : elementsSelect) {
            if (element.children().isEmpty()) {
                String strText = element.text();
                List<String> list = listListOf;
                if (!(list instanceof Collection) || !list.isEmpty()) {
                    for (String str2 : list) {
                        Intrinsics.checkNotNull(strText);
                        if (StringsKt.contains((CharSequence) strText, (CharSequence) str2, true)) {
                            element.remove();
                            break;
                        }
                    }
                }
            }
        }
        return elementSelectFirst2.html();
    }

    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B#\u0012\u0010\b\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\u0002\u0010\u0007J\u0011\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\u000bJ,\u0010\u000f\u001a\u00020\u00002\u0010\b\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0006HÆ\u0001¢\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0006HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\f\u001a\u0004\b\n\u0010\u000b¨\u0006\u0017"}, d2 = {"Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadReviewsResponse;", "", "items", "", "Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadReviewItem;", NotificationCompat.CATEGORY_STATUS, "", "(Ljava/util/List;Ljava/lang/Integer;)V", "getItems", "()Ljava/util/List;", "getStatus", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "component1", "component2", "copy", "(Ljava/util/List;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadReviewsResponse;", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class PawReadReviewsResponse {
        private final List<PawReadReviewItem> items;
        private final Integer status;

        /* JADX WARN: Multi-variable type inference failed */
        public PawReadReviewsResponse() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ PawReadReviewsResponse copy$default(PawReadReviewsResponse pawReadReviewsResponse, List list, Integer num, int i, Object obj) {
            if ((i & 1) != 0) {
                list = pawReadReviewsResponse.items;
            }
            if ((i & 2) != 0) {
                num = pawReadReviewsResponse.status;
            }
            return pawReadReviewsResponse.copy(list, num);
        }

        public final List<PawReadReviewItem> component1() {
            return this.items;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Integer getStatus() {
            return this.status;
        }

        public final PawReadReviewsResponse copy(@JsonProperty("items") List<PawReadReviewItem> items, @JsonProperty(NotificationCompat.CATEGORY_STATUS) Integer status) {
            return new PawReadReviewsResponse(items, status);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PawReadReviewsResponse)) {
                return false;
            }
            PawReadReviewsResponse pawReadReviewsResponse = (PawReadReviewsResponse) other;
            return Intrinsics.areEqual(this.items, pawReadReviewsResponse.items) && Intrinsics.areEqual(this.status, pawReadReviewsResponse.status);
        }

        public int hashCode() {
            List<PawReadReviewItem> list = this.items;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            Integer num = this.status;
            return iHashCode + (num != null ? num.hashCode() : 0);
        }

        public String toString() {
            return "PawReadReviewsResponse(items=" + this.items + ", status=" + this.status + ")";
        }

        public PawReadReviewsResponse(@JsonProperty("items") List<PawReadReviewItem> list, @JsonProperty(NotificationCompat.CATEGORY_STATUS) Integer num) {
            this.items = list;
            this.status = num;
        }

        public /* synthetic */ PawReadReviewsResponse(List list, Integer num, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list, (i & 2) != 0 ? null : num);
        }

        public final List<PawReadReviewItem> getItems() {
            return this.items;
        }

        public final Integer getStatus() {
            return this.status;
        }
    }

    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001B;\u0012\u0010\b\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0004\u0012\n\b\u0003\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\u0002\u0010\nJ\u0011\u0010\u0014\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0004HÆ\u0003J\u0010\u0010\u0017\u001a\u0004\u0018\u00010\tHÆ\u0003¢\u0006\u0002\u0010\u0010JD\u0010\u0018\u001a\u00020\u00002\u0010\b\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00042\n\b\u0003\u0010\b\u001a\u0004\u0018\u00010\tHÆ\u0001¢\u0006\u0002\u0010\u0019J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\tHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0004HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0015\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u000f\u0010\u0010R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006\u001f"}, d2 = {"Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadReviewItem;", "", "content", "", "", "user", "Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadUser;", "createdAt", "rating", "", "(Ljava/util/List;Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadUser;Ljava/lang/String;Ljava/lang/Integer;)V", "getContent", "()Ljava/util/List;", "getCreatedAt", "()Ljava/lang/String;", "getRating", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getUser", "()Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadUser;", "component1", "component2", "component3", "component4", "copy", "(Ljava/util/List;Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadUser;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadReviewItem;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class PawReadReviewItem {
        private final List<String> content;
        private final String createdAt;
        private final Integer rating;
        private final PawReadUser user;

        public PawReadReviewItem() {
            this(null, null, null, null, 15, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ PawReadReviewItem copy$default(PawReadReviewItem pawReadReviewItem, List list, PawReadUser pawReadUser, String str, Integer num, int i, Object obj) {
            if ((i & 1) != 0) {
                list = pawReadReviewItem.content;
            }
            if ((i & 2) != 0) {
                pawReadUser = pawReadReviewItem.user;
            }
            if ((i & 4) != 0) {
                str = pawReadReviewItem.createdAt;
            }
            if ((i & 8) != 0) {
                num = pawReadReviewItem.rating;
            }
            return pawReadReviewItem.copy(list, pawReadUser, str, num);
        }

        public final List<String> component1() {
            return this.content;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final PawReadUser getUser() {
            return this.user;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getCreatedAt() {
            return this.createdAt;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Integer getRating() {
            return this.rating;
        }

        public final PawReadReviewItem copy(@JsonProperty("content") List<String> content, @JsonProperty("user") PawReadUser user, @JsonProperty("created_at") String createdAt, @JsonProperty("rating") Integer rating) {
            return new PawReadReviewItem(content, user, createdAt, rating);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PawReadReviewItem)) {
                return false;
            }
            PawReadReviewItem pawReadReviewItem = (PawReadReviewItem) other;
            return Intrinsics.areEqual(this.content, pawReadReviewItem.content) && Intrinsics.areEqual(this.user, pawReadReviewItem.user) && Intrinsics.areEqual(this.createdAt, pawReadReviewItem.createdAt) && Intrinsics.areEqual(this.rating, pawReadReviewItem.rating);
        }

        public int hashCode() {
            List<String> list = this.content;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            PawReadUser pawReadUser = this.user;
            int iHashCode2 = (iHashCode + (pawReadUser == null ? 0 : pawReadUser.hashCode())) * 31;
            String str = this.createdAt;
            int iHashCode3 = (iHashCode2 + (str == null ? 0 : str.hashCode())) * 31;
            Integer num = this.rating;
            return iHashCode3 + (num != null ? num.hashCode() : 0);
        }

        public String toString() {
            return "PawReadReviewItem(content=" + this.content + ", user=" + this.user + ", createdAt=" + this.createdAt + ", rating=" + this.rating + ")";
        }

        public PawReadReviewItem(@JsonProperty("content") List<String> list, @JsonProperty("user") PawReadUser pawReadUser, @JsonProperty("created_at") String str, @JsonProperty("rating") Integer num) {
            this.content = list;
            this.user = pawReadUser;
            this.createdAt = str;
            this.rating = num;
        }

        public /* synthetic */ PawReadReviewItem(List list, PawReadUser pawReadUser, String str, Integer num, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list, (i & 2) != 0 ? null : pawReadUser, (i & 4) != 0 ? null : str, (i & 8) != 0 ? null : num);
        }

        public final List<String> getContent() {
            return this.content;
        }

        public final PawReadUser getUser() {
            return this.user;
        }

        public final String getCreatedAt() {
            return this.createdAt;
        }

        public final Integer getRating() {
            return this.rating;
        }
    }

    /* JADX INFO: compiled from: PawReadProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/PawReadProvider$PawReadUser;", "", "username", "", "avatar", "(Ljava/lang/String;Ljava/lang/String;)V", "getAvatar", "()Ljava/lang/String;", "getUsername", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class PawReadUser {
        private final String avatar;
        private final String username;

        /* JADX WARN: Multi-variable type inference failed */
        public PawReadUser() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ PawReadUser copy$default(PawReadUser pawReadUser, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = pawReadUser.username;
            }
            if ((i & 2) != 0) {
                str2 = pawReadUser.avatar;
            }
            return pawReadUser.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUsername() {
            return this.username;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getAvatar() {
            return this.avatar;
        }

        public final PawReadUser copy(@JsonProperty("username") String username, @JsonProperty("avatar") String avatar) {
            return new PawReadUser(username, avatar);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PawReadUser)) {
                return false;
            }
            PawReadUser pawReadUser = (PawReadUser) other;
            return Intrinsics.areEqual(this.username, pawReadUser.username) && Intrinsics.areEqual(this.avatar, pawReadUser.avatar);
        }

        public int hashCode() {
            String str = this.username;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.avatar;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "PawReadUser(username=" + this.username + ", avatar=" + this.avatar + ")";
        }

        public PawReadUser(@JsonProperty("username") String str, @JsonProperty("avatar") String str2) {
            this.username = str;
            this.avatar = str2;
        }

        public /* synthetic */ PawReadUser(String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2);
        }

        public final String getUsername() {
            return this.username;
        }

        public final String getAvatar() {
            return this.avatar;
        }
    }
}
