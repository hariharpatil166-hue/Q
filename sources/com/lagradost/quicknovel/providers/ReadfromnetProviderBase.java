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
import java.util.Comparator;
import java.util.HashSet;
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
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: ReadfromnetProviderBase.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\n\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0016\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010\u001dJ\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001c\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010\u001dJ4\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u000b2\b\u0010\"\u001a\u0004\u0018\u00010\u00052\b\u0010#\u001a\u0004\u0018\u00010\u00052\b\u0010$\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u0010%J\u001c\u0010&\u001a\b\u0012\u0004\u0012\u00020'0\u00162\u0006\u0010(\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010\u001dR\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0014\u0010\n\u001a\u00020\u000bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0014\u0010\u000e\u001a\u00020\u000bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\rR\u0014\u0010\u0010\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0012R&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019¨\u0006)"}, d2 = {"Lcom/lagradost/quicknovel/providers/ReadfromnetProviderBase;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "baseHeaders", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "tags", "", "Lkotlin/Pair;", "getTags", "()Ljava/util/List;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public class ReadfromnetProviderBase extends MainAPI {
    private final String name = "Read From Net";
    private final String mainUrl = "https://readfrom.net";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_readfromnet;
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;
    private final Map<String, String> baseHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36"));
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Romance", "romance"), TuplesKt.to("Fiction", "fiction"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Young Adult", "young-adult"), TuplesKt.to("Contemporary", "contemporary"), TuplesKt.to("Mystery & Thrillers", "mystery-thrillers"), TuplesKt.to("Science Fiction & Fantasy", "science-fiction-fantasy"), TuplesKt.to("Paranormal", "paranormal"), TuplesKt.to("Historical Fiction", "historical-fiction"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Science Fiction", "science-fiction"), TuplesKt.to("Literature & Fiction", "literature-fiction"), TuplesKt.to("Thriller", "thriller"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Suspense", "suspense"), TuplesKt.to("Nonfiction", "non-fiction"), TuplesKt.to("Children's Books", "children-s-books"), TuplesKt.to("Historical", "historical"), TuplesKt.to("History", "history"), TuplesKt.to("Crime", "crime"), TuplesKt.to("Ebooks", "ebooks"), TuplesKt.to("Children's", "children-s"), TuplesKt.to("Chick Lit", "chick-lit"), TuplesKt.to("Short Stories", "short-stories"), TuplesKt.to("Nonfiction", "nonfiction"), TuplesKt.to("Humor", "humor"), TuplesKt.to("Poetry", "poetry"), TuplesKt.to("Erotica", "erotica"), TuplesKt.to("Humor and Comedy", "humor-and-comedy"), TuplesKt.to("Classics", "classics"), TuplesKt.to("Gay and Lesbian", "gay-and-lesbian"), TuplesKt.to("Biography", "biography"), TuplesKt.to("Childrens", "childrens"), TuplesKt.to("Memoir", "memoir"), TuplesKt.to("Adult Fiction", "adult-fiction"), TuplesKt.to("Biographies & Memoirs", "biographies-memoirs"), TuplesKt.to("New Adult", "new-adult"), TuplesKt.to("Gay & Lesbian", "gay-lesbian"), TuplesKt.to("Womens Fiction", "womens-fiction"), TuplesKt.to("Science", "science"), TuplesKt.to("Historical Romance", "historical-romance"), TuplesKt.to("Cultural", "cultural"), TuplesKt.to("Vampires", "vampires"), TuplesKt.to("Urban Fantasy", "urban-fantasy"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Religion & Spirituality", "religion-spirituality"), TuplesKt.to("Paranormal Romance", "paranormal-romance"), TuplesKt.to("Dystopia", "dystopia"), TuplesKt.to("Politics", "politics"), TuplesKt.to("Travel", "travel"), TuplesKt.to("Christian Fiction", "christian-fiction"), TuplesKt.to("Philosophy", "philosophy"), TuplesKt.to("Religion", "religion"), TuplesKt.to("Autobiography", "autobiography")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadfromnetProviderBase$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: ReadfromnetProviderBase.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadfromnetProviderBase", f = "ReadfromnetProviderBase.kt", i = {0, 0}, l = {129, 159}, m = "load$suspendImpl", n = {"$this", "url"}, s = {"L$0", "L$1"})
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
            return ReadfromnetProviderBase.load$suspendImpl(ReadfromnetProviderBase.this, (String) null, (Continuation<? super LoadResponse>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadfromnetProviderBase$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ReadfromnetProviderBase.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadfromnetProviderBase", f = "ReadfromnetProviderBase.kt", i = {}, l = {105}, m = "loadHtml$suspendImpl", n = {}, s = {})
    static final class C01681 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01681(Continuation<? super C01681> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ReadfromnetProviderBase.loadHtml$suspendImpl(ReadfromnetProviderBase.this, (String) null, (Continuation<? super String>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadfromnetProviderBase$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ReadfromnetProviderBase.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadfromnetProviderBase", f = "ReadfromnetProviderBase.kt", i = {0, 0}, l = {91}, m = "loadMainPage$suspendImpl", n = {"$this", "url"}, s = {"L$0", "L$1"})
    static final class C01691 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01691(Continuation<? super C01691> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ReadfromnetProviderBase.loadMainPage$suspendImpl(ReadfromnetProviderBase.this, 0, (String) null, (String) null, (String) null, (Continuation<? super HeadMainPageResponse>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadfromnetProviderBase$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ReadfromnetProviderBase.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadfromnetProviderBase", f = "ReadfromnetProviderBase.kt", i = {0}, l = {112}, m = "search$suspendImpl", n = {"$this"}, s = {"L$0"})
    static final class C01701 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01701(Continuation<? super C01701> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ReadfromnetProviderBase.search$suspendImpl(ReadfromnetProviderBase.this, (String) null, (Continuation<? super List<SearchResponse>>) this);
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
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    static /* synthetic */ Object loadMainPage$suspendImpl(ReadfromnetProviderBase readfromnetProviderBase, int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01691 c01691;
        String str4;
        final ReadfromnetProviderBase readfromnetProviderBase2 = readfromnetProviderBase;
        String str5 = str3;
        if (continuation instanceof C01691) {
            c01691 = (C01691) continuation;
            if ((c01691.label & Integer.MIN_VALUE) != 0) {
                c01691.label -= Integer.MIN_VALUE;
            } else {
                c01691 = readfromnetProviderBase2.new C01691(continuation);
            }
        } else {
            c01691 = readfromnetProviderBase2.new C01691(continuation);
        }
        Object obj = c01691.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01691.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str6 = str5;
            if (str6 == null || StringsKt.isBlank(str6) || Intrinsics.areEqual(str5, "null") || Intrinsics.areEqual(str5, "none") || Intrinsics.areEqual(str5, "All")) {
                str5 = Intrinsics.areEqual(str2, "Latest") ? "last_added_books" : "allbooks";
            }
            str4 = readfromnetProviderBase.getMainUrl() + "/" + str5 + "/page/" + i + "/";
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = readfromnetProviderBase2.baseHeaders;
            c01691.L$0 = readfromnetProviderBase2;
            c01691.L$1 = str4;
            c01691.label = 1;
            obj = Requests.get$default(app, str4, map, null, null, null, false, 0, null, 0L, null, false, null, c01691, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str7 = (String) c01691.L$1;
            ReadfromnetProviderBase readfromnetProviderBase3 = (ReadfromnetProviderBase) c01691.L$0;
            ResultKt.throwOnFailure(obj);
            str4 = str7;
            readfromnetProviderBase2 = readfromnetProviderBase3;
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.box_in");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h2");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
            if (strText != null) {
                Intrinsics.checkNotNull(strText);
                Element elementSelectFirst2 = element.selectFirst(" div > h2.title > a ");
                String strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("href") : null;
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(readfromnetProviderBase2, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.ReadfromnetProviderBase$loadMainPage$returnValue$1$1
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
                            newSearchResponse.setPosterHeaders(this.this$0.baseHeaders);
                            ReadfromnetProviderBase readfromnetProviderBase4 = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("div > a.highslide > img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(readfromnetProviderBase4, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    static /* synthetic */ Object loadHtml$suspendImpl(ReadfromnetProviderBase readfromnetProviderBase, String str, Continuation<? super String> continuation) throws Throwable {
        C01681 c01681;
        if (continuation instanceof C01681) {
            c01681 = (C01681) continuation;
            if ((c01681.label & Integer.MIN_VALUE) != 0) {
                c01681.label -= Integer.MIN_VALUE;
            } else {
                c01681 = readfromnetProviderBase.new C01681(continuation);
            }
        } else {
            c01681 = readfromnetProviderBase.new C01681(continuation);
        }
        Object obj = c01681.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01681.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = readfromnetProviderBase.baseHeaders;
            c01681.label = 1;
            obj = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, c01681, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        Document document = ((NiceResponse) obj).getDocument();
        document.select("div.splitnewsnavigation").remove();
        document.select("div.splitnewsnavigation2").remove();
        Element elementSelectFirst = document.selectFirst("#textToRead");
        if (elementSelectFirst != null) {
            return elementSelectFirst.html();
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    static /* synthetic */ Object search$suspendImpl(ReadfromnetProviderBase readfromnetProviderBase, String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01701 c01701;
        final ReadfromnetProviderBase readfromnetProviderBase2 = readfromnetProviderBase;
        if (continuation instanceof C01701) {
            c01701 = (C01701) continuation;
            if ((c01701.label & Integer.MIN_VALUE) != 0) {
                c01701.label -= Integer.MIN_VALUE;
            } else {
                c01701 = readfromnetProviderBase2.new C01701(continuation);
            }
        } else {
            c01701 = readfromnetProviderBase2.new C01701(continuation);
        }
        Object obj = c01701.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01701.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = readfromnetProviderBase.getMainUrl() + "/build_in_search/?q=" + str;
            Map<String, String> map = readfromnetProviderBase2.baseHeaders;
            c01701.L$0 = readfromnetProviderBase2;
            c01701.label = 1;
            obj = Requests.get$default(app, str2, map, null, null, null, false, 0, null, 0L, null, false, null, c01701, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            readfromnetProviderBase2 = (ReadfromnetProviderBase) c01701.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div > article > div.box_in[id='search result']");
        Intrinsics.checkNotNull(elementsSelect);
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(" div > h2.title > a > b");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
            if (strText != null) {
                Intrinsics.checkNotNull(strText);
                ReadfromnetProviderBase readfromnetProviderBase3 = readfromnetProviderBase2;
                Element elementSelectFirst2 = element.selectFirst(" div > h2.title > a ");
                String strFixUrlNull = MainAPIKt.fixUrlNull(readfromnetProviderBase3, elementSelectFirst2 != null ? elementSelectFirst2.attr("href") : null);
                if (strFixUrlNull == null) {
                    strFixUrlNull = "";
                }
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(readfromnetProviderBase3, strText, strFixUrlNull, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.ReadfromnetProviderBase$search$2$1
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
                        newSearchResponse.setPosterHeaders(this.this$0.baseHeaders);
                        ReadfromnetProviderBase readfromnetProviderBase4 = this.this$0;
                        Element elementSelectFirst3 = element.selectFirst("div > a.highslide > img");
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(readfromnetProviderBase4, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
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
    static /* synthetic */ Object load$suspendImpl(ReadfromnetProviderBase readfromnetProviderBase, String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        String str2;
        String strText;
        String strSubstringBefore$default;
        String strSubstringBefore$default2;
        Object obj2;
        ReadfromnetProviderBase readfromnetProviderBase2 = readfromnetProviderBase;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = readfromnetProviderBase2.new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = readfromnetProviderBase2.new AnonymousClass1(continuation);
        }
        Object objNewStreamResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i != 0) {
            if (i == 1) {
                String str3 = (String) anonymousClass1.L$1;
                ReadfromnetProviderBase readfromnetProviderBase3 = (ReadfromnetProviderBase) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str3;
                readfromnetProviderBase2 = readfromnetProviderBase3;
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
        Map<String, String> map = readfromnetProviderBase2.baseHeaders;
        anonymousClass1.L$0 = readfromnetProviderBase2;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        Object obj3 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
        obj = coroutine_suspended;
        if (obj3 == obj) {
            return obj;
        }
        str2 = str;
        objNewStreamResponse$default = obj3;
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst = document.selectFirst(" h2 ");
        if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null || (strSubstringBefore$default = StringsKt.substringBefore$default(strText, ", page", (String) null, 2, (Object) null)) == null || (strSubstringBefore$default2 = StringsKt.substringBefore$default(strSubstringBefore$default, "#", (String) null, 2, (Object) null)) == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        Elements elementsSelect = document.select("div.splitnewsnavigation2.ignore-select > center > div > a");
        ReadfromnetProviderBase readfromnetProviderBase4 = readfromnetProviderBase2;
        arrayList.add(MainAPIKt.newChapterData$default(readfromnetProviderBase4, "page 1", StringsKt.substringBeforeLast$default(str2, "/", (String) null, 2, (Object) null) + "/page,1," + StringsKt.substringAfterLast$default(str2, "/", (String) null, 2, (Object) null), false, null, 12, null));
        int size = elementsSelect.size() / 2;
        if (size >= 0) {
            int i2 = 0;
            while (true) {
                String strAttr = elementsSelect.get(i2).attr("href");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                obj2 = obj;
                if (!StringsKt.contains$default((CharSequence) strAttr, (CharSequence) "category", false, 2, (Object) null)) {
                    String strAttr2 = elementsSelect.get(i2).attr("href");
                    String str4 = "page " + elementsSelect.get(i2).text();
                    Intrinsics.checkNotNull(strAttr2);
                    arrayList.add(MainAPIKt.newChapterData$default(readfromnetProviderBase4, str4, strAttr2, false, null, 12, null));
                }
                if (i2 == size) {
                    break;
                }
                i2++;
                obj = obj2;
            }
        } else {
            obj2 = obj;
        }
        final AnonymousClass2 anonymousClass2 = new Function2<ChapterData, ChapterData, Integer>() { // from class: com.lagradost.quicknovel.providers.ReadfromnetProviderBase.load.2
            @Override // kotlin.jvm.functions.Function2
            public final Integer invoke(ChapterData chapterData, ChapterData chapterData2) {
                int iCompareTo;
                if (!Intrinsics.areEqual(StringsKt.substringAfter$default(chapterData.getName(), Separators.DEFAULT_ROOT_VALUE_SEPARATOR, (String) null, 2, (Object) null), StringsKt.substringAfter$default(chapterData2.getName(), Separators.DEFAULT_ROOT_VALUE_SEPARATOR, (String) null, 2, (Object) null))) {
                    iCompareTo = Integer.parseInt(StringsKt.substringAfter$default(chapterData.getName(), Separators.DEFAULT_ROOT_VALUE_SEPARATOR, (String) null, 2, (Object) null)) - Integer.parseInt(StringsKt.substringAfter$default(chapterData2.getName(), Separators.DEFAULT_ROOT_VALUE_SEPARATOR, (String) null, 2, (Object) null));
                } else {
                    iCompareTo = chapterData.getName().compareTo(chapterData2.getName());
                }
                return Integer.valueOf(iCompareTo);
            }
        };
        CollectionsKt.sortWith(arrayList, new Comparator() { // from class: com.lagradost.quicknovel.providers.ReadfromnetProviderBase$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj4, Object obj5) {
                return ReadfromnetProviderBase.load$lambda$2(anonymousClass2, obj4, obj5);
            }
        });
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj4 : arrayList) {
            if (hashSet.add(((ChapterData) obj4).getUrl())) {
                arrayList2.add(obj4);
            }
        }
        AnonymousClass4 anonymousClass4 = new AnonymousClass4(document, readfromnetProviderBase2, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(readfromnetProviderBase4, strSubstringBefore$default2, str2, arrayList2, false, anonymousClass4, anonymousClass1, 8, null);
        Object obj5 = obj2;
        return objNewStreamResponse$default == obj5 ? obj5 : objNewStreamResponse$default;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int load$lambda$2(Function2 tmp0, Object obj, Object obj2) {
        Intrinsics.checkNotNullParameter(tmp0, "$tmp0");
        return ((Number) tmp0.invoke(obj, obj2)).intValue();
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadfromnetProviderBase$load$4, reason: invalid class name */
    /* JADX INFO: compiled from: ReadfromnetProviderBase.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadfromnetProviderBase$load$4", f = "ReadfromnetProviderBase.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ ReadfromnetProviderBase this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(Document document, ReadfromnetProviderBase readfromnetProviderBase, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$document = document;
            this.this$0 = readfromnetProviderBase;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = new AnonymousClass4(this.$document, this.this$0, continuation);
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
            Element elementSelectFirst = this.$document.selectFirst("#dle-speedbar > div > div > ul > li:nth-child(3) > a > span");
            streamResponse.setAuthor(elementSelectFirst != null ? elementSelectFirst.text() : null);
            streamResponse.setPosterHeaders(this.this$0.baseHeaders);
            ReadfromnetProviderBase readfromnetProviderBase = this.this$0;
            Element elementSelectFirst2 = this.$document.selectFirst("div.box_in > center > div > a > img");
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(readfromnetProviderBase, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
            return Unit.INSTANCE;
        }
    }
}
