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
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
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

/* JADX INFO: compiled from: NovelArchiveProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\t\u0018\u00002\u00020\u0001:\u000789:;<=>B\u0005¢\u0006\u0002\u0010\u0002J\u0014\u0010&\u001a\u0004\u0018\u00010\u00052\b\u0010'\u001a\u0004\u0018\u00010\u0005H\u0002J\u0018\u0010(\u001a\b\u0012\u0004\u0012\u00020\u00050\u00162\b\u0010)\u001a\u0004\u0018\u00010\u0005H\u0002J\u0018\u0010*\u001a\u0004\u0018\u00010+2\u0006\u0010'\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010,J\u0018\u0010-\u001a\u0004\u0018\u00010\u00052\u0006\u0010'\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010,J4\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020\r2\b\u00101\u001a\u0004\u0018\u00010\u00052\b\u00102\u001a\u0004\u0018\u00010\u00052\b\u00103\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u00104J\u001c\u00105\u001a\b\u0012\u0004\u0012\u0002060\u00162\u0006\u00107\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010,R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\u00020\tX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0018\u0010\f\u001a\u0004\u0018\u00010\rX\u0096\u0004¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u000e\u0010\u000fR\u0014\u0010\u0011\u001a\u00020\tX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000bR\u0014\u0010\u0013\u001a\u00020\rX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000fR&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0014\u0010\u001a\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0016\u0010\u001d\u001a\n \u001f*\u0004\u0018\u00010\u001e0\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010 \u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u001cR&\u0010\"\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\u0019R&\u0010$\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\u0019¨\u0006?"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "GENRE_DENYLIST", "", "", "baseHeaders", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "iconFullScreen", "getIconFullScreen", "iconId", "getIconId", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "name", "getName", "orderBys", "getOrderBys", "tags", "getTags", "absoluteCover", "url", "cleanGenres", "genres", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "ChapterContentDto", "ChapterContentResponse", "NovelDetailDto", "NovelDetailResponse", "NovelDto", "NovelListResponse", "Pagination", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NovelArchiveProvider extends MainAPI {
    private final Set<String> GENRE_DENYLIST;
    private final Integer iconBackgroundId;
    private final List<Pair<String, String>> mainCategories;
    private final List<Pair<String, String>> orderBys;
    private final List<Pair<String, String>> tags;
    private final String name = "Novel Archive";
    private final String mainUrl = "https://novelarchive.cc";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.novelarchiveicon;
    private final boolean iconFullScreen = true;
    private final Map<String, String> baseHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"), TuplesKt.to("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8"), TuplesKt.to("Accept-Language", "en-US,en;q=0.9"));
    private final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelArchiveProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelArchiveProvider", f = "NovelArchiveProvider.kt", i = {0, 0}, l = {133, 155}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return NovelArchiveProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelArchiveProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelArchiveProvider", f = "NovelArchiveProvider.kt", i = {0}, l = {171}, m = "loadHtml", n = {"this"}, s = {"L$0"})
    static final class C01281 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01281(Continuation<? super C01281> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelArchiveProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelArchiveProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelArchiveProvider", f = "NovelArchiveProvider.kt", i = {0, 0}, l = {115}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01291 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01291(Continuation<? super C01291> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelArchiveProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelArchiveProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelArchiveProvider", f = "NovelArchiveProvider.kt", i = {0}, l = {72}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01301 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01301(Continuation<? super C01301> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelArchiveProvider.this.search(null, this);
        }
    }

    public NovelArchiveProvider() {
        List listListOf = CollectionsKt.listOf(TuplesKt.to("All", ""));
        List<String> listListOf2 = CollectionsKt.listOf((Object[]) new String[]{"Action", "Adventure", "Comedy", "Drama", "Ecchi", "Fantasy", "Gender Bender", "Harem", "Historical", "Horror", "Josei", "Martial Arts", "Mature", "Mecha", "Mystery", "Psychological", "Romance", "School Life", "Sci-fi", "Seinen", "Shoujo", "Shounen", "Slice of Life", "Sports", "Supernatural", "Tragedy", "Video Games", "Xianxia", "Xuanhuan"});
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listListOf2, 10));
        for (String str : listListOf2) {
            arrayList.add(TuplesKt.to(str, str));
        }
        this.tags = CollectionsKt.plus((Collection) listListOf, (Iterable) arrayList);
        this.orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Recent", "recent"), TuplesKt.to("Popular", "popular"), TuplesKt.to("Rating", "rating"), TuplesKt.to("Views", "views")});
        this.mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Ongoing", "ongoing"), TuplesKt.to("Completed", "completed")});
        this.GENRE_DENYLIST = SetsKt.setOf((Object[]) new String[]{"browse", "latest novels", "completed novels", "ongoing novels", "all novels"});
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

    /* JADX INFO: Access modifiers changed from: private */
    public final String absoluteCover(String url) {
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return null;
        }
        if (StringsKt.startsWith$default(url, "http", false, 2, (Object) null)) {
            return url;
        }
        return getMainUrl() + url;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<String> cleanGenres(String genres) {
        ArrayList arrayList;
        List listSplit$default;
        if (genres == null || (listSplit$default = StringsKt.split$default((CharSequence) genres, new String[]{","}, false, 0, 6, (Object) null)) == null) {
            arrayList = null;
        } else {
            List list = listSplit$default;
            ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator it = list.iterator();
            while (it.hasNext()) {
                arrayList2.add(StringsKt.trim((CharSequence) it.next()).toString());
            }
            ArrayList arrayList3 = new ArrayList();
            for (Object obj : arrayList2) {
                String str = (String) obj;
                if (str.length() > 0) {
                    Set<String> set = this.GENRE_DENYLIST;
                    String lowerCase = str.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (!set.contains(lowerCase)) {
                        arrayList3.add(obj);
                    }
                }
            }
            HashSet hashSet = new HashSet();
            ArrayList arrayList4 = new ArrayList();
            for (Object obj2 : arrayList3) {
                String lowerCase2 = ((String) obj2).toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                if (hashSet.add(lowerCase2)) {
                    arrayList4.add(obj2);
                }
            }
            arrayList = arrayList4;
        }
        return arrayList == null ? CollectionsKt.emptyList() : arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01301 c01301;
        final NovelArchiveProvider novelArchiveProvider;
        String id;
        if (continuation instanceof C01301) {
            c01301 = (C01301) continuation;
            if ((c01301.label & Integer.MIN_VALUE) != 0) {
                c01301.label -= Integer.MIN_VALUE;
            } else {
                c01301 = new C01301(continuation);
            }
        } else {
            c01301 = new C01301(continuation);
        }
        Object obj = c01301.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01301.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String strEncode = URLEncoder.encode(str, "UTF-8");
            Intrinsics.checkNotNullExpressionValue(strEncode, "encode(...)");
            String str2 = getMainUrl() + "/api/novels?page=1&per_page=24&sort=recent&search=" + StringsKt.replace$default(strEncode, "+", "%20", false, 4, (Object) null);
            Requests app = MainAPIKt.getApp();
            Map<String, String> map = this.baseHeaders;
            c01301.L$0 = this;
            c01301.label = 1;
            obj = Requests.get$default(app, str2, map, null, null, null, false, 0, null, 0L, null, false, null, c01301, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelArchiveProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelArchiveProvider = (NovelArchiveProvider) c01301.L$0;
            ResultKt.throwOnFailure(obj);
        }
        NiceResponse niceResponse = (NiceResponse) obj;
        try {
            ObjectMapper mapper = novelArchiveProvider.mapper;
            Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
            List<NovelDto> novels = ((NovelListResponse) mapper.readValue(niceResponse.getText(), new TypeReference<NovelListResponse>() { // from class: com.lagradost.quicknovel.providers.NovelArchiveProvider$search$$inlined$readValue$1
            })).getNovels();
            if (novels == null) {
                novels = CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (final NovelDto novelDto : novels) {
                String title = novelDto.getTitle();
                SearchResponse searchResponseNewSearchResponse$default = null;
                if (title != null && (id = novelDto.getId()) != null) {
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelArchiveProvider, title, novelArchiveProvider.getMainUrl() + "/novel/" + id, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelArchiveProvider$search$2$1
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
                            newSearchResponse.setPosterUrl(this.this$0.absoluteCover(novelDto.getCoverUrl()));
                        }
                    }, 4, null);
                }
                if (searchResponseNewSearchResponse$default != null) {
                    arrayList.add(searchResponseNewSearchResponse$default);
                }
            }
            return arrayList;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Exception {
        C01291 c01291;
        HttpUrl.Builder builderNewBuilder;
        String string;
        final NovelArchiveProvider novelArchiveProvider;
        int iHashCode;
        int iHashCode2;
        int iHashCode3;
        String id;
        String str4 = str;
        String str5 = str2;
        String str6 = str3;
        if (continuation instanceof C01291) {
            c01291 = (C01291) continuation;
            if ((c01291.label & Integer.MIN_VALUE) != 0) {
                c01291.label -= Integer.MIN_VALUE;
            } else {
                c01291 = new C01291(continuation);
            }
        } else {
            c01291 = new C01291(continuation);
        }
        Object obj = c01291.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01291.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (str4 == null || ((iHashCode3 = str.hashCode()) == 0 ? str4.equals("") : iHashCode3 == 65921 ? str4.equals("All") : iHashCode3 == 3387192 ? str4.equals("none") : !(iHashCode3 != 3392903 || !str4.equals("null")))) {
                str4 = null;
            }
            if (str5 == null || ((iHashCode2 = str2.hashCode()) == 0 ? str5.equals("") : iHashCode2 == 3387192 ? str5.equals("none") : !(iHashCode2 != 3392903 || !str5.equals("null")))) {
                str5 = "recent";
            }
            if (str6 == null || ((iHashCode = str3.hashCode()) == 0 ? str6.equals("") : iHashCode == 65921 ? str6.equals("All") : iHashCode == 3387192 ? str6.equals("none") : !(iHashCode != 3392903 || !str6.equals("null")))) {
                str6 = null;
            }
            HttpUrl httpUrl = HttpUrl.INSTANCE.parse(getMainUrl() + "/api/novels");
            if (httpUrl == null || (builderNewBuilder = httpUrl.newBuilder()) == null) {
                throw new Exception("Invalid URL");
            }
            builderNewBuilder.addQueryParameter("page", String.valueOf(i));
            builderNewBuilder.addQueryParameter("per_page", "24");
            builderNewBuilder.addQueryParameter("sort", str5);
            if (str4 != null) {
                builderNewBuilder.addQueryParameter(NotificationCompat.CATEGORY_STATUS, str4);
            }
            if (str6 != null) {
                builderNewBuilder.addQueryParameter("genres_include", str6);
            }
            string = builderNewBuilder.build().toString();
            Requests app = MainAPIKt.getApp();
            Map<String, String> map = this.baseHeaders;
            c01291.L$0 = this;
            c01291.L$1 = string;
            c01291.label = 1;
            Object obj2 = Requests.get$default(app, string, map, null, null, null, false, 0, null, 0L, null, false, null, c01291, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            novelArchiveProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            string = (String) c01291.L$1;
            novelArchiveProvider = (NovelArchiveProvider) c01291.L$0;
            ResultKt.throwOnFailure(obj);
        }
        ObjectMapper mapper = novelArchiveProvider.mapper;
        Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
        List<NovelDto> novels = ((NovelListResponse) mapper.readValue(((NiceResponse) obj).getText(), new TypeReference<NovelListResponse>() { // from class: com.lagradost.quicknovel.providers.NovelArchiveProvider$loadMainPage$$inlined$readValue$1
        })).getNovels();
        if (novels == null) {
            novels = CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        for (final NovelDto novelDto : novels) {
            String title = novelDto.getTitle();
            SearchResponse searchResponseNewSearchResponse$default = (title == null || (id = novelDto.getId()) == null) ? null : MainAPIKt.newSearchResponse$default(novelArchiveProvider, title, novelArchiveProvider.getMainUrl() + "/novel/" + id, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelArchiveProvider$loadMainPage$list$1$1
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
                    newSearchResponse.setPosterUrl(this.this$0.absoluteCover(novelDto.getCoverUrl()));
                }
            }, 4, null);
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(string, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:55:0x019e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:56:0x019f A[PHI: r2
      0x019f: PHI (r2v14 java.lang.Object) = (r2v12 java.lang.Object), (r2v1 java.lang.Object) binds: [B:54:0x019c, B:12:0x0032] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        Object obj2;
        String str2;
        NovelArchiveProvider novelArchiveProvider;
        String title;
        String id;
        List listEmptyList;
        boolean z;
        ReleaseStatus releaseStatus;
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
                NovelArchiveProvider novelArchiveProvider2 = (NovelArchiveProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str3;
                novelArchiveProvider = novelArchiveProvider2;
                obj = objNewStreamResponse$default;
                obj2 = coroutine_suspended;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
            return objNewStreamResponse$default;
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        String str4 = getMainUrl() + "/api/novels/" + StringsKt.removeSuffix(StringsKt.substringBefore$default(StringsKt.substringAfter$default(str, "/novel/", (String) null, 2, (Object) null), "?", (String) null, 2, (Object) null), (CharSequence) "/");
        Requests app = MainAPIKt.getApp();
        Map<String, String> map = this.baseHeaders;
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        obj = Requests.get$default(app, str4, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        str2 = str;
        novelArchiveProvider = this;
        ObjectMapper mapper = novelArchiveProvider.mapper;
        Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
        NovelDetailDto novel = ((NovelDetailResponse) mapper.readValue(((NiceResponse) obj).getText(), new TypeReference<NovelDetailResponse>() { // from class: com.lagradost.quicknovel.providers.NovelArchiveProvider$load$$inlined$readValue$1
        })).getNovel();
        if (novel == null || (title = novel.getTitle()) == null || (id = novel.getId()) == null) {
            return null;
        }
        List<String> chapterNames = novel.getChapterNames();
        if (chapterNames == null) {
            listEmptyList = CollectionsKt.emptyList();
        } else {
            List<String> list = chapterNames;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            int i2 = 0;
            for (Object obj3 : list) {
                int i3 = i2 + 1;
                if (i2 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                arrayList.add(MainAPIKt.newChapterData$default(novelArchiveProvider, (String) obj3, novelArchiveProvider.getMainUrl() + "/novel/" + id + "/chapters/" + i3, false, null, 12, null));
                i2 = i3;
            }
            listEmptyList = arrayList;
        }
        String releaseStatus2 = novel.getReleaseStatus();
        if (releaseStatus2 != null) {
            z = true;
            if (StringsKt.contains((CharSequence) releaseStatus2, (CharSequence) "complete", true)) {
                releaseStatus = ReleaseStatus.Completed;
            }
            NovelArchiveProvider novelArchiveProvider3 = novelArchiveProvider;
            AnonymousClass2 anonymousClass2 = novelArchiveProvider.new AnonymousClass2(novel, releaseStatus, null);
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.label = 2;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelArchiveProvider3, title, str2, listEmptyList, false, anonymousClass2, anonymousClass1, 8, null);
            if (objNewStreamResponse$default == obj2) {
                return obj2;
            }
            return objNewStreamResponse$default;
        }
        z = true;
        String ongoing = novel.getOngoing();
        releaseStatus = (ongoing == null || StringsKt.equals(ongoing, "ongoing", z) == z) ? ReleaseStatus.Ongoing : ReleaseStatus.Ongoing;
        NovelArchiveProvider novelArchiveProvider4 = novelArchiveProvider;
        AnonymousClass2 anonymousClass3 = novelArchiveProvider.new AnonymousClass2(novel, releaseStatus, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelArchiveProvider4, title, str2, listEmptyList, false, anonymousClass3, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj2) {
            return obj2;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelArchiveProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelArchiveProvider$load$2", f = "NovelArchiveProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ NovelDetailDto $dto;
        final /* synthetic */ ReleaseStatus $status;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(NovelDetailDto novelDetailDto, ReleaseStatus releaseStatus, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$dto = novelDetailDto;
            this.$status = releaseStatus;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = NovelArchiveProvider.this.new AnonymousClass2(this.$dto, this.$status, continuation);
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
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                StreamResponse streamResponse = (StreamResponse) this.L$0;
                streamResponse.setPosterUrl(NovelArchiveProvider.this.absoluteCover(this.$dto.getCoverUrl()));
                String description = this.$dto.getDescription();
                streamResponse.setSynopsis(description != null ? StringsKt.trim((CharSequence) description).toString() : null);
                streamResponse.setAuthor(this.$dto.getAuthor());
                streamResponse.setTags(NovelArchiveProvider.this.cleanGenres(this.$dto.getGenres()));
                streamResponse.setStatus(this.$status);
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01281 c01281;
        NovelArchiveProvider novelArchiveProvider;
        String content;
        if (continuation instanceof C01281) {
            c01281 = (C01281) continuation;
            if ((c01281.label & Integer.MIN_VALUE) != 0) {
                c01281.label -= Integer.MIN_VALUE;
            } else {
                c01281 = new C01281(continuation);
            }
        } else {
            c01281 = new C01281(continuation);
        }
        Object obj = c01281.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01281.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.substringAfter$default(str, "/novel/", (String) null, 2, (Object) null), new String[]{"/chapters/"}, false, 0, 6, (Object) null);
            if (listSplit$default.size() < 2) {
                return null;
            }
            String str2 = getMainUrl() + "/api/novels/" + ((String) listSplit$default.get(0)) + "/chapters/" + StringsKt.removeSuffix(StringsKt.substringBefore$default((String) listSplit$default.get(1), "?", (String) null, 2, (Object) null), (CharSequence) "/");
            Requests app = MainAPIKt.getApp();
            Map<String, String> map = this.baseHeaders;
            c01281.L$0 = this;
            c01281.label = 1;
            Object obj2 = Requests.get$default(app, str2, map, null, null, null, false, 0, null, 0L, null, false, null, c01281, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            novelArchiveProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelArchiveProvider = (NovelArchiveProvider) c01281.L$0;
            ResultKt.throwOnFailure(obj);
        }
        ObjectMapper mapper = novelArchiveProvider.mapper;
        Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
        ChapterContentDto chapter = ((ChapterContentResponse) mapper.readValue(((NiceResponse) obj).getText(), new TypeReference<ChapterContentResponse>() { // from class: com.lagradost.quicknovel.providers.NovelArchiveProvider$loadHtml$$inlined$readValue$1
        })).getChapter();
        if (chapter == null || (content = chapter.getContent()) == null) {
            return 0;
        }
        List listSplit$default2 = StringsKt.split$default((CharSequence) content, new String[]{"\n"}, false, 0, 6, (Object) null);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default2, 10));
        Iterator it = listSplit$default2.iterator();
        while (it.hasNext()) {
            arrayList.add(StringsKt.trim((CharSequence) it.next()).toString());
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj3 : arrayList) {
            if (((String) obj3).length() > 0) {
                arrayList2.add(obj3);
            }
        }
        return CollectionsKt.joinToString$default(arrayList2, "", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.NovelArchiveProvider.loadHtml.4
            @Override // kotlin.jvm.functions.Function1
            public final CharSequence invoke(String it2) {
                Intrinsics.checkNotNullParameter(it2, "it");
                return "<p>" + it2 + "</p>";
            }
        }, 30, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\u0002\u0010\u0007J\u0011\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0006HÆ\u0003J'\u0010\u000e\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;", "", "novels", "", "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;", "pagination", "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;", "(Ljava/util/List;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;)V", "getNovels", "()Ljava/util/List;", "getPagination", "()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class NovelListResponse {
        private final List<NovelDto> novels;
        private final Pagination pagination;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ NovelListResponse copy$default(NovelListResponse novelListResponse, List list, Pagination pagination, int i, Object obj) {
            if ((i & 1) != 0) {
                list = novelListResponse.novels;
            }
            if ((i & 2) != 0) {
                pagination = novelListResponse.pagination;
            }
            return novelListResponse.copy(list, pagination);
        }

        public final List<NovelDto> component1() {
            return this.novels;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Pagination getPagination() {
            return this.pagination;
        }

        public final NovelListResponse copy(List<NovelDto> novels, Pagination pagination) {
            return new NovelListResponse(novels, pagination);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NovelListResponse)) {
                return false;
            }
            NovelListResponse novelListResponse = (NovelListResponse) other;
            return Intrinsics.areEqual(this.novels, novelListResponse.novels) && Intrinsics.areEqual(this.pagination, novelListResponse.pagination);
        }

        public int hashCode() {
            List<NovelDto> list = this.novels;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            Pagination pagination = this.pagination;
            return iHashCode + (pagination != null ? pagination.hashCode() : 0);
        }

        public String toString() {
            return "NovelListResponse(novels=" + this.novels + ", pagination=" + this.pagination + ")";
        }

        public NovelListResponse(List<NovelDto> list, Pagination pagination) {
            this.novels = list;
            this.pagination = pagination;
        }

        public final List<NovelDto> getNovels() {
            return this.novels;
        }

        public final Pagination getPagination() {
            return this.pagination;
        }
    }

    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u0010\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u0006J\u001a\u0010\t\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\nJ\u0013\u0010\u000b\u001a\u00020\u00032\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\u0007\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;", "", "hasNext", "", "(Ljava/lang/Boolean;)V", "getHasNext", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "component1", "copy", "(Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class Pagination {
        private final Boolean hasNext;

        public static /* synthetic */ Pagination copy$default(Pagination pagination, Boolean bool, int i, Object obj) {
            if ((i & 1) != 0) {
                bool = pagination.hasNext;
            }
            return pagination.copy(bool);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Boolean getHasNext() {
            return this.hasNext;
        }

        public final Pagination copy(@JsonProperty("has_next") Boolean hasNext) {
            return new Pagination(hasNext);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof Pagination) && Intrinsics.areEqual(this.hasNext, ((Pagination) other).hasNext);
        }

        public int hashCode() {
            Boolean bool = this.hasNext;
            if (bool == null) {
                return 0;
            }
            return bool.hashCode();
        }

        public String toString() {
            return "Pagination(hasNext=" + this.hasNext + ")";
        }

        public Pagination(@JsonProperty("has_next") Boolean bool) {
            this.hasNext = bool;
        }

        public final Boolean getHasNext() {
            return this.hasNext;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0015\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001BC\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\tJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003JQ\u0010\u0017\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000bR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000b¨\u0006\u001e"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;", "", "id", "", "title", "author", "genres", "coverUrl", "description", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getAuthor", "()Ljava/lang/String;", "getCoverUrl", "getDescription", "getGenres", "getId", "getTitle", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class NovelDto {
        private final String author;
        private final String coverUrl;
        private final String description;
        private final String genres;
        private final String id;
        private final String title;

        public static /* synthetic */ NovelDto copy$default(NovelDto novelDto, String str, String str2, String str3, String str4, String str5, String str6, int i, Object obj) {
            if ((i & 1) != 0) {
                str = novelDto.id;
            }
            if ((i & 2) != 0) {
                str2 = novelDto.title;
            }
            String str7 = str2;
            if ((i & 4) != 0) {
                str3 = novelDto.author;
            }
            String str8 = str3;
            if ((i & 8) != 0) {
                str4 = novelDto.genres;
            }
            String str9 = str4;
            if ((i & 16) != 0) {
                str5 = novelDto.coverUrl;
            }
            String str10 = str5;
            if ((i & 32) != 0) {
                str6 = novelDto.description;
            }
            return novelDto.copy(str, str7, str8, str9, str10, str6);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getAuthor() {
            return this.author;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getGenres() {
            return this.genres;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getCoverUrl() {
            return this.coverUrl;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        public final NovelDto copy(String id, String title, String author, String genres, @JsonProperty("cover_url") String coverUrl, String description) {
            return new NovelDto(id, title, author, genres, coverUrl, description);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NovelDto)) {
                return false;
            }
            NovelDto novelDto = (NovelDto) other;
            return Intrinsics.areEqual(this.id, novelDto.id) && Intrinsics.areEqual(this.title, novelDto.title) && Intrinsics.areEqual(this.author, novelDto.author) && Intrinsics.areEqual(this.genres, novelDto.genres) && Intrinsics.areEqual(this.coverUrl, novelDto.coverUrl) && Intrinsics.areEqual(this.description, novelDto.description);
        }

        public int hashCode() {
            String str = this.id;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.title;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.author;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.genres;
            int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.coverUrl;
            int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.description;
            return iHashCode5 + (str6 != null ? str6.hashCode() : 0);
        }

        public String toString() {
            return "NovelDto(id=" + this.id + ", title=" + this.title + ", author=" + this.author + ", genres=" + this.genres + ", coverUrl=" + this.coverUrl + ", description=" + this.description + ")";
        }

        public NovelDto(String str, String str2, String str3, String str4, @JsonProperty("cover_url") String str5, String str6) {
            this.id = str;
            this.title = str2;
            this.author = str3;
            this.genres = str4;
            this.coverUrl = str5;
            this.description = str6;
        }

        public final String getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getAuthor() {
            return this.author;
        }

        public final String getGenres() {
            return this.genres;
        }

        public final String getCoverUrl() {
            return this.coverUrl;
        }

        public final String getDescription() {
            return this.description;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;", "", "novel", "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;", "(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;)V", "getNovel", "()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class NovelDetailResponse {
        private final NovelDetailDto novel;

        public static /* synthetic */ NovelDetailResponse copy$default(NovelDetailResponse novelDetailResponse, NovelDetailDto novelDetailDto, int i, Object obj) {
            if ((i & 1) != 0) {
                novelDetailDto = novelDetailResponse.novel;
            }
            return novelDetailResponse.copy(novelDetailDto);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final NovelDetailDto getNovel() {
            return this.novel;
        }

        public final NovelDetailResponse copy(NovelDetailDto novel) {
            return new NovelDetailResponse(novel);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof NovelDetailResponse) && Intrinsics.areEqual(this.novel, ((NovelDetailResponse) other).novel);
        }

        public int hashCode() {
            NovelDetailDto novelDetailDto = this.novel;
            if (novelDetailDto == null) {
                return 0;
            }
            return novelDetailDto.hashCode();
        }

        public String toString() {
            return "NovelDetailResponse(novel=" + this.novel + ")";
        }

        public NovelDetailResponse(NovelDetailDto novelDetailDto) {
            this.novel = novelDetailDto;
        }

        public final NovelDetailDto getNovel() {
            return this.novel;
        }
    }

    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\b\n\u0002\b&\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B\u0097\u0001\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0001\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u0012\n\b\u0001\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\f\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\n\b\u0001\u0010\u000f\u001a\u0004\u0018\u00010\u0010\u0012\n\b\u0001\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0012\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0013J\u000b\u0010'\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010(\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010\u001eJ\u0010\u0010)\u001a\u0004\u0018\u00010\u0010HÆ\u0003¢\u0006\u0002\u0010!J\u000b\u0010*\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010+\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010-\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010.\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010/\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00100\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u00101\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\nHÆ\u0003J\u000b\u00102\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00103\u001a\u0004\u0018\u00010\u0003HÆ\u0003J°\u0001\u00104\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\u0010\b\u0003\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n2\n\b\u0003\u0010\u000b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e2\n\b\u0003\u0010\u000f\u001a\u0004\u0018\u00010\u00102\n\b\u0003\u0010\u0011\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u00105J\u0013\u00106\u001a\u0002072\b\u00108\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00109\u001a\u00020\u0010HÖ\u0001J\t\u0010:\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0019\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0015R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0015R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0015R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0015R\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0015R\u0015\u0010\r\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010\u001f\u001a\u0004\b\u001d\u0010\u001eR\u0015\u0010\u000f\u001a\u0004\u0018\u00010\u0010¢\u0006\n\n\u0002\u0010\"\u001a\u0004\b \u0010!R\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\u0015R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b$\u0010\u0015R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\u0015R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b&\u0010\u0015¨\u0006;"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;", "", "id", "", "title", "author", "genres", "coverUrl", "description", "chapterNames", "", "totalChapters", "views", "rating", "", "ratingCount", "", "releaseStatus", "ongoing", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V", "getAuthor", "()Ljava/lang/String;", "getChapterNames", "()Ljava/util/List;", "getCoverUrl", "getDescription", "getGenres", "getId", "getOngoing", "getRating", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getRatingCount", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getReleaseStatus", "getTitle", "getTotalChapters", "getViews", "component1", "component10", "component11", "component12", "component13", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class NovelDetailDto {
        private final String author;
        private final List<String> chapterNames;
        private final String coverUrl;
        private final String description;
        private final String genres;
        private final String id;
        private final String ongoing;
        private final Double rating;
        private final Integer ratingCount;
        private final String releaseStatus;
        private final String title;
        private final String totalChapters;
        private final String views;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final Double getRating() {
            return this.rating;
        }

        /* JADX INFO: renamed from: component11, reason: from getter */
        public final Integer getRatingCount() {
            return this.ratingCount;
        }

        /* JADX INFO: renamed from: component12, reason: from getter */
        public final String getReleaseStatus() {
            return this.releaseStatus;
        }

        /* JADX INFO: renamed from: component13, reason: from getter */
        public final String getOngoing() {
            return this.ongoing;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getAuthor() {
            return this.author;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getGenres() {
            return this.genres;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getCoverUrl() {
            return this.coverUrl;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        public final List<String> component7() {
            return this.chapterNames;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getTotalChapters() {
            return this.totalChapters;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final String getViews() {
            return this.views;
        }

        public final NovelDetailDto copy(String id, String title, String author, String genres, @JsonProperty("cover_url") String coverUrl, String description, @JsonProperty("chapter_names") List<String> chapterNames, @JsonProperty("total_chapters") String totalChapters, String views, Double rating, @JsonProperty("rating_count") Integer ratingCount, @JsonProperty("release_status") String releaseStatus, String ongoing) {
            return new NovelDetailDto(id, title, author, genres, coverUrl, description, chapterNames, totalChapters, views, rating, ratingCount, releaseStatus, ongoing);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NovelDetailDto)) {
                return false;
            }
            NovelDetailDto novelDetailDto = (NovelDetailDto) other;
            return Intrinsics.areEqual(this.id, novelDetailDto.id) && Intrinsics.areEqual(this.title, novelDetailDto.title) && Intrinsics.areEqual(this.author, novelDetailDto.author) && Intrinsics.areEqual(this.genres, novelDetailDto.genres) && Intrinsics.areEqual(this.coverUrl, novelDetailDto.coverUrl) && Intrinsics.areEqual(this.description, novelDetailDto.description) && Intrinsics.areEqual(this.chapterNames, novelDetailDto.chapterNames) && Intrinsics.areEqual(this.totalChapters, novelDetailDto.totalChapters) && Intrinsics.areEqual(this.views, novelDetailDto.views) && Intrinsics.areEqual((Object) this.rating, (Object) novelDetailDto.rating) && Intrinsics.areEqual(this.ratingCount, novelDetailDto.ratingCount) && Intrinsics.areEqual(this.releaseStatus, novelDetailDto.releaseStatus) && Intrinsics.areEqual(this.ongoing, novelDetailDto.ongoing);
        }

        public int hashCode() {
            String str = this.id;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.title;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.author;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.genres;
            int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.coverUrl;
            int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.description;
            int iHashCode6 = (iHashCode5 + (str6 == null ? 0 : str6.hashCode())) * 31;
            List<String> list = this.chapterNames;
            int iHashCode7 = (iHashCode6 + (list == null ? 0 : list.hashCode())) * 31;
            String str7 = this.totalChapters;
            int iHashCode8 = (iHashCode7 + (str7 == null ? 0 : str7.hashCode())) * 31;
            String str8 = this.views;
            int iHashCode9 = (iHashCode8 + (str8 == null ? 0 : str8.hashCode())) * 31;
            Double d = this.rating;
            int iHashCode10 = (iHashCode9 + (d == null ? 0 : d.hashCode())) * 31;
            Integer num = this.ratingCount;
            int iHashCode11 = (iHashCode10 + (num == null ? 0 : num.hashCode())) * 31;
            String str9 = this.releaseStatus;
            int iHashCode12 = (iHashCode11 + (str9 == null ? 0 : str9.hashCode())) * 31;
            String str10 = this.ongoing;
            return iHashCode12 + (str10 != null ? str10.hashCode() : 0);
        }

        public String toString() {
            return "NovelDetailDto(id=" + this.id + ", title=" + this.title + ", author=" + this.author + ", genres=" + this.genres + ", coverUrl=" + this.coverUrl + ", description=" + this.description + ", chapterNames=" + this.chapterNames + ", totalChapters=" + this.totalChapters + ", views=" + this.views + ", rating=" + this.rating + ", ratingCount=" + this.ratingCount + ", releaseStatus=" + this.releaseStatus + ", ongoing=" + this.ongoing + ")";
        }

        public NovelDetailDto(String str, String str2, String str3, String str4, @JsonProperty("cover_url") String str5, String str6, @JsonProperty("chapter_names") List<String> list, @JsonProperty("total_chapters") String str7, String str8, Double d, @JsonProperty("rating_count") Integer num, @JsonProperty("release_status") String str9, String str10) {
            this.id = str;
            this.title = str2;
            this.author = str3;
            this.genres = str4;
            this.coverUrl = str5;
            this.description = str6;
            this.chapterNames = list;
            this.totalChapters = str7;
            this.views = str8;
            this.rating = d;
            this.ratingCount = num;
            this.releaseStatus = str9;
            this.ongoing = str10;
        }

        public final String getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getAuthor() {
            return this.author;
        }

        public final String getGenres() {
            return this.genres;
        }

        public final String getCoverUrl() {
            return this.coverUrl;
        }

        public final String getDescription() {
            return this.description;
        }

        public final List<String> getChapterNames() {
            return this.chapterNames;
        }

        public final String getTotalChapters() {
            return this.totalChapters;
        }

        public final String getViews() {
            return this.views;
        }

        public final Double getRating() {
            return this.rating;
        }

        public final Integer getRatingCount() {
            return this.ratingCount;
        }

        public final String getReleaseStatus() {
            return this.releaseStatus;
        }

        public final String getOngoing() {
            return this.ongoing;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;", "", "chapter", "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;", "(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;)V", "getChapter", "()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class ChapterContentResponse {
        private final ChapterContentDto chapter;

        public static /* synthetic */ ChapterContentResponse copy$default(ChapterContentResponse chapterContentResponse, ChapterContentDto chapterContentDto, int i, Object obj) {
            if ((i & 1) != 0) {
                chapterContentDto = chapterContentResponse.chapter;
            }
            return chapterContentResponse.copy(chapterContentDto);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final ChapterContentDto getChapter() {
            return this.chapter;
        }

        public final ChapterContentResponse copy(ChapterContentDto chapter) {
            return new ChapterContentResponse(chapter);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ChapterContentResponse) && Intrinsics.areEqual(this.chapter, ((ChapterContentResponse) other).chapter);
        }

        public int hashCode() {
            ChapterContentDto chapterContentDto = this.chapter;
            if (chapterContentDto == null) {
                return 0;
            }
            return chapterContentDto.hashCode();
        }

        public String toString() {
            return "ChapterContentResponse(chapter=" + this.chapter + ")";
        }

        public ChapterContentResponse(ChapterContentDto chapterContentDto) {
            this.chapter = chapterContentDto;
        }

        public final ChapterContentDto getChapter() {
            return this.chapter;
        }
    }

    /* JADX INFO: compiled from: NovelArchiveProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;", "", "content", "", "(Ljava/lang/String;)V", "getContent", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChapterContentDto {
        private final String content;

        public static /* synthetic */ ChapterContentDto copy$default(ChapterContentDto chapterContentDto, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = chapterContentDto.content;
            }
            return chapterContentDto.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getContent() {
            return this.content;
        }

        public final ChapterContentDto copy(String content) {
            return new ChapterContentDto(content);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ChapterContentDto) && Intrinsics.areEqual(this.content, ((ChapterContentDto) other).content);
        }

        public int hashCode() {
            String str = this.content;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "ChapterContentDto(content=" + this.content + ")";
        }

        public ChapterContentDto(String str) {
            this.content = str;
        }

        public final String getContent() {
            return this.content;
        }
    }
}
