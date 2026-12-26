package com.lagradost.quicknovel.providers;

import android.util.Log;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.JsonPointer;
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
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: SonicMTLProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u001bJ\u0018\u0010\u001c\u001a\u0004\u0018\u00010\f2\u0006\u0010\u001a\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u001bJ4\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\b2\b\u0010 \u001a\u0004\u0018\u00010\f2\b\u0010!\u001a\u0004\u0018\u00010\f2\b\u0010\"\u001a\u0004\u0018\u00010\fH\u0096@¢\u0006\u0002\u0010#J\u0012\u0010$\u001a\u0004\u0018\u00010%2\u0006\u0010&\u001a\u00020'H\u0002J\u001c\u0010(\u001a\b\u0012\u0004\u0012\u00020)0\u00122\u0006\u0010*\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u001bJ\f\u0010+\u001a\u00020\f*\u00020\fH\u0002J\u000e\u0010,\u001a\u0004\u0018\u00010\f*\u00020'H\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR&\u0010\u0011\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u00130\u0012X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R&\u0010\u0016\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u00130\u0012X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0015¨\u0006-"}, d2 = {"Lcom/lagradost/quicknovel/providers/SonicMTLProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "tags", "getTags", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseChapterElement", "Lcom/lagradost/quicknovel/ChapterData;", "element", "Lorg/jsoup/nodes/Element;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "cleanUrl", "getSafeImg", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class SonicMTLProvider extends MainAPI {
    private final String name = "SonicMTL";
    private final String mainUrl = "https://www.sonicmtl.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_sonicmtl;
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Action", "action"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Cooking", "cooking"), TuplesKt.to("Detective", "detective"), TuplesKt.to("Doujinshi", "doujinshi"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Fan-Fiction", "fan-fiction"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Gender Bender", "gender-bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Live action", "live-action"), TuplesKt.to("Manga", "manga"), TuplesKt.to("Manhua", "manhua"), TuplesKt.to("Manhwa", "manhwa"), TuplesKt.to("Martial Arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("One shot", "one-shot"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School Life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shoujo Ai", "shoujo-ai"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Shounen Ai", "shounen-ai"), TuplesKt.to("Slice of Life", "slice-of-life"), TuplesKt.to("Smut", "smut"), TuplesKt.to("Soft Yaoi", "soft-yaoi"), TuplesKt.to("Soft Yuri", "soft-yuri"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Urban Life", "urban-life"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("Yuri", "yuri")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Relevance", ""), TuplesKt.to("Latest", "latest"), TuplesKt.to("A-Z", "alphabet"), TuplesKt.to("Rating", "rating"), TuplesKt.to("Trending", "trending"), TuplesKt.to("Most Views", "views"), TuplesKt.to("New", "new-manga")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SonicMTLProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: SonicMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SonicMTLProvider", f = "SonicMTLProvider.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2}, l = {89, 113, 123, 142}, m = "load", n = {"this", "url", "fullUrl", "this", "url", "fullUrl", "response", "name", "novelId", "chapterList", "ajaxHeaders", "this", "url", "fullUrl", "response", "name", "chapterList"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SonicMTLProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SonicMTLProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SonicMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SonicMTLProvider", f = "SonicMTLProvider.kt", i = {}, l = {157}, m = "loadHtml", n = {}, s = {})
    static final class C01821 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01821(Continuation<? super C01821> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SonicMTLProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SonicMTLProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SonicMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SonicMTLProvider", f = "SonicMTLProvider.kt", i = {0, 0}, l = {58}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01831 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01831(Continuation<? super C01831> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SonicMTLProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SonicMTLProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SonicMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SonicMTLProvider", f = "SonicMTLProvider.kt", i = {0}, l = {70}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01841 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01841(Continuation<? super C01841> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SonicMTLProvider.this.search(null, this);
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
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getSafeImg(Element element) {
        Element elementSelectFirst = element.selectFirst("img");
        if (elementSelectFirst == null) {
            return null;
        }
        String strAttr = elementSelectFirst.attr("data-src");
        Intrinsics.checkNotNull(strAttr);
        if (strAttr.length() <= 0) {
            strAttr = null;
        }
        if (strAttr != null) {
            return strAttr;
        }
        String strAttr2 = elementSelectFirst.attr("data-lazy-src");
        Intrinsics.checkNotNull(strAttr2);
        String str = strAttr2.length() > 0 ? strAttr2 : null;
        return str == null ? elementSelectFirst.attr("src") : str;
    }

    private final String cleanUrl(String str) {
        return StringsKt.removePrefix(StringsKt.replace$default(StringsKt.replace$default(str, "https://www.sonicmtl.com", "", false, 4, (Object) null), "https://sonicmtl.com", "", false, 4, (Object) null), (CharSequence) "/");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01831 c01831;
        String str4;
        final SonicMTLProvider sonicMTLProvider;
        SearchResponse searchResponseNewSearchResponse$default;
        if (continuation instanceof C01831) {
            c01831 = (C01831) continuation;
            if ((c01831.label & Integer.MIN_VALUE) != 0) {
                c01831.label -= Integer.MIN_VALUE;
            } else {
                c01831 = new C01831(continuation);
            }
        } else {
            c01831 = new C01831(continuation);
        }
        Object obj = c01831.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01831.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (str3 == null || Intrinsics.areEqual(str3, "All")) {
                str4 = getMainUrl() + "/page/" + i + "/?s=&post_type=wp-manga&m_orderby=" + (str2 != null ? str2 : "views");
            } else {
                str4 = getMainUrl() + "/page/" + i + "/?s=&post_type=wp-manga&genre[]=" + str3 + "&m_orderby=" + (str2 != null ? str2 : "views");
            }
            Requests app = MainActivity.INSTANCE.getApp();
            c01831.L$0 = this;
            c01831.L$1 = str4;
            c01831.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c01831, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            sonicMTLProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01831.L$1;
            sonicMTLProvider = (SonicMTLProvider) c01831.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select(".c-tabs-item__content, .page-item-detail");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(".post-title a, .manga-title a");
            if (elementSelectFirst == null) {
                searchResponseNewSearchResponse$default = null;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String strAttr = elementSelectFirst.attr("href");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(sonicMTLProvider, strText, sonicMTLProvider.cleanUrl(strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.SonicMTLProvider$loadMainPage$novels$1$1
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
                        SonicMTLProvider sonicMTLProvider2 = this.this$0;
                        Element element2 = element;
                        Intrinsics.checkNotNullExpressionValue(element2, "$element");
                        newSearchResponse.setPosterUrl(sonicMTLProvider2.getSafeImg(element2));
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01841 c01841;
        final SonicMTLProvider sonicMTLProvider;
        SearchResponse searchResponseNewSearchResponse$default;
        if (continuation instanceof C01841) {
            c01841 = (C01841) continuation;
            if ((c01841.label & Integer.MIN_VALUE) != 0) {
                c01841.label -= Integer.MIN_VALUE;
            } else {
                c01841 = new C01841(continuation);
            }
        } else {
            c01841 = new C01841(continuation);
        }
        Object obj = c01841.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01841.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/?s=" + URLEncoder.encode(str, "UTF-8") + "&post_type=wp-manga";
            Requests app = MainActivity.INSTANCE.getApp();
            c01841.L$0 = this;
            c01841.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01841, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            sonicMTLProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            sonicMTLProvider = (SonicMTLProvider) c01841.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select(".c-tabs-item__content, .page-item-detail");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(".post-title a, .manga-title a");
            if (elementSelectFirst == null) {
                searchResponseNewSearchResponse$default = null;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String strAttr = elementSelectFirst.attr("href");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(sonicMTLProvider, strText, sonicMTLProvider.cleanUrl(strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.SonicMTLProvider$search$2$1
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
                        SonicMTLProvider sonicMTLProvider2 = this.this$0;
                        Element element2 = element;
                        Intrinsics.checkNotNullExpressionValue(element2, "$element");
                        newSearchResponse.setPosterUrl(sonicMTLProvider2.getSafeImg(element2));
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    private final ChapterData parseChapterElement(Element element) {
        Element elementSelectFirst = element.selectFirst("a");
        if (elementSelectFirst == null) {
            return null;
        }
        String strText = elementSelectFirst.text();
        Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
        String string = StringsKt.trim((CharSequence) strText).toString();
        String strAttr = elementSelectFirst.attr("href");
        Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
        String strCleanUrl = cleanUrl(strAttr);
        if (strCleanUrl.length() == 0 || Intrinsics.areEqual(strCleanUrl, "#")) {
            return null;
        }
        return MainAPIKt.newChapterData$default(this, string, strCleanUrl, false, null, 12, null);
    }

    /* JADX WARN: Code duplicated, block: B:103:0x038f  */
    /* JADX WARN: Code duplicated, block: B:105:0x03ab A[Catch: Exception -> 0x0389, TryCatch #5 {Exception -> 0x0389, blocks: (B:98:0x037e, B:105:0x03ab, B:107:0x03b3, B:108:0x03b9, B:110:0x03bf, B:112:0x03ce), top: B:147:0x037e }] */
    /* JADX WARN: Code duplicated, block: B:110:0x03bf A[Catch: Exception -> 0x0389, TryCatch #5 {Exception -> 0x0389, blocks: (B:98:0x037e, B:105:0x03ab, B:107:0x03b3, B:108:0x03b9, B:110:0x03bf, B:112:0x03ce), top: B:147:0x037e }] */
    /* JADX WARN: Code duplicated, block: B:128:0x043e  */
    /* JADX WARN: Code duplicated, block: B:133:0x0485 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:134:0x0486 A[PHI: r2
      0x0486: PHI (r2v41 java.lang.Object) = (r2v38 java.lang.Object), (r2v1 java.lang.Object) binds: [B:132:0x0483, B:14:0x003c] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:153:0x02cc A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:156:0x03ce A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:158:0x03b9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:160:0x044f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:163:0x0438 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:61:0x01b0 A[PHI: r7
      0x01b0: PHI (r7v5 java.lang.String) = (r7v4 java.lang.String), (r7v7 java.lang.String), (r7v9 java.lang.String) binds: [B:51:0x018b, B:56:0x019d, B:59:0x01a7] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:87:0x02d4 A[Catch: Exception -> 0x02e1, TRY_LEAVE, TryCatch #8 {Exception -> 0x02e1, blocks: (B:85:0x02cc, B:87:0x02d4), top: B:153:0x02cc }] */
    /* JADX WARN: Code duplicated, block: B:91:0x02eb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:92:0x02ed A[Catch: Exception -> 0x03d4, TRY_ENTER, TRY_LEAVE, TryCatch #7 {Exception -> 0x03d4, blocks: (B:83:0x02b3, B:92:0x02ed), top: B:151:0x02b3 }] */
    /* JADX WARN: Code duplicated, block: B:96:0x0371 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:97:0x0372  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        char c;
        Object obj;
        Object obj2;
        SonicMTLProvider sonicMTLProvider;
        String str2;
        String str3;
        String strText;
        String string;
        String strAttr;
        Document document;
        SonicMTLProvider sonicMTLProvider2;
        String str4;
        Object obj3;
        List list;
        String str5;
        String str6;
        SonicMTLProvider sonicMTLProvider3;
        Document document2;
        String str7;
        List list2;
        String str8;
        String str9;
        Object obj4;
        Object obj5;
        Map map;
        char c2;
        Object obj6;
        String str10;
        SonicMTLProvider sonicMTLProvider4;
        List list3;
        String str11;
        Document document3;
        String str12;
        Object obj7;
        SonicMTLProvider sonicMTLProvider5;
        String str13;
        String text;
        Document document4;
        Object objPost$default;
        HashSet hashSet;
        ArrayList arrayList;
        Elements elementsSelect;
        ChapterData chapterElement;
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
            if (i != 1) {
                if (i == 2) {
                    Map map2 = (Map) anonymousClass1.L$7;
                    list2 = (List) anonymousClass1.L$6;
                    String str14 = (String) anonymousClass1.L$5;
                    String str15 = (String) anonymousClass1.L$4;
                    Document document5 = (Document) anonymousClass1.L$3;
                    String str16 = (String) anonymousClass1.L$2;
                    String str17 = (String) anonymousClass1.L$1;
                    SonicMTLProvider sonicMTLProvider6 = (SonicMTLProvider) anonymousClass1.L$0;
                    try {
                        ResultKt.throwOnFailure(objNewStreamResponse$default);
                        map = map2;
                        strAttr = str14;
                        c2 = 0;
                        obj4 = "action";
                        obj5 = "manga_get_chapters";
                        c = 1;
                        list3 = list2;
                        obj6 = coroutine_suspended;
                        sonicMTLProvider4 = sonicMTLProvider6;
                        str11 = str15;
                        document3 = document5;
                        str12 = str16;
                        str10 = str17;
                        try {
                            text = ((NiceResponse) objNewStreamResponse$default).getText();
                            if (!Intrinsics.areEqual(StringsKt.trim((CharSequence) text).toString(), "0")) {
                                try {
                                    if (text.length() > 50) {
                                        document4 = Jsoup.parse(text);
                                        document2 = document3;
                                        list2 = list3;
                                        obj7 = obj6;
                                        sonicMTLProvider3 = sonicMTLProvider4;
                                        str6 = str10;
                                        str7 = str12;
                                        str8 = str11;
                                    } else if (strAttr != null) {
                                        Requests app = MainActivity.INSTANCE.getApp();
                                        String str18 = sonicMTLProvider4.getMainUrl() + "/wp-admin/admin-ajax.php";
                                        Pair[] pairArr = new Pair[2];
                                        pairArr[c2] = TuplesKt.to(obj4, obj5);
                                        pairArr[c] = TuplesKt.to("manga", strAttr);
                                        Map mapMapOf = MapsKt.mapOf(pairArr);
                                        anonymousClass1.L$0 = sonicMTLProvider4;
                                        anonymousClass1.L$1 = str10;
                                        anonymousClass1.L$2 = str12;
                                        anonymousClass1.L$3 = document3;
                                        anonymousClass1.L$4 = str11;
                                        anonymousClass1.L$5 = list3;
                                        anonymousClass1.L$6 = null;
                                        anonymousClass1.L$7 = null;
                                        anonymousClass1.label = 3;
                                        sonicMTLProvider5 = sonicMTLProvider4;
                                        str13 = str10;
                                        str4 = str12;
                                        document = document3;
                                        str5 = str11;
                                        list = list3;
                                        obj7 = obj6;
                                        try {
                                            objPost$default = Requests.post$default(app, str18, map, null, null, null, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 65500, null);
                                            if (objPost$default == obj7) {
                                                return obj7;
                                            }
                                            sonicMTLProvider3 = sonicMTLProvider5;
                                            str6 = str13;
                                            list2 = list;
                                            str8 = str5;
                                            document2 = document;
                                            str7 = str4;
                                            document4 = Jsoup.parse(((NiceResponse) objPost$default).getText());
                                        } catch (Exception e) {
                                            e = e;
                                            obj3 = obj7;
                                            sonicMTLProvider3 = sonicMTLProvider5;
                                            str6 = str13;
                                            list2 = list;
                                            str8 = str5;
                                            document2 = document;
                                            str7 = str4;
                                            Log.e("SonicMTL", "AJAX failed for " + str7 + ": " + e.getMessage());
                                        }
                                    } else {
                                        Document document6 = document3;
                                        obj7 = obj6;
                                        sonicMTLProvider3 = sonicMTLProvider4;
                                        str6 = str10;
                                        list2 = list3;
                                        str8 = str11;
                                        document2 = document6;
                                        str7 = str12;
                                        document4 = null;
                                    }
                                } catch (Exception e2) {
                                    e = e2;
                                    document2 = document3;
                                    list2 = list3;
                                    sonicMTLProvider3 = sonicMTLProvider4;
                                    str7 = str12;
                                    str8 = str11;
                                    obj3 = obj6;
                                    str6 = str10;
                                    Log.e("SonicMTL", "AJAX failed for " + str7 + ": " + e.getMessage());
                                }
                            } else if (strAttr != null) {
                                Requests app2 = MainActivity.INSTANCE.getApp();
                                String str19 = sonicMTLProvider4.getMainUrl() + "/wp-admin/admin-ajax.php";
                                Pair[] pairArr2 = new Pair[2];
                                pairArr2[c2] = TuplesKt.to(obj4, obj5);
                                pairArr2[c] = TuplesKt.to("manga", strAttr);
                                Map mapMapOf2 = MapsKt.mapOf(pairArr2);
                                anonymousClass1.L$0 = sonicMTLProvider4;
                                anonymousClass1.L$1 = str10;
                                anonymousClass1.L$2 = str12;
                                anonymousClass1.L$3 = document3;
                                anonymousClass1.L$4 = str11;
                                anonymousClass1.L$5 = list3;
                                anonymousClass1.L$6 = null;
                                anonymousClass1.L$7 = null;
                                anonymousClass1.label = 3;
                                sonicMTLProvider5 = sonicMTLProvider4;
                                str13 = str10;
                                str4 = str12;
                                document = document3;
                                str5 = str11;
                                list = list3;
                                obj7 = obj6;
                                objPost$default = Requests.post$default(app2, str19, map, null, null, null, mapMapOf2, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 65500, null);
                                if (objPost$default == obj7) {
                                    return obj7;
                                }
                                sonicMTLProvider3 = sonicMTLProvider5;
                                str6 = str13;
                                list2 = list;
                                str8 = str5;
                                document2 = document;
                                str7 = str4;
                                document4 = Jsoup.parse(((NiceResponse) objPost$default).getText());
                            } else {
                                Document document7 = document3;
                                obj7 = obj6;
                                sonicMTLProvider3 = sonicMTLProvider4;
                                str6 = str10;
                                list2 = list3;
                                str8 = str11;
                                document2 = document7;
                                str7 = str12;
                                document4 = null;
                            }
                            if (document4 != null) {
                                for (Element element : elementsSelect) {
                                    Intrinsics.checkNotNull(element);
                                    chapterElement = sonicMTLProvider3.parseChapterElement(element);
                                    if (chapterElement != null) {
                                        list2.add(chapterElement);
                                    }
                                }
                            }
                            obj3 = obj7;
                        } catch (Exception e3) {
                            e = e3;
                            document = document3;
                            str5 = str11;
                            list = list3;
                            obj7 = obj6;
                            sonicMTLProvider5 = sonicMTLProvider4;
                            str13 = str10;
                            str4 = str12;
                        }
                    } catch (Exception e4) {
                        e = e4;
                        obj3 = coroutine_suspended;
                        str6 = str17;
                        str8 = str15;
                        document2 = document5;
                        str7 = str16;
                        sonicMTLProvider3 = sonicMTLProvider6;
                    }
                    String str20 = str8;
                    String str21 = str6;
                    hashSet = new HashSet();
                    arrayList = new ArrayList();
                    for (Object obj8 : list2) {
                        if (hashSet.add(((ChapterData) obj8).getUrl())) {
                            arrayList.add(obj8);
                        }
                    }
                    List listReversed = CollectionsKt.reversed(arrayList);
                    AnonymousClass4 anonymousClass4 = new AnonymousClass4(document2, sonicMTLProvider3, null);
                    anonymousClass1.L$0 = null;
                    anonymousClass1.L$1 = null;
                    anonymousClass1.L$2 = null;
                    anonymousClass1.L$3 = null;
                    anonymousClass1.L$4 = null;
                    anonymousClass1.L$5 = null;
                    anonymousClass1.L$6 = null;
                    anonymousClass1.L$7 = null;
                    anonymousClass1.label = 4;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(sonicMTLProvider3, str20, str21, listReversed, false, anonymousClass4, anonymousClass1, 8, null);
                    if (objNewStreamResponse$default == obj3) {
                        return obj3;
                    }
                } else if (i == 3) {
                    list2 = (List) anonymousClass1.L$5;
                    str8 = (String) anonymousClass1.L$4;
                    document2 = (Document) anonymousClass1.L$3;
                    str7 = (String) anonymousClass1.L$2;
                    str6 = (String) anonymousClass1.L$1;
                    sonicMTLProvider3 = (SonicMTLProvider) anonymousClass1.L$0;
                    try {
                        ResultKt.throwOnFailure(objNewStreamResponse$default);
                        objPost$default = objNewStreamResponse$default;
                        obj7 = coroutine_suspended;
                        try {
                            document4 = Jsoup.parse(((NiceResponse) objPost$default).getText());
                            if (document4 != null && (elementsSelect = document4.select(".wp-manga-chapter, li.chapter-li")) != null) {
                                while (r0.hasNext()) {
                                    Intrinsics.checkNotNull(element);
                                    chapterElement = sonicMTLProvider3.parseChapterElement(element);
                                    if (chapterElement != null) {
                                        list2.add(chapterElement);
                                    }
                                }
                            }
                            obj3 = obj7;
                        } catch (Exception e5) {
                            e = e5;
                            obj3 = obj7;
                            Log.e("SonicMTL", "AJAX failed for " + str7 + ": " + e.getMessage());
                        }
                    } catch (Exception e6) {
                        e = e6;
                        obj3 = coroutine_suspended;
                        Log.e("SonicMTL", "AJAX failed for " + str7 + ": " + e.getMessage());
                    }
                    String str22 = str8;
                    String str23 = str6;
                    hashSet = new HashSet();
                    arrayList = new ArrayList();
                    while (r4.hasNext()) {
                        if (hashSet.add(((ChapterData) obj8).getUrl())) {
                            arrayList.add(obj8);
                        }
                    }
                    List listReversed2 = CollectionsKt.reversed(arrayList);
                    AnonymousClass4 anonymousClass5 = new AnonymousClass4(document2, sonicMTLProvider3, null);
                    anonymousClass1.L$0 = null;
                    anonymousClass1.L$1 = null;
                    anonymousClass1.L$2 = null;
                    anonymousClass1.L$3 = null;
                    anonymousClass1.L$4 = null;
                    anonymousClass1.L$5 = null;
                    anonymousClass1.L$6 = null;
                    anonymousClass1.L$7 = null;
                    anonymousClass1.label = 4;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(sonicMTLProvider3, str22, str23, listReversed2, false, anonymousClass5, anonymousClass1, 8, null);
                    if (objNewStreamResponse$default == obj3) {
                        return obj3;
                    }
                } else {
                    if (i != 4) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(objNewStreamResponse$default);
                }
                Log.e("SonicMTL", "AJAX failed for " + str7 + ": " + e.getMessage());
                String str24 = str8;
                String str25 = str6;
                hashSet = new HashSet();
                arrayList = new ArrayList();
                while (r4.hasNext()) {
                    if (hashSet.add(((ChapterData) obj8).getUrl())) {
                        arrayList.add(obj8);
                    }
                }
                List listReversed3 = CollectionsKt.reversed(arrayList);
                AnonymousClass4 anonymousClass6 = new AnonymousClass4(document2, sonicMTLProvider3, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.L$6 = null;
                anonymousClass1.L$7 = null;
                anonymousClass1.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(sonicMTLProvider3, str24, str25, listReversed3, false, anonymousClass6, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj3) {
                    return obj3;
                }
            } else {
                String str26 = (String) anonymousClass1.L$2;
                String str27 = (String) anonymousClass1.L$1;
                SonicMTLProvider sonicMTLProvider7 = (SonicMTLProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                sonicMTLProvider = sonicMTLProvider7;
                c = 1;
                str2 = str26;
                obj = objNewStreamResponse$default;
                str3 = str27;
            }
            return objNewStreamResponse$default;
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        String str28 = StringsKt.startsWith$default(str, "http", false, 2, (Object) null) ? str : getMainUrl() + "/" + StringsKt.trim(str, JsonPointer.SEPARATOR) + "/";
        Requests app3 = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str;
        anonymousClass1.L$2 = str28;
        anonymousClass1.label = 1;
        c = 1;
        obj = Requests.get$default(app3, str28, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        sonicMTLProvider = this;
        str2 = str28;
        str3 = str;
        Document document8 = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst = document8.selectFirst(".post-title h1, #manga-title h1");
        if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null || (string = StringsKt.trim((CharSequence) strText).toString()) == null) {
            return null;
        }
        Element elementSelectFirst2 = document8.selectFirst("input.rating-post-id");
        if (elementSelectFirst2 == null || (strAttr = elementSelectFirst2.attr("value")) == null) {
            Element elementSelectFirst3 = document8.selectFirst(".rating-post-id");
            String strAttr2 = elementSelectFirst3 != null ? elementSelectFirst3.attr("value") : null;
            if (strAttr2 != null) {
                strAttr = strAttr2;
            } else {
                Element elementSelectFirst4 = document8.selectFirst("#manga-chapters-holder");
                strAttr2 = elementSelectFirst4 != null ? elementSelectFirst4.attr("data-id") : null;
                if (strAttr2 != null) {
                    strAttr = strAttr2;
                } else {
                    Element elementSelectFirst5 = document8.selectFirst(".wp-manga-action-button");
                    if (elementSelectFirst5 != null) {
                        strAttr2 = elementSelectFirst5.attr("data-post");
                        strAttr = strAttr2;
                    } else {
                        strAttr = null;
                    }
                }
            }
        }
        ArrayList arrayList2 = new ArrayList();
        Elements elementsSelect2 = document8.select(".wp-manga-chapter");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        for (Element element2 : elementsSelect2) {
            Intrinsics.checkNotNull(element2);
            ChapterData chapterElement2 = sonicMTLProvider.parseChapterElement(element2);
            if (chapterElement2 != null) {
                arrayList2.add(chapterElement2);
            }
        }
        try {
            Pair[] pairArr3 = new Pair[2];
            pairArr3[0] = TuplesKt.to("Referer", str2);
            pairArr3[c] = TuplesKt.to("X-Requested-With", "XMLHttpRequest");
            Map mapMapOf3 = MapsKt.mapOf(pairArr3);
            if (StringsKt.endsWith$default(str2, "/", false, 2, (Object) null)) {
                try {
                    str9 = str2 + "ajax/chapters/";
                } catch (Exception e7) {
                    e = e7;
                    document2 = document8;
                    sonicMTLProvider3 = sonicMTLProvider;
                    str7 = str2;
                    obj3 = obj2;
                    list2 = arrayList2;
                    str8 = string;
                    str6 = str3;
                }
            } else {
                str9 = str2 + "/ajax/chapters/";
            }
            String str29 = str9;
            Requests app4 = MainActivity.INSTANCE.getApp();
            Map mapMapOf4 = MapsKt.mapOf(TuplesKt.to("action", "manga_get_chapters"));
            anonymousClass1.L$0 = sonicMTLProvider;
            anonymousClass1.L$1 = str3;
            anonymousClass1.L$2 = str2;
            anonymousClass1.L$3 = document8;
            anonymousClass1.L$4 = string;
            anonymousClass1.L$5 = strAttr;
            anonymousClass1.L$6 = arrayList2;
            anonymousClass1.L$7 = mapMapOf3;
            anonymousClass1.label = 2;
            obj4 = "action";
            obj5 = "manga_get_chapters";
            map = mapMapOf3;
            c2 = 0;
            list = arrayList2;
            str5 = string;
            document = document8;
            sonicMTLProvider2 = sonicMTLProvider;
            str4 = str2;
            Object obj9 = obj2;
            try {
                Object objPost$default2 = Requests.post$default(app4, str29, map, null, null, null, mapMapOf4, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 65500, null);
                obj6 = obj9;
                if (objPost$default2 == obj6) {
                    return obj6;
                }
                str10 = str3;
                objNewStreamResponse$default = objPost$default2;
                sonicMTLProvider4 = sonicMTLProvider2;
                list3 = list;
                str11 = str5;
                document3 = document;
                str12 = str4;
                text = ((NiceResponse) objNewStreamResponse$default).getText();
                if (!Intrinsics.areEqual(StringsKt.trim((CharSequence) text).toString(), "0")) {
                    if (text.length() > 50) {
                        document4 = Jsoup.parse(text);
                        document2 = document3;
                        list2 = list3;
                        obj7 = obj6;
                        sonicMTLProvider3 = sonicMTLProvider4;
                        str6 = str10;
                        str7 = str12;
                        str8 = str11;
                    } else if (strAttr != null) {
                        Requests app5 = MainActivity.INSTANCE.getApp();
                        String str110 = sonicMTLProvider4.getMainUrl() + "/wp-admin/admin-ajax.php";
                        Pair[] pairArr4 = new Pair[2];
                        pairArr4[c2] = TuplesKt.to(obj4, obj5);
                        pairArr4[c] = TuplesKt.to("manga", strAttr);
                        Map mapMapOf5 = MapsKt.mapOf(pairArr4);
                        anonymousClass1.L$0 = sonicMTLProvider4;
                        anonymousClass1.L$1 = str10;
                        anonymousClass1.L$2 = str12;
                        anonymousClass1.L$3 = document3;
                        anonymousClass1.L$4 = str11;
                        anonymousClass1.L$5 = list3;
                        anonymousClass1.L$6 = null;
                        anonymousClass1.L$7 = null;
                        anonymousClass1.label = 3;
                        sonicMTLProvider5 = sonicMTLProvider4;
                        str13 = str10;
                        str4 = str12;
                        document = document3;
                        str5 = str11;
                        list = list3;
                        obj7 = obj6;
                        objPost$default = Requests.post$default(app5, str110, map, null, null, null, mapMapOf5, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 65500, null);
                        if (objPost$default == obj7) {
                            return obj7;
                        }
                        sonicMTLProvider3 = sonicMTLProvider5;
                        str6 = str13;
                        list2 = list;
                        str8 = str5;
                        document2 = document;
                        str7 = str4;
                        document4 = Jsoup.parse(((NiceResponse) objPost$default).getText());
                    } else {
                        Document document9 = document3;
                        obj7 = obj6;
                        sonicMTLProvider3 = sonicMTLProvider4;
                        str6 = str10;
                        list2 = list3;
                        str8 = str11;
                        document2 = document9;
                        str7 = str12;
                        document4 = null;
                    }
                } else if (strAttr != null) {
                    Requests app6 = MainActivity.INSTANCE.getApp();
                    String str111 = sonicMTLProvider4.getMainUrl() + "/wp-admin/admin-ajax.php";
                    Pair[] pairArr5 = new Pair[2];
                    pairArr5[c2] = TuplesKt.to(obj4, obj5);
                    pairArr5[c] = TuplesKt.to("manga", strAttr);
                    Map mapMapOf6 = MapsKt.mapOf(pairArr5);
                    anonymousClass1.L$0 = sonicMTLProvider4;
                    anonymousClass1.L$1 = str10;
                    anonymousClass1.L$2 = str12;
                    anonymousClass1.L$3 = document3;
                    anonymousClass1.L$4 = str11;
                    anonymousClass1.L$5 = list3;
                    anonymousClass1.L$6 = null;
                    anonymousClass1.L$7 = null;
                    anonymousClass1.label = 3;
                    sonicMTLProvider5 = sonicMTLProvider4;
                    str13 = str10;
                    str4 = str12;
                    document = document3;
                    str5 = str11;
                    list = list3;
                    obj7 = obj6;
                    objPost$default = Requests.post$default(app6, str111, map, null, null, null, mapMapOf6, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 65500, null);
                    if (objPost$default == obj7) {
                        return obj7;
                    }
                    sonicMTLProvider3 = sonicMTLProvider5;
                    str6 = str13;
                    list2 = list;
                    str8 = str5;
                    document2 = document;
                    str7 = str4;
                    document4 = Jsoup.parse(((NiceResponse) objPost$default).getText());
                } else {
                    Document document10 = document3;
                    obj7 = obj6;
                    sonicMTLProvider3 = sonicMTLProvider4;
                    str6 = str10;
                    list2 = list3;
                    str8 = str11;
                    document2 = document10;
                    str7 = str12;
                    document4 = null;
                }
                if (document4 != null) {
                    while (r0.hasNext()) {
                        Intrinsics.checkNotNull(element);
                        chapterElement = sonicMTLProvider3.parseChapterElement(element);
                        if (chapterElement != null) {
                            list2.add(chapterElement);
                        }
                    }
                }
                obj3 = obj7;
                String str210 = str8;
                String str211 = str6;
                hashSet = new HashSet();
                arrayList = new ArrayList();
                while (r4.hasNext()) {
                    if (hashSet.add(((ChapterData) obj8).getUrl())) {
                        arrayList.add(obj8);
                    }
                }
                List listReversed4 = CollectionsKt.reversed(arrayList);
                AnonymousClass4 anonymousClass7 = new AnonymousClass4(document2, sonicMTLProvider3, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.L$6 = null;
                anonymousClass1.L$7 = null;
                anonymousClass1.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(sonicMTLProvider3, str210, str211, listReversed4, false, anonymousClass7, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj3) {
                    return obj3;
                }
                return objNewStreamResponse$default;
            } catch (Exception e8) {
                e = e8;
                obj3 = obj9;
                str6 = str3;
                sonicMTLProvider3 = sonicMTLProvider2;
                list2 = list;
                str8 = str5;
                document2 = document;
                str7 = str4;
                Log.e("SonicMTL", "AJAX failed for " + str7 + ": " + e.getMessage());
                String str212 = str8;
                String str213 = str6;
                hashSet = new HashSet();
                arrayList = new ArrayList();
                while (r4.hasNext()) {
                    if (hashSet.add(((ChapterData) obj8).getUrl())) {
                        arrayList.add(obj8);
                    }
                }
                List listReversed5 = CollectionsKt.reversed(arrayList);
                AnonymousClass4 anonymousClass8 = new AnonymousClass4(document2, sonicMTLProvider3, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.L$6 = null;
                anonymousClass1.L$7 = null;
                anonymousClass1.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(sonicMTLProvider3, str212, str213, listReversed5, false, anonymousClass8, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj3) {
                    return obj3;
                }
                return objNewStreamResponse$default;
            }
        } catch (Exception e9) {
            e = e9;
            document = document8;
            sonicMTLProvider2 = sonicMTLProvider;
            str4 = str2;
            obj3 = obj2;
            list = arrayList2;
            str5 = string;
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SonicMTLProvider$load$4, reason: invalid class name */
    /* JADX INFO: compiled from: SonicMTLProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SonicMTLProvider$load$4", f = "SonicMTLProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $response;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ SonicMTLProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(Document document, SonicMTLProvider sonicMTLProvider, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$response = document;
            this.this$0 = sonicMTLProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = new AnonymousClass4(this.$response, this.this$0, continuation);
            anonymousClass4.L$0 = obj;
            return anonymousClass4;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass4) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:41:0x00d1  */
        /* JADX WARN: Code duplicated, block: B:45:0x00dd  */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            String lowerCase;
            String strText;
            String strText2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            Element elementSelectFirst = this.$response.selectFirst(".summary_image img");
            ReleaseStatus releaseStatus = null;
            streamResponse.setPosterUrl(elementSelectFirst != null ? this.this$0.getSafeImg(elementSelectFirst) : null);
            Element elementSelectFirst2 = this.$response.selectFirst(".summary__content, #tab-manga-about");
            streamResponse.setSynopsis((elementSelectFirst2 == null || (strText2 = elementSelectFirst2.text()) == null) ? null : StringsKt.trim((CharSequence) strText2).toString());
            Element elementSelectFirst3 = this.$response.selectFirst(".author-content a, .manga-author a");
            streamResponse.setAuthor(elementSelectFirst3 != null ? elementSelectFirst3.text() : null);
            Elements elementsSelect = this.$response.select(".genres-content a, .manga-genres a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            Elements elements = elementsSelect;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
            Iterator<Element> it = elements.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().text());
            }
            streamResponse.setTags(arrayList);
            Element elementSelectFirst4 = this.$response.selectFirst(".post-status .summary-content, .manga-status");
            if (elementSelectFirst4 == null || (strText = elementSelectFirst4.text()) == null) {
                lowerCase = null;
            } else {
                lowerCase = strText.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            }
            if (lowerCase != null) {
                switch (lowerCase.hashCode()) {
                    case -1402931637:
                        if (lowerCase.equals("completed")) {
                            releaseStatus = ReleaseStatus.Completed;
                        }
                        break;
                    case -1318566021:
                        if (lowerCase.equals("ongoing")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        }
                        break;
                    case 100571:
                        if (lowerCase.equals("end")) {
                            releaseStatus = ReleaseStatus.Completed;
                        }
                        break;
                    case 406421644:
                        if (lowerCase.equals("on-going")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        }
                        break;
                }
            }
            streamResponse.setStatus(releaseStatus);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01821 c01821;
        String str2 = str;
        if (continuation instanceof C01821) {
            c01821 = (C01821) continuation;
            if ((c01821.label & Integer.MIN_VALUE) != 0) {
                c01821.label -= Integer.MIN_VALUE;
            } else {
                c01821 = new C01821(continuation);
            }
        } else {
            c01821 = new C01821(continuation);
        }
        Object obj = c01821.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01821.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (!StringsKt.startsWith$default(str2, "http", false, 2, (Object) null)) {
                str2 = getMainUrl() + "/" + StringsKt.trim(str2, JsonPointer.SEPARATOR) + "/";
            }
            Requests app = MainActivity.INSTANCE.getApp();
            c01821.label = 1;
            Object obj2 = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01821, 4094, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst(".reading-content, .text-left, .entry-content");
        if (elementSelectFirst == null) {
            return 0;
        }
        elementSelectFirst.select(".code-block, script, noscript, .ads, .adsbygoogle").remove();
        return elementSelectFirst.html();
    }
}
