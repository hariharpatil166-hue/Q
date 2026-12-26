package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.JsonPointer;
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
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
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
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u00002\u00020\u0001:\u0004./01B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u001f\u001a\u0004\u0018\u00010 2\u0006\u0010!\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\"J\u0018\u0010#\u001a\u0004\u0018\u00010\u000e2\u0006\u0010!\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\"J4\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020\b2\b\u0010'\u001a\u0004\u0018\u00010\u000e2\b\u0010(\u001a\u0004\u0018\u00010\u000e2\b\u0010)\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u0010*J\u001c\u0010+\u001a\b\u0012\u0004\u0012\u00020,0\f2\u0006\u0010-\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\"R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R#\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u00158BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0019\u0010\u001a\u001a\u0004\b\u0017\u0010\u0018R\u0014\u0010\u001b\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0013R&\u0010\u001d\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0010¨\u00062"}, d2 = {"Lcom/lagradost/quicknovel/providers/WebNovelTranslationProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "tags", "getTags", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "WntlChapter", "WntlChaptersResponse", "WntlNovel", "WntlNovelsResponse", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class WebNovelTranslationProvider extends MainAPI {
    private final String name = "WNTL";
    private final String mainUrl = "https://wntl.net";
    private final int iconId = R.drawable.icon_wntl;
    private final boolean hasMainPage = true;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Ongoing", "ongoing"), TuplesKt.to("Completed", "completed")});
    private final List<Pair<String, String>> tags = CollectionsKt.listOf(TuplesKt.to("All", ""));

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebNovelTranslationProvider", f = "WebNovelTranslationProvider.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1}, l = {77, 85, 96}, m = "load", n = {"this", "url", "novelId", "this", "url", "novelId", "novel", "title", "cover"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WebNovelTranslationProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebNovelTranslationProvider", f = "WebNovelTranslationProvider.kt", i = {}, l = {106}, m = "loadHtml", n = {}, s = {})
    static final class C02171 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C02171(Continuation<? super C02171> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WebNovelTranslationProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebNovelTranslationProvider", f = "WebNovelTranslationProvider.kt", i = {0, 0}, l = {36}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C02181 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02181(Continuation<? super C02181> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WebNovelTranslationProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebNovelTranslationProvider", f = "WebNovelTranslationProvider.kt", i = {0, 0}, l = {54}, m = "search", n = {"this", "query"}, s = {"L$0", "L$1"})
    static final class C02191 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02191(Continuation<? super C02191> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WebNovelTranslationProvider.this.search(null, this);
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

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C02181 c02181;
        String str4;
        final WebNovelTranslationProvider webNovelTranslationProvider;
        ArrayList arrayListEmptyList;
        if (continuation instanceof C02181) {
            c02181 = (C02181) continuation;
            if ((c02181.label & Integer.MIN_VALUE) != 0) {
                c02181.label -= Integer.MIN_VALUE;
            } else {
                c02181 = new C02181(continuation);
            }
        } else {
            c02181 = new C02181(continuation);
        }
        Object obj = c02181.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02181.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = getMainUrl() + "/api/novels?page=" + i;
            Requests app = MainActivity.INSTANCE.getApp();
            c02181.L$0 = this;
            c02181.L$1 = str5;
            c02181.label = 1;
            Object obj2 = Requests.get$default(app, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c02181, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str5;
            obj = obj2;
            webNovelTranslationProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c02181.L$1;
            webNovelTranslationProvider = (WebNovelTranslationProvider) c02181.L$0;
            ResultKt.throwOnFailure(obj);
        }
        String text = ((NiceResponse) obj).getText();
        ObjectMapper mapper = webNovelTranslationProvider.getMapper();
        Intrinsics.checkNotNullExpressionValue(mapper, "<get-mapper>(...)");
        List<WntlNovel> novels = ((WntlNovelsResponse) mapper.readValue(text, new TypeReference<WntlNovelsResponse>() { // from class: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$loadMainPage$$inlined$readValue$1
        })).getNovels();
        if (novels == null) {
            arrayListEmptyList = CollectionsKt.emptyList();
        } else {
            ArrayList arrayList = new ArrayList();
            for (WntlNovel wntlNovel : novels) {
                String id = wntlNovel.getId();
                final String str6 = null;
                SearchResponse searchResponseNewSearchResponse$default = null;
                if (id != null) {
                    String title = wntlNovel.getTitle();
                    String str7 = title == null ? id : title;
                    String cover = wntlNovel.getCover();
                    if (cover != null) {
                        if (StringsKt.startsWith$default(cover, "http", false, 2, (Object) null)) {
                            str6 = cover;
                        } else {
                            str6 = webNovelTranslationProvider.getMainUrl() + "/" + StringsKt.trimStart(cover, JsonPointer.SEPARATOR);
                        }
                    }
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(webNovelTranslationProvider, str7, webNovelTranslationProvider.getMainUrl() + "/series/" + id, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$loadMainPage$results$1$1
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, str6));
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
        C02191 c02191;
        String str2;
        Object obj;
        final WebNovelTranslationProvider webNovelTranslationProvider;
        if (continuation instanceof C02191) {
            c02191 = (C02191) continuation;
            if ((c02191.label & Integer.MIN_VALUE) != 0) {
                c02191.label -= Integer.MIN_VALUE;
            } else {
                c02191 = new C02191(continuation);
            }
        } else {
            c02191 = new C02191(continuation);
        }
        Object obj2 = c02191.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02191.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj2);
            String str3 = getMainUrl() + "/api/novels?page=1";
            Requests app = MainActivity.INSTANCE.getApp();
            c02191.L$0 = this;
            str2 = str;
            c02191.L$1 = str2;
            c02191.label = 1;
            obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c02191, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            webNovelTranslationProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str4 = (String) c02191.L$1;
            WebNovelTranslationProvider webNovelTranslationProvider2 = (WebNovelTranslationProvider) c02191.L$0;
            ResultKt.throwOnFailure(obj2);
            obj = obj2;
            str2 = str4;
            webNovelTranslationProvider = webNovelTranslationProvider2;
        }
        String text = ((NiceResponse) obj).getText();
        ObjectMapper mapper = webNovelTranslationProvider.getMapper();
        Intrinsics.checkNotNullExpressionValue(mapper, "<get-mapper>(...)");
        WntlNovelsResponse wntlNovelsResponse = (WntlNovelsResponse) mapper.readValue(text, new TypeReference<WntlNovelsResponse>() { // from class: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$search$$inlined$readValue$1
        });
        String lowerCase = StringsKt.trim((CharSequence) str2).toString().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        List<WntlNovel> novels = wntlNovelsResponse.getNovels();
        if (novels == null) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        for (WntlNovel wntlNovel : novels) {
            String id = wntlNovel.getId();
            final String str5 = null;
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (id != null) {
                String title = wntlNovel.getTitle();
                String str6 = title == null ? id : title;
                List<String> altTitles = wntlNovel.getAltTitles();
                if (altTitles == null) {
                    altTitles = CollectionsKt.emptyList();
                }
                String lowerCase2 = str6.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                String str7 = lowerCase;
                if (!StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) str7, false, 2, (Object) null)) {
                    List<String> list = altTitles;
                    if (!(list instanceof Collection) || !list.isEmpty()) {
                        Iterator<T> it = list.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                String lowerCase3 = ((String) it.next()).toLowerCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                                if (StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) str7, false, 2, (Object) null)) {
                                }
                            }
                        }
                    }
                }
                String cover = wntlNovel.getCover();
                if (cover != null) {
                    if (StringsKt.startsWith$default(cover, "http", false, 2, (Object) null)) {
                        str5 = cover;
                    } else {
                        str5 = webNovelTranslationProvider.getMainUrl() + "/" + StringsKt.trimStart(cover, JsonPointer.SEPARATOR);
                    }
                }
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(webNovelTranslationProvider, str6, webNovelTranslationProvider.getMainUrl() + "/series/" + id, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$search$2$1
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
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, str5));
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:52:0x021b  */
    /* JADX WARN: Code duplicated, block: B:55:0x022e  */
    /* JADX WARN: Code duplicated, block: B:57:0x023a  */
    /* JADX WARN: Code duplicated, block: B:58:0x023e  */
    /* JADX WARN: Code duplicated, block: B:60:0x0244  */
    /* JADX WARN: Code duplicated, block: B:63:0x027d  */
    /* JADX WARN: Code duplicated, block: B:67:0x028d  */
    /* JADX WARN: Code duplicated, block: B:70:0x0297  */
    /* JADX WARN: Code duplicated, block: B:71:0x029f  */
    /* JADX WARN: Code duplicated, block: B:74:0x02cc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:80:0x0280 A[SYNTHETIC] */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        WebNovelTranslationProvider webNovelTranslationProvider;
        String str2;
        Object next;
        String str3;
        int i;
        String str4;
        String str5;
        String str6;
        String str7;
        Object obj;
        WntlNovel wntlNovel;
        String str8;
        WebNovelTranslationProvider webNovelTranslationProvider2;
        String str9;
        List<WntlChapter> chapters;
        List listEmptyList;
        List<String> statuses;
        String str10;
        ArrayList arrayList;
        String file;
        String title;
        String str11;
        ChapterData chapterDataNewChapterData$default;
        String str12 = str;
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
                String str13 = (String) anonymousClass1.L$2;
                String str14 = (String) anonymousClass1.L$1;
                WebNovelTranslationProvider webNovelTranslationProvider3 = (WebNovelTranslationProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str13;
                str12 = str14;
                webNovelTranslationProvider = webNovelTranslationProvider3;
            } else if (i2 == 2) {
                String str15 = (String) anonymousClass1.L$5;
                String str16 = (String) anonymousClass1.L$4;
                WntlNovel wntlNovel2 = (WntlNovel) anonymousClass1.L$3;
                String str17 = (String) anonymousClass1.L$2;
                String str18 = (String) anonymousClass1.L$1;
                WebNovelTranslationProvider webNovelTranslationProvider4 = (WebNovelTranslationProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str8 = str15;
                str6 = str16;
                str9 = str17;
                str12 = str18;
                webNovelTranslationProvider2 = webNovelTranslationProvider4;
                str5 = "/";
                str7 = "<get-mapper>(...)";
                obj = coroutine_suspended;
                wntlNovel = wntlNovel2;
                String text = ((NiceResponse) objNewStreamResponse$default).getText();
                ObjectMapper mapper = webNovelTranslationProvider2.getMapper();
                Intrinsics.checkNotNullExpressionValue(mapper, str7);
                chapters = ((WntlChaptersResponse) mapper.readValue(text, new TypeReference<WntlChaptersResponse>() { // from class: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$load$$inlined$readValue$2
                })).getChapters();
                if (chapters != null) {
                    arrayList = new ArrayList();
                    for (WntlChapter wntlChapter : chapters) {
                        file = wntlChapter.getFile();
                        if (file == null) {
                            str11 = str5;
                            chapterDataNewChapterData$default = null;
                        } else {
                            title = wntlChapter.getTitle();
                            if (title == null) {
                                title = "Chapter";
                            }
                            str11 = str5;
                            chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(webNovelTranslationProvider2, title, webNovelTranslationProvider2.getMainUrl() + "/api/chapter-content/" + str9 + str11 + file, false, null, 12, null);
                        }
                        if (chapterDataNewChapterData$default != null) {
                            arrayList.add(chapterDataNewChapterData$default);
                        }
                        str5 = str11;
                    }
                    listEmptyList = CollectionsKt.reversed(arrayList);
                    if (listEmptyList == null) {
                        listEmptyList = CollectionsKt.emptyList();
                    }
                } else {
                    listEmptyList = CollectionsKt.emptyList();
                }
                statuses = wntlNovel.getStatuses();
                if (statuses != null) {
                    str10 = (String) CollectionsKt.firstOrNull((List) statuses);
                } else {
                    str10 = null;
                }
                AnonymousClass2 anonymousClass2 = webNovelTranslationProvider2.new AnonymousClass2(str8, wntlNovel, str10, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(webNovelTranslationProvider2, str6, str12, listEmptyList, false, anonymousClass2, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
            } else {
                if (i2 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
            return objNewStreamResponse$default;
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        String strSubstringAfterLast$default = StringsKt.substringAfterLast$default(StringsKt.trimEnd(str12, JsonPointer.SEPARATOR), JsonPointer.SEPARATOR, (String) null, 2, (Object) null);
        String str19 = getMainUrl() + "/api/novels?page=1";
        Requests app = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str12;
        anonymousClass1.L$2 = strSubstringAfterLast$default;
        anonymousClass1.label = 1;
        Object obj2 = Requests.get$default(app, str19, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        if (obj2 == coroutine_suspended) {
            coroutine_suspended = coroutine_suspended;
            return coroutine_suspended;
        }
        coroutine_suspended = coroutine_suspended;
        webNovelTranslationProvider = this;
        str2 = strSubstringAfterLast$default;
        objNewStreamResponse$default = obj2;
        String text2 = ((NiceResponse) objNewStreamResponse$default).getText();
        ObjectMapper mapper2 = webNovelTranslationProvider.getMapper();
        Intrinsics.checkNotNullExpressionValue(mapper2, "<get-mapper>(...)");
        List<WntlNovel> novels = ((WntlNovelsResponse) mapper2.readValue(text2, new TypeReference<WntlNovelsResponse>() { // from class: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$load$$inlined$readValue$1
        })).getNovels();
        if (novels == null) {
            return null;
        }
        Iterator<T> it = novels.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((WntlNovel) next).getId(), str2));
        WntlNovel wntlNovel3 = (WntlNovel) next;
        if (wntlNovel3 == null) {
            return null;
        }
        String title2 = wntlNovel3.getTitle();
        String str20 = title2 == null ? str2 : title2;
        String cover = wntlNovel3.getCover();
        if (cover != null) {
            i = 2;
            if (StringsKt.startsWith$default(cover, "http", false, 2, (Object) null)) {
                str3 = "/";
            } else {
                str3 = "/";
                cover = webNovelTranslationProvider.getMainUrl() + str3 + StringsKt.trimStart(cover, JsonPointer.SEPARATOR);
            }
            str4 = cover;
        } else {
            str3 = "/";
            i = 2;
            str4 = null;
        }
        String str21 = webNovelTranslationProvider.getMainUrl() + "/api/chapters/" + str2;
        Requests app2 = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = webNovelTranslationProvider;
        anonymousClass1.L$1 = str12;
        anonymousClass1.L$2 = str2;
        anonymousClass1.L$3 = wntlNovel3;
        anonymousClass1.L$4 = str20;
        anonymousClass1.L$5 = str4;
        anonymousClass1.label = i;
        String str22 = str4;
        str5 = str3;
        str6 = str20;
        str7 = "<get-mapper>(...)";
        String str23 = str2;
        WebNovelTranslationProvider webNovelTranslationProvider5 = webNovelTranslationProvider;
        Object obj3 = Requests.get$default(app2, str21, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj = coroutine_suspended;
        if (obj3 == obj) {
            return obj;
        }
        wntlNovel = wntlNovel3;
        objNewStreamResponse$default = obj3;
        str8 = str22;
        webNovelTranslationProvider2 = webNovelTranslationProvider5;
        str9 = str23;
        String text3 = ((NiceResponse) objNewStreamResponse$default).getText();
        ObjectMapper mapper3 = webNovelTranslationProvider2.getMapper();
        Intrinsics.checkNotNullExpressionValue(mapper3, str7);
        chapters = ((WntlChaptersResponse) mapper3.readValue(text3, new TypeReference<WntlChaptersResponse>() { // from class: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$load$$inlined$readValue$2
        })).getChapters();
        if (chapters != null) {
            arrayList = new ArrayList();
            while (r2.hasNext()) {
                file = wntlChapter.getFile();
                if (file == null) {
                    str11 = str5;
                    chapterDataNewChapterData$default = null;
                } else {
                    title = wntlChapter.getTitle();
                    if (title == null) {
                        title = "Chapter";
                    }
                    str11 = str5;
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(webNovelTranslationProvider2, title, webNovelTranslationProvider2.getMainUrl() + "/api/chapter-content/" + str9 + str11 + file, false, null, 12, null);
                }
                if (chapterDataNewChapterData$default != null) {
                    arrayList.add(chapterDataNewChapterData$default);
                }
                str5 = str11;
            }
            listEmptyList = CollectionsKt.reversed(arrayList);
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
        } else {
            listEmptyList = CollectionsKt.emptyList();
        }
        statuses = wntlNovel.getStatuses();
        if (statuses != null) {
            str10 = (String) CollectionsKt.firstOrNull((List) statuses);
        } else {
            str10 = null;
        }
        AnonymousClass2 anonymousClass3 = webNovelTranslationProvider2.new AnonymousClass2(str8, wntlNovel, str10, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.L$2 = null;
        anonymousClass1.L$3 = null;
        anonymousClass1.L$4 = null;
        anonymousClass1.L$5 = null;
        anonymousClass1.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(webNovelTranslationProvider2, str6, str12, listEmptyList, false, anonymousClass3, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj) {
            return obj;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebNovelTranslationProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebNovelTranslationProvider$load$2", f = "WebNovelTranslationProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $cover;
        final /* synthetic */ WntlNovel $novel;
        final /* synthetic */ String $statusStr;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, WntlNovel wntlNovel, String str2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$novel = wntlNovel;
            this.$statusStr = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = WebNovelTranslationProvider.this.new AnonymousClass2(this.$cover, this.$novel, this.$statusStr, continuation);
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
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(WebNovelTranslationProvider.this, this.$cover));
            streamResponse.setSynopsis(this.$novel.getDescription());
            streamResponse.setAuthor(this.$novel.getAuthor());
            streamResponse.setTags(this.$novel.getGenres());
            MainAPIKt.setStatus(streamResponse, this.$statusStr);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C02171 c02171;
        if (continuation instanceof C02171) {
            c02171 = (C02171) continuation;
            if ((c02171.label & Integer.MIN_VALUE) != 0) {
                c02171.label -= Integer.MIN_VALUE;
            } else {
                c02171 = new C02171(continuation);
            }
        } else {
            c02171 = new C02171(continuation);
        }
        Object obj = c02171.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02171.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c02171.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c02171, 4094, null);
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
        List listSplit$default = StringsKt.split$default((CharSequence) ((NiceResponse) obj).getText(), new String[]{"\n\n"}, false, 0, 6, (Object) null);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default, 10));
        Iterator it = listSplit$default.iterator();
        while (it.hasNext()) {
            arrayList.add(StringsKt.trim((CharSequence) it.next()).toString());
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj3 : arrayList) {
            if (!StringsKt.isBlank((String) obj3)) {
                arrayList2.add(obj3);
            }
        }
        return CollectionsKt.joinToString$default(arrayList2, "\n", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.WebNovelTranslationProvider.loadHtml.4
            @Override // kotlin.jvm.functions.Function1
            public final CharSequence invoke(String it2) {
                Intrinsics.checkNotNullParameter(it2, "it");
                return "<p>" + StringsKt.replace$default(it2, "\n", "<br>", false, 4, (Object) null) + "</p>";
            }
        }, 30, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WebNovelTranslationProvider$WntlNovelsResponse;", "", "novels", "", "Lcom/lagradost/quicknovel/providers/WebNovelTranslationProvider$WntlNovel;", "(Ljava/util/List;)V", "getNovels", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class WntlNovelsResponse {
        private final List<WntlNovel> novels;

        /* JADX WARN: Multi-variable type inference failed */
        public WntlNovelsResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WntlNovelsResponse copy$default(WntlNovelsResponse wntlNovelsResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wntlNovelsResponse.novels;
            }
            return wntlNovelsResponse.copy(list);
        }

        public final List<WntlNovel> component1() {
            return this.novels;
        }

        public final WntlNovelsResponse copy(List<WntlNovel> novels) {
            return new WntlNovelsResponse(novels);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WntlNovelsResponse) && Intrinsics.areEqual(this.novels, ((WntlNovelsResponse) other).novels);
        }

        public int hashCode() {
            List<WntlNovel> list = this.novels;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "WntlNovelsResponse(novels=" + this.novels + ")";
        }

        public WntlNovelsResponse(List<WntlNovel> list) {
            this.novels = list;
        }

        public /* synthetic */ WntlNovelsResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("novels")
        public final List<WntlNovel> getNovels() {
            return this.novels;
        }
    }

    /* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\b\u0017\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001Bw\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0002\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\t\u0012\u0010\b\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\t\u0012\u0010\b\u0002\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\t¢\u0006\u0002\u0010\fJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010\u001c\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\tHÆ\u0003J\u0011\u0010\u001d\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\tHÆ\u0003J\u0011\u0010\u001e\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\tHÆ\u0003J{\u0010\u001f\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\t2\u0010\b\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\t2\u0010\b\u0002\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\tHÆ\u0001J\u0013\u0010 \u001a\u00020!2\b\u0010\"\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010#\u001a\u00020$HÖ\u0001J\t\u0010%\u001a\u00020\u0003HÖ\u0001R\u001b\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\t8\u0007¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R\u001b\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\t8\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000eR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0010R\u001b\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\t8\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000eR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0010¨\u0006&"}, d2 = {"Lcom/lagradost/quicknovel/providers/WebNovelTranslationProvider$WntlNovel;", "", "id", "", "title", "cover", "description", "author", "genres", "", "statuses", "altTitles", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V", "getAltTitles", "()Ljava/util/List;", "getAuthor", "()Ljava/lang/String;", "getCover", "getDescription", "getGenres", "getId", "getStatuses", "getTitle", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WntlNovel {
        private final List<String> altTitles;
        private final String author;
        private final String cover;
        private final String description;
        private final List<String> genres;
        private final String id;
        private final List<String> statuses;
        private final String title;

        public WntlNovel() {
            this(null, null, null, null, null, null, null, null, 255, null);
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
        public final String getCover() {
            return this.cover;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getAuthor() {
            return this.author;
        }

        public final List<String> component6() {
            return this.genres;
        }

        public final List<String> component7() {
            return this.statuses;
        }

        public final List<String> component8() {
            return this.altTitles;
        }

        public final WntlNovel copy(String id, String title, String cover, String description, String author, List<String> genres, List<String> statuses, List<String> altTitles) {
            return new WntlNovel(id, title, cover, description, author, genres, statuses, altTitles);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WntlNovel)) {
                return false;
            }
            WntlNovel wntlNovel = (WntlNovel) other;
            return Intrinsics.areEqual(this.id, wntlNovel.id) && Intrinsics.areEqual(this.title, wntlNovel.title) && Intrinsics.areEqual(this.cover, wntlNovel.cover) && Intrinsics.areEqual(this.description, wntlNovel.description) && Intrinsics.areEqual(this.author, wntlNovel.author) && Intrinsics.areEqual(this.genres, wntlNovel.genres) && Intrinsics.areEqual(this.statuses, wntlNovel.statuses) && Intrinsics.areEqual(this.altTitles, wntlNovel.altTitles);
        }

        public int hashCode() {
            String str = this.id;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.title;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.cover;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.description;
            int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.author;
            int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
            List<String> list = this.genres;
            int iHashCode6 = (iHashCode5 + (list == null ? 0 : list.hashCode())) * 31;
            List<String> list2 = this.statuses;
            int iHashCode7 = (iHashCode6 + (list2 == null ? 0 : list2.hashCode())) * 31;
            List<String> list3 = this.altTitles;
            return iHashCode7 + (list3 != null ? list3.hashCode() : 0);
        }

        public String toString() {
            return "WntlNovel(id=" + this.id + ", title=" + this.title + ", cover=" + this.cover + ", description=" + this.description + ", author=" + this.author + ", genres=" + this.genres + ", statuses=" + this.statuses + ", altTitles=" + this.altTitles + ")";
        }

        public WntlNovel(String str, String str2, String str3, String str4, String str5, List<String> list, List<String> list2, List<String> list3) {
            this.id = str;
            this.title = str2;
            this.cover = str3;
            this.description = str4;
            this.author = str5;
            this.genres = list;
            this.statuses = list2;
            this.altTitles = list3;
        }

        public /* synthetic */ WntlNovel(String str, String str2, String str3, String str4, String str5, List list, List list2, List list3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : str4, (i & 16) != 0 ? null : str5, (i & 32) != 0 ? null : list, (i & 64) != 0 ? null : list2, (i & 128) == 0 ? list3 : null);
        }

        @JsonProperty("id")
        public final String getId() {
            return this.id;
        }

        @JsonProperty("title")
        public final String getTitle() {
            return this.title;
        }

        @JsonProperty("cover")
        public final String getCover() {
            return this.cover;
        }

        @JsonProperty("description")
        public final String getDescription() {
            return this.description;
        }

        @JsonProperty("author")
        public final String getAuthor() {
            return this.author;
        }

        @JsonProperty("genre")
        public final List<String> getGenres() {
            return this.genres;
        }

        @JsonProperty(NotificationCompat.CATEGORY_STATUS)
        public final List<String> getStatuses() {
            return this.statuses;
        }

        @JsonProperty("alternate-title")
        public final List<String> getAltTitles() {
            return this.altTitles;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WebNovelTranslationProvider$WntlChaptersResponse;", "", "chapters", "", "Lcom/lagradost/quicknovel/providers/WebNovelTranslationProvider$WntlChapter;", "(Ljava/util/List;)V", "getChapters", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class WntlChaptersResponse {
        private final List<WntlChapter> chapters;

        /* JADX WARN: Multi-variable type inference failed */
        public WntlChaptersResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WntlChaptersResponse copy$default(WntlChaptersResponse wntlChaptersResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wntlChaptersResponse.chapters;
            }
            return wntlChaptersResponse.copy(list);
        }

        public final List<WntlChapter> component1() {
            return this.chapters;
        }

        public final WntlChaptersResponse copy(List<WntlChapter> chapters) {
            return new WntlChaptersResponse(chapters);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WntlChaptersResponse) && Intrinsics.areEqual(this.chapters, ((WntlChaptersResponse) other).chapters);
        }

        public int hashCode() {
            List<WntlChapter> list = this.chapters;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "WntlChaptersResponse(chapters=" + this.chapters + ")";
        }

        public WntlChaptersResponse(List<WntlChapter> list) {
            this.chapters = list;
        }

        public /* synthetic */ WntlChaptersResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("chapters")
        public final List<WntlChapter> getChapters() {
            return this.chapters;
        }
    }

    /* JADX INFO: compiled from: WebNovelTranslationProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B5\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\bJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\rJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J>\u0010\u0014\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0017\u0010\u0005\u001a\u0004\u0018\u00010\u00068\u0007¢\u0006\n\n\u0002\u0010\u000e\u001a\u0004\b\f\u0010\rR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\n¨\u0006\u001c"}, d2 = {"Lcom/lagradost/quicknovel/providers/WebNovelTranslationProvider$WntlChapter;", "", "title", "", "file", "number", "", "date", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;)V", "getDate", "()Ljava/lang/String;", "getFile", "getNumber", "()Ljava/lang/Float;", "Ljava/lang/Float;", "getTitle", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WebNovelTranslationProvider$WntlChapter;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WntlChapter {
        private final String date;
        private final String file;
        private final Float number;
        private final String title;

        public WntlChapter() {
            this(null, null, null, null, 15, null);
        }

        public static /* synthetic */ WntlChapter copy$default(WntlChapter wntlChapter, String str, String str2, Float f, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wntlChapter.title;
            }
            if ((i & 2) != 0) {
                str2 = wntlChapter.file;
            }
            if ((i & 4) != 0) {
                f = wntlChapter.number;
            }
            if ((i & 8) != 0) {
                str3 = wntlChapter.date;
            }
            return wntlChapter.copy(str, str2, f, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getFile() {
            return this.file;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Float getNumber() {
            return this.number;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getDate() {
            return this.date;
        }

        public final WntlChapter copy(String title, String file, Float number, String date) {
            return new WntlChapter(title, file, number, date);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WntlChapter)) {
                return false;
            }
            WntlChapter wntlChapter = (WntlChapter) other;
            return Intrinsics.areEqual(this.title, wntlChapter.title) && Intrinsics.areEqual(this.file, wntlChapter.file) && Intrinsics.areEqual((Object) this.number, (Object) wntlChapter.number) && Intrinsics.areEqual(this.date, wntlChapter.date);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.file;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            Float f = this.number;
            int iHashCode3 = (iHashCode2 + (f == null ? 0 : f.hashCode())) * 31;
            String str3 = this.date;
            return iHashCode3 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "WntlChapter(title=" + this.title + ", file=" + this.file + ", number=" + this.number + ", date=" + this.date + ")";
        }

        public WntlChapter(String str, String str2, Float f, String str3) {
            this.title = str;
            this.file = str2;
            this.number = f;
            this.date = str3;
        }

        public /* synthetic */ WntlChapter(String str, String str2, Float f, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : f, (i & 8) != 0 ? null : str3);
        }

        @JsonProperty("title")
        public final String getTitle() {
            return this.title;
        }

        @JsonProperty("file")
        public final String getFile() {
            return this.file;
        }

        @JsonProperty("number")
        public final Float getNumber() {
            return this.number;
        }

        @JsonProperty("date")
        public final String getDate() {
            return this.date;
        }
    }
}
