package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.nicehttp.ResponseParser;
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
import java.util.ArrayList;
import java.util.Comparator;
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
import kotlin.comparisons.ComparisonsKt;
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
import kotlin.jvm.internal.Reflection;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScopeKt;
import org.json.JSONArray;
import org.json.JSONObject;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: WattpadProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0010\u0018\u0000 ;2\u00020\u0001:\u000b9:;<=>?@ABCB\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010#\u001a\b\u0012\u0004\u0012\u00020$0\u00142\u0006\u0010%\u001a\u00020&H\u0002J\u0016\u0010'\u001a\u00020(2\u0006\u0010)\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010*J\u0016\u0010+\u001a\u00020\u00042\u0006\u0010)\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010*J4\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020\f2\b\u0010/\u001a\u0004\u0018\u00010\u00042\b\u00100\u001a\u0004\u0018\u00010\u00042\b\u00101\u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u00102J,\u00103\u001a\b\u0012\u0004\u0012\u0002040\u00142\u0006\u0010)\u001a\u00020\u00042\u0006\u0010.\u001a\u00020\f2\u0006\u00105\u001a\u00020\u0006H\u0096@¢\u0006\u0002\u00106J\u001c\u00107\u001a\b\u0012\u0004\u0012\u00020$0\u00142\u0006\u00108\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010*R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u00020\u0006X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0014\u0010\t\u001a\u00020\u0006X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\bR\u0014\u0010\u000b\u001a\u00020\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0014\u0010\u0018\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u0014\u0010\u001b\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001aR\u001a\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001f\u001a\u00020 X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"¨\u0006D"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "currentLang", "", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "langHeaders", "", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "novelIdRequired", "Ljava/util/concurrent/ConcurrentHashMap;", "rateLimitTime", "", "getRateLimitTime", "()J", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "dc", "Lorg/jsoup/nodes/Document;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "Author", "ChapterWrapper", "Companion", "LoadPageResponse", "Part", "Root", "Story", "TextUrl", "WChapterData", "WattpadReviewItem", "WattpadReviewResponse", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class WattpadProvider extends MainAPI {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final Lazy<ObjectMapper> mapper$delegate = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$Companion$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final String mainUrl = "https://www.wattpad.com";
    private final String name = "Wattpad";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_wattpad;
    private final int iconBackgroundId = R.color.wattpadColor;
    private final long rateLimitTime = 500;
    private final boolean hasReviews = true;
    private final ConcurrentHashMap<String, String> novelIdRequired = new ConcurrentHashMap<>();
    private final Map<String, String> langHeaders = MapsKt.mapOf(TuplesKt.to("", "en-US,en;q=0.9"), TuplesKt.to("5", "es-ES,es;q=0.9"), TuplesKt.to("14", "pl-PL,pl;q=0.9"), TuplesKt.to("16", "ar-EG,ar;q=0.9"), TuplesKt.to("24", "cs-CZ,cs;q=0.9"), TuplesKt.to("4", "de-DE,de;q=0.9"), TuplesKt.to("18", "tl-PH,tl;q=0.9"), TuplesKt.to("2", "fr-FR,fr;q=0.9"), TuplesKt.to("21", "hi-IN,hi;q=0.9"), TuplesKt.to("20", "id-ID,id;q=0.9"), TuplesKt.to("3", "it-IT,it-IT;q=0.9"), TuplesKt.to("17", "he-IL,he;q=0.9"), TuplesKt.to("22", "ms-MY,ms;q=0.9"), TuplesKt.to("13", "nl-NL,nl;q=0.9"), TuplesKt.to("6", "pt-PT,pt;q=0.9"), TuplesKt.to("15", "ro-RO,ro;q=0.9"), TuplesKt.to("7", "ru-RU,ru;q=0.9"), TuplesKt.to("23", "tr-TR,tr;q=0.9"), TuplesKt.to("46", "uk-UA,uk;q=0.9"), TuplesKt.to("19", "vi-VN,vi;q=0.9"));
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("English", ""), TuplesKt.to("Español", "5"), TuplesKt.to("Polski", "14"), TuplesKt.to("العربية", "16"), TuplesKt.to("Česky", "24"), TuplesKt.to("Deutsch", "4"), TuplesKt.to("Filipino", "18"), TuplesKt.to("Français", "2"), TuplesKt.to("हिन्दी", "21"), TuplesKt.to("Bahasa Indonesia", "20"), TuplesKt.to("Italiano", "3"), TuplesKt.to("עברית", "17"), TuplesKt.to("Bahasa Melayu", "22"), TuplesKt.to("Nederlands", "13"), TuplesKt.to("Português", "6"), TuplesKt.to("Română", "15"), TuplesKt.to("Русский", "7"), TuplesKt.to("Türkçe", "23"), TuplesKt.to("Українська", "46"), TuplesKt.to("Tiếng Việt", "19")});
    private String currentLang = "en-US,en;q=0.9";

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WattpadProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WattpadProvider", f = "WattpadProvider.kt", i = {0, 0}, l = {138, 164}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return WattpadProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WattpadProvider", f = "WattpadProvider.kt", i = {}, l = {220, 234, 237}, m = "loadHtml", n = {}, s = {})
    static final class C02131 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C02131(Continuation<? super C02131> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WattpadProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WattpadProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WattpadProvider", f = "WattpadProvider.kt", i = {0, 0}, l = {97}, m = "loadMainPage", n = {"this", "nextUrl"}, s = {"L$0", "L$1"})
    static final class C02141 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02141(Continuation<? super C02141> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WattpadProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WattpadProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WattpadProvider", f = "WattpadProvider.kt", i = {}, l = {199}, m = "loadReviews", n = {}, s = {})
    static final class C02151 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C02151(Continuation<? super C02151> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WattpadProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WattpadProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WattpadProvider", f = "WattpadProvider.kt", i = {0}, l = {111}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C02161 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02161(Continuation<? super C02161> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WattpadProvider.this.search(null, this);
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public String getMainUrl() {
        return this.mainUrl;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public String getName() {
        return this.name;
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
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public long getRateLimitTime() {
        return this.rateLimitTime;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasReviews() {
        return this.hasReviews;
    }

    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001e\u0010\n\u001a\u0002H\u000b\"\u0006\b\u0000\u0010\u000b\u0018\u00012\u0006\u0010\f\u001a\u00020\rH\u0082\b¢\u0006\u0002\u0010\u000eR#\u0010\u0003\u001a\n \u0005*\u0004\u0018\u00010\u00040\u00048BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\b\u0010\t\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$Companion;", "", "()V", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "parseJson", "T", "json", "", "(Ljava/lang/String;)Ljava/lang/Object;", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ObjectMapper getMapper() {
            return (ObjectMapper) WattpadProvider.mapper$delegate.getValue();
        }

        private final /* synthetic */ <T> T parseJson(String json) {
            ObjectMapper mapper = getMapper();
            Intrinsics.checkNotNullExpressionValue(mapper, "access$getMapper(...)");
            Intrinsics.needClassReification();
            return (T) mapper.readValue(json, new TypeReference<T>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$Companion$parseJson$$inlined$readValue$1
            });
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C02141 c02141;
        String str4;
        WattpadProvider wattpadProvider;
        ArrayList arrayListEmptyList;
        String url;
        if (continuation instanceof C02141) {
            c02141 = (C02141) continuation;
            if ((c02141.label & Integer.MIN_VALUE) != 0) {
                c02141.label -= Integer.MIN_VALUE;
            } else {
                c02141 = new C02141(continuation);
            }
        } else {
            c02141 = new C02141(continuation);
        }
        Object obj = c02141.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02141.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = "";
            String str6 = this.langHeaders.get(str == null ? "" : str);
            if (str6 == null) {
                str6 = "en-US,en;q=0.9";
            }
            this.currentLang = str6;
            String str7 = str;
            if (str7 != null && !StringsKt.isBlank(str7)) {
                str5 = "language=" + str + "&";
            }
            str4 = "https://api.wattpad.com/v5/hotlist?tags=romance&" + str5 + "offset=" + ((i * 20) - 20) + "&limit=20";
            Requests app = MainActivity.INSTANCE.getApp();
            c02141.L$0 = this;
            c02141.L$1 = str4;
            c02141.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c02141, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            wattpadProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c02141.L$1;
            wattpadProvider = (WattpadProvider) c02141.L$0;
            ResultKt.throwOnFailure(obj);
        }
        NiceResponse niceResponse = (NiceResponse) obj;
        ResponseParser parser = niceResponse.getParser();
        Intrinsics.checkNotNull(parser);
        List<Story> stories = ((Root) parser.parse(niceResponse.getText(), Reflection.getOrCreateKotlinClass(Root.class))).getStories();
        if (stories == null) {
            arrayListEmptyList = CollectionsKt.emptyList();
        } else {
            ArrayList arrayList = new ArrayList();
            for (final Story story : stories) {
                WattpadProvider wattpadProvider2 = wattpadProvider;
                String title = story.getTitle();
                SearchResponse searchResponseNewSearchResponse$default = null;
                if (title != null && (url = story.getUrl()) != null) {
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(wattpadProvider2, title, url, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$loadMainPage$results$1$1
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
                            newSearchResponse.setPosterUrl(story.getCover());
                        }
                    }, 4, null);
                }
                if (searchResponseNewSearchResponse$default != null) {
                    arrayList.add(searchResponseNewSearchResponse$default);
                }
            }
            arrayListEmptyList = arrayList;
        }
        return new HeadMainPageResponse(str4, arrayListEmptyList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C02161 c02161;
        WattpadProvider wattpadProvider;
        if (continuation instanceof C02161) {
            c02161 = (C02161) continuation;
            if ((c02161.label & Integer.MIN_VALUE) != 0) {
                c02161.label -= Integer.MIN_VALUE;
            } else {
                c02161 = new C02161(continuation);
            }
        } else {
            c02161 = new C02161(continuation);
        }
        Object obj = c02161.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02161.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/search/" + str;
            Requests app = MainActivity.INSTANCE.getApp();
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to("accept-language", this.currentLang));
            c02161.L$0 = this;
            c02161.label = 1;
            obj = Requests.get$default(app, str2, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c02161, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            wattpadProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            wattpadProvider = (WattpadProvider) c02161.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select(".story-card");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            WattpadProvider wattpadProvider2 = wattpadProvider;
            String strFixUrlNull = MainAPIKt.fixUrlNull(wattpadProvider2, element.attr("href"));
            SearchResponse searchResponse = null;
            if (strFixUrlNull != null) {
                Element elementSelectFirst = element.selectFirst(".story-card-data > .cover > img");
                String strFixUrlNull2 = MainAPIKt.fixUrlNull(wattpadProvider2, elementSelectFirst != null ? elementSelectFirst.attr("src") : null);
                Element elementSelectFirst2 = element.selectFirst(".story-card-data > .story-info");
                if (elementSelectFirst2 != null) {
                    Element elementSelectFirst3 = elementSelectFirst2.selectFirst(".sr-only");
                    String strText = elementSelectFirst3 != null ? elementSelectFirst3.text() : null;
                    if (strText != null) {
                        searchResponse = new SearchResponse(strText, strFixUrlNull, strFixUrlNull2, null, null, wattpadProvider.getName(), null, 88, null);
                    }
                }
            }
            if (searchResponse != null) {
                arrayList.add(searchResponse);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Exception {
        AnonymousClass1 anonymousClass1;
        Object obj;
        WattpadProvider wattpadProvider;
        String str2;
        String value;
        String value2;
        ArrayList arrayListEmptyList;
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
                wattpadProvider = (WattpadProvider) anonymousClass1.L$0;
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
        wattpadProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj2;
        NiceResponse niceResponse = (NiceResponse) objNewStreamResponse$default;
        MatchResult matchResultFind$default = Regex.find$default(new Regex("<script>.*?window._+remix.*?</script>"), niceResponse.getText(), 0, 2, null);
        if (matchResultFind$default == null || (value = matchResultFind$default.getValue()) == null) {
            throw new Exception("Failed to parse Wattpad page remix script");
        }
        MatchResult matchResultFind$default2 = Regex.find$default(new Regex("\\{.*\\}"), value, 0, 2, null);
        if (matchResultFind$default2 == null || (value2 = matchResultFind$default2.getValue()) == null) {
            throw new Exception("Failed to extract JSON state");
        }
        JSONObject jSONObject = new JSONObject(value2).getJSONObject("state").getJSONObject("loaderData");
        JSONArray jSONArrayNames = jSONObject.names();
        Intrinsics.checkNotNull(jSONArrayNames);
        String string = jSONObject.getString(jSONArrayNames.getString(jSONObject.length() - 1));
        Companion companion = INSTANCE;
        Intrinsics.checkNotNull(string);
        ObjectMapper mapper = companion.getMapper();
        Intrinsics.checkNotNullExpressionValue(mapper, "access$getMapper(...)");
        LoadPageResponse loadPageResponse = (LoadPageResponse) mapper.readValue(string, new TypeReference<LoadPageResponse>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$load$$inlined$parseJson$1
        });
        Story story = loadPageResponse.getStory();
        if (story == null) {
            throw new Exception("Story details not found in Wattpad page data");
        }
        String id = story.getId();
        if (id != null) {
            wattpadProvider.novelIdRequired.put(str2, id);
        }
        List<Part> parts = story.getParts();
        if (parts != null) {
            ArrayList arrayList = new ArrayList();
            for (Part part : parts) {
                String url = part.getUrl();
                if (url == null) {
                    chapterDataNewChapterData$default = null;
                } else {
                    String title = part.getTitle();
                    if (title == null) {
                        title = "Chapter";
                    }
                    final String formattedCreateDate = part.getFormattedCreateDate();
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(wattpadProvider, title, url, false, new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$load$ch$1$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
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
                            newChapterData.setDateOfRelease(formattedCreateDate);
                        }
                    }, 4, null);
                }
                if (chapterDataNewChapterData$default != null) {
                    arrayList.add(chapterDataNewChapterData$default);
                }
            }
            arrayListEmptyList = arrayList;
        } else {
            arrayListEmptyList = null;
        }
        WattpadProvider wattpadProvider2 = wattpadProvider;
        String title2 = loadPageResponse.getTitle();
        if (title2 == null) {
            title2 = "Wattpad Novel";
        }
        String str4 = title2;
        if (arrayListEmptyList == null) {
            arrayListEmptyList = CollectionsKt.emptyList();
        }
        AnonymousClass3 anonymousClass3 = new AnonymousClass3(story, wattpadProvider, niceResponse, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(wattpadProvider2, str4, str2, arrayListEmptyList, false, anonymousClass3, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WattpadProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WattpadProvider$load$3", f = "WattpadProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ NiceResponse $response;
        final /* synthetic */ Story $story;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ WattpadProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(Story story, WattpadProvider wattpadProvider, NiceResponse niceResponse, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$story = story;
            this.this$0 = wattpadProvider;
            this.$response = niceResponse;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$story, this.this$0, this.$response, continuation);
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
            Author author = this.$story.getAuthor();
            ArrayList arrayList = null;
            streamResponse.setAuthor(author != null ? author.getUsername() : null);
            streamResponse.setPosterUrl(this.$story.getCover());
            streamResponse.setPeopleVoted(this.$story.getVoteCount());
            streamResponse.setViews(this.$story.getVoteCount());
            streamResponse.setSynopsis(this.$story.getDescription());
            List<String> tags = this.$story.getTags();
            if (tags != null) {
                ArrayList arrayList2 = new ArrayList();
                Iterator<T> it = tags.iterator();
                while (it.hasNext()) {
                    String string = StringsKt.trim((CharSequence) it.next()).toString();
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
            streamResponse.setRelated(this.this$0.getRelated(this.$response.getDocument()));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<SearchResponse> getRelated(Document dc) {
        Elements elementsSelect = dc.select("div[data-testid=similar-stories-slide-column] > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            String strAttr = element.attr("href");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst = element.selectFirst("h5");
                String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$getRelated$1$1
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
                            WattpadProvider wattpadProvider = this.this$0;
                            Element elementSelectFirst2 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(wattpadProvider, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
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
        C02151 c02151;
        if (continuation instanceof C02151) {
            c02151 = (C02151) continuation;
            if ((c02151.label & Integer.MIN_VALUE) != 0) {
                c02151.label -= Integer.MIN_VALUE;
            } else {
                c02151 = new C02151(continuation);
            }
        } else {
            c02151 = new C02151(continuation);
        }
        Object obj = c02151.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02151.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                String str2 = this.novelIdRequired.get(str);
                if (str2 == null) {
                    return CollectionsKt.emptyList();
                }
                String str3 = getMainUrl() + "/api/review/get?serie_id=" + str2 + "&page=" + (i - 1) + "&sort=most_liked";
                Requests app = MainActivity.INSTANCE.getApp();
                c02151.label = 1;
                obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c02151, 4094, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i2 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            String text = ((NiceResponse) obj).getText();
            ObjectMapper mapper = INSTANCE.getMapper();
            Intrinsics.checkNotNullExpressionValue(mapper, "access$getMapper(...)");
            List<WattpadReviewItem> data = ((WattpadReviewResponse) mapper.readValue(text, new TypeReference<WattpadReviewResponse>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$loadReviews$$inlined$parseJson$1
            })).getData();
            if (data == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (WattpadReviewItem wattpadReviewItem : data) {
                String comment = wattpadReviewItem.getComment();
                UserReview userReview = null;
                if (comment != null) {
                    String username = wattpadReviewItem.getUsername();
                    if (username == null) {
                        username = "User";
                    }
                    String str4 = username;
                    String createdAt = wattpadReviewItem.getCreatedAt();
                    Integer rate = wattpadReviewItem.getRate();
                    userReview = new UserReview(comment, null, str4, createdAt, null, rate != null ? Boxing.boxInt(rate.intValue() * 200) : null, null);
                }
                if (userReview != null) {
                    arrayList.add(userReview);
                }
            }
            return arrayList;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Exception {
        C02131 c02131;
        Object obj;
        Object obj2;
        List<String> groupValues;
        String str2;
        WChapterData data;
        String text;
        if (continuation instanceof C02131) {
            c02131 = (C02131) continuation;
            if ((c02131.label & Integer.MIN_VALUE) != 0) {
                c02131.label -= Integer.MIN_VALUE;
            } else {
                c02131 = new C02131(continuation);
            }
        } else {
            c02131 = new C02131(continuation);
        }
        Object obj3 = c02131.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02131.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj3);
            Requests app = MainActivity.INSTANCE.getApp();
            c02131.label = 1;
            obj = coroutine_suspended;
            obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c02131, 4094, null);
            if (obj2 == obj) {
                return obj;
            }
        } else {
            if (i != 1) {
                if (i == 2) {
                    ResultKt.throwOnFailure(obj3);
                    return ((NiceResponse) obj3).getText();
                }
                if (i != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj3);
                return CollectionsKt.joinToString$default(CollectionsKt.sortedWith((Iterable) obj3, new Comparator() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$$inlined$sortedBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues((Integer) ((Pair) t).getFirst(), (Integer) ((Pair) t2).getFirst());
                    }
                }), "", null, null, 0, null, new Function1<Pair<? extends Integer, ? extends String>, CharSequence>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider.loadHtml.2
                    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final CharSequence invoke2(Pair<Integer, String> it) {
                        Intrinsics.checkNotNullParameter(it, "it");
                        return it.getSecond();
                    }

                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ CharSequence invoke(Pair<? extends Integer, ? extends String> pair) {
                        return invoke2((Pair<Integer, String>) pair);
                    }
                }, 30, null);
            }
            ResultKt.throwOnFailure(obj3);
            obj2 = obj3;
            obj = coroutine_suspended;
        }
        MatchResult matchResultFind$default = Regex.find$default(new Regex("window\\.prefetched\\s*=\\s*(\\{.*\\})"), ((NiceResponse) obj2).getText(), 0, 2, null);
        if (matchResultFind$default != null && (groupValues = matchResultFind$default.getGroupValues()) != null && (str2 = groupValues.get(1)) != null) {
            ObjectMapper mapper = INSTANCE.getMapper();
            Intrinsics.checkNotNullExpressionValue(mapper, "access$getMapper(...)");
            ChapterWrapper chapterWrapper = (ChapterWrapper) CollectionsKt.firstOrNull(((Map) mapper.readValue(str2, new TypeReference<Map<String, ? extends ChapterWrapper>>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$$inlined$parseJson$1
            })).values());
            if (chapterWrapper == null || (data = chapterWrapper.getData()) == null) {
                throw new Exception("Chapter data not found in page prefetched data");
            }
            Integer pages = data.getPages();
            int iIntValue = pages != null ? pages.intValue() : 1;
            TextUrl textUrl = data.getTextUrl();
            if (textUrl == null || (text = textUrl.getText()) == null) {
                throw new Exception("Chapter text URL not found in page prefetched data");
            }
            if (iIntValue == 1) {
                c02131.label = 2;
                Object obj4 = Requests.get$default(MainActivity.INSTANCE.getApp(), text + "1", null, null, null, null, false, 0, null, 0L, null, false, null, c02131, 4094, null);
                if (obj4 == obj) {
                    return obj;
                }
                obj3 = obj4;
                return ((NiceResponse) obj3).getText();
            }
            WattpadProvider$loadHtml$pages$1 wattpadProvider$loadHtml$pages$1 = new WattpadProvider$loadHtml$pages$1(iIntValue, text, null);
            c02131.label = 3;
            Object objCoroutineScope = CoroutineScopeKt.coroutineScope(wattpadProvider$loadHtml$pages$1, c02131);
            if (objCoroutineScope == obj) {
                return obj;
            }
            obj3 = objCoroutineScope;
            return CollectionsKt.joinToString$default(CollectionsKt.sortedWith((Iterable) obj3, new Comparator() { // from class: com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues((Integer) ((Pair) t).getFirst(), (Integer) ((Pair) t2).getFirst());
                }
            }), "", null, null, 0, null, new Function1<Pair<? extends Integer, ? extends String>, CharSequence>() { // from class: com.lagradost.quicknovel.providers.WattpadProvider.loadHtml.2
                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final CharSequence invoke2(Pair<Integer, String> it) {
                    Intrinsics.checkNotNullParameter(it, "it");
                    return it.getSecond();
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ CharSequence invoke(Pair<? extends Integer, ? extends String> pair) {
                    return invoke2((Pair<Integer, String>) pair);
                }
            }, 30, null);
        }
        throw new Exception("Failed to get Data");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0005HÆ\u0003J!\u0010\r\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0005HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00058\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u0014"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$LoadPageResponse;", "", "story", "Lcom/lagradost/quicknovel/providers/WattpadProvider$Story;", "title", "", "(Lcom/lagradost/quicknovel/providers/WattpadProvider$Story;Ljava/lang/String;)V", "getStory", "()Lcom/lagradost/quicknovel/providers/WattpadProvider$Story;", "getTitle", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class LoadPageResponse {
        private final Story story;
        private final String title;

        /* JADX WARN: Multi-variable type inference failed */
        public LoadPageResponse() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ LoadPageResponse copy$default(LoadPageResponse loadPageResponse, Story story, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                story = loadPageResponse.story;
            }
            if ((i & 2) != 0) {
                str = loadPageResponse.title;
            }
            return loadPageResponse.copy(story, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Story getStory() {
            return this.story;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        public final LoadPageResponse copy(Story story, String title) {
            return new LoadPageResponse(story, title);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof LoadPageResponse)) {
                return false;
            }
            LoadPageResponse loadPageResponse = (LoadPageResponse) other;
            return Intrinsics.areEqual(this.story, loadPageResponse.story) && Intrinsics.areEqual(this.title, loadPageResponse.title);
        }

        public int hashCode() {
            Story story = this.story;
            int iHashCode = (story == null ? 0 : story.hashCode()) * 31;
            String str = this.title;
            return iHashCode + (str != null ? str.hashCode() : 0);
        }

        public String toString() {
            return "LoadPageResponse(story=" + this.story + ", title=" + this.title + ")";
        }

        public LoadPageResponse(Story story, String str) {
            this.story = story;
            this.title = str;
        }

        public /* synthetic */ LoadPageResponse(Story story, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : story, (i & 2) != 0 ? null : str);
        }

        @JsonProperty("story")
        public final Story getStory() {
            return this.story;
        }

        @JsonProperty("title")
        public final String getTitle() {
            return this.title;
        }
    }

    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J-\u0010\u000e\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$Part;", "", "url", "", "title", "formattedCreateDate", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getFormattedCreateDate", "()Ljava/lang/String;", "getTitle", "getUrl", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class Part {
        private final String formattedCreateDate;
        private final String title;
        private final String url;

        public Part() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ Part copy$default(Part part, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = part.url;
            }
            if ((i & 2) != 0) {
                str2 = part.title;
            }
            if ((i & 4) != 0) {
                str3 = part.formattedCreateDate;
            }
            return part.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getFormattedCreateDate() {
            return this.formattedCreateDate;
        }

        public final Part copy(String url, String title, String formattedCreateDate) {
            return new Part(url, title, formattedCreateDate);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Part)) {
                return false;
            }
            Part part = (Part) other;
            return Intrinsics.areEqual(this.url, part.url) && Intrinsics.areEqual(this.title, part.title) && Intrinsics.areEqual(this.formattedCreateDate, part.formattedCreateDate);
        }

        public int hashCode() {
            String str = this.url;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.title;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.formattedCreateDate;
            return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "Part(url=" + this.url + ", title=" + this.title + ", formattedCreateDate=" + this.formattedCreateDate + ")";
        }

        public Part(String str, String str2, String str3) {
            this.url = str;
            this.title = str2;
            this.formattedCreateDate = str3;
        }

        public /* synthetic */ Part(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3);
        }

        @JsonProperty("url")
        public final String getUrl() {
            return this.url;
        }

        @JsonProperty("title")
        public final String getTitle() {
            return this.title;
        }

        @JsonProperty("formattedCreateDate")
        public final String getFormattedCreateDate() {
            return this.formattedCreateDate;
        }
    }

    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$Author;", "", "username", "", "(Ljava/lang/String;)V", "getUsername", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class Author {
        private final String username;

        /* JADX WARN: Multi-variable type inference failed */
        public Author() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ Author copy$default(Author author, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = author.username;
            }
            return author.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUsername() {
            return this.username;
        }

        public final Author copy(String username) {
            return new Author(username);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof Author) && Intrinsics.areEqual(this.username, ((Author) other).username);
        }

        public int hashCode() {
            String str = this.username;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "Author(username=" + this.username + ")";
        }

        public Author(String str) {
            this.username = str;
        }

        public /* synthetic */ Author(String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str);
        }

        @JsonProperty("username")
        public final String getUsername() {
            return this.username;
        }
    }

    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B/\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0002\u0010\tJ\u0011\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\u000fJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\bHÆ\u0003J8\u0010\u0014\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\bHÆ\u0001¢\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u0006HÖ\u0001J\t\u0010\u001a\u001a\u00020\bHÖ\u0001R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b8\u0007¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0017\u0010\u0005\u001a\u0004\u0018\u00010\u00068\u0007¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001b"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$Root;", "", "stories", "", "Lcom/lagradost/quicknovel/providers/WattpadProvider$Story;", "total", "", "nextUrl", "", "(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/String;)V", "getNextUrl", "()Ljava/lang/String;", "getStories", "()Ljava/util/List;", "getTotal", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "component1", "component2", "component3", "copy", "(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WattpadProvider$Root;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class Root {
        private final String nextUrl;
        private final List<Story> stories;
        private final Integer total;

        public Root() {
            this(null, null, null, 7, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ Root copy$default(Root root, List list, Integer num, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                list = root.stories;
            }
            if ((i & 2) != 0) {
                num = root.total;
            }
            if ((i & 4) != 0) {
                str = root.nextUrl;
            }
            return root.copy(list, num, str);
        }

        public final List<Story> component1() {
            return this.stories;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Integer getTotal() {
            return this.total;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getNextUrl() {
            return this.nextUrl;
        }

        public final Root copy(List<Story> stories, Integer total, String nextUrl) {
            return new Root(stories, total, nextUrl);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Root)) {
                return false;
            }
            Root root = (Root) other;
            return Intrinsics.areEqual(this.stories, root.stories) && Intrinsics.areEqual(this.total, root.total) && Intrinsics.areEqual(this.nextUrl, root.nextUrl);
        }

        public int hashCode() {
            List<Story> list = this.stories;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            Integer num = this.total;
            int iHashCode2 = (iHashCode + (num == null ? 0 : num.hashCode())) * 31;
            String str = this.nextUrl;
            return iHashCode2 + (str != null ? str.hashCode() : 0);
        }

        public String toString() {
            return "Root(stories=" + this.stories + ", total=" + this.total + ", nextUrl=" + this.nextUrl + ")";
        }

        public Root(List<Story> list, Integer num, String str) {
            this.stories = list;
            this.total = num;
            this.nextUrl = str;
        }

        public /* synthetic */ Root(List list, Integer num, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list, (i & 2) != 0 ? null : num, (i & 4) != 0 ? null : str);
        }

        @JsonProperty("stories")
        public final List<Story> getStories() {
            return this.stories;
        }

        @JsonProperty("total")
        public final Integer getTotal() {
            return this.total;
        }

        @JsonProperty("nextUrl")
        public final String getNextUrl() {
            return this.nextUrl;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\b\u001b\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B}\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0002\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\r\u0012\u0010\b\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u000f\u0018\u00010\r¢\u0006\u0002\u0010\u0010J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\bHÆ\u0003J\u0010\u0010$\u001a\u0004\u0018\u00010\nHÆ\u0003¢\u0006\u0002\u0010\u001dJ\u000b\u0010%\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010&\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\rHÆ\u0003J\u0011\u0010'\u001a\n\u0012\u0004\u0012\u00020\u000f\u0018\u00010\rHÆ\u0003J\u0086\u0001\u0010(\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\r2\u0010\b\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u000f\u0018\u00010\rHÆ\u0001¢\u0006\u0002\u0010)J\u0013\u0010*\u001a\u00020+2\b\u0010,\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010-\u001a\u00020\nHÖ\u0001J\t\u0010.\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b8\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0015\u0010\u000b\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0014R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0014R\u001b\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u000f\u0018\u00010\r8\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u001b\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\r8\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0018R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0014R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0014R\u0017\u0010\t\u001a\u0004\u0018\u00010\n8\u0007¢\u0006\n\n\u0002\u0010\u001e\u001a\u0004\b\u001c\u0010\u001d¨\u0006/"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$Story;", "", "id", "", "cover", "title", "url", "author", "Lcom/lagradost/quicknovel/providers/WattpadProvider$Author;", "voteCount", "", "description", "tags", "", "parts", "Lcom/lagradost/quicknovel/providers/WattpadProvider$Part;", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WattpadProvider$Author;Ljava/lang/Integer;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V", "getAuthor", "()Lcom/lagradost/quicknovel/providers/WattpadProvider$Author;", "getCover", "()Ljava/lang/String;", "getDescription", "getId", "getParts", "()Ljava/util/List;", "getTags", "getTitle", "getUrl", "getVoteCount", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WattpadProvider$Author;Ljava/lang/Integer;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WattpadProvider$Story;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class Story {
        private final Author author;
        private final String cover;
        private final String description;
        private final String id;
        private final List<Part> parts;
        private final List<String> tags;
        private final String title;
        private final String url;
        private final Integer voteCount;

        public Story() {
            this(null, null, null, null, null, null, null, null, null, 511, null);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getCover() {
            return this.cover;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Author getAuthor() {
            return this.author;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final Integer getVoteCount() {
            return this.voteCount;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        public final List<String> component8() {
            return this.tags;
        }

        public final List<Part> component9() {
            return this.parts;
        }

        public final Story copy(String id, String cover, String title, String url, Author author, Integer voteCount, String description, List<String> tags, List<Part> parts) {
            return new Story(id, cover, title, url, author, voteCount, description, tags, parts);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Story)) {
                return false;
            }
            Story story = (Story) other;
            return Intrinsics.areEqual(this.id, story.id) && Intrinsics.areEqual(this.cover, story.cover) && Intrinsics.areEqual(this.title, story.title) && Intrinsics.areEqual(this.url, story.url) && Intrinsics.areEqual(this.author, story.author) && Intrinsics.areEqual(this.voteCount, story.voteCount) && Intrinsics.areEqual(this.description, story.description) && Intrinsics.areEqual(this.tags, story.tags) && Intrinsics.areEqual(this.parts, story.parts);
        }

        public int hashCode() {
            String str = this.id;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.cover;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.title;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.url;
            int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
            Author author = this.author;
            int iHashCode5 = (iHashCode4 + (author == null ? 0 : author.hashCode())) * 31;
            Integer num = this.voteCount;
            int iHashCode6 = (iHashCode5 + (num == null ? 0 : num.hashCode())) * 31;
            String str5 = this.description;
            int iHashCode7 = (iHashCode6 + (str5 == null ? 0 : str5.hashCode())) * 31;
            List<String> list = this.tags;
            int iHashCode8 = (iHashCode7 + (list == null ? 0 : list.hashCode())) * 31;
            List<Part> list2 = this.parts;
            return iHashCode8 + (list2 != null ? list2.hashCode() : 0);
        }

        public String toString() {
            return "Story(id=" + this.id + ", cover=" + this.cover + ", title=" + this.title + ", url=" + this.url + ", author=" + this.author + ", voteCount=" + this.voteCount + ", description=" + this.description + ", tags=" + this.tags + ", parts=" + this.parts + ")";
        }

        public Story(String str, String str2, String str3, String str4, Author author, Integer num, String str5, List<String> list, List<Part> list2) {
            this.id = str;
            this.cover = str2;
            this.title = str3;
            this.url = str4;
            this.author = author;
            this.voteCount = num;
            this.description = str5;
            this.tags = list;
            this.parts = list2;
        }

        public /* synthetic */ Story(String str, String str2, String str3, String str4, Author author, Integer num, String str5, List list, List list2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : str4, (i & 16) != 0 ? null : author, (i & 32) != 0 ? null : num, (i & 64) != 0 ? null : str5, (i & 128) != 0 ? null : list, (i & 256) == 0 ? list2 : null);
        }

        @JsonProperty("id")
        public final String getId() {
            return this.id;
        }

        @JsonProperty("cover")
        public final String getCover() {
            return this.cover;
        }

        @JsonProperty("title")
        public final String getTitle() {
            return this.title;
        }

        @JsonProperty("url")
        public final String getUrl() {
            return this.url;
        }

        @JsonProperty("author")
        public final Author getAuthor() {
            return this.author;
        }

        @JsonProperty("voteCount")
        public final Integer getVoteCount() {
            return this.voteCount;
        }

        @JsonProperty("description")
        public final String getDescription() {
            return this.description;
        }

        @JsonProperty("tags")
        public final List<String> getTags() {
            return this.tags;
        }

        @JsonProperty("parts")
        public final List<Part> getParts() {
            return this.parts;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$ChapterWrapper;", "", "data", "Lcom/lagradost/quicknovel/providers/WattpadProvider$WChapterData;", "(Lcom/lagradost/quicknovel/providers/WattpadProvider$WChapterData;)V", "getData", "()Lcom/lagradost/quicknovel/providers/WattpadProvider$WChapterData;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class ChapterWrapper {
        private final WChapterData data;

        /* JADX WARN: Multi-variable type inference failed */
        public ChapterWrapper() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ ChapterWrapper copy$default(ChapterWrapper chapterWrapper, WChapterData wChapterData, int i, Object obj) {
            if ((i & 1) != 0) {
                wChapterData = chapterWrapper.data;
            }
            return chapterWrapper.copy(wChapterData);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final WChapterData getData() {
            return this.data;
        }

        public final ChapterWrapper copy(WChapterData data) {
            return new ChapterWrapper(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ChapterWrapper) && Intrinsics.areEqual(this.data, ((ChapterWrapper) other).data);
        }

        public int hashCode() {
            WChapterData wChapterData = this.data;
            if (wChapterData == null) {
                return 0;
            }
            return wChapterData.hashCode();
        }

        public String toString() {
            return "ChapterWrapper(data=" + this.data + ")";
        }

        public ChapterWrapper(WChapterData wChapterData) {
            this.data = wChapterData;
        }

        public /* synthetic */ ChapterWrapper(WChapterData wChapterData, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : wChapterData);
        }

        @JsonProperty("data")
        public final WChapterData getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0002\u0010\bJ\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\nJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0007HÆ\u0003J2\u0010\u0013\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÆ\u0001¢\u0006\u0002\u0010\u0014J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0007HÖ\u0001R\u0017\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\n\n\u0002\u0010\u000b\u001a\u0004\b\t\u0010\nR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u00078\u0007¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00058\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001a"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$WChapterData;", "", "pages", "", "textUrl", "Lcom/lagradost/quicknovel/providers/WattpadProvider$TextUrl;", "storyText", "", "(Ljava/lang/Integer;Lcom/lagradost/quicknovel/providers/WattpadProvider$TextUrl;Ljava/lang/String;)V", "getPages", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getStoryText", "()Ljava/lang/String;", "getTextUrl", "()Lcom/lagradost/quicknovel/providers/WattpadProvider$TextUrl;", "component1", "component2", "component3", "copy", "(Ljava/lang/Integer;Lcom/lagradost/quicknovel/providers/WattpadProvider$TextUrl;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WattpadProvider$WChapterData;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WChapterData {
        private final Integer pages;
        private final String storyText;
        private final TextUrl textUrl;

        public WChapterData() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ WChapterData copy$default(WChapterData wChapterData, Integer num, TextUrl textUrl, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                num = wChapterData.pages;
            }
            if ((i & 2) != 0) {
                textUrl = wChapterData.textUrl;
            }
            if ((i & 4) != 0) {
                str = wChapterData.storyText;
            }
            return wChapterData.copy(num, textUrl, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Integer getPages() {
            return this.pages;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final TextUrl getTextUrl() {
            return this.textUrl;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getStoryText() {
            return this.storyText;
        }

        public final WChapterData copy(Integer pages, TextUrl textUrl, String storyText) {
            return new WChapterData(pages, textUrl, storyText);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WChapterData)) {
                return false;
            }
            WChapterData wChapterData = (WChapterData) other;
            return Intrinsics.areEqual(this.pages, wChapterData.pages) && Intrinsics.areEqual(this.textUrl, wChapterData.textUrl) && Intrinsics.areEqual(this.storyText, wChapterData.storyText);
        }

        public int hashCode() {
            Integer num = this.pages;
            int iHashCode = (num == null ? 0 : num.hashCode()) * 31;
            TextUrl textUrl = this.textUrl;
            int iHashCode2 = (iHashCode + (textUrl == null ? 0 : textUrl.hashCode())) * 31;
            String str = this.storyText;
            return iHashCode2 + (str != null ? str.hashCode() : 0);
        }

        public String toString() {
            return "WChapterData(pages=" + this.pages + ", textUrl=" + this.textUrl + ", storyText=" + this.storyText + ")";
        }

        public WChapterData(Integer num, TextUrl textUrl, String str) {
            this.pages = num;
            this.textUrl = textUrl;
            this.storyText = str;
        }

        public /* synthetic */ WChapterData(Integer num, TextUrl textUrl, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : num, (i & 2) != 0 ? null : textUrl, (i & 4) != 0 ? null : str);
        }

        @JsonProperty("pages")
        public final Integer getPages() {
            return this.pages;
        }

        @JsonProperty("text_url")
        public final TextUrl getTextUrl() {
            return this.textUrl;
        }

        @JsonProperty("storyText")
        public final String getStoryText() {
            return this.storyText;
        }
    }

    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$TextUrl;", "", "text", "", "(Ljava/lang/String;)V", "getText", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class TextUrl {
        private final String text;

        /* JADX WARN: Multi-variable type inference failed */
        public TextUrl() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ TextUrl copy$default(TextUrl textUrl, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = textUrl.text;
            }
            return textUrl.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getText() {
            return this.text;
        }

        public final TextUrl copy(String text) {
            return new TextUrl(text);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof TextUrl) && Intrinsics.areEqual(this.text, ((TextUrl) other).text);
        }

        public int hashCode() {
            String str = this.text;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "TextUrl(text=" + this.text + ")";
        }

        public TextUrl(String str) {
            this.text = str;
        }

        public /* synthetic */ TextUrl(String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str);
        }

        @JsonProperty("text")
        public final String getText() {
            return this.text;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$WattpadReviewResponse;", "", "data", "", "Lcom/lagradost/quicknovel/providers/WattpadProvider$WattpadReviewItem;", "(Ljava/util/List;)V", "getData", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class WattpadReviewResponse {
        private final List<WattpadReviewItem> data;

        /* JADX WARN: Multi-variable type inference failed */
        public WattpadReviewResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WattpadReviewResponse copy$default(WattpadReviewResponse wattpadReviewResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wattpadReviewResponse.data;
            }
            return wattpadReviewResponse.copy(list);
        }

        public final List<WattpadReviewItem> component1() {
            return this.data;
        }

        public final WattpadReviewResponse copy(List<WattpadReviewItem> data) {
            return new WattpadReviewResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WattpadReviewResponse) && Intrinsics.areEqual(this.data, ((WattpadReviewResponse) other).data);
        }

        public int hashCode() {
            List<WattpadReviewItem> list = this.data;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "WattpadReviewResponse(data=" + this.data + ")";
        }

        public WattpadReviewResponse(List<WattpadReviewItem> list) {
            this.data = list;
        }

        public /* synthetic */ WattpadReviewResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("data")
        public final List<WattpadReviewItem> getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: WattpadProvider.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B5\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\bJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\rJ\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J>\u0010\u0014\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u0005HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0017\u0010\u0004\u001a\u0004\u0018\u00010\u00058\u0007¢\u0006\n\n\u0002\u0010\u000e\u001a\u0004\b\f\u0010\rR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\n¨\u0006\u001b"}, d2 = {"Lcom/lagradost/quicknovel/providers/WattpadProvider$WattpadReviewItem;", "", "comment", "", "rate", "", "username", "createdAt", "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V", "getComment", "()Ljava/lang/String;", "getCreatedAt", "getRate", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getUsername", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WattpadProvider$WattpadReviewItem;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WattpadReviewItem {
        private final String comment;
        private final String createdAt;
        private final Integer rate;
        private final String username;

        public WattpadReviewItem() {
            this(null, null, null, null, 15, null);
        }

        public static /* synthetic */ WattpadReviewItem copy$default(WattpadReviewItem wattpadReviewItem, String str, Integer num, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wattpadReviewItem.comment;
            }
            if ((i & 2) != 0) {
                num = wattpadReviewItem.rate;
            }
            if ((i & 4) != 0) {
                str2 = wattpadReviewItem.username;
            }
            if ((i & 8) != 0) {
                str3 = wattpadReviewItem.createdAt;
            }
            return wattpadReviewItem.copy(str, num, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getComment() {
            return this.comment;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Integer getRate() {
            return this.rate;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getUsername() {
            return this.username;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getCreatedAt() {
            return this.createdAt;
        }

        public final WattpadReviewItem copy(String comment, Integer rate, String username, String createdAt) {
            return new WattpadReviewItem(comment, rate, username, createdAt);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WattpadReviewItem)) {
                return false;
            }
            WattpadReviewItem wattpadReviewItem = (WattpadReviewItem) other;
            return Intrinsics.areEqual(this.comment, wattpadReviewItem.comment) && Intrinsics.areEqual(this.rate, wattpadReviewItem.rate) && Intrinsics.areEqual(this.username, wattpadReviewItem.username) && Intrinsics.areEqual(this.createdAt, wattpadReviewItem.createdAt);
        }

        public int hashCode() {
            String str = this.comment;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            Integer num = this.rate;
            int iHashCode2 = (iHashCode + (num == null ? 0 : num.hashCode())) * 31;
            String str2 = this.username;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.createdAt;
            return iHashCode3 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "WattpadReviewItem(comment=" + this.comment + ", rate=" + this.rate + ", username=" + this.username + ", createdAt=" + this.createdAt + ")";
        }

        public WattpadReviewItem(String str, Integer num, String str2, String str3) {
            this.comment = str;
            this.rate = num;
            this.username = str2;
            this.createdAt = str3;
        }

        public /* synthetic */ WattpadReviewItem(String str, Integer num, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : num, (i & 4) != 0 ? null : str2, (i & 8) != 0 ? null : str3);
        }

        @JsonProperty("comment")
        public final String getComment() {
            return this.comment;
        }

        @JsonProperty("rate")
        public final Integer getRate() {
            return this.rate;
        }

        @JsonProperty("username")
        public final String getUsername() {
            return this.username;
        }

        @JsonProperty("created_at")
        public final String getCreatedAt() {
            return this.createdAt;
        }
    }
}
