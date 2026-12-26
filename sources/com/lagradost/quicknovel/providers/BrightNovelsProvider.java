package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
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
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Element;
import org.jsoup.parser.Parser;

/* JADX INFO: compiled from: BrightNovelsProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010#\u001a\u0004\u0018\u00010$2\u0006\u0010%\u001a\u00020\u000eH\u0002J\u0018\u0010&\u001a\u0004\u0018\u00010'2\u0006\u0010(\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010)J\u0018\u0010*\u001a\u0004\u0018\u00010\u000e2\u0006\u0010(\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010)J4\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\b2\b\u0010.\u001a\u0004\u0018\u00010\u000e2\b\u0010/\u001a\u0004\u0018\u00010\u000e2\b\u00100\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u00101J\u001c\u00102\u001a\b\u0012\u0004\u0012\u0002030\f2\u0006\u00104\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010)R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R#\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u00158BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0019\u0010\u001a\u001a\u0004\b\u0017\u0010\u0018R\u0014\u0010\u001b\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0013R&\u0010\u001d\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0010R&\u0010\u001f\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0010R\u0014\u0010!\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u0006¨\u00065"}, d2 = {"Lcom/lagradost/quicknovel/providers/BrightNovelsProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "orderBys", "getOrderBys", "tags", "getTags", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "extractInertiaData", "Lcom/fasterxml/jackson/databind/JsonNode;", "html", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class BrightNovelsProvider extends MainAPI {
    private final String name = "Bright Novels";
    private final String mainUrl = "https://brightnovels.com";
    private final int iconId = R.drawable.icon_placeholder;
    private final boolean hasMainPage = true;
    private final boolean usesCloudFlareKiller = true;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.BrightNovelsProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Ongoing", "ongoing"), TuplesKt.to("Completed", "completed"), TuplesKt.to("Hiatus", "hiatus")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Popular", "popular"), TuplesKt.to("Latest Upload", "latest_upload"), TuplesKt.to("Rating", "rating"), TuplesKt.to("Name", "title")});
    private final List<Pair<String, String>> tags = CollectionsKt.plus((Collection) CollectionsKt.listOf(TuplesKt.to("All", "")), (Iterable) CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Action", "action"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Isekai", "isekai"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Martial Arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School Life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Slice of Life", "slice-of-life"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan")}));

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.BrightNovelsProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: BrightNovelsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.BrightNovelsProvider", f = "BrightNovelsProvider.kt", i = {0, 0}, l = {134, 158}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return BrightNovelsProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.BrightNovelsProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: BrightNovelsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.BrightNovelsProvider", f = "BrightNovelsProvider.kt", i = {0}, l = {168}, m = "loadHtml", n = {"this"}, s = {"L$0"})
    static final class C00431 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00431(Continuation<? super C00431> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return BrightNovelsProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.BrightNovelsProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: BrightNovelsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.BrightNovelsProvider", f = "BrightNovelsProvider.kt", i = {0, 0}, l = {89}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00441 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00441(Continuation<? super C00441> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return BrightNovelsProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.BrightNovelsProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: BrightNovelsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.BrightNovelsProvider", f = "BrightNovelsProvider.kt", i = {0}, l = {112}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00451 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00451(Continuation<? super C00451> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return BrightNovelsProvider.this.search(null, this);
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
    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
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

    private final JsonNode extractInertiaData(String html) {
        Element elementSelectFirst = Jsoup.parse(html).selectFirst("#app");
        JsonNode tree = null;
        String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("data-page") : null;
        if (strAttr == null) {
            return null;
        }
        try {
            try {
                return getMapper().readTree(Parser.unescapeEntities(strAttr, true));
            } catch (Exception unused) {
                return tree;
            }
        } catch (Exception unused2) {
            tree = getMapper().readTree(strAttr);
            return tree;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00441 c00441;
        String str4;
        final BrightNovelsProvider brightNovelsProvider;
        JsonNode jsonNode;
        JsonNode jsonNode2;
        final String strAsText;
        JsonNode jsonNode3;
        JsonNode jsonNode4;
        JsonNode jsonNode5;
        String str5 = str;
        String str6 = str3;
        if (continuation instanceof C00441) {
            c00441 = (C00441) continuation;
            if ((c00441.label & Integer.MIN_VALUE) != 0) {
                c00441.label -= Integer.MIN_VALUE;
            } else {
                c00441 = new C00441(continuation);
            }
        } else {
            c00441 = new C00441(continuation);
        }
        Object obj = c00441.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00441.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str7 = str6;
            if (str7 == null || StringsKt.isBlank(str7) || Intrinsics.areEqual(str6, "All")) {
                str6 = "";
            }
            String str8 = str5;
            if (str8 == null || StringsKt.isBlank(str8) || Intrinsics.areEqual(str5, "All")) {
                str5 = "";
            }
            String str9 = str2;
            str4 = getMainUrl() + "/series?page=" + i + "&sort=" + ((str9 == null || StringsKt.isBlank(str9)) ? "popular" : str2) + "&order=desc" + (StringsKt.isBlank(str5) ^ true ? "&story_state=" + str5 : "") + (StringsKt.isBlank(str6) ^ true ? "&genres=" + str6 : "");
            Requests app = MainActivity.INSTANCE.getApp();
            c00441.L$0 = this;
            c00441.L$1 = str4;
            c00441.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00441, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            brightNovelsProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00441.L$1;
            brightNovelsProvider = (BrightNovelsProvider) c00441.L$0;
            ResultKt.throwOnFailure(obj);
        }
        JsonNode jsonNodeExtractInertiaData = brightNovelsProvider.extractInertiaData(((NiceResponse) obj).getText());
        if (jsonNodeExtractInertiaData == null) {
            return new HeadMainPageResponse(str4, CollectionsKt.emptyList());
        }
        JsonNode jsonNode6 = jsonNodeExtractInertiaData.get("props");
        if (jsonNode6 == null || (jsonNode5 = jsonNode6.get("seriesList")) == null || (jsonNode = jsonNode5.get("data")) == null) {
            JsonNode jsonNode7 = jsonNodeExtractInertiaData.get("props");
            jsonNode = (jsonNode7 == null || (jsonNode2 = jsonNode7.get("series")) == null) ? null : jsonNode2.get("data");
        }
        ArrayList arrayList = new ArrayList();
        if (jsonNode != null) {
            for (JsonNode jsonNode8 : jsonNode) {
                JsonNode jsonNode9 = jsonNode8.get("title");
                String strAsText2 = jsonNode9 != null ? jsonNode9.asText() : null;
                if (strAsText2 != null) {
                    Intrinsics.checkNotNull(strAsText2);
                    JsonNode jsonNode10 = jsonNode8.get("slug");
                    String strAsText3 = jsonNode10 != null ? jsonNode10.asText() : null;
                    if (strAsText3 != null) {
                        Intrinsics.checkNotNull(strAsText3);
                        JsonNode jsonNode11 = jsonNode8.get("cover");
                        if (jsonNode11 == null || (jsonNode4 = jsonNode11.get("url")) == null || (strAsText = jsonNode4.asText()) == null) {
                            JsonNode jsonNode12 = jsonNode8.get("cover");
                            strAsText = (jsonNode12 == null || (jsonNode3 = jsonNode12.get("thumbnail_url")) == null) ? null : jsonNode3.asText();
                        }
                        arrayList.add(MainAPIKt.newSearchResponse$default(brightNovelsProvider, strAsText2, brightNovelsProvider.getMainUrl() + "/series/" + strAsText3, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.BrightNovelsProvider$loadMainPage$2$1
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
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAsText));
                            }
                        }, 4, null));
                    }
                }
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
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00451 c00451;
        final BrightNovelsProvider brightNovelsProvider;
        JsonNode jsonNode;
        JsonNode jsonNode2;
        final String strAsText;
        JsonNode jsonNode3;
        JsonNode jsonNode4;
        JsonNode jsonNode5;
        if (continuation instanceof C00451) {
            c00451 = (C00451) continuation;
            if ((c00451.label & Integer.MIN_VALUE) != 0) {
                c00451.label -= Integer.MIN_VALUE;
            } else {
                c00451 = new C00451(continuation);
            }
        } else {
            c00451 = new C00451(continuation);
        }
        Object obj = c00451.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00451.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/series?search=" + Uri.encode(StringsKt.trim((CharSequence) str).toString());
            Requests app = MainActivity.INSTANCE.getApp();
            c00451.L$0 = this;
            c00451.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c00451, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            brightNovelsProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            brightNovelsProvider = (BrightNovelsProvider) c00451.L$0;
            ResultKt.throwOnFailure(obj);
        }
        JsonNode jsonNodeExtractInertiaData = brightNovelsProvider.extractInertiaData(((NiceResponse) obj).getText());
        if (jsonNodeExtractInertiaData == null) {
            return CollectionsKt.emptyList();
        }
        JsonNode jsonNode6 = jsonNodeExtractInertiaData.get("props");
        if (jsonNode6 == null || (jsonNode5 = jsonNode6.get("seriesList")) == null || (jsonNode = jsonNode5.get("data")) == null) {
            JsonNode jsonNode7 = jsonNodeExtractInertiaData.get("props");
            jsonNode = (jsonNode7 == null || (jsonNode2 = jsonNode7.get("series")) == null) ? null : jsonNode2.get("data");
        }
        ArrayList arrayList = new ArrayList();
        if (jsonNode != null) {
            for (JsonNode jsonNode8 : jsonNode) {
                JsonNode jsonNode9 = jsonNode8.get("title");
                String strAsText2 = jsonNode9 != null ? jsonNode9.asText() : null;
                if (strAsText2 != null) {
                    Intrinsics.checkNotNull(strAsText2);
                    JsonNode jsonNode10 = jsonNode8.get("slug");
                    String strAsText3 = jsonNode10 != null ? jsonNode10.asText() : null;
                    if (strAsText3 != null) {
                        Intrinsics.checkNotNull(strAsText3);
                        JsonNode jsonNode11 = jsonNode8.get("cover");
                        if (jsonNode11 == null || (jsonNode4 = jsonNode11.get("url")) == null || (strAsText = jsonNode4.asText()) == null) {
                            JsonNode jsonNode12 = jsonNode8.get("cover");
                            strAsText = (jsonNode12 == null || (jsonNode3 = jsonNode12.get("thumbnail_url")) == null) ? null : jsonNode3.asText();
                        }
                        arrayList.add(MainAPIKt.newSearchResponse$default(brightNovelsProvider, strAsText2, brightNovelsProvider.getMainUrl() + "/series/" + strAsText3, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.BrightNovelsProvider$search$2$1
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
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAsText));
                            }
                        }, 4, null));
                    }
                }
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

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        BrightNovelsProvider brightNovelsProvider;
        String str2;
        String strAsText;
        String strAsText2;
        String strAsText3;
        Iterator<JsonNode> it;
        String strAsText4;
        String strAsText5;
        JsonNode jsonNode;
        String strAsText6;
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
                BrightNovelsProvider brightNovelsProvider2 = (BrightNovelsProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str3;
                obj = coroutine_suspended;
                brightNovelsProvider = brightNovelsProvider2;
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
        brightNovelsProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj2;
        JsonNode jsonNodeExtractInertiaData = brightNovelsProvider.extractInertiaData(((NiceResponse) objNewStreamResponse$default).getText());
        if (jsonNodeExtractInertiaData == null) {
            return null;
        }
        JsonNode jsonNode2 = jsonNodeExtractInertiaData.get("props");
        JsonNode jsonNode3 = jsonNode2 != null ? jsonNode2.get("series") : null;
        if (jsonNode3 == null) {
            return null;
        }
        String str4 = "title";
        JsonNode jsonNode4 = jsonNode3.get("title");
        String strAsText7 = jsonNode4 != null ? jsonNode4.asText() : null;
        if (strAsText7 == null) {
            return null;
        }
        JsonNode jsonNode5 = jsonNode3.get("description");
        String strText = (jsonNode5 == null || (strAsText6 = jsonNode5.asText()) == null) ? null : Jsoup.parse(strAsText6).text();
        JsonNode jsonNode6 = jsonNode3.get("cover");
        String strAsText8 = (jsonNode6 == null || (jsonNode = jsonNode6.get("url")) == null) ? null : jsonNode.asText();
        JsonNode jsonNode7 = jsonNode3.get("author");
        if (jsonNode7 == null || (strAsText = jsonNode7.asText()) == null) {
            JsonNode jsonNode8 = jsonNode3.get("author_name");
            strAsText = jsonNode8 != null ? jsonNode8.asText() : null;
        }
        JsonNode jsonNode9 = jsonNode3.get("story_state");
        String strAsText9 = jsonNode9 != null ? jsonNode9.asText() : null;
        ArrayList arrayList = new ArrayList();
        JsonNode jsonNode10 = jsonNode3.get("chapters");
        if (jsonNode10 == null) {
            JsonNode jsonNode11 = jsonNodeExtractInertiaData.get("props");
            jsonNode10 = jsonNode11 != null ? jsonNode11.get("chapters") : null;
        }
        if (jsonNode10 != null) {
            Iterator<JsonNode> it2 = jsonNode10.iterator();
            while (it2.hasNext()) {
                JsonNode next = it2.next();
                JsonNode jsonNode12 = next.get(str4);
                if (jsonNode12 == null || (strAsText3 = jsonNode12.asText()) == null) {
                    JsonNode jsonNode13 = next.get("name");
                    strAsText3 = jsonNode13 != null ? jsonNode13.asText() : null;
                    if (strAsText3 == null) {
                        strAsText3 = "Chapter";
                    }
                }
                String str5 = strAsText3;
                JsonNode jsonNode14 = next.get("slug");
                if (jsonNode14 == null || (strAsText5 = jsonNode14.asText()) == null) {
                    it = it2;
                    JsonNode jsonNode15 = next.get("id");
                    strAsText4 = jsonNode15 != null ? jsonNode15.asText() : null;
                    if (strAsText4 == null) {
                        str4 = str4;
                    }
                    it2 = it;
                    str4 = str4;
                } else {
                    it = it2;
                    strAsText4 = strAsText5;
                }
                JsonNode jsonNode16 = jsonNode3.get("slug");
                String strAsText10 = jsonNode16 != null ? jsonNode16.asText() : null;
                if (strAsText10 == null) {
                    strAsText10 = StringsKt.substringAfterLast$default(str2, "/", (String) null, 2, (Object) null);
                } else {
                    Intrinsics.checkNotNull(strAsText10);
                }
                arrayList.add(MainAPIKt.newChapterData$default(brightNovelsProvider, str5, brightNovelsProvider.getMainUrl() + "/series/" + strAsText10 + "/chapter/" + strAsText4, false, null, 12, null));
                it2 = it;
                str4 = str4;
            }
        }
        ArrayList arrayList2 = new ArrayList();
        JsonNode jsonNode17 = jsonNode3.get("genres");
        if (jsonNode17 != null) {
            Iterator<JsonNode> it3 = jsonNode17.iterator();
            while (it3.hasNext()) {
                JsonNode jsonNode18 = it3.next().get("name");
                if (jsonNode18 != null && (strAsText2 = jsonNode18.asText()) != null) {
                    Intrinsics.checkNotNull(strAsText2);
                    arrayList2.add(strAsText2);
                }
            }
        }
        AnonymousClass4 anonymousClass4 = brightNovelsProvider.new AnonymousClass4(strAsText8, strText, strAsText, arrayList2, strAsText9, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(brightNovelsProvider, strAsText7, str2, arrayList, false, anonymousClass4, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.BrightNovelsProvider$load$4, reason: invalid class name */
    /* JADX INFO: compiled from: BrightNovelsProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.BrightNovelsProvider$load$4", f = "BrightNovelsProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $coverUrl;
        final /* synthetic */ String $statusText;
        final /* synthetic */ String $synopsis;
        final /* synthetic */ List<String> $tagsList;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(String str, String str2, String str3, List<String> list, String str4, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$coverUrl = str;
            this.$synopsis = str2;
            this.$author = str3;
            this.$tagsList = list;
            this.$statusText = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = BrightNovelsProvider.this.new AnonymousClass4(this.$coverUrl, this.$synopsis, this.$author, this.$tagsList, this.$statusText, continuation);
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
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(BrightNovelsProvider.this, this.$coverUrl));
            streamResponse.setSynopsis(this.$synopsis);
            streamResponse.setAuthor(this.$author);
            streamResponse.setTags(this.$tagsList);
            MainAPIKt.setStatus(streamResponse, this.$statusText);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00431 c00431;
        BrightNovelsProvider brightNovelsProvider;
        if (continuation instanceof C00431) {
            c00431 = (C00431) continuation;
            if ((c00431.label & Integer.MIN_VALUE) != 0) {
                c00431.label -= Integer.MIN_VALUE;
            } else {
                c00431 = new C00431(continuation);
            }
        } else {
            c00431 = new C00431(continuation);
        }
        Object obj = c00431.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00431.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00431.L$0 = this;
            c00431.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00431, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            brightNovelsProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            brightNovelsProvider = (BrightNovelsProvider) c00431.L$0;
            ResultKt.throwOnFailure(obj);
        }
        JsonNode jsonNodeExtractInertiaData = brightNovelsProvider.extractInertiaData(((NiceResponse) obj).getText());
        if (jsonNodeExtractInertiaData == null) {
            return null;
        }
        JsonNode jsonNode = jsonNodeExtractInertiaData.get("props");
        JsonNode jsonNode2 = jsonNode != null ? jsonNode.get("chapter") : null;
        if (jsonNode2 == null) {
            return null;
        }
        JsonNode jsonNode3 = jsonNode2.get("content");
        String strAsText = jsonNode3 != null ? jsonNode3.asText() : null;
        String str2 = strAsText;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            return strAsText;
        }
        JsonNode jsonNode4 = jsonNode2.get("title");
        if (jsonNode4 != null) {
            return jsonNode4.asText();
        }
        return null;
    }
}
