package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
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
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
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
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: FuckNovelPiaProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\u0018\u00002\u00020\u0001:\u000245B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010!\u001a\u00020\u00042\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020\bH\u0002J\u0018\u0010%\u001a\u0004\u0018\u00010&2\u0006\u0010'\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010(J\u0018\u0010)\u001a\u0004\u0018\u00010\u000e2\u0006\u0010'\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010(J4\u0010*\u001a\u00020+2\u0006\u0010$\u001a\u00020\b2\b\u0010,\u001a\u0004\u0018\u00010\u000e2\b\u0010-\u001a\u0004\u0018\u00010\u000e2\b\u0010.\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u0010/J\u0016\u00100\u001a\b\u0012\u0004\u0012\u0002010\f2\u0006\u0010\"\u001a\u00020#H\u0002J\u001c\u00102\u001a\b\u0012\u0004\u0012\u0002010\f2\u0006\u00103\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010(R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R#\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u00158BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0019\u0010\u001a\u001a\u0004\b\u0017\u0010\u0018R\u0014\u0010\u001b\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0013R&\u0010\u001d\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0010R&\u0010\u001f\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0010¨\u00066"}, d2 = {"Lcom/lagradost/quicknovel/providers/FuckNovelPiaProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "orderBys", "getOrderBys", "tags", "getTags", "hasRequestedPage", "doc", "Lorg/jsoup/nodes/Document;", "page", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseNovelsList", "Lcom/lagradost/quicknovel/SearchResponse;", "search", "query", "LdAuthor", "LdNovel", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class FuckNovelPiaProvider extends MainAPI {
    private final String name = "FuckNovelPia";
    private final String mainUrl = "https://fucknovelpia.com";
    private final int iconId = R.drawable.icon_fucknovelpia;
    private final boolean hasMainPage = true;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.FuckNovelPiaProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Completed", "completed"), TuplesKt.to("Ongoing", "ongoing"), TuplesKt.to("Hiatus", "hiatus"), TuplesKt.to("Dropped", "dropped")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Newest", "newest"), TuplesKt.to("Popular", "popular"), TuplesKt.to("Oldest", "oldest"), TuplesKt.to("Title A-Z", "title"), TuplesKt.to("Year desc", "year_desc"), TuplesKt.to("Year asc", "year_asc")});
    private final List<Pair<String, String>> tags = CollectionsKt.plus((Collection) CollectionsKt.listOf(TuplesKt.to("All", "")), (Iterable) CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Academy", "1"), TuplesKt.to("Action", "2"), TuplesKt.to("Adventure", "3"), TuplesKt.to("Fantasy", "4"), TuplesKt.to("Horror", "5"), TuplesKt.to("Mystery", "6"), TuplesKt.to("Romance", "7"), TuplesKt.to("School", "8"), TuplesKt.to("Martial", "9"), TuplesKt.to("Smut", "10"), TuplesKt.to("Adult", "11"), TuplesKt.to("Harem", "12"), TuplesKt.to("Historical", "13"), TuplesKt.to("Sci-Fi", "14"), TuplesKt.to("Slice of Life", "15"), TuplesKt.to("Sports", "16"), TuplesKt.to("Uncategorized", "17")}));

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FuckNovelPiaProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: FuckNovelPiaProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FuckNovelPiaProvider", f = "FuckNovelPiaProvider.kt", i = {0, 0}, l = {118, 168}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return FuckNovelPiaProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FuckNovelPiaProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FuckNovelPiaProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FuckNovelPiaProvider", f = "FuckNovelPiaProvider.kt", i = {}, l = {178}, m = "loadHtml", n = {}, s = {})
    static final class C00701 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00701(Continuation<? super C00701> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FuckNovelPiaProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FuckNovelPiaProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FuckNovelPiaProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FuckNovelPiaProvider", f = "FuckNovelPiaProvider.kt", i = {0, 0, 0}, l = {91}, m = "loadMainPage", n = {"this", "url", "page"}, s = {"L$0", "L$1", "I$0"})
    static final class C00711 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00711(Continuation<? super C00711> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FuckNovelPiaProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FuckNovelPiaProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FuckNovelPiaProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FuckNovelPiaProvider", f = "FuckNovelPiaProvider.kt", i = {0}, l = {HttpStatusCodesKt.HTTP_SWITCHING_PROTOCOLS}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00721 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00721(Continuation<? super C00721> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FuckNovelPiaProvider.this.search(null, this);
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

    private final ObjectMapper getMapper() {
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

    private final boolean hasRequestedPage(Document doc, int page) {
        String strText;
        String string;
        Integer intOrNull;
        if (page <= 1) {
            return true;
        }
        Element elementSelectFirst = doc.selectFirst("div.pagination a.active");
        return (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null || (string = StringsKt.trim((CharSequence) strText).toString()) == null || (intOrNull = StringsKt.toIntOrNull(string)) == null || intOrNull.intValue() != page) ? false : true;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0079  */
    /* JADX WARN: Code duplicated, block: B:34:0x009b  */
    /* JADX WARN: Code duplicated, block: B:41:0x00b9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:43:0x0018 A[SYNTHETIC] */
    private final List<SearchResponse> parseNovelsList(Document doc) {
        Element elementSelectFirst;
        Element elementSelectFirst2;
        String strText;
        String string;
        Elements elementsSelect = doc.select(".card-book a, div.grid > article.card-book");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            SearchResponse searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            if (Intrinsics.areEqual(element.tagName(), "a")) {
                elementSelectFirst = element;
            } else {
                elementSelectFirst = element.selectFirst("a");
                if (elementSelectFirst != null) {
                    Intrinsics.checkNotNull(elementSelectFirst);
                }
                if (searchResponseNewSearchResponse$default != null) {
                    arrayList.add(searchResponseNewSearchResponse$default);
                }
            }
            String strAttr = elementSelectFirst.attr("href");
            Intrinsics.checkNotNull(strAttr);
            if (!(!StringsKt.isBlank(strAttr))) {
                strAttr = null;
            }
            if (strAttr != null) {
                Element elementSelectFirst3 = element.selectFirst("img");
                if (elementSelectFirst3 == null || (string = elementSelectFirst3.attr("alt")) == null) {
                    elementSelectFirst2 = element.selectFirst(".title, div.title");
                    if (elementSelectFirst2 != null && (strText = elementSelectFirst2.text()) != null) {
                        Intrinsics.checkNotNull(strText);
                        string = StringsKt.trim((CharSequence) strText).toString();
                        String str = string;
                        Element elementSelectFirst4 = element.selectFirst("img");
                        final String strAttr2 = elementSelectFirst4 != null ? elementSelectFirst4.attr("src") : null;
                        FuckNovelPiaProvider fuckNovelPiaProvider = this;
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(fuckNovelPiaProvider, str, MainAPIKt.fixUrl(fuckNovelPiaProvider, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FuckNovelPiaProvider$parseNovelsList$1$1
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
                } else {
                    Intrinsics.checkNotNull(string);
                    if (!(!StringsKt.isBlank(string))) {
                        string = null;
                    }
                    if (string == null) {
                        elementSelectFirst2 = element.selectFirst(".title, div.title");
                        if (elementSelectFirst2 != null) {
                            Intrinsics.checkNotNull(strText);
                            string = StringsKt.trim((CharSequence) strText).toString();
                            String str2 = string;
                            Element elementSelectFirst5 = element.selectFirst("img");
                            if (elementSelectFirst5 != null) {
                            }
                            FuckNovelPiaProvider fuckNovelPiaProvider2 = this;
                            searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(fuckNovelPiaProvider2, str2, MainAPIKt.fixUrl(fuckNovelPiaProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FuckNovelPiaProvider$parseNovelsList$1$1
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
                    } else {
                        String str3 = string;
                        Element elementSelectFirst6 = element.selectFirst("img");
                        if (elementSelectFirst6 != null) {
                        }
                        FuckNovelPiaProvider fuckNovelPiaProvider3 = this;
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(fuckNovelPiaProvider3, str3, MainAPIKt.fixUrl(fuckNovelPiaProvider3, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FuckNovelPiaProvider$parseNovelsList$1$1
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
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00711 c00711;
        String str4;
        FuckNovelPiaProvider fuckNovelPiaProvider;
        int i2 = i;
        if (continuation instanceof C00711) {
            c00711 = (C00711) continuation;
            if ((c00711.label & Integer.MIN_VALUE) != 0) {
                c00711.label -= Integer.MIN_VALUE;
            } else {
                c00711 = new C00711(continuation);
            }
        } else {
            c00711 = new C00711(continuation);
        }
        Object obj = c00711.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c00711.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = str3;
            str4 = getMainUrl() + "/search.php?q=&sort=" + (str2 == null ? "newest" : str2) + "&status=" + (str == null ? "" : str) + ((str5 == null || StringsKt.isBlank(str5) || Intrinsics.areEqual(str3, "0") || Intrinsics.areEqual(str3, "All")) ? "" : "&genre_mode=and&genres_include%5B%5D=" + str3) + (i2 > 1 ? "&page=" + i2 : "");
            Requests app = MainActivity.INSTANCE.getApp();
            c00711.L$0 = this;
            c00711.L$1 = str4;
            c00711.I$0 = i2;
            c00711.label = 1;
            Object obj2 = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00711, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            fuckNovelPiaProvider = this;
        } else {
            if (i3 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i2 = c00711.I$0;
            str4 = (String) c00711.L$1;
            fuckNovelPiaProvider = (FuckNovelPiaProvider) c00711.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = ((NiceResponse) obj).getDocument();
        if (!fuckNovelPiaProvider.hasRequestedPage(document, i2)) {
            return new HeadMainPageResponse(str4, CollectionsKt.emptyList());
        }
        return new HeadMainPageResponse(str4, fuckNovelPiaProvider.parseNovelsList(document));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00721 c00721;
        FuckNovelPiaProvider fuckNovelPiaProvider;
        if (continuation instanceof C00721) {
            c00721 = (C00721) continuation;
            if ((c00721.label & Integer.MIN_VALUE) != 0) {
                c00721.label -= Integer.MIN_VALUE;
            } else {
                c00721 = new C00721(continuation);
            }
        } else {
            c00721 = new C00721(continuation);
        }
        Object obj = c00721.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00721.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/search.php?q=" + Uri.encode(str) + "&sort=newest&read_only=any";
            Requests app = MainActivity.INSTANCE.getApp();
            c00721.L$0 = this;
            c00721.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c00721, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            fuckNovelPiaProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            fuckNovelPiaProvider = (FuckNovelPiaProvider) c00721.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return fuckNovelPiaProvider.parseNovelsList(((NiceResponse) obj).getDocument());
    }

    /* JADX INFO: compiled from: FuckNovelPiaProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/FuckNovelPiaProvider$LdAuthor;", "", "name", "", "(Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class LdAuthor {
        private final String name;

        /* JADX WARN: Multi-variable type inference failed */
        public LdAuthor() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ LdAuthor copy$default(LdAuthor ldAuthor, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = ldAuthor.name;
            }
            return ldAuthor.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        public final LdAuthor copy(String name) {
            return new LdAuthor(name);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof LdAuthor) && Intrinsics.areEqual(this.name, ((LdAuthor) other).name);
        }

        public int hashCode() {
            String str = this.name;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "LdAuthor(name=" + this.name + ")";
        }

        public LdAuthor(String str) {
            this.name = str;
        }

        public /* synthetic */ LdAuthor(String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str);
        }

        public final String getName() {
            return this.name;
        }
    }

    /* JADX INFO: compiled from: FuckNovelPiaProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001BA\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0001\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0001¢\u0006\u0002\u0010\bJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÆ\u0003JE\u0010\u0015\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0001HÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0001¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0001¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\f¨\u0006\u001c"}, d2 = {"Lcom/lagradost/quicknovel/providers/FuckNovelPiaProvider$LdNovel;", "", "name", "", "image", "description", "author", "genre", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V", "getAuthor", "()Ljava/lang/Object;", "getDescription", "()Ljava/lang/String;", "getGenre", "getImage", "getName", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class LdNovel {
        private final Object author;
        private final String description;
        private final Object genre;
        private final String image;
        private final String name;

        public LdNovel() {
            this(null, null, null, null, null, 31, null);
        }

        public static /* synthetic */ LdNovel copy$default(LdNovel ldNovel, String str, String str2, String str3, Object obj, Object obj2, int i, Object obj3) {
            if ((i & 1) != 0) {
                str = ldNovel.name;
            }
            if ((i & 2) != 0) {
                str2 = ldNovel.image;
            }
            String str4 = str2;
            if ((i & 4) != 0) {
                str3 = ldNovel.description;
            }
            String str5 = str3;
            if ((i & 8) != 0) {
                obj = ldNovel.author;
            }
            Object obj4 = obj;
            if ((i & 16) != 0) {
                obj2 = ldNovel.genre;
            }
            return ldNovel.copy(str, str4, str5, obj4, obj2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getImage() {
            return this.image;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Object getAuthor() {
            return this.author;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Object getGenre() {
            return this.genre;
        }

        public final LdNovel copy(String name, String image, String description, Object author, Object genre) {
            return new LdNovel(name, image, description, author, genre);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof LdNovel)) {
                return false;
            }
            LdNovel ldNovel = (LdNovel) other;
            return Intrinsics.areEqual(this.name, ldNovel.name) && Intrinsics.areEqual(this.image, ldNovel.image) && Intrinsics.areEqual(this.description, ldNovel.description) && Intrinsics.areEqual(this.author, ldNovel.author) && Intrinsics.areEqual(this.genre, ldNovel.genre);
        }

        public int hashCode() {
            String str = this.name;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.image;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.description;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            Object obj = this.author;
            int iHashCode4 = (iHashCode3 + (obj == null ? 0 : obj.hashCode())) * 31;
            Object obj2 = this.genre;
            return iHashCode4 + (obj2 != null ? obj2.hashCode() : 0);
        }

        public String toString() {
            return "LdNovel(name=" + this.name + ", image=" + this.image + ", description=" + this.description + ", author=" + this.author + ", genre=" + this.genre + ")";
        }

        public LdNovel(String str, String str2, String str3, Object obj, Object obj2) {
            this.name = str;
            this.image = str2;
            this.description = str3;
            this.author = obj;
            this.genre = obj2;
        }

        public /* synthetic */ LdNovel(String str, String str2, String str3, Object obj, Object obj2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : obj, (i & 16) != 0 ? null : obj2);
        }

        public final String getName() {
            return this.name;
        }

        public final String getImage() {
            return this.image;
        }

        public final String getDescription() {
            return this.description;
        }

        public final Object getAuthor() {
            return this.author;
        }

        public final Object getGenre() {
            return this.genre;
        }
    }

    /* JADX WARN: Code duplicated, block: B:104:0x01b1  */
    /* JADX WARN: Code duplicated, block: B:106:0x01bd  */
    /* JADX WARN: Code duplicated, block: B:107:0x01c2  */
    /* JADX WARN: Code duplicated, block: B:111:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:116:0x01f9  */
    /* JADX WARN: Code duplicated, block: B:121:0x020e  */
    /* JADX WARN: Code duplicated, block: B:124:0x0221  */
    /* JADX WARN: Code duplicated, block: B:127:0x0242 A[LOOP:4: B:122:0x021b->B:127:0x0242, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:131:0x024d  */
    /* JADX WARN: Code duplicated, block: B:136:0x026f  */
    /* JADX WARN: Code duplicated, block: B:141:0x0294 A[LOOP:0: B:139:0x028e->B:141:0x0294, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:145:0x02c4  */
    /* JADX WARN: Code duplicated, block: B:156:0x02fa  */
    /* JADX WARN: Code duplicated, block: B:159:0x030d  */
    /* JADX WARN: Code duplicated, block: B:162:0x032b A[LOOP:3: B:157:0x0307->B:162:0x032b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:166:0x0333  */
    /* JADX WARN: Code duplicated, block: B:167:0x0338  */
    /* JADX WARN: Code duplicated, block: B:171:0x0355  */
    /* JADX WARN: Code duplicated, block: B:173:0x0363  */
    /* JADX WARN: Code duplicated, block: B:175:0x036b  */
    /* JADX WARN: Code duplicated, block: B:178:0x0388  */
    /* JADX WARN: Code duplicated, block: B:181:0x038c  */
    /* JADX WARN: Code duplicated, block: B:187:0x03ab  */
    /* JADX WARN: Code duplicated, block: B:190:0x03cf  */
    /* JADX WARN: Code duplicated, block: B:193:0x03fb  */
    /* JADX WARN: Code duplicated, block: B:197:0x0432 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:198:0x0433 A[PHI: r1
      0x0433: PHI (r1v23 java.lang.Object) = (r1v14 java.lang.Object), (r1v1 java.lang.Object) binds: [B:196:0x0430, B:12:0x002d] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:206:0x02d7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:208:0x02be A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:212:0x03fe A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:213:0x032f A[EDGE_INSN: B:213:0x032f->B:164:0x032f BREAK  A[LOOP:3: B:157:0x0307->B:162:0x032b], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:214:0x032e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:215:0x0248 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:216:0x0249 A[EDGE_INSN: B:216:0x0249->B:129:0x0249 BREAK  A[LOOP:4: B:122:0x021b->B:127:0x0242], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:219:0x0199 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:221:0x01c5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:223:0x01ab A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:58:0x0102  */
    /* JADX WARN: Code duplicated, block: B:59:0x0109  */
    /* JADX WARN: Code duplicated, block: B:61:0x010c  */
    /* JADX WARN: Code duplicated, block: B:63:0x0114  */
    /* JADX WARN: Code duplicated, block: B:68:0x012c  */
    /* JADX WARN: Code duplicated, block: B:70:0x012f A[PHI: r5
      0x012f: PHI (r5v23 java.lang.String) = (r5v13 java.lang.String), (r5v25 java.lang.String) binds: [B:60:0x010a, B:55:0x00f8] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:79:0x0146  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:81:0x014e  */
    /* JADX WARN: Code duplicated, block: B:84:0x015f  */
    /* JADX WARN: Code duplicated, block: B:87:0x0167  */
    /* JADX WARN: Code duplicated, block: B:88:0x016c  */
    /* JADX WARN: Code duplicated, block: B:91:0x0171  */
    /* JADX WARN: Code duplicated, block: B:92:0x0175  */
    /* JADX WARN: Code duplicated, block: B:94:0x017b  */
    /* JADX WARN: Code duplicated, block: B:97:0x018e  */
    /* JADX WARN: Code duplicated, block: B:99:0x0196  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        FuckNovelPiaProvider fuckNovelPiaProvider;
        String str2;
        LdNovel ldNovel;
        boolean z;
        String strText;
        String string;
        Element elementSelectFirst;
        String strSubstringBefore$default;
        Element elementSelectFirst2;
        String strAttr;
        Element elementSelectFirst3;
        String string2;
        String strText2;
        Ref.ObjectRef objectRef;
        Object author;
        T string3;
        Object obj2;
        ArrayList arrayList;
        ArrayList arrayList2;
        Iterator it;
        Object obj3;
        String string4;
        CharSequence charSequence;
        Iterator<Element> it2;
        Element next;
        Element element;
        T string5;
        String strText3;
        String strText4;
        Iterator<Element> it3;
        ArrayList arrayList3;
        Iterator<Element> it4;
        ArrayList arrayList4;
        Element elementSelectFirst4;
        Iterator<Element> it5;
        Element next2;
        Element element2;
        String str3;
        String strText5;
        Iterator<Element> it6;
        ArrayList arrayList5;
        Iterator<Element> it7;
        Object obj4;
        Element next3;
        Element elementSelectFirst5;
        Iterator<Element> it8;
        String strAttr2;
        Element elementSelectFirst6;
        String string6;
        Elements elementsSelect;
        ChapterData chapterDataNewChapterData$default;
        String strText6;
        String strText7;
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
                String str4 = (String) anonymousClass1.L$1;
                FuckNovelPiaProvider fuckNovelPiaProvider2 = (FuckNovelPiaProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str4;
                obj = coroutine_suspended;
                fuckNovelPiaProvider = fuckNovelPiaProvider2;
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
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        Object obj5 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj = coroutine_suspended;
        if (obj5 == obj) {
            return obj;
        }
        fuckNovelPiaProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj5;
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst7 = document.selectFirst("script[type=\"application/ld+json\"]");
        String strData = elementSelectFirst7 != null ? elementSelectFirst7.data() : null;
        String str5 = strData;
        if (str5 == null || StringsKt.isBlank(str5)) {
            ldNovel = null;
        } else {
            try {
                ldNovel = (LdNovel) fuckNovelPiaProvider.getMapper().readValue(strData, LdNovel.class);
            } catch (Exception unused) {
                ldNovel = null;
            }
        }
        if (ldNovel != null && (string = ldNovel.getName()) != null) {
            z = true;
            if (!(!StringsKt.isBlank(string))) {
                string = null;
            }
            if (string == null) {
            }
            String str6 = string;
            if (ldNovel != null || (strSubstringBefore$default = ldNovel.getImage()) == null) {
                elementSelectFirst = document.selectFirst("div.cover img, .cover img");
                if (elementSelectFirst != null) {
                    strSubstringBefore$default = elementSelectFirst.attr("src");
                } else {
                    strSubstringBefore$default = null;
                }
                if (strSubstringBefore$default == null) {
                    elementSelectFirst2 = document.selectFirst("div.cover");
                    if (elementSelectFirst2 == null && (strAttr = elementSelectFirst2.attr("style")) != null) {
                        String strSubstringAfter$default = StringsKt.substringAfter$default(strAttr, "url(", (String) null, 2, (Object) null);
                        if (strSubstringAfter$default != null) {
                            strSubstringBefore$default = StringsKt.substringBefore$default(strSubstringAfter$default, ")", (String) null, 2, (Object) null);
                        }
                    }
                }
            } else {
                if (!(StringsKt.isBlank(strSubstringBefore$default) ^ z)) {
                    strSubstringBefore$default = null;
                }
                if (strSubstringBefore$default == null) {
                    elementSelectFirst = document.selectFirst("div.cover img, .cover img");
                    if (elementSelectFirst != null) {
                        strSubstringBefore$default = elementSelectFirst.attr("src");
                    } else {
                        strSubstringBefore$default = null;
                    }
                    if (strSubstringBefore$default == null) {
                        elementSelectFirst2 = document.selectFirst("div.cover");
                        strSubstringBefore$default = elementSelectFirst2 == null ? null : null;
                    }
                }
            }
            if (ldNovel != null || (string2 = ldNovel.getDescription()) == null) {
                elementSelectFirst3 = document.selectFirst(".hero-summary, p.hero-summary");
                if (elementSelectFirst3 != null || (strText2 = elementSelectFirst3.text()) == null) {
                    string2 = null;
                } else {
                    string2 = StringsKt.trim((CharSequence) strText2).toString();
                }
            } else {
                if (!(StringsKt.isBlank(string2) ^ z)) {
                    string2 = null;
                }
                if (string2 == null) {
                    elementSelectFirst3 = document.selectFirst(".hero-summary, p.hero-summary");
                    if (elementSelectFirst3 != null) {
                        string2 = null;
                    } else {
                        string2 = null;
                    }
                }
            }
            objectRef = new Ref.ObjectRef();
            if (ldNovel != null) {
                author = ldNovel.getAuthor();
            } else {
                author = null;
            }
            if (author instanceof String) {
                string3 = (String) author;
            } else if (author instanceof List) {
                if ((author instanceof Map) || (obj2 = ((Map) author).get("name")) == null) {
                    string3 = 0;
                } else {
                    string3 = obj2.toString();
                }
            } else {
                arrayList = new ArrayList();
                for (Object obj6 : (Iterable) author) {
                    if (obj6 instanceof Map) {
                        arrayList.add(obj6);
                    }
                }
                arrayList2 = new ArrayList();
                it = arrayList.iterator();
                while (it.hasNext()) {
                    obj3 = ((Map) it.next()).get("name");
                    if (obj3 != null) {
                        string4 = obj3.toString();
                    } else {
                        string4 = null;
                    }
                    if (string4 != null) {
                        arrayList2.add(string4);
                    }
                }
                string3 = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
            }
            objectRef.element = string3;
            charSequence = (CharSequence) objectRef.element;
            if (charSequence != null || StringsKt.isBlank(charSequence)) {
                Elements elementsSelect2 = document.select("ul.info-list li");
                Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                it2 = elementsSelect2.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it2.next();
                    strText4 = next.text();
                    Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                    it3 = it2;
                    if (StringsKt.contains((CharSequence) strText4, (CharSequence) "Author", true)) {
                        break;
                    }
                    it2 = it3;
                }
                element = next;
                if (element != null || (strText3 = element.text()) == null) {
                    string5 = 0;
                } else {
                    String strReplace = new Regex("(?i)^Author:\\s*").replace(strText3, "");
                    if (strReplace != null) {
                        string5 = StringsKt.trim((CharSequence) strReplace).toString();
                    } else {
                        string5 = 0;
                    }
                }
                objectRef.element = string5;
            }
            Elements elementsSelect3 = document.select(".genre-pill, div.tags a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
            Elements elements = elementsSelect3;
            arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
            it4 = elements.iterator();
            while (it4.hasNext()) {
                String strText8 = it4.next().text();
                Intrinsics.checkNotNullExpressionValue(strText8, "text(...)");
                arrayList3.add(StringsKt.trim((CharSequence) strText8).toString());
            }
            arrayList4 = new ArrayList();
            for (Object obj7 : arrayList3) {
                if (!StringsKt.isBlank((String) obj7)) {
                    arrayList4.add(obj7);
                }
            }
            ArrayList arrayList6 = arrayList4;
            elementSelectFirst4 = document.selectFirst(".status-badge");
            if (elementSelectFirst4 != null || (strText7 = elementSelectFirst4.text()) == null || (strOwnText = StringsKt.trim((CharSequence) strText7).toString()) == null) {
                Elements elementsSelect4 = document.select("ul.info-list li");
                Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
                it5 = elementsSelect4.iterator();
                while (true) {
                    if (!it5.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it5.next();
                    strText5 = next2.text();
                    Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                    it6 = it5;
                    if (StringsKt.contains((CharSequence) strText5, (CharSequence) "Status", true)) {
                        break;
                    }
                    it5 = it6;
                }
                element2 = next2;
                if (element2 != null) {
                    String strOwnText = element2.ownText();
                    str3 = strOwnText;
                } else {
                    str3 = null;
                }
            } else {
                str3 = strOwnText;
            }
            Elements elementsSelect5 = document.select("#chapter-list li, ul.chapter-list li");
            Intrinsics.checkNotNullExpressionValue(elementsSelect5, "select(...)");
            arrayList5 = new ArrayList();
            it7 = elementsSelect5.iterator();
            while (it7.hasNext()) {
                next3 = it7.next();
                elementSelectFirst5 = next3.selectFirst("a");
                if (elementSelectFirst5 == null) {
                    it8 = it7;
                } else {
                    Intrinsics.checkNotNull(elementSelectFirst5);
                    it8 = it7;
                    strAttr2 = elementSelectFirst5.attr("href");
                    Intrinsics.checkNotNull(strAttr2);
                    if (!(!StringsKt.isBlank(strAttr2))) {
                        strAttr2 = null;
                    }
                    if (strAttr2 == null) {
                        elementSelectFirst6 = next3.selectFirst(".chapter-item-main");
                        if (elementSelectFirst6 != null || (strText6 = elementSelectFirst6.text()) == null) {
                            String strText9 = elementSelectFirst5.text();
                            Intrinsics.checkNotNullExpressionValue(strText9, "text(...)");
                            string6 = StringsKt.trim((CharSequence) strText9).toString();
                        } else {
                            Intrinsics.checkNotNull(strText6);
                            string6 = StringsKt.trim((CharSequence) strText6).toString();
                            if (string6 == null) {
                                String strText10 = elementSelectFirst5.text();
                                Intrinsics.checkNotNullExpressionValue(strText10, "text(...)");
                                string6 = StringsKt.trim((CharSequence) strText10).toString();
                            }
                        }
                        elementsSelect = next3.select(".chapter-item-flag");
                        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                        if (!elementsSelect.isEmpty()) {
                            string6 = string6 + " [IMG]";
                        }
                        FuckNovelPiaProvider fuckNovelPiaProvider3 = fuckNovelPiaProvider;
                        chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(fuckNovelPiaProvider3, string6, MainAPIKt.fixUrl(fuckNovelPiaProvider3, strAttr2), false, null, 12, null);
                    }
                    if (chapterDataNewChapterData$default != null) {
                        arrayList5.add(chapterDataNewChapterData$default);
                    }
                    it7 = it8;
                    obj = obj;
                }
                chapterDataNewChapterData$default = null;
                if (chapterDataNewChapterData$default != null) {
                    arrayList5.add(chapterDataNewChapterData$default);
                }
                it7 = it8;
                obj = obj;
            }
            obj4 = obj;
            AnonymousClass3 anonymousClass3 = fuckNovelPiaProvider.new AnonymousClass3(strSubstringBefore$default, string2, objectRef, arrayList6, str3, null);
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.label = 2;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(fuckNovelPiaProvider, str6, str2, arrayList5, false, anonymousClass3, anonymousClass1, 8, null);
            if (objNewStreamResponse$default == obj4) {
                return obj4;
            }
            return objNewStreamResponse$default;
        }
        z = true;
        Element elementSelectFirst8 = document.selectFirst("h1");
        if (elementSelectFirst8 == null || (strText = elementSelectFirst8.text()) == null) {
            return null;
        }
        string = StringsKt.trim((CharSequence) strText).toString();
        String str7 = string;
        if (ldNovel != null) {
            elementSelectFirst = document.selectFirst("div.cover img, .cover img");
            if (elementSelectFirst != null) {
                strSubstringBefore$default = elementSelectFirst.attr("src");
            } else {
                strSubstringBefore$default = null;
            }
            if (strSubstringBefore$default == null) {
                elementSelectFirst2 = document.selectFirst("div.cover");
                if (elementSelectFirst2 == null) {
                }
            }
        } else {
            elementSelectFirst = document.selectFirst("div.cover img, .cover img");
            if (elementSelectFirst != null) {
                strSubstringBefore$default = elementSelectFirst.attr("src");
            } else {
                strSubstringBefore$default = null;
            }
            if (strSubstringBefore$default == null) {
                elementSelectFirst2 = document.selectFirst("div.cover");
                if (elementSelectFirst2 == null) {
                }
            }
        }
        if (ldNovel != null) {
            elementSelectFirst3 = document.selectFirst(".hero-summary, p.hero-summary");
            if (elementSelectFirst3 != null) {
                string2 = null;
            } else {
                string2 = null;
            }
        } else {
            elementSelectFirst3 = document.selectFirst(".hero-summary, p.hero-summary");
            if (elementSelectFirst3 != null) {
                string2 = null;
            } else {
                string2 = null;
            }
        }
        objectRef = new Ref.ObjectRef();
        if (ldNovel != null) {
            author = ldNovel.getAuthor();
        } else {
            author = null;
        }
        if (author instanceof String) {
            string3 = (String) author;
        } else if (author instanceof List) {
            if (author instanceof Map) {
                string3 = 0;
            } else {
                string3 = 0;
            }
        } else {
            arrayList = new ArrayList();
            while (r3.hasNext()) {
                if (obj6 instanceof Map) {
                    arrayList.add(obj6);
                }
            }
            arrayList2 = new ArrayList();
            it = arrayList.iterator();
            while (it.hasNext()) {
                obj3 = ((Map) it.next()).get("name");
                if (obj3 != null) {
                    string4 = obj3.toString();
                } else {
                    string4 = null;
                }
                if (string4 != null) {
                    arrayList2.add(string4);
                }
            }
            string3 = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
        }
        objectRef.element = string3;
        charSequence = (CharSequence) objectRef.element;
        if (charSequence != null) {
            Elements elementsSelect6 = document.select("ul.info-list li");
            Intrinsics.checkNotNullExpressionValue(elementsSelect6, "select(...)");
            it2 = elementsSelect6.iterator();
            while (true) {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
                strText4 = next.text();
                Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                it3 = it2;
                if (StringsKt.contains((CharSequence) strText4, (CharSequence) "Author", true)) {
                    break;
                    break;
                }
                it2 = it3;
            }
            element = next;
            if (element != null) {
                string5 = 0;
            } else {
                string5 = 0;
            }
            objectRef.element = string5;
        } else {
            Elements elementsSelect7 = document.select("ul.info-list li");
            Intrinsics.checkNotNullExpressionValue(elementsSelect7, "select(...)");
            it2 = elementsSelect7.iterator();
            while (true) {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
                strText4 = next.text();
                Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                it3 = it2;
                if (StringsKt.contains((CharSequence) strText4, (CharSequence) "Author", true)) {
                    break;
                    break;
                }
                it2 = it3;
            }
            element = next;
            if (element != null) {
                string5 = 0;
            } else {
                string5 = 0;
            }
            objectRef.element = string5;
        }
        Elements elementsSelect8 = document.select(".genre-pill, div.tags a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect8, "select(...)");
        Elements elements2 = elementsSelect8;
        arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements2, 10));
        it4 = elements2.iterator();
        while (it4.hasNext()) {
            String strText11 = it4.next().text();
            Intrinsics.checkNotNullExpressionValue(strText11, "text(...)");
            arrayList3.add(StringsKt.trim((CharSequence) strText11).toString());
        }
        arrayList4 = new ArrayList();
        while (r3.hasNext()) {
            if (!StringsKt.isBlank((String) obj7)) {
                arrayList4.add(obj7);
            }
        }
        ArrayList arrayList7 = arrayList4;
        elementSelectFirst4 = document.selectFirst(".status-badge");
        if (elementSelectFirst4 != null) {
            Elements elementsSelect9 = document.select("ul.info-list li");
            Intrinsics.checkNotNullExpressionValue(elementsSelect9, "select(...)");
            it5 = elementsSelect9.iterator();
            while (true) {
                if (!it5.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it5.next();
                strText5 = next2.text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                it6 = it5;
                if (StringsKt.contains((CharSequence) strText5, (CharSequence) "Status", true)) {
                    break;
                    break;
                }
                it5 = it6;
            }
            element2 = next2;
            if (element2 != null) {
                String strOwnText2 = element2.ownText();
                str3 = strOwnText2;
            } else {
                str3 = null;
            }
        } else {
            Elements elementsSelect10 = document.select("ul.info-list li");
            Intrinsics.checkNotNullExpressionValue(elementsSelect10, "select(...)");
            it5 = elementsSelect10.iterator();
            while (true) {
                if (!it5.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it5.next();
                strText5 = next2.text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                it6 = it5;
                if (StringsKt.contains((CharSequence) strText5, (CharSequence) "Status", true)) {
                    break;
                    break;
                }
                it5 = it6;
            }
            element2 = next2;
            if (element2 != null) {
                String strOwnText3 = element2.ownText();
                str3 = strOwnText3;
            } else {
                str3 = null;
            }
        }
        Elements elementsSelect11 = document.select("#chapter-list li, ul.chapter-list li");
        Intrinsics.checkNotNullExpressionValue(elementsSelect11, "select(...)");
        arrayList5 = new ArrayList();
        it7 = elementsSelect11.iterator();
        while (it7.hasNext()) {
            next3 = it7.next();
            elementSelectFirst5 = next3.selectFirst("a");
            if (elementSelectFirst5 == null) {
                it8 = it7;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst5);
                it8 = it7;
                strAttr2 = elementSelectFirst5.attr("href");
                Intrinsics.checkNotNull(strAttr2);
                if (!(!StringsKt.isBlank(strAttr2))) {
                    strAttr2 = null;
                }
                if (strAttr2 == null) {
                    elementSelectFirst6 = next3.selectFirst(".chapter-item-main");
                    if (elementSelectFirst6 != null) {
                        String strText12 = elementSelectFirst5.text();
                        Intrinsics.checkNotNullExpressionValue(strText12, "text(...)");
                        string6 = StringsKt.trim((CharSequence) strText12).toString();
                    } else {
                        String strText13 = elementSelectFirst5.text();
                        Intrinsics.checkNotNullExpressionValue(strText13, "text(...)");
                        string6 = StringsKt.trim((CharSequence) strText13).toString();
                    }
                    elementsSelect = next3.select(".chapter-item-flag");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                    if (!elementsSelect.isEmpty()) {
                        string6 = string6 + " [IMG]";
                    }
                    FuckNovelPiaProvider fuckNovelPiaProvider4 = fuckNovelPiaProvider;
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(fuckNovelPiaProvider4, string6, MainAPIKt.fixUrl(fuckNovelPiaProvider4, strAttr2), false, null, 12, null);
                }
                if (chapterDataNewChapterData$default != null) {
                    arrayList5.add(chapterDataNewChapterData$default);
                }
                it7 = it8;
                obj = obj;
            }
            chapterDataNewChapterData$default = null;
            if (chapterDataNewChapterData$default != null) {
                arrayList5.add(chapterDataNewChapterData$default);
            }
            it7 = it8;
            obj = obj;
        }
        obj4 = obj;
        AnonymousClass3 anonymousClass4 = fuckNovelPiaProvider.new AnonymousClass3(strSubstringBefore$default, string2, objectRef, arrayList7, str3, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(fuckNovelPiaProvider, str7, str2, arrayList5, false, anonymousClass4, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj4) {
            return obj4;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FuckNovelPiaProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: FuckNovelPiaProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FuckNovelPiaProvider$load$3", f = "FuckNovelPiaProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Ref.ObjectRef<String> $authorVal;
        final /* synthetic */ String $cover;
        final /* synthetic */ List<String> $genresList;
        final /* synthetic */ String $rawStatus;
        final /* synthetic */ String $synopsisText;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(String str, String str2, Ref.ObjectRef<String> objectRef, List<String> list, String str3, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$synopsisText = str2;
            this.$authorVal = objectRef;
            this.$genresList = list;
            this.$rawStatus = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = FuckNovelPiaProvider.this.new AnonymousClass3(this.$cover, this.$synopsisText, this.$authorVal, this.$genresList, this.$rawStatus, continuation);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(FuckNovelPiaProvider.this, this.$cover));
            streamResponse.setSynopsis(this.$synopsisText);
            streamResponse.setAuthor(this.$authorVal.element);
            streamResponse.setTags(this.$genresList);
            MainAPIKt.setStatus(streamResponse, this.$rawStatus);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00701 c00701;
        if (continuation instanceof C00701) {
            c00701 = (C00701) continuation;
            if ((c00701.label & Integer.MIN_VALUE) != 0) {
                c00701.label -= Integer.MIN_VALUE;
            } else {
                c00701 = new C00701(continuation);
            }
        } else {
            c00701 = new C00701(continuation);
        }
        Object obj = c00701.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00701.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00701.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00701, 4094, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst(".reader, div.reader");
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select(".reader-nav, script, style").remove();
        String strHtml = elementSelectFirst.html();
        if (strHtml != null) {
            return StringsKt.replace$default(strHtml, "&nbsp;", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null);
        }
        return null;
    }
}
