package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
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

/* JADX INFO: compiled from: DreamBigTranslationsProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J\u0018\u0010\u0015\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J4\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\b2\b\u0010\u0019\u001a\u0004\u0018\u00010\f2\b\u0010\u001a\u001a\u0004\u0018\u00010\f2\b\u0010\u001b\u001a\u0004\u0018\u00010\fH\u0096@¢\u0006\u0002\u0010\u001cJ\u0016\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u001f0\u001e2\u0006\u0010 \u001a\u00020!H\u0002J\u001c\u0010\"\u001a\b\u0012\u0004\u0012\u00020\u001f0\u001e2\u0006\u0010#\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000e¨\u0006$"}, d2 = {"Lcom/lagradost/quicknovel/providers/DreamBigTranslationsProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseNovels", "", "Lcom/lagradost/quicknovel/SearchResponse;", "document", "Lorg/jsoup/nodes/Document;", "search", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class DreamBigTranslationsProvider extends MainAPI {
    private final String name = "Dream Big Translations";
    private final String mainUrl = "https://www.dreambigtl.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_dreambigtl;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.DreamBigTranslationsProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: DreamBigTranslationsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.DreamBigTranslationsProvider", f = "DreamBigTranslationsProvider.kt", i = {0, 0}, l = {77, 121}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return DreamBigTranslationsProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.DreamBigTranslationsProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: DreamBigTranslationsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.DreamBigTranslationsProvider", f = "DreamBigTranslationsProvider.kt", i = {}, l = {130}, m = "loadHtml", n = {}, s = {})
    static final class C00541 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00541(Continuation<? super C00541> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return DreamBigTranslationsProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.DreamBigTranslationsProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: DreamBigTranslationsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.DreamBigTranslationsProvider", f = "DreamBigTranslationsProvider.kt", i = {0, 0}, l = {52}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00551 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00551(Continuation<? super C00551> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return DreamBigTranslationsProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.DreamBigTranslationsProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: DreamBigTranslationsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.DreamBigTranslationsProvider", f = "DreamBigTranslationsProvider.kt", i = {0}, l = {59}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00561 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00561(Continuation<? super C00561> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return DreamBigTranslationsProvider.this.search(null, this);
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

    /* JADX WARN: Code duplicated, block: B:11:0x005f  */
    private final List<SearchResponse> parseNovels(Document document) {
        String string;
        String strText;
        ArrayList arrayList = new ArrayList();
        List listListOf = CollectionsKt.listOf((Object[]) new String[]{"New Novels", "Ongoing Novels", "Completed Novels"});
        Elements elementsSelect = document.select("#webify-pro-main-nav-menu > li.has-sub");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a");
            if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null) {
                string = "";
            } else {
                Intrinsics.checkNotNull(strText);
                string = StringsKt.trim((CharSequence) strText).toString();
                if (string == null) {
                    string = "";
                }
            }
            if (listListOf.contains(string)) {
                Elements elementsSelect2 = element.select("ul.sub-menu.m-sub li > a");
                Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                for (Element element2 : elementsSelect2) {
                    String strText2 = element2.text();
                    Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                    String string2 = StringsKt.trim((CharSequence) strText2).toString();
                    String strAttr = element2.attr("href");
                    if (strAttr == null) {
                        strAttr = "";
                    } else {
                        Intrinsics.checkNotNull(strAttr);
                    }
                    if (strAttr.length() > 0) {
                        DreamBigTranslationsProvider dreamBigTranslationsProvider = this;
                        arrayList.add(MainAPIKt.newSearchResponse$default(dreamBigTranslationsProvider, string2, MainAPIKt.fixUrl(dreamBigTranslationsProvider, strAttr), false, null, 12, null));
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            Elements elementsSelect3 = document.select("a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
            for (Element element3 : elementsSelect3) {
                String strAttr2 = element3.attr("href");
                if (strAttr2 == null) {
                    strAttr2 = "";
                } else {
                    Intrinsics.checkNotNull(strAttr2);
                }
                String str = strAttr2;
                if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/p/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "disclaimer", false, 2, (Object) null)) {
                    String strText3 = element3.text();
                    Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
                    String string3 = StringsKt.trim((CharSequence) strText3).toString();
                    if (string3.length() > 0) {
                        DreamBigTranslationsProvider dreamBigTranslationsProvider2 = this;
                        arrayList.add(MainAPIKt.newSearchResponse$default(dreamBigTranslationsProvider2, string3, MainAPIKt.fixUrl(dreamBigTranslationsProvider2, strAttr2), false, null, 12, null));
                    }
                }
            }
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (hashSet.add(((SearchResponse) obj).getUrl())) {
                arrayList2.add(obj);
            }
        }
        return arrayList2;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00551 c00551;
        String str4;
        DreamBigTranslationsProvider dreamBigTranslationsProvider;
        if (continuation instanceof C00551) {
            c00551 = (C00551) continuation;
            if ((c00551.label & Integer.MIN_VALUE) != 0) {
                c00551.label -= Integer.MIN_VALUE;
            } else {
                c00551 = new C00551(continuation);
            }
        } else {
            c00551 = new C00551(continuation);
        }
        Object obj = c00551.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00551.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = getMainUrl() + "/p/disclaimer.html";
            Requests app = MainActivity.INSTANCE.getApp();
            c00551.L$0 = this;
            c00551.L$1 = str5;
            c00551.label = 1;
            Object obj2 = Requests.get$default(app, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c00551, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str5;
            obj = obj2;
            dreamBigTranslationsProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00551.L$1;
            dreamBigTranslationsProvider = (DreamBigTranslationsProvider) c00551.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = Jsoup.parse(((NiceResponse) obj).getText());
        Intrinsics.checkNotNull(document);
        return new HeadMainPageResponse(str4, dreamBigTranslationsProvider.parseNovels(document));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00561 c00561;
        DreamBigTranslationsProvider dreamBigTranslationsProvider;
        if (continuation instanceof C00561) {
            c00561 = (C00561) continuation;
            if ((c00561.label & Integer.MIN_VALUE) != 0) {
                c00561.label -= Integer.MIN_VALUE;
            } else {
                c00561 = new C00561(continuation);
            }
        } else {
            c00561 = new C00561(continuation);
        }
        Object obj = c00561.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00561.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/search?q=" + URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            c00561.L$0 = this;
            c00561.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c00561, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            dreamBigTranslationsProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            dreamBigTranslationsProvider = (DreamBigTranslationsProvider) c00561.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = Jsoup.parse(((NiceResponse) obj).getText()).select(".blog-posts.index-post-wrap .blog-post.hentry.index-post");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(".entry-title a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String string = StringsKt.trim((CharSequence) strText).toString();
                String strAttr = elementSelectFirst.attr("href");
                final String str3 = "";
                if (strAttr == null) {
                    strAttr = "";
                } else {
                    Intrinsics.checkNotNull(strAttr);
                }
                Element elementSelectFirst2 = element.selectFirst(".entry-image");
                String strAttr2 = elementSelectFirst2 != null ? elementSelectFirst2.attr("data-image") : null;
                if (strAttr2 != null) {
                    Intrinsics.checkNotNull(strAttr2);
                    str3 = strAttr2;
                }
                if (strAttr.length() > 0) {
                    DreamBigTranslationsProvider dreamBigTranslationsProvider2 = dreamBigTranslationsProvider;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(dreamBigTranslationsProvider2, string, MainAPIKt.fixUrl(dreamBigTranslationsProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.DreamBigTranslationsProvider$search$2$1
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
                            newSearchResponse.setPosterUrl(str3);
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

    /* JADX WARN: Code duplicated, block: B:74:0x0180  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        String str2;
        DreamBigTranslationsProvider dreamBigTranslationsProvider;
        String string;
        String string2;
        Element elementNextElementSibling;
        Elements elementsSelect;
        String str3;
        String string3;
        String strText;
        List<String> groupValues;
        String str4;
        String strText2;
        String string4;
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
        if (i != 0) {
            if (i == 1) {
                String str5 = (String) anonymousClass1.L$1;
                DreamBigTranslationsProvider dreamBigTranslationsProvider2 = (DreamBigTranslationsProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj = coroutine_suspended;
                str2 = str5;
                dreamBigTranslationsProvider = dreamBigTranslationsProvider2;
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
        str2 = str;
        objNewStreamResponse$default = obj2;
        dreamBigTranslationsProvider = this;
        Document document = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
        Element elementSelectFirst = document.selectFirst("h1.entry-title");
        if (elementSelectFirst == null || (strText3 = elementSelectFirst.text()) == null || (string = StringsKt.trim((CharSequence) strText3).toString()) == null) {
            string = "Untitled";
        }
        Element elementSelectFirst2 = document.selectFirst(".post-body img");
        String strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null;
        String str6 = "";
        String str7 = strAttr == null ? "" : strAttr;
        Element elementSelectFirst3 = document.selectFirst(".post-body p");
        String str8 = (elementSelectFirst3 == null || (strText2 = elementSelectFirst3.text()) == null || (string4 = StringsKt.trim((CharSequence) strText2).toString()) == null) ? "" : string4;
        Element elementSelectFirst4 = document.selectFirst(".post-body");
        String strText4 = elementSelectFirst4 != null ? elementSelectFirst4.text() : null;
        if (strText4 == null) {
            strText4 = "";
        }
        MatchResult matchResultFind$default = Regex.find$default(new Regex("(?i)Author:\\s*(.+)"), strText4, 0, 2, null);
        if (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str4 = groupValues.get(1)) == null || (string2 = StringsKt.trim((CharSequence) str4).toString()) == null) {
            string2 = "Unknown";
        }
        String str9 = string2;
        ReleaseStatus releaseStatus = StringsKt.contains$default((CharSequence) str2, (CharSequence) "completed", false, 2, (Object) null) ? ReleaseStatus.Completed : ReleaseStatus.Ongoing;
        ArrayList arrayList = new ArrayList();
        Elements elementsSelect2 = document.select(".chapter-panel");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        for (Element element : elementsSelect2) {
            Element elementSelectFirst5 = element.selectFirst("summary");
            if (elementSelectFirst5 == null || (strText = elementSelectFirst5.text()) == null) {
                str3 = str6;
                string3 = str3;
            } else {
                Intrinsics.checkNotNull(strText);
                string3 = StringsKt.trim((CharSequence) strText).toString();
                if (string3 == null) {
                    str3 = str6;
                    string3 = str3;
                } else {
                    str3 = str6;
                }
            }
            if (Intrinsics.areEqual(string3, "Free Tier")) {
                Elements elementsSelect3 = element.select("ul li a");
                Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
                for (Element element2 : elementsSelect3) {
                    String strText5 = element2.text();
                    Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                    String string5 = StringsKt.trim((CharSequence) strText5).toString();
                    String strAttr2 = element2.attr("href");
                    if (strAttr2 == null) {
                        strAttr2 = str3;
                    } else {
                        Intrinsics.checkNotNull(strAttr2);
                    }
                    if (strAttr2.length() > 0) {
                        DreamBigTranslationsProvider dreamBigTranslationsProvider3 = dreamBigTranslationsProvider;
                        arrayList.add(MainAPIKt.newChapterData$default(dreamBigTranslationsProvider3, string5, MainAPIKt.fixUrl(dreamBigTranslationsProvider3, strAttr2), false, null, 12, null));
                    }
                }
            }
            str6 = str3;
        }
        String str10 = str6;
        if (arrayList.isEmpty()) {
            Elements elementsSelect4 = document.select("h2:contains(List of Chapters), span:contains(List of Chapters)");
            Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
            Element element3 = (Element) CollectionsKt.firstOrNull((List) elementsSelect4);
            if (element3 != null && (elementNextElementSibling = element3.nextElementSibling()) != null && (elementsSelect = elementNextElementSibling.select("li a")) != null) {
                for (Element element4 : elementsSelect) {
                    String strText6 = element4.text();
                    Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
                    String string6 = StringsKt.trim((CharSequence) strText6).toString();
                    String strAttr3 = element4.attr("href");
                    if (strAttr3 == null) {
                        strAttr3 = str10;
                    } else {
                        Intrinsics.checkNotNull(strAttr3);
                    }
                    if (strAttr3.length() > 0) {
                        DreamBigTranslationsProvider dreamBigTranslationsProvider4 = dreamBigTranslationsProvider;
                        arrayList.add(MainAPIKt.newChapterData$default(dreamBigTranslationsProvider4, string6, MainAPIKt.fixUrl(dreamBigTranslationsProvider4, strAttr3), false, null, 12, null));
                    }
                }
            }
        }
        CollectionsKt.reverse(arrayList);
        AnonymousClass4 anonymousClass4 = new AnonymousClass4(str7, str8, str9, releaseStatus, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(dreamBigTranslationsProvider, string, str2, arrayList, false, anonymousClass4, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.DreamBigTranslationsProvider$load$4, reason: invalid class name */
    /* JADX INFO: compiled from: DreamBigTranslationsProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.DreamBigTranslationsProvider$load$4", f = "DreamBigTranslationsProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $authorText;
        final /* synthetic */ String $cover;
        final /* synthetic */ ReleaseStatus $statusText;
        final /* synthetic */ String $summaryText;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(String str, String str2, String str3, ReleaseStatus releaseStatus, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$summaryText = str2;
            this.$authorText = str3;
            this.$statusText = releaseStatus;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = new AnonymousClass4(this.$cover, this.$summaryText, this.$authorText, this.$statusText, continuation);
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
            streamResponse.setPosterUrl(this.$cover);
            streamResponse.setSynopsis(this.$summaryText);
            streamResponse.setAuthor(this.$authorText);
            streamResponse.setStatus(this.$statusText);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00541 c00541;
        String string;
        String strText;
        if (continuation instanceof C00541) {
            c00541 = (C00541) continuation;
            if ((c00541.label & Integer.MIN_VALUE) != 0) {
                c00541.label -= Integer.MIN_VALUE;
            } else {
                c00541 = new C00541(continuation);
            }
        } else {
            c00541 = new C00541(continuation);
        }
        Object obj = c00541.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00541.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00541.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00541, 4094, null);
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
        Element elementSelectFirst = document.selectFirst("h1.entry-title");
        if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null || (string = StringsKt.trim((CharSequence) strText).toString()) == null) {
            string = "";
        }
        Element elementSelectFirst2 = document.selectFirst(".post-body");
        String strHtml = elementSelectFirst2 != null ? elementSelectFirst2.html() : null;
        return "<h1>" + string + "</h1>" + (strHtml != null ? strHtml : "");
    }
}
