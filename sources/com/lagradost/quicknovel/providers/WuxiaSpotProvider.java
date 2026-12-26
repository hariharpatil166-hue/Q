package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import androidx.core.text.util.LocalePreferences;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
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
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: WuxiaSpotProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010 \u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010!J\u0018\u0010\"\u001a\u0004\u0018\u00010\u00102\u0006\u0010 \u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010!J4\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\b2\b\u0010&\u001a\u0004\u0018\u00010\u00102\b\u0010'\u001a\u0004\u0018\u00010\u00102\b\u0010(\u001a\u0004\u0018\u00010\u0010H\u0096@¢\u0006\u0002\u0010)J\u001c\u0010*\u001a\b\u0012\u0004\u0012\u00020+0\u000e2\u0006\u0010,\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010!R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR&\u0010\r\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0014\u0010\u0016\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0015R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0012R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0012R\u0014\u0010\u001c\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0006¨\u0006-"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "getOrderBys", "tags", "getTags", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class WuxiaSpotProvider extends MainAPI {
    private final String name = "WuxiaSpot";
    private final int iconId = R.drawable.icon_wuxiabox;
    private final String mainUrl = "https://www.wuxiaspot.com";
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;
    private final boolean usesCloudFlareKiller = true;
    private final boolean hasMainPage = true;
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "all"), TuplesKt.to("Completed", "Completed"), TuplesKt.to("Ongoing", "Ongoing")});
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "all"), TuplesKt.to("Fan-Fic", "fan-fiction"), TuplesKt.to("Faloo", "faloo"), TuplesKt.to("Action", "action"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("CRomance", "contemporary-romance"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Eastern Fantasy", "eastern-fantasy"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Fantasy Romance", "fantasy-romance"), TuplesKt.to("Gender Bender", "gender-bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Lolicon", "lolicon"), TuplesKt.to("Magical Realism", "magical-realism"), TuplesKt.to("Martial Arts", "martial-arts"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School Life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Shounen Ai", "shounen-ai"), TuplesKt.to("Slice of Life", "slice-of-life"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Video Games", "video-games"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("Two-D", "two-dimensional"), TuplesKt.to("Erciyuan", "erciyuan"), TuplesKt.to("Game", "game"), TuplesKt.to("Military", "military"), TuplesKt.to("Urban Life", "urban-life"), TuplesKt.to("Yuri", "yuri"), TuplesKt.to("Chinese", LocalePreferences.CalendarType.CHINESE), TuplesKt.to("Japanese", "japanese"), TuplesKt.to("Hentai", "hentai"), TuplesKt.to("Isekai", "isekai"), TuplesKt.to("Magic", "magic"), TuplesKt.to("Shoujo Ai", "shoujo-ai"), TuplesKt.to("Urban", "urban"), TuplesKt.to("VR", "virtual-reality"), TuplesKt.to("Wuxia Xianxia", "wuxia_xianxia"), TuplesKt.to("Official", "official_circles"), TuplesKt.to("Sci-fi", "science_fiction"), TuplesKt.to("Thriller", "suspense_thriller"), TuplesKt.to("Travel Through Time", "travel_through_time")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("New", "newstime"), TuplesKt.to("Popular", "onclick"), TuplesKt.to("Updates", "lastdotime")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaSpotProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: WuxiaSpotProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider", f = "WuxiaSpotProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {127, 149, 165}, m = "load", n = {"this", "url", "this", "url", "title", "author", "synopsis", "cover", NotificationCompat.CATEGORY_STATUS, "bookId", "chapters", "currentPage"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "I$0"})
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaSpotProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaSpotProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaSpotProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider", f = "WuxiaSpotProvider.kt", i = {}, l = {175}, m = "loadHtml", n = {}, s = {})
    static final class C02501 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C02501(Continuation<? super C02501> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaSpotProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaSpotProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaSpotProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider", f = "WuxiaSpotProvider.kt", i = {0, 0}, l = {105}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C02511 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02511(Continuation<? super C02511> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaSpotProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaSpotProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaSpotProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider", f = "WuxiaSpotProvider.kt", i = {0, 0, 0, 1, 1, 1, 1}, l = {186, 200}, m = "search", n = {"this", "results", "currentPage", "this", "results", "searchId", "currentPage"}, s = {"L$0", "L$1", "I$0", "L$0", "L$1", "L$2", "I$0"})
    static final class C02521 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C02521(Continuation<? super C02521> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaSpotProvider.this.search(null, this);
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public String getName() {
        return this.name;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public String getMainUrl() {
        return this.mainUrl;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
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

    /* JADX WARN: Code duplicated, block: B:59:0x0154 A[PHI: r9
      0x0154: PHI (r9v4 java.lang.String) = (r9v3 java.lang.String), (r9v8 java.lang.String) binds: [B:52:0x0141, B:57:0x0151] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C02511 c02511;
        String str4;
        final WuxiaSpotProvider wuxiaSpotProvider;
        String str5 = str;
        String str6 = str2;
        String str7 = str3;
        if (continuation instanceof C02511) {
            c02511 = (C02511) continuation;
            if ((c02511.label & Integer.MIN_VALUE) != 0) {
                c02511.label -= Integer.MIN_VALUE;
            } else {
                c02511 = new C02511(continuation);
            }
        } else {
            c02511 = new C02511(continuation);
        }
        Object obj = c02511.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02511.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str8 = str7;
            if (str8 == null || str8.length() == 0 || Intrinsics.areEqual(str7, "null")) {
                str7 = "all";
            }
            String str9 = str5;
            if (str9 == null || str9.length() == 0 || Intrinsics.areEqual(str5, "null")) {
                str5 = "all";
            }
            String str10 = str6;
            if (str10 == null || str10.length() == 0 || Intrinsics.areEqual(str6, "null")) {
                str6 = "newstime";
            }
            str4 = getMainUrl() + "/list/" + str7 + "/" + str5 + "-" + str6 + "-" + i + ".html";
            Requests app = MainActivity.INSTANCE.getApp();
            c02511.L$0 = this;
            c02511.L$1 = str4;
            c02511.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 60L, null, false, null, c02511, 3838, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            wuxiaSpotProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c02511.L$1;
            wuxiaSpotProvider = (WuxiaSpotProvider) c02511.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("li.novel-item, div.novel-item, .novel-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a[title], a[href*='/novel/']");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr = elementSelectFirst.attr("title");
                Intrinsics.checkNotNull(strAttr);
                if (!(!StringsKt.isBlank(strAttr))) {
                    strAttr = null;
                }
                if (strAttr == null) {
                    Element elementSelectFirst2 = elementSelectFirst.selectFirst("h4, .novel-title, .title");
                    strAttr = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                    if (strAttr != null) {
                        String strAttr2 = elementSelectFirst.attr("href");
                        Intrinsics.checkNotNull(strAttr2);
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(wuxiaSpotProvider, strAttr, strAttr2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WuxiaSpotProvider$loadMainPage$returnValue$1$1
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
                                String str11;
                                Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                                WuxiaSpotProvider wuxiaSpotProvider2 = this.this$0;
                                Element elementSelectFirst3 = element.selectFirst("img");
                                if (elementSelectFirst3 != null) {
                                    String strAttr3 = elementSelectFirst3.attr("data-src");
                                    if (StringsKt.isBlank(strAttr3)) {
                                        strAttr3 = elementSelectFirst3.attr("src");
                                    }
                                    str11 = strAttr3;
                                } else {
                                    str11 = null;
                                }
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(wuxiaSpotProvider2, str11));
                            }
                        }, 4, null);
                    }
                } else {
                    String strAttr3 = elementSelectFirst.attr("href");
                    Intrinsics.checkNotNull(strAttr3);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(wuxiaSpotProvider, strAttr, strAttr3, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WuxiaSpotProvider$loadMainPage$returnValue$1$1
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
                            String str11;
                            Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                            WuxiaSpotProvider wuxiaSpotProvider2 = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            if (elementSelectFirst3 != null) {
                                String strAttr4 = elementSelectFirst3.attr("data-src");
                                if (StringsKt.isBlank(strAttr4)) {
                                    strAttr4 = elementSelectFirst3.attr("src");
                                }
                                str11 = strAttr4;
                            } else {
                                str11 = null;
                            }
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(wuxiaSpotProvider2, str11));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:58:0x01d5 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:59:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:62:0x01f4  */
    /* JADX WARN: Code duplicated, block: B:65:0x020a  */
    /* JADX WARN: Code duplicated, block: B:67:0x021a  */
    /* JADX WARN: Code duplicated, block: B:68:0x0220  */
    /* JADX WARN: Code duplicated, block: B:70:0x0241  */
    /* JADX WARN: Code duplicated, block: B:73:0x0255  */
    /* JADX WARN: Code duplicated, block: B:75:0x0258  */
    /* JADX WARN: Code duplicated, block: B:76:0x025b  */
    /* JADX WARN: Code duplicated, block: B:79:0x026d  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:88:0x0270 A[SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:59:0x01d6 -> B:17:0x0073). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.lagradost.quicknovel.MainAPI
    public java.lang.Object load(java.lang.String r42, kotlin.coroutines.Continuation<? super com.lagradost.quicknovel.LoadResponse> r43) {
        /*
            Method dump skipped, instruction units count: 719
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.WuxiaSpotProvider.load(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaSpotProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: WuxiaSpotProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider$load$2", f = "WuxiaSpotProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $cover;
        final /* synthetic */ String $status;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ WuxiaSpotProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, WuxiaSpotProvider wuxiaSpotProvider, String str2, String str3, String str4, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$author = str;
            this.this$0 = wuxiaSpotProvider;
            this.$cover = str2;
            this.$synopsis = str3;
            this.$status = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$author, this.this$0, this.$cover, this.$synopsis, this.$status, continuation);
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
            streamResponse.setAuthor(this.$author);
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, this.$cover));
            streamResponse.setSynopsis(this.$synopsis);
            MainAPIKt.setStatus(streamResponse, this.$status);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C02501 c02501;
        if (continuation instanceof C02501) {
            c02501 = (C02501) continuation;
            if ((c02501.label & Integer.MIN_VALUE) != 0) {
                c02501.label -= Integer.MIN_VALUE;
            } else {
                c02501 = new C02501(continuation);
            }
        } else {
            c02501 = new C02501(continuation);
        }
        Object obj = c02501.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02501.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String strFixUrl = MainAPIKt.fixUrl(this, str);
            Requests app = MainActivity.INSTANCE.getApp();
            c02501.label = 1;
            obj = Requests.get$default(app, strFixUrl, null, null, null, null, false, 0, null, 0L, null, false, null, c02501, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div.chapter-content");
        if (elementSelectFirst == null) {
            return null;
        }
        Elements elementsSelect = elementSelectFirst.select("img[src*=disable-blocker.jpg], script, div[align=center]");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            it.next().remove();
        }
        return elementSelectFirst.html();
    }

    /* JADX WARN: Code duplicated, block: B:29:0x018a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:30:0x018b  */
    /* JADX WARN: Code duplicated, block: B:34:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:36:0x01c5  */
    /* JADX WARN: Code duplicated, block: B:37:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:39:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:41:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:42:0x01fa  */
    /* JADX WARN: Code duplicated, block: B:45:0x0200  */
    /* JADX WARN: Code duplicated, block: B:46:0x0202  */
    /* JADX WARN: Code duplicated, block: B:48:0x020a  */
    /* JADX WARN: Code duplicated, block: B:50:0x021b  */
    /* JADX WARN: Code duplicated, block: B:52:0x0225  */
    /* JADX WARN: Code duplicated, block: B:55:0x023b  */
    /* JADX WARN: Code duplicated, block: B:59:0x024d  */
    /* JADX WARN: Code duplicated, block: B:63:0x023e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:30:0x018b -> B:31:0x0193). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.lagradost.quicknovel.MainAPI
    public java.lang.Object search(java.lang.String r44, kotlin.coroutines.Continuation<? super java.util.List<com.lagradost.quicknovel.SearchResponse>> r45) {
        /*
            Method dump skipped, instruction units count: 609
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.WuxiaSpotProvider.search(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
