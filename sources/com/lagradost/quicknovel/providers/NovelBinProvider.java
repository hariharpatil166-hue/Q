package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.ChapterData;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.LoadResponse;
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
import kotlin.math.MathKt;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: NovelBinProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0016\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010\u001fJ4\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020\f2\b\u0010#\u001a\u0004\u0018\u00010\u00042\b\u0010$\u001a\u0004\u0018\u00010\u00042\b\u0010%\u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u0010&J\f\u0010'\u001a\u00020\u0004*\u00020\u0004H\u0016R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0006R\u0014\u0010\u0011\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0006R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0017R\u0014\u0010\u001a\u001a\u00020\bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\n¨\u0006("}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelBinProvider;", "Lcom/lagradost/quicknovel/providers/AllNovelProvider;", "()V", "ajaxUrl", "", "getAjaxUrl", "()Ljava/lang/String;", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "tags", "getTags", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fullPosterFix", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public class NovelBinProvider extends AllNovelProvider {
    private final String name = "NovelBin";
    private final String mainUrl = "https://novelbin.com";
    private final String ajaxUrl = "ajax/chapter-archive";
    private final boolean hasMainPage = true;
    private final boolean usesCloudFlareKiller = true;
    private final int iconId = R.drawable.icon_novelbin;
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "All"), TuplesKt.to("Action", "action"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Anime & comics", "anime-&-comics"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Eastern", "eastern"), TuplesKt.to("Fanfiction", "fanfiction"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Game", "game"), TuplesKt.to("Gender bender", "gender-bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Isekai", "isekai"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Litrpg", "litrpg"), TuplesKt.to("Magic", "magic"), TuplesKt.to("Magical realism", "magical-realism"), TuplesKt.to("Martial arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Modern life", "modern-life"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Other", "other"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Reincarnation", "reincarnation"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shoujo ai", "shoujo-ai"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Shounen ai", "shounen-ai"), TuplesKt.to("Slice of life", "slice-of-life"), TuplesKt.to("Smut", "smut"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("System", "system"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Urban life", "urban-life"), TuplesKt.to("Video games", "video-games"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("Yuri", "yuri")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Genre", ""), TuplesKt.to("Latest Release", "sort/latest"), TuplesKt.to("Hot Novel", "sort/top-hot-novel"), TuplesKt.to("Completed Novel", "sort/completed"), TuplesKt.to("Most Popular", "sort/top-view-novel"), TuplesKt.to("Store", "store")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelBinProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: NovelBinProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelBinProvider", f = "NovelBinProvider.kt", i = {0, 0, 1, 1, 1, 1}, l = {111, 116, 129}, m = "load$suspendImpl", n = {"$this", "url", "$this", "url", "document", "title"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3"})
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
            return NovelBinProvider.load$suspendImpl(NovelBinProvider.this, (String) null, (Continuation<? super LoadResponse>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelBinProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelBinProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelBinProvider", f = "NovelBinProvider.kt", i = {0, 0}, l = {94}, m = "loadMainPage$suspendImpl", n = {"$this", "url"}, s = {"L$0", "L$1"})
    static final class C01311 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01311(Continuation<? super C01311> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelBinProvider.loadMainPage$suspendImpl(NovelBinProvider.this, 0, (String) null, (String) null, (String) null, (Continuation<? super HeadMainPageResponse>) this);
        }
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) {
        return load$suspendImpl(this, str, continuation);
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) {
        return loadMainPage$suspendImpl(this, i, str, str2, str3, continuation);
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public String getName() {
        return this.name;
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public String getMainUrl() {
        return this.mainUrl;
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider
    public String getAjaxUrl() {
        return this.ajaxUrl;
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider
    public String fullPosterFix(String str) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        return new Regex("/novel_[0-9]*_[0-9]*/").replace(str, "/novel/");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    static /* synthetic */ Object loadMainPage$suspendImpl(NovelBinProvider novelBinProvider, int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01311 c01311;
        StringBuilder sbAppend;
        String string;
        final NovelBinProvider novelBinProvider2 = novelBinProvider;
        String str4 = str2;
        if (continuation instanceof C01311) {
            c01311 = (C01311) continuation;
            if ((c01311.label & Integer.MIN_VALUE) != 0) {
                c01311.label -= Integer.MIN_VALUE;
            } else {
                c01311 = novelBinProvider2.new C01311(continuation);
            }
        } else {
            c01311 = novelBinProvider2.new C01311(continuation);
        }
        Object obj = c01311.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01311.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (!Intrinsics.areEqual(str4, "") || Intrinsics.areEqual(str3, "All")) {
                String mainUrl = novelBinProvider.getMainUrl();
                String str5 = str4;
                if (str5 == null || StringsKt.isBlank(str5)) {
                    str4 = "sort/top-hot-novel";
                }
                sbAppend = new StringBuilder().append(mainUrl).append("/").append(str4);
            } else {
                sbAppend = new StringBuilder().append(novelBinProvider.getMainUrl()).append("/genre/").append(str3);
            }
            string = sbAppend.append("?page=").append(i).toString();
            Requests app = MainActivity.INSTANCE.getApp();
            c01311.L$0 = novelBinProvider2;
            c01311.L$1 = string;
            c01311.label = 1;
            obj = Requests.get$default(app, string, null, null, null, null, false, 0, null, 0L, null, false, null, c01311, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str6 = (String) c01311.L$1;
            NovelBinProvider novelBinProvider3 = (NovelBinProvider) c01311.L$0;
            ResultKt.throwOnFailure(obj);
            string = str6;
            novelBinProvider2 = novelBinProvider3;
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.list>div.row");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("div > div > h3.novel-title > a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                NovelBinProvider novelBinProvider4 = novelBinProvider2;
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String strFixUrlNull = MainAPIKt.fixUrlNull(novelBinProvider4, elementSelectFirst.attr("href"));
                if (strFixUrlNull != null) {
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelBinProvider4, strText, strFixUrlNull, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelBinProvider$loadMainPage$2$1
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
                            String strAttr;
                            Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                            NovelBinProvider novelBinProvider5 = this.this$0;
                            Element elementSelectFirst2 = element.selectFirst("div > div > img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelBinProvider5, (elementSelectFirst2 == null || (strAttr = elementSelectFirst2.attr("data-src")) == null) ? null : this.this$0.fullPosterFix(strAttr)));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(string, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0142  */
    /* JADX WARN: Code duplicated, block: B:35:0x0150  */
    /* JADX WARN: Code duplicated, block: B:36:0x0152  */
    /* JADX WARN: Code duplicated, block: B:38:0x0161  */
    /* JADX WARN: Code duplicated, block: B:44:0x01b3 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:49:0x0187 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:51:0x013c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    static /* synthetic */ Object load$suspendImpl(NovelBinProvider novelBinProvider, String str, Continuation<? super LoadResponse> continuation) throws Exception {
        AnonymousClass1 anonymousClass1;
        String str2;
        Object obj;
        Object obj2;
        Object obj3;
        NovelBinProvider novelBinProvider2;
        String str3;
        String str4;
        Document document;
        ArrayList arrayList;
        String strAttr;
        String strText;
        ChapterData chapterDataNewChapterData$default;
        NovelBinProvider novelBinProvider3 = novelBinProvider;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = novelBinProvider3.new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = novelBinProvider3.new AnonymousClass1(continuation);
        }
        Object objNewStreamResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i != 0) {
            if (i == 1) {
                String str5 = (String) anonymousClass1.L$1;
                NovelBinProvider novelBinProvider4 = (NovelBinProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                str2 = str5;
                novelBinProvider3 = novelBinProvider4;
                obj = objNewStreamResponse$default;
            } else if (i == 2) {
                String str6 = (String) anonymousClass1.L$3;
                document = (Document) anonymousClass1.L$2;
                str3 = (String) anonymousClass1.L$1;
                novelBinProvider2 = (NovelBinProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj3 = coroutine_suspended;
                str4 = str6;
                Elements elementsSelect = ((NiceResponse) objNewStreamResponse$default).getDocument().select("li[data-chapter-item] a");
                Intrinsics.checkNotNull(elementsSelect);
                arrayList = new ArrayList();
                for (Element element : elementsSelect) {
                    strAttr = element.attr("href");
                    if (strAttr == null) {
                        chapterDataNewChapterData$default = null;
                    } else {
                        Intrinsics.checkNotNull(strAttr);
                        strText = element.text();
                        if (strText.length() == 0) {
                            strText = "chapter " + element;
                        }
                        String str7 = strText;
                        Intrinsics.checkNotNull(str7);
                        chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(novelBinProvider2, str7, strAttr, false, null, 12, null);
                    }
                    if (chapterDataNewChapterData$default != null) {
                        arrayList.add(chapterDataNewChapterData$default);
                    }
                }
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(document, novelBinProvider2, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelBinProvider2, str4, str3, arrayList, false, anonymousClass2, anonymousClass1, 8, null);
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
        anonymousClass1.L$0 = novelBinProvider3;
        str2 = str;
        anonymousClass1.L$1 = str2;
        anonymousClass1.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        Document document2 = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst = document2.selectFirst("h3.title");
        String strText2 = elementSelectFirst != null ? elementSelectFirst.text() : null;
        if (strText2 == null) {
            throw new Exception("invalid name");
        }
        String str8 = novelBinProvider3.getMainUrl() + "/ajax/chapter-archive?novelId=" + document2.select("#rating").attr("data-novel-id");
        Requests app2 = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = novelBinProvider3;
        anonymousClass1.L$1 = str2;
        anonymousClass1.L$2 = document2;
        anonymousClass1.L$3 = strText2;
        anonymousClass1.label = 2;
        String str9 = strText2;
        Object obj4 = Requests.get$default(app2, str8, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj3 = obj2;
        if (obj4 == obj3) {
            return obj3;
        }
        novelBinProvider2 = novelBinProvider3;
        str3 = str2;
        objNewStreamResponse$default = obj4;
        str4 = str9;
        document = document2;
        Elements elementsSelect2 = ((NiceResponse) objNewStreamResponse$default).getDocument().select("li[data-chapter-item] a");
        Intrinsics.checkNotNull(elementsSelect2);
        arrayList = new ArrayList();
        while (r0.hasNext()) {
            strAttr = element.attr("href");
            if (strAttr == null) {
                chapterDataNewChapterData$default = null;
            } else {
                Intrinsics.checkNotNull(strAttr);
                strText = element.text();
                if (strText.length() == 0) {
                    strText = "chapter " + element;
                }
                String str10 = strText;
                Intrinsics.checkNotNull(str10);
                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(novelBinProvider2, str10, strAttr, false, null, 12, null);
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        AnonymousClass2 anonymousClass3 = new AnonymousClass2(document, novelBinProvider2, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.L$2 = null;
        anonymousClass1.L$3 = null;
        anonymousClass1.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelBinProvider2, str4, str3, arrayList, false, anonymousClass3, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj3) {
            return obj3;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelBinProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: NovelBinProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelBinProvider$load$2", f = "NovelBinProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ NovelBinProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Document document, NovelBinProvider novelBinProvider, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$document = document;
            this.this$0 = novelBinProvider;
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
            String strText;
            Element next;
            Element next2;
            ArrayList arrayList;
            Integer numBoxInt;
            Element next3;
            Element elementSelectFirst;
            String strText2;
            String strText3;
            Float floatOrNull;
            String strText4;
            Elements elementsSelect;
            String strText5;
            Element elementSelectFirst2;
            String strText6;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            Elements elementsSelect2 = this.$document.select("div.info > div");
            Intrinsics.checkNotNull(elementsSelect2);
            Elements elements = elementsSelect2;
            Iterator<Element> it = elements.iterator();
            do {
                strText = null;
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                strText6 = next.text();
                Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
            } while (!StringsKt.contains$default((CharSequence) strText6, (CharSequence) "Author:", false, 2, (Object) null));
            Element element = next;
            streamResponse.setAuthor((element == null || (elementSelectFirst2 = element.selectFirst("a")) == null) ? null : elementSelectFirst2.text());
            Iterator<Element> it2 = elements.iterator();
            do {
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
                strText5 = next2.text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
            } while (!StringsKt.contains$default((CharSequence) strText5, (CharSequence) "Genre", false, 2, (Object) null));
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
            NovelBinProvider novelBinProvider = this.this$0;
            String strAttr = elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null;
            String str = strAttr;
            if (!(true ^ (str == null || StringsKt.isBlank(str)))) {
                strAttr = null;
            }
            if (strAttr == null) {
                strAttr = elementSelectFirst3 != null ? elementSelectFirst3.attr("data-src") : null;
            }
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelBinProvider, strAttr));
            Element elementSelectFirst4 = this.$document.selectFirst("div.desc-text");
            streamResponse.setSynopsis(elementSelectFirst4 != null ? elementSelectFirst4.text() : null);
            Element elementSelectFirst5 = this.$document.selectFirst(" div.small > em > strong:nth-child(3) > span");
            if (elementSelectFirst5 == null || (strText4 = elementSelectFirst5.text()) == null || (numBoxInt = StringsKt.toIntOrNull(strText4)) == null) {
                numBoxInt = Boxing.boxInt(0);
            }
            streamResponse.setPeopleVoted(numBoxInt);
            Element elementSelectFirst6 = this.$document.selectFirst("div.small > em > strong:nth-child(1) > span");
            streamResponse.setRating((elementSelectFirst6 == null || (strText3 = elementSelectFirst6.text()) == null || (floatOrNull = StringsKt.toFloatOrNull(strText3)) == null) ? null : Boxing.boxInt(MathKt.roundToInt(floatOrNull.floatValue() * 100)));
            StreamResponse streamResponse2 = streamResponse;
            Iterator<Element> it4 = elements.iterator();
            do {
                if (!it4.hasNext()) {
                    next3 = null;
                    break;
                }
                next3 = it4.next();
                strText2 = next3.text();
                Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
            } while (!StringsKt.contains$default((CharSequence) strText2, (CharSequence) "Status:", false, 2, (Object) null));
            Element element3 = next3;
            if (element3 != null && (elementSelectFirst = element3.selectFirst("a")) != null) {
                strText = elementSelectFirst.text();
            }
            MainAPIKt.setStatus(streamResponse2, strText);
            return Unit.INSTANCE;
        }
    }
}
