package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.core.io.doubleparser.FastDoubleMath;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.ReleaseStatus;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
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
import kotlin.collections.MapsKt;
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
import kotlin.sequences.SequencesKt;
import kotlin.text.StringsKt;
import okhttp3.internal.ws.WebSocketProtocol;
import org.jsoup.nodes.Element;

/* JADX INFO: compiled from: MTLWuxiaProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\t\u0018\u00002\u00020\u0001:\u00071234567B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u0005H\u0002J\u0018\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010%J\u0018\u0010&\u001a\u0004\u0018\u00010\u00052\u0006\u0010$\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010%J4\u0010'\u001a\u00020(2\u0006\u0010)\u001a\u00020\u000b2\b\u0010*\u001a\u0004\u0018\u00010\u00052\b\u0010+\u001a\u0004\u0018\u00010\u00052\b\u0010,\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u0010-J\u001e\u0010.\u001a\n\u0012\u0004\u0012\u00020/\u0018\u00010\u001b2\u0006\u00100\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010%R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0014\u0010\n\u001a\u00020\u000bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0014\u0010\u000e\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R#\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u00128BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0016\u0010\u0017\u001a\u0004\b\u0014\u0010\u0015R\u0014\u0010\u0018\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0010R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001c0\u001bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001e¨\u00068"}, d2 = {"Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "cursors", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "buildTrpcUrl", "procedure", "jsonInput", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "ChapterDto", "ChapterListJson", "FilterOption", "GenreWrapper", "NovelDto", "NovelListJson", "TagWrapper", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class MTLWuxiaProvider extends MainAPI {
    private final String name = "MTL Wuxia";
    private final String mainUrl = "https://mtlwuxia.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_placeholder;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.MTLWuxiaProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Views", "views"), TuplesKt.to("Latest", "latest"), TuplesKt.to("Rating", "rating"), TuplesKt.to("Chapters", "chapters"), TuplesKt.to("Title", "title")});
    private final Map<String, String> cursors = new LinkedHashMap();

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MTLWuxiaProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider", f = "MTLWuxiaProvider.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {98, WebSocketProtocol.PAYLOAD_SHORT, 155}, m = "load", n = {"this", "url", "slug", "this", "url", "slug", "novel", "title", "author", "cover", "synopsis", "genres", "chapters", "isFirst"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "I$0"})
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
        Object L$9;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MTLWuxiaProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MTLWuxiaProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider", f = "MTLWuxiaProvider.kt", i = {0}, l = {165}, m = "loadHtml", n = {"this"}, s = {"L$0"})
    static final class C01131 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01131(Continuation<? super C01131> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MTLWuxiaProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MTLWuxiaProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider", f = "MTLWuxiaProvider.kt", i = {0, 0, 0, 0}, l = {FastDoubleMath.DOUBLE_SIGNIFICAND_WIDTH}, m = "loadMainPage", n = {"this", "sortBy", "trpcUrl", "page"}, s = {"L$0", "L$1", "L$2", "I$0"})
    static final class C01141 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C01141(Continuation<? super C01141> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MTLWuxiaProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MTLWuxiaProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider", f = "MTLWuxiaProvider.kt", i = {0}, l = {79}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01151 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01151(Continuation<? super C01151> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MTLWuxiaProvider.this.search(null, this);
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

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    private final String buildTrpcUrl(String procedure, String jsonInput) throws UnsupportedEncodingException {
        String str = "{\"0\":{\"json\":" + jsonInput + "}}";
        return getMainUrl() + "/api/trpc/" + procedure + "?batch=1&input=" + URLEncoder.encode(str, "utf-8");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01141 c01141;
        String str4;
        String str5;
        MTLWuxiaProvider mTLWuxiaProvider;
        ArrayList arrayListEmptyList;
        String slug;
        JsonNode jsonNode;
        JsonNode jsonNode2;
        int i2 = i;
        if (continuation instanceof C01141) {
            c01141 = (C01141) continuation;
            if ((c01141.label & Integer.MIN_VALUE) != 0) {
                c01141.label -= Integer.MIN_VALUE;
            } else {
                c01141 = new C01141(continuation);
            }
        } else {
            c01141 = new C01141(continuation);
        }
        Object obj = c01141.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c01141.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj);
            String str6 = str2 == null ? "views" : str2;
            String str7 = this.cursors.get(str6 + "#" + i2);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            linkedHashMap.put("limit", Boxing.boxInt(20));
            linkedHashMap.put("sortBy", str6);
            if (str7 != null) {
                linkedHashMap.put("cursor", str7);
            }
            String strWriteValueAsString = getMapper().writeValueAsString(linkedHashMap);
            Intrinsics.checkNotNull(strWriteValueAsString);
            String strBuildTrpcUrl = buildTrpcUrl("novel.getAll", strWriteValueAsString);
            Requests app = MainActivity.INSTANCE.getApp();
            c01141.L$0 = this;
            c01141.L$1 = str6;
            c01141.L$2 = strBuildTrpcUrl;
            c01141.I$0 = i2;
            c01141.label = 1;
            Object obj2 = Requests.get$default(app, strBuildTrpcUrl, null, null, null, null, false, 0, null, 0L, null, false, null, c01141, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str6;
            obj = obj2;
            str5 = strBuildTrpcUrl;
            mTLWuxiaProvider = this;
        } else {
            if (i3 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i2 = c01141.I$0;
            str5 = (String) c01141.L$2;
            str4 = (String) c01141.L$1;
            mTLWuxiaProvider = (MTLWuxiaProvider) c01141.L$0;
            ResultKt.throwOnFailure(obj);
        }
        JsonNode jsonNode3 = mTLWuxiaProvider.getMapper().readTree(((NiceResponse) obj).getText()).get(0);
        JsonNode jsonNode4 = (jsonNode3 == null || (jsonNode = jsonNode3.get("result")) == null || (jsonNode2 = jsonNode.get("data")) == null) ? null : jsonNode2.get("json");
        if (jsonNode4 == null) {
            return new HeadMainPageResponse(str5, CollectionsKt.emptyList());
        }
        NovelListJson novelListJson = (NovelListJson) mTLWuxiaProvider.getMapper().treeToValue(jsonNode4, NovelListJson.class);
        String nextCursor = novelListJson.getNextCursor();
        if (nextCursor != null) {
            mTLWuxiaProvider.cursors.put(str4 + "#" + (i2 + 1), nextCursor);
        }
        List<NovelDto> novels = novelListJson.getNovels();
        if (novels == null) {
            arrayListEmptyList = CollectionsKt.emptyList();
        } else {
            ArrayList arrayList = new ArrayList();
            for (final NovelDto novelDto : novels) {
                String title = novelDto.getTitle();
                SearchResponse searchResponseNewSearchResponse$default = (title == null || (slug = novelDto.getSlug()) == null) ? null : MainAPIKt.newSearchResponse$default(mTLWuxiaProvider, title, mTLWuxiaProvider.getMainUrl() + "/novel/" + slug, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.MTLWuxiaProvider$loadMainPage$list$1$1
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
                        newSearchResponse.setPosterUrl(novelDto.getCoverImage());
                    }
                }, 4, null);
                if (searchResponseNewSearchResponse$default != null) {
                    arrayList.add(searchResponseNewSearchResponse$default);
                }
            }
            arrayListEmptyList = arrayList;
        }
        return new HeadMainPageResponse(str5, arrayListEmptyList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01151 c01151;
        MTLWuxiaProvider mTLWuxiaProvider;
        List<NovelDto> novels;
        String slug;
        JsonNode jsonNode;
        JsonNode jsonNode2;
        if (continuation instanceof C01151) {
            c01151 = (C01151) continuation;
            if ((c01151.label & Integer.MIN_VALUE) != 0) {
                c01151.label -= Integer.MIN_VALUE;
            } else {
                c01151 = new C01151(continuation);
            }
        } else {
            c01151 = new C01151(continuation);
        }
        Object obj = c01151.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01151.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String strWriteValueAsString = getMapper().writeValueAsString(MapsKt.mapOf(TuplesKt.to("limit", Boxing.boxInt(20)), TuplesKt.to("sortBy", "views"), TuplesKt.to("search", str)));
            Intrinsics.checkNotNull(strWriteValueAsString);
            String strBuildTrpcUrl = buildTrpcUrl("novel.getAll", strWriteValueAsString);
            Requests app = MainActivity.INSTANCE.getApp();
            c01151.L$0 = this;
            c01151.label = 1;
            obj = Requests.get$default(app, strBuildTrpcUrl, null, null, null, null, false, 0, null, 0L, null, false, null, c01151, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            mTLWuxiaProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            mTLWuxiaProvider = (MTLWuxiaProvider) c01151.L$0;
            ResultKt.throwOnFailure(obj);
        }
        JsonNode jsonNode3 = mTLWuxiaProvider.getMapper().readTree(((NiceResponse) obj).getText()).get(0);
        JsonNode jsonNode4 = (jsonNode3 == null || (jsonNode = jsonNode3.get("result")) == null || (jsonNode2 = jsonNode.get("data")) == null) ? null : jsonNode2.get("json");
        if (jsonNode4 == null || (novels = ((NovelListJson) mTLWuxiaProvider.getMapper().treeToValue(jsonNode4, NovelListJson.class)).getNovels()) == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (final NovelDto novelDto : novels) {
            String title = novelDto.getTitle();
            SearchResponse searchResponseNewSearchResponse$default = (title == null || (slug = novelDto.getSlug()) == null) ? null : MainAPIKt.newSearchResponse$default(mTLWuxiaProvider, title, mTLWuxiaProvider.getMainUrl() + "/novel/" + slug, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.MTLWuxiaProvider$search$2$1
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
                    newSearchResponse.setPosterUrl(novelDto.getCoverImage());
                }
            }, 4, null);
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:117:0x03a3  */
    /* JADX WARN: Code duplicated, block: B:120:0x03fd A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:121:0x03fe  */
    /* JADX WARN: Code duplicated, block: B:124:0x0414  */
    /* JADX WARN: Code duplicated, block: B:129:0x042b  */
    /* JADX WARN: Code duplicated, block: B:132:0x0435  */
    /* JADX WARN: Code duplicated, block: B:134:0x044d  */
    /* JADX WARN: Code duplicated, block: B:136:0x0469  */
    /* JADX WARN: Code duplicated, block: B:66:0x022c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:121:0x03fe -> B:122:0x03ff). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.lagradost.quicknovel.MainAPI
    public java.lang.Object load(java.lang.String r43, kotlin.coroutines.Continuation<? super com.lagradost.quicknovel.LoadResponse> r44) {
        /*
            Method dump skipped, instruction units count: 1141
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.MTLWuxiaProvider.load(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MTLWuxiaProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider$load$3", f = "MTLWuxiaProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $cover;
        final /* synthetic */ List<String> $genres;
        final /* synthetic */ ReleaseStatus $releaseStatus;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(String str, String str2, String str3, List<String> list, ReleaseStatus releaseStatus, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$author = str2;
            this.$synopsis = str3;
            this.$genres = list;
            this.$releaseStatus = releaseStatus;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$cover, this.$author, this.$synopsis, this.$genres, this.$releaseStatus, continuation);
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
            streamResponse.setPosterUrl(this.$cover);
            streamResponse.setAuthor(this.$author);
            streamResponse.setSynopsis(this.$synopsis);
            streamResponse.setTags(this.$genres);
            streamResponse.setStatus(this.$releaseStatus);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:56:0x011b  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01131 c01131;
        MTLWuxiaProvider mTLWuxiaProvider;
        JsonNode jsonNode;
        JsonNode jsonNode2;
        Object next;
        JsonNode jsonNode3;
        JsonNode jsonNode4;
        Object key;
        JsonNode jsonNode5;
        JsonNode jsonNode6;
        JsonNode jsonNode7;
        if (continuation instanceof C01131) {
            c01131 = (C01131) continuation;
            if ((c01131.label & Integer.MIN_VALUE) != 0) {
                c01131.label -= Integer.MIN_VALUE;
            } else {
                c01131 = new C01131(continuation);
            }
        } else {
            c01131 = new C01131(continuation);
        }
        Object obj = c01131.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01131.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01131.L$0 = this;
            c01131.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01131, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            mTLWuxiaProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            mTLWuxiaProvider = (MTLWuxiaProvider) c01131.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("script#__NEXT_DATA__");
        String strHtml = elementSelectFirst != null ? elementSelectFirst.html() : null;
        if (strHtml == null) {
            return null;
        }
        JsonNode tree = mTLWuxiaProvider.getMapper().readTree(strHtml);
        JsonNode jsonNode8 = tree.get("props");
        JsonNode jsonNode9 = (jsonNode8 == null || (jsonNode5 = jsonNode8.get("pageProps")) == null || (jsonNode6 = jsonNode5.get("trpcState")) == null || (jsonNode7 = jsonNode6.get("json")) == null) ? null : jsonNode7.get("queries");
        if (jsonNode9 != null && jsonNode9.isContainerNode()) {
            Iterator<Map.Entry<String, JsonNode>> itFields = jsonNode9.fields();
            Intrinsics.checkNotNullExpressionValue(itFields, "fields(...)");
            Iterator it = SequencesKt.asSequence(itFields).iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                key = ((Map.Entry) next).getKey();
                Intrinsics.checkNotNullExpressionValue(key, "<get-key>(...)");
            } while (!StringsKt.contains$default((CharSequence) key, (CharSequence) "chapter.getByNovelAndNumber", false, 2, (Object) null));
            Map.Entry entry = (Map.Entry) next;
            if (entry == null || (jsonNode3 = (JsonNode) entry.getValue()) == null || (jsonNode4 = jsonNode3.get("state")) == null) {
                jsonNode2 = null;
            } else {
                jsonNode2 = jsonNode4.get("data");
            }
        } else {
            JsonNode jsonNode10 = tree.get("props");
            if (jsonNode10 == null || (jsonNode = jsonNode10.get("pageProps")) == null) {
                jsonNode2 = null;
            } else {
                jsonNode2 = jsonNode.get("chapter");
            }
        }
        if (jsonNode2 == null) {
            return null;
        }
        JsonNode jsonNode11 = jsonNode2.get("content");
        String strAsText = jsonNode11 != null ? jsonNode11.asText() : null;
        if (strAsText == null) {
            return null;
        }
        JsonNode jsonNode12 = jsonNode2.get("translatorNote");
        String strAsText2 = jsonNode12 != null ? jsonNode12.asText() : null;
        StringBuilder sb = new StringBuilder();
        sb.append(strAsText);
        String str2 = strAsText2;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            sb.append("<hr><p><i>Translator note: ");
            sb.append(strAsText2);
            sb.append("</i></p>");
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B!\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\u0002\u0010\u0007J\u0011\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0006HÆ\u0003J'\u0010\u000e\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0006HÖ\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;", "", "novels", "", "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;", "nextCursor", "", "(Ljava/util/List;Ljava/lang/String;)V", "getNextCursor", "()Ljava/lang/String;", "getNovels", "()Ljava/util/List;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class NovelListJson {
        private final String nextCursor;
        private final List<NovelDto> novels;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ NovelListJson copy$default(NovelListJson novelListJson, List list, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                list = novelListJson.novels;
            }
            if ((i & 2) != 0) {
                str = novelListJson.nextCursor;
            }
            return novelListJson.copy(list, str);
        }

        public final List<NovelDto> component1() {
            return this.novels;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getNextCursor() {
            return this.nextCursor;
        }

        public final NovelListJson copy(List<NovelDto> novels, String nextCursor) {
            return new NovelListJson(novels, nextCursor);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NovelListJson)) {
                return false;
            }
            NovelListJson novelListJson = (NovelListJson) other;
            return Intrinsics.areEqual(this.novels, novelListJson.novels) && Intrinsics.areEqual(this.nextCursor, novelListJson.nextCursor);
        }

        public int hashCode() {
            List<NovelDto> list = this.novels;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            String str = this.nextCursor;
            return iHashCode + (str != null ? str.hashCode() : 0);
        }

        public String toString() {
            return "NovelListJson(novels=" + this.novels + ", nextCursor=" + this.nextCursor + ")";
        }

        public NovelListJson(List<NovelDto> list, String str) {
            this.novels = list;
            this.nextCursor = str;
        }

        public /* synthetic */ NovelListJson(List list, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(list, (i & 2) != 0 ? null : str);
        }

        public final List<NovelDto> getNovels() {
            return this.novels;
        }

        public final String getNextCursor() {
            return this.nextCursor;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b \n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B\u0091\u0001\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\n\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r\u0012\u0010\b\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f\u0012\u0010\b\u0002\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u000f¢\u0006\u0002\u0010\u0013J\u000b\u0010%\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010&\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fHÆ\u0003J\u0011\u0010'\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u000fHÆ\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010*\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010+\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010-\u001a\u0004\u0018\u00010\nHÆ\u0003¢\u0006\u0002\u0010\"J\u0010\u0010.\u001a\u0004\u0018\u00010\nHÆ\u0003¢\u0006\u0002\u0010\"J\u0010\u0010/\u001a\u0004\u0018\u00010\rHÆ\u0003¢\u0006\u0002\u0010\u001aJ\u009e\u0001\u00100\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\n2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\u0010\b\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f2\u0010\b\u0002\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u000fHÆ\u0001¢\u0006\u0002\u00101J\u0013\u00102\u001a\u0002032\b\u00104\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00105\u001a\u00020\nHÖ\u0001J\t\u00106\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0015R\u0019\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0015\u0010\f\u001a\u0004\u0018\u00010\r¢\u0006\n\n\u0002\u0010\u001b\u001a\u0004\b\u0019\u0010\u001aR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0015R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0015R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0015R\u0019\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0018R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0015R\u0015\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\n\n\u0002\u0010#\u001a\u0004\b!\u0010\"R\u0015\u0010\u000b\u001a\u0004\u0018\u00010\n¢\u0006\n\n\u0002\u0010#\u001a\u0004\b$\u0010\"¨\u00067"}, d2 = {"Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;", "", "title", "", "slug", "author", "synopsis", "coverImage", NotificationCompat.CATEGORY_STATUS, "totalChapters", "", "views", "rating", "", "genres", "", "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;", "tags", "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;)V", "getAuthor", "()Ljava/lang/String;", "getCoverImage", "getGenres", "()Ljava/util/List;", "getRating", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getSlug", "getStatus", "getSynopsis", "getTags", "getTitle", "getTotalChapters", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getViews", "component1", "component10", "component11", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class NovelDto {
        private final String author;
        private final String coverImage;
        private final List<GenreWrapper> genres;
        private final Double rating;
        private final String slug;
        private final String status;
        private final String synopsis;
        private final List<TagWrapper> tags;
        private final String title;
        private final Integer totalChapters;
        private final Integer views;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        public final List<GenreWrapper> component10() {
            return this.genres;
        }

        public final List<TagWrapper> component11() {
            return this.tags;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getAuthor() {
            return this.author;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getSynopsis() {
            return this.synopsis;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getCoverImage() {
            return this.coverImage;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getStatus() {
            return this.status;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final Integer getTotalChapters() {
            return this.totalChapters;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final Integer getViews() {
            return this.views;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final Double getRating() {
            return this.rating;
        }

        public final NovelDto copy(String title, String slug, String author, String synopsis, String coverImage, String status, Integer totalChapters, Integer views, Double rating, List<GenreWrapper> genres, List<TagWrapper> tags) {
            return new NovelDto(title, slug, author, synopsis, coverImage, status, totalChapters, views, rating, genres, tags);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NovelDto)) {
                return false;
            }
            NovelDto novelDto = (NovelDto) other;
            return Intrinsics.areEqual(this.title, novelDto.title) && Intrinsics.areEqual(this.slug, novelDto.slug) && Intrinsics.areEqual(this.author, novelDto.author) && Intrinsics.areEqual(this.synopsis, novelDto.synopsis) && Intrinsics.areEqual(this.coverImage, novelDto.coverImage) && Intrinsics.areEqual(this.status, novelDto.status) && Intrinsics.areEqual(this.totalChapters, novelDto.totalChapters) && Intrinsics.areEqual(this.views, novelDto.views) && Intrinsics.areEqual((Object) this.rating, (Object) novelDto.rating) && Intrinsics.areEqual(this.genres, novelDto.genres) && Intrinsics.areEqual(this.tags, novelDto.tags);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.slug;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.author;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.synopsis;
            int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.coverImage;
            int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.status;
            int iHashCode6 = (iHashCode5 + (str6 == null ? 0 : str6.hashCode())) * 31;
            Integer num = this.totalChapters;
            int iHashCode7 = (iHashCode6 + (num == null ? 0 : num.hashCode())) * 31;
            Integer num2 = this.views;
            int iHashCode8 = (iHashCode7 + (num2 == null ? 0 : num2.hashCode())) * 31;
            Double d = this.rating;
            int iHashCode9 = (iHashCode8 + (d == null ? 0 : d.hashCode())) * 31;
            List<GenreWrapper> list = this.genres;
            int iHashCode10 = (iHashCode9 + (list == null ? 0 : list.hashCode())) * 31;
            List<TagWrapper> list2 = this.tags;
            return iHashCode10 + (list2 != null ? list2.hashCode() : 0);
        }

        public String toString() {
            return "NovelDto(title=" + this.title + ", slug=" + this.slug + ", author=" + this.author + ", synopsis=" + this.synopsis + ", coverImage=" + this.coverImage + ", status=" + this.status + ", totalChapters=" + this.totalChapters + ", views=" + this.views + ", rating=" + this.rating + ", genres=" + this.genres + ", tags=" + this.tags + ")";
        }

        public NovelDto(String str, String str2, String str3, String str4, String str5, String str6, Integer num, Integer num2, Double d, List<GenreWrapper> list, List<TagWrapper> list2) {
            this.title = str;
            this.slug = str2;
            this.author = str3;
            this.synopsis = str4;
            this.coverImage = str5;
            this.status = str6;
            this.totalChapters = num;
            this.views = num2;
            this.rating = d;
            this.genres = list;
            this.tags = list2;
        }

        public /* synthetic */ NovelDto(String str, String str2, String str3, String str4, String str5, String str6, Integer num, Integer num2, Double d, List list, List list2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : str4, (i & 16) != 0 ? null : str5, (i & 32) != 0 ? null : str6, (i & 64) != 0 ? null : num, (i & 128) != 0 ? null : num2, (i & 256) != 0 ? null : d, (i & 512) != 0 ? null : list, (i & 1024) != 0 ? null : list2);
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getAuthor() {
            return this.author;
        }

        public final String getSynopsis() {
            return this.synopsis;
        }

        public final String getCoverImage() {
            return this.coverImage;
        }

        public final String getStatus() {
            return this.status;
        }

        public final Integer getTotalChapters() {
            return this.totalChapters;
        }

        public final Integer getViews() {
            return this.views;
        }

        public final Double getRating() {
            return this.rating;
        }

        public final List<GenreWrapper> getGenres() {
            return this.genres;
        }

        public final List<TagWrapper> getTags() {
            return this.tags;
        }
    }

    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;", "", "genre", "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;", "(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V", "getGenre", "()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class GenreWrapper {
        private final FilterOption genre;

        /* JADX WARN: Multi-variable type inference failed */
        public GenreWrapper() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ GenreWrapper copy$default(GenreWrapper genreWrapper, FilterOption filterOption, int i, Object obj) {
            if ((i & 1) != 0) {
                filterOption = genreWrapper.genre;
            }
            return genreWrapper.copy(filterOption);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final FilterOption getGenre() {
            return this.genre;
        }

        public final GenreWrapper copy(FilterOption genre) {
            return new GenreWrapper(genre);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof GenreWrapper) && Intrinsics.areEqual(this.genre, ((GenreWrapper) other).genre);
        }

        public int hashCode() {
            FilterOption filterOption = this.genre;
            if (filterOption == null) {
                return 0;
            }
            return filterOption.hashCode();
        }

        public String toString() {
            return "GenreWrapper(genre=" + this.genre + ")";
        }

        public GenreWrapper(FilterOption filterOption) {
            this.genre = filterOption;
        }

        public /* synthetic */ GenreWrapper(FilterOption filterOption, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : filterOption);
        }

        public final FilterOption getGenre() {
            return this.genre;
        }
    }

    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;", "", "tag", "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;", "(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V", "getTag", "()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class TagWrapper {
        private final FilterOption tag;

        /* JADX WARN: Multi-variable type inference failed */
        public TagWrapper() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ TagWrapper copy$default(TagWrapper tagWrapper, FilterOption filterOption, int i, Object obj) {
            if ((i & 1) != 0) {
                filterOption = tagWrapper.tag;
            }
            return tagWrapper.copy(filterOption);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final FilterOption getTag() {
            return this.tag;
        }

        public final TagWrapper copy(FilterOption tag) {
            return new TagWrapper(tag);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof TagWrapper) && Intrinsics.areEqual(this.tag, ((TagWrapper) other).tag);
        }

        public int hashCode() {
            FilterOption filterOption = this.tag;
            if (filterOption == null) {
                return 0;
            }
            return filterOption.hashCode();
        }

        public String toString() {
            return "TagWrapper(tag=" + this.tag + ")";
        }

        public TagWrapper(FilterOption filterOption) {
            this.tag = filterOption;
        }

        public /* synthetic */ TagWrapper(FilterOption filterOption, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : filterOption);
        }

        public final FilterOption getTag() {
            return this.tag;
        }
    }

    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0019\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;", "", "name", "", "slug", "(Ljava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getSlug", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FilterOption {
        private final String name;
        private final String slug;

        public static /* synthetic */ FilterOption copy$default(FilterOption filterOption, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = filterOption.name;
            }
            if ((i & 2) != 0) {
                str2 = filterOption.slug;
            }
            return filterOption.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        public final FilterOption copy(String name, String slug) {
            return new FilterOption(name, slug);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FilterOption)) {
                return false;
            }
            FilterOption filterOption = (FilterOption) other;
            return Intrinsics.areEqual(this.name, filterOption.name) && Intrinsics.areEqual(this.slug, filterOption.slug);
        }

        public int hashCode() {
            String str = this.name;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.slug;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "FilterOption(name=" + this.name + ", slug=" + this.slug + ")";
        }

        public FilterOption(String str, String str2) {
            this.name = str;
            this.slug = str2;
        }

        public final String getName() {
            return this.name;
        }

        public final String getSlug() {
            return this.slug;
        }
    }

    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B!\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\u0002\u0010\u0007J\u0011\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0006HÆ\u0003J'\u0010\u000e\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0006HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;", "", "chapters", "", "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;", "nextCursor", "", "(Ljava/util/List;Ljava/lang/String;)V", "getChapters", "()Ljava/util/List;", "getNextCursor", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChapterListJson {
        private final List<ChapterDto> chapters;
        private final String nextCursor;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ChapterListJson copy$default(ChapterListJson chapterListJson, List list, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                list = chapterListJson.chapters;
            }
            if ((i & 2) != 0) {
                str = chapterListJson.nextCursor;
            }
            return chapterListJson.copy(list, str);
        }

        public final List<ChapterDto> component1() {
            return this.chapters;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getNextCursor() {
            return this.nextCursor;
        }

        public final ChapterListJson copy(List<ChapterDto> chapters, String nextCursor) {
            return new ChapterListJson(chapters, nextCursor);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ChapterListJson)) {
                return false;
            }
            ChapterListJson chapterListJson = (ChapterListJson) other;
            return Intrinsics.areEqual(this.chapters, chapterListJson.chapters) && Intrinsics.areEqual(this.nextCursor, chapterListJson.nextCursor);
        }

        public int hashCode() {
            List<ChapterDto> list = this.chapters;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            String str = this.nextCursor;
            return iHashCode + (str != null ? str.hashCode() : 0);
        }

        public String toString() {
            return "ChapterListJson(chapters=" + this.chapters + ", nextCursor=" + this.nextCursor + ")";
        }

        public ChapterListJson(List<ChapterDto> list, String str) {
            this.chapters = list;
            this.nextCursor = str;
        }

        public /* synthetic */ ChapterListJson(List list, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(list, (i & 2) != 0 ? null : str);
        }

        public final List<ChapterDto> getChapters() {
            return this.chapters;
        }

        public final String getNextCursor() {
            return this.nextCursor;
        }
    }

    /* JADX INFO: compiled from: MTLWuxiaProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B'\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\u0007J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\tJ\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0005HÆ\u0003J2\u0010\u0011\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\u0012J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0005HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\n\u001a\u0004\b\b\u0010\tR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0019"}, d2 = {"Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;", "", "number", "", "title", "", "publishedAt", "(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;)V", "getNumber", "()Ljava/lang/Float;", "Ljava/lang/Float;", "getPublishedAt", "()Ljava/lang/String;", "getTitle", "component1", "component2", "component3", "copy", "(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChapterDto {
        private final Float number;
        private final String publishedAt;
        private final String title;

        public static /* synthetic */ ChapterDto copy$default(ChapterDto chapterDto, Float f, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                f = chapterDto.number;
            }
            if ((i & 2) != 0) {
                str = chapterDto.title;
            }
            if ((i & 4) != 0) {
                str2 = chapterDto.publishedAt;
            }
            return chapterDto.copy(f, str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Float getNumber() {
            return this.number;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getPublishedAt() {
            return this.publishedAt;
        }

        public final ChapterDto copy(Float number, String title, String publishedAt) {
            return new ChapterDto(number, title, publishedAt);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ChapterDto)) {
                return false;
            }
            ChapterDto chapterDto = (ChapterDto) other;
            return Intrinsics.areEqual((Object) this.number, (Object) chapterDto.number) && Intrinsics.areEqual(this.title, chapterDto.title) && Intrinsics.areEqual(this.publishedAt, chapterDto.publishedAt);
        }

        public int hashCode() {
            Float f = this.number;
            int iHashCode = (f == null ? 0 : f.hashCode()) * 31;
            String str = this.title;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.publishedAt;
            return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "ChapterDto(number=" + this.number + ", title=" + this.title + ", publishedAt=" + this.publishedAt + ")";
        }

        public ChapterDto(Float f, String str, String str2) {
            this.number = f;
            this.title = str;
            this.publishedAt = str2;
        }

        public /* synthetic */ ChapterDto(Float f, String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(f, (i & 2) != 0 ? null : str, (i & 4) != 0 ? null : str2);
        }

        public final Float getNumber() {
            return this.number;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getPublishedAt() {
            return this.publishedAt;
        }
    }
}
