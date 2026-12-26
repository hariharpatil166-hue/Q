package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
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
import com.lagradost.quicknovel.UserReview;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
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
import kotlin.sequences.Sequence;
import kotlin.sequences.SequencesKt;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: HiraethTranslationProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\b\u0016\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u001b0\u00162\u0006\u0010\u001c\u001a\u00020\u001dH\u0002J\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010 \u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010!J\u0018\u0010\"\u001a\u0004\u0018\u00010\u00102\u0006\u0010 \u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010!J4\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\n2\b\u0010&\u001a\u0004\u0018\u00010\u00102\b\u0010'\u001a\u0004\u0018\u00010\u00102\b\u0010(\u001a\u0004\u0018\u00010\u0010H\u0096@¢\u0006\u0002\u0010)J,\u0010*\u001a\b\u0012\u0004\u0012\u00020+0\u00162\u0006\u0010 \u001a\u00020\u00102\u0006\u0010%\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010-J\u001c\u0010.\u001a\b\u0012\u0004\u0012\u00020\u001b0\u00162\u0006\u0010/\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010!R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0014\u0010\r\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0014\u0010\u000f\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0012R&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019¨\u00060"}, d2 = {"Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "dc", "Lorg/jsoup/nodes/Document;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public class HiraethTranslationProvider extends MainAPI {
    private final String name = "HiraethTranslation";
    private final int iconId = R.drawable.icon_hiraethtranslation;
    private final String mainUrl = "https://hiraethtranslation.com";
    private final boolean hasMainPage = true;
    private final int iconBackgroundId = R.color.hiraethtranslation_header_color;
    private final boolean hasReviews = true;
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Latest Release", "latest"), TuplesKt.to("Relevance", ""), TuplesKt.to("A-Z", "alphabet"), TuplesKt.to("Rating", "rating"), TuplesKt.to("Trending", "trending"), TuplesKt.to("Most Views", "views"), TuplesKt.to("New", "new-manga")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.HiraethTranslationProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: HiraethTranslationProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider", f = "HiraethTranslationProvider.kt", i = {0, 0}, l = {98, 124}, m = "load$suspendImpl", n = {"$this", "url"}, s = {"L$0", "L$1"})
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
            return HiraethTranslationProvider.load$suspendImpl(HiraethTranslationProvider.this, (String) null, (Continuation<? super LoadResponse>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.HiraethTranslationProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HiraethTranslationProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider", f = "HiraethTranslationProvider.kt", i = {}, l = {67}, m = "loadHtml$suspendImpl", n = {}, s = {})
    static final class C00781 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00781(Continuation<? super C00781> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return HiraethTranslationProvider.loadHtml$suspendImpl(HiraethTranslationProvider.this, (String) null, (Continuation<? super String>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.HiraethTranslationProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HiraethTranslationProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider", f = "HiraethTranslationProvider.kt", i = {0, 0}, l = {50}, m = "loadMainPage$suspendImpl", n = {"$this", "url"}, s = {"L$0", "L$1"})
    static final class C00791 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00791(Continuation<? super C00791> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return HiraethTranslationProvider.loadMainPage$suspendImpl(HiraethTranslationProvider.this, 0, (String) null, (String) null, (String) null, (Continuation<? super HeadMainPageResponse>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.HiraethTranslationProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HiraethTranslationProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider", f = "HiraethTranslationProvider.kt", i = {0}, l = {166}, m = "loadReviews$suspendImpl", n = {"$this"}, s = {"L$0"})
    static final class C00801 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00801(Continuation<? super C00801> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return HiraethTranslationProvider.loadReviews$suspendImpl(HiraethTranslationProvider.this, (String) null, 0, false, (Continuation<? super List<UserReview>>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.HiraethTranslationProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HiraethTranslationProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider", f = "HiraethTranslationProvider.kt", i = {0}, l = {82}, m = "search$suspendImpl", n = {"$this"}, s = {"L$0"})
    static final class C00811 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00811(Continuation<? super C00811> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return HiraethTranslationProvider.search$suspendImpl(HiraethTranslationProvider.this, (String) null, (Continuation<? super List<SearchResponse>>) this);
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
    public Object loadReviews(String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) {
        return loadReviews$suspendImpl(this, str, i, z, continuation);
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
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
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
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasReviews() {
        return this.hasReviews;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    static /* synthetic */ Object loadMainPage$suspendImpl(HiraethTranslationProvider hiraethTranslationProvider, int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00791 c00791;
        String str4;
        final HiraethTranslationProvider hiraethTranslationProvider2 = hiraethTranslationProvider;
        if (continuation instanceof C00791) {
            c00791 = (C00791) continuation;
            if ((c00791.label & Integer.MIN_VALUE) != 0) {
                c00791.label -= Integer.MIN_VALUE;
            } else {
                c00791 = hiraethTranslationProvider2.new C00791(continuation);
            }
        } else {
            c00791 = hiraethTranslationProvider2.new C00791(continuation);
        }
        Object obj = c00791.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00791.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = str2;
            String str6 = (str5 == null || StringsKt.isBlank(str5)) ? "latest" : str2;
            str4 = i <= 1 ? hiraethTranslationProvider.getMainUrl() + "/?s=&post_type=wp-manga&m_orderby=" + str6 : hiraethTranslationProvider.getMainUrl() + "/page/" + i + "/?s=&post_type=wp-manga&m_orderby=" + str6;
            Requests app = MainActivity.INSTANCE.getApp();
            c00791.L$0 = hiraethTranslationProvider2;
            c00791.L$1 = str4;
            c00791.label = 1;
            Object obj2 = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00791, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str7 = (String) c00791.L$1;
            HiraethTranslationProvider hiraethTranslationProvider3 = (HiraethTranslationProvider) c00791.L$0;
            ResultKt.throwOnFailure(obj);
            str4 = str7;
            hiraethTranslationProvider2 = hiraethTranslationProvider3;
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.c-tabs-item__content, div.row.c-tabs-item__content, div.page-item-detail");
        Intrinsics.checkNotNull(elementsSelect);
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h3.h4 > a, h3 > a, .post-title > a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String string = StringsKt.trim((CharSequence) strText).toString();
                String str8 = string.length() > 0 ? string : null;
                if (str8 != null) {
                    String strAttr = elementSelectFirst.attr("href");
                    Intrinsics.checkNotNull(strAttr);
                    String str9 = StringsKt.isBlank(strAttr) ^ true ? strAttr : null;
                    if (str9 != null) {
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(hiraethTranslationProvider2, str8, str9, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.HiraethTranslationProvider$loadMainPage$returnValue$1$1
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
                                HiraethTranslationProvider hiraethTranslationProvider4 = this.this$0;
                                Element elementSelectFirst2 = element.selectFirst("div.c-image-hover > a > img, div.item-thumb > a > img, img");
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(hiraethTranslationProvider4, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
                                newSearchResponse.setLatestChapter(element.select("div.latest-chap > span.chapter > a, span.chapter > a").text());
                            }
                        }, 4, null);
                    }
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj3 : arrayList) {
            if (hashSet.add(((SearchResponse) obj3).getUrl())) {
                arrayList2.add(obj3);
            }
        }
        return new HeadMainPageResponse(str4, arrayList2);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    static /* synthetic */ Object loadHtml$suspendImpl(HiraethTranslationProvider hiraethTranslationProvider, String str, Continuation<? super String> continuation) throws Throwable {
        C00781 c00781;
        if (continuation instanceof C00781) {
            c00781 = (C00781) continuation;
            if ((c00781.label & Integer.MIN_VALUE) != 0) {
                c00781.label -= Integer.MIN_VALUE;
            } else {
                c00781 = hiraethTranslationProvider.new C00781(continuation);
            }
        } else {
            c00781 = hiraethTranslationProvider.new C00781(continuation);
        }
        Object obj = c00781.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00781.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00781.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00781, 4094, null);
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
        Element elementSelectFirst = Jsoup.parse(StringsKt.replace(StringsKt.replace(((NiceResponse) obj).getText(), "𝓵𝒊𝒃𝙧𝙚𝒂𝓭.𝓬𝙤𝙢", "", true), "libread.com", "", true)).selectFirst("div.text-left");
        if (elementSelectFirst != null) {
            return elementSelectFirst.html();
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    static /* synthetic */ Object search$suspendImpl(HiraethTranslationProvider hiraethTranslationProvider, String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00811 c00811;
        final HiraethTranslationProvider hiraethTranslationProvider2 = hiraethTranslationProvider;
        if (continuation instanceof C00811) {
            c00811 = (C00811) continuation;
            if ((c00811.label & Integer.MIN_VALUE) != 0) {
                c00811.label -= Integer.MIN_VALUE;
            } else {
                c00811 = hiraethTranslationProvider2.new C00811(continuation);
            }
        } else {
            c00811 = hiraethTranslationProvider2.new C00811(continuation);
        }
        Object obj = c00811.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00811.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            String mainUrl = hiraethTranslationProvider.getMainUrl();
            String strEncode = Uri.encode(StringsKt.trim((CharSequence) str).toString());
            Intrinsics.checkNotNullExpressionValue(strEncode, "encode(...)");
            String str2 = mainUrl + "/?s=" + StringsKt.replace$default(strEncode, "%20", "+", false, 4, (Object) null) + "&post_type=wp-manga";
            c00811.L$0 = hiraethTranslationProvider2;
            c00811.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c00811, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            hiraethTranslationProvider2 = (HiraethTranslationProvider) c00811.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.c-tabs-item__content, div.row.c-tabs-item__content, div.page-item-detail");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h3.h4 > a, h3 > a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                HiraethTranslationProvider hiraethTranslationProvider3 = hiraethTranslationProvider2;
                String strText = elementSelectFirst.text();
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    String strAttr = elementSelectFirst.attr("href");
                    if (strAttr != null) {
                        Intrinsics.checkNotNull(strAttr);
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(hiraethTranslationProvider3, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.HiraethTranslationProvider$search$2$1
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
                                HiraethTranslationProvider hiraethTranslationProvider4 = this.this$0;
                                Element elementSelectFirst2 = element.selectFirst("div.c-image-hover > a > img, img");
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(hiraethTranslationProvider4, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
                                newSearchResponse.setLatestChapter(element.select("div.latest-chap > span.chapter > a, span.chapter > a").text());
                            }
                        }, 4, null);
                    }
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (hashSet.add(((SearchResponse) obj2).getUrl())) {
                arrayList2.add(obj2);
            }
        }
        return arrayList2;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    static /* synthetic */ Object load$suspendImpl(HiraethTranslationProvider hiraethTranslationProvider, String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        String str2;
        ChapterData chapterDataNewChapterData$default;
        ChapterData chapterDataNewChapterData$default2;
        HiraethTranslationProvider hiraethTranslationProvider2 = hiraethTranslationProvider;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = hiraethTranslationProvider2.new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = hiraethTranslationProvider2.new AnonymousClass1(continuation);
        }
        Object objNewStreamResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i != 0) {
            if (i == 1) {
                String str3 = (String) anonymousClass1.L$1;
                HiraethTranslationProvider hiraethTranslationProvider3 = (HiraethTranslationProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str3;
                hiraethTranslationProvider2 = hiraethTranslationProvider3;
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
        anonymousClass1.L$0 = hiraethTranslationProvider2;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj = coroutine_suspended;
        if (obj2 == obj) {
            return obj;
        }
        str2 = str;
        objNewStreamResponse$default = obj2;
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst = document.selectFirst("div.post-title > h1");
        String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
        if (strText == null) {
            return null;
        }
        Elements elementsSelect = document.select("ul.main.version-chap > li.wp-manga-chapter.free-chap > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        List<Element> listReversed = CollectionsKt.reversed(elementsSelect);
        ArrayList arrayList = new ArrayList();
        for (Element element : listReversed) {
            String strAttr = element.attr("href");
            if (strAttr == null) {
                chapterDataNewChapterData$default2 = null;
            } else {
                Intrinsics.checkNotNull(strAttr);
                String strText2 = element.text();
                Intrinsics.checkNotNull(strText2);
                chapterDataNewChapterData$default2 = MainAPIKt.newChapterData$default(hiraethTranslationProvider2, strText2, strAttr, false, null, 12, null);
            }
            if (chapterDataNewChapterData$default2 != null) {
                arrayList.add(chapterDataNewChapterData$default2);
            }
        }
        ArrayList arrayList2 = arrayList;
        Elements elementsSelect2 = document.select("ul.sub-chap-list > li.wp-manga-chapter.free-chap > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        List<Element> listReversed2 = CollectionsKt.reversed(elementsSelect2);
        ArrayList arrayList3 = new ArrayList();
        for (Element element2 : listReversed2) {
            String strAttr2 = element2.attr("href");
            if (strAttr2 == null) {
                chapterDataNewChapterData$default = null;
            } else {
                Intrinsics.checkNotNull(strAttr2);
                String strText3 = element2.text();
                Intrinsics.checkNotNull(strText3);
                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(hiraethTranslationProvider2, strText3, strAttr2, false, null, 12, null);
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList3.add(chapterDataNewChapterData$default);
            }
        }
        List listPlus = CollectionsKt.plus((Collection) arrayList2, (Iterable) arrayList3);
        AnonymousClass2 anonymousClass2 = new AnonymousClass2(document, hiraethTranslationProvider2, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(hiraethTranslationProvider2, strText, str2, listPlus, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.HiraethTranslationProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: HiraethTranslationProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider$load$2", f = "HiraethTranslationProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ HiraethTranslationProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Document document, HiraethTranslationProvider hiraethTranslationProvider, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$document = document;
            this.this$0 = hiraethTranslationProvider;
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
            String strText2;
            Sequence sequenceSplitToSequence$default;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            Element elementSelectFirst = this.$document.selectFirst("div.author-content > a");
            String strText3 = null;
            streamResponse.setAuthor(elementSelectFirst != null ? elementSelectFirst.text() : null);
            Element elementSelectFirst2 = this.$document.selectFirst("div.tags-content");
            streamResponse.setTags((elementSelectFirst2 == null || (strText2 = elementSelectFirst2.text()) == null || (sequenceSplitToSequence$default = StringsKt.splitToSequence$default((CharSequence) strText2, new String[]{", "}, false, 0, 6, (Object) null)) == null) ? null : SequencesKt.toList(sequenceSplitToSequence$default));
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, this.$document.select("div.summary_image > a > img.img-responsive").attr("src")));
            Element elementSelectFirst3 = this.$document.selectFirst("div.summary__content");
            streamResponse.setSynopsis(elementSelectFirst3 != null ? elementSelectFirst3.text() : null);
            Element elementSelectFirst4 = this.$document.selectFirst("div.summary-content.vote-details");
            if (elementSelectFirst4 != null) {
                String strText4 = elementSelectFirst4.select("span#averagerate").text();
                Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                Float floatOrNull = StringsKt.toFloatOrNull(strText4);
                streamResponse.setRating(floatOrNull != null ? Boxing.boxInt((int) (floatOrNull.floatValue() * 200)) : null);
                String strText5 = elementSelectFirst4.select("span#countrate").text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                streamResponse.setPeopleVoted(StringsKt.toIntOrNull(strText5));
            }
            Element elementSelectFirst5 = this.$document.selectFirst("div.summary-content");
            Element elementSelectFirst6 = this.$document.selectFirst("div.summary-content");
            StreamResponse streamResponse2 = streamResponse;
            if (elementSelectFirst6 != null && (strText = elementSelectFirst6.text()) != null) {
                strText3 = strText;
            } else if (elementSelectFirst5 != null) {
                strText3 = elementSelectFirst5.text();
            }
            MainAPIKt.setStatus(streamResponse2, strText3);
            streamResponse.setRelated(this.this$0.getRelated(this.$document));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<SearchResponse> getRelated(Document dc) {
        Elements elementsSelect = dc.select("div.related-manga div.col-md-3");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst2 = element.selectFirst("h5");
                String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.HiraethTranslationProvider$getRelated$1$1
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
                            HiraethTranslationProvider hiraethTranslationProvider = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(hiraethTranslationProvider, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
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

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    static /* synthetic */ Object loadReviews$suspendImpl(HiraethTranslationProvider hiraethTranslationProvider, String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) throws Throwable {
        C00801 c00801;
        HiraethTranslationProvider hiraethTranslationProvider2 = hiraethTranslationProvider;
        if (continuation instanceof C00801) {
            c00801 = (C00801) continuation;
            if ((c00801.label & Integer.MIN_VALUE) != 0) {
                c00801.label -= Integer.MIN_VALUE;
            } else {
                c00801 = hiraethTranslationProvider2.new C00801(continuation);
            }
        } else {
            c00801 = hiraethTranslationProvider2.new C00801(continuation);
        }
        Object obj = c00801.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00801.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (i > 1) {
                return CollectionsKt.emptyList();
            }
            Requests app = MainActivity.INSTANCE.getApp();
            c00801.L$0 = hiraethTranslationProvider2;
            c00801.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00801, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            hiraethTranslationProvider2 = (HiraethTranslationProvider) c00801.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.wpd-thread-list > div.comment");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("div.wpd-comment-text");
            String strAttr = null;
            String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
            if (strText == null) {
                strText = "";
            } else {
                Intrinsics.checkNotNull(strText);
            }
            String str2 = strText;
            Element elementSelectFirst2 = element.selectFirst("div.wpd-comment-author");
            String strText2 = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
            if (strText2 == null) {
                strText2 = "User";
            } else {
                Intrinsics.checkNotNull(strText2);
            }
            String str3 = strText2;
            Element elementSelectFirst3 = element.selectFirst("div.wpd-comment-date");
            String strAttr2 = elementSelectFirst3 != null ? elementSelectFirst3.attr("title") : null;
            HiraethTranslationProvider hiraethTranslationProvider3 = hiraethTranslationProvider2;
            Element elementSelectFirst4 = element.selectFirst("img");
            if (elementSelectFirst4 != null) {
                strAttr = elementSelectFirst4.attr("src");
            }
            arrayList.add(new UserReview(str2, null, str3, strAttr2, MainAPIKt.fixUrlNull(hiraethTranslationProvider3, strAttr), null, null));
        }
        return arrayList;
    }
}
