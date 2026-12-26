package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.JsonPointer;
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
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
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
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: ChrysanthemumGardenProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\u0018\u00002\u00020\u0001:\u0001&B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0017J\u0018\u0010\u0018\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0016\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0017J4\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\b2\b\u0010\u001c\u001a\u0004\u0018\u00010\f2\b\u0010\u001d\u001a\u0004\u0018\u00010\f2\b\u0010\u001e\u001a\u0004\u0018\u00010\fH\u0096@¢\u0006\u0002\u0010\u001fJ\u0016\u0010 \u001a\b\u0012\u0004\u0012\u00020\"0!2\u0006\u0010#\u001a\u00020\fH\u0002J\u001c\u0010$\u001a\b\u0012\u0004\u0012\u00020\"0!2\u0006\u0010%\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0017R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0016\u0010\u000f\u001a\n \u0011*\u0004\u0018\u00010\u00100\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000e¨\u0006'"}, d2 = {"Lcom/lagradost/quicknovel/providers/ChrysanthemumGardenProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "name", "getName", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseNovels", "", "Lcom/lagradost/quicknovel/SearchResponse;", "html", "search", "query", "CGNovel", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class ChrysanthemumGardenProvider extends MainAPI {
    private final String name = "Chrysanthemum Garden";
    private final String mainUrl = "https://chrysanthemumgarden.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.chrysanthemumgarden;
    private final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChrysanthemumGardenProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider", f = "ChrysanthemumGardenProvider.kt", i = {0, 0}, l = {75, 96}, m = "load", n = {"this", "novelUrl"}, s = {"L$0", "L$1"})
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
            return ChrysanthemumGardenProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChrysanthemumGardenProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider", f = "ChrysanthemumGardenProvider.kt", i = {}, l = {105}, m = "loadHtml", n = {}, s = {})
    static final class C00461 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00461(Continuation<? super C00461> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChrysanthemumGardenProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChrysanthemumGardenProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider", f = "ChrysanthemumGardenProvider.kt", i = {0, 0}, l = {28}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00471 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00471(Continuation<? super C00471> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChrysanthemumGardenProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChrysanthemumGardenProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider", f = "ChrysanthemumGardenProvider.kt", i = {0, 0}, l = {52}, m = "search", n = {"this", "query"}, s = {"L$0", "L$1"})
    static final class C00481 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00481(Continuation<? super C00481> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChrysanthemumGardenProvider.this.search(null, this);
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

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00471 c00471;
        StringBuilder sbAppend;
        String str4;
        String string;
        ChrysanthemumGardenProvider chrysanthemumGardenProvider;
        if (continuation instanceof C00471) {
            c00471 = (C00471) continuation;
            if ((c00471.label & Integer.MIN_VALUE) != 0) {
                c00471.label -= Integer.MIN_VALUE;
            } else {
                c00471 = new C00471(continuation);
            }
        } else {
            c00471 = new C00471(continuation);
        }
        Object obj = c00471.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00471.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (i == 1) {
                sbAppend = new StringBuilder().append(getMainUrl());
                str4 = "/books/";
            } else {
                sbAppend = new StringBuilder().append(getMainUrl()).append("/books/page/").append(i);
                str4 = "/";
            }
            string = sbAppend.append(str4).toString();
            Requests app = MainActivity.INSTANCE.getApp();
            c00471.L$0 = this;
            c00471.L$1 = string;
            c00471.label = 1;
            Object obj2 = Requests.get$default(app, string, null, null, null, null, false, 0, null, 0L, null, false, null, c00471, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            chrysanthemumGardenProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            string = (String) c00471.L$1;
            chrysanthemumGardenProvider = (ChrysanthemumGardenProvider) c00471.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return new HeadMainPageResponse(string, chrysanthemumGardenProvider.parseNovels(((NiceResponse) obj).getText()));
    }

    private final List<SearchResponse> parseNovels(String html) {
        Element elementSelectFirst;
        Elements elementsSelect = Jsoup.parse(html).select("article");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            String strText = element.select("div.series-genres > a").text();
            Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
            SearchResponse searchResponseNewSearchResponse$default = null;
            final String str = null;
            searchResponseNewSearchResponse$default = null;
            if (!StringsKt.contains((CharSequence) strText, (CharSequence) "Manhua", true) && (elementSelectFirst = element.selectFirst("h2.novel-title > a")) != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText2 = elementSelectFirst.text();
                String strAttr = elementSelectFirst.attr("href");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                String strTrim = StringsKt.trim(StringsKt.removePrefix(strAttr, (CharSequence) getMainUrl()), JsonPointer.SEPARATOR);
                Element elementSelectFirst2 = element.selectFirst("div.novel-cover > img");
                if (elementSelectFirst2 != null) {
                    Intrinsics.checkNotNull(elementSelectFirst2);
                    String strAttr2 = elementSelectFirst2.attr("data-breeze");
                    if (strAttr2.length() == 0) {
                        strAttr2 = elementSelectFirst2.attr("src");
                    }
                    str = strAttr2;
                }
                Intrinsics.checkNotNull(strText2);
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, strText2, strTrim, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider$parseNovels$1$1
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
                        ChrysanthemumGardenProvider chrysanthemumGardenProvider = this.this$0;
                        String str2 = str;
                        if (str2 == null) {
                            str2 = "";
                        }
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrl(chrysanthemumGardenProvider, str2));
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
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00481 c00481;
        String str2;
        ChrysanthemumGardenProvider chrysanthemumGardenProvider;
        List listEmptyList;
        if (continuation instanceof C00481) {
            c00481 = (C00481) continuation;
            if ((c00481.label & Integer.MIN_VALUE) != 0) {
                c00481.label -= Integer.MIN_VALUE;
            } else {
                c00481 = new C00481(continuation);
            }
        } else {
            c00481 = new C00481(continuation);
        }
        Object obj = c00481.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00481.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String str3 = getMainUrl() + "/wp-json/cg/novels";
                Requests app = MainActivity.INSTANCE.getApp();
                c00481.L$0 = this;
                c00481.L$1 = str;
                c00481.label = 1;
                obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c00481, 4094, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                str2 = str;
                chrysanthemumGardenProvider = this;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str2 = (String) c00481.L$1;
                chrysanthemumGardenProvider = (ChrysanthemumGardenProvider) c00481.L$0;
                ResultKt.throwOnFailure(obj);
            }
            String text = ((NiceResponse) obj).getText();
            String str4 = text;
            if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "Just a moment...", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "Verify you are human", false, 2, (Object) null)) {
                return CollectionsKt.emptyList();
            }
            try {
                ObjectMapper mapper = chrysanthemumGardenProvider.mapper;
                Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
                listEmptyList = (List) mapper.readValue(text, new TypeReference<List<? extends CGNovel>>() { // from class: com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider$search$$inlined$readValue$1
                });
            } catch (Exception unused) {
                listEmptyList = CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : listEmptyList) {
                if (StringsKt.contains((CharSequence) ((CGNovel) obj2).getName(), (CharSequence) str2, true)) {
                    arrayList.add(obj2);
                }
            }
            ArrayList<CGNovel> arrayList2 = arrayList;
            ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList2, 10));
            for (CGNovel cGNovel : arrayList2) {
                arrayList3.add(MainAPIKt.newSearchResponse$default(chrysanthemumGardenProvider, cGNovel.getName(), StringsKt.trim(StringsKt.removePrefix(cGNovel.getLink(), (CharSequence) chrysanthemumGardenProvider.getMainUrl()), JsonPointer.SEPARATOR), false, null, 12, null));
            }
            return arrayList3;
        } catch (Exception unused2) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        Object obj2;
        ChrysanthemumGardenProvider chrysanthemumGardenProvider;
        List<String> groupValues;
        String str2;
        String strFixUrl = str;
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
        Object obj3 = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj3);
            if (!StringsKt.startsWith$default(strFixUrl, "http", false, 2, (Object) null)) {
                strFixUrl = MainAPIKt.fixUrl(this, strFixUrl);
            }
            Requests app = MainActivity.INSTANCE.getApp();
            anonymousClass1.L$0 = this;
            anonymousClass1.L$1 = strFixUrl;
            anonymousClass1.label = 1;
            obj = coroutine_suspended;
            obj2 = Requests.get$default(app, strFixUrl, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
            if (obj2 == obj) {
                return obj;
            }
            chrysanthemumGardenProvider = this;
        } else {
            if (i != 1) {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj3);
                return obj3;
            }
            strFixUrl = (String) anonymousClass1.L$1;
            ChrysanthemumGardenProvider chrysanthemumGardenProvider2 = (ChrysanthemumGardenProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(obj3);
            chrysanthemumGardenProvider = chrysanthemumGardenProvider2;
            obj2 = obj3;
            obj = coroutine_suspended;
        }
        Document document = Jsoup.parse(((NiceResponse) obj2).getText());
        document.select("h1.novel-title > span.novel-raw-title").remove();
        Element elementSelectFirst = document.selectFirst("h1.novel-title");
        String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
        if (strText == null) {
            return null;
        }
        Element elementSelectFirst2 = document.selectFirst("div.novel-cover > img");
        String strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("data-breeze") : null;
        Elements elementsSelect = document.select("div.entry-content > p");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        String strJoinToString$default = CollectionsKt.joinToString$default(elementsSelect, "\n\n", null, null, 0, null, new Function1<Element, CharSequence>() { // from class: com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider$load$summary$1
            @Override // kotlin.jvm.functions.Function1
            public final CharSequence invoke(Element element) {
                String strText2 = element.text();
                Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                return strText2;
            }
        }, 30, null);
        Element elementSelectFirst3 = document.selectFirst("div.novel-info");
        String strOuterHtml = elementSelectFirst3 != null ? elementSelectFirst3.outerHtml() : null;
        if (strOuterHtml == null) {
            strOuterHtml = "";
        }
        MatchResult matchResultFind$default = Regex.find$default(new Regex("Author:\\s*([^<]*)<br>"), strOuterHtml, 0, 2, null);
        String string = (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str2 = groupValues.get(1)) == null) ? null : StringsKt.trim((CharSequence) str2).toString();
        ArrayList arrayList = new ArrayList();
        Elements elementsSelect2 = document.select("div.series-genres > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        Elements elements = elementsSelect2;
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
        Iterator<Element> it = elements.iterator();
        while (it.hasNext()) {
            arrayList2.add(it.next().text());
        }
        arrayList.addAll(arrayList2);
        Elements elementsSelect3 = document.select("a.series-tag");
        Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
        Elements elements2 = elementsSelect3;
        ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements2, 10));
        for (Iterator<Element> it2 = elements2.iterator(); it2.hasNext(); it2 = it2) {
            String strText2 = it2.next().text();
            Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
            arrayList3.add(StringsKt.trim((CharSequence) StringsKt.substringBefore$default(strText2, "(", (String) null, 2, (Object) null)).toString());
        }
        arrayList.addAll(arrayList3);
        Elements elementsSelect4 = document.select("div.chapter-item > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
        Elements elements3 = elementsSelect4;
        ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements3, 10));
        for (Element element : elements3) {
            String strText3 = element.text();
            Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
            String string2 = StringsKt.trim((CharSequence) strText3).toString();
            String strAttr2 = element.attr("href");
            Intrinsics.checkNotNullExpressionValue(strAttr2, "attr(...)");
            arrayList4.add(MainAPIKt.newChapterData$default(chrysanthemumGardenProvider, string2, StringsKt.trim(StringsKt.removePrefix(strAttr2, (CharSequence) chrysanthemumGardenProvider.getMainUrl()), JsonPointer.SEPARATOR), false, null, 12, null));
        }
        AnonymousClass4 anonymousClass4 = chrysanthemumGardenProvider.new AnonymousClass4(strAttr, strJoinToString$default, string, arrayList, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        Object objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(chrysanthemumGardenProvider, strText, strFixUrl, arrayList4, false, anonymousClass4, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider$load$4, reason: invalid class name */
    /* JADX INFO: compiled from: ChrysanthemumGardenProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ChrysanthemumGardenProvider$load$4", f = "ChrysanthemumGardenProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $coverUrl;
        final /* synthetic */ List<String> $genres;
        final /* synthetic */ String $summary;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(String str, String str2, String str3, List<String> list, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$coverUrl = str;
            this.$summary = str2;
            this.$author = str3;
            this.$genres = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = ChrysanthemumGardenProvider.this.new AnonymousClass4(this.$coverUrl, this.$summary, this.$author, this.$genres, continuation);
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
            ChrysanthemumGardenProvider chrysanthemumGardenProvider = ChrysanthemumGardenProvider.this;
            String str = this.$coverUrl;
            if (str == null) {
                str = "";
            }
            streamResponse.setPosterUrl(MainAPIKt.fixUrl(chrysanthemumGardenProvider, str));
            streamResponse.setSynopsis(this.$summary);
            streamResponse.setAuthor(this.$author);
            streamResponse.setTags(CollectionsKt.distinct(this.$genres));
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00461 c00461;
        if (continuation instanceof C00461) {
            c00461 = (C00461) continuation;
            if ((c00461.label & Integer.MIN_VALUE) != 0) {
                c00461.label -= Integer.MIN_VALUE;
            } else {
                c00461 = new C00461(continuation);
            }
        } else {
            c00461 = new C00461(continuation);
        }
        Object obj = c00461.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00461.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00461.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00461, 4094, null);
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
        Element elementSelectFirst = Jsoup.parse(((NiceResponse) obj).getText()).selectFirst("div#novel-content");
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select("[style*='display:none']").remove();
        elementSelectFirst.select("[style*='display: none']").remove();
        elementSelectFirst.select("[style*='overflow:hidden']").remove();
        elementSelectFirst.select("[style*='overflow: hidden']").remove();
        elementSelectFirst.select(".chrys-ads, .announcement, .entry-content_content, script, style").remove();
        return elementSelectFirst.html();
    }

    /* JADX INFO: compiled from: ChrysanthemumGardenProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003HÆ\u0003J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\u000b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/ChrysanthemumGardenProvider$CGNovel;", "", "name", "", "link", "(Ljava/lang/String;Ljava/lang/String;)V", "getLink", "()Ljava/lang/String;", "getName", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class CGNovel {
        private final String link;
        private final String name;

        public static /* synthetic */ CGNovel copy$default(CGNovel cGNovel, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = cGNovel.name;
            }
            if ((i & 2) != 0) {
                str2 = cGNovel.link;
            }
            return cGNovel.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getLink() {
            return this.link;
        }

        public final CGNovel copy(String name, String link) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(link, "link");
            return new CGNovel(name, link);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CGNovel)) {
                return false;
            }
            CGNovel cGNovel = (CGNovel) other;
            return Intrinsics.areEqual(this.name, cGNovel.name) && Intrinsics.areEqual(this.link, cGNovel.link);
        }

        public int hashCode() {
            return (this.name.hashCode() * 31) + this.link.hashCode();
        }

        public String toString() {
            return "CGNovel(name=" + this.name + ", link=" + this.link + ")";
        }

        public CGNovel(String name, String link) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(link, "link");
            this.name = name;
            this.link = link;
        }

        public final String getName() {
            return this.name;
        }

        public final String getLink() {
            return this.link;
        }
    }
}
