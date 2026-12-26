package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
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

/* JADX INFO: compiled from: LightNovelTranslationsProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001dJ\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u001c\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001dJ4\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\b2\b\u0010\"\u001a\u0004\u0018\u00010\u000e2\b\u0010#\u001a\u0004\u0018\u00010\u000e2\b\u0010$\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u0010%J\u001c\u0010&\u001a\b\u0012\u0004\u0012\u00020'0\f2\u0006\u0010(\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001dR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0014\u0010\u0014\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0013R&\u0010\u0016\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0010¨\u0006)"}, d2 = {"Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "getOrderBys", "tags", "getTags", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class LightNovelTranslationsProvider extends MainAPI {
    private final String name = "Light Novel Translations";
    private final int iconId = R.drawable.icon_lightnoveltranslations;
    private final String mainUrl = "https://lightnovelstranslations.com";
    private final boolean hasMainPage = true;
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Most Liked", "most-liked"), TuplesKt.to("Most Recent", "most-recent")});
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "all"), TuplesKt.to("Ongoing", "ongoing"), TuplesKt.to("Completed", "completed")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.emptyList();

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: LightNovelTranslationsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider", f = "LightNovelTranslationsProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 1}, l = {75, 84, 112}, m = "load", n = {"this", "url", "this", "url", "document", "title", "author", "cover", "statusText"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LightNovelTranslationsProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LightNovelTranslationsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider", f = "LightNovelTranslationsProvider.kt", i = {}, l = {122}, m = "loadHtml", n = {}, s = {})
    static final class C00961 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00961(Continuation<? super C00961> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LightNovelTranslationsProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LightNovelTranslationsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider", f = "LightNovelTranslationsProvider.kt", i = {0, 0, 0, 0, 0, 0}, l = {57}, m = "loadMainPage", n = {"this", "mainCategory", "tag", "novels", "url", "i"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "I$0"})
    static final class C00971 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C00971(Continuation<? super C00971> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LightNovelTranslationsProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LightNovelTranslationsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider", f = "LightNovelTranslationsProvider.kt", i = {0}, l = {136}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00981 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00981(Continuation<? super C00981> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LightNovelTranslationsProvider.this.search(null, this);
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
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x00fc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:28:0x0129  */
    /* JADX WARN: Code duplicated, block: B:31:0x0139  */
    /* JADX WARN: Code duplicated, block: B:33:0x0144  */
    /* JADX WARN: Code duplicated, block: B:39:0x0181  */
    /* JADX WARN: Code duplicated, block: B:44:0x0174 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x0123 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x00fd -> B:25:0x0105). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.lagradost.quicknovel.MainAPI
    public java.lang.Object loadMainPage(int r29, java.lang.String r30, java.lang.String r31, java.lang.String r32, kotlin.coroutines.Continuation<? super com.lagradost.quicknovel.HeadMainPageResponse> r33) {
        /*
            Method dump skipped, instruction units count: 402
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.LightNovelTranslationsProvider.loadMainPage(int, java.lang.String, java.lang.String, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0214  */
    /* JADX WARN: Code duplicated, block: B:102:0x0218  */
    /* JADX WARN: Code duplicated, block: B:106:0x0238  */
    /* JADX WARN: Code duplicated, block: B:112:0x02a8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:113:0x02a9 A[PHI: r0
      0x02a9: PHI (r0v55 java.lang.Object) = (r0v43 java.lang.Object), (r0v1 java.lang.Object) binds: [B:111:0x02a6, B:13:0x0033] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:125:0x0247 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:127:0x0232 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:68:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:71:0x01af  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:85:0x01e4  */
    /* JADX WARN: Code duplicated, block: B:87:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:89:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:92:0x01f8  */
    /* JADX WARN: Code duplicated, block: B:95:0x0201  */
    /* JADX WARN: Code duplicated, block: B:97:0x0209 A[PHI: r5
      0x0209: PHI (r5v20 java.lang.String) = (r5v19 java.lang.String), (r5v21 java.lang.String) binds: [B:96:0x0207, B:93:0x01fe] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:98:0x020b  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        LightNovelTranslationsProvider lightNovelTranslationsProvider;
        String str2;
        Document document;
        String string;
        String str3;
        String strAttr;
        String string2;
        String str4;
        String str5;
        String str6;
        String str7;
        Document document2;
        LightNovelTranslationsProvider lightNovelTranslationsProvider2;
        Object obj;
        String str8;
        String str9;
        String str10;
        String str11;
        Document document3;
        LightNovelTranslationsProvider lightNovelTranslationsProvider3;
        String str12;
        Requests app;
        String strReplace$default;
        Object obj2;
        String strText;
        String strText2;
        String strText3;
        LightNovelTranslationsProvider lightNovelTranslationsProvider4;
        String str13;
        ArrayList arrayList;
        Iterator<Element> it;
        Element elementSelectFirst;
        int iHashCode;
        String str14;
        Element elementSelectFirst2;
        String string3;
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
        int i = anonymousClass1.label;
        String str15 = "";
        try {
            try {
                try {
                    if (i != 0) {
                        if (i == 1) {
                            str2 = (String) anonymousClass1.L$1;
                            LightNovelTranslationsProvider lightNovelTranslationsProvider5 = (LightNovelTranslationsProvider) anonymousClass1.L$0;
                            ResultKt.throwOnFailure(objNewStreamResponse$default);
                            lightNovelTranslationsProvider = lightNovelTranslationsProvider5;
                        } else if (i == 2) {
                            str8 = (String) anonymousClass1.L$6;
                            str9 = (String) anonymousClass1.L$5;
                            str11 = (String) anonymousClass1.L$4;
                            str10 = (String) anonymousClass1.L$3;
                            document3 = (Document) anonymousClass1.L$2;
                            str12 = (String) anonymousClass1.L$1;
                            lightNovelTranslationsProvider3 = (LightNovelTranslationsProvider) anonymousClass1.L$0;
                            try {
                                ResultKt.throwOnFailure(objNewStreamResponse$default);
                                obj = coroutine_suspended;
                                try {
                                    elementSelectFirst2 = ((NiceResponse) objNewStreamResponse$default).getDocument().selectFirst("div.novel_text p");
                                    if (elementSelectFirst2 != null || (strText4 = elementSelectFirst2.text()) == null) {
                                        string3 = null;
                                    } else {
                                        string3 = StringsKt.trim((CharSequence) strText4).toString();
                                    }
                                    if (string3 != null) {
                                        str15 = string3;
                                    }
                                } catch (Throwable th) {
                                    th = th;
                                    MainAPIKt.logError(th);
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                obj = coroutine_suspended;
                                MainAPIKt.logError(th);
                                String str16 = str10;
                                Document document4 = document3;
                                String str17 = str12;
                                lightNovelTranslationsProvider4 = lightNovelTranslationsProvider3;
                                String str18 = str15;
                                String str19 = str9;
                                if (str8 == null) {
                                    str13 = null;
                                } else {
                                    iHashCode = str8.hashCode();
                                    if (iHashCode != -2133693774) {
                                        if (iHashCode != 346087259) {
                                            if (iHashCode == 601036331) {
                                                str14 = "Completed";
                                                if (str8.equals("Completed")) {
                                                    str13 = str14;
                                                }
                                            }
                                            str13 = null;
                                        } else {
                                            str14 = "Ongoing";
                                            if (str8.equals("Ongoing")) {
                                                str13 = str14;
                                            } else {
                                                str13 = null;
                                            }
                                        }
                                    } else if (str8.equals("Hiatus")) {
                                        str13 = "On Hiatus";
                                    } else {
                                        str13 = null;
                                    }
                                }
                                arrayList = new ArrayList();
                                Elements elementsSelect = document4.select("li.chapter-item.unlock");
                                Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                                it = elementsSelect.iterator();
                                while (it.hasNext()) {
                                    elementSelectFirst = it.next().selectFirst("a");
                                    if (elementSelectFirst != null) {
                                        Intrinsics.checkNotNull(elementSelectFirst);
                                        String strText5 = elementSelectFirst.text();
                                        Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                                        String string4 = StringsKt.trim((CharSequence) strText5).toString();
                                        String strAttr2 = elementSelectFirst.attr("href");
                                        Intrinsics.checkNotNull(strAttr2);
                                        arrayList.add(MainAPIKt.newChapterData$default(lightNovelTranslationsProvider4, string4, strAttr2, false, null, 12, null));
                                    }
                                }
                                LightNovelTranslationsProvider lightNovelTranslationsProvider6 = lightNovelTranslationsProvider4;
                                String strFixUrl = MainAPIKt.fixUrl(lightNovelTranslationsProvider6, str17);
                                AnonymousClass3 anonymousClass3 = new AnonymousClass3(str11, lightNovelTranslationsProvider4, str19, str18, str13, null);
                                anonymousClass1.L$0 = null;
                                anonymousClass1.L$1 = null;
                                anonymousClass1.L$2 = null;
                                anonymousClass1.L$3 = null;
                                anonymousClass1.L$4 = null;
                                anonymousClass1.L$5 = null;
                                anonymousClass1.L$6 = null;
                                anonymousClass1.label = 3;
                                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lightNovelTranslationsProvider6, str16, strFixUrl, arrayList, false, anonymousClass3, anonymousClass1, 8, null);
                                if (objNewStreamResponse$default == obj) {
                                    return obj;
                                }
                                return objNewStreamResponse$default;
                            }
                            String str110 = str10;
                            Document document5 = document3;
                            String str111 = str12;
                            lightNovelTranslationsProvider4 = lightNovelTranslationsProvider3;
                            String str112 = str15;
                            String str113 = str9;
                            if (str8 == null) {
                                str13 = null;
                            } else {
                                iHashCode = str8.hashCode();
                                if (iHashCode != -2133693774) {
                                    if (iHashCode != 346087259) {
                                        if (iHashCode == 601036331) {
                                            str14 = "Completed";
                                            if (str8.equals("Completed")) {
                                                str13 = str14;
                                            }
                                        }
                                        str13 = null;
                                    } else {
                                        str14 = "Ongoing";
                                        if (str8.equals("Ongoing")) {
                                            str13 = str14;
                                        } else {
                                            str13 = null;
                                        }
                                    }
                                } else if (str8.equals("Hiatus")) {
                                    str13 = null;
                                } else {
                                    str13 = "On Hiatus";
                                }
                            }
                            arrayList = new ArrayList();
                            Elements elementsSelect2 = document5.select("li.chapter-item.unlock");
                            Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                            it = elementsSelect2.iterator();
                            while (it.hasNext()) {
                                elementSelectFirst = it.next().selectFirst("a");
                                if (elementSelectFirst != null) {
                                    Intrinsics.checkNotNull(elementSelectFirst);
                                    String strText6 = elementSelectFirst.text();
                                    Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
                                    String string5 = StringsKt.trim((CharSequence) strText6).toString();
                                    String strAttr3 = elementSelectFirst.attr("href");
                                    Intrinsics.checkNotNull(strAttr3);
                                    arrayList.add(MainAPIKt.newChapterData$default(lightNovelTranslationsProvider4, string5, strAttr3, false, null, 12, null));
                                }
                            }
                            LightNovelTranslationsProvider lightNovelTranslationsProvider7 = lightNovelTranslationsProvider4;
                            String strFixUrl2 = MainAPIKt.fixUrl(lightNovelTranslationsProvider7, str111);
                            AnonymousClass3 anonymousClass4 = new AnonymousClass3(str11, lightNovelTranslationsProvider4, str113, str112, str13, null);
                            anonymousClass1.L$0 = null;
                            anonymousClass1.L$1 = null;
                            anonymousClass1.L$2 = null;
                            anonymousClass1.L$3 = null;
                            anonymousClass1.L$4 = null;
                            anonymousClass1.L$5 = null;
                            anonymousClass1.L$6 = null;
                            anonymousClass1.label = 3;
                            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lightNovelTranslationsProvider7, str110, strFixUrl2, arrayList, false, anonymousClass4, anonymousClass1, 8, null);
                            if (objNewStreamResponse$default == obj) {
                                return obj;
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
                    Requests app2 = MainActivity.INSTANCE.getApp();
                    anonymousClass1.L$0 = this;
                    anonymousClass1.L$1 = str;
                    anonymousClass1.label = 1;
                    Object obj3 = Requests.get$default(app2, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                    if (obj3 == coroutine_suspended) {
                        coroutine_suspended = coroutine_suspended;
                        return coroutine_suspended;
                    }
                    coroutine_suspended = coroutine_suspended;
                    lightNovelTranslationsProvider = this;
                    str2 = str;
                    objNewStreamResponse$default = obj3;
                    objNewStreamResponse$default = Requests.get$default(app, strReplace$default, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                    obj = obj2;
                    if (objNewStreamResponse$default == obj) {
                        return obj;
                    }
                    str8 = str4;
                    str9 = str5;
                    str10 = str6;
                    str11 = str7;
                    document3 = document2;
                    lightNovelTranslationsProvider3 = lightNovelTranslationsProvider2;
                    str12 = str2;
                    elementSelectFirst2 = ((NiceResponse) objNewStreamResponse$default).getDocument().selectFirst("div.novel_text p");
                    if (elementSelectFirst2 != null) {
                        string3 = null;
                    } else {
                        string3 = null;
                    }
                    if (string3 != null) {
                        str15 = string3;
                    }
                    String str114 = str10;
                    Document document6 = document3;
                    String str115 = str12;
                    lightNovelTranslationsProvider4 = lightNovelTranslationsProvider3;
                    String str116 = str15;
                    String str117 = str9;
                    if (str8 == null) {
                        str13 = null;
                    } else {
                        iHashCode = str8.hashCode();
                        if (iHashCode != -2133693774) {
                            if (iHashCode != 346087259) {
                                if (iHashCode == 601036331) {
                                    str14 = "Completed";
                                    if (str8.equals("Completed")) {
                                        str13 = str14;
                                    }
                                }
                                str13 = null;
                            } else {
                                str14 = "Ongoing";
                                if (str8.equals("Ongoing")) {
                                    str13 = str14;
                                } else {
                                    str13 = null;
                                }
                            }
                        } else if (str8.equals("Hiatus")) {
                            str13 = null;
                        } else {
                            str13 = "On Hiatus";
                        }
                    }
                    arrayList = new ArrayList();
                    Elements elementsSelect3 = document6.select("li.chapter-item.unlock");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
                    it = elementsSelect3.iterator();
                    while (it.hasNext()) {
                        elementSelectFirst = it.next().selectFirst("a");
                        if (elementSelectFirst != null) {
                            Intrinsics.checkNotNull(elementSelectFirst);
                            String strText7 = elementSelectFirst.text();
                            Intrinsics.checkNotNullExpressionValue(strText7, "text(...)");
                            String string6 = StringsKt.trim((CharSequence) strText7).toString();
                            String strAttr4 = elementSelectFirst.attr("href");
                            Intrinsics.checkNotNull(strAttr4);
                            arrayList.add(MainAPIKt.newChapterData$default(lightNovelTranslationsProvider4, string6, strAttr4, false, null, 12, null));
                        }
                    }
                    LightNovelTranslationsProvider lightNovelTranslationsProvider8 = lightNovelTranslationsProvider4;
                    String strFixUrl3 = MainAPIKt.fixUrl(lightNovelTranslationsProvider8, str115);
                    AnonymousClass3 anonymousClass5 = new AnonymousClass3(str11, lightNovelTranslationsProvider4, str117, str116, str13, null);
                    anonymousClass1.L$0 = null;
                    anonymousClass1.L$1 = null;
                    anonymousClass1.L$2 = null;
                    anonymousClass1.L$3 = null;
                    anonymousClass1.L$4 = null;
                    anonymousClass1.L$5 = null;
                    anonymousClass1.L$6 = null;
                    anonymousClass1.label = 3;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lightNovelTranslationsProvider8, str114, strFixUrl3, arrayList, false, anonymousClass5, anonymousClass1, 8, null);
                    if (objNewStreamResponse$default == obj) {
                        return obj;
                    }
                    return objNewStreamResponse$default;
                } catch (Throwable th3) {
                    th = th3;
                    obj = obj2;
                    str8 = str4;
                    str9 = str5;
                    str10 = str6;
                    str11 = str7;
                    document3 = document2;
                    lightNovelTranslationsProvider3 = lightNovelTranslationsProvider2;
                    str12 = str2;
                    MainAPIKt.logError(th);
                    String str118 = str10;
                    Document document7 = document3;
                    String str119 = str12;
                    lightNovelTranslationsProvider4 = lightNovelTranslationsProvider3;
                    String str1110 = str15;
                    String str1111 = str9;
                    if (str8 == null) {
                        str13 = null;
                    } else {
                        iHashCode = str8.hashCode();
                        if (iHashCode != -2133693774) {
                            if (iHashCode != 346087259) {
                                if (iHashCode == 601036331) {
                                    str14 = "Completed";
                                    if (str8.equals("Completed")) {
                                        str13 = str14;
                                    }
                                }
                                str13 = null;
                            } else {
                                str14 = "Ongoing";
                                if (str8.equals("Ongoing")) {
                                    str13 = str14;
                                } else {
                                    str13 = null;
                                }
                            }
                        } else if (str8.equals("Hiatus")) {
                            str13 = null;
                        } else {
                            str13 = "On Hiatus";
                        }
                    }
                    arrayList = new ArrayList();
                    Elements elementsSelect4 = document7.select("li.chapter-item.unlock");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
                    it = elementsSelect4.iterator();
                    while (it.hasNext()) {
                        elementSelectFirst = it.next().selectFirst("a");
                        if (elementSelectFirst != null) {
                            Intrinsics.checkNotNull(elementSelectFirst);
                            String strText8 = elementSelectFirst.text();
                            Intrinsics.checkNotNullExpressionValue(strText8, "text(...)");
                            String string7 = StringsKt.trim((CharSequence) strText8).toString();
                            String strAttr5 = elementSelectFirst.attr("href");
                            Intrinsics.checkNotNull(strAttr5);
                            arrayList.add(MainAPIKt.newChapterData$default(lightNovelTranslationsProvider4, string7, strAttr5, false, null, 12, null));
                        }
                    }
                    LightNovelTranslationsProvider lightNovelTranslationsProvider9 = lightNovelTranslationsProvider4;
                    String strFixUrl4 = MainAPIKt.fixUrl(lightNovelTranslationsProvider9, str119);
                    AnonymousClass3 anonymousClass6 = new AnonymousClass3(str11, lightNovelTranslationsProvider4, str1111, str1110, str13, null);
                    anonymousClass1.L$0 = null;
                    anonymousClass1.L$1 = null;
                    anonymousClass1.L$2 = null;
                    anonymousClass1.L$3 = null;
                    anonymousClass1.L$4 = null;
                    anonymousClass1.L$5 = null;
                    anonymousClass1.L$6 = null;
                    anonymousClass1.label = 3;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lightNovelTranslationsProvider9, str118, strFixUrl4, arrayList, false, anonymousClass6, anonymousClass1, 8, null);
                    if (objNewStreamResponse$default == obj) {
                        return obj;
                    }
                    return objNewStreamResponse$default;
                }
                strReplace$default = StringsKt.replace$default(str2, "?tab=table_contents", "", false, 4, (Object) null);
                anonymousClass1.L$0 = lightNovelTranslationsProvider;
                anonymousClass1.L$1 = str2;
                anonymousClass1.L$2 = document;
                anonymousClass1.L$3 = string;
                anonymousClass1.L$4 = str3;
                anonymousClass1.L$5 = strAttr;
                anonymousClass1.L$6 = str4;
                anonymousClass1.label = 2;
                str5 = strAttr;
                str6 = string;
                str7 = str3;
                document2 = document;
                lightNovelTranslationsProvider2 = lightNovelTranslationsProvider;
                str2 = str2;
                obj2 = coroutine_suspended;
            } catch (Throwable th4) {
                th = th4;
                str5 = strAttr;
                str6 = string;
                str7 = str3;
                document2 = document;
                lightNovelTranslationsProvider2 = lightNovelTranslationsProvider;
                obj = coroutine_suspended;
                str8 = str4;
                str9 = str5;
                str10 = str6;
                str11 = str7;
                document3 = document2;
                lightNovelTranslationsProvider3 = lightNovelTranslationsProvider2;
                str12 = str2;
                MainAPIKt.logError(th);
                String str1112 = str10;
                Document document8 = document3;
                String str1113 = str12;
                lightNovelTranslationsProvider4 = lightNovelTranslationsProvider3;
                String str1114 = str15;
                String str1115 = str9;
                if (str8 == null) {
                    str13 = null;
                } else {
                    iHashCode = str8.hashCode();
                    if (iHashCode != -2133693774) {
                        if (iHashCode != 346087259) {
                            if (iHashCode == 601036331) {
                                str14 = "Completed";
                                if (str8.equals("Completed")) {
                                    str13 = str14;
                                }
                            }
                            str13 = null;
                        } else {
                            str14 = "Ongoing";
                            if (str8.equals("Ongoing")) {
                                str13 = str14;
                            } else {
                                str13 = null;
                            }
                        }
                    } else if (str8.equals("Hiatus")) {
                        str13 = null;
                    } else {
                        str13 = "On Hiatus";
                    }
                }
                arrayList = new ArrayList();
                Elements elementsSelect5 = document8.select("li.chapter-item.unlock");
                Intrinsics.checkNotNullExpressionValue(elementsSelect5, "select(...)");
                it = elementsSelect5.iterator();
                while (it.hasNext()) {
                    elementSelectFirst = it.next().selectFirst("a");
                    if (elementSelectFirst != null) {
                        Intrinsics.checkNotNull(elementSelectFirst);
                        String strText9 = elementSelectFirst.text();
                        Intrinsics.checkNotNullExpressionValue(strText9, "text(...)");
                        String string8 = StringsKt.trim((CharSequence) strText9).toString();
                        String strAttr6 = elementSelectFirst.attr("href");
                        Intrinsics.checkNotNull(strAttr6);
                        arrayList.add(MainAPIKt.newChapterData$default(lightNovelTranslationsProvider4, string8, strAttr6, false, null, 12, null));
                    }
                }
                LightNovelTranslationsProvider lightNovelTranslationsProvider10 = lightNovelTranslationsProvider4;
                String strFixUrl5 = MainAPIKt.fixUrl(lightNovelTranslationsProvider10, str1113);
                AnonymousClass3 anonymousClass7 = new AnonymousClass3(str11, lightNovelTranslationsProvider4, str1115, str1114, str13, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.L$6 = null;
                anonymousClass1.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lightNovelTranslationsProvider10, str1112, strFixUrl5, arrayList, false, anonymousClass7, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
                return objNewStreamResponse$default;
            }
            app = MainActivity.INSTANCE.getApp();
            str4 = string2;
        } catch (Throwable th5) {
            th = th5;
            str4 = string2;
        }
        document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst3 = document.selectFirst("div.novel_title h3");
        string = (elementSelectFirst3 == null || (strText3 = elementSelectFirst3.text()) == null) ? null : StringsKt.trim((CharSequence) strText3).toString();
        if (string == null) {
            string = "";
        }
        Element elementSelectFirst4 = document.selectFirst("div.novel_detail_info li:contains(Author)");
        String string9 = (elementSelectFirst4 == null || (strText2 = elementSelectFirst4.text()) == null) ? null : StringsKt.trim((CharSequence) strText2).toString();
        str3 = string9 == null ? "" : string9;
        Element elementSelectFirst5 = document.selectFirst("div.novel-image img");
        strAttr = elementSelectFirst5 != null ? elementSelectFirst5.attr("src") : null;
        Element elementSelectFirst6 = document.selectFirst("div.novel_status");
        string2 = (elementSelectFirst6 == null || (strText = elementSelectFirst6.text()) == null) ? null : StringsKt.trim((CharSequence) strText).toString();
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: LightNovelTranslationsProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$load$3", f = "LightNovelTranslationsProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $cover;
        final /* synthetic */ String $status;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ LightNovelTranslationsProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(String str, LightNovelTranslationsProvider lightNovelTranslationsProvider, String str2, String str3, String str4, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$author = str;
            this.this$0 = lightNovelTranslationsProvider;
            this.$cover = str2;
            this.$synopsis = str3;
            this.$status = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$author, this.this$0, this.$cover, this.$synopsis, this.$status, continuation);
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
            streamResponse.setAuthor(this.$author);
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, this.$cover));
            streamResponse.setSynopsis(this.$synopsis);
            MainAPIKt.setStatus(streamResponse, this.$status);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00961 c00961;
        Elements elementsSelect;
        if (continuation instanceof C00961) {
            c00961 = (C00961) continuation;
            if ((c00961.label & Integer.MIN_VALUE) != 0) {
                c00961.label -= Integer.MIN_VALUE;
            } else {
                c00961 = new C00961(continuation);
            }
        } else {
            c00961 = new C00961(continuation);
        }
        Object obj = c00961.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00961.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                Requests app = MainActivity.INSTANCE.getApp();
                c00961.label = 1;
                Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00961, 4094, null);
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
            Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div.text_story");
            if (elementSelectFirst != null && (elementsSelect = elementSelectFirst.select("div.ads_content")) != null) {
                elementsSelect.remove();
            }
            if (elementSelectFirst != null) {
                return elementSelectFirst.html();
            }
            return null;
        } catch (Throwable th) {
            MainAPIKt.logError(th);
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00981 c00981;
        final LightNovelTranslationsProvider lightNovelTranslationsProvider;
        if (continuation instanceof C00981) {
            c00981 = (C00981) continuation;
            if ((c00981.label & Integer.MIN_VALUE) != 0) {
                c00981.label -= Integer.MIN_VALUE;
            } else {
                c00981 = new C00981(continuation);
            }
        } else {
            c00981 = new C00981(continuation);
        }
        Object obj = c00981.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00981.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (StringsKt.isBlank(str)) {
                return CollectionsKt.emptyList();
            }
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to("field-search", str));
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = getMainUrl() + "/read";
            c00981.L$0 = this;
            c00981.label = 1;
            Object objPost$default = Requests.post$default(app, str2, null, null, null, null, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c00981, 65502, null);
            if (objPost$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = objPost$default;
            lightNovelTranslationsProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            lightNovelTranslationsProvider = (LightNovelTranslationsProvider) c00981.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.read_list-story-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst(".item_thumb a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                Element elementSelectFirst2 = element.selectFirst(".item_thumb img");
                final String strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null;
                String strAttr2 = elementSelectFirst.attr("title");
                String str3 = strAttr2 == null ? "" : strAttr2;
                String strAttr3 = elementSelectFirst.attr("href");
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(lightNovelTranslationsProvider, str3, strAttr3 == null ? "" : strAttr3, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$search$2$1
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
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr));
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }
}
