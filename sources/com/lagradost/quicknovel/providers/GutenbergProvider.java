package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.io.doubleparser.FastDoubleMath;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.DownloadLink;
import com.lagradost.quicknovel.EpubResponse;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.LoadResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.common.R;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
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
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Element;
import org.jsoup.parser.Parser;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: GutenbergProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\tH\u0096@¢\u0006\u0002\u0010\u001bJ\u0018\u0010\u001c\u001a\u0004\u0018\u00010\t2\u0006\u0010\u001a\u001a\u00020\tH\u0096@¢\u0006\u0002\u0010\u001bJ4\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u000b2\b\u0010 \u001a\u0004\u0018\u00010\t2\b\u0010!\u001a\u0004\u0018\u00010\t2\b\u0010\"\u001a\u0004\u0018\u00010\tH\u0096@¢\u0006\u0002\u0010#J\u001c\u0010$\u001a\b\u0012\u0004\u0012\u00020%0\u00142\u0006\u0010\u001a\u001a\u00020\tH\u0082@¢\u0006\u0002\u0010\u001bJ\u001e\u0010&\u001a\n\u0012\u0004\u0012\u00020%\u0018\u00010\u00142\u0006\u0010'\u001a\u00020\tH\u0096@¢\u0006\u0002\u0010\u001bR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\t0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u00020\u000bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0014\u0010\u000e\u001a\u00020\tX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\tX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\t0\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017¨\u0006("}, d2 = {"Lcom/lagradost/quicknovel/providers/GutenbergProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "headers", "", "", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "tags", "", "Lkotlin/Pair;", "getTags", "()Ljava/util/List;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseGutenbergCatalog", "Lcom/lagradost/quicknovel/SearchResponse;", "search", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class GutenbergProvider extends MainAPI {
    private final String name = "Project Gutenberg";
    private final String mainUrl = "https://www.gutenberg.org";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_placeholder;
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Popular", "ebooks/search.opds/?sort_order=downloads"), TuplesKt.to("New", "ebooks/search.opds/?sort_order=release_date")});
    private final Map<String, String> headers = MapsKt.mapOf(TuplesKt.to("User-Agent", "EpistemeReader/1.0 (Android)"));

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.GutenbergProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: GutenbergProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.GutenbergProvider", f = "GutenbergProvider.kt", i = {0, 0}, l = {HttpStatusCodesKt.HTTP_EARLY_HINTS, 155}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return GutenbergProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.GutenbergProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: GutenbergProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.GutenbergProvider", f = "GutenbergProvider.kt", i = {0}, l = {FastDoubleMath.DOUBLE_SIGNIFICAND_WIDTH}, m = "loadMainPage", n = {"url"}, s = {"L$0"})
    static final class C00761 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00761(Continuation<? super C00761> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return GutenbergProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.GutenbergProvider$parseGutenbergCatalog$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: GutenbergProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.GutenbergProvider", f = "GutenbergProvider.kt", i = {0}, l = {67}, m = "parseGutenbergCatalog", n = {"this"}, s = {"L$0"})
    static final class C00771 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00771(Continuation<? super C00771> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return GutenbergProvider.this.parseGutenbergCatalog(null, this);
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) {
        return null;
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
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00761 c00761;
        String str4;
        if (continuation instanceof C00761) {
            c00761 = (C00761) continuation;
            if ((c00761.label & Integer.MIN_VALUE) != 0) {
                c00761.label -= Integer.MIN_VALUE;
            } else {
                c00761 = new C00761(continuation);
            }
        } else {
            c00761 = new C00761(continuation);
        }
        Object gutenbergCatalog = c00761.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00761.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(gutenbergCatalog);
            String str5 = str3;
            if (str5 == null || StringsKt.isBlank(str5) || Intrinsics.areEqual(str3, "null") || Intrinsics.areEqual(str3, "All") || Intrinsics.areEqual(str3, "none")) {
                str3 = "ebooks/search.opds/?sort_order=downloads";
            }
            str4 = i > 1 ? getMainUrl() + "/" + str3 + (StringsKt.contains$default((CharSequence) str3, (CharSequence) "?", false, 2, (Object) null) ? "&" : "?") + "start_index=" + (((i - 1) * 25) + 1) : getMainUrl() + "/" + str3;
            c00761.L$0 = str4;
            c00761.label = 1;
            gutenbergCatalog = parseGutenbergCatalog(str4, c00761);
            if (gutenbergCatalog == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00761.L$0;
            ResultKt.throwOnFailure(gutenbergCatalog);
        }
        return new HeadMainPageResponse(str4, (List) gutenbergCatalog);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws UnsupportedEncodingException {
        return parseGutenbergCatalog(getMainUrl() + "/ebooks/search.opds/?query=" + URLEncoder.encode(str, "utf-8"), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:58:0x0183  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object parseGutenbergCatalog(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00771 c00771;
        final GutenbergProvider gutenbergProvider;
        String strText;
        int i;
        Element next;
        String strAttr;
        List<String> groupValues;
        String str2;
        if (continuation instanceof C00771) {
            c00771 = (C00771) continuation;
            if ((c00771.label & Integer.MIN_VALUE) != 0) {
                c00771.label -= Integer.MIN_VALUE;
            } else {
                c00771 = new C00771(continuation);
            }
        } else {
            c00771 = new C00771(continuation);
        }
        Object obj = c00771.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00771.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.headers;
            c00771.L$0 = this;
            c00771.label = 1;
            Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, c00771, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            gutenbergProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            gutenbergProvider = (GutenbergProvider) c00771.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = Jsoup.parse(((NiceResponse) obj).getText(), "", Parser.xmlParser()).select("entry");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("title");
            SearchResponse searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null && (strText = elementSelectFirst.text()) != null) {
                Intrinsics.checkNotNull(strText);
                String string = StringsKt.trim((CharSequence) strText).toString();
                if (string != null) {
                    Elements elementsSelect2 = element.select("link");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                    Iterator<Element> it = elementsSelect2.iterator();
                    do {
                        if (!it.hasNext()) {
                            i = 1;
                            next = null;
                            break;
                        }
                        next = it.next();
                        Element element2 = next;
                        String strAttr2 = element2.attr("rel");
                        Intrinsics.checkNotNull(strAttr2);
                        if (StringsKt.contains$default((CharSequence) strAttr2, (CharSequence) "subsection", false, 2, (Object) null)) {
                            i = 1;
                            break;
                        }
                        String strAttr3 = element2.attr("type");
                        Intrinsics.checkNotNull(strAttr3);
                        str2 = strAttr3;
                        i = 1;
                        if (StringsKt.contains((CharSequence) str2, (CharSequence) "profile=opds-catalog", true)) {
                            break;
                        }
                    } while (!StringsKt.contains((CharSequence) str2, (CharSequence) "application/atom+xml", true));
                    Element element3 = next;
                    if (element3 != null && (strAttr = element3.attr("href")) != null) {
                        if (strAttr.length() <= 0) {
                            strAttr = null;
                        }
                        if (strAttr != null) {
                            MatchResult matchResultFind$default = Regex.find$default(new Regex("/ebooks/(\\d+)"), strAttr, 0, 2, null);
                            String str3 = (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null) ? null : groupValues.get(i);
                            final String str4 = str3 != null ? "https://www.gutenberg.org/cache/epub/" + str3 + "/pg" + str3 + ".cover.medium.jpg" : null;
                            GutenbergProvider gutenbergProvider2 = gutenbergProvider;
                            searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(gutenbergProvider2, string, MainAPIKt.fixUrl(gutenbergProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.GutenbergProvider$parseGutenbergCatalog$2$1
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
                                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, str4));
                                }
                            }, 4, null);
                        }
                    }
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x025e  */
    /* JADX WARN: Code duplicated, block: B:102:0x0260  */
    /* JADX WARN: Code duplicated, block: B:104:0x0264  */
    /* JADX WARN: Code duplicated, block: B:106:0x0276  */
    /* JADX WARN: Code duplicated, block: B:107:0x0279  */
    /* JADX WARN: Code duplicated, block: B:109:0x027e  */
    /* JADX WARN: Code duplicated, block: B:111:0x0282  */
    /* JADX WARN: Code duplicated, block: B:113:0x028d  */
    /* JADX WARN: Code duplicated, block: B:114:0x0290  */
    /* JADX WARN: Code duplicated, block: B:116:0x029a  */
    /* JADX WARN: Code duplicated, block: B:117:0x029d  */
    /* JADX WARN: Code duplicated, block: B:119:0x02a7  */
    /* JADX WARN: Code duplicated, block: B:120:0x02aa  */
    /* JADX WARN: Code duplicated, block: B:123:0x02b4  */
    /* JADX WARN: Code duplicated, block: B:126:0x02d1  */
    /* JADX WARN: Code duplicated, block: B:128:0x02d4  */
    /* JADX WARN: Code duplicated, block: B:129:0x02d7  */
    /* JADX WARN: Code duplicated, block: B:69:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:96:0x0247  */
    /* JADX WARN: Code duplicated, block: B:98:0x0252  */
    /* JADX WARN: Code duplicated, block: B:99:0x0254  */
    /* JADX WARN: Instruction removed from duplicated block: B:109:0x027e, please report this as an issue */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        GutenbergProvider gutenbergProvider;
        String str2;
        String string;
        String strText;
        String strText2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        Object obj2;
        Element element;
        String str8;
        Iterator<Element> it;
        String str9;
        String str10;
        boolean z;
        int i;
        Object obj3;
        int i2;
        AnonymousClass1 anonymousClass2;
        String upperCase;
        LinkEntry linkEntry;
        String strText3;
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
        Object objNewEpubResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = anonymousClass1.label;
        if (i3 != 0) {
            if (i3 == 1) {
                String str11 = (String) anonymousClass1.L$1;
                gutenbergProvider = (GutenbergProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewEpubResponse$default);
                str2 = str11;
                obj = coroutine_suspended;
            } else {
                if (i3 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewEpubResponse$default);
            }
        }
        ResultKt.throwOnFailure(objNewEpubResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        Map<String, String> map = this.headers;
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        Object obj4 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
        obj = coroutine_suspended;
        if (obj4 == obj) {
            return obj;
        }
        gutenbergProvider = this;
        str2 = str;
        objNewEpubResponse$default = obj4;
        String str12 = "";
        Element elementSelectFirst = Jsoup.parse(((NiceResponse) objNewEpubResponse$default).getText(), "", Parser.xmlParser()).selectFirst("entry");
        if (elementSelectFirst == null) {
            return null;
        }
        String str13 = "title";
        Element elementSelectFirst2 = elementSelectFirst.selectFirst("title");
        if (elementSelectFirst2 == null || (strText3 = elementSelectFirst2.text()) == null || (string = StringsKt.trim((CharSequence) strText3).toString()) == null) {
            string = "Unknown Book";
        }
        String str14 = string;
        Element elementSelectFirst3 = elementSelectFirst.selectFirst("author name");
        if (elementSelectFirst3 == null || (strText = elementSelectFirst3.text()) == null) {
            Element elementSelectFirst4 = elementSelectFirst.selectFirst("author");
            strText = elementSelectFirst4 != null ? elementSelectFirst4.text() : null;
        }
        Element elementSelectFirst5 = elementSelectFirst.selectFirst("content");
        if (elementSelectFirst5 == null || (strText2 = elementSelectFirst5.text()) == null) {
            Element elementSelectFirst6 = elementSelectFirst.selectFirst("summary");
            strText2 = elementSelectFirst6 != null ? elementSelectFirst6.text() : null;
        }
        Elements elementsSelect = elementSelectFirst.select("link");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Iterator<Element> it2 = elementsSelect.iterator();
        while (true) {
            str3 = "rel";
            str4 = "href";
            str5 = str12;
            if (!it2.hasNext()) {
                str6 = str2;
                str7 = str14;
                obj2 = obj;
                element = null;
                break;
            }
            Element next = it2.next();
            Element element2 = next;
            String strAttr = element2.attr("rel");
            String strAttr2 = element2.attr("href");
            Intrinsics.checkNotNull(strAttr);
            Iterator<Element> it3 = it2;
            String str15 = strAttr;
            element = next;
            str6 = str2;
            str7 = str14;
            obj2 = obj;
            if (StringsKt.contains$default((CharSequence) str15, (CharSequence) "image", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str15, (CharSequence) "thumbnail", false, 2, (Object) null)) {
                Intrinsics.checkNotNull(strAttr2);
                if (!StringsKt.startsWith$default(strAttr2, "data:", false, 2, (Object) null) && strAttr2.length() > 0) {
                    break;
                }
            }
            str12 = str5;
            str2 = str6;
            it2 = it3;
            str14 = str7;
            obj = obj2;
        }
        Element element3 = element;
        String strAttr3 = element3 != null ? element3.attr("href") : null;
        Elements elementsSelect2 = elementSelectFirst.select("link");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        ArrayList arrayList = new ArrayList();
        Iterator<Element> it4 = elementsSelect2.iterator();
        while (it4.hasNext()) {
            Element next2 = it4.next();
            String strAttr4 = next2.attr(str3);
            Intrinsics.checkNotNull(strAttr4);
            if (StringsKt.contains((CharSequence) strAttr4, (CharSequence) "acquisition", true)) {
                String strAttr5 = next2.attr(str4);
                Intrinsics.checkNotNull(strAttr5);
                if (strAttr5.length() <= 0) {
                    strAttr5 = null;
                }
                if (strAttr5 == null) {
                    str8 = str4;
                    it = it4;
                    anonymousClass2 = anonymousClass1;
                    str9 = str13;
                    str10 = str3;
                    linkEntry = null;
                } else {
                    String strAttr6 = next2.attr("type");
                    if (strAttr6 == null) {
                        strAttr6 = str5;
                    } else {
                        Intrinsics.checkNotNull(strAttr6);
                    }
                    String strAttr7 = next2.attr(str13);
                    if (strAttr7 == null) {
                        strAttr7 = str5;
                    } else {
                        Intrinsics.checkNotNull(strAttr7);
                    }
                    String str16 = strAttr6;
                    boolean zContains = StringsKt.contains((CharSequence) str16, (CharSequence) "epub", true);
                    if (zContains) {
                        str8 = str4;
                        it = it4;
                        str9 = str13;
                        str10 = str3;
                        z = false;
                        i = 2;
                        obj3 = null;
                        if (StringsKt.contains$default((CharSequence) strAttr5, (CharSequence) "noimages", false, 2, (Object) null)) {
                            i2 = 0;
                        }
                        if (zContains) {
                            anonymousClass2 = anonymousClass1;
                            strAttr7 = StringsKt.contains$default((CharSequence) strAttr5, (CharSequence) "noimages", false, 2, (Object) null) ? "EPUB (no images)" : "EPUB";
                            linkEntry = new LinkEntry(i2, strAttr7, MainAPIKt.fixUrl(gutenbergProvider, strAttr5));
                        } else {
                            anonymousClass2 = anonymousClass1;
                        }
                        if (zContains) {
                            if (StringsKt.contains((CharSequence) str16, (CharSequence) "pdf", true)) {
                                strAttr7 = "PDF";
                            } else if (StringsKt.contains((CharSequence) str16, (CharSequence) "mobi", true)) {
                                strAttr7 = "MOBI";
                            } else if (StringsKt.contains((CharSequence) str16, (CharSequence) "txt", true)) {
                                strAttr7 = "TXT";
                            } else if (strAttr7.length() <= 0) {
                                upperCase = StringsKt.substringAfterLast$default(strAttr6, "/", (String) null, 2, (Object) null).toUpperCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                                if (upperCase.length() <= 0) {
                                    upperCase = null;
                                }
                                if (upperCase == null) {
                                    strAttr7 = "Download";
                                } else {
                                    strAttr7 = upperCase;
                                }
                            }
                        }
                        linkEntry = new LinkEntry(i2, strAttr7, MainAPIKt.fixUrl(gutenbergProvider, strAttr5));
                    } else {
                        str8 = str4;
                        it = it4;
                        str9 = str13;
                        str10 = str3;
                        z = false;
                        i = 2;
                        obj3 = null;
                    }
                    if (zContains) {
                        String str17 = strAttr5;
                        if (!StringsKt.contains$default(str17, "kindle", z, i, obj3) && !StringsKt.contains$default(str17, "kf8", z, i, obj3)) {
                            i2 = 1;
                        } else if (StringsKt.contains((CharSequence) str16, (CharSequence) "txt", true)) {
                            i2 = 2;
                        } else if (StringsKt.contains((CharSequence) str16, (CharSequence) "pdf", true)) {
                            i2 = 3;
                        } else {
                            i2 = 99;
                        }
                    } else if (StringsKt.contains((CharSequence) str16, (CharSequence) "txt", true)) {
                        i2 = 2;
                    } else if (StringsKt.contains((CharSequence) str16, (CharSequence) "pdf", true)) {
                        i2 = 3;
                    } else {
                        i2 = 99;
                    }
                    if (zContains) {
                        anonymousClass2 = anonymousClass1;
                        if (StringsKt.contains$default((CharSequence) strAttr5, (CharSequence) "noimages", false, 2, (Object) null)) {
                        }
                        linkEntry = new LinkEntry(i2, strAttr7, MainAPIKt.fixUrl(gutenbergProvider, strAttr5));
                    } else {
                        anonymousClass2 = anonymousClass1;
                    }
                    if (zContains) {
                        if (StringsKt.contains((CharSequence) str16, (CharSequence) "pdf", true)) {
                            strAttr7 = "PDF";
                        } else if (StringsKt.contains((CharSequence) str16, (CharSequence) "mobi", true)) {
                            strAttr7 = "MOBI";
                        } else if (StringsKt.contains((CharSequence) str16, (CharSequence) "txt", true)) {
                            strAttr7 = "TXT";
                        } else if (strAttr7.length() <= 0) {
                            upperCase = StringsKt.substringAfterLast$default(strAttr6, "/", (String) null, 2, (Object) null).toUpperCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                            if (upperCase.length() <= 0) {
                                upperCase = null;
                            }
                            if (upperCase == null) {
                                strAttr7 = "Download";
                            } else {
                                strAttr7 = upperCase;
                            }
                        }
                    }
                    linkEntry = new LinkEntry(i2, strAttr7, MainAPIKt.fixUrl(gutenbergProvider, strAttr5));
                }
            } else {
                str8 = str4;
                it = it4;
                anonymousClass2 = anonymousClass1;
                str9 = str13;
                str10 = str3;
                linkEntry = null;
            }
            if (linkEntry != null) {
                arrayList.add(linkEntry);
            }
            anonymousClass1 = anonymousClass2;
            str4 = str8;
            it4 = it;
            str13 = str9;
            str3 = str10;
        }
        AnonymousClass1 anonymousClass3 = anonymousClass1;
        List<LinkEntry> listSortedWith = CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.lagradost.quicknovel.providers.GutenbergProvider$load$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((GutenbergProvider.LinkEntry) t).getPriority()), Integer.valueOf(((GutenbergProvider.LinkEntry) t2).getPriority()));
            }
        });
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith, 10));
        for (LinkEntry linkEntry2 : listSortedWith) {
            arrayList2.add(new DownloadLink(linkEntry2.getUrl(), linkEntry2.getName(), null, null, null, null, 0L, 124, null));
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList3 = new ArrayList();
        for (Object obj5 : arrayList2) {
            if (hashSet.add(((DownloadLink) obj5).getUrl())) {
                arrayList3.add(obj5);
            }
        }
        ArrayList arrayList4 = arrayList3;
        if (arrayList4.isEmpty()) {
            return null;
        }
        AnonymousClass2 anonymousClass4 = new AnonymousClass2(strText, gutenbergProvider, strAttr3, strText2, null);
        anonymousClass3.L$0 = null;
        anonymousClass3.L$1 = null;
        anonymousClass3.label = 2;
        objNewEpubResponse$default = MainAPIKt.newEpubResponse$default(gutenbergProvider, str7, str6, arrayList4, false, anonymousClass4, anonymousClass3, 8, null);
        Object obj6 = obj2;
        return objNewEpubResponse$default == obj6 ? obj6 : objNewEpubResponse$default;
    }

    /* JADX INFO: compiled from: GutenbergProvider.kt */
    @Metadata(d1 = {"\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0004*\u0001\u0000\b\u008a\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0005HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J,\u0010\u0010\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001¢\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\t¨\u0006\u0017"}, d2 = {"com/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry", "", "priority", "", "name", "", "url", "(ILjava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getPriority", "()I", "getUrl", "component1", "component2", "component3", "copy", "(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class LinkEntry {
        private final String name;
        private final int priority;
        private final String url;

        public static /* synthetic */ LinkEntry copy$default(LinkEntry linkEntry, int i, String str, String str2, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = linkEntry.priority;
            }
            if ((i2 & 2) != 0) {
                str = linkEntry.name;
            }
            if ((i2 & 4) != 0) {
                str2 = linkEntry.url;
            }
            return linkEntry.copy(i, str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getPriority() {
            return this.priority;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        public final LinkEntry copy(int priority, String name, String url) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(url, "url");
            return new LinkEntry(priority, name, url);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof LinkEntry)) {
                return false;
            }
            LinkEntry linkEntry = (LinkEntry) other;
            return this.priority == linkEntry.priority && Intrinsics.areEqual(this.name, linkEntry.name) && Intrinsics.areEqual(this.url, linkEntry.url);
        }

        public int hashCode() {
            return (((Integer.hashCode(this.priority) * 31) + this.name.hashCode()) * 31) + this.url.hashCode();
        }

        public String toString() {
            return "LinkEntry(priority=" + this.priority + ", name=" + this.name + ", url=" + this.url + ")";
        }

        public LinkEntry(int i, String name, String url) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(url, "url");
            this.priority = i;
            this.name = name;
            this.url = url;
        }

        public final String getName() {
            return this.name;
        }

        public final int getPriority() {
            return this.priority;
        }

        public final String getUrl() {
            return this.url;
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.GutenbergProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: GutenbergProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/EpubResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.GutenbergProvider$load$2", f = "GutenbergProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<EpubResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $authorName;
        final /* synthetic */ String $coverUrl;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ GutenbergProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, GutenbergProvider gutenbergProvider, String str2, String str3, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$authorName = str;
            this.this$0 = gutenbergProvider;
            this.$coverUrl = str2;
            this.$synopsis = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$authorName, this.this$0, this.$coverUrl, this.$synopsis, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(EpubResponse epubResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(epubResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            EpubResponse epubResponse = (EpubResponse) this.L$0;
            epubResponse.setAuthor(this.$authorName);
            epubResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, this.$coverUrl));
            String str = this.$synopsis;
            if (str == null) {
                str = "";
            }
            epubResponse.setSynopsis("[Download-Only Ebook Provider]\n\n" + str);
            epubResponse.setTags(CollectionsKt.listOf("Download-Only"));
            return Unit.INSTANCE;
        }
    }
}
