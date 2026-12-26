package com.lagradost.quicknovel.providers;

import androidx.appcompat.app.AppCompatDelegate;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.util.Separators;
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
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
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
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: OceanOfPDFProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001bJ4\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\b2\b\u0010\u001f\u001a\u0004\u0018\u00010\u000e2\b\u0010 \u001a\u0004\u0018\u00010\u000e2\b\u0010!\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u0010\"J\u001e\u0010#\u001a\n\u0012\u0004\u0012\u00020$\u0018\u00010\f2\u0006\u0010%\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001bR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0014\u0010\u0014\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0013R\u0014\u0010\u0016\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0006¨\u0006&"}, d2 = {"Lcom/lagradost/quicknovel/providers/OceanOfPDFProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class OceanOfPDFProvider extends MainAPI {
    private final String name = "OceanOfPDF";
    private final int iconId = R.drawable.ic_oceanofpdf;
    private final String mainUrl = "https://oceanofpdf.com";
    private final boolean hasMainPage = true;
    private final boolean usesCloudFlareKiller = true;
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf(TuplesKt.to("New Releases", "new-releases"));

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.OceanOfPDFProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: OceanOfPDFProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.OceanOfPDFProvider", f = "OceanOfPDFProvider.kt", i = {0, 0}, l = {91, 138}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return OceanOfPDFProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.OceanOfPDFProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: OceanOfPDFProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.OceanOfPDFProvider", f = "OceanOfPDFProvider.kt", i = {0, 0}, l = {33}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01581 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01581(Continuation<? super C01581> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return OceanOfPDFProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.OceanOfPDFProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: OceanOfPDFProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.OceanOfPDFProvider", f = "OceanOfPDFProvider.kt", i = {0}, l = {56}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01591 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01591(Continuation<? super C01591> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return OceanOfPDFProvider.this.search(null, this);
        }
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
    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0104 A[PHI: r10
      0x0104: PHI (r10v13 java.lang.String) = (r10v4 java.lang.String), (r10v6 java.lang.String), (r10v14 java.lang.String) binds: [B:42:0x0115, B:47:0x0126, B:35:0x0101] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:63:0x015d  */
    /* JADX WARN: Code duplicated, block: B:70:0x017a  */
    /* JADX WARN: Code duplicated, block: B:72:0x017d  */
    /* JADX WARN: Code duplicated, block: B:79:0x019a  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:81:0x019d  */
    /* JADX WARN: Code duplicated, block: B:83:0x01a3  */
    /* JADX WARN: Code duplicated, block: B:84:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:85:0x01aa  */
    /* JADX WARN: Code duplicated, block: B:86:0x01ac  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01581 c01581;
        String string;
        final OceanOfPDFProvider oceanOfPDFProvider;
        String strAttr;
        String str4;
        Element elementSelectFirst;
        String strAttr2;
        final String strAttr3;
        Element elementSelectFirst2;
        String strAttr4;
        Element elementSelectFirst3;
        if (continuation instanceof C01581) {
            c01581 = (C01581) continuation;
            if ((c01581.label & Integer.MIN_VALUE) != 0) {
                c01581.label -= Integer.MIN_VALUE;
            } else {
                c01581 = new C01581(continuation);
            }
        } else {
            c01581 = new C01581(continuation);
        }
        Object obj = c01581.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01581.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = str == null ? "new-releases" : str;
            string = (i <= 1 ? new StringBuilder().append(getMainUrl()).append("/category/").append(str5) : new StringBuilder().append(getMainUrl()).append("/category/").append(str5).append("/page/").append(i)).append("/").toString();
            Requests app = MainActivity.INSTANCE.getApp();
            c01581.L$0 = this;
            c01581.L$1 = string;
            c01581.label = 1;
            Object obj2 = Requests.get$default(app, string, null, null, null, null, false, 0, null, 0L, null, false, null, c01581, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            oceanOfPDFProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            string = (String) c01581.L$1;
            oceanOfPDFProvider = (OceanOfPDFProvider) c01581.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select(".widget-event");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst4 = element.selectFirst("a.title-image");
            if (elementSelectFirst4 == null) {
                elementSelectFirst4 = element.selectFirst("a");
            }
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst4 == null || (strAttr = elementSelectFirst4.attr("title")) == null) {
                Element elementSelectFirst5 = element.selectFirst(".title a");
                strAttr = elementSelectFirst5 != null ? elementSelectFirst5.attr("title") : null;
                if (strAttr != null) {
                    str4 = strAttr;
                } else {
                    Element elementSelectFirst6 = element.selectFirst(".title");
                    strAttr = elementSelectFirst6 != null ? elementSelectFirst6.text() : null;
                    if (strAttr == null) {
                        str4 = "Unknown";
                    } else {
                        str4 = strAttr;
                    }
                }
            } else {
                str4 = strAttr;
            }
            String strAttr5 = elementSelectFirst4 != null ? elementSelectFirst4.attr("href") : null;
            if (strAttr5 != null) {
                Intrinsics.checkNotNull(strAttr5);
                Element elementSelectFirst7 = element.selectFirst(".title-image img");
                if (elementSelectFirst7 == null || (strAttr3 = elementSelectFirst7.attr("data-src")) == null) {
                    elementSelectFirst = element.selectFirst(".title-image img");
                    if (elementSelectFirst != null || (strAttr2 = elementSelectFirst.attr("src")) == null) {
                        strAttr2 = null;
                    } else {
                        Intrinsics.checkNotNull(strAttr2);
                        if (!(!StringsKt.isBlank(strAttr2))) {
                            strAttr2 = null;
                        }
                    }
                    if (strAttr2 == null) {
                        elementSelectFirst2 = element.selectFirst("img");
                        if (elementSelectFirst2 != null || (strAttr4 = elementSelectFirst2.attr("data-src")) == null) {
                            strAttr4 = null;
                        } else {
                            Intrinsics.checkNotNull(strAttr4);
                            if (!(!StringsKt.isBlank(strAttr4))) {
                                strAttr4 = null;
                            }
                        }
                        if (strAttr4 == null) {
                            elementSelectFirst3 = element.selectFirst("img");
                            if (elementSelectFirst3 != null) {
                                strAttr3 = elementSelectFirst3.attr("src");
                            } else {
                                strAttr3 = null;
                            }
                        } else {
                            strAttr3 = strAttr4;
                        }
                    } else {
                        strAttr3 = strAttr2;
                    }
                } else {
                    Intrinsics.checkNotNull(strAttr3);
                    if (!(!StringsKt.isBlank(strAttr3))) {
                        strAttr3 = null;
                    }
                    if (strAttr3 == null) {
                        elementSelectFirst = element.selectFirst(".title-image img");
                        if (elementSelectFirst != null) {
                            strAttr2 = null;
                        } else {
                            strAttr2 = null;
                        }
                        if (strAttr2 == null) {
                            elementSelectFirst2 = element.selectFirst("img");
                            if (elementSelectFirst2 != null) {
                                strAttr4 = null;
                            } else {
                                strAttr4 = null;
                            }
                            if (strAttr4 == null) {
                                elementSelectFirst3 = element.selectFirst("img");
                                if (elementSelectFirst3 != null) {
                                    strAttr3 = elementSelectFirst3.attr("src");
                                } else {
                                    strAttr3 = null;
                                }
                            } else {
                                strAttr3 = strAttr4;
                            }
                        } else {
                            strAttr3 = strAttr2;
                        }
                    }
                }
                if (!Intrinsics.areEqual(str4, "Unknown") && !StringsKt.isBlank(str4)) {
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(oceanOfPDFProvider, str4, strAttr5, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.OceanOfPDFProvider$loadMainPage$list$1$1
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr3));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(string, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0207  */
    /* JADX WARN: Code duplicated, block: B:103:0x020d  */
    /* JADX WARN: Code duplicated, block: B:104:0x0212  */
    /* JADX WARN: Code duplicated, block: B:105:0x0214  */
    /* JADX WARN: Code duplicated, block: B:106:0x0216  */
    /* JADX WARN: Code duplicated, block: B:47:0x014d  */
    /* JADX WARN: Code duplicated, block: B:55:0x0166  */
    /* JADX WARN: Code duplicated, block: B:67:0x0196 A[PHI: r6
      0x0196: PHI (r6v13 java.lang.String) = (r6v11 java.lang.String), (r6v20 java.lang.String) binds: [B:72:0x01a4, B:65:0x0193] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:83:0x01c9  */
    /* JADX WARN: Code duplicated, block: B:85:0x01d1  */
    /* JADX WARN: Code duplicated, block: B:90:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:92:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:94:0x01f0  */
    /* JADX WARN: Code duplicated, block: B:99:0x0204  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01591 c01591;
        final OceanOfPDFProvider oceanOfPDFProvider;
        Element elementSelectFirst;
        String strText;
        String strAttr;
        String str2;
        Element elementSelectFirst2;
        Element elementSelectFirst3;
        String strAttr2;
        final String strAttr3;
        Element elementSelectFirst4;
        String strAttr4;
        Element elementSelectFirst5;
        if (continuation instanceof C01591) {
            c01591 = (C01591) continuation;
            if ((c01591.label & Integer.MIN_VALUE) != 0) {
                c01591.label -= Integer.MIN_VALUE;
            } else {
                c01591 = new C01591(continuation);
            }
        } else {
            c01591 = new C01591(continuation);
        }
        Object obj = c01591.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01591.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str3 = getMainUrl() + "/?s=" + StringsKt.replace$default(str, Separators.DEFAULT_ROOT_VALUE_SEPARATOR, "+", false, 4, (Object) null);
            Requests app = MainActivity.INSTANCE.getApp();
            c01591.L$0 = this;
            c01591.label = 1;
            obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c01591, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            oceanOfPDFProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            oceanOfPDFProvider = (OceanOfPDFProvider) c01591.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = ((NiceResponse) obj).getDocument();
        Elements elementsSelect = document.select(".widget-event, article, .wp-block-post-title");
        Elements elementsSelect2 = document.select("a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect2) {
            String strAttr5 = element.attr("href");
            Intrinsics.checkNotNull(strAttr5);
            String str4 = strAttr5;
            if (StringsKt.contains((CharSequence) str4, (CharSequence) "-download", true) && !StringsKt.contains((CharSequence) str4, (CharSequence) "/category/", true)) {
                arrayList.add(element);
            }
        }
        Intrinsics.checkNotNull(elementsSelect);
        List<Element> listPlus = CollectionsKt.plus((Collection) elementsSelect, (Iterable) arrayList);
        ArrayList arrayList2 = new ArrayList();
        for (Element element2 : listPlus) {
            if (Intrinsics.areEqual(element2.tagName(), "a")) {
                elementSelectFirst = element2;
            } else {
                elementSelectFirst = element2.selectFirst("a");
                if (elementSelectFirst == null) {
                    elementSelectFirst = element2.selectFirst("h2 a, h3 a, .entry-title a");
                }
            }
            Element elementSelectFirst6 = element2.selectFirst(".entry-title, .title a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst6 == null || (strText = elementSelectFirst6.text()) == null) {
                if (elementSelectFirst == null || (strText = elementSelectFirst.attr("title")) == null) {
                    strText = null;
                } else {
                    Intrinsics.checkNotNull(strText);
                    if (!(!StringsKt.isBlank(strText))) {
                        strText = null;
                    }
                }
                if (strText == null) {
                    if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null) {
                        strText = null;
                    } else {
                        Intrinsics.checkNotNull(strText);
                        if (!(!StringsKt.isBlank(strText))) {
                            strText = null;
                        }
                    }
                    if (strText == null) {
                        Element elementSelectFirst7 = element2.selectFirst(".elementor-portfolio-item__title");
                        strText = elementSelectFirst7 != null ? elementSelectFirst7.text() : null;
                        if (strText == null) {
                            String strText2 = element2.text();
                            Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                            strText = StringsKt.trim((CharSequence) strText2).toString();
                        }
                    }
                }
            }
            String str5 = strText;
            if (elementSelectFirst == null || (strAttr = elementSelectFirst.attr("href")) == null) {
                Element elementSelectFirst8 = element2.selectFirst("a");
                strAttr = elementSelectFirst8 != null ? elementSelectFirst8.attr("href") : null;
                if (strAttr != null) {
                    str2 = strAttr;
                    elementSelectFirst2 = element2.selectFirst(".title-image img");
                    if (elementSelectFirst2 != null || (strAttr3 = elementSelectFirst2.attr("data-src")) == null) {
                        elementSelectFirst3 = element2.selectFirst(".title-image img");
                        if (elementSelectFirst3 != null || (strAttr2 = elementSelectFirst3.attr("src")) == null) {
                            strAttr2 = null;
                        } else {
                            Intrinsics.checkNotNull(strAttr2);
                            if (!(!StringsKt.isBlank(strAttr2))) {
                                strAttr2 = null;
                            }
                        }
                        if (strAttr2 == null) {
                            elementSelectFirst4 = element2.selectFirst("img");
                            if (elementSelectFirst4 != null || (strAttr4 = elementSelectFirst4.attr("data-src")) == null) {
                                strAttr4 = null;
                            } else {
                                Intrinsics.checkNotNull(strAttr4);
                                if (!(!StringsKt.isBlank(strAttr4))) {
                                    strAttr4 = null;
                                }
                            }
                            if (strAttr4 == null) {
                                elementSelectFirst5 = element2.selectFirst("img");
                                if (elementSelectFirst5 != null) {
                                    strAttr3 = elementSelectFirst5.attr("src");
                                } else {
                                    strAttr3 = null;
                                }
                            } else {
                                strAttr3 = strAttr4;
                            }
                        } else {
                            strAttr3 = strAttr2;
                        }
                    } else {
                        Intrinsics.checkNotNull(strAttr3);
                        if (!(!StringsKt.isBlank(strAttr3))) {
                            strAttr3 = null;
                        }
                        if (strAttr3 == null) {
                            elementSelectFirst3 = element2.selectFirst(".title-image img");
                            if (elementSelectFirst3 != null) {
                                strAttr2 = null;
                            } else {
                                strAttr2 = null;
                            }
                            if (strAttr2 == null) {
                                elementSelectFirst4 = element2.selectFirst("img");
                                if (elementSelectFirst4 != null) {
                                    strAttr4 = null;
                                } else {
                                    strAttr4 = null;
                                }
                                if (strAttr4 == null) {
                                    elementSelectFirst5 = element2.selectFirst("img");
                                    if (elementSelectFirst5 != null) {
                                        strAttr3 = elementSelectFirst5.attr("src");
                                    } else {
                                        strAttr3 = null;
                                    }
                                } else {
                                    strAttr3 = strAttr4;
                                }
                            } else {
                                strAttr3 = strAttr2;
                            }
                        }
                    }
                    if (!StringsKt.isBlank(str5) && !Intrinsics.areEqual(str5, "Unknown")) {
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(oceanOfPDFProvider, str5, str2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.OceanOfPDFProvider$search$2$1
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
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr3));
                            }
                        }, 4, null);
                    }
                }
            } else {
                str2 = strAttr;
                elementSelectFirst2 = element2.selectFirst(".title-image img");
                if (elementSelectFirst2 != null) {
                    elementSelectFirst3 = element2.selectFirst(".title-image img");
                    if (elementSelectFirst3 != null) {
                        strAttr2 = null;
                    } else {
                        strAttr2 = null;
                    }
                    if (strAttr2 == null) {
                        elementSelectFirst4 = element2.selectFirst("img");
                        if (elementSelectFirst4 != null) {
                            strAttr4 = null;
                        } else {
                            strAttr4 = null;
                        }
                        if (strAttr4 == null) {
                            elementSelectFirst5 = element2.selectFirst("img");
                            if (elementSelectFirst5 != null) {
                                strAttr3 = elementSelectFirst5.attr("src");
                            } else {
                                strAttr3 = null;
                            }
                        } else {
                            strAttr3 = strAttr4;
                        }
                    } else {
                        strAttr3 = strAttr2;
                    }
                } else {
                    elementSelectFirst3 = element2.selectFirst(".title-image img");
                    if (elementSelectFirst3 != null) {
                        strAttr2 = null;
                    } else {
                        strAttr2 = null;
                    }
                    if (strAttr2 == null) {
                        elementSelectFirst4 = element2.selectFirst("img");
                        if (elementSelectFirst4 != null) {
                            strAttr4 = null;
                        } else {
                            strAttr4 = null;
                        }
                        if (strAttr4 == null) {
                            elementSelectFirst5 = element2.selectFirst("img");
                            if (elementSelectFirst5 != null) {
                                strAttr3 = elementSelectFirst5.attr("src");
                            } else {
                                strAttr3 = null;
                            }
                        } else {
                            strAttr3 = strAttr4;
                        }
                    } else {
                        strAttr3 = strAttr2;
                    }
                }
                if (!StringsKt.isBlank(str5)) {
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(oceanOfPDFProvider, str5, str2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.OceanOfPDFProvider$search$2$1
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr3));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList2.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList2;
    }

    /* JADX WARN: Code duplicated, block: B:113:0x0248  */
    /* JADX WARN: Code duplicated, block: B:150:0x024b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:0x0170 A[PHI: r8
      0x0170: PHI (r8v34 java.lang.String) = (r8v12 java.lang.String), (r8v39 java.lang.String) binds: [B:70:0x016d, B:65:0x0152] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        OceanOfPDFProvider oceanOfPDFProvider;
        String str2;
        boolean z;
        Element next;
        String strText;
        Element next2;
        String str3;
        String strAttr;
        DownloadLink downloadLink;
        Iterator<Element> it;
        DownloadLink downloadLink2;
        String strText2;
        String strReplace;
        String strText3;
        String strText4;
        String strReplace2;
        String strText5;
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
        int i = anonymousClass1.label;
        if (i != 0) {
            if (i == 1) {
                String str4 = (String) anonymousClass1.L$1;
                oceanOfPDFProvider = (OceanOfPDFProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewEpubResponse$default);
                str2 = str4;
                obj = coroutine_suspended;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewEpubResponse$default);
            }
        }
        ResultKt.throwOnFailure(objNewEpubResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj = coroutine_suspended;
        if (obj2 == obj) {
            return obj;
        }
        oceanOfPDFProvider = this;
        str2 = str;
        objNewEpubResponse$default = obj2;
        Document document = ((NiceResponse) objNewEpubResponse$default).getDocument();
        Elements elementsSelect = document.select("ul li");
        Intrinsics.checkNotNull(elementsSelect);
        Elements elements = elementsSelect;
        Iterator<Element> it2 = elements.iterator();
        do {
            if (!it2.hasNext()) {
                z = true;
                next = null;
                break;
            }
            next = it2.next();
            strText5 = next.text();
            Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
            z = true;
        } while (!StringsKt.contains((CharSequence) strText5, (CharSequence) "Full Book Name:", true));
        Element element = next;
        if (element == null || (strText4 = element.text()) == null || (strReplace2 = StringsKt.replace(strText4, "Full Book Name:", "", z)) == null || (strText = StringsKt.trim((CharSequence) strReplace2).toString()) == null) {
            Element elementSelectFirst = document.selectFirst("h1.entry-title");
            strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
            if (strText == null) {
                Element elementSelectFirst2 = document.selectFirst("h1");
                strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                if (strText == null) {
                    Element elementSelectFirst3 = document.selectFirst("h2.entry-title");
                    strText = elementSelectFirst3 != null ? elementSelectFirst3.text() : null;
                    if (strText == null) {
                        strText = "Unknown";
                    }
                }
            }
        }
        Iterator<Element> it3 = elements.iterator();
        do {
            if (!it3.hasNext()) {
                next2 = null;
                break;
            }
            next2 = it3.next();
            strText3 = next2.text();
            Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
        } while (!StringsKt.contains(strText3, "Author Name:", z));
        Element element2 = next2;
        if (element2 == null || (strText2 = element2.text()) == null || (strReplace = StringsKt.replace(strText2, "Author Name:", "", z)) == null || (strText = StringsKt.trim((CharSequence) strReplace).toString()) == null) {
            Elements elementsSelect2 = document.select("span.byline, .author-name, .entry-meta a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
            Element element3 = (Element) CollectionsKt.firstOrNull((List) elementsSelect2);
            String strText6 = element3 != null ? element3.text() : null;
            str3 = strText6 != null ? strText6 : "Unknown";
        }
        Element elementSelectFirst4 = document.selectFirst(".entry-content img");
        if (elementSelectFirst4 == null || (strAttr = elementSelectFirst4.attr("src")) == null) {
            Element elementSelectFirst5 = document.selectFirst("div.post-content img");
            strAttr = elementSelectFirst5 != null ? elementSelectFirst5.attr("src") : null;
            if (strAttr == null) {
                Element elementSelectFirst6 = document.selectFirst("div.wp-block-image img");
                strAttr = elementSelectFirst6 != null ? elementSelectFirst6.attr("src") : null;
                if (strAttr == null) {
                    Element elementSelectFirst7 = document.selectFirst("img");
                    strAttr = elementSelectFirst7 != null ? elementSelectFirst7.attr("src") : null;
                }
            }
        }
        Elements elementsSelect3 = document.select("form[action*='Fetching_Resource.php']");
        Intrinsics.checkNotNull(elementsSelect3);
        ArrayList arrayList = new ArrayList();
        Iterator<Element> it4 = elementsSelect3.iterator();
        while (true) {
            if (!it4.hasNext()) {
                break;
            }
            Element next3 = it4.next();
            Element elementSelectFirst8 = next3.selectFirst("input[name='id']");
            String strAttr2 = elementSelectFirst8 != null ? elementSelectFirst8.attr("value") : null;
            if (strAttr2 == null) {
                it = it4;
            } else {
                Intrinsics.checkNotNull(strAttr2);
                it = it4;
                Element elementSelectFirst9 = next3.selectFirst("input[name='filename']");
                String strAttr3 = elementSelectFirst9 != null ? elementSelectFirst9.attr("value") : null;
                if (strAttr3 != null) {
                    Intrinsics.checkNotNull(strAttr3);
                    String str5 = StringsKt.endsWith(strAttr3, ".pdf", true) ? "PDF" : "EPub";
                    String strAttr4 = next3.attr("action");
                    Map mapMapOf = MapsKt.mapOf(TuplesKt.to("id", strAttr2), TuplesKt.to("filename", strAttr3));
                    Intrinsics.checkNotNull(strAttr4);
                    downloadLink2 = new DownloadLink(strAttr4, str5, null, null, mapMapOf, null, 0L, AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR, null);
                }
                if (downloadLink2 != null) {
                    arrayList.add(downloadLink2);
                }
                it4 = it;
            }
            downloadLink2 = null;
            if (downloadLink2 != null) {
                arrayList.add(downloadLink2);
            }
            it4 = it;
        }
        ArrayList arrayList2 = arrayList;
        Elements elementsSelect4 = document.select("a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
        ArrayList arrayList3 = new ArrayList();
        Iterator<Element> it5 = elementsSelect4.iterator();
        while (it5.hasNext()) {
            String strAttr5 = it5.next().attr("href");
            if (strAttr5 == null) {
                downloadLink = null;
            } else {
                Intrinsics.checkNotNull(strAttr5);
                String str6 = (String) CollectionsKt.first(StringsKt.split$default((CharSequence) strAttr5, new String[]{"?"}, false, 0, 6, (Object) null));
                if (StringsKt.endsWith(str6, ".pdf", true) || StringsKt.endsWith(str6, ".epub", true)) {
                    downloadLink = new DownloadLink(strAttr5, StringsKt.endsWith(str6, ".pdf", true) ? "PDF" : "EPUB", null, null, MapsKt.emptyMap(), null, 0L, AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR, null);
                } else {
                    downloadLink = null;
                }
            }
            if (downloadLink != null) {
                arrayList3.add(downloadLink);
            }
        }
        ArrayList arrayList4 = arrayList3;
        if (!arrayList4.isEmpty()) {
            arrayList2 = arrayList4;
        }
        AnonymousClass2 anonymousClass2 = new AnonymousClass2(str3, strAttr, document, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewEpubResponse$default = MainAPIKt.newEpubResponse$default(oceanOfPDFProvider, strText, str2, arrayList2, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewEpubResponse$default == obj ? obj : objNewEpubResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.OceanOfPDFProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: OceanOfPDFProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/EpubResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.OceanOfPDFProvider$load$2", f = "OceanOfPDFProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<EpubResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ Document $document;
        final /* synthetic */ String $poster;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, Document document, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$author = str;
            this.$poster = str2;
            this.$document = document;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$author, this.$poster, this.$document, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(EpubResponse epubResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(epubResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            String strText;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            EpubResponse epubResponse = (EpubResponse) this.L$0;
            epubResponse.setAuthor(this.$author);
            epubResponse.setPosterUrl(this.$poster);
            Elements elementsSelect = this.$document.select(".entry-content p");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            Element element = (Element) CollectionsKt.firstOrNull((List) elementsSelect);
            if (element == null || (strText = element.text()) == null) {
                Elements elementsSelect2 = this.$document.select("div.post-content p");
                Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                Element element2 = (Element) CollectionsKt.firstOrNull((List) elementsSelect2);
                strText = element2 != null ? element2.text() : null;
            }
            epubResponse.setSynopsis(strText);
            return Unit.INSTANCE;
        }
    }
}
