package com.lagradost.quicknovel.providers;

import android.net.Uri;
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
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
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
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: KatReadingCafeProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0014\u0010\u001c\u001a\u0004\u0018\u00010\u000e2\b\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0002J\u001a\u0010\u001f\u001a\u0004\u0018\u00010\u000e2\u0006\u0010 \u001a\u00020\u001e2\u0006\u0010!\u001a\u00020\u001eH\u0002J\u0018\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010%J\u0018\u0010&\u001a\u0004\u0018\u00010\u000e2\u0006\u0010$\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010%J4\u0010'\u001a\u00020(2\u0006\u0010)\u001a\u00020\b2\b\u0010*\u001a\u0004\u0018\u00010\u000e2\b\u0010+\u001a\u0004\u0018\u00010\u000e2\b\u0010,\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u0010-J\u001c\u0010.\u001a\b\u0012\u0004\u0012\u00020/0\f2\u0006\u00100\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010%R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0014\u0010\u0014\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0013R&\u0010\u0016\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0010R\u0014\u0010\u001a\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0006¨\u00061"}, d2 = {"Lcom/lagradost/quicknovel/providers/KatReadingCafeProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "getOrderBys", "tags", "getTags", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "extractPosterUrl", "element", "Lorg/jsoup/nodes/Element;", "findCoverUrl", "card", "a", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class KatReadingCafeProvider extends MainAPI {
    private final String name = "Kat Reading Cafe";
    private final String mainUrl = "https://katreadingcafe.com";
    private final int iconId = R.drawable.icon_katreadingcafe;
    private final boolean hasMainPage = true;
    private final boolean usesCloudFlareKiller = true;
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Ongoing", "ongoing"), TuplesKt.to("Completed", "completed"), TuplesKt.to("Hiatus", "hiatus")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Popular", "popular"), TuplesKt.to("Latest", "latest"), TuplesKt.to("Updates", "update"), TuplesKt.to("Title", "title")});
    private final List<Pair<String, String>> tags = CollectionsKt.plus((Collection) CollectionsKt.listOf(TuplesKt.to("All", "")), (Iterable) CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Action", "action"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Isekai", "isekai"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Martial Arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School Life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Slice of Life", "slice-of-life"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("Tragedy", "tragedy")}));

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KatReadingCafeProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: KatReadingCafeProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KatReadingCafeProvider", f = "KatReadingCafeProvider.kt", i = {0, 0}, l = {212, 233}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return KatReadingCafeProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: KatReadingCafeProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KatReadingCafeProvider", f = "KatReadingCafeProvider.kt", i = {}, l = {243}, m = "loadHtml", n = {}, s = {})
    static final class C00821 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00821(Continuation<? super C00821> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return KatReadingCafeProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: KatReadingCafeProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KatReadingCafeProvider", f = "KatReadingCafeProvider.kt", i = {0, 0, 0, 0, 0, 0, 1, 1, 1, 1}, l = {152, 159}, m = "loadMainPage", n = {"this", "cleanTag", "cleanOrder", "primaryUrl", "parseCards", "page", "primaryUrl", "parseCards", "items", "fallbackUrl"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "L$0", "L$1", "L$2", "L$3"})
    static final class C00831 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C00831(Continuation<? super C00831> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return KatReadingCafeProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KatReadingCafeProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: KatReadingCafeProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KatReadingCafeProvider", f = "KatReadingCafeProvider.kt", i = {0}, l = {174}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00841 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00841(Continuation<? super C00841> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return KatReadingCafeProvider.this.search(null, this);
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
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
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

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    private final String extractPosterUrl(Element element) {
        List listSplit$default;
        String str;
        String string;
        List listSplit$default2;
        String str2;
        String string2;
        Element elementSelectFirst = element;
        if (elementSelectFirst == null) {
            return null;
        }
        if (!Intrinsics.areEqual(element.tagName(), "img") && (elementSelectFirst = elementSelectFirst.selectFirst("img")) == null) {
            return null;
        }
        String strAttr = elementSelectFirst.attr("data-src");
        Intrinsics.checkNotNull(strAttr);
        if (!(!StringsKt.isBlank(strAttr)) || StringsKt.startsWith$default(strAttr, "data:image", false, 2, (Object) null)) {
            strAttr = null;
        }
        if (strAttr == null) {
            strAttr = elementSelectFirst.attr("data-lazy-src");
            Intrinsics.checkNotNull(strAttr);
            if (!(!StringsKt.isBlank(strAttr)) || StringsKt.startsWith$default(strAttr, "data:image", false, 2, (Object) null)) {
                strAttr = null;
            }
            if (strAttr == null) {
                strAttr = elementSelectFirst.attr("data-cfsrc");
                Intrinsics.checkNotNull(strAttr);
                if (!(!StringsKt.isBlank(strAttr)) || StringsKt.startsWith$default(strAttr, "data:image", false, 2, (Object) null)) {
                    strAttr = null;
                }
                if (strAttr == null) {
                    String strAttr2 = elementSelectFirst.attr("srcset");
                    Intrinsics.checkNotNull(strAttr2);
                    if (!(!StringsKt.isBlank(strAttr2))) {
                        strAttr2 = null;
                    }
                    strAttr = (strAttr2 == null || (listSplit$default2 = StringsKt.split$default((CharSequence) strAttr2, new String[]{","}, false, 0, 6, (Object) null)) == null || (str2 = (String) CollectionsKt.firstOrNull(listSplit$default2)) == null || (string2 = StringsKt.trim((CharSequence) str2).toString()) == null) ? null : StringsKt.substringBefore$default(string2, Separators.DEFAULT_ROOT_VALUE_SEPARATOR, (String) null, 2, (Object) null);
                    if (strAttr == null) {
                        String strAttr3 = elementSelectFirst.attr("data-srcset");
                        Intrinsics.checkNotNull(strAttr3);
                        if (!(!StringsKt.isBlank(strAttr3))) {
                            strAttr3 = null;
                        }
                        strAttr = (strAttr3 == null || (listSplit$default = StringsKt.split$default((CharSequence) strAttr3, new String[]{","}, false, 0, 6, (Object) null)) == null || (str = (String) CollectionsKt.firstOrNull(listSplit$default)) == null || (string = StringsKt.trim((CharSequence) str).toString()) == null) ? null : StringsKt.substringBefore$default(string, Separators.DEFAULT_ROOT_VALUE_SEPARATOR, (String) null, 2, (Object) null);
                        if (strAttr == null) {
                            strAttr = elementSelectFirst.attr("src");
                            Intrinsics.checkNotNull(strAttr);
                            if (!(!StringsKt.isBlank(strAttr)) || StringsKt.startsWith$default(strAttr, "data:image", false, 2, (Object) null)) {
                                strAttr = null;
                            }
                        }
                    }
                }
            }
        }
        if (strAttr == null || StringsKt.startsWith$default(strAttr, "data:image", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) strAttr, (CharSequence) "blank.gif", false, 2, (Object) null)) {
            String strAttr4 = elementSelectFirst.attr("src");
            Intrinsics.checkNotNull(strAttr4);
            if (!(true ^ StringsKt.isBlank(strAttr4)) || StringsKt.startsWith$default(strAttr4, "data:image", false, 2, (Object) null)) {
                strAttr4 = null;
            }
            if (strAttr4 == null) {
                strAttr4 = elementSelectFirst.attr("data-src");
            }
            String str3 = strAttr4;
            if (str3 != null && !StringsKt.isBlank(str3)) {
                Intrinsics.checkNotNull(strAttr4);
                if (!StringsKt.startsWith$default(strAttr4, "data:image", false, 2, (Object) null)) {
                    strAttr = strAttr4;
                }
            }
        }
        return MainAPIKt.fixUrlNull(this, strAttr);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String findCoverUrl(Element card, Element a) {
        Element elementParent;
        String strExtractPosterUrl = extractPosterUrl(card.selectFirst("img.ts-post-image, div.c-image-hover img, div.item-thumb img, .thumb img, .thumbook img, img"));
        if (strExtractPosterUrl != null) {
            return strExtractPosterUrl;
        }
        String strExtractPosterUrl2 = extractPosterUrl(a.selectFirst("img"));
        if (strExtractPosterUrl2 == null) {
            Element elementParent2 = a.parent();
            Element elementSelectFirst = null;
            strExtractPosterUrl2 = extractPosterUrl(elementParent2 != null ? elementParent2.selectFirst("img") : null);
            if (strExtractPosterUrl2 == null) {
                Element elementParent3 = a.parent();
                if (elementParent3 != null && (elementParent = elementParent3.parent()) != null) {
                    elementSelectFirst = elementParent.selectFirst("img");
                }
                String strExtractPosterUrl3 = extractPosterUrl(elementSelectFirst);
                return strExtractPosterUrl3 == null ? extractPosterUrl(card) : strExtractPosterUrl3;
            }
        }
        return strExtractPosterUrl2;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    /* JADX WARN: Code duplicated, block: B:86:0x02aa  */
    /* JADX WARN: Code duplicated, block: B:88:0x02bb  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00831 c00831;
        String string;
        KatReadingCafeProvider katReadingCafeProvider;
        String str4;
        Function1<Document, List<? extends SearchResponse>> function1;
        String str5;
        StringBuilder sb;
        StringBuilder sbAppend;
        List<? extends SearchResponse> listInvoke;
        String str6;
        Document document;
        String str7;
        List<? extends SearchResponse> list;
        Document document2;
        List<? extends SearchResponse> listInvoke2;
        int i2 = i;
        String str8 = str;
        String str9 = str3;
        if (continuation instanceof C00831) {
            c00831 = (C00831) continuation;
            if ((c00831.label & Integer.MIN_VALUE) != 0) {
                c00831.label -= Integer.MIN_VALUE;
            } else {
                c00831 = new C00831(continuation);
            }
        } else {
            c00831 = new C00831(continuation);
        }
        Object obj = c00831.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c00831.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj);
            String str10 = str9;
            if (str10 == null || StringsKt.isBlank(str10) || Intrinsics.areEqual(str9, "All")) {
                str9 = "";
            }
            String str11 = str8;
            if (str11 == null || StringsKt.isBlank(str11) || Intrinsics.areEqual(str8, "All")) {
                str8 = "";
            }
            String str12 = str2;
            String str13 = (str12 == null || StringsKt.isBlank(str12)) ? "popular" : str2;
            if (str9.length() > 0) {
                String mainUrl = getMainUrl();
                if (i2 <= 1) {
                    sb = new StringBuilder();
                    sbAppend = sb.append(mainUrl).append("/genre/").append(str9);
                } else {
                    sb = new StringBuilder();
                    sbAppend = sb.append(mainUrl).append("/genre/").append(str9).append("/page/").append(i2);
                }
                string = sbAppend.append("/").toString();
            } else if (str8.length() > 0) {
                if (i2 <= 1) {
                    string = getMainUrl() + "/series/?status=" + str8 + "&order=" + str13;
                } else {
                    string = getMainUrl() + "/series/page/" + i2 + "/?status=" + str8 + "&order=" + str13;
                }
            } else if (i2 <= 1) {
                string = getMainUrl() + "/series/";
            } else {
                string = getMainUrl() + "/series/page/" + i2 + "/";
            }
            Function1<Document, List<? extends SearchResponse>> function2 = new Function1<Document, List<? extends SearchResponse>>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$parseCards$1
                {
                    super(1);
                }

                /* JADX WARN: Code duplicated, block: B:100:0x00fb A[SYNTHETIC] */
                /* JADX WARN: Code duplicated, block: B:104:0x01f1 A[SYNTHETIC] */
                /* JADX WARN: Code duplicated, block: B:21:0x0085  */
                /* JADX WARN: Code duplicated, block: B:24:0x009a  */
                /* JADX WARN: Code duplicated, block: B:26:0x009d  */
                /* JADX WARN: Code duplicated, block: B:31:0x00bf  */
                /* JADX WARN: Code duplicated, block: B:33:0x00c2  */
                /* JADX WARN: Code duplicated, block: B:35:0x00ca  */
                /* JADX WARN: Code duplicated, block: B:36:0x00cf  */
                /* JADX WARN: Code duplicated, block: B:39:0x00d3 A[PHI: r5
                  0x00d3: PHI (r5v11 java.lang.String) = (r5v10 java.lang.String), (r5v18 java.lang.String), (r5v22 java.lang.String) binds: [B:25:0x009b, B:32:0x00c0, B:37:0x00d0] A[DONT_GENERATE, DONT_INLINE]] */
                /* JADX WARN: Code duplicated, block: B:82:0x01be A[PHI: r11
                  0x01be: PHI (r11v4 java.lang.String) = (r11v3 java.lang.String), (r11v14 java.lang.String) binds: [B:65:0x017a, B:70:0x018a] A[DONT_GENERATE, DONT_INLINE]] */
                /* JADX WARN: Code duplicated, block: B:85:0x01c7  */
                /* JADX WARN: Code duplicated, block: B:99:0x00fb A[SYNTHETIC] */
                @Override // kotlin.jvm.functions.Function1
                public final List<SearchResponse> invoke(Document doc) {
                    Element elementParent;
                    Iterator<Element> it;
                    String str14;
                    String strAttr;
                    Element elementSelectFirst;
                    Intrinsics.checkNotNullParameter(doc, "doc");
                    Elements elementsSelect = doc.select("div.listupd div.bs, div.bsx, div.bs, div.page-item-detail, div.c-tabs-item__content, div.row.c-tabs-item__content, div.post-item, article");
                    ArrayList arrayList = new ArrayList();
                    Intrinsics.checkNotNull(elementsSelect);
                    int i4 = 2;
                    String str15 = null;
                    if (!elementsSelect.isEmpty()) {
                        KatReadingCafeProvider katReadingCafeProvider2 = this.this$0;
                        Iterator<Element> it2 = elementsSelect.iterator();
                        while (it2.hasNext()) {
                            Element next = it2.next();
                            Element elementSelectFirst2 = next.selectFirst("h3.h4 > a, h3 > a, .post-title > a, .tt > a, a[title], a");
                            if (elementSelectFirst2 == null) {
                                it = it2;
                            } else {
                                Intrinsics.checkNotNull(elementSelectFirst2);
                                String strAttr2 = elementSelectFirst2.attr("href");
                                Intrinsics.checkNotNull(strAttr2);
                                String str16 = strAttr2;
                                if (!StringsKt.isBlank(str16)) {
                                    it = it2;
                                    if (!StringsKt.contains$default((CharSequence) str16, (CharSequence) "/genre/", false, i4, (Object) null) && !StringsKt.contains$default((CharSequence) str16, (CharSequence) "/page/", false, i4, (Object) null)) {
                                        str14 = strAttr2;
                                    }
                                    if (str14 == null) {
                                        strAttr = elementSelectFirst2.attr("title");
                                        Intrinsics.checkNotNull(strAttr);
                                        if (!(!StringsKt.isBlank(strAttr))) {
                                            strAttr = null;
                                        }
                                        if (strAttr == null) {
                                            String strText = elementSelectFirst2.text();
                                            Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                                            strAttr = StringsKt.trim((CharSequence) strText).toString();
                                            if (strAttr.length() > 0 || strAttr.length() <= 1) {
                                                strAttr = null;
                                            }
                                            if (strAttr != null) {
                                                elementSelectFirst = next.selectFirst(".tt, .title, h2, h3");
                                                if (elementSelectFirst != null) {
                                                    strAttr = elementSelectFirst.text();
                                                } else {
                                                    strAttr = null;
                                                }
                                                if (strAttr == null) {
                                                    String str17 = strAttr;
                                                    Intrinsics.checkNotNull(next);
                                                    final String strFindCoverUrl = katReadingCafeProvider2.findCoverUrl(next, elementSelectFirst2);
                                                    KatReadingCafeProvider katReadingCafeProvider3 = katReadingCafeProvider2;
                                                    arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider3, str17, MainAPIKt.fixUrl(katReadingCafeProvider3, str14), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$parseCards$1$1$1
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
                                                            newSearchResponse.setPosterUrl(strFindCoverUrl);
                                                        }
                                                    }, 4, null));
                                                }
                                            } else {
                                                String str18 = strAttr;
                                                Intrinsics.checkNotNull(next);
                                                final String strFindCoverUrl2 = katReadingCafeProvider2.findCoverUrl(next, elementSelectFirst2);
                                                KatReadingCafeProvider katReadingCafeProvider4 = katReadingCafeProvider2;
                                                arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider4, str18, MainAPIKt.fixUrl(katReadingCafeProvider4, str14), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$parseCards$1$1$1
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
                                                        newSearchResponse.setPosterUrl(strFindCoverUrl2);
                                                    }
                                                }, 4, null));
                                            }
                                        } else {
                                            String str19 = strAttr;
                                            Intrinsics.checkNotNull(next);
                                            final String strFindCoverUrl3 = katReadingCafeProvider2.findCoverUrl(next, elementSelectFirst2);
                                            KatReadingCafeProvider katReadingCafeProvider5 = katReadingCafeProvider2;
                                            arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider5, str19, MainAPIKt.fixUrl(katReadingCafeProvider5, str14), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$parseCards$1$1$1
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
                                                    newSearchResponse.setPosterUrl(strFindCoverUrl3);
                                                }
                                            }, 4, null));
                                        }
                                    }
                                } else {
                                    it = it2;
                                }
                                str14 = null;
                                if (str14 == null) {
                                    strAttr = elementSelectFirst2.attr("title");
                                    Intrinsics.checkNotNull(strAttr);
                                    if (!(!StringsKt.isBlank(strAttr))) {
                                        strAttr = null;
                                    }
                                    if (strAttr == null) {
                                        String strText2 = elementSelectFirst2.text();
                                        Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                                        strAttr = StringsKt.trim((CharSequence) strText2).toString();
                                        if (strAttr.length() > 0) {
                                            strAttr = null;
                                        } else {
                                            strAttr = null;
                                        }
                                        if (strAttr != null) {
                                            elementSelectFirst = next.selectFirst(".tt, .title, h2, h3");
                                            if (elementSelectFirst != null) {
                                                strAttr = elementSelectFirst.text();
                                            } else {
                                                strAttr = null;
                                            }
                                            if (strAttr == null) {
                                                String str110 = strAttr;
                                                Intrinsics.checkNotNull(next);
                                                final String strFindCoverUrl4 = katReadingCafeProvider2.findCoverUrl(next, elementSelectFirst2);
                                                KatReadingCafeProvider katReadingCafeProvider6 = katReadingCafeProvider2;
                                                arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider6, str110, MainAPIKt.fixUrl(katReadingCafeProvider6, str14), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$parseCards$1$1$1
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
                                                        newSearchResponse.setPosterUrl(strFindCoverUrl4);
                                                    }
                                                }, 4, null));
                                            }
                                        } else {
                                            String str111 = strAttr;
                                            Intrinsics.checkNotNull(next);
                                            final String strFindCoverUrl5 = katReadingCafeProvider2.findCoverUrl(next, elementSelectFirst2);
                                            KatReadingCafeProvider katReadingCafeProvider7 = katReadingCafeProvider2;
                                            arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider7, str111, MainAPIKt.fixUrl(katReadingCafeProvider7, str14), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$parseCards$1$1$1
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
                                                    newSearchResponse.setPosterUrl(strFindCoverUrl5);
                                                }
                                            }, 4, null));
                                        }
                                    } else {
                                        String str112 = strAttr;
                                        Intrinsics.checkNotNull(next);
                                        final String strFindCoverUrl6 = katReadingCafeProvider2.findCoverUrl(next, elementSelectFirst2);
                                        KatReadingCafeProvider katReadingCafeProvider8 = katReadingCafeProvider2;
                                        arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider8, str112, MainAPIKt.fixUrl(katReadingCafeProvider8, str14), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$parseCards$1$1$1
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
                                                newSearchResponse.setPosterUrl(strFindCoverUrl6);
                                            }
                                        }, 4, null));
                                    }
                                }
                            }
                            it2 = it;
                            i4 = 2;
                        }
                    }
                    if (arrayList.isEmpty()) {
                        Elements elementsSelect2 = doc.select("a[href*='/series/'], a[href*='/novel/'], a[href*='/manga/']");
                        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                        KatReadingCafeProvider katReadingCafeProvider9 = this.this$0;
                        for (Element element : elementsSelect2) {
                            String strAttr3 = element.attr("href");
                            Intrinsics.checkNotNull(strAttr3);
                            String str20 = strAttr3;
                            if (!(!StringsKt.isBlank(str20)) || StringsKt.contains$default((CharSequence) str20, (CharSequence) "/genre/", false, 2, (Object) str15) || StringsKt.contains$default((CharSequence) str20, (CharSequence) "/category/", false, 2, (Object) str15) || StringsKt.contains$default((CharSequence) str20, (CharSequence) "/page/", false, 2, (Object) str15) || StringsKt.endsWith$default(strAttr3, "/series/", false, 2, (Object) str15)) {
                                strAttr3 = str15;
                            }
                            if (strAttr3 != null) {
                                String strAttr4 = element.attr("title");
                                Intrinsics.checkNotNull(strAttr4);
                                if (!(!StringsKt.isBlank(strAttr4))) {
                                    strAttr4 = str15;
                                }
                                if (strAttr4 == null) {
                                    Element elementSelectFirst3 = element.selectFirst(".title, h2, h3, h4, .tt");
                                    strAttr4 = elementSelectFirst3 != null ? elementSelectFirst3.text() : str15;
                                    if (strAttr4 == null) {
                                        String strText3 = element.text();
                                        Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
                                        strAttr4 = StringsKt.trim((CharSequence) strText3).toString();
                                        String str21 = strAttr4;
                                        if (str21.length() > 0 && strAttr4.length() > 2) {
                                            if (StringsKt.contains((CharSequence) str21, (CharSequence) "Read", true)) {
                                            }
                                            if (strAttr4 == null) {
                                            }
                                        }
                                        strAttr4 = null;
                                        if (strAttr4 == null) {
                                        }
                                    }
                                    String str22 = strAttr4;
                                    elementParent = element.parent();
                                    if (elementParent == null) {
                                        elementParent = element;
                                    }
                                    Intrinsics.checkNotNull(elementParent);
                                    Intrinsics.checkNotNull(element);
                                    final String strFindCoverUrl7 = katReadingCafeProvider9.findCoverUrl(elementParent, element);
                                    KatReadingCafeProvider katReadingCafeProvider10 = katReadingCafeProvider9;
                                    arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider10, str22, MainAPIKt.fixUrl(katReadingCafeProvider10, strAttr3), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$parseCards$1$2$1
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
                                            newSearchResponse.setPosterUrl(strFindCoverUrl7);
                                        }
                                    }, 4, null));
                                } else {
                                    String str23 = strAttr4;
                                    elementParent = element.parent();
                                    if (elementParent == null) {
                                        elementParent = element;
                                    }
                                    Intrinsics.checkNotNull(elementParent);
                                    Intrinsics.checkNotNull(element);
                                    final String strFindCoverUrl8 = katReadingCafeProvider9.findCoverUrl(elementParent, element);
                                    KatReadingCafeProvider katReadingCafeProvider11 = katReadingCafeProvider9;
                                    arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider11, str23, MainAPIKt.fixUrl(katReadingCafeProvider11, strAttr3), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$loadMainPage$parseCards$1$2$1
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
                                            newSearchResponse.setPosterUrl(strFindCoverUrl8);
                                        }
                                    }, 4, null));
                                }
                            }
                            str15 = null;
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
            };
            Requests app = MainActivity.INSTANCE.getApp();
            c00831.L$0 = this;
            c00831.L$1 = str9;
            c00831.L$2 = str13;
            c00831.L$3 = string;
            c00831.L$4 = function2;
            c00831.I$0 = i2;
            c00831.label = 1;
            Object obj2 = Requests.get$default(app, string, null, null, null, null, false, 0, null, 0L, null, false, null, c00831, 4094, null);
            coroutine_suspended = coroutine_suspended;
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            katReadingCafeProvider = this;
            str4 = str9;
            function1 = function2;
            str5 = str13;
            obj = obj2;
        } else {
            if (i3 != 1) {
                if (i3 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str6 = (String) c00831.L$3;
                list = (List) c00831.L$2;
                function1 = (Function1) c00831.L$1;
                str7 = (String) c00831.L$0;
                try {
                    ResultKt.throwOnFailure(obj);
                    document = null;
                    try {
                        document2 = ((NiceResponse) obj).getDocument();
                        listInvoke = list;
                        string = str7;
                    } catch (Exception unused) {
                        listInvoke = list;
                        string = str7;
                        document2 = document;
                    }
                } catch (Exception unused2) {
                    document = null;
                    listInvoke = list;
                    string = str7;
                    document2 = document;
                    if (document2 != null) {
                        listInvoke2 = function1.invoke(document2);
                        if (!listInvoke2.isEmpty()) {
                            return new HeadMainPageResponse(str6, listInvoke2);
                        }
                    }
                    return new HeadMainPageResponse(string, listInvoke);
                }
                if (document2 != null) {
                    listInvoke2 = function1.invoke(document2);
                    if (!listInvoke2.isEmpty()) {
                        return new HeadMainPageResponse(str6, listInvoke2);
                    }
                }
                return new HeadMainPageResponse(string, listInvoke);
            }
            i2 = c00831.I$0;
            Function1<Document, List<? extends SearchResponse>> function3 = (Function1) c00831.L$4;
            String str14 = (String) c00831.L$3;
            str5 = (String) c00831.L$2;
            str4 = (String) c00831.L$1;
            katReadingCafeProvider = (KatReadingCafeProvider) c00831.L$0;
            ResultKt.throwOnFailure(obj);
            function1 = function3;
            string = str14;
        }
        listInvoke = function1.invoke(((NiceResponse) obj).getDocument());
        if (listInvoke.isEmpty() && str4.length() == 0) {
            if (i2 <= 1) {
                str6 = katReadingCafeProvider.getMainUrl() + "/?s=&post_type=wp-manga&m_orderby=" + str5;
            } else {
                str6 = katReadingCafeProvider.getMainUrl() + "/page/" + i2 + "/?s=&post_type=wp-manga&m_orderby=" + str5;
            }
            try {
                Requests app2 = MainActivity.INSTANCE.getApp();
                c00831.L$0 = string;
                c00831.L$1 = function1;
                c00831.L$2 = listInvoke;
                c00831.L$3 = str6;
                try {
                    c00831.L$4 = null;
                    c00831.label = 2;
                    document = null;
                    Object obj3 = coroutine_suspended;
                    try {
                        Object obj4 = Requests.get$default(app2, str6, null, null, null, null, false, 0, null, 0L, null, false, null, c00831, 4094, null);
                        if (obj4 == obj3) {
                            return obj3;
                        }
                        str7 = string;
                        list = listInvoke;
                        obj = obj4;
                        document2 = ((NiceResponse) obj).getDocument();
                        listInvoke = list;
                        string = str7;
                        if (document2 != null) {
                            listInvoke2 = function1.invoke(document2);
                            if (!listInvoke2.isEmpty()) {
                                return new HeadMainPageResponse(str6, listInvoke2);
                            }
                        }
                    } catch (Exception unused3) {
                        str7 = string;
                        list = listInvoke;
                        listInvoke = list;
                        string = str7;
                        document2 = document;
                        if (document2 != null) {
                            listInvoke2 = function1.invoke(document2);
                            if (!listInvoke2.isEmpty()) {
                                return new HeadMainPageResponse(str6, listInvoke2);
                            }
                        }
                        return new HeadMainPageResponse(string, listInvoke);
                    }
                } catch (Exception unused4) {
                    document = null;
                }
            } catch (Exception unused5) {
                document = null;
            }
        }
        return new HeadMainPageResponse(string, listInvoke);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00841 c00841;
        KatReadingCafeProvider katReadingCafeProvider;
        String str2;
        if (continuation instanceof C00841) {
            c00841 = (C00841) continuation;
            if ((c00841.label & Integer.MIN_VALUE) != 0) {
                c00841.label -= Integer.MIN_VALUE;
            } else {
                c00841 = new C00841(continuation);
            }
        } else {
            c00841 = new C00841(continuation);
        }
        Object obj = c00841.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00841.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String strEncode = Uri.encode(StringsKt.trim((CharSequence) str).toString());
            Intrinsics.checkNotNullExpressionValue(strEncode, "encode(...)");
            String str3 = getMainUrl() + "/?s=" + StringsKt.replace$default(strEncode, "%20", "+", false, 4, (Object) null);
            Requests app = MainActivity.INSTANCE.getApp();
            c00841.L$0 = this;
            c00841.label = 1;
            obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c00841, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            katReadingCafeProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            katReadingCafeProvider = (KatReadingCafeProvider) c00841.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = ((NiceResponse) obj).getDocument();
        ArrayList arrayList = new ArrayList();
        Elements elementsSelect = document.select("div.c-tabs-item__content, div.row.c-tabs-item__content, div.page-item-detail, div.listupd div.bs, div.bsx, div.bs, div.post-item, article");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Iterator<Element> it = elementsSelect.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Element next = it.next();
            Element elementSelectFirst = next.selectFirst("h3.h4 > a, h3 > a, .post-title > a, .tt > a, a[title], a");
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr = elementSelectFirst.attr("href");
                Intrinsics.checkNotNull(strAttr);
                if (!(!StringsKt.isBlank(strAttr))) {
                    strAttr = null;
                }
                if (strAttr != null) {
                    String strAttr2 = elementSelectFirst.attr("title");
                    Intrinsics.checkNotNull(strAttr2);
                    if (!(!StringsKt.isBlank(strAttr2))) {
                        strAttr2 = null;
                    }
                    if (strAttr2 == null) {
                        String strText = elementSelectFirst.text();
                        Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                        String string = StringsKt.trim((CharSequence) strText).toString();
                        strAttr2 = string.length() > 0 ? string : null;
                        if (strAttr2 == null) {
                            Element elementSelectFirst2 = next.selectFirst(".tt, .title, h2, h3");
                            String strText2 = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                            if (strText2 != null) {
                                str2 = strText2;
                                Intrinsics.checkNotNull(next);
                                final String strFindCoverUrl = katReadingCafeProvider.findCoverUrl(next, elementSelectFirst);
                                KatReadingCafeProvider katReadingCafeProvider2 = katReadingCafeProvider;
                                arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider2, str2, MainAPIKt.fixUrl(katReadingCafeProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$search$2$1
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
                                        newSearchResponse.setPosterUrl(strFindCoverUrl);
                                    }
                                }, 4, null));
                            }
                        }
                    }
                    str2 = strAttr2;
                    Intrinsics.checkNotNull(next);
                    final String strFindCoverUrl2 = katReadingCafeProvider.findCoverUrl(next, elementSelectFirst);
                    KatReadingCafeProvider katReadingCafeProvider3 = katReadingCafeProvider;
                    arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider3, str2, MainAPIKt.fixUrl(katReadingCafeProvider3, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$search$2$1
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
                            newSearchResponse.setPosterUrl(strFindCoverUrl2);
                        }
                    }, 4, null));
                }
            }
        }
        if (arrayList.isEmpty()) {
            Elements elementsSelect2 = document.select("a[href*='/series/'], a[href*='/novel/'], a[href*='/manga/']");
            Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
            for (Element element : elementsSelect2) {
                String strAttr3 = element.attr("href");
                Intrinsics.checkNotNull(strAttr3);
                String str4 = strAttr3;
                if (!(!StringsKt.isBlank(str4)) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "/genre/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "/page/", false, 2, (Object) null)) {
                    strAttr3 = null;
                }
                if (strAttr3 != null) {
                    String strAttr4 = element.attr("title");
                    Intrinsics.checkNotNull(strAttr4);
                    if (!(!StringsKt.isBlank(strAttr4))) {
                        strAttr4 = null;
                    }
                    if (strAttr4 == null) {
                        String strText3 = element.text();
                        Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
                        strAttr4 = StringsKt.trim((CharSequence) strText3).toString();
                        if (strAttr4.length() <= 0 || strAttr4.length() <= 2) {
                            strAttr4 = null;
                        }
                        if (strAttr4 == null) {
                        }
                    }
                    String str5 = strAttr4;
                    Element elementParent = element.parent();
                    if (elementParent == null) {
                        elementParent = element;
                    }
                    Intrinsics.checkNotNull(elementParent);
                    Intrinsics.checkNotNull(element);
                    final String strFindCoverUrl3 = katReadingCafeProvider.findCoverUrl(elementParent, element);
                    KatReadingCafeProvider katReadingCafeProvider4 = katReadingCafeProvider;
                    arrayList.add(MainAPIKt.newSearchResponse$default(katReadingCafeProvider4, str5, MainAPIKt.fixUrl(katReadingCafeProvider4, strAttr3), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KatReadingCafeProvider$search$3$1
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
                            newSearchResponse.setPosterUrl(strFindCoverUrl3);
                        }
                    }, 4, null));
                }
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

    /* JADX WARN: Code duplicated, block: B:54:0x012a  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        KatReadingCafeProvider katReadingCafeProvider;
        String str2;
        String strAttr;
        int i;
        String string;
        String str3;
        String strText;
        ChapterData chapterDataNewChapterData$default;
        String strText2;
        String strText3;
        String strReplace$default;
        String strText4;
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
        Object objNewStreamResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = anonymousClass1.label;
        if (i2 != 0) {
            if (i2 == 1) {
                String str4 = (String) anonymousClass1.L$1;
                katReadingCafeProvider = (KatReadingCafeProvider) anonymousClass1.L$0;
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
        katReadingCafeProvider = this;
        str2 = str;
        objNewStreamResponse$default = obj2;
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst = document.selectFirst("h1.entry-title, h1.post-title, h1");
        if (elementSelectFirst == null || (strText5 = elementSelectFirst.text()) == null) {
            Element elementSelectFirst2 = document.selectFirst("meta[property=og:title]");
            if (elementSelectFirst2 != null && (strAttr = elementSelectFirst2.attr("content")) != null) {
                i = 2;
                String strSubstringBefore$default = StringsKt.substringBefore$default(strAttr, " - ", (String) null, 2, (Object) null);
                if (strSubstringBefore$default != null) {
                    string = StringsKt.trim((CharSequence) strSubstringBefore$default).toString();
                }
            }
            return null;
        }
        string = strText5;
        i = 2;
        Element elementSelectFirst3 = document.selectFirst("[itemprop=description], .entry-content, .summary__content, .description-summary");
        String string2 = (elementSelectFirst3 == null || (strText4 = elementSelectFirst3.text()) == null) ? null : StringsKt.trim((CharSequence) strText4).toString();
        Elements elementsSelect = document.select(".spe span:contains(Author), .serl:contains(Author), .author-content a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Element element = (Element) CollectionsKt.firstOrNull((List) elementsSelect);
        if (element != null) {
            Element elementNextElementSibling = element.nextElementSibling();
            if (elementNextElementSibling == null || (strText2 = elementNextElementSibling.text()) == null) {
                Element elementParent = element.parent();
                if (elementParent == null || (strText3 = elementParent.text()) == null) {
                    strText2 = element.text();
                } else {
                    Intrinsics.checkNotNull(strText3);
                    String strSubstringAfter$default = StringsKt.substringAfter$default(strText3, "Author", (String) null, i, (Object) null);
                    if (strSubstringAfter$default == null || (strReplace$default = StringsKt.replace$default(strSubstringAfter$default, ":", "", false, 4, (Object) null)) == null) {
                        strText2 = element.text();
                    } else {
                        strText2 = StringsKt.trim((CharSequence) strReplace$default).toString();
                    }
                }
            }
            str3 = strText2;
        } else {
            str3 = null;
        }
        Document document2 = document;
        String strFindCoverUrl = katReadingCafeProvider.findCoverUrl(document2, document2);
        Elements elementsSelect2 = document.select("div.eplister ul li a, #chapterlist ul li a, ul.clist li a, li.wp-manga-chapter a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element2 : elementsSelect2) {
            String strAttr2 = element2.attr("href");
            if (strAttr2 == null) {
                chapterDataNewChapterData$default = null;
            } else {
                Intrinsics.checkNotNull(strAttr2);
                Element elementSelectFirst4 = element2.selectFirst(".chapternum, .chap-title");
                if (elementSelectFirst4 == null || (strText = elementSelectFirst4.text()) == null) {
                    strText = element2.text();
                }
                KatReadingCafeProvider katReadingCafeProvider2 = katReadingCafeProvider;
                Intrinsics.checkNotNull(strText);
                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(katReadingCafeProvider2, StringsKt.trim((CharSequence) strText).toString(), MainAPIKt.fixUrl(katReadingCafeProvider2, strAttr2), false, null, 12, null);
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        List listReversed = CollectionsKt.reversed(arrayList);
        Elements elementsSelect3 = document.select(".genxed a, .sertogenre a, .sztag a, .genres-content a, a[rel=tag]");
        Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
        Elements elements = elementsSelect3;
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
        Iterator<Element> it = elements.iterator();
        while (it.hasNext()) {
            String strText6 = it.next().text();
            Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
            arrayList2.add(StringsKt.trim((CharSequence) strText6).toString());
        }
        AnonymousClass2 anonymousClass2 = new AnonymousClass2(strFindCoverUrl, string2, str3, arrayList2, document.select(".sertostat, .spe, .serl, .post-status").text(), null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(katReadingCafeProvider, string, str2, listReversed, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KatReadingCafeProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: KatReadingCafeProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KatReadingCafeProvider$load$2", f = "KatReadingCafeProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $cover;
        final /* synthetic */ String $statusText;
        final /* synthetic */ String $synopsis;
        final /* synthetic */ List<String> $tagsList;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, String str3, List<String> list, String str4, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$synopsis = str2;
            this.$author = str3;
            this.$tagsList = list;
            this.$statusText = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$cover, this.$synopsis, this.$author, this.$tagsList, this.$statusText, continuation);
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
            streamResponse.setSynopsis(this.$synopsis);
            streamResponse.setAuthor(this.$author);
            streamResponse.setTags(this.$tagsList);
            MainAPIKt.setStatus(streamResponse, this.$statusText);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00821 c00821;
        if (continuation instanceof C00821) {
            c00821 = (C00821) continuation;
            if ((c00821.label & Integer.MIN_VALUE) != 0) {
                c00821.label -= Integer.MIN_VALUE;
            } else {
                c00821 = new C00821(continuation);
            }
        } else {
            c00821 = new C00821(continuation);
        }
        Object obj = c00821.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00821.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00821.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00821, 4094, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div.epcontent, div.entry-content, div.text-left, div.reading-content");
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select("script, style, div.ad, .notice-text").remove();
        return elementSelectFirst.html();
    }
}
