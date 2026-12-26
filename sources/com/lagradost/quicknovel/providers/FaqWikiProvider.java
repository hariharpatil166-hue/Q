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
import com.lagradost.quicknovel.ReleaseStatus;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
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
import kotlin.jvm.internal.Ref;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: FaqWikiProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J\u0018\u0010\u0015\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J4\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\b2\b\u0010\u0019\u001a\u0004\u0018\u00010\f2\b\u0010\u001a\u001a\u0004\u0018\u00010\f2\b\u0010\u001b\u001a\u0004\u0018\u00010\fH\u0096@¢\u0006\u0002\u0010\u001cJ\u0016\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u001f0\u001e2\u0006\u0010 \u001a\u00020!H\u0002J\u001c\u0010\"\u001a\b\u0012\u0004\u0012\u00020\u001f0\u001e2\u0006\u0010#\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000e¨\u0006$"}, d2 = {"Lcom/lagradost/quicknovel/providers/FaqWikiProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseNovels", "", "Lcom/lagradost/quicknovel/SearchResponse;", "document", "Lorg/jsoup/nodes/Document;", "search", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class FaqWikiProvider extends MainAPI {
    private final String name = "Faq Wiki";
    private final String mainUrl = "https://faqwiki.us";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_faqwiki;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FaqWikiProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: FaqWikiProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FaqWikiProvider", f = "FaqWikiProvider.kt", i = {0, 0}, l = {55, 122}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return FaqWikiProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FaqWikiProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FaqWikiProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FaqWikiProvider", f = "FaqWikiProvider.kt", i = {}, l = {132}, m = "loadHtml", n = {}, s = {})
    static final class C00571 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00571(Continuation<? super C00571> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FaqWikiProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FaqWikiProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FaqWikiProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FaqWikiProvider", f = "FaqWikiProvider.kt", i = {0, 0}, l = {42}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00581 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00581(Continuation<? super C00581> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FaqWikiProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FaqWikiProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FaqWikiProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FaqWikiProvider", f = "FaqWikiProvider.kt", i = {0, 0}, l = {ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE}, m = "search", n = {"this", "query"}, s = {"L$0", "L$1"})
    static final class C00591 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00591(Continuation<? super C00591> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FaqWikiProvider.this.search(null, this);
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

    /* JADX WARN: Code duplicated, block: B:20:0x00d5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:21:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:23:0x00df  */
    /* JADX WARN: Code duplicated, block: B:24:0x00e1  */
    private final List<SearchResponse> parseNovels(Document document) {
        String str;
        String strAttr;
        Elements elementsSelect = document.select(".plt-page-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a");
            Object objAttr = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr2 = elementSelectFirst.attr("href");
                if (strAttr2 != null) {
                    Intrinsics.checkNotNull(strAttr2);
                    String str2 = getMainUrl() + "/novel" + new Regex("/+$").replace(StringsKt.replace$default(StringsKt.replace$default(strAttr2, "tp:", "tps:", false, 4, (Object) null), getMainUrl() + "/novel", "", false, 4, (Object) null), "");
                    String strText = element.text();
                    Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                    String string = StringsKt.trim((CharSequence) StringsKt.replace$default(strText, "Novel – All Chapters", "", false, 4, (Object) null)).toString();
                    Element elementSelectFirst2 = element.selectFirst("img");
                    if (elementSelectFirst2 == null || (strAttr = elementSelectFirst2.attr("data-ezsrc")) == null) {
                        objAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null;
                        if (objAttr == null) {
                            str = "";
                        } else {
                            str = objAttr;
                        }
                    } else {
                        Intrinsics.checkNotNull(strAttr);
                        String str3 = strAttr;
                        if (str3.length() == 0) {
                            str3 = null;
                        }
                        str = str3;
                        if (str == null) {
                            if (elementSelectFirst2 != null) {
                            }
                            if (objAttr == null) {
                                str = "";
                            } else {
                                str = objAttr;
                            }
                        }
                    }
                    final String strReplace = new Regex("\\?ezimgfmt=.*$").replace((CharSequence) str, "");
                    objAttr = MainAPIKt.newSearchResponse$default(this, string, str2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FaqWikiProvider$parseNovels$1$1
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
                            newSearchResponse.setPosterUrl(strReplace);
                        }
                    }, 4, null);
                }
            }
            if (objAttr != null) {
                arrayList.add(objAttr);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00581 c00581;
        String str4;
        FaqWikiProvider faqWikiProvider;
        if (continuation instanceof C00581) {
            c00581 = (C00581) continuation;
            if ((c00581.label & Integer.MIN_VALUE) != 0) {
                c00581.label -= Integer.MIN_VALUE;
            } else {
                c00581 = new C00581(continuation);
            }
        } else {
            c00581 = new C00581(continuation);
        }
        Object obj = c00581.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00581.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = getMainUrl() + "/novel";
            Requests app = MainActivity.INSTANCE.getApp();
            c00581.L$0 = this;
            c00581.L$1 = str5;
            c00581.label = 1;
            Object obj2 = Requests.get$default(app, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c00581, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str5;
            obj = obj2;
            faqWikiProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00581.L$1;
            faqWikiProvider = (FaqWikiProvider) c00581.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = Jsoup.parse(((NiceResponse) obj).getText());
        Intrinsics.checkNotNull(document);
        return new HeadMainPageResponse(str4, faqWikiProvider.parseNovels(document));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00591 c00591;
        String str2;
        Object obj;
        FaqWikiProvider faqWikiProvider;
        if (continuation instanceof C00591) {
            c00591 = (C00591) continuation;
            if ((c00591.label & Integer.MIN_VALUE) != 0) {
                c00591.label -= Integer.MIN_VALUE;
            } else {
                c00591 = new C00591(continuation);
            }
        } else {
            c00591 = new C00591(continuation);
        }
        Object obj2 = c00591.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00591.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj2);
            Requests app = MainActivity.INSTANCE.getApp();
            String str3 = getMainUrl() + "/novel";
            c00591.L$0 = this;
            str2 = str;
            c00591.L$1 = str2;
            c00591.label = 1;
            obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c00591, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            faqWikiProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str4 = (String) c00591.L$1;
            FaqWikiProvider faqWikiProvider2 = (FaqWikiProvider) c00591.L$0;
            ResultKt.throwOnFailure(obj2);
            obj = obj2;
            str2 = str4;
            faqWikiProvider = faqWikiProvider2;
        }
        Document document = Jsoup.parse(((NiceResponse) obj).getText());
        Intrinsics.checkNotNull(document);
        List<SearchResponse> novels = faqWikiProvider.parseNovels(document);
        ArrayList arrayList = new ArrayList();
        for (Object obj3 : novels) {
            if (StringsKt.contains((CharSequence) ((SearchResponse) obj3).getName(), (CharSequence) str2, true)) {
                arrayList.add(obj3);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00e2 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:40:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:41:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:43:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v13, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v30, types: [T, java.util.List] */
    /* JADX WARN: Type inference failed for: r13v1, types: [T, java.util.List] */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        FaqWikiProvider faqWikiProvider;
        String str2;
        String string;
        String strAttr;
        ChapterData chapterDataNewChapterData$default;
        Object obj2;
        String str3;
        AnonymousClass1 anonymousClass2;
        ReleaseStatus releaseStatus;
        T t;
        String strAttr2;
        String strText;
        String strReplace$default;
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
                String str4 = (String) anonymousClass1.L$1;
                faqWikiProvider = (FaqWikiProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str4;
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
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        Object obj3 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj = coroutine_suspended;
        if (obj3 == obj) {
            return obj;
        }
        faqWikiProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj3;
        Document document = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText());
        document.select("script").remove();
        Element elementSelectFirst = document.selectFirst(".entry-title");
        if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null || (strReplace$default = StringsKt.replace$default(strText, "Novel – All Chapters", "", false, 4, (Object) null)) == null || (string = StringsKt.trim((CharSequence) strReplace$default).toString()) == null) {
            string = "Untitled";
        }
        String str5 = string;
        Element elementSelectFirst2 = document.selectFirst(".wp-block-image img");
        if (elementSelectFirst2 == null || (strAttr2 = elementSelectFirst2.attr("data-ezsrc")) == null) {
            if (elementSelectFirst2 != null) {
                strAttr = elementSelectFirst2.attr("src");
            } else {
                strAttr = null;
            }
            if (strAttr == null) {
                strAttr = "";
            }
        } else {
            String str6 = strAttr2;
            if (str6.length() == 0) {
                str6 = null;
            }
            strAttr = str6;
            if (strAttr == null) {
                if (elementSelectFirst2 != null) {
                    strAttr = elementSelectFirst2.attr("src");
                } else {
                    strAttr = null;
                }
                if (strAttr == null) {
                    strAttr = "";
                }
            }
        }
        String strReplace = new Regex("\\?ezimgfmt=.*$").replace(strAttr, "");
        Element elementSelectFirst3 = document.selectFirst("#lcp_instance_0");
        Element elementNextElementSibling = elementSelectFirst3 != null ? elementSelectFirst3.nextElementSibling() : null;
        String strText2 = elementNextElementSibling != null ? elementNextElementSibling.text() : null;
        if (strText2 == null) {
            strText2 = "";
        }
        ReleaseStatus releaseStatus2 = StringsKt.contains((CharSequence) strText2, (CharSequence) "complete", true) ? ReleaseStatus.Completed : ReleaseStatus.Ongoing;
        Ref.ObjectRef objectRef = new Ref.ObjectRef();
        objectRef.element = "Unknown";
        Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
        objectRef2.element = "";
        Ref.ObjectRef objectRef3 = new Ref.ObjectRef();
        objectRef3.element = CollectionsKt.emptyList();
        Elements elementsSelect = document.select(".entry-content strong");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            Element next = it.next();
            String strText3 = next.text();
            Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
            Iterator<Element> it2 = it;
            String lowerCase = StringsKt.trim((CharSequence) strText3).toString().toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            Element elementParent = next.parent();
            if (elementParent == null) {
                anonymousClass2 = anonymousClass1;
                str3 = str2;
                releaseStatus = releaseStatus2;
                obj2 = obj;
            } else {
                Intrinsics.checkNotNull(elementParent);
                obj2 = obj;
                String strText4 = elementParent.text();
                Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                str3 = str2;
                String strText5 = next.text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                anonymousClass2 = anonymousClass1;
                releaseStatus = releaseStatus2;
                String string2 = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(strText4, strText5, (String) null, 2, (Object) null)).toString();
                ArrayList arrayList = new ArrayList();
                for (Element elementNextElementSibling2 = elementParent.nextElementSibling(); elementNextElementSibling2 != null && (!Intrinsics.areEqual(elementNextElementSibling2.tagName(), "p") || elementNextElementSibling2.selectFirst("strong") == null); elementNextElementSibling2 = elementNextElementSibling2.nextElementSibling()) {
                    String strText6 = elementNextElementSibling2.text();
                    Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
                    arrayList.add(StringsKt.trim((CharSequence) strText6).toString());
                }
                List listPlus = CollectionsKt.plus((Collection) CollectionsKt.listOf(string2), (Iterable) arrayList);
                int iHashCode = lowerCase.hashCode();
                if (iHashCode != -1921320002) {
                    if (iHashCode != -1502656569) {
                        if (iHashCode == -1249499369 && lowerCase.equals("genre:")) {
                            String string3 = StringsKt.trim((CharSequence) CollectionsKt.joinToString$default(listPlus, Separators.DEFAULT_ROOT_VALUE_SEPARATOR, null, null, 0, null, null, 62, null)).toString();
                            for (String str7 : CollectionsKt.listOf((Object[]) new String[]{"Slice of Life", "School Life"})) {
                                string3 = new Regex("\\b" + str7 + "\\b", RegexOption.IGNORE_CASE).replace(string3, StringsKt.replace$default(str7, Separators.DEFAULT_ROOT_VALUE_SEPARATOR, "_", false, 4, (Object) null));
                            }
                            List<String> listSplit = new Regex("\\s+").split(string3, 0);
                            ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit, 10));
                            Iterator<T> it3 = listSplit.iterator();
                            while (it3.hasNext()) {
                                arrayList2.add(StringsKt.trim((CharSequence) StringsKt.replace$default((String) it3.next(), "_", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null)).toString());
                            }
                            ArrayList arrayList3 = new ArrayList();
                            for (Object obj4 : arrayList2) {
                                if (((String) obj4).length() > 0) {
                                    arrayList3.add(obj4);
                                }
                            }
                            objectRef3.element = arrayList3;
                        }
                    } else if (lowerCase.equals("author(s):")) {
                        String str8 = (String) CollectionsKt.firstOrNull(listPlus);
                        if (str8 == null) {
                            t = str8;
                            t = "";
                        }
                        t = str8;
                        objectRef.element = t;
                    }
                } else if (lowerCase.equals("description:")) {
                    objectRef2.element = CollectionsKt.joinToString$default(listPlus, "\n", null, null, 0, null, null, 62, null);
                }
            }
            it = it2;
            releaseStatus2 = releaseStatus;
            obj = obj2;
            str2 = str3;
            anonymousClass1 = anonymousClass2;
        }
        AnonymousClass1 anonymousClass3 = anonymousClass1;
        String str9 = str2;
        ReleaseStatus releaseStatus3 = releaseStatus2;
        Object obj5 = obj;
        Elements elementsSelect2 = document.select(".lcp_catlist li a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        ArrayList arrayList4 = new ArrayList();
        for (Element element : elementsSelect2) {
            String strText7 = element.text();
            Intrinsics.checkNotNull(strText7);
            Ref.ObjectRef objectRef4 = objectRef3;
            Ref.ObjectRef objectRef5 = objectRef2;
            String string4 = StringsKt.trim((CharSequence) StringsKt.replace$default(StringsKt.replace$default(strText7, str5, "", false, 4, (Object) null), "Novel", "", false, 4, (Object) null)).toString();
            String strAttr3 = element.attr("href");
            if (strAttr3 == null) {
                chapterDataNewChapterData$default = null;
            } else {
                Intrinsics.checkNotNull(strAttr3);
                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(faqWikiProvider, string4, faqWikiProvider.getMainUrl() + "/novel" + new Regex("/+$").replace(StringsKt.replace$default(strAttr3, faqWikiProvider.getMainUrl() + "/novel", "", false, 4, (Object) null), ""), false, null, 12, null);
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList4.add(chapterDataNewChapterData$default);
            }
            objectRef3 = objectRef4;
            objectRef2 = objectRef5;
        }
        AnonymousClass3 anonymousClass4 = new AnonymousClass3(strReplace, objectRef, objectRef2, objectRef3, releaseStatus3, null);
        anonymousClass3.L$0 = null;
        anonymousClass3.L$1 = null;
        anonymousClass3.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(faqWikiProvider, str5, str9, arrayList4, false, anonymousClass4, anonymousClass3, 8, null);
        return objNewStreamResponse$default == obj5 ? obj5 : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FaqWikiProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: FaqWikiProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FaqWikiProvider$load$3", f = "FaqWikiProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Ref.ObjectRef<String> $authorText;
        final /* synthetic */ String $cover;
        final /* synthetic */ Ref.ObjectRef<List<String>> $genresText;
        final /* synthetic */ ReleaseStatus $novelStatus;
        final /* synthetic */ Ref.ObjectRef<String> $synopsisText;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(String str, Ref.ObjectRef<String> objectRef, Ref.ObjectRef<String> objectRef2, Ref.ObjectRef<List<String>> objectRef3, ReleaseStatus releaseStatus, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$authorText = objectRef;
            this.$synopsisText = objectRef2;
            this.$genresText = objectRef3;
            this.$novelStatus = releaseStatus;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$cover, this.$authorText, this.$synopsisText, this.$genresText, this.$novelStatus, continuation);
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
            streamResponse.setPosterUrl(this.$cover);
            streamResponse.setAuthor(this.$authorText.element);
            streamResponse.setSynopsis(this.$synopsisText.element);
            streamResponse.setTags(this.$genresText.element);
            streamResponse.setStatus(this.$novelStatus);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00571 c00571;
        if (continuation instanceof C00571) {
            c00571 = (C00571) continuation;
            if ((c00571.label & Integer.MIN_VALUE) != 0) {
                c00571.label -= Integer.MIN_VALUE;
            } else {
                c00571 = new C00571(continuation);
            }
        } else {
            c00571 = new C00571(continuation);
        }
        Object obj = c00571.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00571.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00571.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00571, 4094, null);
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
        Element elementSelectFirst = Jsoup.parse(((NiceResponse) obj).getText()).selectFirst(".entry-content");
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select(".entry-content span, .entry-content div, script").remove();
        return elementSelectFirst.html();
    }
}
