package com.lagradost.quicknovel.providers;

import androidx.appcompat.app.AppCompatDelegate;
import androidx.constraintlayout.widget.ConstraintLayout;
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
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: MtlNovelProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\t\u0018\u0000 *2\u00020\u0001:\u0001*B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\u0018\u001a\u0004\u0018\u00010\u000e2\b\u0010\u0019\u001a\u0004\u0018\u00010\u000eJ\u001c\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u001b0\u00142\u0006\u0010\u001c\u001a\u00020\u000eH\u0086@¢\u0006\u0002\u0010\u001dJ\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010\u0019\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001dJ\u0018\u0010 \u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0019\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001dJ4\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\b2\b\u0010$\u001a\u0004\u0018\u00010\u000e2\b\u0010%\u001a\u0004\u0018\u00010\u000e2\b\u0010&\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u0010'J\u001c\u0010(\u001a\b\u0012\u0004\u0012\u00020\u001b0\u00142\u0006\u0010)\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001dR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017¨\u0006+"}, d2 = {"Lcom/lagradost/quicknovel/providers/MtlNovelProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "tags", "", "Lkotlin/Pair;", "getTags", "()Ljava/util/List;", "fixImage", "url", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "slug", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "Companion", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class MtlNovelProvider extends MainAPI {
    private static final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
    private final String name = "MtlNovel";
    private final int iconId = R.drawable.icon_mtlnovel;
    private final String mainUrl = "https://mtlnovel.me";
    private final boolean hasMainPage = true;
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Action", "action"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Erciyuan", "erciyuan"), TuplesKt.to("Fan-Fiction", "fan-fiction"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Game", "game"), TuplesKt.to("Gender Bender", "gender-bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Martial Arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Military", "military"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School Life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shoujo Ai", "shoujo-ai"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Shounen Ai", "shounen-ai"), TuplesKt.to("Slice of Life", "slice-of-life"), TuplesKt.to("Smut", "smut"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Two-dimensional", "two-dimensional-novel"), TuplesKt.to("Urban Life", "urban-fiction"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("Yuri", "yuri")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MtlNovelProvider$getRelated$1, reason: invalid class name */
    /* JADX INFO: compiled from: MtlNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MtlNovelProvider", f = "MtlNovelProvider.kt", i = {0}, l = {164}, m = "getRelated", n = {"this"}, s = {"L$0"})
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
            return MtlNovelProvider.this.getRelated(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MtlNovelProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MtlNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MtlNovelProvider", f = "MtlNovelProvider.kt", i = {0, 0, 1, 1, 1, 1}, l = {128, 131, 139}, m = "load", n = {"this", "url", "this", "url", "document", "name"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3"})
    static final class C01161 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C01161(Continuation<? super C01161> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MtlNovelProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MtlNovelProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MtlNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MtlNovelProvider", f = "MtlNovelProvider.kt", i = {}, l = {AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY}, m = "loadHtml", n = {}, s = {})
    static final class C01171 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01171(Continuation<? super C01171> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MtlNovelProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MtlNovelProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MtlNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MtlNovelProvider", f = "MtlNovelProvider.kt", i = {0, 0}, l = {89}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01181 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01181(Continuation<? super C01181> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MtlNovelProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MtlNovelProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MtlNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MtlNovelProvider", f = "MtlNovelProvider.kt", i = {0}, l = {114}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01191 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01191(Continuation<? super C01191> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MtlNovelProvider.this.search(null, this);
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
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    public final String fixImage(String url) {
        if (url != null) {
            return StringsKt.replace$default(url, "https://mtlnovel.me/", "https://mtlnovel.me/wp-content/uploads/", false, 4, (Object) null);
        }
        return null;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01181 c01181;
        StringBuilder sbAppend;
        String str4;
        String string;
        final MtlNovelProvider mtlNovelProvider;
        if (continuation instanceof C01181) {
            c01181 = (C01181) continuation;
            if ((c01181.label & Integer.MIN_VALUE) != 0) {
                c01181.label -= Integer.MIN_VALUE;
            } else {
                c01181 = new C01181(continuation);
            }
        } else {
            c01181 = new C01181(continuation);
        }
        Object obj = c01181.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01181.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = str3;
            if (str5 == null || StringsKt.isBlank(str5)) {
                sbAppend = new StringBuilder().append(getMainUrl());
                str4 = "/list/?page=";
            } else {
                sbAppend = new StringBuilder().append(getMainUrl()).append("/category/").append(str3);
                str4 = "/?page=";
            }
            string = sbAppend.append(str4).append(i).toString();
            Requests app = MainActivity.INSTANCE.getApp();
            c01181.L$0 = this;
            c01181.L$1 = string;
            c01181.label = 1;
            obj = Requests.get$default(app, string, null, null, null, null, false, 0, null, 0L, null, false, null, c01181, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            mtlNovelProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            string = (String) c01181.L$1;
            mtlNovelProvider = (MtlNovelProvider) c01181.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.novel-box");
        Intrinsics.checkNotNull(elementsSelect);
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h3");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
            if (strText != null) {
                MtlNovelProvider mtlNovelProvider2 = mtlNovelProvider;
                Element elementSelectFirst2 = element.selectFirst("a");
                String strFixUrlNull = MainAPIKt.fixUrlNull(mtlNovelProvider2, elementSelectFirst2 != null ? elementSelectFirst2.attr("href") : null);
                if (strFixUrlNull == null) {
                    strFixUrlNull = "";
                }
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(mtlNovelProvider2, strText, strFixUrlNull, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.MtlNovelProvider$loadMainPage$returnValue$1$1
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
                        MtlNovelProvider mtlNovelProvider3 = this.this$0;
                        Element elementSelectFirst3 = element.selectFirst("img");
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(mtlNovelProvider3, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(string, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01171 c01171;
        if (continuation instanceof C01171) {
            c01171 = (C01171) continuation;
            if ((c01171.label & Integer.MIN_VALUE) != 0) {
                c01171.label -= Integer.MIN_VALUE;
            } else {
                c01171 = new C01171(continuation);
            }
        } else {
            c01171 = new C01171(continuation);
        }
        Object obj = c01171.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01171.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01171.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01171, 4094, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div.content.text-break");
        if (elementSelectFirst != null) {
            return elementSelectFirst.html();
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01191 c01191;
        final MtlNovelProvider mtlNovelProvider;
        if (continuation instanceof C01191) {
            c01191 = (C01191) continuation;
            if ((c01191.label & Integer.MIN_VALUE) != 0) {
                c01191.label -= Integer.MIN_VALUE;
            } else {
                c01191 = new C01191(continuation);
            }
        } else {
            c01191 = new C01191(continuation);
        }
        Object obj = c01191.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01191.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = getMainUrl() + "/search/?keyword=" + str;
            c01191.L$0 = this;
            c01191.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01191, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            mtlNovelProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            mtlNovelProvider = (MtlNovelProvider) c01191.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.novel-box");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            MtlNovelProvider mtlNovelProvider2 = mtlNovelProvider;
            Element elementSelectFirst = element.selectFirst("h3");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
            if (strText != null) {
                Intrinsics.checkNotNull(strText);
                Element elementSelectFirst2 = element.selectFirst("a");
                String strFixUrlNull = MainAPIKt.fixUrlNull(mtlNovelProvider2, elementSelectFirst2 != null ? elementSelectFirst2.attr("href") : null);
                if (strFixUrlNull != null) {
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(mtlNovelProvider2, strText, strFixUrlNull, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.MtlNovelProvider$search$2$1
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
                            MtlNovelProvider mtlNovelProvider3 = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(mtlNovelProvider3, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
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

    /* JADX WARN: Code duplicated, block: B:40:0x0165  */
    /* JADX WARN: Code duplicated, block: B:42:0x0173  */
    /* JADX WARN: Code duplicated, block: B:43:0x017b  */
    /* JADX WARN: Code duplicated, block: B:45:0x017e  */
    /* JADX WARN: Code duplicated, block: B:46:0x0180  */
    /* JADX WARN: Code duplicated, block: B:51:0x01c3 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:54:0x019b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:0x015f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C01161 c01161;
        String str2;
        Object obj;
        Object obj2;
        MtlNovelProvider mtlNovelProvider;
        Object obj3;
        String str3;
        Document document;
        String str4;
        MtlNovelProvider mtlNovelProvider2;
        ArrayList arrayList;
        Element elementSelectFirst;
        String strAttr;
        ChapterData chapterDataNewChapterData$default;
        if (continuation instanceof C01161) {
            c01161 = (C01161) continuation;
            if ((c01161.label & Integer.MIN_VALUE) != 0) {
                c01161.label -= Integer.MIN_VALUE;
            } else {
                c01161 = new C01161(continuation);
            }
        } else {
            c01161 = new C01161(continuation);
        }
        Object objNewStreamResponse$default = c01161.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01161.label;
        if (i != 0) {
            if (i == 1) {
                String str5 = (String) c01161.L$1;
                MtlNovelProvider mtlNovelProvider3 = (MtlNovelProvider) c01161.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                mtlNovelProvider = mtlNovelProvider3;
                obj = objNewStreamResponse$default;
                str2 = str5;
            } else if (i == 2) {
                String str6 = (String) c01161.L$3;
                Document document2 = (Document) c01161.L$2;
                String str7 = (String) c01161.L$1;
                mtlNovelProvider2 = (MtlNovelProvider) c01161.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj3 = coroutine_suspended;
                str4 = str6;
                document = document2;
                str3 = str7;
                Elements elementsSelect = ((NiceResponse) objNewStreamResponse$default).getDocument().select("p.update-box-chapter");
                Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                arrayList = new ArrayList();
                for (Element element : elementsSelect) {
                    elementSelectFirst = element.selectFirst("a");
                    if (elementSelectFirst != null) {
                        strAttr = elementSelectFirst.attr("href");
                    } else {
                        strAttr = null;
                    }
                    if (strAttr == null) {
                        chapterDataNewChapterData$default = null;
                    } else {
                        Intrinsics.checkNotNull(strAttr);
                        String strText = element.text();
                        Intrinsics.checkNotNull(strText);
                        chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(mtlNovelProvider2, strText, strAttr, false, null, 12, null);
                    }
                    if (chapterDataNewChapterData$default != null) {
                        arrayList.add(chapterDataNewChapterData$default);
                    }
                }
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(document, mtlNovelProvider2, str3, null);
                c01161.L$0 = null;
                c01161.L$1 = null;
                c01161.L$2 = null;
                c01161.L$3 = null;
                c01161.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(mtlNovelProvider2, str4, str3, arrayList, false, anonymousClass2, c01161, 8, null);
                if (objNewStreamResponse$default == obj3) {
                    return obj3;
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
        c01161.L$0 = this;
        str2 = str;
        c01161.L$1 = str2;
        c01161.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01161, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        mtlNovelProvider = this;
        Document document3 = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst2 = document3.selectFirst("h5");
        String strText2 = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
        if (strText2 == null) {
            return null;
        }
        Regex regex = new Regex("(?<=\\?slug=)([^']+)");
        String string = document3.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        MatchResult matchResultFind$default = Regex.find$default(regex, string, 0, 2, null);
        String value = matchResultFind$default != null ? matchResultFind$default.getValue() : null;
        Requests app2 = MainActivity.INSTANCE.getApp();
        String str8 = mtlNovelProvider.getMainUrl() + "/ajax/chapters/?slug=" + value;
        c01161.L$0 = mtlNovelProvider;
        c01161.L$1 = str2;
        c01161.L$2 = document3;
        c01161.L$3 = strText2;
        c01161.label = 2;
        String str9 = strText2;
        MtlNovelProvider mtlNovelProvider4 = mtlNovelProvider;
        Object obj4 = Requests.get$default(app2, str8, null, null, null, null, false, 0, null, 0L, null, false, null, c01161, 4094, null);
        obj3 = obj2;
        if (obj4 == obj3) {
            return obj3;
        }
        str3 = str2;
        objNewStreamResponse$default = obj4;
        document = document3;
        str4 = str9;
        mtlNovelProvider2 = mtlNovelProvider4;
        Elements elementsSelect2 = ((NiceResponse) objNewStreamResponse$default).getDocument().select("p.update-box-chapter");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        arrayList = new ArrayList();
        while (r1.hasNext()) {
            elementSelectFirst = element.selectFirst("a");
            if (elementSelectFirst != null) {
                strAttr = elementSelectFirst.attr("href");
            } else {
                strAttr = null;
            }
            if (strAttr == null) {
                chapterDataNewChapterData$default = null;
            } else {
                Intrinsics.checkNotNull(strAttr);
                String strText3 = element.text();
                Intrinsics.checkNotNull(strText3);
                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(mtlNovelProvider2, strText3, strAttr, false, null, 12, null);
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        AnonymousClass2 anonymousClass3 = new AnonymousClass2(document, mtlNovelProvider2, str3, null);
        c01161.L$0 = null;
        c01161.L$1 = null;
        c01161.L$2 = null;
        c01161.L$3 = null;
        c01161.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(mtlNovelProvider2, str4, str3, arrayList, false, anonymousClass3, c01161, 8, null);
        if (objNewStreamResponse$default == obj3) {
            return obj3;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.MtlNovelProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: MtlNovelProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.MtlNovelProvider$load$2", f = "MtlNovelProvider.kt", i = {}, l = {157}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        final /* synthetic */ String $url;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ MtlNovelProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Document document, MtlNovelProvider mtlNovelProvider, String str, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$document = document;
            this.this$0 = mtlNovelProvider;
            this.$url = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$document, this.this$0, this.$url, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            ArrayList arrayList;
            StreamResponse streamResponse;
            String strText;
            String string;
            Elements elementsSelect;
            Element elementSelectFirst;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                StreamResponse streamResponse2 = (StreamResponse) this.L$0;
                Elements elementsSelect2 = this.$document.select("div.m-card li");
                Intrinsics.checkNotNull(elementsSelect2);
                Elements elements = elementsSelect2;
                Element element = (Element) CollectionsKt.getOrNull(elements, 2);
                streamResponse2.setAuthor((element == null || (elementSelectFirst = element.selectFirst("pull-right")) == null) ? null : elementSelectFirst.text());
                MtlNovelProvider mtlNovelProvider = this.this$0;
                Element elementSelectFirst2 = this.$document.selectFirst("div.content-main-image img");
                streamResponse2.setPosterUrl(MainAPIKt.fixUrlNull(mtlNovelProvider, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
                Element element2 = (Element) CollectionsKt.getOrNull(elements, 3);
                if (element2 == null || (elementsSelect = element2.select("a")) == null) {
                    arrayList = null;
                } else {
                    Elements elements2 = elementsSelect;
                    ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements2, 10));
                    Iterator<Element> it = elements2.iterator();
                    while (it.hasNext()) {
                        arrayList2.add(it.next().text());
                    }
                    arrayList = arrayList2;
                }
                streamResponse2.setTags(arrayList);
                Element elementSelectFirst3 = this.$document.selectFirst("div.m-card.text-break");
                streamResponse2.setSynopsis(elementSelectFirst3 != null ? elementSelectFirst3.ownText() : null);
                streamResponse2.setPeopleVoted(Boxing.boxInt(0));
                Element elementSelectFirst4 = this.$document.selectFirst("span.rating");
                streamResponse2.setRating((elementSelectFirst4 == null || (strText = elementSelectFirst4.text()) == null || (string = StringsKt.trim((CharSequence) strText).toString()) == null) ? null : Boxing.boxInt((int) (Float.parseFloat(string) * 200)));
                this.L$0 = streamResponse2;
                this.label = 1;
                Object related = this.this$0.getRelated(StringsKt.removeSuffix(StringsKt.substringAfter$default(this.$url, "info/", (String) null, 2, (Object) null), (CharSequence) "/"), this);
                if (related == coroutine_suspended) {
                    return coroutine_suspended;
                }
                streamResponse = streamResponse2;
                obj = related;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                streamResponse = (StreamResponse) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            streamResponse.setRelated((List) obj);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object getRelated(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        final MtlNovelProvider mtlNovelProvider;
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
            String str2 = getMainUrl() + "/ajax/list/?type=related&slug=" + str;
            Requests app = MainActivity.INSTANCE.getApp();
            anonymousClass1.L$0 = this;
            anonymousClass1.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            mtlNovelProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            mtlNovelProvider = (MtlNovelProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.novel-box");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst2 = element.selectFirst("h3");
                String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(mtlNovelProvider, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.MtlNovelProvider$getRelated$2$1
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
                            MtlNovelProvider mtlNovelProvider2 = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(mtlNovelProvider2, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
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
}
