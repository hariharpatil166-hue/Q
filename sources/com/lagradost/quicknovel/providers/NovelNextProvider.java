package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.JsonPointer;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.ChapterData;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.LoadResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.ReleaseStatus;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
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
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: NovelNextProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001bJ\u0018\u0010\u001c\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u001a\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001bJ4\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\b2\b\u0010 \u001a\u0004\u0018\u00010\u000e2\b\u0010!\u001a\u0004\u0018\u00010\u000e2\b\u0010\"\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u0010#J\u001c\u0010$\u001a\b\u0012\u0004\u0012\u00020%0\f2\u0006\u0010&\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001bJ\u000e\u0010'\u001a\u0004\u0018\u00010\u000e*\u00020(H\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0014\u0010\u0014\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0013R&\u0010\u0016\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010¨\u0006)"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelNextProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "getOrderBys", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "getSafeImg", "Lorg/jsoup/nodes/Element;", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NovelNextProvider extends MainAPI {
    private final String name = "NovelNext";
    private final String mainUrl = "https://www.novelnext.org";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_novelnext;
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Hot Novel", getMainUrl() + "/allvisit/"), TuplesKt.to("Latest Novel", getMainUrl() + "/dayvisit/"), TuplesKt.to("Completed Novel", getMainUrl() + "/full.html")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Latest", "latest"), TuplesKt.to("Hot", "hot"), TuplesKt.to("Completed", "completed")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelNextProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: NovelNextProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelNextProvider", f = "NovelNextProvider.kt", i = {0, 0, 1, 1, 1, 1, 1}, l = {79, 96, 111}, m = "load", n = {"this", "url", "this", "url", "response", "name", "chapterList"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelNextProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelNextProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelNextProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelNextProvider", f = "NovelNextProvider.kt", i = {}, l = {132}, m = "loadHtml", n = {}, s = {})
    static final class C01471 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01471(Continuation<? super C01471> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelNextProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelNextProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelNextProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelNextProvider", f = "NovelNextProvider.kt", i = {0, 0}, l = {ConstraintLayout.LayoutParams.Table.LAYOUT_EDITOR_ABSOLUTEX}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01481 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01481(Continuation<? super C01481> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelNextProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelNextProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelNextProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelNextProvider", f = "NovelNextProvider.kt", i = {0}, l = {65}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01491 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01491(Continuation<? super C01491> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelNextProvider.this.search(null, this);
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
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getSafeImg(Element element) {
        Element elementSelectFirst = element.selectFirst("img");
        if (elementSelectFirst == null) {
            return null;
        }
        String strAttr = elementSelectFirst.attr("data-src");
        Intrinsics.checkNotNull(strAttr);
        if (strAttr.length() <= 0) {
            strAttr = null;
        }
        if (strAttr == null) {
            strAttr = elementSelectFirst.attr("src");
        }
        Intrinsics.checkNotNull(strAttr);
        String string = StringsKt.trim((CharSequence) strAttr).toString();
        if (StringsKt.startsWith$default(string, "data:image", false, 2, (Object) null)) {
            String strAttr2 = elementSelectFirst.attr("data-src");
            Intrinsics.checkNotNull(strAttr2);
            if (strAttr2.length() <= 0 || StringsKt.startsWith$default(strAttr2, "data:image", false, 2, (Object) null)) {
                return null;
            }
            return MainAPIKt.fixUrl(this, strAttr2);
        }
        if (string.length() > 0) {
            return MainAPIKt.fixUrl(this, string);
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01481 c01481;
        String string;
        final NovelNextProvider novelNextProvider;
        StringBuilder sbAppend;
        String str4;
        SearchResponse searchResponseNewSearchResponse$default;
        if (continuation instanceof C01481) {
            c01481 = (C01481) continuation;
            if ((c01481.label & Integer.MIN_VALUE) != 0) {
                c01481.label -= Integer.MIN_VALUE;
            } else {
                c01481 = new C01481(continuation);
            }
        } else {
            c01481 = new C01481(continuation);
        }
        Object obj = c01481.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01481.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = str == null ? getMainUrl() + "/allvisit/" : str;
            if (i > 1) {
                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "?", false, 2, (Object) null)) {
                    sbAppend = new StringBuilder().append(str5);
                    str4 = "&page=";
                } else {
                    sbAppend = new StringBuilder().append(str5);
                    str4 = "?page=";
                }
                string = sbAppend.append(str4).append(i).toString();
            } else {
                string = str5;
            }
            Requests app = MainActivity.INSTANCE.getApp();
            c01481.L$0 = this;
            c01481.L$1 = string;
            c01481.label = 1;
            Object obj2 = Requests.get$default(app, string, null, null, null, null, false, 0, null, 0L, null, false, null, c01481, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            novelNextProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            string = (String) c01481.L$1;
            novelNextProvider = (NovelNextProvider) c01481.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("#list-page .list .row, .list-page .row");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(".col-xs-7 h3 a");
            if (elementSelectFirst == null) {
                searchResponseNewSearchResponse$default = null;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String string2 = StringsKt.trim((CharSequence) strText).toString();
                String strAttr = elementSelectFirst.attr("href");
                Intrinsics.checkNotNull(strAttr);
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelNextProvider, string2, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelNextProvider$loadMainPage$novels$1$1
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
                        NovelNextProvider novelNextProvider2 = this.this$0;
                        Element element2 = element;
                        Intrinsics.checkNotNullExpressionValue(element2, "$element");
                        newSearchResponse.setPosterUrl(novelNextProvider2.getSafeImg(element2));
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
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01491 c01491;
        final NovelNextProvider novelNextProvider;
        SearchResponse searchResponseNewSearchResponse$default;
        if (continuation instanceof C01491) {
            c01491 = (C01491) continuation;
            if ((c01491.label & Integer.MIN_VALUE) != 0) {
                c01491.label -= Integer.MIN_VALUE;
            } else {
                c01491 = new C01491(continuation);
            }
        } else {
            c01491 = new C01491(continuation);
        }
        Object obj = c01491.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01491.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/search?keyword=" + URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            c01491.L$0 = this;
            c01491.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01491, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelNextProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelNextProvider = (NovelNextProvider) c01491.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("#list-page .list .row, .list-page .row");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(".col-xs-7 h3 a");
            if (elementSelectFirst == null) {
                searchResponseNewSearchResponse$default = null;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String string = StringsKt.trim((CharSequence) strText).toString();
                String strAttr = elementSelectFirst.attr("href");
                Intrinsics.checkNotNull(strAttr);
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelNextProvider, string, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelNextProvider$search$2$1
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
                        NovelNextProvider novelNextProvider2 = this.this$0;
                        Element element2 = element;
                        Intrinsics.checkNotNullExpressionValue(element2, "$element");
                        newSearchResponse.setPosterUrl(novelNextProvider2.getSafeImg(element2));
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0202 A[Catch: Exception -> 0x026e, TryCatch #0 {Exception -> 0x026e, blocks: (B:49:0x01f3, B:51:0x0202, B:52:0x0217, B:54:0x021d, B:56:0x022b, B:59:0x0235, B:58:0x0231), top: B:77:0x01f3 }] */
    /* JADX WARN: Code duplicated, block: B:54:0x021d A[Catch: Exception -> 0x026e, TryCatch #0 {Exception -> 0x026e, blocks: (B:49:0x01f3, B:51:0x0202, B:52:0x0217, B:54:0x021d, B:56:0x022b, B:59:0x0235, B:58:0x0231), top: B:77:0x01f3 }] */
    /* JADX WARN: Code duplicated, block: B:58:0x0231 A[Catch: Exception -> 0x026e, TryCatch #0 {Exception -> 0x026e, blocks: (B:49:0x01f3, B:51:0x0202, B:52:0x0217, B:54:0x021d, B:56:0x022b, B:59:0x0235, B:58:0x0231), top: B:77:0x01f3 }] */
    /* JADX WARN: Code duplicated, block: B:67:0x0286  */
    /* JADX WARN: Code duplicated, block: B:72:0x02c4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:87:0x0297 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:89:0x0280 A[SYNTHETIC] */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String str2;
        Object obj;
        NovelNextProvider novelNextProvider;
        String strText;
        String string;
        Document document;
        ArrayList arrayList;
        String str3;
        NovelNextProvider novelNextProvider2;
        Object obj2;
        String str4;
        List list;
        String str5;
        NovelNextProvider novelNextProvider3;
        Document document2;
        String str6;
        String str7;
        String str8;
        String str9;
        String strText2;
        HashSet hashSet;
        ArrayList arrayList2;
        String text;
        Element elementSelectFirst;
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
        Object objNewStreamResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        String str10 = "href";
        String str11 = "span.nchr-text";
        if (i != 0) {
            if (i == 1) {
                String str12 = (String) anonymousClass1.L$1;
                NovelNextProvider novelNextProvider4 = (NovelNextProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                novelNextProvider = novelNextProvider4;
                obj = objNewStreamResponse$default;
                str2 = str12;
            } else if (i == 2) {
                list = (List) anonymousClass1.L$4;
                str5 = (String) anonymousClass1.L$3;
                document2 = (Document) anonymousClass1.L$2;
                str4 = (String) anonymousClass1.L$1;
                novelNextProvider3 = (NovelNextProvider) anonymousClass1.L$0;
                try {
                    ResultKt.throwOnFailure(objNewStreamResponse$default);
                    str8 = "select(...)";
                    str9 = "ul.list-chapter li a";
                    str7 = "span.nchr-text";
                    str6 = "href";
                    obj2 = coroutine_suspended;
                    try {
                        text = ((NiceResponse) objNewStreamResponse$default).getText();
                        if (text.length() > 0) {
                            Elements elementsSelect = Jsoup.parse(text).select(str9);
                            Intrinsics.checkNotNullExpressionValue(elementsSelect, str8);
                            for (Element element : elementsSelect) {
                                String str13 = str7;
                                elementSelectFirst = element.selectFirst(str13);
                                if (elementSelectFirst != null || (strText3 = elementSelectFirst.text()) == null) {
                                    strText3 = element.text();
                                }
                                String str14 = strText3;
                                String str15 = str6;
                                String strAttr = element.attr(str15);
                                Intrinsics.checkNotNull(str14);
                                Intrinsics.checkNotNull(strAttr);
                                list.add(MainAPIKt.newChapterData$default(novelNextProvider3, str14, strAttr, false, null, 12, null));
                                str7 = str13;
                                str6 = str15;
                            }
                        }
                    } catch (Exception unused) {
                    }
                } catch (Exception unused2) {
                    obj2 = coroutine_suspended;
                }
                String str16 = str5;
                String str17 = str4;
                hashSet = new HashSet();
                arrayList2 = new ArrayList();
                for (Object obj3 : list) {
                    if (hashSet.add(((ChapterData) obj3).getUrl())) {
                        arrayList2.add(obj3);
                    }
                }
                NovelNextProvider novelNextProvider5 = novelNextProvider3;
                AnonymousClass4 anonymousClass4 = new AnonymousClass4(document2, novelNextProvider3, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelNextProvider5, str16, str17, arrayList2, false, anonymousClass4, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj2) {
                    return obj2;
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
        if (obj == coroutine_suspended) {
            coroutine_suspended = coroutine_suspended;
            return coroutine_suspended;
        }
        coroutine_suspended = coroutine_suspended;
        novelNextProvider = this;
        Document document3 = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst2 = document3.selectFirst("div.col-xs-12 > h3.title");
        if (elementSelectFirst2 == null || (strText = elementSelectFirst2.text()) == null || (string = StringsKt.trim((CharSequence) strText).toString()) == null) {
            return null;
        }
        String str18 = (String) CollectionsKt.last(StringsKt.split$default((CharSequence) StringsKt.trimEnd(str2, JsonPointer.SEPARATOR), new char[]{JsonPointer.SEPARATOR}, false, 0, 6, (Object) null));
        ArrayList arrayList3 = new ArrayList();
        Elements elementsSelect2 = document3.select("ul.list-chapter li a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        for (Element element2 : elementsSelect2) {
            String str19 = str11;
            Element elementSelectFirst3 = element2.selectFirst(str19);
            if (elementSelectFirst3 == null || (strText2 = elementSelectFirst3.text()) == null) {
                strText2 = element2.text();
            }
            String str20 = strText2;
            String str21 = str10;
            String strAttr2 = element2.attr(str21);
            Intrinsics.checkNotNull(str20);
            Intrinsics.checkNotNull(strAttr2);
            arrayList3.add(MainAPIKt.newChapterData$default(novelNextProvider, str20, strAttr2, false, null, 12, null));
            str10 = str21;
            str11 = str19;
        }
        String str22 = str11;
        String str23 = str10;
        try {
            Requests app2 = MainActivity.INSTANCE.getApp();
            String str24 = novelNextProvider.getMainUrl() + "/ajax/chapter-archive?novelId=" + str18;
            anonymousClass1.L$0 = novelNextProvider;
            anonymousClass1.L$1 = str2;
            anonymousClass1.L$2 = document3;
            anonymousClass1.L$3 = string;
            anonymousClass1.L$4 = arrayList3;
            anonymousClass1.label = 2;
            str6 = str23;
            str7 = str22;
            str8 = "select(...)";
            arrayList = arrayList3;
            str9 = "ul.list-chapter li a";
            str3 = string;
            novelNextProvider2 = novelNextProvider;
            document = document3;
            Object obj4 = coroutine_suspended;
            try {
                Object obj5 = Requests.get$default(app2, str24, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                obj2 = obj4;
                if (obj5 == obj2) {
                    return obj2;
                }
                str4 = str2;
                objNewStreamResponse$default = obj5;
                list = arrayList;
                str5 = str3;
                novelNextProvider3 = novelNextProvider2;
                document2 = document;
                text = ((NiceResponse) objNewStreamResponse$default).getText();
                if (text.length() > 0) {
                    Elements elementsSelect3 = Jsoup.parse(text).select(str9);
                    Intrinsics.checkNotNullExpressionValue(elementsSelect3, str8);
                    while (r1.hasNext()) {
                        String str110 = str7;
                        elementSelectFirst = element.selectFirst(str110);
                        if (elementSelectFirst != null) {
                            strText3 = element.text();
                        } else {
                            strText3 = element.text();
                        }
                        String str111 = strText3;
                        String str112 = str6;
                        String strAttr3 = element.attr(str112);
                        Intrinsics.checkNotNull(str111);
                        Intrinsics.checkNotNull(strAttr3);
                        list.add(MainAPIKt.newChapterData$default(novelNextProvider3, str111, strAttr3, false, null, 12, null));
                        str7 = str110;
                        str6 = str112;
                    }
                }
                String str113 = str5;
                String str114 = str4;
                hashSet = new HashSet();
                arrayList2 = new ArrayList();
                while (r3.hasNext()) {
                    if (hashSet.add(((ChapterData) obj3).getUrl())) {
                        arrayList2.add(obj3);
                    }
                }
                NovelNextProvider novelNextProvider6 = novelNextProvider3;
                AnonymousClass4 anonymousClass5 = new AnonymousClass4(document2, novelNextProvider3, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelNextProvider6, str113, str114, arrayList2, false, anonymousClass5, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj2) {
                    return obj2;
                }
                return objNewStreamResponse$default;
            } catch (Exception unused3) {
                obj2 = obj4;
                str4 = str2;
                list = arrayList;
                str5 = str3;
                novelNextProvider3 = novelNextProvider2;
                document2 = document;
            }
        } catch (Exception unused4) {
            document = document3;
            arrayList = arrayList3;
            str3 = string;
            novelNextProvider2 = novelNextProvider;
            obj2 = coroutine_suspended;
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelNextProvider$load$4, reason: invalid class name */
    /* JADX INFO: compiled from: NovelNextProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelNextProvider$load$4", f = "NovelNextProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $response;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ NovelNextProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(Document document, NovelNextProvider novelNextProvider, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$response = document;
            this.this$0 = novelNextProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = new AnonymousClass4(this.$response, this.this$0, continuation);
            anonymousClass4.L$0 = obj;
            return anonymousClass4;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass4) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:22:0x0065  */
        /* JADX WARN: Code duplicated, block: B:43:0x00d1  */
        /* JADX WARN: Code duplicated, block: B:56:0x00f6  */
        /* JADX WARN: Code duplicated, block: B:60:0x0102  */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            String strFixUrl;
            String lowerCase;
            String strText;
            String strText2;
            String strReplace$default;
            String strText3;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            Element elementSelectFirst = this.$response.selectFirst(".book img, .cover img, .info-holder img, .col-xs-12 > div > img, .lazy");
            ReleaseStatus releaseStatus = null;
            if (elementSelectFirst != null) {
                String strAttr = elementSelectFirst.attr("data-src");
                Intrinsics.checkNotNull(strAttr);
                if (strAttr.length() <= 0) {
                    strAttr = null;
                }
                if (strAttr == null) {
                    strAttr = elementSelectFirst.attr("src");
                }
                Intrinsics.checkNotNull(strAttr);
                if (StringsKt.startsWith$default(strAttr, "data:image", false, 2, (Object) null)) {
                    strAttr = elementSelectFirst.attr("data-src");
                    Intrinsics.checkNotNull(strAttr);
                    if (strAttr.length() <= 0 || StringsKt.startsWith$default(strAttr, "data:image", false, 2, (Object) null)) {
                        strAttr = null;
                    }
                }
                if (strAttr != null) {
                    strFixUrl = MainAPIKt.fixUrl(this.this$0, strAttr);
                } else {
                    strFixUrl = null;
                }
            } else {
                strFixUrl = null;
            }
            streamResponse.setPosterUrl(strFixUrl);
            Element elementSelectFirst2 = this.$response.selectFirst(".desc-text");
            streamResponse.setSynopsis((elementSelectFirst2 == null || (strText3 = elementSelectFirst2.text()) == null) ? null : StringsKt.trim((CharSequence) strText3).toString());
            Element elementSelectFirst3 = this.$response.selectFirst("ul.info > li:contains(Author:)");
            streamResponse.setAuthor((elementSelectFirst3 == null || (strText2 = elementSelectFirst3.text()) == null || (strReplace$default = StringsKt.replace$default(strText2, "Author:", "", false, 4, (Object) null)) == null) ? null : StringsKt.trim((CharSequence) strReplace$default).toString());
            Element elementSelectFirst4 = this.$response.selectFirst("ul.info > li:contains(Status:)");
            if (elementSelectFirst4 == null || (strText = elementSelectFirst4.text()) == null) {
                lowerCase = "";
            } else {
                lowerCase = strText.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (lowerCase == null) {
                    lowerCase = "";
                }
            }
            switch (lowerCase.hashCode()) {
                case -1402931637:
                    if (lowerCase.equals("completed")) {
                        releaseStatus = ReleaseStatus.Completed;
                    }
                    break;
                case -1318566021:
                    if (lowerCase.equals("ongoing")) {
                        releaseStatus = ReleaseStatus.Ongoing;
                    }
                    break;
                case 100571:
                    if (lowerCase.equals("end")) {
                        releaseStatus = ReleaseStatus.Completed;
                    }
                    break;
                case 406421644:
                    if (lowerCase.equals("on-going")) {
                        releaseStatus = ReleaseStatus.Ongoing;
                    }
                    break;
            }
            streamResponse.setStatus(releaseStatus);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01471 c01471;
        if (continuation instanceof C01471) {
            c01471 = (C01471) continuation;
            if ((c01471.label & Integer.MIN_VALUE) != 0) {
                c01471.label -= Integer.MIN_VALUE;
            } else {
                c01471 = new C01471(continuation);
            }
        } else {
            c01471 = new C01471(continuation);
        }
        Object obj = c01471.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01471.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01471.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01471, 4094, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("#chr-content");
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select("script, noscript, .ads, .adsbygoogle").remove();
        return elementSelectFirst.html();
    }
}
