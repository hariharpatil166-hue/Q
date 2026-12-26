package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.text.HtmlCompat;
import com.fasterxml.jackson.core.io.doubleparser.FastDoubleMath;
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
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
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

/* JADX INFO: compiled from: NoBadNovelProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J\u0018\u0010\u0015\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J4\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\b2\b\u0010\u0019\u001a\u0004\u0018\u00010\f2\b\u0010\u001a\u001a\u0004\u0018\u00010\f2\b\u0010\u001b\u001a\u0004\u0018\u00010\fH\u0096@¢\u0006\u0002\u0010\u001cJ\u0012\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\u0006\u0010\u001f\u001a\u00020 H\u0002J\u001c\u0010!\u001a\b\u0012\u0004\u0012\u00020\u001e0\"2\u0006\u0010#\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000e¨\u0006$"}, d2 = {"Lcom/lagradost/quicknovel/providers/NoBadNovelProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseCard", "Lcom/lagradost/quicknovel/SearchResponse;", "card", "Lorg/jsoup/nodes/Element;", "search", "", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NoBadNovelProvider extends MainAPI {
    private final String name = "NoBadNovel";
    private final String mainUrl = "https://www.nobadnovel.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_nobadnovel;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NoBadNovelProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: NoBadNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NoBadNovelProvider", f = "NoBadNovelProvider.kt", i = {0, 0}, l = {FastDoubleMath.DOUBLE_SIGNIFICAND_WIDTH, HtmlCompat.FROM_HTML_MODE_COMPACT}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return NoBadNovelProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NoBadNovelProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NoBadNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NoBadNovelProvider", f = "NoBadNovelProvider.kt", i = {}, l = {80}, m = "loadHtml", n = {}, s = {})
    static final class C01241 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01241(Continuation<? super C01241> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NoBadNovelProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NoBadNovelProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NoBadNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NoBadNovelProvider", f = "NoBadNovelProvider.kt", i = {0, 0}, l = {40}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01251 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01251(Continuation<? super C01251> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NoBadNovelProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NoBadNovelProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NoBadNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NoBadNovelProvider", f = "NoBadNovelProvider.kt", i = {0}, l = {ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01271 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01271(Continuation<? super C01271> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NoBadNovelProvider.this.search(null, this);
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

    private final SearchResponse parseCard(final Element card) {
        Element elementSelectFirst = card.selectFirst("h4 a");
        if (elementSelectFirst == null) {
            return null;
        }
        String strText = elementSelectFirst.text();
        Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
        String string = StringsKt.trim((CharSequence) strText).toString();
        String str = StringsKt.isBlank(string) ^ true ? string : null;
        if (str == null) {
            return null;
        }
        Element elementSelectFirst2 = card.selectFirst("a[href*=/series/]");
        String strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("href") : null;
        if (strAttr == null) {
            return null;
        }
        return MainAPIKt.newSearchResponse$default(this, str, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NoBadNovelProvider.parseCard.1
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
                NoBadNovelProvider noBadNovelProvider = NoBadNovelProvider.this;
                Element elementSelectFirst3 = card.selectFirst("img[src]");
                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(noBadNovelProvider, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
            }
        }, 4, null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01251 c01251;
        String str4;
        NoBadNovelProvider noBadNovelProvider;
        if (continuation instanceof C01251) {
            c01251 = (C01251) continuation;
            if ((c01251.label & Integer.MIN_VALUE) != 0) {
                c01251.label -= Integer.MIN_VALUE;
            } else {
                c01251 = new C01251(continuation);
            }
        } else {
            c01251 = new C01251(continuation);
        }
        Object obj = c01251.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01251.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = getMainUrl() + "/series/page/" + i;
            Requests app = MainActivity.INSTANCE.getApp();
            c01251.L$0 = this;
            c01251.L$1 = str5;
            c01251.label = 1;
            Object obj2 = Requests.get$default(app, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c01251, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str5;
            obj = obj2;
            noBadNovelProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01251.L$1;
            noBadNovelProvider = (NoBadNovelProvider) c01251.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select(".grid > div");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Intrinsics.checkNotNull(element);
            SearchResponse card = noBadNovelProvider.parseCard(element);
            if (card != null) {
                arrayList.add(card);
            }
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01271 c01271;
        NoBadNovelProvider noBadNovelProvider;
        if (continuation instanceof C01271) {
            c01271 = (C01271) continuation;
            if ((c01271.label & Integer.MIN_VALUE) != 0) {
                c01271.label -= Integer.MIN_VALUE;
            } else {
                c01271 = new C01271(continuation);
            }
        } else {
            c01271 = new C01271(continuation);
        }
        Object obj = c01271.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01271.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/series?keyword=" + Uri.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            c01271.L$0 = this;
            c01271.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01271, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            noBadNovelProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            noBadNovelProvider = (NoBadNovelProvider) c01271.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select(".grid > div");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Intrinsics.checkNotNull(element);
            SearchResponse card = noBadNovelProvider.parseCard(element);
            if (card != null) {
                arrayList.add(card);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        NoBadNovelProvider noBadNovelProvider;
        String str2;
        String strText;
        String string;
        ChapterData chapterDataNewChapterData$default;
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
                String str3 = (String) anonymousClass1.L$1;
                noBadNovelProvider = (NoBadNovelProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str3;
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
        Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj = coroutine_suspended;
        if (obj2 == obj) {
            return obj;
        }
        noBadNovelProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj2;
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst = document.selectFirst("h1");
        if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null || (string = StringsKt.trim((CharSequence) strText).toString()) == null) {
            return null;
        }
        Elements elementsSelect = document.select(".chapter-list a[href], .chapters-list a[href]");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            String strAttr = element.attr("href");
            Intrinsics.checkNotNull(strAttr);
            String str4 = StringsKt.isBlank(strAttr) ^ true ? strAttr : null;
            if (str4 == null) {
                chapterDataNewChapterData$default = null;
            } else {
                String strText2 = element.text();
                Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                String string2 = StringsKt.trim((CharSequence) strText2).toString();
                String str5 = StringsKt.isBlank(string2) ^ true ? string2 : null;
                if (str5 == null) {
                    chapterDataNewChapterData$default = null;
                } else {
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(noBadNovelProvider, str5, str4, false, null, 12, null);
                }
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        AnonymousClass2 anonymousClass2 = noBadNovelProvider.new AnonymousClass2(document, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(noBadNovelProvider, string, str2, arrayList, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NoBadNovelProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: NoBadNovelProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NoBadNovelProvider$load$2", f = "NoBadNovelProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Document document, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$document = document;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = NoBadNovelProvider.this.new AnonymousClass2(this.$document, continuation);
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
            String strText2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            NoBadNovelProvider noBadNovelProvider = NoBadNovelProvider.this;
            Element elementSelectFirst = this.$document.selectFirst("img[src*=cdn.nobadnovel], div.thumb img, .series-thumb img, img.object-cover");
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(noBadNovelProvider, elementSelectFirst != null ? elementSelectFirst.attr("src") : null));
            Element elementSelectFirst2 = this.$document.selectFirst("#intro .content, .description, .summary-content, .novel-description");
            streamResponse.setSynopsis((elementSelectFirst2 == null || (strText2 = elementSelectFirst2.text()) == null) ? null : StringsKt.trim((CharSequence) strText2).toString());
            Element elementSelectFirst3 = this.$document.selectFirst("span.author, .info-item a[href*=author], body > div > main > div.bg-base-100.sm\\:bg-base-200.py-4.astro-HWRQY3JX > div > div.mx-4.sm\\:mx-0.sm\\:flex.relative.astro-HWRQY3JX > div > div.sm\\:grow.astro-HWRQY3JX > div.mt-3.sm\\:mt-4.text-sm.md\\:text-base.astro-HWRQY3JX > spna");
            streamResponse.setAuthor((elementSelectFirst3 == null || (strText = elementSelectFirst3.text()) == null) ? null : StringsKt.trim((CharSequence) strText).toString());
            Elements elementsSelect = this.$document.select(".genres a, .tags a, a[href*='/genre/']");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            ArrayList arrayList = new ArrayList();
            Iterator<Element> it = elementsSelect.iterator();
            while (it.hasNext()) {
                String strText3 = it.next().text();
                Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
                String string = StringsKt.trim((CharSequence) strText3).toString();
                if (string.length() <= 0) {
                    string = null;
                }
                if (string != null) {
                    arrayList.add(string);
                }
            }
            streamResponse.setTags(arrayList);
            StreamResponse streamResponse2 = streamResponse;
            Element elementSelectFirst4 = this.$document.selectFirst("span.status, .info-item:contains(Status) span, .badge, .status-value");
            MainAPIKt.setStatus(streamResponse2, elementSelectFirst4 != null ? elementSelectFirst4.text() : null);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01241 c01241;
        String strHtml;
        if (continuation instanceof C01241) {
            c01241 = (C01241) continuation;
            if ((c01241.label & Integer.MIN_VALUE) != 0) {
                c01241.label -= Integer.MIN_VALUE;
            } else {
                c01241 = new C01241(continuation);
            }
        } else {
            c01241 = new C01241(continuation);
        }
        Object obj = c01241.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01241.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01241.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01241, 4094, null);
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
        document.select("script, style, .ads, .adblock-service, .social-share, .prev-next").remove();
        Element elementSelectFirst = document.selectFirst("div.text-base.sm\\:text-lg");
        if (elementSelectFirst == null && (elementSelectFirst = document.selectFirst("div.chapter-content")) == null && (elementSelectFirst = document.selectFirst("article div.content")) == null) {
            elementSelectFirst = document.selectFirst("div#chapter-content");
        }
        if (elementSelectFirst == null || (strHtml = elementSelectFirst.html()) == null || !(!StringsKt.isBlank(strHtml))) {
            return null;
        }
        return strHtml;
    }
}
