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
import java.net.URLEncoder;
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
import kotlin.io.encoding.Base64;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: NovelHallProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J\u0018\u0010\u0015\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J4\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\b2\b\u0010\u0019\u001a\u0004\u0018\u00010\f2\b\u0010\u001a\u001a\u0004\u0018\u00010\f2\b\u0010\u001b\u001a\u0004\u0018\u00010\fH\u0096@¢\u0006\u0002\u0010\u001cJ\u001c\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u001f0\u001e2\u0006\u0010 \u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000e¨\u0006!"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelHallProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NovelHallProvider extends MainAPI {
    private final String name = "Novel Hall";
    private final String mainUrl = "https://novelhall.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_novelhall;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelHallProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: NovelHallProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelHallProvider", f = "NovelHallProvider.kt", i = {0, 0}, l = {ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE, Base64.mimeLineLength}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return NovelHallProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelHallProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelHallProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelHallProvider", f = "NovelHallProvider.kt", i = {}, l = {86}, m = "loadHtml", n = {}, s = {})
    static final class C01391 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01391(Continuation<? super C01391> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelHallProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelHallProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelHallProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelHallProvider", f = "NovelHallProvider.kt", i = {0, 0}, l = {21}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01401 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01401(Continuation<? super C01401> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelHallProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelHallProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelHallProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelHallProvider", f = "NovelHallProvider.kt", i = {0}, l = {35}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01411 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01411(Continuation<? super C01411> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelHallProvider.this.search(null, this);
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

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01401 c01401;
        String str4;
        NovelHallProvider novelHallProvider;
        SearchResponse searchResponseNewSearchResponse$default;
        if (continuation instanceof C01401) {
            c01401 = (C01401) continuation;
            if ((c01401.label & Integer.MIN_VALUE) != 0) {
                c01401.label -= Integer.MIN_VALUE;
            } else {
                c01401 = new C01401(continuation);
            }
        } else {
            c01401 = new C01401(continuation);
        }
        Object obj = c01401.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01401.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = getMainUrl() + "/all2022-" + i + ".html";
            Requests app = MainActivity.INSTANCE.getApp();
            c01401.L$0 = this;
            c01401.L$1 = str5;
            c01401.label = 1;
            Object obj2 = Requests.get$default(app, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c01401, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str5;
            obj = obj2;
            novelHallProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01401.L$1;
            novelHallProvider = (NovelHallProvider) c01401.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = Jsoup.parse(((NiceResponse) obj).getText()).select("li.btm");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            Element elementSelectFirst = it.next().selectFirst("a");
            if (elementSelectFirst == null) {
                searchResponseNewSearchResponse$default = null;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String string = StringsKt.trim((CharSequence) strText).toString();
                NovelHallProvider novelHallProvider2 = novelHallProvider;
                String strAttr = elementSelectFirst.attr("href");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelHallProvider2, string, MainAPIKt.fixUrl(novelHallProvider2, strAttr), false, null, 12, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01411 c01411;
        NovelHallProvider novelHallProvider;
        if (continuation instanceof C01411) {
            c01411 = (C01411) continuation;
            if ((c01411.label & Integer.MIN_VALUE) != 0) {
                c01411.label -= Integer.MIN_VALUE;
            } else {
                c01411 = new C01411(continuation);
            }
        } else {
            c01411 = new C01411(continuation);
        }
        Object obj = c01411.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01411.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/index.php?s=so&module=book&keyword=" + URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            c01411.L$0 = this;
            c01411.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01411, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelHallProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelHallProvider = (NovelHallProvider) c01411.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = Jsoup.parse(((NiceResponse) obj).getText()).select("table tr");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            Element elementSelectFirst = it.next().selectFirst("td:nth-of-type(2)");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                Element elementSelectFirst2 = elementSelectFirst.selectFirst("a");
                if (elementSelectFirst2 != null) {
                    Intrinsics.checkNotNull(elementSelectFirst2);
                    String strText = elementSelectFirst.text();
                    Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                    String string = StringsKt.trim((CharSequence) StringsKt.replace$default(new Regex("\\t+").replace(strText, ""), "\n", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null)).toString();
                    NovelHallProvider novelHallProvider2 = novelHallProvider;
                    String strAttr = elementSelectFirst2.attr("href");
                    Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelHallProvider2, string, MainAPIKt.fixUrl(novelHallProvider2, strAttr), false, null, 12, null);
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
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        NovelHallProvider novelHallProvider;
        String str2;
        String string;
        String str3;
        int i;
        Element element;
        String string2;
        Element element2;
        String strText;
        String strReplace$default;
        String strReplace$default2;
        String strReplace$default3;
        String string3;
        String strText2;
        String strReplace$default4;
        String strReplace$default5;
        String strText3;
        String string4;
        String strText4;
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
                String str4 = (String) anonymousClass1.L$1;
                novelHallProvider = (NovelHallProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str4;
                obj = coroutine_suspended;
            } else {
                if (i2 != 2) {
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
        novelHallProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj2;
        Document document = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
        Element elementSelectFirst = document.selectFirst(".book-info > h1");
        if (elementSelectFirst == null || (strText4 = elementSelectFirst.text()) == null || (string = StringsKt.trim((CharSequence) strText4).toString()) == null) {
            string = "Untitled";
        }
        String str5 = string;
        Element elementSelectFirst2 = document.selectFirst("meta[property=og:image]");
        String strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("content") : null;
        String str6 = "";
        String str7 = strAttr == null ? "" : strAttr;
        Element elementSelectFirst3 = document.selectFirst(".intro");
        String str8 = (elementSelectFirst3 == null || (strText3 = elementSelectFirst3.text()) == null || (string4 = StringsKt.trim((CharSequence) strText3).toString()) == null) ? "" : string4;
        Elements elementsSelect = document.select(".total span");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Iterator<Element> it = elementsSelect.iterator();
        while (true) {
            if (!it.hasNext()) {
                str3 = str6;
                i = 2;
                element = null;
                break;
            }
            Element next = it.next();
            String strText5 = next.text();
            Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
            str3 = str6;
            Iterator<Element> it2 = it;
            element = next;
            i = 2;
            if (StringsKt.contains$default((CharSequence) strText5, (CharSequence) "Author", false, 2, (Object) null)) {
                break;
            }
            str6 = str3;
            it = it2;
        }
        Element element3 = element;
        if (element3 == null || (strText2 = element3.text()) == null || (strReplace$default4 = StringsKt.replace$default(strText2, "Author：", "", false, 4, (Object) null)) == null || (strReplace$default5 = StringsKt.replace$default(strReplace$default4, "Author:", "", false, 4, (Object) null)) == null || (string2 = StringsKt.trim((CharSequence) strReplace$default5).toString()) == null) {
            string2 = "Unknown";
        }
        Elements elementsSelect2 = document.select(".total span");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        Iterator<Element> it3 = elementsSelect2.iterator();
        while (true) {
            if (!it3.hasNext()) {
                element2 = null;
                break;
            }
            Element next2 = it3.next();
            String strText6 = next2.text();
            Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
            Iterator<Element> it4 = it3;
            if (StringsKt.contains$default((CharSequence) strText6, (CharSequence) "Status", false, i, (Object) null)) {
                element2 = next2;
                break;
            }
            it3 = it4;
        }
        Element element4 = element2;
        String str9 = (element4 == null || (strText = element4.text()) == null || (strReplace$default = StringsKt.replace$default(strText, "Status：", "", false, 4, (Object) null)) == null || (strReplace$default2 = StringsKt.replace$default(strReplace$default, "Status:", "", false, 4, (Object) null)) == null || (strReplace$default3 = StringsKt.replace$default(strReplace$default2, "Active", "Ongoing", false, 4, (Object) null)) == null || (string3 = StringsKt.trim((CharSequence) strReplace$default3).toString()) == null) ? str3 : string3;
        Elements elementsSelect3 = document.select(".total a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
        Elements elements = elementsSelect3;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
        Iterator<Element> it5 = elements.iterator();
        while (it5.hasNext()) {
            String strText7 = it5.next().text();
            Intrinsics.checkNotNullExpressionValue(strText7, "text(...)");
            arrayList.add(StringsKt.trim((CharSequence) strText7).toString());
        }
        ArrayList arrayList2 = arrayList;
        Elements elementsSelect4 = document.select("#morelist ul > li a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
        Elements elements2 = elementsSelect4;
        ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements2, 10));
        for (Element element5 : elements2) {
            String strText8 = element5.text();
            Intrinsics.checkNotNullExpressionValue(strText8, "text(...)");
            String string5 = StringsKt.trim((CharSequence) strText8).toString();
            NovelHallProvider novelHallProvider2 = novelHallProvider;
            String strAttr2 = element5.attr("href");
            Intrinsics.checkNotNullExpressionValue(strAttr2, "attr(...)");
            arrayList3.add(MainAPIKt.newChapterData$default(novelHallProvider2, string5, MainAPIKt.fixUrl(novelHallProvider2, strAttr2), false, null, 12, null));
        }
        AnonymousClass2 anonymousClass2 = new AnonymousClass2(str7, str8, string2, arrayList2, str9, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = i;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelHallProvider, str5, str2, arrayList3, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelHallProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: NovelHallProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelHallProvider$load$2", f = "NovelHallProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $cover;
        final /* synthetic */ List<String> $genres;
        final /* synthetic */ String $statusText;
        final /* synthetic */ String $summary;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, String str3, List<String> list, String str4, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$summary = str2;
            this.$author = str3;
            this.$genres = list;
            this.$statusText = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$cover, this.$summary, this.$author, this.$genres, this.$statusText, continuation);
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
            streamResponse.setPosterUrl(this.$cover);
            streamResponse.setSynopsis(this.$summary);
            streamResponse.setAuthor(this.$author);
            streamResponse.setTags(this.$genres);
            MainAPIKt.setStatus(streamResponse, this.$statusText);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01391 c01391;
        String strHtml;
        if (continuation instanceof C01391) {
            c01391 = (C01391) continuation;
            if ((c01391.label & Integer.MIN_VALUE) != 0) {
                c01391.label -= Integer.MIN_VALUE;
            } else {
                c01391 = new C01391(continuation);
            }
        } else {
            c01391 = new C01391(continuation);
        }
        Object obj = c01391.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01391.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01391.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01391, 4094, null);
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
        Element elementSelectFirst = Jsoup.parse(((NiceResponse) obj).getText()).selectFirst("#htmlContent");
        return (elementSelectFirst == null || (strHtml = elementSelectFirst.html()) == null) ? "" : strHtml;
    }
}
