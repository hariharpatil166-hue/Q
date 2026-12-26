package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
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
import com.lagradost.quicknovel.ReleaseStatus;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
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
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: AsianNovelProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u0018\u00002\u00020\u0001:\u000223B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010 \u001a\u0004\u0018\u00010!2\u0006\u0010\"\u001a\u00020\u0006H\u0096@¢\u0006\u0002\u0010#J\u0018\u0010$\u001a\u0004\u0018\u00010\u00062\u0006\u0010\"\u001a\u00020\u0006H\u0096@¢\u0006\u0002\u0010#J4\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u00072\b\u0010(\u001a\u0004\u0018\u00010\u00062\b\u0010)\u001a\u0004\u0018\u00010\u00062\b\u0010*\u001a\u0004\u0018\u00010\u0006H\u0096@¢\u0006\u0002\u0010+J\u0016\u0010,\u001a\b\u0012\u0004\u0012\u00020-0\u00042\u0006\u0010.\u001a\u00020/H\u0002J\u001e\u00100\u001a\n\u0012\u0004\u0012\u00020-\u0018\u00010\u00042\u0006\u00101\u001a\u00020\u0006H\u0096@¢\u0006\u0002\u0010#R \u0010\u0003\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\u00020\tX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0014\u0010\f\u001a\u00020\u0007X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0006X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R#\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u00138BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0017\u0010\u0018\u001a\u0004\b\u0015\u0010\u0016R\u0014\u0010\u0019\u001a\u00020\u0006X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0011R&\u0010\u001b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00050\u0004X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001dR&\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00050\u0004X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u001d¨\u00064"}, d2 = {"Lcom/lagradost/quicknovel/providers/AsianNovelProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "genreList", "", "Lkotlin/Pair;", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "orderBys", "getOrderBys", "()Ljava/util/List;", "tags", "getTags", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseSearchResults", "Lcom/lagradost/quicknovel/SearchResponse;", "document", "Lorg/jsoup/nodes/Document;", "search", "query", "SchemaAuthor", "SchemaBook", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class AsianNovelProvider extends MainAPI {
    private final List<Pair<String, Integer>> genreList;
    private final List<Pair<String, String>> tags;
    private final String name = "AsianNovel";
    private final String mainUrl = "https://www.asianovel.net";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_asiannovel;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.AsianNovelProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Updated", "modified"), TuplesKt.to("Published", "date"), TuplesKt.to("Title", "title"), TuplesKt.to("Comments", "comment_count")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AsianNovelProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: AsianNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AsianNovelProvider", f = "AsianNovelProvider.kt", i = {0, 0}, l = {102, 165}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return AsianNovelProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AsianNovelProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AsianNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AsianNovelProvider", f = "AsianNovelProvider.kt", i = {}, l = {175}, m = "loadHtml", n = {}, s = {})
    static final class C00401 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00401(Continuation<? super C00401> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AsianNovelProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AsianNovelProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AsianNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AsianNovelProvider", f = "AsianNovelProvider.kt", i = {0, 0}, l = {79}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00411 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00411(Continuation<? super C00411> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AsianNovelProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AsianNovelProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AsianNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AsianNovelProvider", f = "AsianNovelProvider.kt", i = {0}, l = {86}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00421 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00421(Continuation<? super C00421> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AsianNovelProvider.this.search(null, this);
        }
    }

    public AsianNovelProvider() {
        List<Pair<String, Integer>> listListOf = CollectionsKt.listOf((Object[]) new Pair[]{new Pair("Action", 7), new Pair("Adult", 13), new Pair("Adventure", 16), new Pair("BL", 34), new Pair("Comedy", 9), new Pair("Drama", 11), new Pair("Ecchi", 30), new Pair("Fantasy", 6), new Pair("Gender Bender", 20), new Pair("GL&Lesbian", 35), new Pair("Harem", 19), new Pair("Historical", 17), new Pair("Horror", 21), new Pair("Josei", 31), new Pair("Martial Arts", 33), new Pair("Mature", 32), new Pair("Mecha", 22), new Pair("Mystery", 18), new Pair("Psychological", 23), new Pair("Romance", 8), new Pair("School Life", 24), new Pair("Sci-fi", 25), new Pair("Seinen", 804), new Pair("Shoujo Ai", 806), new Pair("Shounen", 809), new Pair("Shounen Ai", 810), new Pair("Slice of Life", 26), new Pair("Smut", 27), new Pair("Sports", 28), new Pair("Supernatural", 14), new Pair("Tragedy", 29), new Pair("Wuxia", 12), new Pair("Xianxia", 10), new Pair("Xuanhuan", 15), new Pair("Yaoi", 807), new Pair("Yuri", 808)});
        this.genreList = listListOf;
        List listListOf2 = CollectionsKt.listOf(TuplesKt.to("All", ""));
        List<Pair<String, Integer>> list = listListOf;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            Pair pair = (Pair) it.next();
            arrayList.add(TuplesKt.to(pair.getFirst(), String.valueOf(((Number) pair.getSecond()).intValue())));
        }
        this.tags = CollectionsKt.plus((Collection) listListOf2, (Iterable) arrayList);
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

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00411 c00411;
        String str4;
        AsianNovelProvider asianNovelProvider;
        if (continuation instanceof C00411) {
            c00411 = (C00411) continuation;
            if ((c00411.label & Integer.MIN_VALUE) != 0) {
                c00411.label -= Integer.MIN_VALUE;
            } else {
                c00411 = new C00411(continuation);
            }
        } else {
            c00411 = new C00411(continuation);
        }
        Object obj = c00411.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00411.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = i > 1 ? "page/" + i + "/" : "";
            String str6 = str3;
            if (str6 == null || StringsKt.isBlank(str6) || Intrinsics.areEqual(str3, "All")) {
                str4 = getMainUrl() + "/" + str5 + "?s=&post_type=fcn_story&orderby=" + (str2 != null ? str2 : "modified") + "&order=desc";
            } else {
                str4 = getMainUrl() + "/" + str5 + "?s=&post_type=fcn_story&genres=" + str3 + "&orderby=" + (str2 != null ? str2 : "modified") + "&order=desc";
            }
            Requests app = MainActivity.INSTANCE.getApp();
            c00411.L$0 = this;
            c00411.L$1 = str4;
            c00411.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00411, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            asianNovelProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00411.L$1;
            asianNovelProvider = (AsianNovelProvider) c00411.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return new HeadMainPageResponse(str4, asianNovelProvider.parseSearchResults(((NiceResponse) obj).getDocument()));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00421 c00421;
        AsianNovelProvider asianNovelProvider;
        if (continuation instanceof C00421) {
            c00421 = (C00421) continuation;
            if ((c00421.label & Integer.MIN_VALUE) != 0) {
                c00421.label -= Integer.MIN_VALUE;
            } else {
                c00421 = new C00421(continuation);
            }
        } else {
            c00421 = new C00421(continuation);
        }
        Object obj = c00421.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00421.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/?s=" + URLEncoder.encode(str, "UTF-8") + "&post_type=fcn_story";
            Requests app = MainActivity.INSTANCE.getApp();
            c00421.L$0 = this;
            c00421.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c00421, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            asianNovelProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            asianNovelProvider = (AsianNovelProvider) c00421.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return asianNovelProvider.parseSearchResults(((NiceResponse) obj).getDocument());
    }

    private final List<SearchResponse> parseSearchResults(Document document) {
        Elements elementsSelect = document.select(".card__body");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(".card__title a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr = elementSelectFirst.attr("href");
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    Element elementSelectFirst2 = element.selectFirst(".card__image img");
                    final String strAbsUrl = elementSelectFirst2 != null ? elementSelectFirst2.absUrl("src") : null;
                    AsianNovelProvider asianNovelProvider = this;
                    String strText = elementSelectFirst.text();
                    Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(asianNovelProvider, StringsKt.trim((CharSequence) strText).toString(), MainAPIKt.fixUrl(asianNovelProvider, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.AsianNovelProvider$parseSearchResults$1$1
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAbsUrl));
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

    /* JADX WARN: Code duplicated, block: B:109:0x0292  */
    /* JADX WARN: Code duplicated, block: B:132:0x032c  */
    /* JADX WARN: Code duplicated, block: B:166:0x0295 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r14v18, types: [T, java.util.List] */
    /* JADX WARN: Type inference failed for: r14v9, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v3, types: [T, java.util.List] */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        AsianNovelProvider asianNovelProvider;
        String str2;
        String name;
        String str3;
        String str4;
        Object obj2;
        int i;
        List listReversed;
        String str5;
        ReleaseStatus releaseStatus;
        String strText;
        AnonymousClass1 anonymousClass2;
        Iterator<Element> it;
        String str6;
        ChapterData chapterDataNewChapterData$default;
        String strAttr;
        String strText2;
        String strText3;
        String strText4;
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
        int i2 = anonymousClass1.label;
        if (i2 != 0) {
            if (i2 == 1) {
                String str7 = (String) anonymousClass1.L$1;
                AsianNovelProvider asianNovelProvider2 = (AsianNovelProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str7;
                obj = coroutine_suspended;
                asianNovelProvider = asianNovelProvider2;
            } else {
                if (i2 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        Object obj3 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj = coroutine_suspended;
        if (obj3 == obj) {
            return obj;
        }
        asianNovelProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj3;
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Ref.ObjectRef objectRef = new Ref.ObjectRef();
        Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
        Ref.ObjectRef objectRef3 = new Ref.ObjectRef();
        Ref.ObjectRef objectRef4 = new Ref.ObjectRef();
        objectRef4.element = CollectionsKt.emptyList();
        Element elementSelectFirst = document.selectFirst("script[type=application/ld+json]:contains(Book)");
        String strData = elementSelectFirst != null ? elementSelectFirst.data() : null;
        if (strData == null) {
            name = "";
        } else {
            try {
                SchemaBook schemaBook = (SchemaBook) asianNovelProvider.getMapper().readValue(strData, SchemaBook.class);
                name = schemaBook.getName();
                if (name == null) {
                    name = "";
                }
                try {
                    List<String> image = schemaBook.getImage();
                    objectRef.element = image != null ? (String) CollectionsKt.firstOrNull((List) image) : 0;
                    SchemaAuthor author = schemaBook.getAuthor();
                    objectRef2.element = author != null ? author.getName() : 0;
                    objectRef3.element = schemaBook.getDescription();
                    List<String> genre = schemaBook.getGenre();
                    T tEmptyList = genre;
                    if (genre == null) {
                        tEmptyList = CollectionsKt.emptyList();
                    }
                    objectRef4.element = tEmptyList;
                } catch (Exception unused) {
                }
            } catch (Exception unused2) {
                name = "";
            }
        }
        if (name.length() == 0) {
            Element elementSelectFirst2 = document.selectFirst("h1.story__identity-title");
            if (elementSelectFirst2 == null || (strText4 = elementSelectFirst2.text()) == null || (strAttr = StringsKt.trim((CharSequence) strText4).toString()) == null) {
                Element elementSelectFirst3 = document.selectFirst("meta[property=og:title]");
                strAttr = elementSelectFirst3 != null ? elementSelectFirst3.attr("content") : null;
                if (strAttr == null) {
                    strAttr = "Unknown";
                }
            }
            Element elementSelectFirst4 = document.selectFirst(".story__thumbnail img");
            objectRef.element = elementSelectFirst4 != null ? elementSelectFirst4.absUrl("src") : 0;
            Element elementSelectFirst5 = document.selectFirst(".story__identity-meta .author");
            objectRef2.element = (elementSelectFirst5 == null || (strText3 = elementSelectFirst5.text()) == null) ? 0 : StringsKt.trim((CharSequence) strText3).toString();
            Element elementSelectFirst6 = document.selectFirst(".story__summary p");
            objectRef3.element = (elementSelectFirst6 == null || (strText2 = elementSelectFirst6.text()) == null) ? 0 : StringsKt.trim((CharSequence) strText2).toString();
            Elements elementsSelect = document.select(".story__taxonomies .tag-pill");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            Elements elements = elementsSelect;
            str3 = strAttr;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
            Iterator<Element> it2 = elements.iterator();
            while (it2.hasNext()) {
                String strText5 = it2.next().text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                arrayList.add(StringsKt.trim((CharSequence) strText5).toString());
            }
            objectRef4.element = arrayList;
        } else {
            str3 = name;
        }
        ArrayList arrayList2 = new ArrayList();
        Element elementSelectFirst7 = document.selectFirst("script[type=application/ld+json]:contains(ItemList)");
        String strData2 = elementSelectFirst7 != null ? elementSelectFirst7.data() : null;
        if (strData2 != null) {
            try {
                str4 = "";
                obj2 = obj;
                i = 2;
                try {
                    Iterator it3 = Regex.findAll$default(new Regex("\"url\":\\s*\"([^\"]+/chapter/[^\"]+)\""), strData2, 0, 2, null).iterator();
                    while (it3.hasNext()) {
                        try {
                            String str8 = (String) CollectionsKt.getOrNull(((MatchResult) it3.next()).getGroupValues(), 1);
                            if (str8 != null) {
                                arrayList2.add(str8);
                            }
                        } catch (Exception unused3) {
                        }
                    }
                } catch (Exception unused4) {
                }
            } catch (Exception unused5) {
                str4 = "";
                obj2 = obj;
                i = 2;
            }
        } else {
            str4 = "";
            obj2 = obj;
            i = 2;
        }
        Elements elementsSelect2 = document.select(".chapter-group__list-item a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        ArrayList arrayList3 = new ArrayList();
        Iterator<Element> it4 = elementsSelect2.iterator();
        while (it4.hasNext()) {
            Element next = it4.next();
            String strAttr2 = next.attr("href");
            Intrinsics.checkNotNull(strAttr2);
            String str9 = strAttr2;
            if (StringsKt.isBlank(str9)) {
                anonymousClass2 = anonymousClass1;
                it = it4;
                str6 = str2;
            } else {
                it = it4;
                anonymousClass2 = anonymousClass1;
                str6 = str2;
                if (StringsKt.contains$default((CharSequence) str9, (CharSequence) "/chapter/", false, i, (Object) null)) {
                    AsianNovelProvider asianNovelProvider3 = asianNovelProvider;
                    String strText6 = next.text();
                    Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(asianNovelProvider3, StringsKt.trim((CharSequence) strText6).toString(), MainAPIKt.fixUrl(asianNovelProvider3, strAttr2), false, null, 12, null);
                }
                if (chapterDataNewChapterData$default != null) {
                    arrayList3.add(chapterDataNewChapterData$default);
                }
                str2 = str6;
                it4 = it;
                anonymousClass1 = anonymousClass2;
            }
            chapterDataNewChapterData$default = null;
            if (chapterDataNewChapterData$default != null) {
                arrayList3.add(chapterDataNewChapterData$default);
            }
            str2 = str6;
            it4 = it;
            anonymousClass1 = anonymousClass2;
        }
        AnonymousClass1 anonymousClass3 = anonymousClass1;
        String str10 = str2;
        ArrayList arrayList4 = arrayList3;
        if (arrayList4.isEmpty() && (!arrayList2.isEmpty())) {
            ArrayList arrayList5 = arrayList2;
            ArrayList arrayList6 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList5, 10));
            int i3 = 0;
            for (Object obj4 : arrayList5) {
                int i4 = i3 + 1;
                if (i3 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                AsianNovelProvider asianNovelProvider4 = asianNovelProvider;
                arrayList6.add(MainAPIKt.newChapterData$default(asianNovelProvider4, "Chapter " + i4, MainAPIKt.fixUrl(asianNovelProvider4, (String) obj4), false, null, 12, null));
                i3 = i4;
            }
            listReversed = arrayList6;
        } else {
            listReversed = CollectionsKt.reversed(arrayList4);
        }
        Element elementSelectFirst8 = document.selectFirst(".story__meta .story__status");
        if (elementSelectFirst8 == null || (strText = elementSelectFirst8.text()) == null) {
            str5 = str4;
        } else {
            String lowerCase = strText.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (lowerCase == null) {
                str5 = str4;
            } else {
                str5 = lowerCase;
            }
        }
        String str11 = str5;
        if (StringsKt.contains$default((CharSequence) str11, (CharSequence) "ongoing", false, i, (Object) null)) {
            releaseStatus = ReleaseStatus.Ongoing;
        } else if (StringsKt.contains$default((CharSequence) str11, (CharSequence) "completed", false, i, (Object) null)) {
            releaseStatus = ReleaseStatus.Completed;
        } else {
            releaseStatus = StringsKt.contains$default((CharSequence) str11, (CharSequence) "hiatus", false, i, (Object) null) ? ReleaseStatus.Paused : ReleaseStatus.Ongoing;
        }
        AnonymousClass4 anonymousClass4 = asianNovelProvider.new AnonymousClass4(objectRef, objectRef2, objectRef3, objectRef4, releaseStatus, null);
        anonymousClass3.L$0 = null;
        anonymousClass3.L$1 = null;
        anonymousClass3.label = i;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(asianNovelProvider, str3, str10, listReversed, false, anonymousClass4, anonymousClass3, 8, null);
        Object obj5 = obj2;
        return objNewStreamResponse$default == obj5 ? obj5 : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AsianNovelProvider$load$4, reason: invalid class name */
    /* JADX INFO: compiled from: AsianNovelProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AsianNovelProvider$load$4", f = "AsianNovelProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Ref.ObjectRef<String> $author;
        final /* synthetic */ Ref.ObjectRef<String> $cover;
        final /* synthetic */ Ref.ObjectRef<List<String>> $genres;
        final /* synthetic */ ReleaseStatus $releaseStatus;
        final /* synthetic */ Ref.ObjectRef<String> $synopsis;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(Ref.ObjectRef<String> objectRef, Ref.ObjectRef<String> objectRef2, Ref.ObjectRef<String> objectRef3, Ref.ObjectRef<List<String>> objectRef4, ReleaseStatus releaseStatus, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$cover = objectRef;
            this.$author = objectRef2;
            this.$synopsis = objectRef3;
            this.$genres = objectRef4;
            this.$releaseStatus = releaseStatus;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = AsianNovelProvider.this.new AnonymousClass4(this.$cover, this.$author, this.$synopsis, this.$genres, this.$releaseStatus, continuation);
            anonymousClass4.L$0 = obj;
            return anonymousClass4;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass4) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(AsianNovelProvider.this, this.$cover.element));
            streamResponse.setAuthor(this.$author.element);
            streamResponse.setSynopsis(this.$synopsis.element);
            streamResponse.setTags(this.$genres.element);
            streamResponse.setStatus(this.$releaseStatus);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00401 c00401;
        String strTagName;
        String string;
        if (continuation instanceof C00401) {
            c00401 = (C00401) continuation;
            if ((c00401.label & Integer.MIN_VALUE) != 0) {
                c00401.label -= Integer.MIN_VALUE;
            } else {
                c00401 = new C00401(continuation);
            }
        } else {
            c00401 = new C00401(continuation);
        }
        Object obj = c00401.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00401.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00401.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00401, 4094, null);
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
        Document document = Jsoup.parse(((NiceResponse) obj).getText());
        StringBuilder sb = new StringBuilder();
        Element elementSelectFirst = document.selectFirst("#chapter-content, .chapter__content");
        if (elementSelectFirst != null) {
            Element elementSelectFirst2 = elementSelectFirst.selectFirst(".resize-font, .chapter-formatting");
            if (elementSelectFirst2 != null) {
                Intrinsics.checkNotNull(elementSelectFirst2);
                elementSelectFirst = elementSelectFirst2;
            }
            Elements elementsChildren = elementSelectFirst.children();
            Intrinsics.checkNotNullExpressionValue(elementsChildren, "children(...)");
            for (Element element : elementsChildren) {
                if (!element.hasClass("adsbygoogle")) {
                    String strAttr = element.attr("id");
                    Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                    if (!StringsKt.contains((CharSequence) strAttr, (CharSequence) "ad", true) && !Intrinsics.areEqual(element.tagName(), "script") && !Intrinsics.areEqual(element.tagName(), "ins") && (strTagName = element.tagName()) != null) {
                        int iHashCode = strTagName.hashCode();
                        if (iHashCode != 112) {
                            if (iHashCode != 104387) {
                                switch (iHashCode) {
                                    case 3273:
                                        if (strTagName.equals("h1")) {
                                        }
                                        break;
                                    case 3274:
                                        if (strTagName.equals("h2")) {
                                        }
                                        break;
                                    case 3275:
                                        if (strTagName.equals("h3")) {
                                        }
                                        break;
                                    default:
                                        continue;
                                }
                                sb.append("<h3>" + element.text() + "</h3>\n");
                            } else if (strTagName.equals("img")) {
                                String strAbsUrl = element.absUrl("src");
                                Intrinsics.checkNotNull(strAbsUrl);
                                if (strAbsUrl.length() > 0) {
                                    sb.append("<img src=\"" + strAbsUrl + "\">\n");
                                }
                            }
                        } else if (strTagName.equals("p")) {
                            String strText = element.text();
                            if (strText != null) {
                                Intrinsics.checkNotNull(strText);
                                string = StringsKt.trim((CharSequence) strText).toString();
                            } else {
                                string = null;
                            }
                            String str2 = string;
                            if (str2 != null && str2.length() != 0) {
                                sb.append("<p>" + string + "</p>\n");
                            }
                        }
                    }
                }
            }
        }
        String string2 = sb.toString();
        Intrinsics.checkNotNull(string2);
        if (string2.length() > 0) {
            return string2;
        }
        return null;
    }

    /* JADX INFO: compiled from: AsianNovelProvider.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001BK\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0010\b\u0002\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\b\u0012\u0010\b\u0002\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\b¢\u0006\u0002\u0010\nJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u0011\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\bHÆ\u0003J\u0011\u0010\u0017\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\bHÆ\u0003JQ\u0010\u0018\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0010\b\u0002\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\b2\u0010\b\u0002\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\bHÆ\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0019\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\b¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0019\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000e¨\u0006\u001f"}, d2 = {"Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;", "", "name", "", "description", "author", "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;", "image", "", "genre", "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/util/List;Ljava/util/List;)V", "getAuthor", "()Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;", "getDescription", "()Ljava/lang/String;", "getGenre", "()Ljava/util/List;", "getImage", "getName", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class SchemaBook {
        private final SchemaAuthor author;
        private final String description;
        private final List<String> genre;
        private final List<String> image;
        private final String name;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ SchemaBook copy$default(SchemaBook schemaBook, String str, String str2, SchemaAuthor schemaAuthor, List list, List list2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = schemaBook.name;
            }
            if ((i & 2) != 0) {
                str2 = schemaBook.description;
            }
            String str3 = str2;
            if ((i & 4) != 0) {
                schemaAuthor = schemaBook.author;
            }
            SchemaAuthor schemaAuthor2 = schemaAuthor;
            if ((i & 8) != 0) {
                list = schemaBook.image;
            }
            List list3 = list;
            if ((i & 16) != 0) {
                list2 = schemaBook.genre;
            }
            return schemaBook.copy(str, str3, schemaAuthor2, list3, list2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final SchemaAuthor getAuthor() {
            return this.author;
        }

        public final List<String> component4() {
            return this.image;
        }

        public final List<String> component5() {
            return this.genre;
        }

        public final SchemaBook copy(String name, String description, SchemaAuthor author, List<String> image, List<String> genre) {
            return new SchemaBook(name, description, author, image, genre);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SchemaBook)) {
                return false;
            }
            SchemaBook schemaBook = (SchemaBook) other;
            return Intrinsics.areEqual(this.name, schemaBook.name) && Intrinsics.areEqual(this.description, schemaBook.description) && Intrinsics.areEqual(this.author, schemaBook.author) && Intrinsics.areEqual(this.image, schemaBook.image) && Intrinsics.areEqual(this.genre, schemaBook.genre);
        }

        public int hashCode() {
            String str = this.name;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.description;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            SchemaAuthor schemaAuthor = this.author;
            int iHashCode3 = (iHashCode2 + (schemaAuthor == null ? 0 : schemaAuthor.hashCode())) * 31;
            List<String> list = this.image;
            int iHashCode4 = (iHashCode3 + (list == null ? 0 : list.hashCode())) * 31;
            List<String> list2 = this.genre;
            return iHashCode4 + (list2 != null ? list2.hashCode() : 0);
        }

        public String toString() {
            return "SchemaBook(name=" + this.name + ", description=" + this.description + ", author=" + this.author + ", image=" + this.image + ", genre=" + this.genre + ")";
        }

        public SchemaBook(String str, String str2, SchemaAuthor schemaAuthor, List<String> list, List<String> list2) {
            this.name = str;
            this.description = str2;
            this.author = schemaAuthor;
            this.image = list;
            this.genre = list2;
        }

        public /* synthetic */ SchemaBook(String str, String str2, SchemaAuthor schemaAuthor, List list, List list2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : schemaAuthor, (i & 8) != 0 ? null : list, (i & 16) != 0 ? null : list2);
        }

        public final String getName() {
            return this.name;
        }

        public final String getDescription() {
            return this.description;
        }

        public final SchemaAuthor getAuthor() {
            return this.author;
        }

        public final List<String> getImage() {
            return this.image;
        }

        public final List<String> getGenre() {
            return this.genre;
        }
    }

    /* JADX INFO: compiled from: AsianNovelProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;", "", "name", "", "(Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class SchemaAuthor {
        private final String name;

        public static /* synthetic */ SchemaAuthor copy$default(SchemaAuthor schemaAuthor, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = schemaAuthor.name;
            }
            return schemaAuthor.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        public final SchemaAuthor copy(String name) {
            return new SchemaAuthor(name);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof SchemaAuthor) && Intrinsics.areEqual(this.name, ((SchemaAuthor) other).name);
        }

        public int hashCode() {
            String str = this.name;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "SchemaAuthor(name=" + this.name + ")";
        }

        public SchemaAuthor(String str) {
            this.name = str;
        }

        public final String getName() {
            return this.name;
        }
    }
}
