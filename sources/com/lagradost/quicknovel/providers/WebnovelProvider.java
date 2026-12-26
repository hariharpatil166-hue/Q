package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.util.Separators;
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
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: WebnovelProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u001bJ\u0018\u0010\u001c\u001a\u0004\u0018\u00010\f2\u0006\u0010\u001a\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u001bJ4\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\b2\b\u0010 \u001a\u0004\u0018\u00010\f2\b\u0010!\u001a\u0004\u0018\u00010\f2\b\u0010\"\u001a\u0004\u0018\u00010\fH\u0096@¢\u0006\u0002\u0010#J\u001e\u0010$\u001a\b\u0012\u0004\u0012\u00020%0\u00122\u0006\u0010&\u001a\u00020'2\u0006\u0010(\u001a\u00020\u0004H\u0002J\u001c\u0010)\u001a\b\u0012\u0004\u0012\u00020%0\u00122\u0006\u0010*\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u001bR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR&\u0010\u0011\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u00130\u0012X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R&\u0010\u0016\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u00130\u0012X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0015¨\u0006+"}, d2 = {"Lcom/lagradost/quicknovel/providers/WebnovelProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "tags", "getTags", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseNovels", "Lcom/lagradost/quicknovel/SearchResponse;", "document", "Lorg/jsoup/nodes/Document;", "isCategory", "search", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class WebnovelProvider extends MainAPI {
    private final String name = "Webnovel";
    private final String mainUrl = "https://www.webnovel.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_webnovel;
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Popular", "1"), TuplesKt.to("Recommended", "2"), TuplesKt.to("Most Collections", "3"), TuplesKt.to("Rating", "4"), TuplesKt.to("Time Updated", "5")});
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "0"), TuplesKt.to("Action", "novel-action-male"), TuplesKt.to("Animation, Comics, Games", "novel-acg-male"), TuplesKt.to("Eastern", "novel-eastern-male"), TuplesKt.to("Fantasy", "novel-fantasy-male"), TuplesKt.to("Games", "novel-games-male"), TuplesKt.to("History", "novel-history-male"), TuplesKt.to("Horror", "novel-horror-male"), TuplesKt.to("Realistic", "novel-realistic-male"), TuplesKt.to("Sci-fi", "novel-scifi-male"), TuplesKt.to("Sports", "novel-sports-male"), TuplesKt.to("Urban", "novel-urban-male"), TuplesKt.to("War", "novel-war-male")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebnovelProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: WebnovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebnovelProvider", f = "WebnovelProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1}, l = {89, 98, 119}, m = "load", n = {"this", "url", "this", "url", "title", "cover", "synopsis", "author"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5"})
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
            return WebnovelProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebnovelProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebnovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebnovelProvider", f = "WebnovelProvider.kt", i = {}, l = {127}, m = "loadHtml", n = {}, s = {})
    static final class C02201 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C02201(Continuation<? super C02201> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WebnovelProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebnovelProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebnovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebnovelProvider", f = "WebnovelProvider.kt", i = {0, 0}, l = {74}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C02211 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02211(Continuation<? super C02211> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WebnovelProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebnovelProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WebnovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebnovelProvider", f = "WebnovelProvider.kt", i = {0}, l = {82}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C02221 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02221(Continuation<? super C02221> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WebnovelProvider.this.search(null, this);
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

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final List<SearchResponse> parseNovels(Document document, boolean isCategory) {
        String str = isCategory ? ".j_category_wrapper li" : ".j_list_container li";
        String str2 = isCategory ? "data-original" : "src";
        Elements elementsSelect = document.select(str);
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(".g_thumb");
            Object searchResponse = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr = elementSelectFirst.attr("title");
                Element elementSelectFirst2 = element.selectFirst(".g_thumb > img");
                String strAttr2 = elementSelectFirst2 != null ? elementSelectFirst2.attr(str2) : null;
                String strAttr3 = elementSelectFirst.attr("href");
                Intrinsics.checkNotNull(strAttr);
                Intrinsics.checkNotNull(strAttr3);
                searchResponse = new SearchResponse(strAttr, MainAPIKt.fixUrl(this, strAttr3), strAttr2 != null ? "https:" + strAttr2 : null, null, null, getName(), null, 88, null);
            }
            if (searchResponse != null) {
                arrayList.add(searchResponse);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C02211 c02211;
        String str4;
        String str5;
        WebnovelProvider webnovelProvider;
        if (continuation instanceof C02211) {
            c02211 = (C02211) continuation;
            if ((c02211.label & Integer.MIN_VALUE) != 0) {
                c02211.label -= Integer.MIN_VALUE;
            } else {
                c02211 = new C02211(continuation);
            }
        } else {
            c02211 = new C02211(continuation);
        }
        Object obj = c02211.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02211.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str6 = getMainUrl() + "/stories/";
            if (str3 != null && !Intrinsics.areEqual(str3, "0")) {
                str4 = str6 + str3;
            } else {
                str4 = str6 + "novel";
            }
            String str7 = str4 + "?orderBy=" + (str2 == null ? "1" : str2) + "&pageIndex=" + i;
            str5 = Intrinsics.areEqual(str3, "0") ? str7 + "&gender=1" : str7;
            Requests app = MainActivity.INSTANCE.getApp();
            c02211.L$0 = this;
            c02211.L$1 = str5;
            c02211.label = 1;
            Object obj2 = Requests.get$default(app, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c02211, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            webnovelProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str5 = (String) c02211.L$1;
            webnovelProvider = (WebnovelProvider) c02211.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = Jsoup.parse(((NiceResponse) obj).getText());
        Intrinsics.checkNotNull(document);
        return new HeadMainPageResponse(str5, webnovelProvider.parseNovels(document, true));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C02221 c02221;
        WebnovelProvider webnovelProvider;
        if (continuation instanceof C02221) {
            c02221 = (C02221) continuation;
            if ((c02221.label & Integer.MIN_VALUE) != 0) {
                c02221.label -= Integer.MIN_VALUE;
            } else {
                c02221 = new C02221(continuation);
            }
        } else {
            c02221 = new C02221(continuation);
        }
        Object obj = c02221.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02221.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/search?keywords=" + StringsKt.replace$default(str, Separators.DEFAULT_ROOT_VALUE_SEPARATOR, "+", false, 4, (Object) null) + "&pageIndex=1";
            Requests app = MainActivity.INSTANCE.getApp();
            c02221.L$0 = this;
            c02221.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c02221, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            webnovelProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            webnovelProvider = (WebnovelProvider) c02221.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = Jsoup.parse(((NiceResponse) obj).getText());
        Intrinsics.checkNotNull(document);
        return webnovelProvider.parseNovels(document, false);
    }

    /* JADX WARN: Code duplicated, block: B:56:0x01e3  */
    /* JADX WARN: Code duplicated, block: B:58:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:59:0x01f6  */
    /* JADX WARN: Code duplicated, block: B:61:0x01f9  */
    /* JADX WARN: Code duplicated, block: B:62:0x01fc  */
    /* JADX WARN: Code duplicated, block: B:66:0x0214  */
    /* JADX WARN: Code duplicated, block: B:68:0x0222  */
    /* JADX WARN: Code duplicated, block: B:70:0x0227  */
    /* JADX WARN: Code duplicated, block: B:78:0x02bc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String str2;
        Object obj;
        Object obj2;
        WebnovelProvider webnovelProvider;
        Element next;
        String str3;
        Object obj3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        WebnovelProvider webnovelProvider2;
        Element elementNextElementSibling;
        String strText;
        String str9;
        Iterator<Element> it;
        Element elementSelectFirst;
        String strText2;
        Element elementSelectFirst2;
        Iterator<Element> it2;
        String strAttr;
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
                String str10 = (String) anonymousClass1.L$1;
                WebnovelProvider webnovelProvider3 = (WebnovelProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                webnovelProvider = webnovelProvider3;
                obj = objNewStreamResponse$default;
                str2 = str10;
            } else if (i == 2) {
                str5 = (String) anonymousClass1.L$5;
                String str11 = (String) anonymousClass1.L$4;
                String str12 = (String) anonymousClass1.L$3;
                String str13 = (String) anonymousClass1.L$2;
                String str14 = (String) anonymousClass1.L$1;
                webnovelProvider2 = (WebnovelProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str3 = "select(...)";
                obj3 = coroutine_suspended;
                str7 = str13;
                str8 = str12;
                str6 = str11;
                str4 = str14;
                Document document = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
                ArrayList arrayList = new ArrayList();
                Elements elementsSelect = document.select(".volume-item");
                str9 = str3;
                Intrinsics.checkNotNullExpressionValue(elementsSelect, str9);
                it = elementsSelect.iterator();
                while (it.hasNext()) {
                    Element next2 = it.next();
                    elementSelectFirst = next2.selectFirst("h4");
                    if (elementSelectFirst != null) {
                        strText2 = elementSelectFirst.text();
                    } else {
                        strText2 = null;
                    }
                    if (strText2 == null) {
                        strText2 = "Volume";
                    } else {
                        Intrinsics.checkNotNull(strText2);
                    }
                    Elements elementsSelect2 = next2.select("li");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect2, str9);
                    for (Element element : elementsSelect2) {
                        elementSelectFirst2 = element.selectFirst("a");
                        if (elementSelectFirst2 == null) {
                            it2 = it;
                        } else {
                            Intrinsics.checkNotNull(elementSelectFirst2);
                            String strAttr2 = elementSelectFirst2.attr("title");
                            it2 = it;
                            strAttr = elementSelectFirst2.attr("href");
                            Elements elementsSelect3 = element.select("svg");
                            Intrinsics.checkNotNullExpressionValue(elementsSelect3, str9);
                            boolean z = !elementsSelect3.isEmpty();
                            Intrinsics.checkNotNull(strAttr);
                            if (strAttr.length() <= 0 && !z) {
                                WebnovelProvider webnovelProvider4 = webnovelProvider2;
                                arrayList.add(MainAPIKt.newChapterData$default(webnovelProvider4, strText2 + ": " + strAttr2, MainAPIKt.fixUrl(webnovelProvider4, strAttr), false, null, 12, null));
                            }
                            it = it2;
                            str9 = str9;
                        }
                        it = it2;
                        str9 = str9;
                    }
                }
                AnonymousClass3 anonymousClass3 = new AnonymousClass3(str6, str5, str8, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(webnovelProvider2, str7, str4, arrayList, false, anonymousClass3, anonymousClass1, 8, null);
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
        anonymousClass1.L$0 = this;
        str2 = str;
        anonymousClass1.L$1 = str2;
        anonymousClass1.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        webnovelProvider = this;
        Document document2 = Jsoup.parse(((NiceResponse) obj).getText());
        Element elementSelectFirst3 = document2.selectFirst(".g_thumb > img");
        String strAttr3 = elementSelectFirst3 != null ? elementSelectFirst3.attr("alt") : null;
        if (strAttr3 == null) {
            strAttr3 = "No Title";
        }
        String str15 = strAttr3;
        Element elementSelectFirst4 = document2.selectFirst(".g_thumb > img");
        String strAttr4 = elementSelectFirst4 != null ? elementSelectFirst4.attr("src") : null;
        Element elementSelectFirst5 = document2.selectFirst(".j_synopsis > p");
        String strText3 = elementSelectFirst5 != null ? elementSelectFirst5.text() : null;
        Elements elementsSelect4 = document2.select(".det-info .c_s");
        Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
        Iterator<Element> it3 = elementsSelect4.iterator();
        do {
            if (!it3.hasNext()) {
                next = null;
                break;
            }
            next = it3.next();
            strText = next.text();
            Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
        } while (!Intrinsics.areEqual(StringsKt.trim((CharSequence) strText).toString(), "Author:"));
        Element element2 = next;
        String strText4 = (element2 == null || (elementNextElementSibling = element2.nextElementSibling()) == null) ? null : elementNextElementSibling.text();
        String str16 = StringsKt.removeSuffix(str2, (CharSequence) "/") + "/catalog";
        Requests app2 = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = webnovelProvider;
        anonymousClass1.L$1 = str2;
        anonymousClass1.L$2 = str15;
        anonymousClass1.L$3 = strAttr4;
        anonymousClass1.L$4 = strText3;
        anonymousClass1.L$5 = strText4;
        anonymousClass1.label = 2;
        String str17 = strText4;
        str3 = "select(...)";
        String str18 = strText3;
        String str19 = strAttr4;
        WebnovelProvider webnovelProvider5 = webnovelProvider;
        Object obj4 = Requests.get$default(app2, str16, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj3 = obj2;
        if (obj4 == obj3) {
            return obj3;
        }
        str4 = str2;
        objNewStreamResponse$default = obj4;
        str5 = str17;
        str6 = str18;
        str7 = str15;
        str8 = str19;
        webnovelProvider2 = webnovelProvider5;
        Document document3 = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
        ArrayList arrayList2 = new ArrayList();
        Elements elementsSelect5 = document3.select(".volume-item");
        str9 = str3;
        Intrinsics.checkNotNullExpressionValue(elementsSelect5, str9);
        it = elementsSelect5.iterator();
        while (it.hasNext()) {
            Element next3 = it.next();
            elementSelectFirst = next3.selectFirst("h4");
            if (elementSelectFirst != null) {
                strText2 = elementSelectFirst.text();
            } else {
                strText2 = null;
            }
            if (strText2 == null) {
                strText2 = "Volume";
            } else {
                Intrinsics.checkNotNull(strText2);
            }
            Elements elementsSelect6 = next3.select("li");
            Intrinsics.checkNotNullExpressionValue(elementsSelect6, str9);
            while (r11.hasNext()) {
                elementSelectFirst2 = element.selectFirst("a");
                if (elementSelectFirst2 == null) {
                    it2 = it;
                } else {
                    Intrinsics.checkNotNull(elementSelectFirst2);
                    String strAttr5 = elementSelectFirst2.attr("title");
                    it2 = it;
                    strAttr = elementSelectFirst2.attr("href");
                    Elements elementsSelect7 = element.select("svg");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect7, str9);
                    boolean z2 = !elementsSelect7.isEmpty();
                    Intrinsics.checkNotNull(strAttr);
                    if (strAttr.length() <= 0) {
                    }
                    it = it2;
                    str9 = str9;
                }
                it = it2;
                str9 = str9;
            }
        }
        AnonymousClass3 anonymousClass4 = new AnonymousClass3(str6, str5, str8, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.L$2 = null;
        anonymousClass1.L$3 = null;
        anonymousClass1.L$4 = null;
        anonymousClass1.L$5 = null;
        anonymousClass1.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(webnovelProvider2, str7, str4, arrayList2, false, anonymousClass4, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj3) {
            return obj3;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WebnovelProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: WebnovelProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WebnovelProvider$load$3", f = "WebnovelProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $cover;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(String str, String str2, String str3, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$synopsis = str;
            this.$author = str2;
            this.$cover = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$synopsis, this.$author, this.$cover, continuation);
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
            streamResponse.setSynopsis(this.$synopsis);
            streamResponse.setAuthor(this.$author);
            String str = this.$cover;
            streamResponse.setPosterUrl(str != null ? "https:" + str : null);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C02201 c02201;
        if (continuation instanceof C02201) {
            c02201 = (C02201) continuation;
            if ((c02201.label & Integer.MIN_VALUE) != 0) {
                c02201.label -= Integer.MIN_VALUE;
            } else {
                c02201 = new C02201(continuation);
            }
        } else {
            c02201 = new C02201(continuation);
        }
        Object obj = c02201.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02201.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c02201.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c02201, 4094, null);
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
        Document document = Jsoup.parse(((NiceResponse) obj).getText());
        document.select(".para-comment").remove();
        Element elementSelectFirst = document.selectFirst(".cha-tit");
        String strOuterHtml = elementSelectFirst != null ? elementSelectFirst.outerHtml() : null;
        if (strOuterHtml == null) {
            strOuterHtml = "";
        }
        Element elementSelectFirst2 = document.selectFirst(".cha-words");
        String strOuterHtml2 = elementSelectFirst2 != null ? elementSelectFirst2.outerHtml() : null;
        return strOuterHtml + (strOuterHtml2 != null ? strOuterHtml2 : "");
    }
}
