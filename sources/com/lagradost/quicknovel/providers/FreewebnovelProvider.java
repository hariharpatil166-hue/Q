package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.util.Separators;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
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
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.helper.HttpConnection;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: FreeWebNovelProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\t\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010&\u001a\u0004\u0018\u00010\u00162\u0006\u0010'\u001a\u00020\u0016H\u0096@¢\u0006\u0002\u0010(J4\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u000e2\b\u0010,\u001a\u0004\u0018\u00010\u00162\b\u0010-\u001a\u0004\u0018\u00010\u00162\b\u0010.\u001a\u0004\u0018\u00010\u0016H\u0096@¢\u0006\u0002\u0010/J\u001c\u00100\u001a\b\u0012\u0004\u0012\u0002010\u00142\u0006\u00102\u001a\u00020\u0016H\u0096@¢\u0006\u0002\u0010(R\u001d\u0010\u0003\u001a\u0004\u0018\u00010\u00048BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0007\u0010\b\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0014\u0010\r\u001a\u00020\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u00160\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0014\u0010\u0019\u001a\u00020\u0016X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001bR\u0014\u0010\u001c\u001a\u00020\u0016X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001bR&\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u00160\u00150\u0014X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0018R\u0014\u0010 \u001a\u00020!X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010#R\u0014\u0010$\u001a\u00020\nX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\f¨\u00063"}, d2 = {"Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;", "Lcom/lagradost/quicknovel/providers/LibReadProvider;", "()V", "fwnRegex", "Lkotlin/text/Regex;", "getFwnRegex", "()Lkotlin/text/Regex;", "fwnRegex$delegate", "Lkotlin/Lazy;", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "getOrderBys", "rateLimitTime", "", "getRateLimitTime", "()J", "removeHtml", "getRemoveHtml", "loadHtml", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class FreewebnovelProvider extends LibReadProvider {
    private final String name = "FreeWebNovel";
    private final int iconId = R.drawable.icon_freewebnovel;
    private final String mainUrl = "https://freewebnovel.com";
    private final boolean hasMainPage = true;
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;
    private final boolean removeHtml = true;
    private final long rateLimitTime = 800;
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Completed", "completed")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Latest Release", "latest-release"), TuplesKt.to("Latest Novels", "latest-novel"), TuplesKt.to("Most Popular", "most-popular")});

    /* JADX INFO: renamed from: fwnRegex$delegate, reason: from kotlin metadata */
    private final Lazy fwnRegex = LazyKt.lazy(new Function0<Regex>() { // from class: com.lagradost.quicknovel.providers.FreewebnovelProvider$fwnRegex$2
        @Override // kotlin.jvm.functions.Function0
        public final Regex invoke() {
            try {
                return new Regex("(?:𝐟|ᵮ|𝑓|𝒇|𝒻|𝓯|𝔣|𝕗|𝖿|𝗳|𝙛|<ctrl42>(?:𝚛|ꭇ|ᣴ|ℾ|𝚪|𝛤|𝜞|𝝘|𝞒|Ⲅ|Г|Ꮁ|ᒥ|ꭈ|ⲅ|ꮁ|ⓡ|ｒ|ŕ|ṙ|ř|ȑ|ȓ|ṛ|ṝ|ŗ|г|Ր|ɾ|ᥬ|ṟ|ɍ|ʳ|⒭|ɼ|ѓ|ᴦ|ᶉ|𝐫|𝑟|𝒓|𝓇|repr|𝓻|𝔯|𝕣|<ctrl42>)(?:ə|ә|ⅇ|ꬲ|ꞓ|⋴|𝛆|𝛜|𝜀|𝜖|𝜺|𝝐|𝝴|𝞊|𝞮|𝟄|ⲉ|ꮛ|𐐩|Ꞓ|Ⲉ|⍷|𝑒|𝓮|𝕖|<ctrl42>)+(?:𝐰|ꝡ|𝑤|𝒘|<ctrl42>)(?:ə|ә|ⅇ|<ctrl42>)(?:ꮟ|Ꮟ|𝐛|<ctrl42>)(?:ո|ռ|ח|<ctrl42>)(?:ం|ం|ം|<ctrl42>)(?:∨|⌄|[|]<ctrl42>)(?:ə|ә|ⅇ|<ctrl42>)(?:ⓛ|ｌ|<ctrl42>)(?:.?(?:𝝌|ｃ|<ctrl42>)(?:ం|ం|<ctrl42>)(?:₥|ᵯ|<ctrl42>))?", RegexOption.IGNORE_CASE);
            } catch (Exception unused) {
                return null;
            }
        }
    });

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FreewebnovelProvider$loadHtml$1, reason: invalid class name */
    /* JADX INFO: compiled from: FreeWebNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FreewebnovelProvider", f = "FreeWebNovelProvider.kt", i = {0}, l = {135}, m = "loadHtml", n = {"this"}, s = {"L$0"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FreewebnovelProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FreewebnovelProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FreeWebNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FreewebnovelProvider", f = "FreeWebNovelProvider.kt", i = {0, 0}, l = {ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_TAG}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00681 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00681(Continuation<? super C00681> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FreewebnovelProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FreewebnovelProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FreeWebNovelProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FreewebnovelProvider", f = "FreeWebNovelProvider.kt", i = {0, 0, 0, 1, 1}, l = {95, 110}, m = "search", n = {"this", "query", "parseResults", "parseResults", "results"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1"})
    static final class C00691 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C00691(Continuation<? super C00691> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FreewebnovelProvider.this.search(null, this);
        }
    }

    @Override // com.lagradost.quicknovel.providers.LibReadProvider, com.lagradost.quicknovel.MainAPI
    public String getName() {
        return this.name;
    }

    @Override // com.lagradost.quicknovel.providers.LibReadProvider, com.lagradost.quicknovel.MainAPI
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
    }

    @Override // com.lagradost.quicknovel.providers.LibReadProvider, com.lagradost.quicknovel.MainAPI
    public String getMainUrl() {
        return this.mainUrl;
    }

    @Override // com.lagradost.quicknovel.providers.LibReadProvider, com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.providers.LibReadProvider, com.lagradost.quicknovel.MainAPI
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.providers.LibReadProvider
    public boolean getRemoveHtml() {
        return this.removeHtml;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public long getRateLimitTime() {
        return this.rateLimitTime;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    @Override // com.lagradost.quicknovel.providers.LibReadProvider, com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0182  */
    /* JADX WARN: Code duplicated, block: B:76:0x01c3 A[PHI: r8
      0x01c3: PHI (r8v5 java.lang.String) = (r8v4 java.lang.String), (r8v15 java.lang.String) binds: [B:69:0x019f, B:74:0x01c0] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:79:0x01d8  */
    /* JADX WARN: Code duplicated, block: B:7:0x0020  */
    /* JADX WARN: Code duplicated, block: B:82:0x01dd  */
    @Override // com.lagradost.quicknovel.providers.LibReadProvider, com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00681 c00681;
        String str4;
        final FreewebnovelProvider freewebnovelProvider;
        String str5;
        String strAttr;
        SearchResponse searchResponseNewSearchResponse$default;
        String str6 = str2;
        if (continuation instanceof C00681) {
            c00681 = (C00681) continuation;
            if ((c00681.label & Integer.MIN_VALUE) != 0) {
                c00681.label -= Integer.MIN_VALUE;
            } else {
                c00681 = new C00681(continuation);
            }
        } else {
            c00681 = new C00681(continuation);
        }
        Object obj = c00681.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00681.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str7 = str3;
            String str8 = (str7 == null || StringsKt.isBlank(str7) || Intrinsics.areEqual(str3, "null") || Intrinsics.areEqual(str3, "none") || Intrinsics.areEqual(str3, "All")) ? null : str3;
            String str9 = str;
            String str10 = (str9 == null || StringsKt.isBlank(str9) || Intrinsics.areEqual(str, "null") || Intrinsics.areEqual(str, "none") || Intrinsics.areEqual(str, "All")) ? "" : str + "/";
            String str11 = str6;
            if (str11 == null || StringsKt.isBlank(str11) || Intrinsics.areEqual(str6, "null") || Intrinsics.areEqual(str6, "none")) {
                str6 = "latest-release";
            }
            str4 = str8 == null ? getMainUrl() + "/sort/" + str6 + "/" + str10 + i : getMainUrl() + "/genre/" + StringsKt.replace$default(str8, Separators.DEFAULT_ROOT_VALUE_SEPARATOR, "+", false, 4, (Object) null) + "/" + str10 + i;
            Requests app = MainActivity.INSTANCE.getApp();
            c00681.L$0 = this;
            c00681.L$1 = str4;
            c00681.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00681, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            freewebnovelProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00681.L$1;
            freewebnovelProvider = (FreewebnovelProvider) c00681.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.ul-list1 > div.li-row, div.li-row");
        Intrinsics.checkNotNull(elementsSelect);
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h3.tit > a, .tit > a, h3 > a");
            if (elementSelectFirst == null) {
                searchResponseNewSearchResponse$default = null;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr2 = elementSelectFirst.attr("title");
                Intrinsics.checkNotNull(strAttr2);
                if (!(!StringsKt.isBlank(strAttr2))) {
                    strAttr2 = null;
                }
                if (strAttr2 == null) {
                    String strText = elementSelectFirst.text();
                    Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                    strAttr2 = StringsKt.trim((CharSequence) strText).toString();
                    if (strAttr2.length() <= 0) {
                        strAttr2 = null;
                    }
                    if (strAttr2 == null) {
                        searchResponseNewSearchResponse$default = null;
                    } else {
                        str5 = strAttr2;
                        strAttr = elementSelectFirst.attr("href");
                        Intrinsics.checkNotNull(strAttr);
                        if (!(!StringsKt.isBlank(strAttr))) {
                            strAttr = null;
                        }
                        if (strAttr == null) {
                            searchResponseNewSearchResponse$default = null;
                        } else {
                            FreewebnovelProvider freewebnovelProvider2 = freewebnovelProvider;
                            searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(freewebnovelProvider2, str5, MainAPIKt.fixUrl(freewebnovelProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FreewebnovelProvider$loadMainPage$returnValue$1$1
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
                                    Element elementSelectFirst2;
                                    Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                                    FreewebnovelProvider freewebnovelProvider3 = this.this$0;
                                    Element elementSelectFirst3 = element.selectFirst("div.pic > a > img, div.pic img, img");
                                    String strText2 = null;
                                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(freewebnovelProvider3, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                                    Elements elementsSelect2 = element.select("div.item");
                                    Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                                    Element element2 = (Element) CollectionsKt.getOrNull(elementsSelect2, 2);
                                    if (element2 != null && (elementSelectFirst2 = element2.selectFirst("> div > a, a")) != null) {
                                        strText2 = elementSelectFirst2.text();
                                    }
                                    newSearchResponse.setLatestChapter(strText2);
                                }
                            }, 4, null);
                        }
                    }
                } else {
                    str5 = strAttr2;
                    strAttr = elementSelectFirst.attr("href");
                    Intrinsics.checkNotNull(strAttr);
                    if (!(!StringsKt.isBlank(strAttr))) {
                        strAttr = null;
                    }
                    if (strAttr == null) {
                        searchResponseNewSearchResponse$default = null;
                    } else {
                        FreewebnovelProvider freewebnovelProvider3 = freewebnovelProvider;
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(freewebnovelProvider3, str5, MainAPIKt.fixUrl(freewebnovelProvider3, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FreewebnovelProvider$loadMainPage$returnValue$1$1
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
                                Element elementSelectFirst2;
                                Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                                FreewebnovelProvider freewebnovelProvider4 = this.this$0;
                                Element elementSelectFirst3 = element.selectFirst("div.pic > a > img, div.pic img, img");
                                String strText2 = null;
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(freewebnovelProvider4, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                                Elements elementsSelect2 = element.select("div.item");
                                Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                                Element element2 = (Element) CollectionsKt.getOrNull(elementsSelect2, 2);
                                if (element2 != null && (elementSelectFirst2 = element2.selectFirst("> div > a, a")) != null) {
                                    strText2 = elementSelectFirst2.text();
                                }
                                newSearchResponse.setLatestChapter(strText2);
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
        return new HeadMainPageResponse(str4, arrayList2);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0159  */
    /* JADX WARN: Code duplicated, block: B:36:0x0161  */
    /* JADX WARN: Code duplicated, block: B:43:0x0207 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:44:0x0208  */
    /* JADX WARN: Code duplicated, block: B:50:0x0221  */
    /* JADX WARN: Code duplicated, block: B:62:0x016c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.providers.LibReadProvider, com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00691 c00691;
        Function1<Document, List<? extends SearchResponse>> function1;
        String str2;
        Object obj;
        char c;
        Object obj2;
        Object obj3;
        Object obj4;
        FreewebnovelProvider freewebnovelProvider;
        Object obj5;
        Function1<Document, List<? extends SearchResponse>> function2;
        Document document;
        List<? extends SearchResponse> listEmptyList;
        List<? extends SearchResponse> list;
        List<? extends SearchResponse> list2;
        List<? extends SearchResponse> list3;
        Function1<Document, List<? extends SearchResponse>> function3;
        Object objPost$default;
        Function1<Document, List<? extends SearchResponse>> function4;
        String str3 = str;
        if (continuation instanceof C00691) {
            c00691 = (C00691) continuation;
            if ((c00691.label & Integer.MIN_VALUE) != 0) {
                c00691.label -= Integer.MIN_VALUE;
            } else {
                c00691 = new C00691(continuation);
            }
        } else {
            c00691 = new C00691(continuation);
        }
        Object obj6 = c00691.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00691.label;
        if (i != 0) {
            if (i != 1) {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                list3 = (List) c00691.L$1;
                function4 = (Function1) c00691.L$0;
                try {
                    ResultKt.throwOnFailure(obj6);
                    return function4.invoke(((NiceResponse) obj6).getDocument());
                } catch (Exception unused) {
                    return list3;
                }
            }
            Function1<Document, List<? extends SearchResponse>> function5 = (Function1) c00691.L$2;
            String str4 = (String) c00691.L$1;
            freewebnovelProvider = (FreewebnovelProvider) c00691.L$0;
            try {
                ResultKt.throwOnFailure(obj6);
                function1 = function5;
                str3 = str4;
                str2 = "/";
                c = 1;
                obj2 = MainAPIKt.USER_AGENT;
                obj3 = "User-Agent";
                obj4 = "Referer";
                obj5 = obj6;
                obj = coroutine_suspended;
                try {
                    document = ((NiceResponse) obj5).getDocument();
                    function2 = function1;
                } catch (Exception unused2) {
                    function2 = function1;
                    document = null;
                }
            } catch (Exception unused3) {
                function1 = function5;
                str3 = str4;
                str2 = "/";
                obj = coroutine_suspended;
                c = 1;
                obj2 = MainAPIKt.USER_AGENT;
                obj3 = "User-Agent";
                obj4 = "Referer";
                function2 = function1;
                document = null;
                if (document != null) {
                    listEmptyList = CollectionsKt.emptyList();
                } else {
                    listEmptyList = CollectionsKt.emptyList();
                }
                list = listEmptyList;
                if (list.isEmpty()) {
                    return list;
                }
                try {
                    Requests app = MainActivity.INSTANCE.getApp();
                    String str5 = freewebnovelProvider.getMainUrl() + "/search/";
                    Pair[] pairArr = new Pair[3];
                    pairArr[0] = TuplesKt.to(obj3, obj2);
                    pairArr[c] = TuplesKt.to(obj4, freewebnovelProvider.getMainUrl() + str2);
                    pairArr[2] = TuplesKt.to(HttpConnection.CONTENT_TYPE, HttpConnection.FORM_URL_ENCODED);
                    Map mapMapOf = MapsKt.mapOf(pairArr);
                    Map mapMapOf2 = MapsKt.mapOf(TuplesKt.to("searchkey", StringsKt.trim((CharSequence) str3).toString()));
                    c00691.L$0 = function2;
                    c00691.L$1 = list;
                    c00691.L$2 = null;
                    c00691.label = 2;
                    list2 = list;
                    function3 = function2;
                    try {
                        objPost$default = Requests.post$default(app, str5, mapMapOf, null, null, null, mapMapOf2, null, null, null, false, 0, null, 0L, null, false, null, c00691, 65500, null);
                        if (objPost$default == obj) {
                            return obj;
                        }
                        obj6 = objPost$default;
                        list3 = list2;
                        function4 = function3;
                        return function4.invoke(((NiceResponse) obj6).getDocument());
                    } catch (Exception unused4) {
                        list3 = list2;
                        return list3;
                    }
                } catch (Exception unused5) {
                    list2 = list;
                }
            }
            if (document != null || (listEmptyList = function2.invoke(document)) == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            list = listEmptyList;
            if (list.isEmpty()) {
                return list;
            }
            Requests app2 = MainActivity.INSTANCE.getApp();
            String str6 = freewebnovelProvider.getMainUrl() + "/search/";
            Pair[] pairArr2 = new Pair[3];
            pairArr2[0] = TuplesKt.to(obj3, obj2);
            pairArr2[c] = TuplesKt.to(obj4, freewebnovelProvider.getMainUrl() + str2);
            pairArr2[2] = TuplesKt.to(HttpConnection.CONTENT_TYPE, HttpConnection.FORM_URL_ENCODED);
            Map mapMapOf3 = MapsKt.mapOf(pairArr2);
            Map mapMapOf4 = MapsKt.mapOf(TuplesKt.to("searchkey", StringsKt.trim((CharSequence) str3).toString()));
            c00691.L$0 = function2;
            c00691.L$1 = list;
            c00691.L$2 = null;
            c00691.label = 2;
            list2 = list;
            function3 = function2;
            objPost$default = Requests.post$default(app2, str6, mapMapOf3, null, null, null, mapMapOf4, null, null, null, false, 0, null, 0L, null, false, null, c00691, 65500, null);
            if (objPost$default == obj) {
                return obj;
            }
            obj6 = objPost$default;
            list3 = list2;
            function4 = function3;
            return function4.invoke(((NiceResponse) obj6).getDocument());
        }
        ResultKt.throwOnFailure(obj6);
        String strEncode = Uri.encode(StringsKt.trim((CharSequence) str3).toString());
        Intrinsics.checkNotNullExpressionValue(strEncode, "encode(...)");
        String strReplace$default = StringsKt.replace$default(strEncode, "%20", "+", false, 4, (Object) null);
        Function1<Document, List<? extends SearchResponse>> function6 = new Function1<Document, List<? extends SearchResponse>>() { // from class: com.lagradost.quicknovel.providers.FreewebnovelProvider$search$parseResults$1
            {
                super(1);
            }

            /* JADX WARN: Code duplicated, block: B:19:0x0070 A[PHI: r5
              0x0070: PHI (r5v3 java.lang.String) = (r5v2 java.lang.String), (r5v15 java.lang.String) binds: [B:12:0x004d, B:17:0x006d] A[DONT_GENERATE, DONT_INLINE]] */
            /* JADX WARN: Code duplicated, block: B:22:0x0086  */
            /* JADX WARN: Code duplicated, block: B:25:0x008a  */
            /* JADX WARN: Code duplicated, block: B:27:0x0092  */
            /* JADX WARN: Code duplicated, block: B:29:0x00a3  */
            @Override // kotlin.jvm.functions.Function1
            public final List<SearchResponse> invoke(Document document2) {
                String str7;
                String strAttr;
                Element elementSelectFirst;
                String strAttr2;
                Intrinsics.checkNotNullParameter(document2, "document");
                Elements elementsSelect = document2.select("div.li-row > div.li > div.con, div.li-row, div.ul-list1 > div.li-row");
                Intrinsics.checkNotNull(elementsSelect);
                final FreewebnovelProvider freewebnovelProvider2 = this.this$0;
                ArrayList arrayList = new ArrayList();
                for (final Element element : elementsSelect) {
                    Element elementSelectFirst2 = element.selectFirst("div.txt > h3.tit > a, h3.tit > a, h3 > a");
                    SearchResponse searchResponseNewSearchResponse$default = null;
                    searchResponseNewSearchResponse$default = null;
                    final String str8 = null;
                    searchResponseNewSearchResponse$default = null;
                    if (elementSelectFirst2 != null) {
                        Intrinsics.checkNotNull(elementSelectFirst2);
                        String strAttr3 = elementSelectFirst2.attr("title");
                        Intrinsics.checkNotNull(strAttr3);
                        if (!(!StringsKt.isBlank(strAttr3))) {
                            strAttr3 = null;
                        }
                        if (strAttr3 == null) {
                            String strText = elementSelectFirst2.text();
                            Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                            strAttr3 = StringsKt.trim((CharSequence) strText).toString();
                            if (strAttr3.length() <= 0) {
                                strAttr3 = null;
                            }
                            if (strAttr3 != null) {
                                str7 = strAttr3;
                                strAttr = elementSelectFirst2.attr("href");
                                Intrinsics.checkNotNull(strAttr);
                                if (!(!StringsKt.isBlank(strAttr))) {
                                    strAttr = null;
                                }
                                if (strAttr != null) {
                                    elementSelectFirst = element.selectFirst("div.pic img, div.pic > a > img, img");
                                    if (elementSelectFirst != null) {
                                        Intrinsics.checkNotNull(elementSelectFirst);
                                        strAttr2 = elementSelectFirst.attr("data-src");
                                        if (StringsKt.isBlank(strAttr2)) {
                                            strAttr2 = elementSelectFirst.attr("src");
                                        }
                                        str8 = strAttr2;
                                    }
                                    FreewebnovelProvider freewebnovelProvider3 = freewebnovelProvider2;
                                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(freewebnovelProvider3, str7, MainAPIKt.fixUrl(freewebnovelProvider3, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FreewebnovelProvider$search$parseResults$1$1$1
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
                                            Element elementSelectFirst3;
                                            Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(freewebnovelProvider2, str8));
                                            Elements elementsSelect2 = element.select("div.item");
                                            Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                                            Element element2 = (Element) CollectionsKt.getOrNull(elementsSelect2, 2);
                                            newSearchResponse.setLatestChapter((element2 == null || (elementSelectFirst3 = element2.selectFirst("> div > a, a")) == null) ? null : elementSelectFirst3.text());
                                        }
                                    }, 4, null);
                                }
                            }
                        } else {
                            str7 = strAttr3;
                            strAttr = elementSelectFirst2.attr("href");
                            Intrinsics.checkNotNull(strAttr);
                            if (!(!StringsKt.isBlank(strAttr))) {
                                strAttr = null;
                            }
                            if (strAttr != null) {
                                elementSelectFirst = element.selectFirst("div.pic img, div.pic > a > img, img");
                                if (elementSelectFirst != null) {
                                    Intrinsics.checkNotNull(elementSelectFirst);
                                    strAttr2 = elementSelectFirst.attr("data-src");
                                    if (StringsKt.isBlank(strAttr2)) {
                                        strAttr2 = elementSelectFirst.attr("src");
                                    }
                                    str8 = strAttr2;
                                }
                                FreewebnovelProvider freewebnovelProvider4 = freewebnovelProvider2;
                                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(freewebnovelProvider4, str7, MainAPIKt.fixUrl(freewebnovelProvider4, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FreewebnovelProvider$search$parseResults$1$1$1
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
                                        Element elementSelectFirst3;
                                        Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(freewebnovelProvider2, str8));
                                        Elements elementsSelect2 = element.select("div.item");
                                        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                                        Element element2 = (Element) CollectionsKt.getOrNull(elementsSelect2, 2);
                                        newSearchResponse.setLatestChapter((element2 == null || (elementSelectFirst3 = element2.selectFirst("> div > a, a")) == null) ? null : elementSelectFirst3.text());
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
                for (Object obj7 : arrayList) {
                    if (hashSet.add(((SearchResponse) obj7).getUrl())) {
                        arrayList2.add(obj7);
                    }
                }
                return arrayList2;
            }
        };
        String str7 = getMainUrl() + "/search?keyword=" + strReplace$default;
        try {
            Requests app3 = MainActivity.INSTANCE.getApp();
            Map mapMapOf5 = MapsKt.mapOf(TuplesKt.to("User-Agent", MainAPIKt.USER_AGENT), TuplesKt.to("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"), TuplesKt.to("Referer", getMainUrl() + "/"));
            c00691.L$0 = this;
            c00691.L$1 = str3;
            c00691.L$2 = function6;
            c00691.label = 1;
            c = 1;
            obj2 = MainAPIKt.USER_AGENT;
            obj3 = "User-Agent";
            obj4 = "Referer";
            function1 = function6;
            str2 = "/";
            obj = coroutine_suspended;
            try {
                obj5 = Requests.get$default(app3, str7, mapMapOf5, null, null, null, false, 0, null, 0L, null, false, null, c00691, 4092, null);
                if (obj5 == obj) {
                    return obj;
                }
                freewebnovelProvider = this;
                document = ((NiceResponse) obj5).getDocument();
                function2 = function1;
                if (document != null) {
                    listEmptyList = CollectionsKt.emptyList();
                } else {
                    listEmptyList = CollectionsKt.emptyList();
                }
                list = listEmptyList;
                if (list.isEmpty()) {
                    return list;
                }
                Requests app4 = MainActivity.INSTANCE.getApp();
                String str8 = freewebnovelProvider.getMainUrl() + "/search/";
                Pair[] pairArr3 = new Pair[3];
                pairArr3[0] = TuplesKt.to(obj3, obj2);
                pairArr3[c] = TuplesKt.to(obj4, freewebnovelProvider.getMainUrl() + str2);
                pairArr3[2] = TuplesKt.to(HttpConnection.CONTENT_TYPE, HttpConnection.FORM_URL_ENCODED);
                Map mapMapOf6 = MapsKt.mapOf(pairArr3);
                Map mapMapOf7 = MapsKt.mapOf(TuplesKt.to("searchkey", StringsKt.trim((CharSequence) str3).toString()));
                c00691.L$0 = function2;
                c00691.L$1 = list;
                c00691.L$2 = null;
                c00691.label = 2;
                list2 = list;
                function3 = function2;
                objPost$default = Requests.post$default(app4, str8, mapMapOf6, null, null, null, mapMapOf7, null, null, null, false, 0, null, 0L, null, false, null, c00691, 65500, null);
                if (objPost$default == obj) {
                    return obj;
                }
                obj6 = objPost$default;
                list3 = list2;
                function4 = function3;
                return function4.invoke(((NiceResponse) obj6).getDocument());
            } catch (Exception unused6) {
                freewebnovelProvider = this;
                function2 = function1;
                document = null;
                if (document != null) {
                    listEmptyList = CollectionsKt.emptyList();
                } else {
                    listEmptyList = CollectionsKt.emptyList();
                }
                list = listEmptyList;
                if (list.isEmpty()) {
                    return list;
                }
                Requests app5 = MainActivity.INSTANCE.getApp();
                String str9 = freewebnovelProvider.getMainUrl() + "/search/";
                Pair[] pairArr4 = new Pair[3];
                pairArr4[0] = TuplesKt.to(obj3, obj2);
                pairArr4[c] = TuplesKt.to(obj4, freewebnovelProvider.getMainUrl() + str2);
                pairArr4[2] = TuplesKt.to(HttpConnection.CONTENT_TYPE, HttpConnection.FORM_URL_ENCODED);
                Map mapMapOf8 = MapsKt.mapOf(pairArr4);
                Map mapMapOf9 = MapsKt.mapOf(TuplesKt.to("searchkey", StringsKt.trim((CharSequence) str3).toString()));
                c00691.L$0 = function2;
                c00691.L$1 = list;
                c00691.L$2 = null;
                c00691.label = 2;
                list2 = list;
                function3 = function2;
                objPost$default = Requests.post$default(app5, str9, mapMapOf8, null, null, null, mapMapOf9, null, null, null, false, 0, null, 0L, null, false, null, c00691, 65500, null);
                if (objPost$default == obj) {
                    return obj;
                }
                obj6 = objPost$default;
                list3 = list2;
                function4 = function3;
                return function4.invoke(((NiceResponse) obj6).getDocument());
            }
        } catch (Exception unused7) {
            function1 = function6;
            str2 = "/";
            obj = coroutine_suspended;
            c = 1;
            obj2 = MainAPIKt.USER_AGENT;
            obj3 = "User-Agent";
            obj4 = "Referer";
        }
    }

    private final Regex getFwnRegex() {
        return (Regex) this.fwnRegex.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.providers.LibReadProvider, com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        FreewebnovelProvider freewebnovelProvider;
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
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            anonymousClass1.L$0 = this;
            anonymousClass1.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            freewebnovelProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            freewebnovelProvider = (FreewebnovelProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = Jsoup.parse(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(((NiceResponse) obj).getText(), "New novel chapters are published on Freewebnovel.com.", "", false, 4, (Object) null), "The source of this content is Freewebnᴏvel.com.", "", false, 4, (Object) null), "☞ We are moving Freewebnovel.com to Libread.com, Please visit libread.com for more chapters! ☜", "", false, 4, (Object) null));
        Element elementSelectFirst = document.selectFirst("div.txt>.notice-text");
        if (elementSelectFirst != null) {
            elementSelectFirst.remove();
        }
        Element elementSelectFirst2 = document.selectFirst("div.txt");
        String strHtml = elementSelectFirst2 != null ? elementSelectFirst2.html() : null;
        if (strHtml == null) {
            return null;
        }
        Regex fwnRegex = freewebnovelProvider.getFwnRegex();
        if (fwnRegex == null) {
            return strHtml;
        }
        try {
            return fwnRegex.replace(strHtml, "");
        } catch (Exception unused) {
            return strHtml;
        }
    }
}
