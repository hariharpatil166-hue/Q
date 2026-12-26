package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.JsonPointer;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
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
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntRange;
import kotlin.sequences.Sequence;
import kotlin.sequences.SequencesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.Jsoup;
import org.jsoup.helper.HttpConnection;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: LibReadProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0016\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J$\u0010%\u001a\b\u0012\u0004\u0012\u00020&0\u001b2\u0006\u0010'\u001a\u00020(2\u0006\u0010)\u001a\u00020\u000eH\u0082@¢\u0006\u0002\u0010*J\u0018\u0010+\u001a\u0004\u0018\u00010,2\u0006\u0010)\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010-J\u0018\u0010.\u001a\u0004\u0018\u00010\u000e2\u0006\u0010)\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010-J4\u0010/\u001a\u0002002\u0006\u00101\u001a\u00020\b2\b\u00102\u001a\u0004\u0018\u00010\u000e2\b\u00103\u001a\u0004\u0018\u00010\u000e2\b\u00104\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u00105J\u001c\u00106\u001a\b\u0012\u0004\u0012\u0002070\u001b2\u0006\u00108\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010-R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R#\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u00128BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0016\u0010\u0017\u001a\u0004\b\u0014\u0010\u0015R\u0014\u0010\u0018\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0010R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u001c0\u001bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u0014\u0010\u001f\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0006R\u0014\u0010!\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u0010R&\u0010#\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u001c0\u001bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b$\u0010\u001e¨\u00069"}, d2 = {"Lcom/lagradost/quicknovel/providers/LibReadProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "removeHtml", "getRemoveHtml", "secondUrl", "getSecondUrl", "tags", "getTags", "getChapterList", "Lcom/lagradost/quicknovel/ChapterData;", "doc", "Lorg/jsoup/nodes/Document;", "url", "(Lorg/jsoup/nodes/Document;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public class LibReadProvider extends MainAPI {
    private final boolean removeHtml;
    private final String name = "LibRead";
    private final int iconId = R.drawable.icon_libread;
    private final String mainUrl = "https://libread.com";
    private final String secondUrl = "https://freewebnovel.com";
    private final boolean hasMainPage = true;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.LibReadProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final int iconBackgroundId = R.color.libread_header_color;
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Action", "Action"), TuplesKt.to("Adult", "Adult"), TuplesKt.to("Adventure", "Adventure"), TuplesKt.to("Comedy", "Comedy"), TuplesKt.to("Drama", "Drama"), TuplesKt.to("Eastern", "Eastern"), TuplesKt.to("Ecchi", "Ecchi"), TuplesKt.to("Fantasy", "Fantasy"), TuplesKt.to("Game", "Game"), TuplesKt.to("Gender Bender", "Gender Bender"), TuplesKt.to("Harem", "Harem"), TuplesKt.to("Historical", "Historical"), TuplesKt.to("Horror", "Horror"), TuplesKt.to("Josei", "Josei"), TuplesKt.to("Martial Arts", "Martial Arts"), TuplesKt.to("Mature", "Mature"), TuplesKt.to("Mecha", "Mecha"), TuplesKt.to("Mystery", "Mystery"), TuplesKt.to("Psychological", "Psychological"), TuplesKt.to("Reincarnation", "Reincarnation"), TuplesKt.to("Romance", "Romance"), TuplesKt.to("School Life", "School Life"), TuplesKt.to("Sci-fi", "Sci-fi"), TuplesKt.to("Seinen", "Seinen"), TuplesKt.to("Shoujo", "Shoujo"), TuplesKt.to("Shounen Ai", "Shounen Ai"), TuplesKt.to("Shounen", "Shounen"), TuplesKt.to("Slice of Life", "Slice of Life"), TuplesKt.to("Smut", "Smut"), TuplesKt.to("Sports", "Sports"), TuplesKt.to("Supernatural", "Supernatural"), TuplesKt.to("Tragedy", "Tragedy"), TuplesKt.to("Wuxia", "Wuxia"), TuplesKt.to("Xianxia", "Xianxia"), TuplesKt.to("Xuanhuan", "Xuanhuan"), TuplesKt.to("Yaoi", "Yaoi")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Latest Release", "latest-release"), TuplesKt.to("Latest Novels", "latest-novel"), TuplesKt.to("Completed Novels", "completed-novel")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LibReadProvider$getChapterList$1, reason: invalid class name */
    /* JADX INFO: compiled from: LibReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LibReadProvider", f = "LibReadProvider.kt", i = {0, 0}, l = {77}, m = "getChapterList", n = {"this", "doc"}, s = {"L$0", "L$1"})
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
            return LibReadProvider.this.getChapterList(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LibReadProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LibReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LibReadProvider", f = "LibReadProvider.kt", i = {0, 0, 1, 1, 1, 1}, l = {HttpStatusCodesKt.HTTP_IM_USED, 230, 232}, m = "load$suspendImpl", n = {"$this", "url", "$this", "url", "document", "name"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3"})
    static final class C00921 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C00921(Continuation<? super C00921> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LibReadProvider.load$suspendImpl(LibReadProvider.this, (String) null, (Continuation<? super LoadResponse>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LibReadProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LibReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LibReadProvider", f = "LibReadProvider.kt", i = {}, l = {186}, m = "loadHtml$suspendImpl", n = {}, s = {})
    static final class C00931 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00931(Continuation<? super C00931> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LibReadProvider.loadHtml$suspendImpl(LibReadProvider.this, (String) null, (Continuation<? super String>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LibReadProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LibReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LibReadProvider", f = "LibReadProvider.kt", i = {0, 0}, l = {170}, m = "loadMainPage$suspendImpl", n = {"$this", "url"}, s = {"L$0", "L$1"})
    static final class C00941 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00941(Continuation<? super C00941> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LibReadProvider.loadMainPage$suspendImpl(LibReadProvider.this, 0, (String) null, (String) null, (String) null, (Continuation<? super HeadMainPageResponse>) this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LibReadProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LibReadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LibReadProvider", f = "LibReadProvider.kt", i = {0}, l = {HttpStatusCodesKt.HTTP_CREATED}, m = "search$suspendImpl", n = {"$this"}, s = {"L$0"})
    static final class C00951 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00951(Continuation<? super C00951> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LibReadProvider.search$suspendImpl(LibReadProvider.this, (String) null, (Continuation<? super List<SearchResponse>>) this);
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

    public String getSecondUrl() {
        return this.secondUrl;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    public boolean getRemoveHtml() {
        return this.removeHtml;
    }

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:102:0x0296  */
    /* JADX WARN: Code duplicated, block: B:103:0x0299 A[Catch: all -> 0x0363, TryCatch #0 {all -> 0x0363, blocks: (B:100:0x0290, B:104:0x029c, B:106:0x02a5, B:111:0x02bc, B:112:0x02c0, B:103:0x0299, B:115:0x02ee, B:116:0x02ff, B:118:0x0305, B:122:0x0319, B:124:0x0322, B:121:0x0316), top: B:158:0x0290 }] */
    /* JADX WARN: Code duplicated, block: B:106:0x02a5 A[Catch: all -> 0x0363, TryCatch #0 {all -> 0x0363, blocks: (B:100:0x0290, B:104:0x029c, B:106:0x02a5, B:111:0x02bc, B:112:0x02c0, B:103:0x0299, B:115:0x02ee, B:116:0x02ff, B:118:0x0305, B:122:0x0319, B:124:0x0322, B:121:0x0316), top: B:158:0x0290 }] */
    /* JADX WARN: Code duplicated, block: B:108:0x02b7  */
    /* JADX WARN: Code duplicated, block: B:109:0x02b8  */
    /* JADX WARN: Code duplicated, block: B:111:0x02bc A[Catch: all -> 0x0363, TryCatch #0 {all -> 0x0363, blocks: (B:100:0x0290, B:104:0x029c, B:106:0x02a5, B:111:0x02bc, B:112:0x02c0, B:103:0x0299, B:115:0x02ee, B:116:0x02ff, B:118:0x0305, B:122:0x0319, B:124:0x0322, B:121:0x0316), top: B:158:0x0290 }] */
    /* JADX WARN: Code duplicated, block: B:118:0x0305 A[Catch: all -> 0x0363, TryCatch #0 {all -> 0x0363, blocks: (B:100:0x0290, B:104:0x029c, B:106:0x02a5, B:111:0x02bc, B:112:0x02c0, B:103:0x0299, B:115:0x02ee, B:116:0x02ff, B:118:0x0305, B:122:0x0319, B:124:0x0322, B:121:0x0316), top: B:158:0x0290 }] */
    /* JADX WARN: Code duplicated, block: B:120:0x0313  */
    /* JADX WARN: Code duplicated, block: B:121:0x0316 A[Catch: all -> 0x0363, TryCatch #0 {all -> 0x0363, blocks: (B:100:0x0290, B:104:0x029c, B:106:0x02a5, B:111:0x02bc, B:112:0x02c0, B:103:0x0299, B:115:0x02ee, B:116:0x02ff, B:118:0x0305, B:122:0x0319, B:124:0x0322, B:121:0x0316), top: B:158:0x0290 }] */
    /* JADX WARN: Code duplicated, block: B:124:0x0322 A[Catch: all -> 0x0363, TRY_LEAVE, TryCatch #0 {all -> 0x0363, blocks: (B:100:0x0290, B:104:0x029c, B:106:0x02a5, B:111:0x02bc, B:112:0x02c0, B:103:0x0299, B:115:0x02ee, B:116:0x02ff, B:118:0x0305, B:122:0x0319, B:124:0x0322, B:121:0x0316), top: B:158:0x0290 }] */
    /* JADX WARN: Code duplicated, block: B:127:0x0350  */
    /* JADX WARN: Code duplicated, block: B:132:0x0362 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:138:0x037c  */
    /* JADX WARN: Code duplicated, block: B:143:0x03a0  */
    /* JADX WARN: Code duplicated, block: B:145:0x03ac  */
    /* JADX WARN: Code duplicated, block: B:146:0x03af  */
    /* JADX WARN: Code duplicated, block: B:151:0x03e6 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:152:0x03e7  */
    /* JADX WARN: Code duplicated, block: B:168:0x0288 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:178:0x02e7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:179:0x03d5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:182:0x039a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public final Object getChapterList(Document document, String str, Continuation<? super List<ChapterData>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Integer num;
        Integer intOrNull;
        String str2;
        ChapterData chapterData;
        String str3;
        String str4;
        String str5;
        LibReadProvider libReadProvider;
        String str6;
        String str7;
        String str8;
        Object next;
        List<String> groupValues;
        String str9;
        String strAttr;
        ArrayList arrayList;
        ArrayList arrayList2;
        String strAttr2;
        ChapterData chapterDataNewChapterData$default;
        ArrayList arrayList3;
        String strAttr3;
        String strAttr4;
        Object objAttr;
        Document document2 = document;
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
            Element elementSelectFirst = document2.selectFirst("#indexListPage");
            String strAttr5 = elementSelectFirst != null ? elementSelectFirst.attr("data-novel-id") : null;
            String str10 = strAttr5;
            if (str10 == null || str10.length() == 0) {
                Element elementSelectFirst2 = document2.selectFirst("a.set-case");
                strAttr5 = elementSelectFirst2 != null ? elementSelectFirst2.attr("data-articleid") : null;
            }
            String str11 = strAttr5;
            if (str11 == null || str11.length() == 0) {
                Element elementSelectFirst3 = document2.selectFirst("#rating");
                strAttr5 = elementSelectFirst3 != null ? elementSelectFirst3.attr("data-novel-id") : null;
            }
            Integer intOrNull2 = (elementSelectFirst == null || (strAttr = elementSelectFirst.attr("data-total-chapters")) == null) ? null : StringsKt.toIntOrNull(strAttr);
            if (intOrNull2 == null) {
                Elements elementsSelect = document2.select("script");
                Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                Elements elements = elementsSelect;
                ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
                Iterator<Element> it = elements.iterator();
                while (it.hasNext()) {
                    arrayList4.add(it.next().data());
                }
                Iterator it2 = arrayList4.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        num = intOrNull2;
                        next = null;
                        break;
                    }
                    next = it2.next();
                    String str12 = (String) next;
                    Intrinsics.checkNotNull(str12);
                    num = intOrNull2;
                    if (StringsKt.contains$default((CharSequence) str12, (CharSequence) "window.chapterPagination", false, 2, (Object) null)) {
                        break;
                    }
                    intOrNull2 = num;
                }
                String str13 = (String) next;
                if (str13 != null) {
                    MatchResult matchResultFind$default = Regex.find$default(new Regex("totalChapters:\\s*(\\d+)"), str13, 0, 2, null);
                    intOrNull = (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str9 = groupValues.get(1)) == null) ? null : StringsKt.toIntOrNull(str9);
                }
                String strReplace = new Regex("(-novel)?-\\d{4,}+$").replace(StringsKt.substringAfterLast$default(StringsKt.removeSuffix(str, (CharSequence) "/"), "/", (String) null, 2, (Object) null), "");
                if (intOrNull == null && intOrNull.intValue() > 0) {
                    IntRange intRange = new IntRange(1, intOrNull.intValue());
                    ArrayList arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(intRange, 10));
                    Iterator<Integer> it3 = intRange.iterator();
                    while (it3.hasNext()) {
                        int iNextInt = ((IntIterator) it3).nextInt();
                        arrayList5.add(MainAPIKt.newChapterData$default(this, "Chapter " + iNextInt, getSecondUrl() + "/novel/" + strReplace + "/chapter-" + iNextInt, false, null, 12, null));
                    }
                    return arrayList5;
                }
                str2 = strAttr5;
                if (str2 != null || str2.length() == 0) {
                    chapterData = null;
                    str3 = "select(...)";
                    str4 = "href";
                    str5 = "text(...)";
                } else {
                    String secondUrl = getSecondUrl();
                    try {
                        Requests app = MainActivity.INSTANCE.getApp();
                        String str14 = secondUrl + "/api/chapterlist.php?aid=" + strAttr5;
                        anonymousClass1.L$0 = this;
                        anonymousClass1.L$1 = document2;
                        try {
                            anonymousClass1.label = 1;
                            chapterData = null;
                            str6 = "select(...)";
                            str7 = "text(...)";
                            str8 = "href";
                            try {
                                obj = Requests.get$default(app, str14, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                                if (obj == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                libReadProvider = this;
                                Document document3 = Jsoup.parse(((NiceResponse) obj).getText());
                                arrayList3 = new ArrayList();
                                Elements elementsSelect2 = document3.select("a");
                                str3 = str6;
                                Intrinsics.checkNotNullExpressionValue(elementsSelect2, str3);
                                for (Element element : elementsSelect2) {
                                    str4 = str8;
                                    strAttr4 = element.attr(str4);
                                    if (strAttr4 == null) {
                                        strAttr4 = "";
                                    } else {
                                        Intrinsics.checkNotNull(strAttr4);
                                    }
                                    if (strAttr4.length() > 0) {
                                        objAttr = element.attr("title");
                                        Intrinsics.checkNotNull(objAttr);
                                        if (((CharSequence) objAttr).length() > 0) {
                                            objAttr = chapterData;
                                        }
                                        if (objAttr == null) {
                                            objAttr = element.text();
                                        }
                                        Intrinsics.checkNotNull(objAttr);
                                        arrayList3.add(MainAPIKt.newChapterData$default(libReadProvider, StringsKt.trim((CharSequence) objAttr).toString(), MainAPIKt.fixUrl(libReadProvider, strAttr4), false, null, 12, null));
                                    }
                                    str8 = str4;
                                }
                                str4 = str8;
                                Elements elementsSelect3 = document3.select("option");
                                Intrinsics.checkNotNullExpressionValue(elementsSelect3, str3);
                                for (Element element2 : elementsSelect3) {
                                    strAttr3 = element2.attr("value");
                                    if (strAttr3 == null) {
                                        strAttr3 = "";
                                    } else {
                                        Intrinsics.checkNotNull(strAttr3);
                                    }
                                    if (strAttr3.length() > 0) {
                                        LibReadProvider libReadProvider2 = libReadProvider;
                                        String strText = element2.text();
                                        str5 = str7;
                                        Intrinsics.checkNotNullExpressionValue(strText, str5);
                                        arrayList3.add(MainAPIKt.newChapterData$default(libReadProvider2, StringsKt.trim((CharSequence) strText).toString(), MainAPIKt.fixUrl(libReadProvider, strAttr3), false, null, 12, null));
                                    } else {
                                        str5 = str7;
                                    }
                                    str7 = str5;
                                }
                                str5 = str7;
                                if (!arrayList3.isEmpty()) {
                                    return arrayList3;
                                }
                            } catch (Throwable unused) {
                                str3 = str6;
                                str5 = str7;
                                str4 = str8;
                                libReadProvider = this;
                            }
                        } catch (Throwable unused2) {
                            chapterData = null;
                            str3 = "select(...)";
                            str4 = "href";
                            str5 = "text(...)";
                        }
                    } catch (Throwable unused3) {
                        chapterData = null;
                        str3 = "select(...)";
                        str4 = "href";
                        str5 = "text(...)";
                    }
                }
                libReadProvider = this;
            } else {
                num = intOrNull2;
            }
            intOrNull = num;
            String strReplace2 = new Regex("(-novel)?-\\d{4,}+$").replace(StringsKt.substringAfterLast$default(StringsKt.removeSuffix(str, (CharSequence) "/"), "/", (String) null, 2, (Object) null), "");
            if (intOrNull == null) {
            }
            str2 = strAttr5;
            if (str2 != null) {
                chapterData = null;
                str3 = "select(...)";
                str4 = "href";
                str5 = "text(...)";
            } else {
                chapterData = null;
                str3 = "select(...)";
                str4 = "href";
                str5 = "text(...)";
            }
            libReadProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            document2 = (Document) anonymousClass1.L$1;
            libReadProvider = (LibReadProvider) anonymousClass1.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                chapterData = null;
                str6 = "select(...)";
                str8 = "href";
                str7 = "text(...)";
                try {
                    Document document4 = Jsoup.parse(((NiceResponse) obj).getText());
                    arrayList3 = new ArrayList();
                    Elements elementsSelect4 = document4.select("a");
                    str3 = str6;
                    try {
                        Intrinsics.checkNotNullExpressionValue(elementsSelect4, str3);
                        while (r5.hasNext()) {
                            try {
                                str4 = str8;
                                try {
                                    strAttr4 = element.attr(str4);
                                    if (strAttr4 == null) {
                                        strAttr4 = "";
                                    } else {
                                        Intrinsics.checkNotNull(strAttr4);
                                    }
                                    if (strAttr4.length() > 0) {
                                        objAttr = element.attr("title");
                                        Intrinsics.checkNotNull(objAttr);
                                        if (((CharSequence) objAttr).length() > 0) {
                                            objAttr = chapterData;
                                        }
                                        if (objAttr == null) {
                                            objAttr = element.text();
                                        }
                                        Intrinsics.checkNotNull(objAttr);
                                        arrayList3.add(MainAPIKt.newChapterData$default(libReadProvider, StringsKt.trim((CharSequence) objAttr).toString(), MainAPIKt.fixUrl(libReadProvider, strAttr4), false, null, 12, null));
                                    }
                                    str8 = str4;
                                } catch (Throwable unused4) {
                                    str5 = str7;
                                    Elements elementsSelect5 = document2.select("#idData a");
                                    Intrinsics.checkNotNullExpressionValue(elementsSelect5, str3);
                                    arrayList = new ArrayList();
                                    for (Element element3 : elementsSelect5) {
                                        strAttr2 = element3.attr(str4);
                                        if (strAttr2 == null) {
                                            chapterDataNewChapterData$default = chapterData;
                                        } else {
                                            Intrinsics.checkNotNull(strAttr2);
                                            LibReadProvider libReadProvider3 = libReadProvider;
                                            String strText2 = element3.text();
                                            Intrinsics.checkNotNullExpressionValue(strText2, str5);
                                            chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(libReadProvider3, StringsKt.trim((CharSequence) strText2).toString(), MainAPIKt.fixUrl(libReadProvider3, strAttr2), false, null, 12, null);
                                        }
                                        if (chapterDataNewChapterData$default != null) {
                                            arrayList.add(chapterDataNewChapterData$default);
                                        }
                                    }
                                    arrayList2 = arrayList;
                                    if (!arrayList2.isEmpty()) {
                                        return arrayList2;
                                    }
                                    return CollectionsKt.emptyList();
                                }
                            } catch (Throwable unused5) {
                                str4 = str8;
                                str5 = str7;
                                Elements elementsSelect6 = document2.select("#idData a");
                                Intrinsics.checkNotNullExpressionValue(elementsSelect6, str3);
                                arrayList = new ArrayList();
                                while (r1.hasNext()) {
                                    strAttr2 = element3.attr(str4);
                                    if (strAttr2 == null) {
                                        chapterDataNewChapterData$default = chapterData;
                                    } else {
                                        Intrinsics.checkNotNull(strAttr2);
                                        LibReadProvider libReadProvider4 = libReadProvider;
                                        String strText3 = element3.text();
                                        Intrinsics.checkNotNullExpressionValue(strText3, str5);
                                        chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(libReadProvider4, StringsKt.trim((CharSequence) strText3).toString(), MainAPIKt.fixUrl(libReadProvider4, strAttr2), false, null, 12, null);
                                    }
                                    if (chapterDataNewChapterData$default != null) {
                                        arrayList.add(chapterDataNewChapterData$default);
                                    }
                                }
                                arrayList2 = arrayList;
                                if (!arrayList2.isEmpty()) {
                                    return arrayList2;
                                }
                                return CollectionsKt.emptyList();
                            }
                        }
                        str4 = str8;
                        Elements elementsSelect7 = document4.select("option");
                        Intrinsics.checkNotNullExpressionValue(elementsSelect7, str3);
                        while (r2.hasNext()) {
                            strAttr3 = element2.attr("value");
                            if (strAttr3 == null) {
                                strAttr3 = "";
                            } else {
                                Intrinsics.checkNotNull(strAttr3);
                            }
                            if (strAttr3.length() > 0) {
                                LibReadProvider libReadProvider5 = libReadProvider;
                                String strText4 = element2.text();
                                str5 = str7;
                                try {
                                    Intrinsics.checkNotNullExpressionValue(strText4, str5);
                                    arrayList3.add(MainAPIKt.newChapterData$default(libReadProvider5, StringsKt.trim((CharSequence) strText4).toString(), MainAPIKt.fixUrl(libReadProvider, strAttr3), false, null, 12, null));
                                } catch (Throwable unused6) {
                                }
                            } else {
                                str5 = str7;
                            }
                            str7 = str5;
                        }
                        str5 = str7;
                        if (!arrayList3.isEmpty()) {
                            return arrayList3;
                        }
                    } catch (Throwable unused7) {
                        str5 = str7;
                        str4 = str8;
                    }
                } catch (Throwable unused8) {
                    str3 = str6;
                }
            } catch (Throwable unused9) {
                chapterData = null;
                str3 = "select(...)";
                str4 = "href";
                str5 = "text(...)";
            }
        }
        Elements elementsSelect8 = document2.select("#idData a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect8, str3);
        arrayList = new ArrayList();
        while (r1.hasNext()) {
            strAttr2 = element3.attr(str4);
            if (strAttr2 == null) {
                chapterDataNewChapterData$default = chapterData;
            } else {
                Intrinsics.checkNotNull(strAttr2);
                LibReadProvider libReadProvider6 = libReadProvider;
                String strText5 = element3.text();
                Intrinsics.checkNotNullExpressionValue(strText5, str5);
                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(libReadProvider6, StringsKt.trim((CharSequence) strText5).toString(), MainAPIKt.fixUrl(libReadProvider6, strAttr2), false, null, 12, null);
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        arrayList2 = arrayList;
        if (!arrayList2.isEmpty()) {
            return arrayList2;
        }
        return CollectionsKt.emptyList();
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    static /* synthetic */ Object loadMainPage$suspendImpl(LibReadProvider libReadProvider, int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00941 c00941;
        StringBuilder sbAppend;
        String string;
        final LibReadProvider libReadProvider2 = libReadProvider;
        if (continuation instanceof C00941) {
            c00941 = (C00941) continuation;
            if ((c00941.label & Integer.MIN_VALUE) != 0) {
                c00941.label -= Integer.MIN_VALUE;
            } else {
                c00941 = libReadProvider2.new C00941(continuation);
            }
        } else {
            c00941 = libReadProvider2.new C00941(continuation);
        }
        Object obj = c00941.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00941.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str4 = str3;
            if (str4 == null || StringsKt.isBlank(str4)) {
                sbAppend = new StringBuilder().append(libReadProvider.getMainUrl()).append("/sort/").append(str2 == null ? "latest-release" : str2);
            } else {
                sbAppend = new StringBuilder().append(libReadProvider.getMainUrl()).append("/genre/").append(str3);
            }
            string = sbAppend.append("/").append(i).toString();
            Requests app = MainActivity.INSTANCE.getApp();
            c00941.L$0 = libReadProvider2;
            c00941.L$1 = string;
            c00941.label = 1;
            obj = Requests.get$default(app, string, null, null, null, null, false, 0, null, 0L, null, false, null, c00941, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str5 = (String) c00941.L$1;
            LibReadProvider libReadProvider3 = (LibReadProvider) c00941.L$0;
            ResultKt.throwOnFailure(obj);
            string = str5;
            libReadProvider2 = libReadProvider3;
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.ul-list1.ul-list1-2.ss-custom > div.li-row");
        Intrinsics.checkNotNull(elementsSelect);
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("h3.tit > a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                LibReadProvider libReadProvider4 = libReadProvider2;
                String strAttr = elementSelectFirst.attr("title");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                String strAttr2 = elementSelectFirst.attr("href");
                if (strAttr2 != null) {
                    Intrinsics.checkNotNull(strAttr2);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(libReadProvider4, strAttr, strAttr2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LibReadProvider$loadMainPage$returnValue$1$1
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
                            LibReadProvider libReadProvider5 = this.this$0;
                            Element elementSelectFirst2 = element.selectFirst("div.pic > a > img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(libReadProvider5, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
                            Element elementSelectFirst3 = element.select("div.item").get(2).selectFirst("> div > a");
                            newSearchResponse.setLatestChapter(elementSelectFirst3 != null ? elementSelectFirst3.text() : null);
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

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    static /* synthetic */ Object loadHtml$suspendImpl(LibReadProvider libReadProvider, String str, Continuation<? super String> continuation) throws Throwable {
        C00931 c00931;
        if (continuation instanceof C00931) {
            c00931 = (C00931) continuation;
            if ((c00931.label & Integer.MIN_VALUE) != 0) {
                c00931.label -= Integer.MIN_VALUE;
            } else {
                c00931 = libReadProvider.new C00931(continuation);
            }
        } else {
            c00931 = libReadProvider.new C00931(continuation);
        }
        Object obj = c00931.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00931.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00931.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00931, 4094, null);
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
        Element elementSelectFirst = Jsoup.parse(StringsKt.replace(StringsKt.replace(((NiceResponse) obj).getText(), "𝓵𝒊𝒃𝙧𝙚𝒂𝓭.𝓬𝙤𝙢", "", true), "libread.com", "", true)).selectFirst("div.txt");
        if (elementSelectFirst != null) {
            return elementSelectFirst.html();
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    static /* synthetic */ Object search$suspendImpl(LibReadProvider libReadProvider, String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00951 c00951;
        final LibReadProvider libReadProvider2 = libReadProvider;
        if (continuation instanceof C00951) {
            c00951 = (C00951) continuation;
            if ((c00951.label & Integer.MIN_VALUE) != 0) {
                c00951.label -= Integer.MIN_VALUE;
            } else {
                c00951 = libReadProvider2.new C00951(continuation);
            }
        } else {
            c00951 = libReadProvider2.new C00951(continuation);
        }
        Object objPost$default = c00951.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00951.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objPost$default);
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = libReadProvider.getMainUrl() + "/search";
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to("referer", libReadProvider.getMainUrl()), TuplesKt.to("x-requested-with", "XMLHttpRequest"), TuplesKt.to("content-type", HttpConnection.FORM_URL_ENCODED), TuplesKt.to("accept", "*/*"), TuplesKt.to("user-agent", MainAPIKt.USER_AGENT));
            Map mapMapOf2 = MapsKt.mapOf(TuplesKt.to("searchkey", str));
            c00951.L$0 = libReadProvider2;
            c00951.label = 1;
            objPost$default = Requests.post$default(app, str2, mapMapOf, null, null, null, mapMapOf2, null, null, null, false, 0, null, 0L, null, false, null, c00951, 65500, null);
            if (objPost$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            libReadProvider2 = (LibReadProvider) c00951.L$0;
            ResultKt.throwOnFailure(objPost$default);
        }
        Elements elementsSelect = ((NiceResponse) objPost$default).getDocument().select("div.li-row > div.li > div.con");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("div.txt > h3.tit > a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                LibReadProvider libReadProvider3 = libReadProvider2;
                String strAttr = elementSelectFirst.attr("title");
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    String strAttr2 = elementSelectFirst.attr("href");
                    if (strAttr2 != null) {
                        Intrinsics.checkNotNull(strAttr2);
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(libReadProvider3, strAttr, strAttr2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LibReadProvider$search$2$1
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
                                LibReadProvider libReadProvider4 = this.this$0;
                                Element elementSelectFirst2 = element.selectFirst("div.pic img");
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(libReadProvider4, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
                            }
                        }, 4, null);
                    }
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00fd A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    static /* synthetic */ Object load$suspendImpl(LibReadProvider libReadProvider, String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C00921 c00921;
        String str2;
        Object obj;
        Object obj2;
        Document document;
        String strText;
        Continuation continuation2;
        LibReadProvider libReadProvider2;
        String str3;
        LibReadProvider libReadProvider3 = libReadProvider;
        if (continuation instanceof C00921) {
            c00921 = (C00921) continuation;
            if ((c00921.label & Integer.MIN_VALUE) != 0) {
                c00921.label -= Integer.MIN_VALUE;
            } else {
                c00921 = libReadProvider3.new C00921(continuation);
            }
        } else {
            c00921 = libReadProvider3.new C00921(continuation);
        }
        Object objNewStreamResponse$default = c00921.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00921.label;
        if (i != 0) {
            if (i == 1) {
                String str4 = (String) c00921.L$1;
                LibReadProvider libReadProvider4 = (LibReadProvider) c00921.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                str2 = str4;
                libReadProvider3 = libReadProvider4;
                obj = objNewStreamResponse$default;
            } else if (i == 2) {
                String str5 = (String) c00921.L$3;
                document = (Document) c00921.L$2;
                String str6 = (String) c00921.L$1;
                libReadProvider2 = (LibReadProvider) c00921.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                strText = str5;
                str3 = str6;
                continuation2 = null;
                obj2 = coroutine_suspended;
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(document, libReadProvider2, continuation2);
                c00921.L$0 = continuation2;
                c00921.L$1 = continuation2;
                c00921.L$2 = continuation2;
                c00921.L$3 = continuation2;
                c00921.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(libReadProvider2, strText, str3, (List) objNewStreamResponse$default, false, anonymousClass2, c00921, 8, null);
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
        c00921.L$0 = libReadProvider3;
        str2 = str;
        c00921.L$1 = str2;
        c00921.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00921, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        document = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst = document.selectFirst("h1.tit");
        strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
        if (strText == null) {
            return null;
        }
        continuation2 = null;
        c00921.L$0 = libReadProvider3;
        c00921.L$1 = str2;
        c00921.L$2 = document;
        c00921.L$3 = strText;
        c00921.label = 2;
        Object chapterList = libReadProvider3.getChapterList(document, str2, c00921);
        if (chapterList == obj2) {
            return obj2;
        }
        libReadProvider2 = libReadProvider3;
        str3 = str2;
        objNewStreamResponse$default = chapterList;
        AnonymousClass2 anonymousClass3 = new AnonymousClass2(document, libReadProvider2, continuation2);
        c00921.L$0 = continuation2;
        c00921.L$1 = continuation2;
        c00921.L$2 = continuation2;
        c00921.L$3 = continuation2;
        c00921.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(libReadProvider2, strText, str3, (List) objNewStreamResponse$default, false, anonymousClass3, c00921, 8, null);
        if (objNewStreamResponse$default == obj2) {
            return obj2;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LibReadProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: LibReadProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LibReadProvider$load$2", f = "LibReadProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ LibReadProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Document document, LibReadProvider libReadProvider, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$document = document;
            this.this$0 = libReadProvider;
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
            Element elementSelectFirst;
            Element elementSelectFirst2;
            String strText;
            Elements elementsNextElementSiblings;
            Element element;
            String strText2;
            Sequence sequenceSplitToSequence$default;
            Element elementNextElementSibling;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            Element elementSelectFirst3 = this.$document.selectFirst("span.glyphicon.glyphicon-user");
            String strText3 = null;
            streamResponse.setAuthor((elementSelectFirst3 == null || (elementNextElementSibling = elementSelectFirst3.nextElementSibling()) == null) ? null : elementNextElementSibling.text());
            Element elementSelectFirst4 = this.$document.selectFirst("span.glyphicon.glyphicon-th-list");
            streamResponse.setTags((elementSelectFirst4 == null || (elementsNextElementSiblings = elementSelectFirst4.nextElementSiblings()) == null || (element = elementsNextElementSiblings.get(0)) == null || (strText2 = element.text()) == null || (sequenceSplitToSequence$default = StringsKt.splitToSequence$default((CharSequence) strText2, new String[]{", "}, false, 0, 6, (Object) null)) == null) ? null : SequencesKt.toList(sequenceSplitToSequence$default));
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, this.$document.select(" div.pic > img").attr("src")));
            Element elementSelectFirst5 = this.$document.selectFirst("div.inner");
            streamResponse.setSynopsis(elementSelectFirst5 != null ? elementSelectFirst5.text() : null);
            Element elementSelectFirst6 = this.$document.selectFirst("div.m-desc > div.score > p:nth-child(2)");
            if (elementSelectFirst6 != null) {
                String strText4 = elementSelectFirst6.text();
                Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                streamResponse.setRating(Boxing.boxInt((int) (Float.parseFloat(StringsKt.substringBefore$default(strText4, JsonPointer.SEPARATOR, (String) null, 2, (Object) null)) * 200)));
                String strText5 = elementSelectFirst6.text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                String strSubstringAfter$default = StringsKt.substringAfter$default(strText5, '(', (String) null, 2, (Object) null);
                StringBuilder sb = new StringBuilder();
                int length = strSubstringAfter$default.length();
                for (int i = 0; i < length; i++) {
                    char cCharAt = strSubstringAfter$default.charAt(i);
                    if (Character.isDigit(cCharAt)) {
                        sb.append(cCharAt);
                    }
                }
                String string = sb.toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                streamResponse.setPeopleVoted(Boxing.boxInt(Integer.parseInt(string)));
            }
            Element elementSelectFirst7 = this.$document.selectFirst("span.s1.s2");
            Element elementSelectFirst8 = this.$document.selectFirst("span.s1.s3");
            StreamResponse streamResponse2 = streamResponse;
            if (elementSelectFirst8 != null && (elementSelectFirst2 = elementSelectFirst8.selectFirst("a")) != null && (strText = elementSelectFirst2.text()) != null) {
                strText3 = strText;
            } else if (elementSelectFirst7 != null && (elementSelectFirst = elementSelectFirst7.selectFirst("a")) != null) {
                strText3 = elementSelectFirst.text();
            }
            MainAPIKt.setStatus(streamResponse2, strText3);
            return Unit.INSTANCE;
        }
    }
}
