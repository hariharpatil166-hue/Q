package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.util.Separators;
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
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: AllNovelProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010$\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0016\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010$J\u0018\u0010%\u001a\u0004\u0018\u00010\u00042\u0006\u0010#\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010$J4\u0010&\u001a\u00020'2\u0006\u0010(\u001a\u00020\f2\b\u0010)\u001a\u0004\u0018\u00010\u00042\b\u0010*\u001a\u0004\u0018\u00010\u00042\b\u0010+\u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u0010,J\u001c\u0010-\u001a\b\u0012\u0004\u0012\u00020.0\u00182\u0006\u0010/\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010$J\f\u00100\u001a\u00020\u0004*\u00020\u0004H\u0016R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0014\u0010\u0011\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0006R\u001a\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0015\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0006R&\u0010\u0017\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00190\u0018X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001bR\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001d\u001a\u00020\bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\nR&\u0010\u001f\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00190\u0018X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u001b¨\u00061"}, d2 = {"Lcom/lagradost/quicknovel/providers/AllNovelProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "ajaxUrl", "", "getAjaxUrl", "()Ljava/lang/String;", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "getMainUrl", "movilUserAgent", "", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "pcUserAgent", "requireMobilUserAgent", "getRequireMobilUserAgent", "tags", "getTags", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "fullPosterFix", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public class AllNovelProvider extends MainAPI {
    private final boolean requireMobilUserAgent;
    private final String name = "AllNovel";
    private final int iconId = R.drawable.icon_allnovel;
    private final String mainUrl = "https://allnovel.org";
    private final boolean hasMainPage = true;
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;
    private final String ajaxUrl = "ajax-chapter-option";
    private final Map<String, String> movilUserAgent = MapsKt.mapOf(TuplesKt.to("user-agent", "Mozilla/5.0 (Linux; Android 13; SM-A205U) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Mobile Safari/537.36"));
    private final Map<String, String> pcUserAgent = MapsKt.mapOf(TuplesKt.to("user-agent", "Mozilla/5.0"));
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "All"), TuplesKt.to("Shounen", "Shounen"), TuplesKt.to("Harem", "Harem"), TuplesKt.to("Comedy", "Comedy"), TuplesKt.to("Martial Arts", "Martial Arts"), TuplesKt.to("School Life", "School Life"), TuplesKt.to("Mystery", "Mystery"), TuplesKt.to("Shoujo", "Shoujo"), TuplesKt.to("Romance", "Romance"), TuplesKt.to("Sci-fi", "Sci-fi"), TuplesKt.to("Gender Bender", "Gender Bender"), TuplesKt.to("Mature", "Mature"), TuplesKt.to("Fantasy", "Fantasy"), TuplesKt.to("Horror", "Horror"), TuplesKt.to("Drama", "Drama"), TuplesKt.to("Tragedy", "Tragedy"), TuplesKt.to("Supernatural", "Supernatural"), TuplesKt.to("Ecchi", "Ecchi"), TuplesKt.to("Xuanhuan", "Xuanhuan"), TuplesKt.to("Adventure", "Adventure"), TuplesKt.to("Action", "Action"), TuplesKt.to("Psychological", "Psychological"), TuplesKt.to("Xianxia", "Xianxia"), TuplesKt.to("Wuxia", "Wuxia"), TuplesKt.to("Historical", "Historical"), TuplesKt.to("Slice of Life", "Slice of Life"), TuplesKt.to("Seinen", "Seinen"), TuplesKt.to("Lolicon", "Lolicon"), TuplesKt.to("Adult", "Adult"), TuplesKt.to("Josei", "Josei"), TuplesKt.to("Sports", "Sports"), TuplesKt.to("Smut", "Smut"), TuplesKt.to("Mecha", "Mecha"), TuplesKt.to("Yaoi", "Yaoi"), TuplesKt.to("Shounen Ai", "Shounen Ai"), TuplesKt.to("History", "History"), TuplesKt.to("Reincarnation", "Reincarnation"), TuplesKt.to("Martial", "Martial"), TuplesKt.to("Game", "Game"), TuplesKt.to("Eastern", "Eastern"), TuplesKt.to("FantasyHarem", "FantasyHarem"), TuplesKt.to("Yuri", "Yuri"), TuplesKt.to("Magical Realism", "Magical Realism"), TuplesKt.to("Isekai", "Isekai"), TuplesKt.to("Video Games", "Video Games"), TuplesKt.to("Contemporary Romance", "Contemporary Romance"), TuplesKt.to("LitRPG", "LitRPG"), TuplesKt.to("LGBT", "LGBT"), TuplesKt.to("Shounen+Ai", "Shounen+Ai"), TuplesKt.to("Shoujo Ai", "Shoujo Ai"), TuplesKt.to("Supernatura", "Supernatura")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Genre", ""), TuplesKt.to("Latest Release", "latest-release-novel"), TuplesKt.to("Hot Novel", "hot-novel"), TuplesKt.to("Completed Novel", "completed-novel"), TuplesKt.to("Most Popular", "most-popular")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AllNovelProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: AllNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AllNovelProvider", f = "AllNovelProvider.kt", i = {0, 0, 1, 1, 1, 1}, l = {154, 160, 180}, m = "load$suspendImpl", n = {"$this", "url", "$this", "url", "document", "name"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AllNovelProvider.load$suspendImpl(AllNovelProvider.this, (String) null, (Continuation<? super LoadResponse>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AllNovelProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AllNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AllNovelProvider", f = "AllNovelProvider.kt", i = {}, l = {120}, m = "loadHtml$suspendImpl", n = {}, s = {})
    static final class C00371 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00371(Continuation<? super C00371> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AllNovelProvider.loadHtml$suspendImpl(AllNovelProvider.this, (String) null, (Continuation<? super String>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AllNovelProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AllNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AllNovelProvider", f = "AllNovelProvider.kt", i = {0, 0}, l = {HttpStatusCodesKt.HTTP_SWITCHING_PROTOCOLS}, m = "loadMainPage$suspendImpl", n = {"$this", "url"}, s = {"L$0", "L$1"})
    static final class C00381 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00381(Continuation<? super C00381> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AllNovelProvider.loadMainPage$suspendImpl(AllNovelProvider.this, 0, (String) null, (String) null, (String) null, (Continuation<? super HeadMainPageResponse>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AllNovelProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AllNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AllNovelProvider", f = "AllNovelProvider.kt", i = {0, 1}, l = {141, 143}, m = "search$suspendImpl", n = {"$this", "$this"}, s = {"L$0", "L$0"})
    static final class C00391 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00391(Continuation<? super C00391> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AllNovelProvider.search$suspendImpl(AllNovelProvider.this, (String) null, (Continuation<? super List<SearchResponse>>) this);
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) {
        return load$suspendImpl(this, str, continuation);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) {
        return loadHtml$suspendImpl(this, str, continuation);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) {
        return loadMainPage$suspendImpl(this, i, str, str2, str3, continuation);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) {
        return search$suspendImpl(this, str, continuation);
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

    public String getAjaxUrl() {
        return this.ajaxUrl;
    }

    public boolean getRequireMobilUserAgent() {
        return this.requireMobilUserAgent;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    public String fullPosterFix(String str) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        return StringsKt.replace$default(StringsKt.replace$default(str, "fc05345726d3e134d2f7187dc70f047b", "4d27e0af8cf6e971f7ee3c995fc55190", false, 4, (Object) null), "9798407846f8032e6a88fa71b2c62ce9", "9c3d392ccc7c95187a8c6e37c6bdac6f", false, 4, (Object) null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    static /* synthetic */ Object loadMainPage$suspendImpl(AllNovelProvider allNovelProvider, int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00381 c00381;
        StringBuilder sbAppend;
        String string;
        String strAttr;
        AllNovelProvider allNovelProvider2 = allNovelProvider;
        String str4 = str2;
        if (continuation instanceof C00381) {
            c00381 = (C00381) continuation;
            if ((c00381.label & Integer.MIN_VALUE) != 0) {
                c00381.label -= Integer.MIN_VALUE;
            } else {
                c00381 = allNovelProvider2.new C00381(continuation);
            }
        } else {
            c00381 = allNovelProvider2.new C00381(continuation);
        }
        Object obj = c00381.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00381.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (!Intrinsics.areEqual(str4, "") || Intrinsics.areEqual(str3, "All")) {
                String mainUrl = allNovelProvider.getMainUrl();
                String str5 = str4;
                if (str5 == null || StringsKt.isBlank(str5)) {
                    str4 = "hot-novel";
                }
                sbAppend = new StringBuilder().append(mainUrl).append("/").append(str4);
            } else {
                sbAppend = new StringBuilder().append(allNovelProvider.getMainUrl()).append("/genre/").append(str3);
            }
            string = sbAppend.append("?page=").append(i).toString();
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = allNovelProvider.getRequireMobilUserAgent() ? allNovelProvider2.movilUserAgent : allNovelProvider2.pcUserAgent;
            c00381.L$0 = allNovelProvider2;
            c00381.L$1 = string;
            c00381.label = 1;
            obj = Requests.get$default(app, string, map, null, null, null, false, 0, null, 0L, null, false, null, c00381, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str6 = (String) c00381.L$1;
            AllNovelProvider allNovelProvider3 = (AllNovelProvider) c00381.L$0;
            ResultKt.throwOnFailure(obj);
            string = str6;
            allNovelProvider2 = allNovelProvider3;
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.list>div.row");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("div > div > h3.truyen-title > a");
            SearchResponse searchResponse = null;
            strFullPosterFix = null;
            String strFullPosterFix = null;
            searchResponse = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                AllNovelProvider allNovelProvider4 = allNovelProvider2;
                String strFixUrlNull = MainAPIKt.fixUrlNull(allNovelProvider4, elementSelectFirst.attr("href"));
                if (strFixUrlNull != null) {
                    Element elementSelectFirst2 = element.selectFirst("div > div > img");
                    if (elementSelectFirst2 != null && (strAttr = elementSelectFirst2.attr("src")) != null) {
                        Intrinsics.checkNotNull(strAttr);
                        strFullPosterFix = allNovelProvider2.fullPosterFix(strAttr);
                    }
                    searchResponse = new SearchResponse(strText, strFixUrlNull, MainAPIKt.fixUrlNull(allNovelProvider4, strFullPosterFix), null, null, allNovelProvider2.getName(), null, 64, null);
                }
            }
            if (searchResponse != null) {
                arrayList.add(searchResponse);
            }
        }
        return new HeadMainPageResponse(string, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    static /* synthetic */ Object loadHtml$suspendImpl(AllNovelProvider allNovelProvider, String str, Continuation<? super String> continuation) throws Throwable {
        C00371 c00371;
        if (continuation instanceof C00371) {
            c00371 = (C00371) continuation;
            if ((c00371.label & Integer.MIN_VALUE) != 0) {
                c00371.label -= Integer.MIN_VALUE;
            } else {
                c00371 = allNovelProvider.new C00371(continuation);
            }
        } else {
            c00371 = allNovelProvider.new C00371(continuation);
        }
        Object obj = c00371.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00371.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00371.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00371, 4094, null);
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
        Document document = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst = document.selectFirst("#chapter-content");
        if (elementSelectFirst == null) {
            elementSelectFirst = document.selectFirst("#chr-content");
        }
        if (elementSelectFirst == null) {
            return null;
        }
        String strHtml = elementSelectFirst.html();
        Intrinsics.checkNotNullExpressionValue(strHtml, "html(...)");
        return StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("<iframe .* src=\"//ad.{0,2}-ads.com/.*\" style=\".*\"></iframe>").replace(strHtml, Separators.DEFAULT_ROOT_VALUE_SEPARATOR), " If you find any errors ( broken links, non-standard content, etc.. ), Please let us know &lt; report chapter &gt; so we can fix it as soon as possible.", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null), "If you find any errors ( Ads popup, ads redirect, broken links, non-standard content, etc.. ), Please let us know &lt; report chapter &gt; so we can fix it as soon as possible.", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null), "[Updated from F r e e w e b n o v e l. c o m]", "", false, 4, (Object) null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    static /* synthetic */ Object search$suspendImpl(AllNovelProvider allNovelProvider, String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00391 c00391;
        Document document;
        final AllNovelProvider allNovelProvider2 = allNovelProvider;
        if (continuation instanceof C00391) {
            c00391 = (C00391) continuation;
            if ((c00391.label & Integer.MIN_VALUE) != 0) {
                c00391.label -= Integer.MIN_VALUE;
            } else {
                c00391 = allNovelProvider2.new C00391(continuation);
            }
        } else {
            c00391 = allNovelProvider2.new C00391(continuation);
        }
        Object obj = c00391.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00391.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (allNovelProvider.getRequireMobilUserAgent()) {
                Requests app = MainActivity.INSTANCE.getApp();
                String str2 = allNovelProvider.getMainUrl() + "/search?keyword=" + str;
                Map<String, String> map = allNovelProvider2.movilUserAgent;
                c00391.L$0 = allNovelProvider2;
                c00391.label = 1;
                Object obj2 = Requests.get$default(app, str2, map, null, null, null, false, 0, null, 0L, null, false, null, c00391, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = obj2;
                document = ((NiceResponse) obj).getDocument();
            } else {
                Requests app2 = MainActivity.INSTANCE.getApp();
                String str3 = allNovelProvider.getMainUrl() + "/search?keyword=" + str;
                c00391.L$0 = allNovelProvider2;
                c00391.label = 2;
                Object obj3 = Requests.get$default(app2, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c00391, 4094, null);
                if (obj3 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = obj3;
                document = ((NiceResponse) obj).getDocument();
            }
        } else if (i == 1) {
            allNovelProvider2 = (AllNovelProvider) c00391.L$0;
            ResultKt.throwOnFailure(obj);
            document = ((NiceResponse) obj).getDocument();
        } else {
            if (i != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            allNovelProvider2 = (AllNovelProvider) c00391.L$0;
            ResultKt.throwOnFailure(obj);
            document = ((NiceResponse) obj).getDocument();
        }
        Elements elementsSelect = document.select("#list-page>.archive>.list>.row");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(">div>div>.truyen-title>a");
            if (elementSelectFirst == null) {
                elementSelectFirst = element.selectFirst(">div>div>.novel-title>a");
            }
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                AllNovelProvider allNovelProvider3 = allNovelProvider2;
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String strAttr = elementSelectFirst.attr("href");
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(allNovelProvider3, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.AllNovelProvider$search$2$1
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
                            Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                            AllNovelProvider allNovelProvider4 = this.this$0;
                            Element elementSelectFirst2 = element.selectFirst(">div>div>img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(allNovelProvider4, (elementSelectFirst2 == null || (strAttr2 = elementSelectFirst2.attr("src")) == null) ? null : this.this$0.fullPosterFix(strAttr2)));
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

    /* JADX WARN: Code duplicated, block: B:32:0x0140  */
    /* JADX WARN: Code duplicated, block: B:36:0x015c  */
    /* JADX WARN: Code duplicated, block: B:42:0x0176  */
    /* JADX WARN: Code duplicated, block: B:52:0x01bd  */
    /* JADX WARN: Code duplicated, block: B:57:0x01eb A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:62:0x01c0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:64:0x0156 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    static /* synthetic */ Object load$suspendImpl(AllNovelProvider allNovelProvider, String str, Continuation<? super LoadResponse> continuation) throws Exception {
        AnonymousClass1 anonymousClass1;
        String str2;
        Object obj;
        Object obj2;
        Object obj3;
        AllNovelProvider allNovelProvider2;
        String str3;
        String str4;
        Document document;
        Document document2;
        Elements elementsSelect;
        ArrayList arrayList;
        String strAttr;
        String str5;
        String str6;
        ChapterData chapterDataNewChapterData$default;
        AllNovelProvider allNovelProvider3 = allNovelProvider;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = allNovelProvider3.new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = allNovelProvider3.new AnonymousClass1(continuation);
        }
        Object objNewStreamResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i != 0) {
            if (i == 1) {
                String str7 = (String) anonymousClass1.L$1;
                AllNovelProvider allNovelProvider4 = (AllNovelProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                str2 = str7;
                allNovelProvider3 = allNovelProvider4;
                obj = objNewStreamResponse$default;
            } else if (i == 2) {
                String str8 = (String) anonymousClass1.L$3;
                document = (Document) anonymousClass1.L$2;
                str3 = (String) anonymousClass1.L$1;
                allNovelProvider2 = (AllNovelProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj3 = coroutine_suspended;
                str4 = str8;
                document2 = ((NiceResponse) objNewStreamResponse$default).getDocument();
                elementsSelect = document2.select("select > option");
                if (elementsSelect.isEmpty()) {
                    elementsSelect = document2.select(".list-chapter>li>a");
                }
                Intrinsics.checkNotNull(elementsSelect);
                arrayList = new ArrayList();
                for (Element element : elementsSelect) {
                    strAttr = element.attr("value");
                    str5 = strAttr;
                    if (str5 != null || StringsKt.isBlank(str5)) {
                        strAttr = element.attr("href");
                    }
                    String str9 = strAttr;
                    str6 = str9;
                    if (str6 != null || StringsKt.isBlank(str6)) {
                        chapterDataNewChapterData$default = null;
                    } else {
                        String strText = element.text();
                        if (strText.length() == 0) {
                            strText = "chapter " + element;
                        }
                        String str10 = strText;
                        Intrinsics.checkNotNull(str10);
                        Intrinsics.checkNotNull(str9);
                        chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(allNovelProvider2, str10, str9, false, null, 12, null);
                    }
                    if (chapterDataNewChapterData$default != null) {
                        arrayList.add(chapterDataNewChapterData$default);
                    }
                }
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(document, allNovelProvider2, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(allNovelProvider2, str4, str3, arrayList, false, anonymousClass2, anonymousClass1, 8, null);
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
        anonymousClass1.L$0 = allNovelProvider3;
        str2 = str;
        anonymousClass1.L$1 = str2;
        anonymousClass1.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        Document document3 = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst = document3.selectFirst("h3.title");
        String strText2 = elementSelectFirst != null ? elementSelectFirst.text() : null;
        if (strText2 == null) {
            throw new Exception("invalid name");
        }
        String str11 = allNovelProvider3.getMainUrl() + "/" + allNovelProvider3.getAjaxUrl() + "?novelId=" + document3.select("#rating").attr("data-novel-id");
        Requests app2 = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = allNovelProvider3;
        anonymousClass1.L$1 = str2;
        anonymousClass1.L$2 = document3;
        anonymousClass1.L$3 = strText2;
        anonymousClass1.label = 2;
        String str12 = strText2;
        Object obj4 = Requests.get$default(app2, str11, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj3 = obj2;
        if (obj4 == obj3) {
            return obj3;
        }
        allNovelProvider2 = allNovelProvider3;
        str3 = str2;
        objNewStreamResponse$default = obj4;
        str4 = str12;
        document = document3;
        document2 = ((NiceResponse) objNewStreamResponse$default).getDocument();
        elementsSelect = document2.select("select > option");
        if (elementsSelect.isEmpty()) {
            elementsSelect = document2.select(".list-chapter>li>a");
        }
        Intrinsics.checkNotNull(elementsSelect);
        arrayList = new ArrayList();
        while (r1.hasNext()) {
            strAttr = element.attr("value");
            str5 = strAttr;
            if (str5 != null) {
                strAttr = element.attr("href");
            } else {
                strAttr = element.attr("href");
            }
            String str13 = strAttr;
            str6 = str13;
            if (str6 != null) {
                chapterDataNewChapterData$default = null;
            } else {
                chapterDataNewChapterData$default = null;
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        AnonymousClass2 anonymousClass3 = new AnonymousClass2(document, allNovelProvider2, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.L$2 = null;
        anonymousClass1.L$3 = null;
        anonymousClass1.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(allNovelProvider2, str4, str3, arrayList, false, anonymousClass3, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj3) {
            return obj3;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.AllNovelProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: AllNovelProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.AllNovelProvider$load$2", f = "AllNovelProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ AllNovelProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Document document, AllNovelProvider allNovelProvider, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$document = document;
            this.this$0 = allNovelProvider;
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
            Element next;
            Element next2;
            ArrayList arrayList;
            Integer numBoxInt;
            Element next3;
            Element elementSelectFirst;
            String strText;
            String strText2;
            Float floatOrNull;
            String strText3;
            Elements elementsSelect;
            String strText4;
            Element elementSelectFirst2;
            String strText5;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            Elements elementsSelect2 = this.$document.select("div.info > div");
            String strText6 = null;
            if (!(!elementsSelect2.isEmpty())) {
                elementsSelect2 = null;
            }
            if (elementsSelect2 == null) {
                elementsSelect2 = this.$document.select("ul.info > li");
            }
            Intrinsics.checkNotNull(elementsSelect2);
            Elements elements = elementsSelect2;
            Iterator<Element> it = elements.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                strText5 = next.text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
            } while (!StringsKt.contains$default((CharSequence) strText5, (CharSequence) "Author:", false, 2, (Object) null));
            Element element = next;
            streamResponse.setAuthor((element == null || (elementSelectFirst2 = element.selectFirst("a")) == null) ? null : elementSelectFirst2.text());
            Iterator<Element> it2 = elements.iterator();
            do {
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
                strText4 = next2.text();
                Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
            } while (!StringsKt.contains$default((CharSequence) strText4, (CharSequence) "Genre", false, 2, (Object) null));
            Element element2 = next2;
            if (element2 == null || (elementsSelect = element2.select("a")) == null) {
                arrayList = null;
            } else {
                ArrayList arrayList2 = new ArrayList();
                Iterator<Element> it3 = elementsSelect.iterator();
                while (it3.hasNext()) {
                    String strText7 = it3.next().text();
                    Intrinsics.checkNotNull(strText7);
                    if (!(!StringsKt.isBlank(StringsKt.trim((CharSequence) strText7).toString()))) {
                        strText7 = null;
                    }
                    if (strText7 != null) {
                        arrayList2.add(strText7);
                    }
                }
                arrayList = arrayList2;
            }
            streamResponse.setTags(arrayList);
            Element elementSelectFirst3 = this.$document.selectFirst("div.book img");
            AllNovelProvider allNovelProvider = this.this$0;
            String strAttr = elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null;
            String str = strAttr;
            if (!(true ^ (str == null || StringsKt.isBlank(str)))) {
                strAttr = null;
            }
            if (strAttr == null) {
                strAttr = elementSelectFirst3 != null ? elementSelectFirst3.attr("data-src") : null;
            }
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(allNovelProvider, strAttr));
            Element elementSelectFirst4 = this.$document.selectFirst("div.desc-text");
            streamResponse.setSynopsis(elementSelectFirst4 != null ? elementSelectFirst4.text() : null);
            Element elementSelectFirst5 = this.$document.selectFirst(" div.small > em > strong:nth-child(3) > span");
            if (elementSelectFirst5 == null || (strText3 = elementSelectFirst5.text()) == null || (numBoxInt = StringsKt.toIntOrNull(strText3)) == null) {
                numBoxInt = Boxing.boxInt(0);
            }
            streamResponse.setPeopleVoted(numBoxInt);
            Element elementSelectFirst6 = this.$document.selectFirst("div.small > em > strong:nth-child(1) > span");
            streamResponse.setRating((elementSelectFirst6 == null || (strText2 = elementSelectFirst6.text()) == null || (floatOrNull = StringsKt.toFloatOrNull(strText2)) == null) ? null : Boxing.boxInt(MathKt.roundToInt(floatOrNull.floatValue() * 100)));
            StreamResponse streamResponse2 = streamResponse;
            Iterator<Element> it4 = elements.iterator();
            do {
                if (!it4.hasNext()) {
                    next3 = null;
                    break;
                }
                next3 = it4.next();
                strText = next3.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
            } while (!StringsKt.contains$default((CharSequence) strText, (CharSequence) "Status:", false, 2, (Object) null));
            Element element3 = next3;
            if (element3 != null && (elementSelectFirst = element3.selectFirst("a")) != null) {
                strText6 = elementSelectFirst.text();
            }
            MainAPIKt.setStatus(streamResponse2, strText6);
            return Unit.INSTANCE;
        }
    }
}
