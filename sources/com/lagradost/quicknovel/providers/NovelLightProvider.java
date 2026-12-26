package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.util.Separators;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.nicehttp.ResponseParser;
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
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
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
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: NovelLightProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000d\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u000b\u0018\u0000 72\u00020\u0001:\u00066789:;B\u0005¢\u0006\u0002\u0010\u0002J\u001c\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001a2\b\b\u0002\u0010\u001b\u001a\u00020\u0004J\u001c\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u001e0\u001d2\u0006\u0010\u001f\u001a\u00020 H\u0086@¢\u0006\u0002\u0010!J\u0016\u0010\"\u001a\b\u0012\u0004\u0012\u00020#0\u001d2\u0006\u0010$\u001a\u00020 H\u0002J\u0016\u0010%\u001a\u00020&2\u0006\u0010\u001b\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010'J\u0016\u0010(\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010'J4\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u000e2\b\u0010,\u001a\u0004\u0018\u00010\u00042\b\u0010-\u001a\u0004\u0018\u00010\u00042\b\u0010.\u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u0010/J,\u00100\u001a\b\u0012\u0004\u0012\u0002010\u001d2\u0006\u0010\u001b\u001a\u00020\u00042\u0006\u0010+\u001a\u00020\u000e2\u0006\u00102\u001a\u00020\bH\u0096@¢\u0006\u0002\u00103J\u001c\u00104\u001a\b\u0012\u0004\u0012\u00020#0\u001d2\u0006\u00105\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010'R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R\u0014\u0010\u0013\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0006R\u0014\u0010\u0015\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0006R\u001a\u0010\u0017\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0018X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006<"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelLightProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "ajaxUrl", "", "getAjaxUrl", "()Ljava/lang/String;", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "getMainUrl", "name", "getName", "novelIdRequired", "Ljava/util/concurrent/ConcurrentHashMap;", "baseHeaders", "", "url", "getChapters", "", "Lcom/lagradost/quicknovel/ChapterData;", "document", "Lorg/jsoup/nodes/Document;", "(Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "dc", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "ChapterResponse", "Companion", "LoadHtmlResponse", "NovelLightReviewsResponse", "ReviewItem", "ReviewUser", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NovelLightProvider extends MainAPI {
    private static final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
    private final String name = "Novel Light";
    private final String mainUrl = "https://novelight.net";
    private final String ajaxUrl = getMainUrl() + "/book/ajax/read-chapter";
    private final int iconId = R.drawable.icon_novelight;
    private final int iconBackgroundId = R.color.novelightColor;
    private final boolean hasMainPage = true;
    private final boolean hasReviews = true;
    private final ConcurrentHashMap<String, String> novelIdRequired = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelLightProvider$getChapters$1, reason: invalid class name */
    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelLightProvider", f = "NovelLightProvider.kt", i = {0}, l = {81}, m = "getChapters", n = {"this"}, s = {"L$0"})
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
            return NovelLightProvider.this.getChapters(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelLightProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelLightProvider", f = "NovelLightProvider.kt", i = {0, 0, 1, 1, 1, 1, 1}, l = {94, HttpStatusCodesKt.HTTP_SWITCHING_PROTOCOLS, 102}, m = "load", n = {"this", "url", "this", "url", "document", "infoDiv", "title"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4"})
    static final class C01421 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C01421(Continuation<? super C01421> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelLightProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelLightProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelLightProvider", f = "NovelLightProvider.kt", i = {}, l = {161}, m = "loadHtml", n = {}, s = {})
    static final class C01431 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01431(Continuation<? super C01431> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelLightProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelLightProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelLightProvider", f = "NovelLightProvider.kt", i = {0, 0}, l = {55}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01441 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01441(Continuation<? super C01441> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelLightProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelLightProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelLightProvider", f = "NovelLightProvider.kt", i = {0}, l = {141}, m = "loadReviews", n = {"this"}, s = {"L$0"})
    static final class C01451 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01451(Continuation<? super C01451> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelLightProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelLightProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelLightProvider", f = "NovelLightProvider.kt", i = {0}, l = {170}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01461 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01461(Continuation<? super C01461> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelLightProvider.this.search(null, this);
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

    public final String getAjaxUrl() {
        return this.ajaxUrl;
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
    public boolean getHasReviews() {
        return this.hasReviews;
    }

    public static /* synthetic */ Map baseHeaders$default(NovelLightProvider novelLightProvider, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = "";
        }
        return novelLightProvider.baseHeaders(str);
    }

    public final Map<String, String> baseHeaders(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        if (url.length() > 0) {
            return MapsKt.mapOf(TuplesKt.to("X-Requested-With", "XMLHttpRequest"), TuplesKt.to("Referer", url), TuplesKt.to("Accept", "application/json, text/javascript, */*; q=0.01"));
        }
        return MapsKt.emptyMap();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01441 c01441;
        String str4;
        final NovelLightProvider novelLightProvider;
        if (continuation instanceof C01441) {
            c01441 = (C01441) continuation;
            if ((c01441.label & Integer.MIN_VALUE) != 0) {
                c01441.label -= Integer.MIN_VALUE;
            } else {
                c01441 = new C01441(continuation);
            }
        } else {
            c01441 = new C01441(continuation);
        }
        Object obj = c01441.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01441.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = getMainUrl() + "/catalog/?page=" + i;
            Requests app = MainActivity.INSTANCE.getApp();
            c01441.L$0 = this;
            c01441.L$1 = str5;
            c01441.label = 1;
            Object obj2 = Requests.get$default(app, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c01441, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str5;
            obj = obj2;
            novelLightProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01441.L$1;
            novelLightProvider = (NovelLightProvider) c01441.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.manga-grid-list > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            final Element next = it.next();
            NovelLightProvider novelLightProvider2 = novelLightProvider;
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strFixUrlNull = MainAPIKt.fixUrlNull(novelLightProvider2, next != null ? next.attr("href") : null);
            if (strFixUrlNull != null) {
                Element elementSelectFirst = next.selectFirst("div.title");
                String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelLightProvider2, strText, strFixUrlNull, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelLightProvider$loadMainPage$returnValue$1$1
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
                            NovelLightProvider novelLightProvider3 = this.this$0;
                            Element elementSelectFirst2 = next.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelLightProvider3, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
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

    /* JADX WARN: Code duplicated, block: B:39:0x0128  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public final Object getChapters(Document document, Continuation<? super List<ChapterData>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String strData;
        String strSubstringAfter$default;
        String strSubstringBefore$default;
        String strData2;
        String strSubstringAfter$default2;
        String strSubstringBefore$default2;
        NovelLightProvider novelLightProvider;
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
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Element elementSelectFirst = document.selectFirst("script:containsData(window.CSRF_TOKEN)");
            if (elementSelectFirst == null || (strData = elementSelectFirst.data()) == null || (strSubstringAfter$default = StringsKt.substringAfter$default(strData, "window.CSRF_TOKEN = \"", (String) null, 2, (Object) null)) == null || (strSubstringBefore$default = StringsKt.substringBefore$default(strSubstringAfter$default, "\";", (String) null, 2, (Object) null)) == null) {
                return CollectionsKt.emptyList();
            }
            Element elementSelectFirst2 = document.selectFirst("script:containsData(const BOOK_ID)");
            if (elementSelectFirst2 == null || (strData2 = elementSelectFirst2.data()) == null || (strSubstringAfter$default2 = StringsKt.substringAfter$default(strData2, "const BOOK_ID = \"", (String) null, 2, (Object) null)) == null || (strSubstringBefore$default2 = StringsKt.substringBefore$default(strSubstringAfter$default2, "\"", (String) null, 2, (Object) null)) == null) {
                return CollectionsKt.emptyList();
            }
            String str = getMainUrl() + "/book/ajax/chapter-pagination?csrfmiddlewaretoken=" + strSubstringBefore$default + "&book_id=" + strSubstringBefore$default2 + "&page=1&pagination=0";
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> mapBaseHeaders = baseHeaders(str);
            anonymousClass1.L$0 = this;
            anonymousClass1.label = 1;
            Object obj2 = Requests.get$default(app, str, mapBaseHeaders, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            novelLightProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelLightProvider = (NovelLightProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(obj);
        }
        NiceResponse niceResponse = (NiceResponse) obj;
        ResponseParser parser = niceResponse.getParser();
        Intrinsics.checkNotNull(parser);
        Elements elementsSelect = Jsoup.parse(((ChapterResponse) parser.parse(niceResponse.getText(), Reflection.getOrCreateKotlinClass(ChapterResponse.class))).getHtml()).select("a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            if (element.selectFirst("span.cost") == null) {
                Element elementSelectFirst3 = element.selectFirst("div.title");
                String strText = elementSelectFirst3 != null ? elementSelectFirst3.text() : null;
                if (strText == null) {
                    strText = "";
                } else {
                    Intrinsics.checkNotNull(strText);
                }
                String str2 = strText;
                NovelLightProvider novelLightProvider2 = novelLightProvider;
                String strFixUrlNull = MainAPIKt.fixUrlNull(novelLightProvider2, element.attr("href"));
                if (strFixUrlNull == null) {
                    chapterDataNewChapterData$default = null;
                } else {
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(novelLightProvider2, str2, strFixUrlNull, false, new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelLightProvider$getChapters$2$1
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
                            Intrinsics.checkNotNullParameter(newChapterData, "$this$newChapterData");
                            Element elementSelectFirst4 = element.selectFirst("div.chapter-info > span.date");
                            newChapterData.setDateOfRelease(elementSelectFirst4 != null ? elementSelectFirst4.text() : null);
                        }
                    }, 4, null);
                }
            } else {
                chapterDataNewChapterData$default = null;
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        return CollectionsKt.reversed(arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:46:0x013f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C01421 c01421;
        String str2;
        Object obj;
        Object obj2;
        NovelLightProvider novelLightProvider;
        Document document;
        Element elementSelectFirst;
        Continuation continuation2;
        String str3;
        String str4;
        List<String> groupValues;
        String str5;
        if (continuation instanceof C01421) {
            c01421 = (C01421) continuation;
            if ((c01421.label & Integer.MIN_VALUE) != 0) {
                c01421.label -= Integer.MIN_VALUE;
            } else {
                c01421 = new C01421(continuation);
            }
        } else {
            c01421 = new C01421(continuation);
        }
        Object objNewStreamResponse$default = c01421.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01421.label;
        if (i != 0) {
            if (i == 1) {
                String str6 = (String) c01421.L$1;
                NovelLightProvider novelLightProvider2 = (NovelLightProvider) c01421.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                novelLightProvider = novelLightProvider2;
                obj = objNewStreamResponse$default;
                str2 = str6;
            } else if (i == 2) {
                String str7 = (String) c01421.L$4;
                elementSelectFirst = (Element) c01421.L$3;
                document = (Document) c01421.L$2;
                str3 = (String) c01421.L$1;
                novelLightProvider = (NovelLightProvider) c01421.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                continuation2 = null;
                str4 = str7;
                NovelLightProvider novelLightProvider3 = novelLightProvider;
                String strFixUrl = MainAPIKt.fixUrl(novelLightProvider3, str3);
                AnonymousClass3 anonymousClass3 = novelLightProvider.new AnonymousClass3(elementSelectFirst, document, continuation2);
                c01421.L$0 = continuation2;
                c01421.L$1 = continuation2;
                c01421.L$2 = continuation2;
                c01421.L$3 = continuation2;
                c01421.L$4 = continuation2;
                c01421.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelLightProvider3, str4, strFixUrl, (List) objNewStreamResponse$default, false, anonymousClass3, c01421, 8, null);
                if (objNewStreamResponse$default == obj2) {
                    return obj2;
                }
            } else {
                if (i != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
            return objNewStreamResponse$default;
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        c01421.L$0 = this;
        str2 = str;
        c01421.L$1 = str2;
        c01421.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01421, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        novelLightProvider = this;
        document = ((NiceResponse) obj).getDocument();
        elementSelectFirst = document.selectFirst("div.container > div.flex-content");
        Element elementSelectFirst2 = document.selectFirst("header h1");
        String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
        if (strText == null) {
            throw new ErrorLoadingException("Title not found");
        }
        Element elementSelectFirst3 = document.selectFirst("#comments script");
        String strData = elementSelectFirst3 != null ? elementSelectFirst3.data() : null;
        if (strData == null) {
            strData = "";
        }
        continuation2 = null;
        MatchResult matchResultFind$default = Regex.find$default(new Regex("const OBJECT_BY_COMMENT = (\\d+);"), strData, 0, 2, null);
        if (matchResultFind$default != null && (groupValues = matchResultFind$default.getGroupValues()) != null && (str5 = groupValues.get(1)) != null) {
            novelLightProvider.novelIdRequired.put(str2, str5);
        }
        c01421.L$0 = novelLightProvider;
        c01421.L$1 = str2;
        c01421.L$2 = document;
        c01421.L$3 = elementSelectFirst;
        c01421.L$4 = strText;
        c01421.label = 2;
        Object chapters = novelLightProvider.getChapters(document, c01421);
        if (chapters == obj2) {
            return obj2;
        }
        str3 = str2;
        objNewStreamResponse$default = chapters;
        str4 = strText;
        NovelLightProvider novelLightProvider4 = novelLightProvider;
        String strFixUrl2 = MainAPIKt.fixUrl(novelLightProvider4, str3);
        AnonymousClass3 anonymousClass4 = novelLightProvider.new AnonymousClass3(elementSelectFirst, document, continuation2);
        c01421.L$0 = continuation2;
        c01421.L$1 = continuation2;
        c01421.L$2 = continuation2;
        c01421.L$3 = continuation2;
        c01421.L$4 = continuation2;
        c01421.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelLightProvider4, str4, strFixUrl2, (List) objNewStreamResponse$default, false, anonymousClass4, c01421, 8, null);
        if (objNewStreamResponse$default == obj2) {
            return obj2;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelLightProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelLightProvider$load$3", f = "NovelLightProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        final /* synthetic */ Element $infoDiv;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(Element element, Document document, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$infoDiv = element;
            this.$document = document;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = NovelLightProvider.this.new AnonymousClass3(this.$infoDiv, this.$document, continuation);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Element elementSelectFirst;
            Elements elementsSelect;
            String strText;
            Element elementSelectFirst2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            NovelLightProvider novelLightProvider = NovelLightProvider.this;
            Element element = this.$infoDiv;
            ArrayList arrayList = null;
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelLightProvider, (element == null || (elementSelectFirst2 = element.selectFirst("div.poster > img")) == null) ? null : elementSelectFirst2.attr("src")));
            Elements elementsSelect2 = this.$document.select("section.text-info.section > p");
            streamResponse.setSynopsis(elementsSelect2 != null ? CollectionsKt.joinToString$default(elementsSelect2, "\n", null, null, 0, null, new Function1<Element, CharSequence>() { // from class: com.lagradost.quicknovel.providers.NovelLightProvider.load.3.1
                @Override // kotlin.jvm.functions.Function1
                public final CharSequence invoke(Element element2) {
                    String strText2 = element2.text();
                    Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                    return strText2;
                }
            }, 30, null) : null);
            Elements elementsSelect3 = this.$document.select("div.block.mini-info > a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
            for (Element element2 : elementsSelect3) {
                String strText2 = element2.text();
                Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                if (StringsKt.contains$default((CharSequence) strText2, (CharSequence) "Author", false, 2, (Object) null)) {
                    Element elementSelectFirst3 = element2.selectFirst("div.info");
                    if (elementSelectFirst3 == null || (strText = elementSelectFirst3.text()) == null) {
                        strText = "";
                    }
                    streamResponse.setAuthor(strText);
                } else {
                    String strText3 = element2.text();
                    Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
                    if (StringsKt.contains$default((CharSequence) strText3, (CharSequence) "Status", false, 2, (Object) null)) {
                        StreamResponse streamResponse2 = streamResponse;
                        Element elementSelectFirst4 = element2.selectFirst("div.info");
                        MainAPIKt.setStatus(streamResponse2, elementSelectFirst4 != null ? elementSelectFirst4.text() : null);
                    }
                }
            }
            Element element3 = this.$infoDiv;
            if (element3 != null && (elementSelectFirst = element3.selectFirst("div.block.mini-info > div > div.info")) != null && (elementsSelect = elementSelectFirst.select("> a")) != null) {
                ArrayList arrayList2 = new ArrayList();
                Iterator<Element> it = elementsSelect.iterator();
                while (it.hasNext()) {
                    String strText4 = it.next().text();
                    Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                    String string = StringsKt.trim((CharSequence) strText4).toString();
                    if (string.length() <= 0) {
                        string = null;
                    }
                    if (string != null) {
                        arrayList2.add(string);
                    }
                }
                arrayList = arrayList2;
            }
            streamResponse.setTags(arrayList);
            streamResponse.setRelated(NovelLightProvider.this.getRelated(this.$document));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<SearchResponse> getRelated(Document dc) {
        Elements elementsSelect = dc.select("section.manga-list > div.swiper-container > div.swiper-wrapper a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            String strAttr = element.attr("href");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst = element.selectFirst("div.title");
                String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelLightProvider$getRelated$1$1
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
                            NovelLightProvider novelLightProvider = this.this$0;
                            Element elementSelectFirst2 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelLightProvider, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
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
        C01451 c01451;
        NovelLightProvider novelLightProvider;
        String username;
        if (continuation instanceof C01451) {
            c01451 = (C01451) continuation;
            if ((c01451.label & Integer.MIN_VALUE) != 0) {
                c01451.label -= Integer.MIN_VALUE;
            } else {
                c01451 = new C01451(continuation);
            }
        } else {
            c01451 = new C01451(continuation);
        }
        Object obj = c01451.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01451.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = this.novelIdRequired.get(str);
            if (str2 == null) {
                return CollectionsKt.emptyList();
            }
            String str3 = getMainUrl() + "/api/comments/?content_type=18&limit=20&object_id=" + str2 + "&page=" + i;
            Requests app = MainActivity.INSTANCE.getApp();
            c01451.L$0 = this;
            c01451.label = 1;
            obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c01451, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelLightProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelLightProvider = (NovelLightProvider) c01451.L$0;
            ResultKt.throwOnFailure(obj);
        }
        List<ReviewItem> results = ((NovelLightReviewsResponse) mapper.readValue(((NiceResponse) obj).getText(), NovelLightReviewsResponse.class)).getResults();
        if (results == null) {
            return CollectionsKt.emptyList();
        }
        List<ReviewItem> list = results;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (ReviewItem reviewItem : list) {
            String timeCreated = reviewItem.getTimeCreated();
            String avatar = null;
            String strReplace$default = timeCreated != null ? StringsKt.replace$default(timeCreated, "T", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null) : null;
            String content = reviewItem.getContent();
            if (content == null) {
                content = "";
            }
            String str4 = content;
            ReviewUser userObject = reviewItem.getUserObject();
            if (userObject == null || (username = userObject.getUsername()) == null) {
                username = "User";
            }
            String str5 = username;
            NovelLightProvider novelLightProvider2 = novelLightProvider;
            ReviewUser userObject2 = reviewItem.getUserObject();
            if (userObject2 != null) {
                avatar = userObject2.getAvatar();
            }
            arrayList.add(new UserReview(str4, null, str5, strReplace$default, MainAPIKt.fixUrlNull(novelLightProvider2, avatar), null, null));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01431 c01431;
        if (continuation instanceof C01431) {
            c01431 = (C01431) continuation;
            if ((c01431.label & Integer.MIN_VALUE) != 0) {
                c01431.label -= Integer.MIN_VALUE;
            } else {
                c01431 = new C01431(continuation);
            }
        } else {
            c01431 = new C01431(continuation);
        }
        Object obj = c01431.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01431.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = this.ajaxUrl + "/" + StringsKt.substringAfterLast$default(str, "/book/chapter/", (String) null, 2, (Object) null);
            Map<String, String> mapBaseHeaders = baseHeaders(str);
            c01431.label = 1;
            obj = Requests.get$default(app, str2, mapBaseHeaders, null, null, null, false, 0, null, 0L, null, false, null, c01431, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        NiceResponse niceResponse = (NiceResponse) obj;
        ResponseParser parser = niceResponse.getParser();
        Intrinsics.checkNotNull(parser);
        return ((LoadHtmlResponse) parser.parse(niceResponse.getText(), Reflection.getOrCreateKotlinClass(LoadHtmlResponse.class))).getContent();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01461 c01461;
        final NovelLightProvider novelLightProvider;
        if (continuation instanceof C01461) {
            c01461 = (C01461) continuation;
            if ((c01461.label & Integer.MIN_VALUE) != 0) {
                c01461.label -= Integer.MIN_VALUE;
            } else {
                c01461 = new C01461(continuation);
            }
        } else {
            c01461 = new C01461(continuation);
        }
        Object obj = c01461.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01461.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String mainUrl = getMainUrl();
            String strEncode = Uri.encode(StringsKt.trim((CharSequence) str).toString());
            Intrinsics.checkNotNullExpressionValue(strEncode, "encode(...)");
            String str2 = mainUrl + "/catalog/?search=" + StringsKt.replace$default(strEncode, "%20", "+", false, 4, (Object) null);
            Requests app = MainActivity.INSTANCE.getApp();
            c01461.L$0 = this;
            c01461.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01461, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelLightProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelLightProvider = (NovelLightProvider) c01461.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.manga-grid-list > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            final Element next = it.next();
            NovelLightProvider novelLightProvider2 = novelLightProvider;
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strFixUrlNull = MainAPIKt.fixUrlNull(novelLightProvider2, next != null ? next.attr("href") : null);
            if (strFixUrlNull != null) {
                Element elementSelectFirst = next.selectFirst("div.title");
                String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelLightProvider2, strText, strFixUrlNull, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelLightProvider$search$2$1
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
                            NovelLightProvider novelLightProvider3 = this.this$0;
                            Element elementSelectFirst2 = next.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelLightProvider3, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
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

    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u0019\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003¢\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003HÆ\u0003J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\u000b\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelLightProvider$LoadHtmlResponse;", "", "classContent", "", "content", "(Ljava/lang/String;Ljava/lang/String;)V", "getClassContent", "()Ljava/lang/String;", "getContent", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class LoadHtmlResponse {
        private final String classContent;
        private final String content;

        public static /* synthetic */ LoadHtmlResponse copy$default(LoadHtmlResponse loadHtmlResponse, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = loadHtmlResponse.classContent;
            }
            if ((i & 2) != 0) {
                str2 = loadHtmlResponse.content;
            }
            return loadHtmlResponse.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getClassContent() {
            return this.classContent;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getContent() {
            return this.content;
        }

        public final LoadHtmlResponse copy(@JsonProperty("class") String classContent, @JsonProperty("content") String content) {
            Intrinsics.checkNotNullParameter(classContent, "classContent");
            Intrinsics.checkNotNullParameter(content, "content");
            return new LoadHtmlResponse(classContent, content);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof LoadHtmlResponse)) {
                return false;
            }
            LoadHtmlResponse loadHtmlResponse = (LoadHtmlResponse) other;
            return Intrinsics.areEqual(this.classContent, loadHtmlResponse.classContent) && Intrinsics.areEqual(this.content, loadHtmlResponse.content);
        }

        public int hashCode() {
            return (this.classContent.hashCode() * 31) + this.content.hashCode();
        }

        public String toString() {
            return "LoadHtmlResponse(classContent=" + this.classContent + ", content=" + this.content + ")";
        }

        public LoadHtmlResponse(@JsonProperty("class") String classContent, @JsonProperty("content") String content) {
            Intrinsics.checkNotNullParameter(classContent, "classContent");
            Intrinsics.checkNotNullParameter(content, "content");
            this.classContent = classContent;
            this.content = content;
        }

        public final String getClassContent() {
            return this.classContent;
        }

        public final String getContent() {
            return this.content;
        }
    }

    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\b\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelLightProvider$ChapterResponse;", "", "html", "", "(Ljava/lang/String;)V", "getHtml", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class ChapterResponse {
        private final String html;

        public static /* synthetic */ ChapterResponse copy$default(ChapterResponse chapterResponse, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = chapterResponse.html;
            }
            return chapterResponse.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getHtml() {
            return this.html;
        }

        public final ChapterResponse copy(@JsonProperty("html") String html) {
            Intrinsics.checkNotNullParameter(html, "html");
            return new ChapterResponse(html);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ChapterResponse) && Intrinsics.areEqual(this.html, ((ChapterResponse) other).html);
        }

        public int hashCode() {
            return this.html.hashCode();
        }

        public String toString() {
            return "ChapterResponse(html=" + this.html + ")";
        }

        public ChapterResponse(@JsonProperty("html") String html) {
            Intrinsics.checkNotNullParameter(html, "html");
            this.html = html;
        }

        public final String getHtml() {
            return this.html;
        }
    }

    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B#\u0012\u0010\b\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\u0002\u0010\u0007J\u0011\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\tJ,\u0010\u000f\u001a\u00020\u00002\u0010\b\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0006HÆ\u0001¢\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0006HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\n\u001a\u0004\b\b\u0010\tR\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0017"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelLightProvider$NovelLightReviewsResponse;", "", "results", "", "Lcom/lagradost/quicknovel/providers/NovelLightProvider$ReviewItem;", "count", "", "(Ljava/util/List;Ljava/lang/Integer;)V", "getCount", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getResults", "()Ljava/util/List;", "component1", "component2", "copy", "(Ljava/util/List;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/NovelLightProvider$NovelLightReviewsResponse;", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class NovelLightReviewsResponse {
        private final Integer count;
        private final List<ReviewItem> results;

        /* JADX WARN: Multi-variable type inference failed */
        public NovelLightReviewsResponse() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ NovelLightReviewsResponse copy$default(NovelLightReviewsResponse novelLightReviewsResponse, List list, Integer num, int i, Object obj) {
            if ((i & 1) != 0) {
                list = novelLightReviewsResponse.results;
            }
            if ((i & 2) != 0) {
                num = novelLightReviewsResponse.count;
            }
            return novelLightReviewsResponse.copy(list, num);
        }

        public final List<ReviewItem> component1() {
            return this.results;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Integer getCount() {
            return this.count;
        }

        public final NovelLightReviewsResponse copy(@JsonProperty("results") List<ReviewItem> results, @JsonProperty("count") Integer count) {
            return new NovelLightReviewsResponse(results, count);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NovelLightReviewsResponse)) {
                return false;
            }
            NovelLightReviewsResponse novelLightReviewsResponse = (NovelLightReviewsResponse) other;
            return Intrinsics.areEqual(this.results, novelLightReviewsResponse.results) && Intrinsics.areEqual(this.count, novelLightReviewsResponse.count);
        }

        public int hashCode() {
            List<ReviewItem> list = this.results;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            Integer num = this.count;
            return iHashCode + (num != null ? num.hashCode() : 0);
        }

        public String toString() {
            return "NovelLightReviewsResponse(results=" + this.results + ", count=" + this.count + ")";
        }

        public NovelLightReviewsResponse(@JsonProperty("results") List<ReviewItem> list, @JsonProperty("count") Integer num) {
            this.results = list;
            this.count = num;
        }

        public /* synthetic */ NovelLightReviewsResponse(List list, Integer num, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list, (i & 2) != 0 ? null : num);
        }

        public final List<ReviewItem> getResults() {
            return this.results;
        }

        public final Integer getCount() {
            return this.count;
        }
    }

    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001B5\u0012\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0002\u0010\tJ\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u0010\u0010\u0015\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\rJ>\u0010\u0016\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\bHÆ\u0001¢\u0006\u0002\u0010\u0017J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u000e\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000bR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001d"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelLightProvider$ReviewItem;", "", "content", "", "timeCreated", "userObject", "Lcom/lagradost/quicknovel/providers/NovelLightProvider$ReviewUser;", "rating", "", "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/NovelLightProvider$ReviewUser;Ljava/lang/Integer;)V", "getContent", "()Ljava/lang/String;", "getRating", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getTimeCreated", "getUserObject", "()Lcom/lagradost/quicknovel/providers/NovelLightProvider$ReviewUser;", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/NovelLightProvider$ReviewUser;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/NovelLightProvider$ReviewItem;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class ReviewItem {
        private final String content;
        private final Integer rating;
        private final String timeCreated;
        private final ReviewUser userObject;

        public ReviewItem() {
            this(null, null, null, null, 15, null);
        }

        public static /* synthetic */ ReviewItem copy$default(ReviewItem reviewItem, String str, String str2, ReviewUser reviewUser, Integer num, int i, Object obj) {
            if ((i & 1) != 0) {
                str = reviewItem.content;
            }
            if ((i & 2) != 0) {
                str2 = reviewItem.timeCreated;
            }
            if ((i & 4) != 0) {
                reviewUser = reviewItem.userObject;
            }
            if ((i & 8) != 0) {
                num = reviewItem.rating;
            }
            return reviewItem.copy(str, str2, reviewUser, num);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getContent() {
            return this.content;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTimeCreated() {
            return this.timeCreated;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final ReviewUser getUserObject() {
            return this.userObject;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Integer getRating() {
            return this.rating;
        }

        public final ReviewItem copy(@JsonProperty("content") String content, @JsonProperty("time_created") String timeCreated, @JsonProperty("user_object") ReviewUser userObject, @JsonProperty("rating") Integer rating) {
            return new ReviewItem(content, timeCreated, userObject, rating);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ReviewItem)) {
                return false;
            }
            ReviewItem reviewItem = (ReviewItem) other;
            return Intrinsics.areEqual(this.content, reviewItem.content) && Intrinsics.areEqual(this.timeCreated, reviewItem.timeCreated) && Intrinsics.areEqual(this.userObject, reviewItem.userObject) && Intrinsics.areEqual(this.rating, reviewItem.rating);
        }

        public int hashCode() {
            String str = this.content;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.timeCreated;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            ReviewUser reviewUser = this.userObject;
            int iHashCode3 = (iHashCode2 + (reviewUser == null ? 0 : reviewUser.hashCode())) * 31;
            Integer num = this.rating;
            return iHashCode3 + (num != null ? num.hashCode() : 0);
        }

        public String toString() {
            return "ReviewItem(content=" + this.content + ", timeCreated=" + this.timeCreated + ", userObject=" + this.userObject + ", rating=" + this.rating + ")";
        }

        public ReviewItem(@JsonProperty("content") String str, @JsonProperty("time_created") String str2, @JsonProperty("user_object") ReviewUser reviewUser, @JsonProperty("rating") Integer num) {
            this.content = str;
            this.timeCreated = str2;
            this.userObject = reviewUser;
            this.rating = num;
        }

        public /* synthetic */ ReviewItem(String str, String str2, ReviewUser reviewUser, Integer num, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : reviewUser, (i & 8) != 0 ? null : num);
        }

        public final String getContent() {
            return this.content;
        }

        public final String getTimeCreated() {
            return this.timeCreated;
        }

        public final ReviewUser getUserObject() {
            return this.userObject;
        }

        public final Integer getRating() {
            return this.rating;
        }
    }

    /* JADX INFO: compiled from: NovelLightProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelLightProvider$ReviewUser;", "", "username", "", "avatar", "(Ljava/lang/String;Ljava/lang/String;)V", "getAvatar", "()Ljava/lang/String;", "getUsername", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class ReviewUser {
        private final String avatar;
        private final String username;

        /* JADX WARN: Multi-variable type inference failed */
        public ReviewUser() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ ReviewUser copy$default(ReviewUser reviewUser, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = reviewUser.username;
            }
            if ((i & 2) != 0) {
                str2 = reviewUser.avatar;
            }
            return reviewUser.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUsername() {
            return this.username;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getAvatar() {
            return this.avatar;
        }

        public final ReviewUser copy(@JsonProperty("username") String username, @JsonProperty("avatar") String avatar) {
            return new ReviewUser(username, avatar);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ReviewUser)) {
                return false;
            }
            ReviewUser reviewUser = (ReviewUser) other;
            return Intrinsics.areEqual(this.username, reviewUser.username) && Intrinsics.areEqual(this.avatar, reviewUser.avatar);
        }

        public int hashCode() {
            String str = this.username;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.avatar;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "ReviewUser(username=" + this.username + ", avatar=" + this.avatar + ")";
        }

        public ReviewUser(@JsonProperty("username") String str, @JsonProperty("avatar") String str2) {
            this.username = str;
            this.avatar = str2;
        }

        public /* synthetic */ ReviewUser(String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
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
