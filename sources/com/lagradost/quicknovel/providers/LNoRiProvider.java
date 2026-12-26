package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.type.TypeReference;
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
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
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
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.random.Random;
import kotlin.text.StringsKt;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Deferred;
import okhttp3.internal.ws.WebSocketProtocol;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: LNoRiProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u0000 02\u00020\u0001:\u00010B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010 \u001a\u0004\u0018\u00010!2\u0006\u0010\"\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010#J\u0018\u0010$\u001a\u0004\u0018\u00010\u00052\u0006\u0010\"\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010#J4\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u000b2\b\u0010(\u001a\u0004\u0018\u00010\u00052\b\u0010)\u001a\u0004\u0018\u00010\u00052\b\u0010*\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u0010+J\u001c\u0010,\u001a\b\u0012\u0004\u0012\u00020.0-2\u0006\u0010/\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010#R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0018\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0096\u0004¢\u0006\n\n\u0002\u0010\u000e\u001a\u0004\b\f\u0010\rR\u0014\u0010\u000f\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\tR\u0014\u0010\u0011\u001a\u00020\u000bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\rR\u0014\u0010\u0013\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R#\u0010\u0016\u001a\n \u0018*\u0004\u0018\u00010\u00170\u00178BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001b\u0010\u001c\u001a\u0004\b\u0019\u0010\u001aR\u0014\u0010\u001d\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0015R\u000e\u0010\u001f\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u00061"}, d2 = {"Lcom/lagradost/quicknovel/providers/LNoRiProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "baseHeaders", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "iconFullScreen", "getIconFullScreen", "iconId", "getIconId", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "randomUserAgent", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "Companion", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class LNoRiProvider extends MainAPI {
    private static final List<String> USER_AGENTS = CollectionsKt.listOf((Object[]) new String[]{"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36", "Mozilla/5.0 (Macintosh; Intel Mac OS X 14_4_1) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4.1 Safari/605.1.15", "Mozilla/5.0 (X11; Linux x86_64; rv:125.0) Gecko/20100101 Firefox/125.0", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 Edg/124.0.0.0"});
    private final Map<String, String> baseHeaders;
    private final Integer iconBackgroundId;
    private final String randomUserAgent;
    private final String name = "LNoRi";
    private final int iconId = R.drawable.lnori;
    private final String mainUrl = "https://lnori.com";
    private final boolean hasMainPage = true;
    private final boolean iconFullScreen = true;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.LNoRiProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LNoRiProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: LNoRiProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LNoRiProvider", f = "LNoRiProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2}, l = {99, WebSocketProtocol.PAYLOAD_SHORT, 151, 174}, m = "load", n = {"this", "url", "this", "url", "title", "poster", "synopsis", "author", "chaptersList", "this", "url", "title", "poster", "synopsis", "author", "chaptersList"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LNoRiProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LNoRiProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LNoRiProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LNoRiProvider", f = "LNoRiProvider.kt", i = {0}, l = {45}, m = "loadHtml", n = {"anchor"}, s = {"L$0"})
    static final class C00891 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00891(Continuation<? super C00891> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LNoRiProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LNoRiProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LNoRiProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LNoRiProvider", f = "LNoRiProvider.kt", i = {0, 0}, l = {64}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00901 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00901(Continuation<? super C00901> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LNoRiProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LNoRiProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LNoRiProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LNoRiProvider", f = "LNoRiProvider.kt", i = {0, 0}, l = {81}, m = "search", n = {"this", "query"}, s = {"L$0", "L$1"})
    static final class C00911 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00911(Continuation<? super C00911> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LNoRiProvider.this.search(null, this);
        }
    }

    public LNoRiProvider() {
        String str = (String) CollectionsKt.random(USER_AGENTS, Random.INSTANCE);
        this.randomUserAgent = str;
        this.baseHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", str), TuplesKt.to("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8"), TuplesKt.to("Accept-Language", "en-US,en;q=0.9"));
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
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconBackgroundId() {
        return this.iconBackgroundId;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getIconFullScreen() {
        return this.iconFullScreen;
    }

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00891 c00891;
        String str2;
        Element elementSelectFirst;
        Element elementSelectFirst2;
        if (continuation instanceof C00891) {
            c00891 = (C00891) continuation;
            if ((c00891.label & Integer.MIN_VALUE) != 0) {
                c00891.label -= Integer.MIN_VALUE;
            } else {
                c00891 = new C00891(continuation);
            }
        } else {
            c00891 = new C00891(continuation);
        }
        Object obj = c00891.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00891.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String strSubstringAfter = StringsKt.substringAfter(str, "#", "");
            String strSubstringBefore$default = StringsKt.substringBefore$default(str, "#", (String) null, 2, (Object) null);
            Requests app = MainAPIKt.getApp();
            Map<String, String> map = this.baseHeaders;
            c00891.L$0 = strSubstringAfter;
            c00891.label = 1;
            Object obj2 = Requests.get$default(app, strSubstringBefore$default, map, null, null, null, false, 0, null, 0L, null, false, null, c00891, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str2 = strSubstringAfter;
            obj = obj2;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str2 = (String) c00891.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = ((NiceResponse) obj).getDocument();
        if (str2.length() > 0) {
            elementSelectFirst = document.selectFirst("section.chapter#" + str2);
        } else {
            elementSelectFirst = document.selectFirst("section.chapter");
        }
        if (elementSelectFirst != null && (elementSelectFirst2 = elementSelectFirst.selectFirst("div.main")) != null) {
            elementSelectFirst = elementSelectFirst2;
        }
        if (elementSelectFirst != null) {
            return elementSelectFirst.html();
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00901 c00901;
        String str4;
        final LNoRiProvider lNoRiProvider;
        if (continuation instanceof C00901) {
            c00901 = (C00901) continuation;
            if ((c00901.label & Integer.MIN_VALUE) != 0) {
                c00901.label -= Integer.MIN_VALUE;
            } else {
                c00901 = new C00901(continuation);
            }
        } else {
            c00901 = new C00901(continuation);
        }
        Object obj = c00901.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00901.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = getMainUrl() + "/library";
            Requests app = MainAPIKt.getApp();
            Map<String, String> map = this.baseHeaders;
            c00901.L$0 = this;
            c00901.L$1 = str5;
            c00901.label = 1;
            Object obj2 = Requests.get$default(app, str5, map, null, null, null, false, 0, null, 0L, null, false, null, c00901, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str5;
            obj = obj2;
            lNoRiProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00901.L$1;
            lNoRiProvider = (LNoRiProvider) c00901.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("article.card");
        Intrinsics.checkNotNull(elementsSelect);
        List<Element> listTake = CollectionsKt.take(elementsSelect, 50);
        ArrayList arrayList = new ArrayList();
        for (Element element : listTake) {
            String strAttr = element.attr("data-t");
            SearchResponse searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst = element.selectFirst("a.stretched-link");
                String strAttr2 = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
                if (strAttr2 != null) {
                    Intrinsics.checkNotNull(strAttr2);
                    Element elementSelectFirst2 = element.selectFirst("img");
                    final String strAttr3 = elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null;
                    LNoRiProvider lNoRiProvider2 = lNoRiProvider;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(lNoRiProvider2, strAttr, MainAPIKt.fixUrl(lNoRiProvider2, strAttr2), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LNoRiProvider$loadMainPage$list$1$1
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr3));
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

    /* JADX WARN: Code duplicated, block: B:33:0x0105  */
    /* JADX WARN: Code duplicated, block: B:35:0x010d  */
    /* JADX WARN: Code duplicated, block: B:36:0x0114  */
    /* JADX WARN: Code duplicated, block: B:39:0x0118  */
    /* JADX WARN: Code duplicated, block: B:41:0x0123  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00911 c00911;
        String str2;
        Object obj;
        final LNoRiProvider lNoRiProvider;
        String str3;
        Element elementSelectFirst;
        String strAttr;
        if (continuation instanceof C00911) {
            c00911 = (C00911) continuation;
            if ((c00911.label & Integer.MIN_VALUE) != 0) {
                c00911.label -= Integer.MIN_VALUE;
            } else {
                c00911 = new C00911(continuation);
            }
        } else {
            c00911 = new C00911(continuation);
        }
        Object obj2 = c00911.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00911.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj2);
            String str4 = getMainUrl() + "/library";
            Requests app = MainAPIKt.getApp();
            Map<String, String> map = this.baseHeaders;
            c00911.L$0 = this;
            str2 = str;
            c00911.L$1 = str2;
            c00911.label = 1;
            obj = Requests.get$default(app, str4, map, null, null, null, false, 0, null, 0L, null, false, null, c00911, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            lNoRiProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str5 = (String) c00911.L$1;
            LNoRiProvider lNoRiProvider2 = (LNoRiProvider) c00911.L$0;
            ResultKt.throwOnFailure(obj2);
            obj = obj2;
            str2 = str5;
            lNoRiProvider = lNoRiProvider2;
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("article.card");
        String lowerCase = str2.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        Intrinsics.checkNotNull(elementsSelect);
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            String strAttr2 = element.attr("data-t");
            String str6 = "";
            if (strAttr2 == null) {
                str3 = "";
            } else {
                Intrinsics.checkNotNull(strAttr2);
                str3 = strAttr2;
            }
            String strAttr3 = element.attr("data-a");
            if (strAttr3 != null) {
                Intrinsics.checkNotNull(strAttr3);
                str6 = strAttr3;
            }
            String lowerCase2 = str3.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            String str7 = lowerCase;
            SearchResponse searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            if (StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) str7, false, 2, (Object) null)) {
                elementSelectFirst = element.selectFirst("a.stretched-link");
                if (elementSelectFirst != null) {
                    strAttr = elementSelectFirst.attr("href");
                } else {
                    strAttr = null;
                }
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    Element elementSelectFirst2 = element.selectFirst("img");
                    if (elementSelectFirst2 != null) {
                    }
                    LNoRiProvider lNoRiProvider3 = lNoRiProvider;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(lNoRiProvider3, str3, MainAPIKt.fixUrl(lNoRiProvider3, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LNoRiProvider$search$2$1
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr));
                        }
                    }, 4, null);
                }
            } else {
                String lowerCase3 = str6.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                if (StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) str7, false, 2, (Object) null)) {
                    elementSelectFirst = element.selectFirst("a.stretched-link");
                    if (elementSelectFirst != null) {
                        strAttr = elementSelectFirst.attr("href");
                    } else {
                        strAttr = null;
                    }
                    if (strAttr != null) {
                        Intrinsics.checkNotNull(strAttr);
                        Element elementSelectFirst3 = element.selectFirst("img");
                        final String strAttr4 = elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null;
                        LNoRiProvider lNoRiProvider4 = lNoRiProvider;
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(lNoRiProvider4, str3, MainAPIKt.fixUrl(lNoRiProvider4, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LNoRiProvider$search$2$1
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
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr4));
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

    /* JADX WARN: Code duplicated, block: B:79:0x0217 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:80:0x0218 A[PHI: r1
      0x0218: PHI (r1v6 java.lang.Object) = (r1v5 java.lang.Object), (r1v1 java.lang.Object) binds: [B:78:0x0215, B:14:0x0034] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String str2;
        Object obj;
        Object obj2;
        LNoRiProvider lNoRiProvider;
        Continuation continuation2;
        String str3;
        int i;
        LNoRiBook lNoRiBook;
        List<LNoRiVolume> listEmptyList;
        String str4;
        String str5;
        LNoRiProvider lNoRiProvider2;
        String str6;
        String str7;
        String str8;
        ArrayList arrayList;
        Object obj3;
        Object obj4;
        Object obj5;
        String strText;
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
                String str9 = (String) anonymousClass1.L$1;
                LNoRiProvider lNoRiProvider3 = (LNoRiProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                lNoRiProvider = lNoRiProvider3;
                obj = objNewStreamResponse$default;
                str2 = str9;
            } else if (i2 == 2 || i2 == 3) {
                arrayList = (ArrayList) anonymousClass1.L$6;
                obj5 = (String) anonymousClass1.L$5;
                obj4 = (String) anonymousClass1.L$4;
                obj3 = (String) anonymousClass1.L$3;
                str3 = (String) anonymousClass1.L$2;
                str8 = (String) anonymousClass1.L$1;
                lNoRiProvider = (LNoRiProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                continuation2 = null;
                str5 = obj5;
                str4 = obj4;
                str6 = obj3;
                str7 = str8;
                lNoRiProvider2 = lNoRiProvider;
                arrayList = arrayList;
                AnonymousClass4 anonymousClass4 = lNoRiProvider2.new AnonymousClass4(str6, str4, str5, null);
                anonymousClass1.L$0 = continuation2;
                anonymousClass1.L$1 = continuation2;
                anonymousClass1.L$2 = continuation2;
                anonymousClass1.L$3 = continuation2;
                anonymousClass1.L$4 = continuation2;
                anonymousClass1.L$5 = continuation2;
                anonymousClass1.L$6 = continuation2;
                anonymousClass1.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lNoRiProvider2, str3, str7, arrayList, false, anonymousClass4, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj2) {
                    return obj2;
                }
            } else {
                if (i2 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
            return objNewStreamResponse$default;
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        Requests app = MainAPIKt.getApp();
        Map<String, String> map = this.baseHeaders;
        anonymousClass1.L$0 = this;
        str2 = str;
        anonymousClass1.L$1 = str2;
        anonymousClass1.label = 1;
        obj = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        lNoRiProvider = this;
        Document document = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst = document.selectFirst("h1.s-title");
        if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null) {
            Element elementSelectFirst2 = document.selectFirst("h1");
            String strText2 = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
            continuation2 = null;
            if (strText2 == null) {
                return null;
            }
            str3 = strText2;
        } else {
            str3 = strText;
            continuation2 = null;
        }
        Element elementSelectFirst3 = document.selectFirst(".cover-wrap img");
        Object objAttr = elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : continuation2;
        Element elementSelectFirst4 = document.selectFirst(".desc-box .description");
        Object objText = elementSelectFirst4 != null ? elementSelectFirst4.text() : continuation2;
        Element elementSelectFirst5 = document.selectFirst(".author");
        Object objText2 = elementSelectFirst5 != null ? elementSelectFirst5.text() : continuation2;
        ArrayList arrayList2 = new ArrayList();
        Iterator<Element> it = document.select("script[type=application/ld+json]").iterator();
        while (true) {
            if (!it.hasNext()) {
                i = 2;
                lNoRiBook = continuation2;
                break;
            }
            String strData = it.next().data();
            Intrinsics.checkNotNull(strData);
            String str10 = strData;
            Iterator<Element> it2 = it;
            i = 2;
            if (StringsKt.contains$default((CharSequence) str10, (CharSequence) "\"@type\":\"Book\"", false, 2, (Object) continuation2) && StringsKt.contains$default((CharSequence) str10, (CharSequence) "\"hasPart\"", false, 2, (Object) continuation2)) {
                try {
                    ObjectMapper mapper = lNoRiProvider.getMapper();
                    Intrinsics.checkNotNullExpressionValue(mapper, "<get-mapper>(...)");
                    lNoRiBook = (LNoRiBook) mapper.readValue(strData, new TypeReference<LNoRiBook>() { // from class: com.lagradost.quicknovel.providers.LNoRiProvider$load$$inlined$readValue$1
                    });
                    break;
                } catch (Exception unused) {
                    continue;
                    it = it2;
                }
            }
            it = it2;
        }
        if (lNoRiBook == 0 || (listEmptyList = lNoRiBook.getHasPart()) == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        if (!listEmptyList.isEmpty()) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(listEmptyList, lNoRiProvider, arrayList2, continuation2);
            anonymousClass1.L$0 = lNoRiProvider;
            anonymousClass1.L$1 = str2;
            anonymousClass1.L$2 = str3;
            anonymousClass1.L$3 = objAttr;
            anonymousClass1.L$4 = objText;
            anonymousClass1.L$5 = objText2;
            anonymousClass1.L$6 = arrayList2;
            anonymousClass1.label = i;
            if (CoroutineScopeKt.coroutineScope(anonymousClass2, anonymousClass1) == obj2) {
                return obj2;
            }
        } else {
            Elements elementsSelect = document.select(".vol-grid .card");
            Intrinsics.checkNotNull(elementsSelect);
            if (!elementsSelect.isEmpty()) {
                AnonymousClass3 anonymousClass3 = new AnonymousClass3(elementsSelect, lNoRiProvider, arrayList2, continuation2);
                anonymousClass1.L$0 = lNoRiProvider;
                anonymousClass1.L$1 = str2;
                anonymousClass1.L$2 = str3;
                anonymousClass1.L$3 = objAttr;
                anonymousClass1.L$4 = objText;
                anonymousClass1.L$5 = objText2;
                anonymousClass1.L$6 = arrayList2;
                anonymousClass1.label = 3;
                if (CoroutineScopeKt.coroutineScope(anonymousClass3, anonymousClass1) == obj2) {
                    return obj2;
                }
            } else {
                str4 = objText;
                str5 = objText2;
                lNoRiProvider2 = lNoRiProvider;
                str6 = objAttr;
                str7 = str2;
            }
            AnonymousClass4 anonymousClass5 = lNoRiProvider2.new AnonymousClass4(str6, str4, str5, null);
            anonymousClass1.L$0 = continuation2;
            anonymousClass1.L$1 = continuation2;
            anonymousClass1.L$2 = continuation2;
            anonymousClass1.L$3 = continuation2;
            anonymousClass1.L$4 = continuation2;
            anonymousClass1.L$5 = continuation2;
            anonymousClass1.L$6 = continuation2;
            anonymousClass1.label = 4;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lNoRiProvider2, str3, str7, arrayList2, false, anonymousClass5, anonymousClass1, 8, null);
            if (objNewStreamResponse$default == obj2) {
                return obj2;
            }
            return objNewStreamResponse$default;
        }
        str8 = str2;
        arrayList = arrayList2;
        obj3 = objAttr;
        Object obj6 = objText2;
        obj4 = objText;
        obj5 = obj6;
        str5 = obj5;
        str4 = obj4;
        str6 = obj3;
        str7 = str8;
        lNoRiProvider2 = lNoRiProvider;
        arrayList2 = arrayList;
        AnonymousClass4 anonymousClass6 = lNoRiProvider2.new AnonymousClass4(str6, str4, str5, null);
        anonymousClass1.L$0 = continuation2;
        anonymousClass1.L$1 = continuation2;
        anonymousClass1.L$2 = continuation2;
        anonymousClass1.L$3 = continuation2;
        anonymousClass1.L$4 = continuation2;
        anonymousClass1.L$5 = continuation2;
        anonymousClass1.L$6 = continuation2;
        anonymousClass1.label = 4;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lNoRiProvider2, str3, str7, arrayList2, false, anonymousClass6, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj2) {
            return obj2;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LNoRiProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: LNoRiProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LNoRiProvider$load$2", f = "LNoRiProvider.kt", i = {}, l = {145}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ ArrayList<ChapterData> $chaptersList;
        final /* synthetic */ List<LNoRiVolume> $volumes;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ LNoRiProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(List<LNoRiVolume> list, LNoRiProvider lNoRiProvider, ArrayList<ChapterData> arrayList, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$volumes = list;
            this.this$0 = lNoRiProvider;
            this.$chaptersList = arrayList;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$volumes, this.this$0, this.$chaptersList, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                List<LNoRiVolume> list = this.$volumes;
                LNoRiProvider lNoRiProvider = this.this$0;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    arrayList.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new LNoRiProvider$load$2$deferreds$1$1((LNoRiVolume) it.next(), lNoRiProvider, null), 3, null));
                }
                this.label = 1;
                obj = AwaitKt.awaitAll(arrayList, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            List listFlatten = CollectionsKt.flatten((Iterable) obj);
            ArrayList<ChapterData> arrayList2 = this.$chaptersList;
            Iterator it2 = listFlatten.iterator();
            while (it2.hasNext()) {
                arrayList2.add((ChapterData) it2.next());
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LNoRiProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: LNoRiProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LNoRiProvider$load$3", f = "LNoRiProvider.kt", i = {}, l = {169}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ ArrayList<ChapterData> $chaptersList;
        final /* synthetic */ Elements $volumeCards;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ LNoRiProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(Elements elements, LNoRiProvider lNoRiProvider, ArrayList<ChapterData> arrayList, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$volumeCards = elements;
            this.this$0 = lNoRiProvider;
            this.$chaptersList = arrayList;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$volumeCards, this.this$0, this.$chaptersList, continuation);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                Elements volumeCards = this.$volumeCards;
                Intrinsics.checkNotNullExpressionValue(volumeCards, "$volumeCards");
                LNoRiProvider lNoRiProvider = this.this$0;
                ArrayList arrayList = new ArrayList();
                Iterator<Element> it = volumeCards.iterator();
                while (it.hasNext()) {
                    Element elementSelectFirst = it.next().selectFirst("a.stretched-link");
                    Deferred deferredAsync$default = null;
                    String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
                    if (strAttr != null) {
                        Intrinsics.checkNotNull(strAttr);
                        deferredAsync$default = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new LNoRiProvider$load$3$deferreds$1$1(MainAPIKt.fixUrl(lNoRiProvider, strAttr), lNoRiProvider, null), 3, null);
                    }
                    if (deferredAsync$default != null) {
                        arrayList.add(deferredAsync$default);
                    }
                }
                this.label = 1;
                obj = AwaitKt.awaitAll(arrayList, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            List listFlatten = CollectionsKt.flatten((Iterable) obj);
            ArrayList<ChapterData> arrayList2 = this.$chaptersList;
            Iterator it2 = listFlatten.iterator();
            while (it2.hasNext()) {
                arrayList2.add((ChapterData) it2.next());
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LNoRiProvider$load$4, reason: invalid class name */
    /* JADX INFO: compiled from: LNoRiProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LNoRiProvider$load$4", f = "LNoRiProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $poster;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(String str, String str2, String str3, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$poster = str;
            this.$synopsis = str2;
            this.$author = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = LNoRiProvider.this.new AnonymousClass4(this.$poster, this.$synopsis, this.$author, continuation);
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
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(LNoRiProvider.this, this.$poster));
            streamResponse.setSynopsis(this.$synopsis);
            streamResponse.setAuthor(this.$author);
            return Unit.INSTANCE;
        }
    }
}
