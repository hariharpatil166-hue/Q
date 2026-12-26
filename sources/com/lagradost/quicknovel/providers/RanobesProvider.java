package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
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
import com.lagradost.quicknovel.UserReview;
import com.lagradost.quicknovel.common.R;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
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
import kotlin.random.Random;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: RanobesProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\f\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u0000 ;2\u00020\u0001:\u0001;B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010\"\u001a\b\u0012\u0004\u0012\u00020#0\u001c2\u0006\u0010$\u001a\u00020%H\u0002J\u0016\u0010&\u001a\b\u0012\u0004\u0012\u00020'0\u001c2\u0006\u0010(\u001a\u00020%H\u0002J\u0018\u0010)\u001a\u0004\u0018\u00010*2\u0006\u0010+\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010,J\u0018\u0010-\u001a\u0004\u0018\u00010\u00052\u0006\u0010+\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010,J4\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020\u000f2\b\u00101\u001a\u0004\u0018\u00010\u00052\b\u00102\u001a\u0004\u0018\u00010\u00052\b\u00103\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u00104J,\u00105\u001a\b\u0012\u0004\u0012\u0002060\u001c2\u0006\u0010+\u001a\u00020\u00052\u0006\u00100\u001a\u00020\u000f2\u0006\u00107\u001a\u00020\tH\u0096@¢\u0006\u0002\u00108J\u001c\u00109\u001a\b\u0012\u0004\u0012\u00020'0\u001c2\u0006\u0010:\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010,R \u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00048BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0006\u0010\u0007R\u0014\u0010\b\u001a\u00020\tX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0014\u0010\f\u001a\u00020\tX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0014\u0010\u000e\u001a\u00020\u000fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0014\u0010\u0012\u001a\u00020\u000fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011R\u0014\u0010\u0014\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0014\u0010\u0017\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0016R\u0014\u0010\u0019\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u001a\u0010\u0016R&\u0010\u001b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001d0\u001cX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001fR\u0014\u0010 \u001a\u00020\tX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u000b¨\u0006<"}, d2 = {"Lcom/lagradost/quicknovel/providers/RanobesProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "baseHeaders", "", "", "getBaseHeaders", "()Ljava/util/Map;", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "randomUserAgent", "getRandomUserAgent", "tags", "", "Lkotlin/Pair;", "getTags", "()Ljava/util/List;", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "getChapters", "Lcom/lagradost/quicknovel/ChapterData;", "document", "Lorg/jsoup/nodes/Document;", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "dc", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "Companion", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class RanobesProvider extends MainAPI {
    private static final List<String> USER_AGENTS = CollectionsKt.listOf((Object[]) new String[]{"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36", "Mozilla/5.0 (Macintosh; Intel Mac OS X 14_4_1) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4.1 Safari/605.1.15", "Mozilla/5.0 (X11; Linux x86_64; rv:125.0) Gecko/20100101 Firefox/125.0", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 Edg/124.0.0.0"});
    private final String name = "Ranobes";
    private final String mainUrl = "https://ranobes.top";
    private final int iconId = R.drawable.icon_ranobes;
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;
    private final boolean usesCloudFlareKiller = true;
    private final boolean hasMainPage = true;
    private final boolean hasReviews = true;
    private final List<Pair<String, String>> tags = CollectionsKt.plus((Collection) CollectionsKt.listOf(TuplesKt.to("All", "")), (Iterable) CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Action", "Action"), TuplesKt.to("Adventure", "Adventure"), TuplesKt.to("Comedy", "Comedy"), TuplesKt.to("Drama", "Drama"), TuplesKt.to("Ecchi", "Ecchi"), TuplesKt.to("Fantasy", "Fantasy"), TuplesKt.to("Game", "Game"), TuplesKt.to("Gender Bender", "Gender%20Bender"), TuplesKt.to("Harem", "Harem"), TuplesKt.to("Josei", "Josei"), TuplesKt.to("Historical", "Historical"), TuplesKt.to("Horror", "Horror"), TuplesKt.to("Martial Arts", "Martial%20Arts"), TuplesKt.to("Mature", "Mature"), TuplesKt.to("Mecha", "Mecha"), TuplesKt.to("Mystery", "Mystery"), TuplesKt.to("Psychological", "Psychological"), TuplesKt.to("Romance", "Romance"), TuplesKt.to("School Life", "School%20Life"), TuplesKt.to("Sci-fi", "Sci-fi"), TuplesKt.to("Seinen", "Seinen"), TuplesKt.to("Shoujo", "Shoujo"), TuplesKt.to("Shounen", "Shounen"), TuplesKt.to("Slice of Life", "Slice%20of%20Life"), TuplesKt.to("Shounen Ai", "Shounen%20Ai"), TuplesKt.to("Sports", "Sports"), TuplesKt.to("Supernatural", "Supernatural"), TuplesKt.to("Smut", "Smut"), TuplesKt.to("Tragedy", "Tragedy"), TuplesKt.to("Xianxia", "Xianxia"), TuplesKt.to("Xuanhuan", "Xuanhuan"), TuplesKt.to("Wuxia", "Wuxia"), TuplesKt.to("Yaoi", "Yaoi")}));

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RanobesProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: RanobesProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RanobesProvider", f = "RanobesProvider.kt", i = {0, 0}, l = {132, 141}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return RanobesProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RanobesProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RanobesProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RanobesProvider", f = "RanobesProvider.kt", i = {}, l = {HttpStatusCodesKt.HTTP_CREATED}, m = "loadHtml", n = {}, s = {})
    static final class C01641 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01641(Continuation<? super C01641> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return RanobesProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RanobesProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RanobesProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RanobesProvider", f = "RanobesProvider.kt", i = {0, 0}, l = {87}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01651 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01651(Continuation<? super C01651> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return RanobesProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RanobesProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RanobesProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RanobesProvider", f = "RanobesProvider.kt", i = {0}, l = {173}, m = "loadReviews", n = {"this"}, s = {"L$0"})
    static final class C01661 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01661(Continuation<? super C01661> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return RanobesProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RanobesProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RanobesProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RanobesProvider", f = "RanobesProvider.kt", i = {0}, l = {211}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01671 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01671(Continuation<? super C01671> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return RanobesProvider.this.search(null, this);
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
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasReviews() {
        return this.hasReviews;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    private final String getRandomUserAgent() {
        return (String) CollectionsKt.random(USER_AGENTS, Random.INSTANCE);
    }

    private final Map<String, String> getBaseHeaders() {
        return MapsKt.mapOf(TuplesKt.to("User-Agent", getRandomUserAgent()));
    }

    /* JADX WARN: Code duplicated, block: B:42:0x013e  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01651 c01651;
        String string;
        final RanobesProvider ranobesProvider;
        SearchResponse searchResponseNewSearchResponse$default;
        String str4 = str3;
        if (continuation instanceof C01651) {
            c01651 = (C01651) continuation;
            if ((c01651.label & Integer.MIN_VALUE) != 0) {
                c01651.label -= Integer.MIN_VALUE;
            } else {
                c01651 = new C01651(continuation);
            }
        } else {
            c01651 = new C01651(continuation);
        }
        Object obj = c01651.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01651.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = str4;
            if (str5 == null || StringsKt.isBlank(str5) || Intrinsics.areEqual(str4, "All")) {
                str4 = null;
            }
            if (str4 == null) {
                string = (i <= 1 ? new StringBuilder().append(getMainUrl()).append("/novels/") : new StringBuilder().append(getMainUrl()).append("/novels/page/").append(i).append("/")).toString();
            } else {
                string = (i <= 1 ? new StringBuilder().append(getMainUrl()).append("/tags/genre/").append(str4) : new StringBuilder().append(getMainUrl()).append("/tags/genre/").append(str4).append("/page/").append(i)).append("/").toString();
            }
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> baseHeaders = getBaseHeaders();
            c01651.L$0 = this;
            c01651.L$1 = string;
            c01651.label = 1;
            obj = Requests.get$default(app, string, baseHeaders, null, null, null, false, 0, null, 0L, null, false, null, c01651, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            ranobesProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            string = (String) c01651.L$1;
            ranobesProvider = (RanobesProvider) c01651.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.short-cont, article.story, div.story");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h2.title > a, h2 > a, a.title");
            if (elementSelectFirst == null) {
                searchResponseNewSearchResponse$default = null;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String string2 = StringsKt.trim((CharSequence) strText).toString();
                String str6 = string2.length() > 0 ? string2 : null;
                if (str6 == null) {
                    searchResponseNewSearchResponse$default = null;
                } else {
                    String strAttr = elementSelectFirst.attr("href");
                    Intrinsics.checkNotNull(strAttr);
                    if (!(!StringsKt.isBlank(strAttr))) {
                        strAttr = null;
                    }
                    if (strAttr == null) {
                        searchResponseNewSearchResponse$default = null;
                    } else {
                        RanobesProvider ranobesProvider2 = ranobesProvider;
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(ranobesProvider2, str6, MainAPIKt.fixUrl(ranobesProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.RanobesProvider$loadMainPage$returnValue$1$1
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
                                String strAttr2;
                                String strReplace$default;
                                String strReplace$default2;
                                String strReplace$default3;
                                Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                                RanobesProvider ranobesProvider3 = this.this$0;
                                Element elementSelectFirst2 = element.selectFirst("div.cont.showcont > div > a > figure, figure");
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(ranobesProvider3, (elementSelectFirst2 == null || (strAttr2 = elementSelectFirst2.attr("style")) == null || (strReplace$default = StringsKt.replace$default(strAttr2, "background-image: url(", "", false, 4, (Object) null)) == null || (strReplace$default2 = StringsKt.replace$default(strReplace$default, ");", "", false, 4, (Object) null)) == null || (strReplace$default3 = StringsKt.replace$default(strReplace$default2, "'", "", false, 4, (Object) null)) == null) ? null : StringsKt.replace$default(strReplace$default3, "\"", "", false, 4, (Object) null)));
                            }
                        }, 4, null);
                    }
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (hashSet.add(((SearchResponse) obj2).getUrl())) {
                arrayList2.add(obj2);
            }
        }
        return new HeadMainPageResponse(string, arrayList2);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0044  */
    private final List<ChapterData> getChapters(Document document) {
        int iIntValue;
        ChapterData chapterDataNewChapterData$default;
        String strText;
        Integer intOrNull;
        RanobesProvider ranobesProvider = this;
        Element elementSelectFirst = document.selectFirst("a.read-continue");
        String strFixUrlNull = MainAPIKt.fixUrlNull(ranobesProvider, elementSelectFirst != null ? elementSelectFirst.attr("href") : null);
        Element elementSelectFirst2 = document.selectFirst("li[title*=\"division of chapters\"] span, .chapters-info span");
        if (elementSelectFirst2 == null || (strText = elementSelectFirst2.text()) == null) {
            iIntValue = 0;
        } else {
            String strReplace = new Regex("[^0-9]").replace(strText, "");
            if (strReplace == null || (intOrNull = StringsKt.toIntOrNull(strReplace)) == null) {
                iIntValue = 0;
            } else {
                iIntValue = intOrNull.intValue();
            }
        }
        if (iIntValue > 25 && strFixUrlNull != null) {
            IntRange intRangeUntil = RangesKt.until(0, iIntValue);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(intRangeUntil, 10));
            Iterator<Integer> it = intRangeUntil.iterator();
            while (it.hasNext()) {
                int iNextInt = ((IntIterator) it).nextInt();
                arrayList.add(MainAPIKt.newChapterData$default(ranobesProvider, "Chapter " + (iNextInt + 1), strFixUrlNull + "-------" + iNextInt + "-------" + iIntValue, false, null, 12, null));
            }
            return arrayList;
        }
        Elements elementsSelect = document.select("ul.chapters-scroll-list li, #dle-content a[href*=\"/chapters/\"]");
        Intrinsics.checkNotNull(elementsSelect);
        if (!(!elementsSelect.isEmpty())) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList2 = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst3 = element.selectFirst("a");
            if (elementSelectFirst3 != null) {
                element = elementSelectFirst3;
            }
            String strAttr = element.attr("href");
            String strAttr2 = element.attr("title");
            if (strAttr2.length() == 0) {
                strAttr2 = element.text();
            }
            String str = strAttr2;
            Intrinsics.checkNotNull(strAttr);
            if (!StringsKt.isBlank(strAttr)) {
                Intrinsics.checkNotNull(str);
                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(ranobesProvider, str, MainAPIKt.fixUrl(ranobesProvider, strAttr), false, null, 12, null);
            } else {
                chapterDataNewChapterData$default = null;
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList2.add(chapterDataNewChapterData$default);
            }
        }
        return arrayList2;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String str2;
        Object obj;
        Object obj2;
        RanobesProvider ranobesProvider;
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
                RanobesProvider ranobesProvider2 = (RanobesProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                ranobesProvider = ranobesProvider2;
                obj = objNewStreamResponse$default;
                str2 = str3;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        Map<String, String> baseHeaders = getBaseHeaders();
        anonymousClass1.L$0 = this;
        str2 = str;
        anonymousClass1.L$1 = str2;
        anonymousClass1.label = 1;
        obj = Requests.get$default(app, str, baseHeaders, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        ranobesProvider = this;
        Document document = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst = document.selectFirst("h1.title");
        String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
        if (strText == null) {
            return null;
        }
        Element elementSelectFirst2 = document.selectFirst("span[itemprop=author] a");
        String strText2 = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
        Element elementSelectFirst3 = document.selectFirst("div.moreless");
        String strText3 = elementSelectFirst3 != null ? elementSelectFirst3.text() : null;
        RanobesProvider ranobesProvider3 = ranobesProvider;
        Element elementSelectFirst4 = document.selectFirst("div.poster a img");
        String strFixUrlNull = MainAPIKt.fixUrlNull(ranobesProvider3, elementSelectFirst4 != null ? elementSelectFirst4.attr("src") : null);
        List<ChapterData> chapters = ranobesProvider.getChapters(document);
        String strFixUrl = MainAPIKt.fixUrl(ranobesProvider3, str2);
        AnonymousClass2 anonymousClass2 = new AnonymousClass2(strText2, strFixUrlNull, strText3, document, ranobesProvider, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(ranobesProvider3, strText, strFixUrl, chapters, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj2 ? obj2 : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RanobesProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: RanobesProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RanobesProvider$load$2", f = "RanobesProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ Document $document;
        final /* synthetic */ String $posterUrl;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ RanobesProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, String str3, Document document, RanobesProvider ranobesProvider, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$author = str;
            this.$posterUrl = str2;
            this.$synopsis = str3;
            this.$document = document;
            this.this$0 = ranobesProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$author, this.$posterUrl, this.$synopsis, this.$document, this.this$0, continuation);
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
            streamResponse.setAuthor(this.$author);
            streamResponse.setPosterUrl(this.$posterUrl);
            streamResponse.setSynopsis(this.$synopsis);
            Elements elementsSelect = this.$document.select("div.tag-list a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            Elements elements = elementsSelect;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
            Iterator<Element> it = elements.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().text());
            }
            streamResponse.setTags(arrayList);
            StreamResponse streamResponse2 = streamResponse;
            Element elementSelectFirst = this.$document.selectFirst("span.status");
            MainAPIKt.setStatus(streamResponse2, elementSelectFirst != null ? elementSelectFirst.text() : null);
            streamResponse.setRelated(this.this$0.getRelated(this.$document));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<SearchResponse> getRelated(Document dc) {
        Elements elementsSelect = dc.select("div.related-content > div.short-cont");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst2 = element.selectFirst("h2.title");
                String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    RanobesProvider ranobesProvider = this;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(ranobesProvider, strText, MainAPIKt.fixUrl(ranobesProvider, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.RanobesProvider$getRelated$1$1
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
                            String strAttr2;
                            String strSubstringAfter$default;
                            String strSubstringBefore$default;
                            String strReplace$default;
                            Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                            RanobesProvider ranobesProvider2 = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("figure");
                            String strReplace$default2 = null;
                            if (elementSelectFirst3 != null && (strAttr2 = elementSelectFirst3.attr("style")) != null && (strSubstringAfter$default = StringsKt.substringAfter$default(strAttr2, "url(", (String) null, 2, (Object) null)) != null && (strSubstringBefore$default = StringsKt.substringBefore$default(strSubstringAfter$default, ")", (String) null, 2, (Object) null)) != null && (strReplace$default = StringsKt.replace$default(strSubstringBefore$default, "'", "", false, 4, (Object) null)) != null) {
                                strReplace$default2 = StringsKt.replace$default(strReplace$default, "\"", "", false, 4, (Object) null);
                            }
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(ranobesProvider2, strReplace$default2));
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
        C01661 c01661;
        RanobesProvider ranobesProvider;
        Element elementSelectFirst;
        String strAttr;
        String strSubstringAfter$default;
        String strSubstringBefore$default;
        String strReplace$default;
        Element elementSelectFirst2;
        Element elementSelectFirst3;
        if (continuation instanceof C01661) {
            c01661 = (C01661) continuation;
            if ((c01661.label & Integer.MIN_VALUE) != 0) {
                c01661.label -= Integer.MIN_VALUE;
            } else {
                c01661 = new C01661(continuation);
            }
        } else {
            c01661 = new C01661(continuation);
        }
        Object obj = c01661.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01661.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (i > 1) {
                return CollectionsKt.emptyList();
            }
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> baseHeaders = getBaseHeaders();
            c01661.L$0 = this;
            c01661.label = 1;
            Object obj2 = Requests.get$default(app, str, baseHeaders, null, null, null, false, 0, null, 0L, null, false, null, c01661, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            ranobesProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ranobesProvider = (RanobesProvider) c01661.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.comment-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst4 = element.selectFirst("div.comment-text");
            UserReview userReview = null;
            strReplace$default = null;
            strReplace$default = null;
            strReplace$default = null;
            strReplace$default = null;
            strReplace$default = null;
            String strReplace$default2 = null;
            String strText = elementSelectFirst4 != null ? elementSelectFirst4.text() : null;
            if (strText != null) {
                Intrinsics.checkNotNull(strText);
                Element elementSelectFirst5 = element.selectFirst("div.comment-info");
                String strText2 = element.select("div.rating-stars span").text();
                Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                Double doubleOrNull = StringsKt.toDoubleOrNull(strText2);
                Integer numBoxInt = doubleOrNull != null ? Boxing.boxInt((int) (doubleOrNull.doubleValue() * ((double) 20))) : null;
                String strText3 = (elementSelectFirst5 == null || (elementSelectFirst3 = elementSelectFirst5.selectFirst(".name")) == null) ? null : elementSelectFirst3.text();
                if (strText3 == null) {
                    strText3 = "User";
                } else {
                    Intrinsics.checkNotNull(strText3);
                }
                String str2 = strText3;
                String strText4 = (elementSelectFirst5 == null || (elementSelectFirst2 = elementSelectFirst5.selectFirst("time")) == null) ? null : elementSelectFirst2.text();
                RanobesProvider ranobesProvider2 = ranobesProvider;
                if (elementSelectFirst5 != null && (elementSelectFirst = elementSelectFirst5.selectFirst(".avatar .cover")) != null && (strAttr = elementSelectFirst.attr("style")) != null && (strSubstringAfter$default = StringsKt.substringAfter$default(strAttr, "url(", (String) null, 2, (Object) null)) != null && (strSubstringBefore$default = StringsKt.substringBefore$default(strSubstringAfter$default, ")", (String) null, 2, (Object) null)) != null && (strReplace$default = StringsKt.replace$default(strSubstringBefore$default, "'", "", false, 4, (Object) null)) != null) {
                    strReplace$default2 = StringsKt.replace$default(strReplace$default, "\"", "", false, 4, (Object) null);
                }
                userReview = new UserReview(strText, null, str2, strText4, MainAPIKt.fixUrlNull(ranobesProvider2, strReplace$default2), numBoxInt, null);
            }
            if (userReview != null) {
                arrayList.add(userReview);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01641 c01641;
        if (continuation instanceof C01641) {
            c01641 = (C01641) continuation;
            if ((c01641.label & Integer.MIN_VALUE) != 0) {
                c01641.label -= Integer.MIN_VALUE;
            } else {
                c01641 = new C01641(continuation);
            }
        } else {
            c01641 = new C01641(continuation);
        }
        Object obj = c01641.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01641.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> baseHeaders = getBaseHeaders();
            c01641.label = 1;
            Object obj2 = Requests.get$default(app, str, baseHeaders, null, null, null, false, 0, null, 0L, null, false, null, c01641, 4092, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div#arr-text");
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select("script, style, div.ad-container, .ads").remove();
        return elementSelectFirst.html();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01671 c01671;
        final RanobesProvider ranobesProvider;
        if (continuation instanceof C01671) {
            c01671 = (C01671) continuation;
            if ((c01671.label & Integer.MIN_VALUE) != 0) {
                c01671.label -= Integer.MIN_VALUE;
            } else {
                c01671 = new C01671(continuation);
            }
        } else {
            c01671 = new C01671(continuation);
        }
        Object objPost$default = c01671.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01671.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objPost$default);
            String strEncode = URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = getMainUrl() + "/index.php?do=search";
            Map<String, String> baseHeaders = getBaseHeaders();
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to("do", "search"), TuplesKt.to("subaction", "search"), TuplesKt.to("search_start", "0"), TuplesKt.to("full_start", "0"), TuplesKt.to("result_from", "1"), TuplesKt.to("story", strEncode));
            c01671.L$0 = this;
            c01671.label = 1;
            objPost$default = Requests.post$default(app, str2, baseHeaders, null, null, null, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c01671, 65500, null);
            if (objPost$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            ranobesProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ranobesProvider = (RanobesProvider) c01671.L$0;
            ResultKt.throwOnFailure(objPost$default);
        }
        Elements elementsSelect = ((NiceResponse) objPost$default).getDocument().select("div.short-cont");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h2.title > a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr = elementSelectFirst.attr("href");
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    String strText = elementSelectFirst.text();
                    RanobesProvider ranobesProvider2 = ranobesProvider;
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(ranobesProvider2, strText, MainAPIKt.fixUrl(ranobesProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.RanobesProvider$search$2$1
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
                            String strAttr2;
                            String strReplace$default;
                            String strReplace$default2;
                            String strReplace$default3;
                            Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                            RanobesProvider ranobesProvider3 = this.this$0;
                            Element elementSelectFirst2 = element.selectFirst("div.cont.showcont > div > a > figure");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(ranobesProvider3, (elementSelectFirst2 == null || (strAttr2 = elementSelectFirst2.attr("style")) == null || (strReplace$default = StringsKt.replace$default(strAttr2, "background-image: url(", "", false, 4, (Object) null)) == null || (strReplace$default2 = StringsKt.replace$default(strReplace$default, ");", "", false, 4, (Object) null)) == null || (strReplace$default3 = StringsKt.replace$default(strReplace$default2, "'", "", false, 4, (Object) null)) == null) ? null : StringsKt.replace$default(strReplace$default3, "\"", "", false, 4, (Object) null)));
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
