package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.location.LocationRequestCompat;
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
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: LuxonScansProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\b\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010 \u001a\b\u0012\u0004\u0012\u00020!0\u000e2\u0006\u0010\"\u001a\u00020#H\u0002J\u0018\u0010$\u001a\u0004\u0018\u00010%2\u0006\u0010&\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010'J\u0018\u0010(\u001a\u0004\u0018\u00010\u00102\u0006\u0010&\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010'J4\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\b2\b\u0010,\u001a\u0004\u0018\u00010\u00102\b\u0010-\u001a\u0004\u0018\u00010\u00102\b\u0010.\u001a\u0004\u0018\u00010\u0010H\u0096@¢\u0006\u0002\u0010/J\u001c\u00100\u001a\b\u0012\u0004\u0012\u00020!0\u000e2\u0006\u00101\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010'R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR&\u0010\r\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0014\u0010\u0016\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0015R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0012R\u0014\u0010\u001a\u001a\u00020\u001bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001dR&\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0012¨\u00062"}, d2 = {"Lcom/lagradost/quicknovel/providers/LuxonScansProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "getOrderBys", "rateLimitTime", "", "getRateLimitTime", "()J", "tags", "getTags", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "dc", "Lorg/jsoup/nodes/Document;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class LuxonScansProvider extends MainAPI {
    private final String name = "Lunox Scans";
    private final String mainUrl = "https://lunoxscans.com";
    private final int iconId = R.drawable.icon_luxonscans;
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;
    private final boolean hasMainPage = true;
    private final long rateLimitTime = 800;
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Ongoing", "ongoing"), TuplesKt.to("Completed", "completed")});
    private final List<Pair<String, String>> tags = CollectionsKt.plus((Collection) CollectionsKt.listOf(TuplesKt.to("All", "")), (Iterable) CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Action", "action"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Chaebol", "chaebol"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Growth", "growth"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Isekai", "isekai"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Magic", "magic"), TuplesKt.to("Martial Arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Modern", "modern"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Possession", "possession"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Regression", "regression"), TuplesKt.to("Reincarnation", "reincarnation"), TuplesKt.to("Revenge", "revenge"), TuplesKt.to("Reverse", "reverse"), TuplesKt.to("Romance", "romance"), TuplesKt.to("Royalty", "royalty"), TuplesKt.to("School Life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Slice of Life", "slice-of-life"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Warrior", "warrior"), TuplesKt.to("Wuxia", "wuxia")}));
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Default", ""), TuplesKt.to("New", "new-manga"), TuplesKt.to("Most Views", "views"), TuplesKt.to("Trending", "trending"), TuplesKt.to("Rating", "rating"), TuplesKt.to("A-Z", "alphabet"), TuplesKt.to("Latest", "latest")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LuxonScansProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: LuxonScansProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LuxonScansProvider", f = "LuxonScansProvider.kt", i = {0, 0}, l = {LocationRequestCompat.QUALITY_LOW_POWER, 112}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return LuxonScansProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LuxonScansProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LuxonScansProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LuxonScansProvider", f = "LuxonScansProvider.kt", i = {}, l = {154}, m = "loadHtml", n = {}, s = {})
    static final class C01101 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01101(Continuation<? super C01101> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LuxonScansProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LuxonScansProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LuxonScansProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LuxonScansProvider", f = "LuxonScansProvider.kt", i = {0, 0}, l = {90}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01111 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01111(Continuation<? super C01111> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LuxonScansProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LuxonScansProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LuxonScansProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LuxonScansProvider", f = "LuxonScansProvider.kt", i = {0}, l = {160}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01121 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01121(Continuation<? super C01121> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LuxonScansProvider.this.search(null, this);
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
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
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
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01111 c01111;
        String str4;
        final LuxonScansProvider luxonScansProvider;
        String str5 = str3;
        if (continuation instanceof C01111) {
            c01111 = (C01111) continuation;
            if ((c01111.label & Integer.MIN_VALUE) != 0) {
                c01111.label -= Integer.MIN_VALUE;
            } else {
                c01111 = new C01111(continuation);
            }
        } else {
            c01111 = new C01111(continuation);
        }
        Object obj = c01111.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01111.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str6 = str5;
            if (str6 == null || StringsKt.isBlank(str6) || Intrinsics.areEqual(str5, "All")) {
                str5 = "";
            }
            String str7 = str2;
            String str8 = (str7 == null || StringsKt.isBlank(str7)) ? "" : str2;
            String str9 = str5.length() == 0 ? "all-series" : "series-genre/" + str5;
            str4 = i <= 1 ? getMainUrl() + "/" + str9 + "/" + (str8.length() != 0 ? "?m_orderby=" + str8 : "") : getMainUrl() + "/" + str9 + "/page/" + i + "/" + (str8.length() != 0 ? "?m_orderby=" + str8 : "");
            Requests app = MainActivity.INSTANCE.getApp();
            c01111.L$0 = this;
            c01111.L$1 = str4;
            c01111.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c01111, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            luxonScansProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01111.L$1;
            luxonScansProvider = (LuxonScansProvider) c01111.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.page-item-detail");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h3");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
            if (strText != null) {
                Intrinsics.checkNotNull(strText);
                Element elementSelectFirst2 = element.selectFirst("a");
                String strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("href") : null;
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    LuxonScansProvider luxonScansProvider2 = luxonScansProvider;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(luxonScansProvider2, strText, MainAPIKt.fixUrl(luxonScansProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LuxonScansProvider$loadMainPage$returnValue$1$1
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
                            LuxonScansProvider luxonScansProvider3 = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(luxonScansProvider3, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (hashSet.add(((SearchResponse) obj2).getUrl())) {
                arrayList2.add(obj2);
            }
        }
        return new HeadMainPageResponse(str4, arrayList2);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        LuxonScansProvider luxonScansProvider;
        String str2;
        ChapterData chapterDataNewChapterData$default;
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
                luxonScansProvider = (LuxonScansProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str3;
                obj = coroutine_suspended;
            } else {
                if (i != 2) {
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
        Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj = coroutine_suspended;
        if (obj2 == obj) {
            return obj;
        }
        luxonScansProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj2;
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst = document.selectFirst("h1");
        String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
        if (strText == null) {
            return null;
        }
        Elements elementsSelect = document.select("div.lunox-chapters-container > div > a:not(.premium)");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            String strAttr = element.attr("data-name");
            Intrinsics.checkNotNull(strAttr);
            if (!(!StringsKt.isBlank(strAttr))) {
                strAttr = null;
            }
            if (strAttr == null) {
                strAttr = element.text();
            }
            String str4 = strAttr;
            String strAttr2 = element.attr("href");
            if (strAttr2 == null) {
                chapterDataNewChapterData$default = null;
            } else {
                Intrinsics.checkNotNull(strAttr2);
                LuxonScansProvider luxonScansProvider2 = luxonScansProvider;
                Intrinsics.checkNotNull(str4);
                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(luxonScansProvider2, str4, MainAPIKt.fixUrl(luxonScansProvider2, strAttr2), false, null, 12, null);
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        List listReversed = CollectionsKt.reversed(arrayList);
        AnonymousClass2 anonymousClass2 = luxonScansProvider.new AnonymousClass2(document, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(luxonScansProvider, strText, str2, listReversed, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LuxonScansProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: LuxonScansProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LuxonScansProvider$load$2", f = "LuxonScansProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Document document, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$document = document;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = LuxonScansProvider.this.new AnonymousClass2(this.$document, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:60:0x0148  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Integer numBoxInt;
            String strReplace$default;
            String strText;
            String strSubstringAfterLast$default;
            String strText2;
            String strSubstringAfterLast$default2;
            String strSubstringBeforeLast$default;
            String strText3;
            Float floatOrNull;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            LuxonScansProvider luxonScansProvider = LuxonScansProvider.this;
            Element elementSelectFirst = this.$document.selectFirst("div.summary_image img");
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(luxonScansProvider, elementSelectFirst != null ? elementSelectFirst.attr("src") : null));
            streamResponse.setSynopsis(this.$document.select("div.summary__content").text());
            Element elementSelectFirst2 = this.$document.selectFirst("div.summary-content > div.author-content");
            streamResponse.setAuthor(elementSelectFirst2 != null ? elementSelectFirst2.text() : null);
            Elements elementsSelect = this.$document.select("div.genres-content > a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            ArrayList arrayList = new ArrayList();
            Iterator<Element> it = elementsSelect.iterator();
            while (it.hasNext()) {
                String strText4 = it.next().text();
                Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                String string = StringsKt.trim((CharSequence) strText4).toString();
                if (string.length() <= 0) {
                    string = null;
                }
                if (string != null) {
                    arrayList.add(string);
                }
            }
            streamResponse.setTags(arrayList);
            Element elementSelectFirst3 = this.$document.selectFirst("span.score");
            streamResponse.setRating(Boxing.boxInt((int) (((elementSelectFirst3 == null || (strText3 = elementSelectFirst3.text()) == null || (floatOrNull = StringsKt.toFloatOrNull(strText3)) == null) ? 0.0f : floatOrNull.floatValue()) * 200)));
            Element elementSelectFirst4 = this.$document.selectFirst("div.vote-details");
            streamResponse.setPeopleVoted((elementSelectFirst4 == null || (strText2 = elementSelectFirst4.text()) == null || (strSubstringAfterLast$default2 = StringsKt.substringAfterLast$default(strText2, "of ", (String) null, 2, (Object) null)) == null || (strSubstringBeforeLast$default = StringsKt.substringBeforeLast$default(strSubstringAfterLast$default2, " total", (String) null, 2, (Object) null)) == null) ? null : StringsKt.toIntOrNull(strSubstringBeforeLast$default));
            Element elementSelectFirst5 = this.$document.selectFirst("div.summary_content_wrap > div > div > div:nth-child(4) > div.summary-content");
            String strSubstringBeforeLast$default2 = (elementSelectFirst5 == null || (strText = elementSelectFirst5.text()) == null || (strSubstringAfterLast$default = StringsKt.substringAfterLast$default(strText, "has ", (String) null, 2, (Object) null)) == null) ? null : StringsKt.substringBeforeLast$default(strSubstringAfterLast$default, " views", (String) null, 2, (Object) null);
            if (strSubstringBeforeLast$default2 == null) {
                numBoxInt = Boxing.boxInt(0);
            } else {
                String strReplace$default2 = StringsKt.replace$default(strSubstringBeforeLast$default2, "K", StringsKt.contains$default((CharSequence) strSubstringBeforeLast$default2, (CharSequence) ".", false, 2, (Object) null) ? "00" : "000", false, 4, (Object) null);
                if (strReplace$default2 == null || (strReplace$default = StringsKt.replace$default(strReplace$default2, ".", "", false, 4, (Object) null)) == null || (numBoxInt = StringsKt.toIntOrNull(strReplace$default)) == null) {
                    numBoxInt = Boxing.boxInt(0);
                }
            }
            streamResponse.setViews(numBoxInt);
            streamResponse.setRelated(LuxonScansProvider.this.getRelated(this.$document));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<SearchResponse> getRelated(Document dc) {
        Elements elementsSelect = dc.select("div.related-manga > div.col-md-3");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst2 = element.selectFirst("h5");
                String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LuxonScansProvider$getRelated$1$1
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
                            LuxonScansProvider luxonScansProvider = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(luxonScansProvider, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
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
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01101 c01101;
        if (continuation instanceof C01101) {
            c01101 = (C01101) continuation;
            if ((c01101.label & Integer.MIN_VALUE) != 0) {
                c01101.label -= Integer.MIN_VALUE;
            } else {
                c01101 = new C01101(continuation);
            }
        } else {
            c01101 = new C01101(continuation);
        }
        Object obj = c01101.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01101.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01101.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01101, 4094, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div.text-left");
        if (elementSelectFirst != null) {
            return elementSelectFirst.html();
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01121 c01121;
        final LuxonScansProvider luxonScansProvider;
        if (continuation instanceof C01121) {
            c01121 = (C01121) continuation;
            if ((c01121.label & Integer.MIN_VALUE) != 0) {
                c01121.label -= Integer.MIN_VALUE;
            } else {
                c01121 = new C01121(continuation);
            }
        } else {
            c01121 = new C01121(continuation);
        }
        Object obj = c01121.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01121.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            String mainUrl = getMainUrl();
            String strEncode = Uri.encode(StringsKt.trim((CharSequence) str).toString());
            Intrinsics.checkNotNullExpressionValue(strEncode, "encode(...)");
            String str2 = mainUrl + "/?s=" + StringsKt.replace$default(strEncode, "%20", "+", false, 4, (Object) null) + "&post_type=wp-manga";
            c01121.L$0 = this;
            c01121.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01121, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            luxonScansProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            luxonScansProvider = (LuxonScansProvider) c01121.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.page-item-detail");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h3");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
            if (strText != null) {
                Intrinsics.checkNotNull(strText);
                Element elementSelectFirst2 = element.selectFirst("a");
                String strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("href") : null;
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    LuxonScansProvider luxonScansProvider2 = luxonScansProvider;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(luxonScansProvider2, strText, MainAPIKt.fixUrl(luxonScansProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LuxonScansProvider$search$2$1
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
                            LuxonScansProvider luxonScansProvider3 = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(luxonScansProvider3, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (hashSet.add(((SearchResponse) obj2).getUrl())) {
                arrayList2.add(obj2);
            }
        }
        return arrayList2;
    }
}
