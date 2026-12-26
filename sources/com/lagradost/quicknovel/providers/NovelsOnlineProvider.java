package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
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
import java.util.Iterator;
import java.util.List;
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
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: NovelsOnlineProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001dJ\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u001c\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001dJ4\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\b2\b\u0010\"\u001a\u0004\u0018\u00010\u000e2\b\u0010#\u001a\u0004\u0018\u00010\u000e2\b\u0010$\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u0010%J\u001c\u0010&\u001a\b\u0012\u0004\u0012\u00020'0\u00142\u0006\u0010(\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001dR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0014\u0010\u0018\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0006¨\u0006)"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "tags", "", "Lkotlin/Pair;", "getTags", "()Ljava/util/List;", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NovelsOnlineProvider extends MainAPI {
    private final String name = "NovelsOnline";
    private final int iconId = R.drawable.icon_novelsonline;
    private final String mainUrl = "https://novelsonline.org";
    private final boolean hasMainPage = true;
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;
    private final boolean usesCloudFlareKiller = true;
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Action", "action"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Celebrity", "celebrity"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Gender Bender", "gender-bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Martial Arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School Life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shotacon", "shotacon"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shoujo Ai", "shoujo-ai"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Shounen Ai", "shounen-ai"), TuplesKt.to("Slice of Life", "slice-of-life"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("Yuri", "yuri")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelsOnlineProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: NovelsOnlineProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider", f = "NovelsOnlineProvider.kt", i = {0, 0}, l = {112, 119}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return NovelsOnlineProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelsOnlineProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelsOnlineProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider", f = "NovelsOnlineProvider.kt", i = {}, l = {90}, m = "loadHtml", n = {}, s = {})
    static final class C01551 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01551(Continuation<? super C01551> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelsOnlineProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelsOnlineProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelsOnlineProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider", f = "NovelsOnlineProvider.kt", i = {0, 0}, l = {72}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01561 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01561(Continuation<? super C01561> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelsOnlineProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelsOnlineProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelsOnlineProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider", f = "NovelsOnlineProvider.kt", i = {0}, l = {97}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01571 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01571(Continuation<? super C01571> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelsOnlineProvider.this.search(null, this);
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

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01561 c01561;
        StringBuilder sbAppend;
        String str4;
        String string;
        NovelsOnlineProvider novelsOnlineProvider;
        if (continuation instanceof C01561) {
            c01561 = (C01561) continuation;
            if ((c01561.label & Integer.MIN_VALUE) != 0) {
                c01561.label -= Integer.MIN_VALUE;
            } else {
                c01561 = new C01561(continuation);
            }
        } else {
            c01561 = new C01561(continuation);
        }
        Object obj = c01561.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01561.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = str3;
            if (str5 == null || StringsKt.isBlank(str5)) {
                sbAppend = new StringBuilder().append(getMainUrl());
                str4 = "/top-novel/";
            } else {
                sbAppend = new StringBuilder().append(getMainUrl()).append("/category/").append(str3);
                str4 = "/";
            }
            string = sbAppend.append(str4).append(i).toString();
            Requests app = MainActivity.INSTANCE.getApp();
            c01561.L$0 = this;
            c01561.L$1 = string;
            c01561.label = 1;
            obj = Requests.get$default(app, string, null, null, null, null, false, 0, null, 0L, null, false, null, c01561, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelsOnlineProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            string = (String) c01561.L$1;
            novelsOnlineProvider = (NovelsOnlineProvider) c01561.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.top-novel-block");
        Intrinsics.checkNotNull(elementsSelect);
        Elements elements = elementsSelect;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
        for (final Element element : elements) {
            Element elementSelectFirst = element.selectFirst("div.top-novel-header > h2 > a");
            Intrinsics.checkNotNull(elementSelectFirst);
            String strText = elementSelectFirst.text();
            Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
            String strAttr = elementSelectFirst.attr("href");
            Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
            arrayList.add(MainAPIKt.newSearchResponse$default(novelsOnlineProvider, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelsOnlineProvider$loadMainPage$list$1$1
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
                    Element elementSelectFirst2 = element.selectFirst("div.top-novel-content > div.top-novel-cover > a > img");
                    Intrinsics.checkNotNull(elementSelectFirst2);
                    newSearchResponse.setPosterUrl(elementSelectFirst2.attr("src"));
                }
            }, 4, null));
        }
        return new HeadMainPageResponse(string, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01551 c01551;
        if (continuation instanceof C01551) {
            c01551 = (C01551) continuation;
            if ((c01551.label & Integer.MIN_VALUE) != 0) {
                c01551.label -= Integer.MIN_VALUE;
            } else {
                c01551 = new C01551(continuation);
            }
        } else {
            c01551 = new C01551(continuation);
        }
        Object obj = c01551.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01551.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01551.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01551, 4094, null);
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
        Element elementSelectFirst = Jsoup.parse(StringsKt.replace$default(((NiceResponse) obj).getText(), "Your browser does not support JavaScript!", "", false, 4, (Object) null)).selectFirst("#contentall");
        Intrinsics.checkNotNull(elementSelectFirst);
        return elementSelectFirst.html();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01571 c01571;
        NovelsOnlineProvider novelsOnlineProvider;
        if (continuation instanceof C01571) {
            c01571 = (C01571) continuation;
            if ((c01571.label & Integer.MIN_VALUE) != 0) {
                c01571.label -= Integer.MIN_VALUE;
            } else {
                c01571 = new C01571(continuation);
            }
        } else {
            c01571 = new C01571(continuation);
        }
        Object objPost$default = c01571.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01571.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objPost$default);
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = getMainUrl() + "/sResults.php";
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to("q", str));
            c01571.L$0 = this;
            c01571.label = 1;
            objPost$default = Requests.post$default(app, str2, null, null, null, null, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c01571, 65502, null);
            if (objPost$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelsOnlineProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelsOnlineProvider = (NovelsOnlineProvider) c01571.L$0;
            ResultKt.throwOnFailure(objPost$default);
        }
        Elements elementsSelect = ((NiceResponse) objPost$default).getDocument().select("li");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            NovelsOnlineProvider novelsOnlineProvider2 = novelsOnlineProvider;
            String strText = element.text();
            Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
            Element elementSelectFirst = element.selectFirst("a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelsOnlineProvider2, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelsOnlineProvider$search$2$1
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
                        Element elementSelectFirst2 = element.selectFirst("img");
                        newSearchResponse.setPosterUrl(elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null);
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        NovelsOnlineProvider novelsOnlineProvider;
        String str2;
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
                novelsOnlineProvider = (NovelsOnlineProvider) anonymousClass1.L$0;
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
        novelsOnlineProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj2;
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst = document.selectFirst("h1");
        Intrinsics.checkNotNull(elementSelectFirst);
        String strText = elementSelectFirst.text();
        Elements elementsSelect = document.select("ul.chapter-chs > li > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Elements elements = elementsSelect;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
        for (Element element : elements) {
            String strText2 = element.text();
            Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
            String strAttr = element.attr("href");
            Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
            arrayList.add(MainAPIKt.newChapterData$default(novelsOnlineProvider, strText2, strAttr, false, null, 12, null));
        }
        Intrinsics.checkNotNull(strText);
        AnonymousClass2 anonymousClass2 = new AnonymousClass2(document, novelsOnlineProvider, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelsOnlineProvider, strText, str2, arrayList, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelsOnlineProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: NovelsOnlineProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider$load$2", f = "NovelsOnlineProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ NovelsOnlineProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Document document, NovelsOnlineProvider novelsOnlineProvider, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$document = document;
            this.this$0 = novelsOnlineProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$document, this.this$0, continuation);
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
            String strText;
            Float floatOrNull;
            Elements elementsSelect;
            Elements elementsSelect2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            Element elementSelectFirst = this.$document.selectFirst("div.novel-details > div:nth-child(5) > div.novel-detail-body");
            streamResponse.setAuthor((elementSelectFirst == null || (elementsSelect2 = elementSelectFirst.select("li")) == null) ? null : CollectionsKt.joinToString$default(elementsSelect2, null, null, null, 0, null, new Function1<Element, CharSequence>() { // from class: com.lagradost.quicknovel.providers.NovelsOnlineProvider.load.2.1
                @Override // kotlin.jvm.functions.Function1
                public final CharSequence invoke(Element element) {
                    String strText2 = element.text();
                    Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                    return strText2;
                }
            }, 31, null));
            Element elementSelectFirst2 = this.$document.selectFirst("div.novel-details > div:nth-child(2) > div.novel-detail-body");
            if (elementSelectFirst2 == null || (elementsSelect = elementSelectFirst2.select("li")) == null) {
                arrayList = null;
            } else {
                Elements elements = elementsSelect;
                ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
                Iterator<Element> it = elements.iterator();
                while (it.hasNext()) {
                    arrayList2.add(it.next().text());
                }
                arrayList = arrayList2;
            }
            streamResponse.setTags(arrayList);
            Element elementSelectFirst3 = this.$document.selectFirst("div.novel-right > div > div:nth-child(6) > div.novel-detail-body");
            streamResponse.setRating((elementSelectFirst3 == null || (strText = elementSelectFirst3.text()) == null || (floatOrNull = StringsKt.toFloatOrNull(strText)) == null) ? null : Boxing.boxInt(MathKt.roundToInt(floatOrNull.floatValue() * 100)));
            Element elementSelectFirst4 = this.$document.selectFirst("div.novel-right > div > div:nth-child(1) > div.novel-detail-body");
            streamResponse.setSynopsis(elementSelectFirst4 != null ? elementSelectFirst4.text() : null);
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, this.$document.select("div.novel-left > div.novel-cover > a > img").attr("src")));
            return Unit.INSTANCE;
        }
    }
}
