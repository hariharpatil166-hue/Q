package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.LoadResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.ReleaseStatus;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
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
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import okhttp3.HttpUrl;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: WoopReadProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\u0018\u00002\u00020\u0001:\u0003345B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010$\u001a\u0004\u0018\u00010%2\u0006\u0010&\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010'J\u0018\u0010(\u001a\u0004\u0018\u00010\u00052\u0006\u0010&\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010'J4\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u000b2\b\u0010,\u001a\u0004\u0018\u00010\u00052\b\u0010-\u001a\u0004\u0018\u00010\u00052\b\u0010.\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u0010/J\u001c\u00100\u001a\b\u0012\u0004\u0012\u0002010\u00142\u0006\u00102\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010'R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0018\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0096\u0004¢\u0006\n\n\u0002\u0010\u000e\u001a\u0004\b\f\u0010\rR\u0014\u0010\u000f\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\tR\u0014\u0010\u0011\u001a\u00020\u000bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\rR&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0014\u0010\u0018\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u0016\u0010\u001b\u001a\n \u001d*\u0004\u0018\u00010\u001c0\u001cX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001e\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u001aR&\u0010 \u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u0017R&\u0010\"\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\u0017¨\u00066"}, d2 = {"Lcom/lagradost/quicknovel/providers/WoopReadProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "baseHeaders", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "iconFullScreen", "getIconFullScreen", "iconId", "getIconId", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "name", "getName", "orderBys", "getOrderBys", "tags", "getTags", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "ChapterDto", "ListResponse", "NovelDto", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class WoopReadProvider extends MainAPI {
    private final Integer iconBackgroundId;
    private final String name = "WoopRead";
    private final String mainUrl = "https://woopread.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_woopread;
    private final boolean iconFullScreen = true;
    private final Map<String, String> baseHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"), TuplesKt.to("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8"), TuplesKt.to("Accept-Language", "en-US,en;q=0.9"));
    private final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
    private final List<Pair<String, String>> tags = CollectionsKt.plus((Collection) CollectionsKt.listOf(TuplesKt.to("All", "")), (Iterable) CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Action", "action"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Gender Bender", "gender-bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Martial Arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School Life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Slice of Life", "slice-of-life"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("Tragedy", "tragedy")}));
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Popular", "Popular"), TuplesKt.to("New", "New"), TuplesKt.to("Rating", "Rating"), TuplesKt.to("Chapters", "Chapters"), TuplesKt.to("Updated", "Updated")});
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "Any"), TuplesKt.to("Ongoing", "Ongoing"), TuplesKt.to("Completed", "Completed"), TuplesKt.to("Hiatus", "Hiatus"), TuplesKt.to("Dropped", "Dropped")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WoopReadProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: WoopReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WoopReadProvider", f = "WoopReadProvider.kt", i = {0, 0, 0, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2}, l = {125, 137, 169, 180}, m = "load", n = {"this", "id", "finalSlug", "this", "id", "finalSlug", "this", "finalSlug", "title", "poster", "author", "genres", NotificationCompat.CATEGORY_STATUS, "synopsis"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7"})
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
            return WoopReadProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WoopReadProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WoopReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WoopReadProvider", f = "WoopReadProvider.kt", i = {}, l = {190}, m = "loadHtml", n = {}, s = {})
    static final class C02231 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C02231(Continuation<? super C02231> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WoopReadProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WoopReadProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WoopReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WoopReadProvider", f = "WoopReadProvider.kt", i = {0, 0}, l = {74}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C02251 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02251(Continuation<? super C02251> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WoopReadProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WoopReadProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WoopReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WoopReadProvider", f = "WoopReadProvider.kt", i = {0}, l = {97}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C02261 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02261(Continuation<? super C02261> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WoopReadProvider.this.search(null, this);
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
    public Integer getIconBackgroundId() {
        return this.iconBackgroundId;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getIconFullScreen() {
        return this.iconFullScreen;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Exception {
        C02251 c02251;
        HttpUrl.Builder builderNewBuilder;
        String string;
        WoopReadProvider woopReadProvider;
        int iHashCode;
        int iHashCode2;
        int iHashCode3;
        String id;
        String title;
        String str4 = str;
        String str5 = str2;
        if (continuation instanceof C02251) {
            c02251 = (C02251) continuation;
            if ((c02251.label & Integer.MIN_VALUE) != 0) {
                c02251.label -= Integer.MIN_VALUE;
            } else {
                c02251 = new C02251(continuation);
            }
        } else {
            c02251 = new C02251(continuation);
        }
        Object obj = c02251.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02251.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str6 = "";
            if (str4 == null || ((iHashCode3 = str.hashCode()) == 0 ? str4.equals("") : iHashCode3 == 65921 ? str4.equals("All") : iHashCode3 == 65996 ? str4.equals("Any") : !(iHashCode3 == 3387192 ? !str4.equals("none") : !(iHashCode3 == 3392903 && str4.equals("null"))))) {
                str4 = "Any";
            }
            if (str5 == null || ((iHashCode2 = str2.hashCode()) == 0 ? str5.equals("") : iHashCode2 == 3387192 ? str5.equals("none") : !(iHashCode2 != 3392903 || !str5.equals("null")))) {
                str5 = "Popular";
            }
            if (str3 != null && ((iHashCode = str3.hashCode()) == 0 ? !str3.equals("") : !(iHashCode == 65921 ? str3.equals("All") : iHashCode == 3387192 ? str3.equals("none") : !(iHashCode != 3392903 || !str3.equals("null"))))) {
                str6 = str3;
            }
            HttpUrl httpUrl = HttpUrl.INSTANCE.parse(getMainUrl() + "/api/novels");
            if (httpUrl == null || (builderNewBuilder = httpUrl.newBuilder()) == null) {
                throw new Exception("Invalid URL");
            }
            builderNewBuilder.addQueryParameter("page", String.valueOf(i));
            builderNewBuilder.addQueryParameter("sortBy", str5);
            builderNewBuilder.addQueryParameter("chapters", "Any");
            builderNewBuilder.addQueryParameter("language", "Any");
            builderNewBuilder.addQueryParameter(NotificationCompat.CATEGORY_STATUS, str4);
            builderNewBuilder.addQueryParameter("genres", str6);
            string = builderNewBuilder.build().toString();
            Requests app = MainAPIKt.getApp();
            Map<String, String> map = this.baseHeaders;
            c02251.L$0 = this;
            c02251.L$1 = string;
            c02251.label = 1;
            Object obj2 = Requests.get$default(app, string, map, null, null, null, false, 0, null, 0L, null, false, null, c02251, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            woopReadProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            string = (String) c02251.L$1;
            woopReadProvider = (WoopReadProvider) c02251.L$0;
            ResultKt.throwOnFailure(obj);
        }
        ObjectMapper mapper = woopReadProvider.mapper;
        Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
        List<NovelDto> novels = ((ListResponse) mapper.readValue(((NiceResponse) obj).getText(), new TypeReference<ListResponse>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$loadMainPage$$inlined$readValue$1
        })).getNovels();
        if (novels == null) {
            novels = CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        for (final NovelDto novelDto : novels) {
            String slug = novelDto.getSlug();
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (slug != null && (id = novelDto.getId()) != null && (title = novelDto.getTitle()) != null) {
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(woopReadProvider, title, woopReadProvider.getMainUrl() + "/series/" + id + "/" + slug, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$loadMainPage$list$1$1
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
                        newSearchResponse.setPosterUrl(novelDto.getCover());
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(string, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Exception {
        C02261 c02261;
        HttpUrl.Builder builderNewBuilder;
        WoopReadProvider woopReadProvider;
        String id;
        String title;
        if (continuation instanceof C02261) {
            c02261 = (C02261) continuation;
            if ((c02261.label & Integer.MIN_VALUE) != 0) {
                c02261.label -= Integer.MIN_VALUE;
            } else {
                c02261 = new C02261(continuation);
            }
        } else {
            c02261 = new C02261(continuation);
        }
        Object obj = c02261.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02261.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (StringsKt.isBlank(str)) {
                return CollectionsKt.emptyList();
            }
            HttpUrl httpUrl = HttpUrl.INSTANCE.parse(getMainUrl() + "/api/search");
            if (httpUrl == null || (builderNewBuilder = httpUrl.newBuilder()) == null) {
                throw new Exception("Invalid URL");
            }
            builderNewBuilder.addQueryParameter("q", str);
            builderNewBuilder.addQueryParameter("page", "1");
            String string = builderNewBuilder.build().toString();
            Requests app = MainAPIKt.getApp();
            Map<String, String> map = this.baseHeaders;
            c02261.L$0 = this;
            c02261.label = 1;
            Object obj2 = Requests.get$default(app, string, map, null, null, null, false, 0, null, 0L, null, false, null, c02261, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            woopReadProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            woopReadProvider = (WoopReadProvider) c02261.L$0;
            ResultKt.throwOnFailure(obj);
        }
        ObjectMapper mapper = woopReadProvider.mapper;
        Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
        List<NovelDto> novels = ((ListResponse) mapper.readValue(((NiceResponse) obj).getText(), new TypeReference<ListResponse>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$search$$inlined$readValue$1
        })).getNovels();
        if (novels == null) {
            novels = CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        for (final NovelDto novelDto : novels) {
            String slug = novelDto.getSlug();
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (slug != null && (id = novelDto.getId()) != null && (title = novelDto.getTitle()) != null) {
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(woopReadProvider, title, woopReadProvider.getMainUrl() + "/series/" + id + "/" + slug, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$search$2$1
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
                        newSearchResponse.setPosterUrl(novelDto.getCover());
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:101:0x031e  */
    /* JADX WARN: Code duplicated, block: B:105:0x0332  */
    /* JADX WARN: Code duplicated, block: B:106:0x0337  */
    /* JADX WARN: Code duplicated, block: B:108:0x033a  */
    /* JADX WARN: Code duplicated, block: B:110:0x0345  */
    /* JADX WARN: Code duplicated, block: B:111:0x0350  */
    /* JADX WARN: Code duplicated, block: B:113:0x0353  */
    /* JADX WARN: Code duplicated, block: B:116:0x035b  */
    /* JADX WARN: Code duplicated, block: B:119:0x0364  */
    /* JADX WARN: Code duplicated, block: B:120:0x0367  */
    /* JADX WARN: Code duplicated, block: B:123:0x0370  */
    /* JADX WARN: Code duplicated, block: B:124:0x0373  */
    /* JADX WARN: Code duplicated, block: B:127:0x037c  */
    /* JADX WARN: Code duplicated, block: B:128:0x037f  */
    /* JADX WARN: Code duplicated, block: B:131:0x0388  */
    /* JADX WARN: Code duplicated, block: B:132:0x038b  */
    /* JADX WARN: Code duplicated, block: B:135:0x0396  */
    /* JADX WARN: Code duplicated, block: B:138:0x03a7  */
    /* JADX WARN: Code duplicated, block: B:141:0x03b4  */
    /* JADX WARN: Code duplicated, block: B:147:0x03d9  */
    /* JADX WARN: Code duplicated, block: B:150:0x03ed  */
    /* JADX WARN: Code duplicated, block: B:153:0x03f3  */
    /* JADX WARN: Code duplicated, block: B:158:0x0403  */
    /* JADX WARN: Code duplicated, block: B:162:0x048d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:163:0x048e  */
    /* JADX WARN: Code duplicated, block: B:167:0x04d9  */
    /* JADX WARN: Code duplicated, block: B:169:0x04e5  */
    /* JADX WARN: Code duplicated, block: B:172:0x04f1  */
    /* JADX WARN: Code duplicated, block: B:176:0x057d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:177:0x057e A[PHI: r1
      0x057e: PHI (r1v49 java.lang.Object) = (r1v48 java.lang.Object), (r1v1 java.lang.Object) binds: [B:175:0x057b, B:14:0x003c] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:191:0x04f3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:194:0x02ea A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:196:0x02d5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:200:0x0321 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:201:0x0192 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x0174 A[Catch: Exception -> 0x01b9, TryCatch #1 {Exception -> 0x01b9, blocks: (B:38:0x015a, B:40:0x0174, B:41:0x017a, B:43:0x0180, B:47:0x0193, B:50:0x0199), top: B:181:0x015a }] */
    /* JADX WARN: Code duplicated, block: B:43:0x0180 A[Catch: Exception -> 0x01b9, TryCatch #1 {Exception -> 0x01b9, blocks: (B:38:0x015a, B:40:0x0174, B:41:0x017a, B:43:0x0180, B:47:0x0193, B:50:0x0199), top: B:181:0x015a }] */
    /* JADX WARN: Code duplicated, block: B:48:0x0196  */
    /* JADX WARN: Code duplicated, block: B:50:0x0199 A[Catch: Exception -> 0x01b9, TRY_LEAVE, TryCatch #1 {Exception -> 0x01b9, blocks: (B:38:0x015a, B:40:0x0174, B:41:0x017a, B:43:0x0180, B:47:0x0193, B:50:0x0199), top: B:181:0x015a }] */
    /* JADX WARN: Code duplicated, block: B:52:0x019e  */
    /* JADX WARN: Code duplicated, block: B:60:0x01ca A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:62:0x01cc  */
    /* JADX WARN: Code duplicated, block: B:64:0x022a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:65:0x022b  */
    /* JADX WARN: Code duplicated, block: B:68:0x0245  */
    /* JADX WARN: Code duplicated, block: B:73:0x0260  */
    /* JADX WARN: Code duplicated, block: B:76:0x0264  */
    /* JADX WARN: Code duplicated, block: B:77:0x0267  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:80:0x0270  */
    /* JADX WARN: Code duplicated, block: B:81:0x0276  */
    /* JADX WARN: Code duplicated, block: B:84:0x027f  */
    /* JADX WARN: Code duplicated, block: B:85:0x0284  */
    /* JADX WARN: Code duplicated, block: B:89:0x02a9 A[LOOP:1: B:87:0x02a3->B:89:0x02a9, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:93:0x02db  */
    /* JADX WARN: Code duplicated, block: B:99:0x0308  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String strSubstringBefore$default;
        String strSubstringAfterLast$default;
        String str2;
        String str3;
        String str4;
        Object obj;
        WoopReadProvider woopReadProvider;
        String str5;
        String str6;
        WoopReadProvider woopReadProvider2;
        String str7;
        String str8;
        String str9;
        WoopReadProvider woopReadProvider3;
        String str10;
        Object obj2;
        Object obj3;
        String str11;
        WoopReadProvider woopReadProvider4;
        String str12;
        List<NovelDto> novels;
        NovelDto novelDto;
        String id;
        Iterator<T> it;
        Object next;
        Element elementSelectFirst;
        String str13;
        String string;
        String str14;
        Element elementSelectFirst2;
        String strAttr;
        Element elementSelectFirst3;
        String strText;
        ArrayList arrayList;
        Iterator<Element> it2;
        ArrayList arrayList2;
        HashSet hashSet;
        ArrayList arrayList3;
        ArrayList arrayList4;
        Element elementSelectFirst4;
        String strText2;
        String string2;
        ReleaseStatus releaseStatus;
        ReleaseStatus releaseStatus2;
        Element elementSelectFirst5;
        String string3;
        StringBuilder sb;
        String str15;
        Element elementSelectFirst6;
        String string4;
        String str16;
        String string5;
        String str17;
        String str18;
        String str19;
        WoopReadProvider woopReadProvider5;
        String str20;
        Object obj4;
        Object obj5;
        List list;
        String str21;
        ReleaseStatus releaseStatus3;
        String str22;
        WoopReadProvider woopReadProvider6;
        String str23;
        String strText3;
        String strText4;
        String lowerCase;
        String lowerCase2;
        String strAttr2;
        ArrayList arrayList5;
        String slug;
        String title;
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
        if (i == 0) {
            ResultKt.throwOnFailure(objNewStreamResponse$default);
            String strSubstringAfter$default = StringsKt.substringAfter$default(StringsKt.removeSuffix(str, (CharSequence) "/"), "/series/", (String) null, 2, (Object) null);
            strSubstringBefore$default = StringsKt.contains$default((CharSequence) strSubstringAfter$default, (CharSequence) "/", false, 2, (Object) null) ? StringsKt.substringBefore$default(strSubstringAfter$default, "/", (String) null, 2, (Object) null) : null;
            strSubstringAfterLast$default = StringsKt.substringAfterLast$default(strSubstringAfter$default, "/", (String) null, 2, (Object) null);
            if (strSubstringBefore$default == null) {
                try {
                    String str24 = getMainUrl() + "/api/search?q=" + strSubstringAfterLast$default + "&page=1";
                    Requests app = MainAPIKt.getApp();
                    Map<String, String> map = this.baseHeaders;
                    anonymousClass1.L$0 = this;
                    anonymousClass1.L$1 = strSubstringBefore$default;
                    anonymousClass1.L$2 = strSubstringAfterLast$default;
                    anonymousClass1.label = 1;
                    str2 = "/";
                    str3 = "/series/";
                    str6 = "mapper";
                    String str25 = strSubstringBefore$default;
                    try {
                        Object obj6 = Requests.get$default(app, str24, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                        obj = coroutine_suspended;
                        if (obj6 == obj) {
                            return obj;
                        }
                        woopReadProvider = this;
                        strSubstringBefore$default = str25;
                        str5 = strSubstringAfterLast$default;
                        objNewStreamResponse$default = obj6;
                        NiceResponse niceResponse = (NiceResponse) objNewStreamResponse$default;
                        ObjectMapper objectMapper = woopReadProvider.mapper;
                        str4 = str6;
                        Intrinsics.checkNotNullExpressionValue(objectMapper, str4);
                        novels = ((ListResponse) objectMapper.readValue(niceResponse.getText(), new TypeReference<ListResponse>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$1
                        })).getNovels();
                        if (novels != null) {
                            it = novels.iterator();
                            do {
                                if (it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                            } while (!Intrinsics.areEqual(((NovelDto) next).getSlug(), str5));
                            novelDto = (NovelDto) next;
                        } else {
                            novelDto = null;
                        }
                        if (novelDto != null) {
                            id = novelDto.getId();
                        } else {
                            id = null;
                        }
                        strSubstringAfterLast$default = str5;
                        woopReadProvider2 = woopReadProvider;
                        str7 = id;
                    } catch (Exception unused) {
                        str4 = str6;
                        obj = coroutine_suspended;
                        woopReadProvider = this;
                        str5 = strSubstringAfterLast$default;
                        strSubstringBefore$default = str25;
                        strSubstringAfterLast$default = str5;
                        str7 = strSubstringBefore$default;
                        woopReadProvider2 = woopReadProvider;
                        if (str7 == null) {
                            return null;
                        }
                        String str26 = str3;
                        String str27 = woopReadProvider2.getMainUrl() + str26 + strSubstringAfterLast$default;
                        Requests app2 = MainAPIKt.getApp();
                        Map<String, String> map2 = woopReadProvider2.baseHeaders;
                        anonymousClass1.L$0 = woopReadProvider2;
                        anonymousClass1.L$1 = str7;
                        anonymousClass1.L$2 = strSubstringAfterLast$default;
                        anonymousClass1.label = 2;
                        str8 = str26;
                        str9 = str7;
                        woopReadProvider3 = woopReadProvider2;
                        str10 = str4;
                        obj2 = Requests.get$default(app2, str27, map2, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                        obj3 = obj;
                        if (obj2 == obj3) {
                            return obj3;
                        }
                        str11 = strSubstringAfterLast$default;
                        objNewStreamResponse$default = obj2;
                        woopReadProvider4 = woopReadProvider3;
                        str12 = str9;
                        Document document = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
                        elementSelectFirst = document.selectFirst("meta[property=og:title]");
                        if (elementSelectFirst != null) {
                            str13 = null;
                            string = str13;
                        } else {
                            str13 = null;
                            string = str13;
                        }
                        if (string == null) {
                            str14 = "";
                        } else {
                            str14 = string;
                        }
                        elementSelectFirst2 = document.selectFirst("meta[property=og:image]");
                        if (elementSelectFirst2 != null) {
                            strAttr = elementSelectFirst2.attr("content");
                        } else {
                            strAttr = str13;
                        }
                        elementSelectFirst3 = document.selectFirst("span:matchesOwn(^Author$) ~ a, span:contains(Author) + a");
                        if (elementSelectFirst3 != null) {
                            strText = elementSelectFirst3.text();
                        } else {
                            strText = str13;
                        }
                        Elements elementsSelect = document.select("a[href*=genres=], a[href*=tags=]");
                        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                        Elements elements = elementsSelect;
                        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
                        it2 = elements.iterator();
                        while (it2.hasNext()) {
                            String strText5 = it2.next().text();
                            Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                            arrayList.add(StringsKt.trim((CharSequence) strText5).toString());
                        }
                        arrayList2 = new ArrayList();
                        for (Object obj7 : arrayList) {
                            if (((String) obj7).length() > 0) {
                                arrayList2.add(obj7);
                            }
                        }
                        hashSet = new HashSet();
                        arrayList3 = new ArrayList();
                        for (Object obj8 : arrayList2) {
                            lowerCase2 = ((String) obj8).toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                            if (hashSet.add(lowerCase2)) {
                                arrayList3.add(obj8);
                            }
                        }
                        arrayList4 = arrayList3;
                        elementSelectFirst4 = document.selectFirst("span:matchesOwn(^Status$) ~ span, span:contains(Status) + span");
                        if (elementSelectFirst4 != null) {
                            strText2 = elementSelectFirst4.text();
                        } else {
                            strText2 = null;
                        }
                        if (strText2 != null) {
                            lowerCase = strText2.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            if (lowerCase != null) {
                                string2 = StringsKt.trim((CharSequence) lowerCase).toString();
                            } else {
                                string2 = null;
                            }
                        } else {
                            string2 = null;
                        }
                        if (string2 != null) {
                            switch (string2) {
                                case "completed":
                                    releaseStatus = ReleaseStatus.Completed;
                                    break;
                                case "ongoing":
                                    releaseStatus = ReleaseStatus.Ongoing;
                                    break;
                                case "hiatus":
                                    releaseStatus = ReleaseStatus.Paused;
                                    break;
                                case "dropped":
                                    releaseStatus = ReleaseStatus.Paused;
                                    break;
                                default:
                                    releaseStatus = ReleaseStatus.Ongoing;
                                    break;
                            }
                        } else {
                            releaseStatus = ReleaseStatus.Ongoing;
                        }
                        releaseStatus2 = releaseStatus;
                        elementSelectFirst5 = document.selectFirst("span:matchesOwn(^Type$) ~ span, span:contains(Type) + span");
                        if (elementSelectFirst5 != null) {
                            string3 = null;
                        } else {
                            string3 = null;
                        }
                        sb = new StringBuilder();
                        str15 = string3;
                        if (str15 != null) {
                            sb.append("Type: " + string3 + "\n");
                        }
                        elementSelectFirst6 = document.selectFirst("#novel-description-content");
                        if (elementSelectFirst6 != null) {
                            string4 = null;
                        } else {
                            string4 = null;
                        }
                        str16 = string4;
                        if (str16 != null) {
                            if (sb.length() > 0) {
                                sb.append("\n");
                            }
                            sb.append(string4);
                        }
                        String string6 = sb.toString();
                        Intrinsics.checkNotNullExpressionValue(string6, "toString(...)");
                        string5 = StringsKt.trim((CharSequence) string6).toString();
                        Requests app3 = MainAPIKt.getApp();
                        String str28 = woopReadProvider4.getMainUrl() + "/api/novels/" + str12 + "/chapters";
                        Map<String, String> map3 = woopReadProvider4.baseHeaders;
                        anonymousClass1.L$0 = woopReadProvider4;
                        anonymousClass1.L$1 = str11;
                        anonymousClass1.L$2 = str14;
                        anonymousClass1.L$3 = strAttr;
                        anonymousClass1.L$4 = strText;
                        anonymousClass1.L$5 = arrayList4;
                        anonymousClass1.L$6 = releaseStatus2;
                        anonymousClass1.L$7 = string5;
                        anonymousClass1.label = 3;
                        str17 = strText;
                        str18 = strAttr;
                        str19 = str14;
                        woopReadProvider5 = woopReadProvider4;
                        str20 = str11;
                        obj4 = Requests.get$default(app3, str28, map3, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                        obj5 = obj3;
                        if (obj4 == obj5) {
                            return obj5;
                        }
                        list = arrayList4;
                        str21 = string5;
                        objNewStreamResponse$default = obj4;
                        releaseStatus3 = releaseStatus2;
                        str22 = str17;
                        woopReadProvider6 = woopReadProvider5;
                        str23 = str20;
                        ObjectMapper objectMapper2 = woopReadProvider6.mapper;
                        Intrinsics.checkNotNullExpressionValue(objectMapper2, str10);
                        List<ChapterDto> listSortedWith = CollectionsKt.sortedWith((List) objectMapper2.readValue(((NiceResponse) objNewStreamResponse$default).getText(), new TypeReference<List<? extends ChapterDto>>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$2
                        }), new Comparator() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$sortedBy$1
                            /* JADX WARN: Multi-variable type inference failed */
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                Integer number = ((WoopReadProvider.ChapterDto) t).getNumber();
                                Integer numValueOf = Integer.valueOf(number != null ? number.intValue() : 0);
                                Integer number2 = ((WoopReadProvider.ChapterDto) t2).getNumber();
                                return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(number2 != null ? number2.intValue() : 0));
                            }
                        });
                        arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith, 10));
                        for (ChapterDto chapterDto : listSortedWith) {
                            slug = chapterDto.getSlug();
                            if (slug == null) {
                                slug = "";
                            }
                            WoopReadProvider woopReadProvider7 = woopReadProvider6;
                            title = chapterDto.getTitle();
                            if (title == null) {
                                title = "Chapter";
                            }
                            arrayList5.add(MainAPIKt.newChapterData$default(woopReadProvider7, title, woopReadProvider6.getMainUrl() + str8 + str23 + str2 + slug, false, null, 12, null));
                        }
                        ArrayList arrayList6 = arrayList5;
                        String str29 = woopReadProvider6.getMainUrl() + str8 + str23;
                        AnonymousClass2 anonymousClass2 = new AnonymousClass2(str18, str21, str22, list, releaseStatus3, null);
                        anonymousClass1.L$0 = null;
                        anonymousClass1.L$1 = null;
                        anonymousClass1.L$2 = null;
                        anonymousClass1.L$3 = null;
                        anonymousClass1.L$4 = null;
                        anonymousClass1.L$5 = null;
                        anonymousClass1.L$6 = null;
                        anonymousClass1.L$7 = null;
                        anonymousClass1.label = 4;
                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(woopReadProvider6, str19, str29, arrayList6, false, anonymousClass2, anonymousClass1, 8, null);
                        if (objNewStreamResponse$default == obj5) {
                            return obj5;
                        }
                        return objNewStreamResponse$default;
                    }
                } catch (Exception unused2) {
                    str2 = "/";
                    str3 = "/series/";
                    str4 = "mapper";
                    obj = coroutine_suspended;
                    woopReadProvider = this;
                    str5 = strSubstringAfterLast$default;
                }
            } else {
                str2 = "/";
                str3 = "/series/";
                str4 = "mapper";
                obj = coroutine_suspended;
                woopReadProvider2 = this;
                str7 = strSubstringBefore$default;
            }
            if (str7 == null) {
                return null;
            }
            String str210 = str3;
            String str211 = woopReadProvider2.getMainUrl() + str210 + strSubstringAfterLast$default;
            Requests app4 = MainAPIKt.getApp();
            Map<String, String> map4 = woopReadProvider2.baseHeaders;
            anonymousClass1.L$0 = woopReadProvider2;
            anonymousClass1.L$1 = str7;
            anonymousClass1.L$2 = strSubstringAfterLast$default;
            anonymousClass1.label = 2;
            str8 = str210;
            str9 = str7;
            woopReadProvider3 = woopReadProvider2;
            str10 = str4;
            obj2 = Requests.get$default(app4, str211, map4, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
            obj3 = obj;
            if (obj2 == obj3) {
                return obj3;
            }
            str11 = strSubstringAfterLast$default;
            objNewStreamResponse$default = obj2;
            woopReadProvider4 = woopReadProvider3;
            str12 = str9;
            Document document2 = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
            elementSelectFirst = document2.selectFirst("meta[property=og:title]");
            if (elementSelectFirst != null) {
                str13 = null;
                string = str13;
            } else {
                str13 = null;
                string = str13;
            }
            if (string == null) {
                str14 = "";
            } else {
                str14 = string;
            }
            elementSelectFirst2 = document2.selectFirst("meta[property=og:image]");
            if (elementSelectFirst2 != null) {
                strAttr = elementSelectFirst2.attr("content");
            } else {
                strAttr = str13;
            }
            elementSelectFirst3 = document2.selectFirst("span:matchesOwn(^Author$) ~ a, span:contains(Author) + a");
            if (elementSelectFirst3 != null) {
                strText = elementSelectFirst3.text();
            } else {
                strText = str13;
            }
            Elements elementsSelect2 = document2.select("a[href*=genres=], a[href*=tags=]");
            Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
            Elements elements2 = elementsSelect2;
            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements2, 10));
            it2 = elements2.iterator();
            while (it2.hasNext()) {
                String strText6 = it2.next().text();
                Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
                arrayList.add(StringsKt.trim((CharSequence) strText6).toString());
            }
            arrayList2 = new ArrayList();
            while (r5.hasNext()) {
                if (((String) obj7).length() > 0) {
                    arrayList2.add(obj7);
                }
            }
            hashSet = new HashSet();
            arrayList3 = new ArrayList();
            while (r3.hasNext()) {
                lowerCase2 = ((String) obj8).toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                if (hashSet.add(lowerCase2)) {
                    arrayList3.add(obj8);
                }
            }
            arrayList4 = arrayList3;
            elementSelectFirst4 = document2.selectFirst("span:matchesOwn(^Status$) ~ span, span:contains(Status) + span");
            if (elementSelectFirst4 != null) {
                strText2 = elementSelectFirst4.text();
            } else {
                strText2 = null;
            }
            if (strText2 != null) {
                lowerCase = strText2.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (lowerCase != null) {
                    string2 = StringsKt.trim((CharSequence) lowerCase).toString();
                } else {
                    string2 = null;
                }
            } else {
                string2 = null;
            }
            if (string2 != null) {
                switch (string2) {
                    case -1402931637:
                        if (!string2.equals("completed")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Completed;
                        }
                        break;
                    case -1318566021:
                        if (!string2.equals("ongoing")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Ongoing;
                        }
                        break;
                    case -1217560942:
                        if (!string2.equals("hiatus")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Paused;
                        }
                        break;
                    case 1925736384:
                        if (!string2.equals("dropped")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Paused;
                        }
                        break;
                    default:
                        releaseStatus = ReleaseStatus.Ongoing;
                        break;
                }
            } else {
                releaseStatus = ReleaseStatus.Ongoing;
            }
            releaseStatus2 = releaseStatus;
            elementSelectFirst5 = document2.selectFirst("span:matchesOwn(^Type$) ~ span, span:contains(Type) + span");
            if (elementSelectFirst5 != null) {
                string3 = null;
            } else {
                string3 = null;
            }
            sb = new StringBuilder();
            str15 = string3;
            if (str15 != null) {
                sb.append("Type: " + string3 + "\n");
            }
            elementSelectFirst6 = document2.selectFirst("#novel-description-content");
            if (elementSelectFirst6 != null) {
                string4 = null;
            } else {
                string4 = null;
            }
            str16 = string4;
            if (str16 != null) {
                if (sb.length() > 0) {
                    sb.append("\n");
                }
                sb.append(string4);
            }
            String string7 = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string7, "toString(...)");
            string5 = StringsKt.trim((CharSequence) string7).toString();
            Requests app5 = MainAPIKt.getApp();
            String str212 = woopReadProvider4.getMainUrl() + "/api/novels/" + str12 + "/chapters";
            Map<String, String> map5 = woopReadProvider4.baseHeaders;
            anonymousClass1.L$0 = woopReadProvider4;
            anonymousClass1.L$1 = str11;
            anonymousClass1.L$2 = str14;
            anonymousClass1.L$3 = strAttr;
            anonymousClass1.L$4 = strText;
            anonymousClass1.L$5 = arrayList4;
            anonymousClass1.L$6 = releaseStatus2;
            anonymousClass1.L$7 = string5;
            anonymousClass1.label = 3;
            str17 = strText;
            str18 = strAttr;
            str19 = str14;
            woopReadProvider5 = woopReadProvider4;
            str20 = str11;
            obj4 = Requests.get$default(app5, str212, map5, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
            obj5 = obj3;
            if (obj4 == obj5) {
                return obj5;
            }
            list = arrayList4;
            str21 = string5;
            objNewStreamResponse$default = obj4;
            releaseStatus3 = releaseStatus2;
            str22 = str17;
            woopReadProvider6 = woopReadProvider5;
            str23 = str20;
            ObjectMapper objectMapper3 = woopReadProvider6.mapper;
            Intrinsics.checkNotNullExpressionValue(objectMapper3, str10);
            List<ChapterDto> listSortedWith2 = CollectionsKt.sortedWith((List) objectMapper3.readValue(((NiceResponse) objNewStreamResponse$default).getText(), new TypeReference<List<? extends ChapterDto>>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$2
            }), new Comparator() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    Integer number = ((WoopReadProvider.ChapterDto) t).getNumber();
                    Integer numValueOf = Integer.valueOf(number != null ? number.intValue() : 0);
                    Integer number2 = ((WoopReadProvider.ChapterDto) t2).getNumber();
                    return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(number2 != null ? number2.intValue() : 0));
                }
            });
            arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith2, 10));
            while (r0.hasNext()) {
                slug = chapterDto.getSlug();
                if (slug == null) {
                    slug = "";
                }
                WoopReadProvider woopReadProvider8 = woopReadProvider6;
                title = chapterDto.getTitle();
                if (title == null) {
                    title = "Chapter";
                }
                arrayList5.add(MainAPIKt.newChapterData$default(woopReadProvider8, title, woopReadProvider6.getMainUrl() + str8 + str23 + str2 + slug, false, null, 12, null));
            }
            ArrayList arrayList7 = arrayList5;
            String str213 = woopReadProvider6.getMainUrl() + str8 + str23;
            AnonymousClass2 anonymousClass3 = new AnonymousClass2(str18, str21, str22, list, releaseStatus3, null);
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.L$2 = null;
            anonymousClass1.L$3 = null;
            anonymousClass1.L$4 = null;
            anonymousClass1.L$5 = null;
            anonymousClass1.L$6 = null;
            anonymousClass1.L$7 = null;
            anonymousClass1.label = 4;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(woopReadProvider6, str19, str213, arrayList7, false, anonymousClass3, anonymousClass1, 8, null);
            if (objNewStreamResponse$default == obj5) {
                return obj5;
            }
        } else if (i == 1) {
            str5 = (String) anonymousClass1.L$2;
            strSubstringBefore$default = (String) anonymousClass1.L$1;
            woopReadProvider = (WoopReadProvider) anonymousClass1.L$0;
            try {
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = "/";
                str3 = "/series/";
                str6 = "mapper";
                obj = coroutine_suspended;
                try {
                    NiceResponse niceResponse2 = (NiceResponse) objNewStreamResponse$default;
                    ObjectMapper objectMapper4 = woopReadProvider.mapper;
                    str4 = str6;
                    try {
                        Intrinsics.checkNotNullExpressionValue(objectMapper4, str4);
                        novels = ((ListResponse) objectMapper4.readValue(niceResponse2.getText(), new TypeReference<ListResponse>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$1
                        })).getNovels();
                        if (novels != null) {
                            it = novels.iterator();
                            do {
                                if (it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                            } while (!Intrinsics.areEqual(((NovelDto) next).getSlug(), str5));
                            novelDto = (NovelDto) next;
                        } else {
                            novelDto = null;
                        }
                        if (novelDto != null) {
                            id = novelDto.getId();
                        } else {
                            id = null;
                        }
                        strSubstringAfterLast$default = str5;
                        woopReadProvider2 = woopReadProvider;
                        str7 = id;
                    } catch (Exception unused3) {
                        strSubstringAfterLast$default = str5;
                        str7 = strSubstringBefore$default;
                        woopReadProvider2 = woopReadProvider;
                    }
                } catch (Exception unused4) {
                    str4 = str6;
                }
            } catch (Exception unused5) {
                str2 = "/";
                str3 = "/series/";
                str4 = "mapper";
                obj = coroutine_suspended;
                strSubstringAfterLast$default = str5;
                str7 = strSubstringBefore$default;
                woopReadProvider2 = woopReadProvider;
                if (str7 == null) {
                    return null;
                }
                String str214 = str3;
                String str215 = woopReadProvider2.getMainUrl() + str214 + strSubstringAfterLast$default;
                Requests app6 = MainAPIKt.getApp();
                Map<String, String> map6 = woopReadProvider2.baseHeaders;
                anonymousClass1.L$0 = woopReadProvider2;
                anonymousClass1.L$1 = str7;
                anonymousClass1.L$2 = strSubstringAfterLast$default;
                anonymousClass1.label = 2;
                str8 = str214;
                str9 = str7;
                woopReadProvider3 = woopReadProvider2;
                str10 = str4;
                obj2 = Requests.get$default(app6, str215, map6, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                obj3 = obj;
                if (obj2 == obj3) {
                    return obj3;
                }
                str11 = strSubstringAfterLast$default;
                objNewStreamResponse$default = obj2;
                woopReadProvider4 = woopReadProvider3;
                str12 = str9;
                Document document3 = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
                elementSelectFirst = document3.selectFirst("meta[property=og:title]");
                if (elementSelectFirst != null) {
                    str13 = null;
                    string = str13;
                } else {
                    str13 = null;
                    string = str13;
                }
                if (string == null) {
                    str14 = "";
                } else {
                    str14 = string;
                }
                elementSelectFirst2 = document3.selectFirst("meta[property=og:image]");
                if (elementSelectFirst2 != null) {
                    strAttr = elementSelectFirst2.attr("content");
                } else {
                    strAttr = str13;
                }
                elementSelectFirst3 = document3.selectFirst("span:matchesOwn(^Author$) ~ a, span:contains(Author) + a");
                if (elementSelectFirst3 != null) {
                    strText = elementSelectFirst3.text();
                } else {
                    strText = str13;
                }
                Elements elementsSelect3 = document3.select("a[href*=genres=], a[href*=tags=]");
                Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
                Elements elements3 = elementsSelect3;
                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements3, 10));
                it2 = elements3.iterator();
                while (it2.hasNext()) {
                    String strText7 = it2.next().text();
                    Intrinsics.checkNotNullExpressionValue(strText7, "text(...)");
                    arrayList.add(StringsKt.trim((CharSequence) strText7).toString());
                }
                arrayList2 = new ArrayList();
                while (r5.hasNext()) {
                    if (((String) obj7).length() > 0) {
                        arrayList2.add(obj7);
                    }
                }
                hashSet = new HashSet();
                arrayList3 = new ArrayList();
                while (r3.hasNext()) {
                    lowerCase2 = ((String) obj8).toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                    if (hashSet.add(lowerCase2)) {
                        arrayList3.add(obj8);
                    }
                }
                arrayList4 = arrayList3;
                elementSelectFirst4 = document3.selectFirst("span:matchesOwn(^Status$) ~ span, span:contains(Status) + span");
                if (elementSelectFirst4 != null) {
                    strText2 = elementSelectFirst4.text();
                } else {
                    strText2 = null;
                }
                if (strText2 != null) {
                    lowerCase = strText2.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (lowerCase != null) {
                        string2 = StringsKt.trim((CharSequence) lowerCase).toString();
                    } else {
                        string2 = null;
                    }
                } else {
                    string2 = null;
                }
                if (string2 != null) {
                    switch (string2) {
                        case -1402931637:
                            if (!string2.equals("completed")) {
                                releaseStatus = ReleaseStatus.Ongoing;
                            } else {
                                releaseStatus = ReleaseStatus.Completed;
                            }
                            break;
                        case -1318566021:
                            if (!string2.equals("ongoing")) {
                                releaseStatus = ReleaseStatus.Ongoing;
                            } else {
                                releaseStatus = ReleaseStatus.Ongoing;
                            }
                            break;
                        case -1217560942:
                            if (!string2.equals("hiatus")) {
                                releaseStatus = ReleaseStatus.Ongoing;
                            } else {
                                releaseStatus = ReleaseStatus.Paused;
                            }
                            break;
                        case 1925736384:
                            if (!string2.equals("dropped")) {
                                releaseStatus = ReleaseStatus.Ongoing;
                            } else {
                                releaseStatus = ReleaseStatus.Paused;
                            }
                            break;
                        default:
                            releaseStatus = ReleaseStatus.Ongoing;
                            break;
                    }
                } else {
                    releaseStatus = ReleaseStatus.Ongoing;
                }
                releaseStatus2 = releaseStatus;
                elementSelectFirst5 = document3.selectFirst("span:matchesOwn(^Type$) ~ span, span:contains(Type) + span");
                if (elementSelectFirst5 != null) {
                    string3 = null;
                } else {
                    string3 = null;
                }
                sb = new StringBuilder();
                str15 = string3;
                if (str15 != null) {
                    sb.append("Type: " + string3 + "\n");
                }
                elementSelectFirst6 = document3.selectFirst("#novel-description-content");
                if (elementSelectFirst6 != null) {
                    string4 = null;
                } else {
                    string4 = null;
                }
                str16 = string4;
                if (str16 != null) {
                    if (sb.length() > 0) {
                        sb.append("\n");
                    }
                    sb.append(string4);
                }
                String string8 = sb.toString();
                Intrinsics.checkNotNullExpressionValue(string8, "toString(...)");
                string5 = StringsKt.trim((CharSequence) string8).toString();
                Requests app7 = MainAPIKt.getApp();
                String str216 = woopReadProvider4.getMainUrl() + "/api/novels/" + str12 + "/chapters";
                Map<String, String> map7 = woopReadProvider4.baseHeaders;
                anonymousClass1.L$0 = woopReadProvider4;
                anonymousClass1.L$1 = str11;
                anonymousClass1.L$2 = str14;
                anonymousClass1.L$3 = strAttr;
                anonymousClass1.L$4 = strText;
                anonymousClass1.L$5 = arrayList4;
                anonymousClass1.L$6 = releaseStatus2;
                anonymousClass1.L$7 = string5;
                anonymousClass1.label = 3;
                str17 = strText;
                str18 = strAttr;
                str19 = str14;
                woopReadProvider5 = woopReadProvider4;
                str20 = str11;
                obj4 = Requests.get$default(app7, str216, map7, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                obj5 = obj3;
                if (obj4 == obj5) {
                    return obj5;
                }
                list = arrayList4;
                str21 = string5;
                objNewStreamResponse$default = obj4;
                releaseStatus3 = releaseStatus2;
                str22 = str17;
                woopReadProvider6 = woopReadProvider5;
                str23 = str20;
                ObjectMapper objectMapper5 = woopReadProvider6.mapper;
                Intrinsics.checkNotNullExpressionValue(objectMapper5, str10);
                List<ChapterDto> listSortedWith3 = CollectionsKt.sortedWith((List) objectMapper5.readValue(((NiceResponse) objNewStreamResponse$default).getText(), new TypeReference<List<? extends ChapterDto>>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$2
                }), new Comparator() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$sortedBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        Integer number = ((WoopReadProvider.ChapterDto) t).getNumber();
                        Integer numValueOf = Integer.valueOf(number != null ? number.intValue() : 0);
                        Integer number2 = ((WoopReadProvider.ChapterDto) t2).getNumber();
                        return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(number2 != null ? number2.intValue() : 0));
                    }
                });
                arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith3, 10));
                while (r0.hasNext()) {
                    slug = chapterDto.getSlug();
                    if (slug == null) {
                        slug = "";
                    }
                    WoopReadProvider woopReadProvider9 = woopReadProvider6;
                    title = chapterDto.getTitle();
                    if (title == null) {
                        title = "Chapter";
                    }
                    arrayList5.add(MainAPIKt.newChapterData$default(woopReadProvider9, title, woopReadProvider6.getMainUrl() + str8 + str23 + str2 + slug, false, null, 12, null));
                }
                ArrayList arrayList8 = arrayList5;
                String str217 = woopReadProvider6.getMainUrl() + str8 + str23;
                AnonymousClass2 anonymousClass4 = new AnonymousClass2(str18, str21, str22, list, releaseStatus3, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.L$6 = null;
                anonymousClass1.L$7 = null;
                anonymousClass1.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(woopReadProvider6, str19, str217, arrayList8, false, anonymousClass4, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj5) {
                    return obj5;
                }
                return objNewStreamResponse$default;
            }
            if (str7 == null) {
                return null;
            }
            String str218 = str3;
            String str219 = woopReadProvider2.getMainUrl() + str218 + strSubstringAfterLast$default;
            Requests app8 = MainAPIKt.getApp();
            Map<String, String> map8 = woopReadProvider2.baseHeaders;
            anonymousClass1.L$0 = woopReadProvider2;
            anonymousClass1.L$1 = str7;
            anonymousClass1.L$2 = strSubstringAfterLast$default;
            anonymousClass1.label = 2;
            str8 = str218;
            str9 = str7;
            woopReadProvider3 = woopReadProvider2;
            str10 = str4;
            obj2 = Requests.get$default(app8, str219, map8, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
            obj3 = obj;
            if (obj2 == obj3) {
                return obj3;
            }
            str11 = strSubstringAfterLast$default;
            objNewStreamResponse$default = obj2;
            woopReadProvider4 = woopReadProvider3;
            str12 = str9;
            Document document4 = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
            elementSelectFirst = document4.selectFirst("meta[property=og:title]");
            if (elementSelectFirst != null) {
                str13 = null;
                string = str13;
            } else {
                str13 = null;
                string = str13;
            }
            if (string == null) {
                str14 = "";
            } else {
                str14 = string;
            }
            elementSelectFirst2 = document4.selectFirst("meta[property=og:image]");
            if (elementSelectFirst2 != null) {
                strAttr = elementSelectFirst2.attr("content");
            } else {
                strAttr = str13;
            }
            elementSelectFirst3 = document4.selectFirst("span:matchesOwn(^Author$) ~ a, span:contains(Author) + a");
            if (elementSelectFirst3 != null) {
                strText = elementSelectFirst3.text();
            } else {
                strText = str13;
            }
            Elements elementsSelect4 = document4.select("a[href*=genres=], a[href*=tags=]");
            Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
            Elements elements4 = elementsSelect4;
            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements4, 10));
            it2 = elements4.iterator();
            while (it2.hasNext()) {
                String strText8 = it2.next().text();
                Intrinsics.checkNotNullExpressionValue(strText8, "text(...)");
                arrayList.add(StringsKt.trim((CharSequence) strText8).toString());
            }
            arrayList2 = new ArrayList();
            while (r5.hasNext()) {
                if (((String) obj7).length() > 0) {
                    arrayList2.add(obj7);
                }
            }
            hashSet = new HashSet();
            arrayList3 = new ArrayList();
            while (r3.hasNext()) {
                lowerCase2 = ((String) obj8).toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                if (hashSet.add(lowerCase2)) {
                    arrayList3.add(obj8);
                }
            }
            arrayList4 = arrayList3;
            elementSelectFirst4 = document4.selectFirst("span:matchesOwn(^Status$) ~ span, span:contains(Status) + span");
            if (elementSelectFirst4 != null) {
                strText2 = elementSelectFirst4.text();
            } else {
                strText2 = null;
            }
            if (strText2 != null) {
                lowerCase = strText2.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (lowerCase != null) {
                    string2 = StringsKt.trim((CharSequence) lowerCase).toString();
                } else {
                    string2 = null;
                }
            } else {
                string2 = null;
            }
            if (string2 != null) {
                switch (string2) {
                    case -1402931637:
                        if (!string2.equals("completed")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Completed;
                        }
                        break;
                    case -1318566021:
                        if (!string2.equals("ongoing")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Ongoing;
                        }
                        break;
                    case -1217560942:
                        if (!string2.equals("hiatus")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Paused;
                        }
                        break;
                    case 1925736384:
                        if (!string2.equals("dropped")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Paused;
                        }
                        break;
                    default:
                        releaseStatus = ReleaseStatus.Ongoing;
                        break;
                }
            } else {
                releaseStatus = ReleaseStatus.Ongoing;
            }
            releaseStatus2 = releaseStatus;
            elementSelectFirst5 = document4.selectFirst("span:matchesOwn(^Type$) ~ span, span:contains(Type) + span");
            if (elementSelectFirst5 != null) {
                string3 = null;
            } else {
                string3 = null;
            }
            sb = new StringBuilder();
            str15 = string3;
            if (str15 != null) {
                sb.append("Type: " + string3 + "\n");
            }
            elementSelectFirst6 = document4.selectFirst("#novel-description-content");
            if (elementSelectFirst6 != null) {
                string4 = null;
            } else {
                string4 = null;
            }
            str16 = string4;
            if (str16 != null) {
                if (sb.length() > 0) {
                    sb.append("\n");
                }
                sb.append(string4);
            }
            String string9 = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string9, "toString(...)");
            string5 = StringsKt.trim((CharSequence) string9).toString();
            Requests app9 = MainAPIKt.getApp();
            String str2110 = woopReadProvider4.getMainUrl() + "/api/novels/" + str12 + "/chapters";
            Map<String, String> map9 = woopReadProvider4.baseHeaders;
            anonymousClass1.L$0 = woopReadProvider4;
            anonymousClass1.L$1 = str11;
            anonymousClass1.L$2 = str14;
            anonymousClass1.L$3 = strAttr;
            anonymousClass1.L$4 = strText;
            anonymousClass1.L$5 = arrayList4;
            anonymousClass1.L$6 = releaseStatus2;
            anonymousClass1.L$7 = string5;
            anonymousClass1.label = 3;
            str17 = strText;
            str18 = strAttr;
            str19 = str14;
            woopReadProvider5 = woopReadProvider4;
            str20 = str11;
            obj4 = Requests.get$default(app9, str2110, map9, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
            obj5 = obj3;
            if (obj4 == obj5) {
                return obj5;
            }
            list = arrayList4;
            str21 = string5;
            objNewStreamResponse$default = obj4;
            releaseStatus3 = releaseStatus2;
            str22 = str17;
            woopReadProvider6 = woopReadProvider5;
            str23 = str20;
            ObjectMapper objectMapper6 = woopReadProvider6.mapper;
            Intrinsics.checkNotNullExpressionValue(objectMapper6, str10);
            List<ChapterDto> listSortedWith4 = CollectionsKt.sortedWith((List) objectMapper6.readValue(((NiceResponse) objNewStreamResponse$default).getText(), new TypeReference<List<? extends ChapterDto>>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$2
            }), new Comparator() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    Integer number = ((WoopReadProvider.ChapterDto) t).getNumber();
                    Integer numValueOf = Integer.valueOf(number != null ? number.intValue() : 0);
                    Integer number2 = ((WoopReadProvider.ChapterDto) t2).getNumber();
                    return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(number2 != null ? number2.intValue() : 0));
                }
            });
            arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith4, 10));
            while (r0.hasNext()) {
                slug = chapterDto.getSlug();
                if (slug == null) {
                    slug = "";
                }
                WoopReadProvider woopReadProvider10 = woopReadProvider6;
                title = chapterDto.getTitle();
                if (title == null) {
                    title = "Chapter";
                }
                arrayList5.add(MainAPIKt.newChapterData$default(woopReadProvider10, title, woopReadProvider6.getMainUrl() + str8 + str23 + str2 + slug, false, null, 12, null));
            }
            ArrayList arrayList9 = arrayList5;
            String str2111 = woopReadProvider6.getMainUrl() + str8 + str23;
            AnonymousClass2 anonymousClass5 = new AnonymousClass2(str18, str21, str22, list, releaseStatus3, null);
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.L$2 = null;
            anonymousClass1.L$3 = null;
            anonymousClass1.L$4 = null;
            anonymousClass1.L$5 = null;
            anonymousClass1.L$6 = null;
            anonymousClass1.L$7 = null;
            anonymousClass1.label = 4;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(woopReadProvider6, str19, str2111, arrayList9, false, anonymousClass5, anonymousClass1, 8, null);
            if (objNewStreamResponse$default == obj5) {
                return obj5;
            }
        } else if (i == 2) {
            String str30 = (String) anonymousClass1.L$2;
            str12 = (String) anonymousClass1.L$1;
            WoopReadProvider woopReadProvider11 = (WoopReadProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(objNewStreamResponse$default);
            str11 = str30;
            woopReadProvider4 = woopReadProvider11;
            str2 = "/";
            str8 = "/series/";
            str10 = "mapper";
            obj3 = coroutine_suspended;
            Document document5 = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
            elementSelectFirst = document5.selectFirst("meta[property=og:title]");
            if (elementSelectFirst != null || (strAttr2 = elementSelectFirst.attr("content")) == null) {
                str13 = null;
            } else {
                str13 = null;
                String strSubstringBeforeLast$default = StringsKt.substringBeforeLast$default(strAttr2, " - WoopRead", (String) null, 2, (Object) null);
                if (strSubstringBeforeLast$default != null) {
                    string = StringsKt.trim((CharSequence) strSubstringBeforeLast$default).toString();
                }
                if (string == null) {
                    str14 = "";
                } else {
                    str14 = string;
                }
                elementSelectFirst2 = document5.selectFirst("meta[property=og:image]");
                if (elementSelectFirst2 != null) {
                    strAttr = elementSelectFirst2.attr("content");
                } else {
                    strAttr = str13;
                }
                elementSelectFirst3 = document5.selectFirst("span:matchesOwn(^Author$) ~ a, span:contains(Author) + a");
                if (elementSelectFirst3 != null) {
                    strText = elementSelectFirst3.text();
                } else {
                    strText = str13;
                }
                Elements elementsSelect5 = document5.select("a[href*=genres=], a[href*=tags=]");
                Intrinsics.checkNotNullExpressionValue(elementsSelect5, "select(...)");
                Elements elements5 = elementsSelect5;
                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements5, 10));
                it2 = elements5.iterator();
                while (it2.hasNext()) {
                    String strText9 = it2.next().text();
                    Intrinsics.checkNotNullExpressionValue(strText9, "text(...)");
                    arrayList.add(StringsKt.trim((CharSequence) strText9).toString());
                }
                arrayList2 = new ArrayList();
                while (r5.hasNext()) {
                    if (((String) obj7).length() > 0) {
                        arrayList2.add(obj7);
                    }
                }
                hashSet = new HashSet();
                arrayList3 = new ArrayList();
                while (r3.hasNext()) {
                    lowerCase2 = ((String) obj8).toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                    if (hashSet.add(lowerCase2)) {
                        arrayList3.add(obj8);
                    }
                }
                arrayList4 = arrayList3;
                elementSelectFirst4 = document5.selectFirst("span:matchesOwn(^Status$) ~ span, span:contains(Status) + span");
                if (elementSelectFirst4 != null) {
                    strText2 = elementSelectFirst4.text();
                } else {
                    strText2 = null;
                }
                if (strText2 != null) {
                    lowerCase = strText2.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (lowerCase != null) {
                        string2 = StringsKt.trim((CharSequence) lowerCase).toString();
                    } else {
                        string2 = null;
                    }
                } else {
                    string2 = null;
                }
                if (string2 != null) {
                    switch (string2) {
                        case -1402931637:
                            if (!string2.equals("completed")) {
                                releaseStatus = ReleaseStatus.Ongoing;
                            } else {
                                releaseStatus = ReleaseStatus.Completed;
                            }
                            break;
                        case -1318566021:
                            if (!string2.equals("ongoing")) {
                                releaseStatus = ReleaseStatus.Ongoing;
                            } else {
                                releaseStatus = ReleaseStatus.Ongoing;
                            }
                            break;
                        case -1217560942:
                            if (!string2.equals("hiatus")) {
                                releaseStatus = ReleaseStatus.Ongoing;
                            } else {
                                releaseStatus = ReleaseStatus.Paused;
                            }
                            break;
                        case 1925736384:
                            if (!string2.equals("dropped")) {
                                releaseStatus = ReleaseStatus.Ongoing;
                            } else {
                                releaseStatus = ReleaseStatus.Paused;
                            }
                            break;
                        default:
                            releaseStatus = ReleaseStatus.Ongoing;
                            break;
                    }
                } else {
                    releaseStatus = ReleaseStatus.Ongoing;
                }
                releaseStatus2 = releaseStatus;
                elementSelectFirst5 = document5.selectFirst("span:matchesOwn(^Type$) ~ span, span:contains(Type) + span");
                if (elementSelectFirst5 != null || (strText4 = elementSelectFirst5.text()) == null) {
                    string3 = null;
                } else {
                    string3 = StringsKt.trim((CharSequence) strText4).toString();
                }
                sb = new StringBuilder();
                str15 = string3;
                if (str15 != null && str15.length() != 0) {
                    sb.append("Type: " + string3 + "\n");
                }
                elementSelectFirst6 = document5.selectFirst("#novel-description-content");
                if (elementSelectFirst6 != null || (strText3 = elementSelectFirst6.text()) == null) {
                    string4 = null;
                } else {
                    Intrinsics.checkNotNull(strText3);
                    string4 = StringsKt.trim((CharSequence) strText3).toString();
                }
                str16 = string4;
                if (str16 != null && str16.length() != 0) {
                    if (sb.length() > 0) {
                        sb.append("\n");
                    }
                    sb.append(string4);
                }
                String string10 = sb.toString();
                Intrinsics.checkNotNullExpressionValue(string10, "toString(...)");
                string5 = StringsKt.trim((CharSequence) string10).toString();
                Requests app10 = MainAPIKt.getApp();
                String str2112 = woopReadProvider4.getMainUrl() + "/api/novels/" + str12 + "/chapters";
                Map<String, String> map10 = woopReadProvider4.baseHeaders;
                anonymousClass1.L$0 = woopReadProvider4;
                anonymousClass1.L$1 = str11;
                anonymousClass1.L$2 = str14;
                anonymousClass1.L$3 = strAttr;
                anonymousClass1.L$4 = strText;
                anonymousClass1.L$5 = arrayList4;
                anonymousClass1.L$6 = releaseStatus2;
                anonymousClass1.L$7 = string5;
                anonymousClass1.label = 3;
                str17 = strText;
                str18 = strAttr;
                str19 = str14;
                woopReadProvider5 = woopReadProvider4;
                str20 = str11;
                obj4 = Requests.get$default(app10, str2112, map10, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                obj5 = obj3;
                if (obj4 == obj5) {
                    return obj5;
                }
                list = arrayList4;
                str21 = string5;
                objNewStreamResponse$default = obj4;
                releaseStatus3 = releaseStatus2;
                str22 = str17;
                woopReadProvider6 = woopReadProvider5;
                str23 = str20;
                ObjectMapper objectMapper7 = woopReadProvider6.mapper;
                Intrinsics.checkNotNullExpressionValue(objectMapper7, str10);
                List<ChapterDto> listSortedWith5 = CollectionsKt.sortedWith((List) objectMapper7.readValue(((NiceResponse) objNewStreamResponse$default).getText(), new TypeReference<List<? extends ChapterDto>>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$2
                }), new Comparator() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$sortedBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        Integer number = ((WoopReadProvider.ChapterDto) t).getNumber();
                        Integer numValueOf = Integer.valueOf(number != null ? number.intValue() : 0);
                        Integer number2 = ((WoopReadProvider.ChapterDto) t2).getNumber();
                        return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(number2 != null ? number2.intValue() : 0));
                    }
                });
                arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith5, 10));
                while (r0.hasNext()) {
                    slug = chapterDto.getSlug();
                    if (slug == null) {
                        slug = "";
                    }
                    WoopReadProvider woopReadProvider12 = woopReadProvider6;
                    title = chapterDto.getTitle();
                    if (title == null) {
                        title = "Chapter";
                    }
                    arrayList5.add(MainAPIKt.newChapterData$default(woopReadProvider12, title, woopReadProvider6.getMainUrl() + str8 + str23 + str2 + slug, false, null, 12, null));
                }
                ArrayList arrayList10 = arrayList5;
                String str2113 = woopReadProvider6.getMainUrl() + str8 + str23;
                AnonymousClass2 anonymousClass6 = new AnonymousClass2(str18, str21, str22, list, releaseStatus3, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.L$6 = null;
                anonymousClass1.L$7 = null;
                anonymousClass1.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(woopReadProvider6, str19, str2113, arrayList10, false, anonymousClass6, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj5) {
                    return obj5;
                }
            }
            string = str13;
            if (string == null) {
                str14 = "";
            } else {
                str14 = string;
            }
            elementSelectFirst2 = document5.selectFirst("meta[property=og:image]");
            if (elementSelectFirst2 != null) {
                strAttr = elementSelectFirst2.attr("content");
            } else {
                strAttr = str13;
            }
            elementSelectFirst3 = document5.selectFirst("span:matchesOwn(^Author$) ~ a, span:contains(Author) + a");
            if (elementSelectFirst3 != null) {
                strText = elementSelectFirst3.text();
            } else {
                strText = str13;
            }
            Elements elementsSelect6 = document5.select("a[href*=genres=], a[href*=tags=]");
            Intrinsics.checkNotNullExpressionValue(elementsSelect6, "select(...)");
            Elements elements6 = elementsSelect6;
            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements6, 10));
            it2 = elements6.iterator();
            while (it2.hasNext()) {
                String strText10 = it2.next().text();
                Intrinsics.checkNotNullExpressionValue(strText10, "text(...)");
                arrayList.add(StringsKt.trim((CharSequence) strText10).toString());
            }
            arrayList2 = new ArrayList();
            while (r5.hasNext()) {
                if (((String) obj7).length() > 0) {
                    arrayList2.add(obj7);
                }
            }
            hashSet = new HashSet();
            arrayList3 = new ArrayList();
            while (r3.hasNext()) {
                lowerCase2 = ((String) obj8).toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                if (hashSet.add(lowerCase2)) {
                    arrayList3.add(obj8);
                }
            }
            arrayList4 = arrayList3;
            elementSelectFirst4 = document5.selectFirst("span:matchesOwn(^Status$) ~ span, span:contains(Status) + span");
            if (elementSelectFirst4 != null) {
                strText2 = elementSelectFirst4.text();
            } else {
                strText2 = null;
            }
            if (strText2 != null) {
                lowerCase = strText2.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (lowerCase != null) {
                    string2 = StringsKt.trim((CharSequence) lowerCase).toString();
                } else {
                    string2 = null;
                }
            } else {
                string2 = null;
            }
            if (string2 != null) {
                switch (string2) {
                    case -1402931637:
                        if (!string2.equals("completed")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Completed;
                        }
                        break;
                    case -1318566021:
                        if (!string2.equals("ongoing")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Ongoing;
                        }
                        break;
                    case -1217560942:
                        if (!string2.equals("hiatus")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Paused;
                        }
                        break;
                    case 1925736384:
                        if (!string2.equals("dropped")) {
                            releaseStatus = ReleaseStatus.Ongoing;
                        } else {
                            releaseStatus = ReleaseStatus.Paused;
                        }
                        break;
                    default:
                        releaseStatus = ReleaseStatus.Ongoing;
                        break;
                }
            } else {
                releaseStatus = ReleaseStatus.Ongoing;
            }
            releaseStatus2 = releaseStatus;
            elementSelectFirst5 = document5.selectFirst("span:matchesOwn(^Type$) ~ span, span:contains(Type) + span");
            if (elementSelectFirst5 != null) {
                string3 = null;
            } else {
                string3 = null;
            }
            sb = new StringBuilder();
            str15 = string3;
            if (str15 != null) {
                sb.append("Type: " + string3 + "\n");
            }
            elementSelectFirst6 = document5.selectFirst("#novel-description-content");
            if (elementSelectFirst6 != null) {
                string4 = null;
            } else {
                string4 = null;
            }
            str16 = string4;
            if (str16 != null) {
                if (sb.length() > 0) {
                    sb.append("\n");
                }
                sb.append(string4);
            }
            String string11 = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string11, "toString(...)");
            string5 = StringsKt.trim((CharSequence) string11).toString();
            Requests app11 = MainAPIKt.getApp();
            String str2114 = woopReadProvider4.getMainUrl() + "/api/novels/" + str12 + "/chapters";
            Map<String, String> map11 = woopReadProvider4.baseHeaders;
            anonymousClass1.L$0 = woopReadProvider4;
            anonymousClass1.L$1 = str11;
            anonymousClass1.L$2 = str14;
            anonymousClass1.L$3 = strAttr;
            anonymousClass1.L$4 = strText;
            anonymousClass1.L$5 = arrayList4;
            anonymousClass1.L$6 = releaseStatus2;
            anonymousClass1.L$7 = string5;
            anonymousClass1.label = 3;
            str17 = strText;
            str18 = strAttr;
            str19 = str14;
            woopReadProvider5 = woopReadProvider4;
            str20 = str11;
            obj4 = Requests.get$default(app11, str2114, map11, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
            obj5 = obj3;
            if (obj4 == obj5) {
                return obj5;
            }
            list = arrayList4;
            str21 = string5;
            objNewStreamResponse$default = obj4;
            releaseStatus3 = releaseStatus2;
            str22 = str17;
            woopReadProvider6 = woopReadProvider5;
            str23 = str20;
            ObjectMapper objectMapper8 = woopReadProvider6.mapper;
            Intrinsics.checkNotNullExpressionValue(objectMapper8, str10);
            List<ChapterDto> listSortedWith6 = CollectionsKt.sortedWith((List) objectMapper8.readValue(((NiceResponse) objNewStreamResponse$default).getText(), new TypeReference<List<? extends ChapterDto>>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$2
            }), new Comparator() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    Integer number = ((WoopReadProvider.ChapterDto) t).getNumber();
                    Integer numValueOf = Integer.valueOf(number != null ? number.intValue() : 0);
                    Integer number2 = ((WoopReadProvider.ChapterDto) t2).getNumber();
                    return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(number2 != null ? number2.intValue() : 0));
                }
            });
            arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith6, 10));
            while (r0.hasNext()) {
                slug = chapterDto.getSlug();
                if (slug == null) {
                    slug = "";
                }
                WoopReadProvider woopReadProvider13 = woopReadProvider6;
                title = chapterDto.getTitle();
                if (title == null) {
                    title = "Chapter";
                }
                arrayList5.add(MainAPIKt.newChapterData$default(woopReadProvider13, title, woopReadProvider6.getMainUrl() + str8 + str23 + str2 + slug, false, null, 12, null));
            }
            ArrayList arrayList11 = arrayList5;
            String str2115 = woopReadProvider6.getMainUrl() + str8 + str23;
            AnonymousClass2 anonymousClass7 = new AnonymousClass2(str18, str21, str22, list, releaseStatus3, null);
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.L$2 = null;
            anonymousClass1.L$3 = null;
            anonymousClass1.L$4 = null;
            anonymousClass1.L$5 = null;
            anonymousClass1.L$6 = null;
            anonymousClass1.L$7 = null;
            anonymousClass1.label = 4;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(woopReadProvider6, str19, str2115, arrayList11, false, anonymousClass7, anonymousClass1, 8, null);
            if (objNewStreamResponse$default == obj5) {
                return obj5;
            }
        } else if (i == 3) {
            String str31 = (String) anonymousClass1.L$7;
            ReleaseStatus releaseStatus4 = (ReleaseStatus) anonymousClass1.L$6;
            list = (List) anonymousClass1.L$5;
            String str32 = (String) anonymousClass1.L$4;
            String str33 = (String) anonymousClass1.L$3;
            String str34 = (String) anonymousClass1.L$2;
            str23 = (String) anonymousClass1.L$1;
            woopReadProvider6 = (WoopReadProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(objNewStreamResponse$default);
            str18 = str33;
            str2 = "/";
            str19 = str34;
            str8 = "/series/";
            str10 = "mapper";
            obj5 = coroutine_suspended;
            str21 = str31;
            releaseStatus3 = releaseStatus4;
            str22 = str32;
            ObjectMapper objectMapper9 = woopReadProvider6.mapper;
            Intrinsics.checkNotNullExpressionValue(objectMapper9, str10);
            List<ChapterDto> listSortedWith7 = CollectionsKt.sortedWith((List) objectMapper9.readValue(((NiceResponse) objNewStreamResponse$default).getText(), new TypeReference<List<? extends ChapterDto>>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$2
            }), new Comparator() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    Integer number = ((WoopReadProvider.ChapterDto) t).getNumber();
                    Integer numValueOf = Integer.valueOf(number != null ? number.intValue() : 0);
                    Integer number2 = ((WoopReadProvider.ChapterDto) t2).getNumber();
                    return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(number2 != null ? number2.intValue() : 0));
                }
            });
            arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith7, 10));
            while (r0.hasNext()) {
                slug = chapterDto.getSlug();
                if (slug == null) {
                    slug = "";
                }
                WoopReadProvider woopReadProvider14 = woopReadProvider6;
                title = chapterDto.getTitle();
                if (title == null) {
                    title = "Chapter";
                }
                arrayList5.add(MainAPIKt.newChapterData$default(woopReadProvider14, title, woopReadProvider6.getMainUrl() + str8 + str23 + str2 + slug, false, null, 12, null));
            }
            ArrayList arrayList12 = arrayList5;
            String str2116 = woopReadProvider6.getMainUrl() + str8 + str23;
            AnonymousClass2 anonymousClass8 = new AnonymousClass2(str18, str21, str22, list, releaseStatus3, null);
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.L$2 = null;
            anonymousClass1.L$3 = null;
            anonymousClass1.L$4 = null;
            anonymousClass1.L$5 = null;
            anonymousClass1.L$6 = null;
            anonymousClass1.L$7 = null;
            anonymousClass1.label = 4;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(woopReadProvider6, str19, str2116, arrayList12, false, anonymousClass8, anonymousClass1, 8, null);
            if (objNewStreamResponse$default == obj5) {
                return obj5;
            }
        } else {
            if (i != 4) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(objNewStreamResponse$default);
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WoopReadProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: WoopReadProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WoopReadProvider$load$2", f = "WoopReadProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ List<String> $genres;
        final /* synthetic */ String $poster;
        final /* synthetic */ ReleaseStatus $status;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, String str3, List<String> list, ReleaseStatus releaseStatus, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$poster = str;
            this.$synopsis = str2;
            this.$author = str3;
            this.$genres = list;
            this.$status = releaseStatus;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$poster, this.$synopsis, this.$author, this.$genres, this.$status, continuation);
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
            streamResponse.setPosterUrl(this.$poster);
            streamResponse.setSynopsis(this.$synopsis);
            streamResponse.setAuthor(this.$author);
            streamResponse.setTags(this.$genres);
            streamResponse.setStatus(this.$status);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C02231 c02231;
        if (continuation instanceof C02231) {
            c02231 = (C02231) continuation;
            if ((c02231.label & Integer.MIN_VALUE) != 0) {
                c02231.label -= Integer.MIN_VALUE;
            } else {
                c02231 = new C02231(continuation);
            }
        } else {
            c02231 = new C02231(continuation);
        }
        Object obj = c02231.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02231.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainAPIKt.getApp();
            Map<String, String> map = this.baseHeaders;
            c02231.label = 1;
            Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, c02231, 4092, null);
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
        Elements elementsSelect = document.select("[data-paragraph-index]");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        List listSortedWith = CollectionsKt.sortedWith(elementsSelect, new Comparator() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider$loadHtml$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                String strAttr = ((Element) t).attr("data-paragraph-index");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                Integer intOrNull = StringsKt.toIntOrNull(strAttr);
                Integer numValueOf = Integer.valueOf(intOrNull != null ? intOrNull.intValue() : 0);
                String strAttr2 = ((Element) t2).attr("data-paragraph-index");
                Intrinsics.checkNotNullExpressionValue(strAttr2, "attr(...)");
                Integer intOrNull2 = StringsKt.toIntOrNull(strAttr2);
                return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(intOrNull2 != null ? intOrNull2.intValue() : 0));
            }
        });
        if (!listSortedWith.isEmpty()) {
            return CollectionsKt.joinToString$default(listSortedWith, "", null, null, 0, null, new Function1<Element, CharSequence>() { // from class: com.lagradost.quicknovel.providers.WoopReadProvider.loadHtml.2
                @Override // kotlin.jvm.functions.Function1
                public final CharSequence invoke(Element element) {
                    return "<p>" + element.html() + "</p>";
                }
            }, 30, null);
        }
        Element elementSelectFirst = document.selectFirst("[id^=chapter-] .space-y-4");
        if (elementSelectFirst == null) {
            elementSelectFirst = document.selectFirst("[id^=chapter-]");
        }
        if (elementSelectFirst != null) {
            return elementSelectFirst.html();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WoopReadProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\u0002\u0010\u0007J\u0011\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\u000bJ,\u0010\u000f\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006HÆ\u0001¢\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0006HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\f\u001a\u0004\b\n\u0010\u000b¨\u0006\u0017"}, d2 = {"Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;", "", "novels", "", "Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;", "totalCount", "", "(Ljava/util/List;Ljava/lang/Integer;)V", "getNovels", "()Ljava/util/List;", "getTotalCount", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "component1", "component2", "copy", "(Ljava/util/List;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class ListResponse {
        private final List<NovelDto> novels;
        private final Integer totalCount;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ListResponse copy$default(ListResponse listResponse, List list, Integer num, int i, Object obj) {
            if ((i & 1) != 0) {
                list = listResponse.novels;
            }
            if ((i & 2) != 0) {
                num = listResponse.totalCount;
            }
            return listResponse.copy(list, num);
        }

        public final List<NovelDto> component1() {
            return this.novels;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Integer getTotalCount() {
            return this.totalCount;
        }

        public final ListResponse copy(List<NovelDto> novels, Integer totalCount) {
            return new ListResponse(novels, totalCount);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ListResponse)) {
                return false;
            }
            ListResponse listResponse = (ListResponse) other;
            return Intrinsics.areEqual(this.novels, listResponse.novels) && Intrinsics.areEqual(this.totalCount, listResponse.totalCount);
        }

        public int hashCode() {
            List<NovelDto> list = this.novels;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            Integer num = this.totalCount;
            return iHashCode + (num != null ? num.hashCode() : 0);
        }

        public String toString() {
            return "ListResponse(novels=" + this.novels + ", totalCount=" + this.totalCount + ")";
        }

        public ListResponse(List<NovelDto> list, Integer num) {
            this.novels = list;
            this.totalCount = num;
        }

        public final List<NovelDto> getNovels() {
            return this.novels;
        }

        public final Integer getTotalCount() {
            return this.totalCount;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WoopReadProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b \n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B\u007f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\u000e\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u0012\u000e\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u0012\b\u0010\f\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\r\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u000e\u001a\u0004\u0018\u00010\u000f¢\u0006\u0002\u0010\u0010J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010$\u001a\u0004\u0018\u00010\u000fHÆ\u0003¢\u0006\u0002\u0010 J\u000b\u0010%\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010&\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010'\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010*\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\nHÆ\u0003J\u0011\u0010+\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\nHÆ\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u009e\u0001\u0010-\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n2\u0010\b\u0002\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000fHÆ\u0001¢\u0006\u0002\u0010.J\u0013\u0010/\u001a\u0002002\b\u00101\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00102\u001a\u00020\u000fHÖ\u0001J\t\u00103\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0017\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00030\n8F¢\u0006\u0006\u001a\u0004\b\u0015\u0010\u0016R\u0019\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0016R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0012R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0012R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0012R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0012R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0012R\u0019\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0016R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0012R\u0015\u0010\u000e\u001a\u0004\u0018\u00010\u000f¢\u0006\n\n\u0002\u0010!\u001a\u0004\b\u001f\u0010 ¨\u00064"}, d2 = {"Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;", "", "id", "", "slug", "title", "cover", "rating", "author", "genres", "", "tags", NotificationCompat.CATEGORY_STATUS, "language", "views", "", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V", "getAuthor", "()Ljava/lang/String;", "getCover", "displayGenres", "getDisplayGenres", "()Ljava/util/List;", "getGenres", "getId", "getLanguage", "getRating", "getSlug", "getStatus", "getTags", "getTitle", "getViews", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "component1", "component10", "component11", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class NovelDto {
        private final String author;
        private final String cover;
        private final List<String> genres;
        private final String id;
        private final String language;
        private final String rating;
        private final String slug;
        private final String status;
        private final List<String> tags;
        private final String title;
        private final Integer views;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final String getLanguage() {
            return this.language;
        }

        /* JADX INFO: renamed from: component11, reason: from getter */
        public final Integer getViews() {
            return this.views;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getCover() {
            return this.cover;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getRating() {
            return this.rating;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getAuthor() {
            return this.author;
        }

        public final List<String> component7() {
            return this.genres;
        }

        public final List<String> component8() {
            return this.tags;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final String getStatus() {
            return this.status;
        }

        public final NovelDto copy(String id, String slug, String title, String cover, String rating, String author, List<String> genres, List<String> tags, String status, String language, Integer views) {
            return new NovelDto(id, slug, title, cover, rating, author, genres, tags, status, language, views);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NovelDto)) {
                return false;
            }
            NovelDto novelDto = (NovelDto) other;
            return Intrinsics.areEqual(this.id, novelDto.id) && Intrinsics.areEqual(this.slug, novelDto.slug) && Intrinsics.areEqual(this.title, novelDto.title) && Intrinsics.areEqual(this.cover, novelDto.cover) && Intrinsics.areEqual(this.rating, novelDto.rating) && Intrinsics.areEqual(this.author, novelDto.author) && Intrinsics.areEqual(this.genres, novelDto.genres) && Intrinsics.areEqual(this.tags, novelDto.tags) && Intrinsics.areEqual(this.status, novelDto.status) && Intrinsics.areEqual(this.language, novelDto.language) && Intrinsics.areEqual(this.views, novelDto.views);
        }

        public int hashCode() {
            String str = this.id;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.slug;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.title;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.cover;
            int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.rating;
            int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.author;
            int iHashCode6 = (iHashCode5 + (str6 == null ? 0 : str6.hashCode())) * 31;
            List<String> list = this.genres;
            int iHashCode7 = (iHashCode6 + (list == null ? 0 : list.hashCode())) * 31;
            List<String> list2 = this.tags;
            int iHashCode8 = (iHashCode7 + (list2 == null ? 0 : list2.hashCode())) * 31;
            String str7 = this.status;
            int iHashCode9 = (iHashCode8 + (str7 == null ? 0 : str7.hashCode())) * 31;
            String str8 = this.language;
            int iHashCode10 = (iHashCode9 + (str8 == null ? 0 : str8.hashCode())) * 31;
            Integer num = this.views;
            return iHashCode10 + (num != null ? num.hashCode() : 0);
        }

        public String toString() {
            return "NovelDto(id=" + this.id + ", slug=" + this.slug + ", title=" + this.title + ", cover=" + this.cover + ", rating=" + this.rating + ", author=" + this.author + ", genres=" + this.genres + ", tags=" + this.tags + ", status=" + this.status + ", language=" + this.language + ", views=" + this.views + ")";
        }

        public NovelDto(String str, String str2, String str3, String str4, String str5, String str6, List<String> list, List<String> list2, String str7, String str8, Integer num) {
            this.id = str;
            this.slug = str2;
            this.title = str3;
            this.cover = str4;
            this.rating = str5;
            this.author = str6;
            this.genres = list;
            this.tags = list2;
            this.status = str7;
            this.language = str8;
            this.views = num;
        }

        public final String getId() {
            return this.id;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getCover() {
            return this.cover;
        }

        public final String getRating() {
            return this.rating;
        }

        public final String getAuthor() {
            return this.author;
        }

        public final List<String> getGenres() {
            return this.genres;
        }

        public final List<String> getTags() {
            return this.tags;
        }

        public final String getStatus() {
            return this.status;
        }

        public final String getLanguage() {
            return this.language;
        }

        public final Integer getViews() {
            return this.views;
        }

        public final List<String> getDisplayGenres() {
            List<String> listEmptyList = this.genres;
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            List<String> list = listEmptyList;
            List<String> listEmptyList2 = this.tags;
            if (listEmptyList2 == null) {
                listEmptyList2 = CollectionsKt.emptyList();
            }
            return CollectionsKt.distinct(CollectionsKt.plus((Collection) list, (Iterable) listEmptyList2));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WoopReadProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B/\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\bJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\nJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J>\u0010\u0014\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u0006HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\u000b\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\r¨\u0006\u001b"}, d2 = {"Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;", "", "slug", "", "title", "number", "", "publishDate", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V", "getNumber", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getPublishDate", "()Ljava/lang/String;", "getSlug", "getTitle", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class ChapterDto {
        private final Integer number;
        private final String publishDate;
        private final String slug;
        private final String title;

        public static /* synthetic */ ChapterDto copy$default(ChapterDto chapterDto, String str, String str2, Integer num, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = chapterDto.slug;
            }
            if ((i & 2) != 0) {
                str2 = chapterDto.title;
            }
            if ((i & 4) != 0) {
                num = chapterDto.number;
            }
            if ((i & 8) != 0) {
                str3 = chapterDto.publishDate;
            }
            return chapterDto.copy(str, str2, num, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Integer getNumber() {
            return this.number;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getPublishDate() {
            return this.publishDate;
        }

        public final ChapterDto copy(String slug, String title, Integer number, @JsonProperty("publishDate") String publishDate) {
            return new ChapterDto(slug, title, number, publishDate);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ChapterDto)) {
                return false;
            }
            ChapterDto chapterDto = (ChapterDto) other;
            return Intrinsics.areEqual(this.slug, chapterDto.slug) && Intrinsics.areEqual(this.title, chapterDto.title) && Intrinsics.areEqual(this.number, chapterDto.number) && Intrinsics.areEqual(this.publishDate, chapterDto.publishDate);
        }

        public int hashCode() {
            String str = this.slug;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.title;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            Integer num = this.number;
            int iHashCode3 = (iHashCode2 + (num == null ? 0 : num.hashCode())) * 31;
            String str3 = this.publishDate;
            return iHashCode3 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "ChapterDto(slug=" + this.slug + ", title=" + this.title + ", number=" + this.number + ", publishDate=" + this.publishDate + ")";
        }

        public ChapterDto(String str, String str2, Integer num, @JsonProperty("publishDate") String str3) {
            this.slug = str;
            this.title = str2;
            this.number = num;
            this.publishDate = str3;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getTitle() {
            return this.title;
        }

        public final Integer getNumber() {
            return this.number;
        }

        public final String getPublishDate() {
            return this.publishDate;
        }
    }
}
