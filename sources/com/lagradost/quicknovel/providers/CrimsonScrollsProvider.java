package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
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
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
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
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000v\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010%\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u00002\u00020\u0001:\u0003>?@B\u0005¢\u0006\u0002\u0010\u0002J \u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010#\u001a\u00020\u00052\u0006\u0010$\u001a\u00020\u0005H\u0082@¢\u0006\u0002\u0010%J\u001c\u0010&\u001a\b\u0012\u0004\u0012\u00020(0'2\u0006\u0010#\u001a\u00020\u0005H\u0082@¢\u0006\u0002\u0010)J\u0018\u0010*\u001a\u0004\u0018\u00010+2\u0006\u0010,\u001a\u00020\u0013H\u0096@¢\u0006\u0002\u0010-J\u0018\u0010.\u001a\u0004\u0018\u00010\u00132\u0006\u0010,\u001a\u00020\u0013H\u0096@¢\u0006\u0002\u0010-J4\u0010/\u001a\u0002002\u0006\u0010$\u001a\u00020\u00052\b\u00101\u001a\u0004\u0018\u00010\u00132\b\u00102\u001a\u0004\u0018\u00010\u00132\b\u00103\u001a\u0004\u0018\u00010\u0013H\u0096@¢\u0006\u0002\u00104J\u001e\u00105\u001a\b\u0012\u0004\u0012\u00020(0'2\u000e\u00106\u001a\n\u0012\u0004\u0012\u000207\u0018\u00010'H\u0002J\u0016\u00108\u001a\b\u0012\u0004\u0012\u0002090'2\u0006\u0010:\u001a\u00020;H\u0002J\u001c\u0010<\u001a\b\u0012\u0004\u0012\u0002090'2\u0006\u0010=\u001a\u00020\u0013H\u0096@¢\u0006\u0002\u0010-R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082D¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0005X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0014\u0010\u0012\u001a\u00020\u0013X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R#\u0010\u0016\u001a\n \u0018*\u0004\u0018\u00010\u00170\u00178BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001b\u0010\u001c\u001a\u0004\b\u0019\u0010\u001aR\u0014\u0010\u001d\u001a\u00020\u0013X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0015R\u0014\u0010\u001f\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u000e¨\u0006A"}, d2 = {"Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "chapterCache", "", "", "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;", "chapterCacheMutex", "Lkotlinx/coroutines/sync/Mutex;", "chapterCacheTtlMs", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "fetchChapterPage", "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;", "novelId", "page", "(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchChapters", "", "Lcom/lagradost/quicknovel/ChapterData;", "(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseChapterItems", "items", "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;", "parseNovels", "Lcom/lagradost/quicknovel/SearchResponse;", "document", "Lorg/jsoup/nodes/Document;", "search", "query", "CachedChapters", "CrimsonChapterItem", "CrimsonChapterPage", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class CrimsonScrollsProvider extends MainAPI {
    private final String name = "Crimson Scrolls";
    private final String mainUrl = "https://crimsonscrolls.net";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_crimsonscrolls;
    private final boolean usesCloudFlareKiller = true;
    private final Mutex chapterCacheMutex = MutexKt.Mutex$default(false, 1, null);
    private final long chapterCacheTtlMs = 1800000;
    private final Map<Integer, CachedChapters> chapterCache = new LinkedHashMap();

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapterPage$1, reason: invalid class name */
    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider", f = "CrimsonScrollsProvider.kt", i = {0}, l = {81}, m = "fetchChapterPage", n = {"this"}, s = {"L$0"})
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
            return CrimsonScrollsProvider.this.fetchChapterPage(0, 0, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider", f = "CrimsonScrollsProvider.kt", i = {0, 0, 0, 1, 1, 2, 2, 2, 3, 3, 3, 3}, l = {196, 113, 119, HttpStatusCodesKt.HTTP_ALREADY_REPORTED}, m = "fetchChapters", n = {"this", "$this$withLock_u24default$iv", "novelId", "this", "novelId", "this", "chapterList", "novelId", "this", "finalList", "$this$withLock_u24default$iv", "novelId"}, s = {"L$0", "L$1", "I$0", "L$0", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "L$2", "I$0"})
    static final class C00491 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C00491(Continuation<? super C00491> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CrimsonScrollsProvider.this.fetchChapters(0, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider", f = "CrimsonScrollsProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 1, 1}, l = {142, 163, 165}, m = "load", n = {"this", "url", "this", "url", "title", "cover", "summaryText", "authorText", "genresText", "rawStatus"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7"})
    static final class C00501 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;
        /* synthetic */ Object result;

        C00501(Continuation<? super C00501> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CrimsonScrollsProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider", f = "CrimsonScrollsProvider.kt", i = {}, l = {175}, m = "loadHtml", n = {}, s = {})
    static final class C00511 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00511(Continuation<? super C00511> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CrimsonScrollsProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider", f = "CrimsonScrollsProvider.kt", i = {0}, l = {94}, m = "loadMainPage", n = {"this"}, s = {"L$0"})
    static final class C00521 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00521(Continuation<? super C00521> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CrimsonScrollsProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider", f = "CrimsonScrollsProvider.kt", i = {0}, l = {100}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00531 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00531(Continuation<? super C00531> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CrimsonScrollsProvider.this.search(null, this);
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
    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
    }

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0006¢\u0006\u0002\u0010\bJ\u0011\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\fJ\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\fJ8\u0010\u0012\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0006HÆ\u0001¢\u0006\u0002\u0010\u0013J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0006HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\r\u001a\u0004\b\u000b\u0010\fR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\r\u001a\u0004\b\u000e\u0010\f¨\u0006\u001a"}, d2 = {"Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;", "", "items", "", "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;", "pages", "", "page", "(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)V", "getItems", "()Ljava/util/List;", "getPage", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getPages", "component1", "component2", "component3", "copy", "(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class CrimsonChapterPage {
        private final List<CrimsonChapterItem> items;
        private final Integer page;
        private final Integer pages;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ CrimsonChapterPage copy$default(CrimsonChapterPage crimsonChapterPage, List list, Integer num, Integer num2, int i, Object obj) {
            if ((i & 1) != 0) {
                list = crimsonChapterPage.items;
            }
            if ((i & 2) != 0) {
                num = crimsonChapterPage.pages;
            }
            if ((i & 4) != 0) {
                num2 = crimsonChapterPage.page;
            }
            return crimsonChapterPage.copy(list, num, num2);
        }

        public final List<CrimsonChapterItem> component1() {
            return this.items;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Integer getPages() {
            return this.pages;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Integer getPage() {
            return this.page;
        }

        public final CrimsonChapterPage copy(List<CrimsonChapterItem> items, Integer pages, Integer page) {
            return new CrimsonChapterPage(items, pages, page);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CrimsonChapterPage)) {
                return false;
            }
            CrimsonChapterPage crimsonChapterPage = (CrimsonChapterPage) other;
            return Intrinsics.areEqual(this.items, crimsonChapterPage.items) && Intrinsics.areEqual(this.pages, crimsonChapterPage.pages) && Intrinsics.areEqual(this.page, crimsonChapterPage.page);
        }

        public int hashCode() {
            List<CrimsonChapterItem> list = this.items;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            Integer num = this.pages;
            int iHashCode2 = (iHashCode + (num == null ? 0 : num.hashCode())) * 31;
            Integer num2 = this.page;
            return iHashCode2 + (num2 != null ? num2.hashCode() : 0);
        }

        public String toString() {
            return "CrimsonChapterPage(items=" + this.items + ", pages=" + this.pages + ", page=" + this.page + ")";
        }

        public CrimsonChapterPage(List<CrimsonChapterItem> list, Integer num, Integer num2) {
            this.items = list;
            this.pages = num;
            this.page = num2;
        }

        public final List<CrimsonChapterItem> getItems() {
            return this.items;
        }

        public final Integer getPages() {
            return this.pages;
        }

        public final Integer getPage() {
            return this.page;
        }
    }

    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B-\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0007J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J9\u0010\u0011\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\t¨\u0006\u0018"}, d2 = {"Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;", "", "number", "", "title", "url", "date", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getDate", "()Ljava/lang/String;", "getNumber", "getTitle", "getUrl", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class CrimsonChapterItem {
        private final String date;
        private final String number;
        private final String title;
        private final String url;

        public static /* synthetic */ CrimsonChapterItem copy$default(CrimsonChapterItem crimsonChapterItem, String str, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = crimsonChapterItem.number;
            }
            if ((i & 2) != 0) {
                str2 = crimsonChapterItem.title;
            }
            if ((i & 4) != 0) {
                str3 = crimsonChapterItem.url;
            }
            if ((i & 8) != 0) {
                str4 = crimsonChapterItem.date;
            }
            return crimsonChapterItem.copy(str, str2, str3, str4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getNumber() {
            return this.number;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getDate() {
            return this.date;
        }

        public final CrimsonChapterItem copy(String number, String title, String url, String date) {
            return new CrimsonChapterItem(number, title, url, date);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CrimsonChapterItem)) {
                return false;
            }
            CrimsonChapterItem crimsonChapterItem = (CrimsonChapterItem) other;
            return Intrinsics.areEqual(this.number, crimsonChapterItem.number) && Intrinsics.areEqual(this.title, crimsonChapterItem.title) && Intrinsics.areEqual(this.url, crimsonChapterItem.url) && Intrinsics.areEqual(this.date, crimsonChapterItem.date);
        }

        public int hashCode() {
            String str = this.number;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.title;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.url;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.date;
            return iHashCode3 + (str4 != null ? str4.hashCode() : 0);
        }

        public String toString() {
            return "CrimsonChapterItem(number=" + this.number + ", title=" + this.title + ", url=" + this.url + ", date=" + this.date + ")";
        }

        public CrimsonChapterItem(String str, String str2, String str3, String str4) {
            this.number = str;
            this.title = str2;
            this.url = str3;
            this.date = str4;
        }

        public final String getNumber() {
            return this.number;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getDate() {
            return this.date;
        }
    }

    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0002\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J#\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;", "", "fetchedAt", "", "chapters", "", "Lcom/lagradost/quicknovel/ChapterData;", "(JLjava/util/List;)V", "getChapters", "()Ljava/util/List;", "getFetchedAt", "()J", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class CachedChapters {
        private final List<ChapterData> chapters;
        private final long fetchedAt;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ CachedChapters copy$default(CachedChapters cachedChapters, long j, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                j = cachedChapters.fetchedAt;
            }
            if ((i & 2) != 0) {
                list = cachedChapters.chapters;
            }
            return cachedChapters.copy(j, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getFetchedAt() {
            return this.fetchedAt;
        }

        public final List<ChapterData> component2() {
            return this.chapters;
        }

        public final CachedChapters copy(long fetchedAt, List<ChapterData> chapters) {
            Intrinsics.checkNotNullParameter(chapters, "chapters");
            return new CachedChapters(fetchedAt, chapters);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CachedChapters)) {
                return false;
            }
            CachedChapters cachedChapters = (CachedChapters) other;
            return this.fetchedAt == cachedChapters.fetchedAt && Intrinsics.areEqual(this.chapters, cachedChapters.chapters);
        }

        public int hashCode() {
            return (Long.hashCode(this.fetchedAt) * 31) + this.chapters.hashCode();
        }

        public String toString() {
            return "CachedChapters(fetchedAt=" + this.fetchedAt + ", chapters=" + this.chapters + ")";
        }

        public CachedChapters(long j, List<ChapterData> chapters) {
            Intrinsics.checkNotNullParameter(chapters, "chapters");
            this.fetchedAt = j;
            this.chapters = chapters;
        }

        public final long getFetchedAt() {
            return this.fetchedAt;
        }

        public final List<ChapterData> getChapters() {
            return this.chapters;
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x004f  */
    /* JADX WARN: Code duplicated, block: B:16:0x0054  */
    /* JADX WARN: Code duplicated, block: B:18:0x005c  */
    /* JADX WARN: Code duplicated, block: B:20:0x006a  */
    /* JADX WARN: Code duplicated, block: B:26:0x007f  */
    /* JADX WARN: Code duplicated, block: B:28:0x009d  */
    /* JADX WARN: Code duplicated, block: B:29:0x009f  */
    /* JADX WARN: Code duplicated, block: B:32:0x00a3 A[PHI: r5
      0x00a3: PHI (r5v14 java.lang.String) = (r5v12 java.lang.String), (r5v17 java.lang.String) binds: [B:30:0x00a0, B:24:0x007c] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:34:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:38:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:41:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:43:0x00d4  */
    private final List<SearchResponse> parseNovels(Document document) {
        String strAttr;
        Element elementSelectFirst;
        String string;
        String string2;
        Element elementSelectFirst2;
        String strAttr2;
        String strAttr3;
        String str;
        String strAttr4;
        String strAttr5;
        String str2;
        Elements elementsSelect = document.select("article.cs-browse-card, div.novel-list-card, a.live-search-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst3 = element.selectFirst(".cs-browse-card__body h2 a, a.cs-browse-card__cover, h3.novel-title a, a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            str = null;
            str = null;
            final String str3 = null;
            searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst3 == null) {
                if (Intrinsics.areEqual(element.tagName(), "a")) {
                    elementSelectFirst3 = element;
                    strAttr = elementSelectFirst3.attr("href");
                    Intrinsics.checkNotNull(strAttr);
                    if (!(!StringsKt.isBlank(strAttr))) {
                        strAttr = null;
                    }
                    if (strAttr != null) {
                        elementSelectFirst = element.selectFirst(".cs-browse-card__body h2 a, h3.novel-title, div.live-search-title");
                        if (elementSelectFirst != null) {
                            strAttr5 = elementSelectFirst.attr("title");
                            if (StringsKt.isBlank(strAttr5)) {
                                strAttr5 = elementSelectFirst.text();
                            }
                            str2 = strAttr5;
                            if (str2 != null) {
                                String strText = elementSelectFirst3.text();
                                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                                string = StringsKt.trim((CharSequence) strText).toString();
                                if (!StringsKt.isBlank(string)) {
                                    string2 = string;
                                } else {
                                    string2 = null;
                                }
                                if (string2 != null) {
                                    String str4 = string2;
                                    elementSelectFirst2 = element.selectFirst(".cs-browse-card__cover img, div.novel-cover img, img.live-search-cover, img");
                                    if (elementSelectFirst2 != null) {
                                        Intrinsics.checkNotNull(strAttr2);
                                        strAttr3 = strAttr2;
                                        if (strAttr3.length() == 0) {
                                            strAttr3 = elementSelectFirst2.attr("src");
                                        }
                                        str = strAttr3;
                                        if (str != null) {
                                            Intrinsics.checkNotNull(str);
                                            strAttr4 = str;
                                            if (strAttr4.length() == 0) {
                                                strAttr4 = elementSelectFirst2.attr("abs:data-src");
                                            }
                                            str3 = strAttr4;
                                        }
                                    }
                                    CrimsonScrollsProvider crimsonScrollsProvider = this;
                                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(crimsonScrollsProvider, str4, MainAPIKt.fixUrl(crimsonScrollsProvider, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$parseNovels$1$1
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
                                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, str3));
                                        }
                                    }, 4, null);
                                }
                            } else {
                                String strText2 = elementSelectFirst3.text();
                                Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                                string = StringsKt.trim((CharSequence) strText2).toString();
                                if (!StringsKt.isBlank(string)) {
                                    string2 = string;
                                } else {
                                    string2 = null;
                                }
                                if (string2 != null) {
                                    String str5 = string2;
                                    elementSelectFirst2 = element.selectFirst(".cs-browse-card__cover img, div.novel-cover img, img.live-search-cover, img");
                                    if (elementSelectFirst2 != null) {
                                        Intrinsics.checkNotNull(strAttr2);
                                        strAttr3 = strAttr2;
                                        if (strAttr3.length() == 0) {
                                            strAttr3 = elementSelectFirst2.attr("src");
                                        }
                                        str = strAttr3;
                                        if (str != null) {
                                            Intrinsics.checkNotNull(str);
                                            strAttr4 = str;
                                            if (strAttr4.length() == 0) {
                                                strAttr4 = elementSelectFirst2.attr("abs:data-src");
                                            }
                                            str3 = strAttr4;
                                        }
                                    }
                                    CrimsonScrollsProvider crimsonScrollsProvider2 = this;
                                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(crimsonScrollsProvider2, str5, MainAPIKt.fixUrl(crimsonScrollsProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$parseNovels$1$1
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
                                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, str3));
                                        }
                                    }, 4, null);
                                }
                            }
                        } else {
                            String strText3 = elementSelectFirst3.text();
                            Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
                            string = StringsKt.trim((CharSequence) strText3).toString();
                            if (!StringsKt.isBlank(string)) {
                                string2 = string;
                            } else {
                                string2 = null;
                            }
                            if (string2 != null) {
                                String str6 = string2;
                                elementSelectFirst2 = element.selectFirst(".cs-browse-card__cover img, div.novel-cover img, img.live-search-cover, img");
                                if (elementSelectFirst2 != null) {
                                    Intrinsics.checkNotNull(strAttr2);
                                    strAttr3 = strAttr2;
                                    if (strAttr3.length() == 0) {
                                        strAttr3 = elementSelectFirst2.attr("src");
                                    }
                                    str = strAttr3;
                                    if (str != null) {
                                        Intrinsics.checkNotNull(str);
                                        strAttr4 = str;
                                        if (strAttr4.length() == 0) {
                                            strAttr4 = elementSelectFirst2.attr("abs:data-src");
                                        }
                                        str3 = strAttr4;
                                    }
                                }
                                CrimsonScrollsProvider crimsonScrollsProvider3 = this;
                                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(crimsonScrollsProvider3, str6, MainAPIKt.fixUrl(crimsonScrollsProvider3, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$parseNovels$1$1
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
                                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, str3));
                                    }
                                }, 4, null);
                            }
                        }
                    }
                }
            } else {
                strAttr = elementSelectFirst3.attr("href");
                Intrinsics.checkNotNull(strAttr);
                if (!(!StringsKt.isBlank(strAttr))) {
                    strAttr = null;
                }
                if (strAttr != null) {
                    elementSelectFirst = element.selectFirst(".cs-browse-card__body h2 a, h3.novel-title, div.live-search-title");
                    if (elementSelectFirst != null) {
                        strAttr5 = elementSelectFirst.attr("title");
                        if (StringsKt.isBlank(strAttr5)) {
                            strAttr5 = elementSelectFirst.text();
                        }
                        str2 = strAttr5;
                        if (str2 != null || (string2 = StringsKt.trim((CharSequence) str2).toString()) == null) {
                            String strText4 = elementSelectFirst3.text();
                            Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                            string = StringsKt.trim((CharSequence) strText4).toString();
                            if (!StringsKt.isBlank(string)) {
                                string2 = string;
                            } else {
                                string2 = null;
                            }
                            if (string2 != null) {
                                String str7 = string2;
                                elementSelectFirst2 = element.selectFirst(".cs-browse-card__cover img, div.novel-cover img, img.live-search-cover, img");
                                if (elementSelectFirst2 != null && (strAttr2 = elementSelectFirst2.attr("data-src")) != null) {
                                    Intrinsics.checkNotNull(strAttr2);
                                    strAttr3 = strAttr2;
                                    if (strAttr3.length() == 0) {
                                        strAttr3 = elementSelectFirst2.attr("src");
                                    }
                                    str = strAttr3;
                                    if (str != null) {
                                        Intrinsics.checkNotNull(str);
                                        strAttr4 = str;
                                        if (strAttr4.length() == 0) {
                                            strAttr4 = elementSelectFirst2.attr("abs:data-src");
                                        }
                                        str3 = strAttr4;
                                    }
                                }
                                CrimsonScrollsProvider crimsonScrollsProvider4 = this;
                                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(crimsonScrollsProvider4, str7, MainAPIKt.fixUrl(crimsonScrollsProvider4, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$parseNovels$1$1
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
                                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, str3));
                                    }
                                }, 4, null);
                            }
                        } else {
                            String str8 = string2;
                            elementSelectFirst2 = element.selectFirst(".cs-browse-card__cover img, div.novel-cover img, img.live-search-cover, img");
                            if (elementSelectFirst2 != null) {
                                Intrinsics.checkNotNull(strAttr2);
                                strAttr3 = strAttr2;
                                if (strAttr3.length() == 0) {
                                    strAttr3 = elementSelectFirst2.attr("src");
                                }
                                str = strAttr3;
                                if (str != null) {
                                    Intrinsics.checkNotNull(str);
                                    strAttr4 = str;
                                    if (strAttr4.length() == 0) {
                                        strAttr4 = elementSelectFirst2.attr("abs:data-src");
                                    }
                                    str3 = strAttr4;
                                }
                            }
                            CrimsonScrollsProvider crimsonScrollsProvider5 = this;
                            searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(crimsonScrollsProvider5, str8, MainAPIKt.fixUrl(crimsonScrollsProvider5, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$parseNovels$1$1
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
                                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, str3));
                                }
                            }, 4, null);
                        }
                    } else {
                        String strText5 = elementSelectFirst3.text();
                        Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                        string = StringsKt.trim((CharSequence) strText5).toString();
                        if (!StringsKt.isBlank(string)) {
                            string2 = string;
                        } else {
                            string2 = null;
                        }
                        if (string2 != null) {
                            String str9 = string2;
                            elementSelectFirst2 = element.selectFirst(".cs-browse-card__cover img, div.novel-cover img, img.live-search-cover, img");
                            if (elementSelectFirst2 != null) {
                                Intrinsics.checkNotNull(strAttr2);
                                strAttr3 = strAttr2;
                                if (strAttr3.length() == 0) {
                                    strAttr3 = elementSelectFirst2.attr("src");
                                }
                                str = strAttr3;
                                if (str != null) {
                                    Intrinsics.checkNotNull(str);
                                    strAttr4 = str;
                                    if (strAttr4.length() == 0) {
                                        strAttr4 = elementSelectFirst2.attr("abs:data-src");
                                    }
                                    str3 = strAttr4;
                                }
                            }
                            CrimsonScrollsProvider crimsonScrollsProvider6 = this;
                            searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(crimsonScrollsProvider6, str9, MainAPIKt.fixUrl(crimsonScrollsProvider6, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$parseNovels$1$1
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
                                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, str3));
                                }
                            }, 4, null);
                        }
                    }
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final List<ChapterData> parseChapterItems(List<CrimsonChapterItem> items) {
        if (items == null) {
            items = CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        for (CrimsonChapterItem crimsonChapterItem : items) {
            String url = crimsonChapterItem.getUrl();
            Object string = null;
            if (url != null) {
                if (!(!StringsKt.isBlank(url))) {
                    url = null;
                }
                if (url != null) {
                    String title = crimsonChapterItem.getTitle();
                    String string2 = title != null ? StringsKt.trim((CharSequence) title).toString() : null;
                    if (string2 == null) {
                        string2 = "";
                    }
                    String number = crimsonChapterItem.getNumber();
                    string = number != null ? StringsKt.trim((CharSequence) number).toString() : null;
                    String str = string != null ? string : "";
                    if (!(!StringsKt.isBlank(string2))) {
                        string2 = "Chapter " + str;
                    }
                    CrimsonScrollsProvider crimsonScrollsProvider = this;
                    string = MainAPIKt.newChapterData$default(crimsonScrollsProvider, string2, MainAPIKt.fixUrl(crimsonScrollsProvider, url), false, null, 12, null);
                }
            }
            if (string != null) {
                arrayList.add(string);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object fetchChapterPage(int i, int i2, Continuation<? super CrimsonChapterPage> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        CrimsonScrollsProvider crimsonScrollsProvider;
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
        int i3 = anonymousClass1.label;
        try {
            if (i3 == 0) {
                ResultKt.throwOnFailure(obj);
                String str = getMainUrl() + "/wp-json/crimsonscrolls/v2/novel-chapters?novel_id=" + i + "&tier=free&page=" + i2 + "&per_page=100&order=ASC";
                Requests app = MainActivity.INSTANCE.getApp();
                anonymousClass1.L$0 = this;
                anonymousClass1.label = 1;
                obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                crimsonScrollsProvider = this;
            } else {
                if (i3 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                crimsonScrollsProvider = (CrimsonScrollsProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(obj);
            }
            return (CrimsonChapterPage) crimsonScrollsProvider.getMapper().readValue(((NiceResponse) obj).getText(), CrimsonChapterPage.class);
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00521 c00521;
        CrimsonScrollsProvider crimsonScrollsProvider;
        if (continuation instanceof C00521) {
            c00521 = (C00521) continuation;
            if ((c00521.label & Integer.MIN_VALUE) != 0) {
                c00521.label -= Integer.MIN_VALUE;
            } else {
                c00521 = new C00521(continuation);
            }
        } else {
            c00521 = new C00521(continuation);
        }
        Object obj = c00521.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00521.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            String str4 = getMainUrl() + "/novels/recently-updated/";
            c00521.L$0 = this;
            c00521.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00521, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            crimsonScrollsProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            crimsonScrollsProvider = (CrimsonScrollsProvider) c00521.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return new HeadMainPageResponse(crimsonScrollsProvider.getMainUrl(), crimsonScrollsProvider.parseNovels(((NiceResponse) obj).getDocument()));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00531 c00531;
        CrimsonScrollsProvider crimsonScrollsProvider;
        if (continuation instanceof C00531) {
            c00531 = (C00531) continuation;
            if ((c00531.label & Integer.MIN_VALUE) != 0) {
                c00531.label -= Integer.MIN_VALUE;
            } else {
                c00531 = new C00531(continuation);
            }
        } else {
            c00531 = new C00531(continuation);
        }
        Object obj = c00531.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00531.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/novels/?s=" + URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            c00531.L$0 = this;
            c00531.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c00531, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            crimsonScrollsProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            crimsonScrollsProvider = (CrimsonScrollsProvider) c00531.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return crimsonScrollsProvider.parseNovels(((NiceResponse) obj).getDocument());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:38:0x00c5  */
    /* JADX WARN: Code duplicated, block: B:40:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:42:0x00de  */
    /* JADX WARN: Code duplicated, block: B:43:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:45:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:47:0x0106 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:48:0x0107  */
    /* JADX WARN: Code duplicated, block: B:52:0x0117  */
    /* JADX WARN: Code duplicated, block: B:54:0x0125  */
    /* JADX WARN: Code duplicated, block: B:55:0x012a  */
    /* JADX WARN: Code duplicated, block: B:60:0x014f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:61:0x0150  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object fetchChapters(int i, Continuation<? super List<ChapterData>> continuation) throws Throwable {
        C00491 c00491;
        Mutex mutex;
        CrimsonScrollsProvider crimsonScrollsProvider;
        CrimsonScrollsProvider crimsonScrollsProvider2;
        CrimsonChapterPage crimsonChapterPage;
        List mutableList;
        Integer pages;
        int iIntValue;
        CrimsonScrollsProvider crimsonScrollsProvider3;
        List list;
        List list2;
        Mutex mutex2;
        CrimsonScrollsProvider crimsonScrollsProvider4;
        Mutex mutex3;
        List list3;
        Iterator it;
        CrimsonChapterPage crimsonChapterPage2;
        List<CrimsonChapterItem> items;
        if (continuation instanceof C00491) {
            c00491 = (C00491) continuation;
            if ((c00491.label & Integer.MIN_VALUE) != 0) {
                c00491.label -= Integer.MIN_VALUE;
            } else {
                c00491 = new C00491(continuation);
            }
        } else {
            c00491 = new C00491(continuation);
        }
        Object objFetchChapterPage = c00491.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00491.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(objFetchChapterPage);
                mutex = this.chapterCacheMutex;
                c00491.L$0 = this;
                c00491.L$1 = mutex;
                c00491.I$0 = i;
                c00491.label = 1;
                if (mutex.lock(null, c00491) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                crimsonScrollsProvider = this;
            } else {
                if (i2 == 1) {
                    i = c00491.I$0;
                    mutex = (Mutex) c00491.L$1;
                    crimsonScrollsProvider = (CrimsonScrollsProvider) c00491.L$0;
                    ResultKt.throwOnFailure(objFetchChapterPage);
                } else if (i2 == 2) {
                    i = c00491.I$0;
                    crimsonScrollsProvider2 = (CrimsonScrollsProvider) c00491.L$0;
                    ResultKt.throwOnFailure(objFetchChapterPage);
                    crimsonChapterPage = (CrimsonChapterPage) objFetchChapterPage;
                    if (crimsonChapterPage == null) {
                        return CollectionsKt.emptyList();
                    }
                    mutableList = CollectionsKt.toMutableList((Collection) crimsonScrollsProvider2.parseChapterItems(crimsonChapterPage.getItems()));
                    pages = crimsonChapterPage.getPages();
                    if (pages != null) {
                        iIntValue = pages.intValue();
                    } else {
                        iIntValue = 1;
                    }
                    if (iIntValue > 1) {
                        CrimsonScrollsProvider$fetchChapters$fetchedPages$1 crimsonScrollsProvider$fetchChapters$fetchedPages$1 = new CrimsonScrollsProvider$fetchChapters$fetchedPages$1(CollectionsKt.toList(new IntRange(2, iIntValue)), crimsonScrollsProvider2, i, null);
                        c00491.L$0 = crimsonScrollsProvider2;
                        c00491.L$1 = mutableList;
                        c00491.I$0 = i;
                        c00491.label = 3;
                        objFetchChapterPage = CoroutineScopeKt.coroutineScope(crimsonScrollsProvider$fetchChapters$fetchedPages$1, c00491);
                        if (objFetchChapterPage == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        crimsonScrollsProvider3 = crimsonScrollsProvider2;
                        list = mutableList;
                        it = ((List) objFetchChapterPage).iterator();
                        while (it.hasNext()) {
                            crimsonChapterPage2 = (CrimsonChapterPage) ((Pair) it.next()).component2();
                            if (crimsonChapterPage2 != null) {
                                items = crimsonChapterPage2.getItems();
                            } else {
                                items = null;
                            }
                            list.addAll(crimsonScrollsProvider3.parseChapterItems(items));
                        }
                        mutableList = list;
                        crimsonScrollsProvider2 = crimsonScrollsProvider3;
                    }
                    list2 = CollectionsKt.toList(mutableList);
                    mutex2 = crimsonScrollsProvider2.chapterCacheMutex;
                    c00491.L$0 = crimsonScrollsProvider2;
                    c00491.L$1 = list2;
                    c00491.L$2 = mutex2;
                    c00491.I$0 = i;
                    c00491.label = 4;
                    if (mutex2.lock(null, c00491) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    crimsonScrollsProvider4 = crimsonScrollsProvider2;
                    mutex3 = mutex2;
                    list3 = list2;
                } else if (i2 == 3) {
                    i = c00491.I$0;
                    list = (List) c00491.L$1;
                    crimsonScrollsProvider3 = (CrimsonScrollsProvider) c00491.L$0;
                    ResultKt.throwOnFailure(objFetchChapterPage);
                    it = ((List) objFetchChapterPage).iterator();
                    while (it.hasNext()) {
                        crimsonChapterPage2 = (CrimsonChapterPage) ((Pair) it.next()).component2();
                        if (crimsonChapterPage2 != null) {
                            items = crimsonChapterPage2.getItems();
                        } else {
                            items = null;
                        }
                        list.addAll(crimsonScrollsProvider3.parseChapterItems(items));
                    }
                    mutableList = list;
                    crimsonScrollsProvider2 = crimsonScrollsProvider3;
                    list2 = CollectionsKt.toList(mutableList);
                    mutex2 = crimsonScrollsProvider2.chapterCacheMutex;
                    c00491.L$0 = crimsonScrollsProvider2;
                    c00491.L$1 = list2;
                    c00491.L$2 = mutex2;
                    c00491.I$0 = i;
                    c00491.label = 4;
                    if (mutex2.lock(null, c00491) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    crimsonScrollsProvider4 = crimsonScrollsProvider2;
                    mutex3 = mutex2;
                    list3 = list2;
                } else {
                    if (i2 != 4) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    i = c00491.I$0;
                    mutex3 = (Mutex) c00491.L$2;
                    list3 = (List) c00491.L$1;
                    crimsonScrollsProvider4 = (CrimsonScrollsProvider) c00491.L$0;
                    ResultKt.throwOnFailure(objFetchChapterPage);
                }
                try {
                    crimsonScrollsProvider4.chapterCache.put(Boxing.boxInt(i), new CachedChapters(System.currentTimeMillis(), list3));
                    Unit unit = Unit.INSTANCE;
                    return list3;
                } finally {
                    mutex3.unlock(null);
                }
            }
            CachedChapters cachedChapters = crimsonScrollsProvider.chapterCache.get(Boxing.boxInt(i));
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (cachedChapters != null && jCurrentTimeMillis - cachedChapters.getFetchedAt() < crimsonScrollsProvider.chapterCacheTtlMs) {
                List<ChapterData> chapters = cachedChapters.getChapters();
                mutex.unlock(null);
                return chapters;
            }
            Unit unit2 = Unit.INSTANCE;
            mutex.unlock(null);
            c00491.L$0 = crimsonScrollsProvider;
            c00491.L$1 = null;
            c00491.I$0 = i;
            c00491.label = 2;
            objFetchChapterPage = crimsonScrollsProvider.fetchChapterPage(i, 1, c00491);
            if (objFetchChapterPage == coroutine_suspended) {
                return coroutine_suspended;
            }
            crimsonScrollsProvider2 = crimsonScrollsProvider;
            crimsonChapterPage = (CrimsonChapterPage) objFetchChapterPage;
            if (crimsonChapterPage == null) {
                return CollectionsKt.emptyList();
            }
            mutableList = CollectionsKt.toMutableList((Collection) crimsonScrollsProvider2.parseChapterItems(crimsonChapterPage.getItems()));
            pages = crimsonChapterPage.getPages();
            if (pages != null) {
                iIntValue = pages.intValue();
            } else {
                iIntValue = 1;
            }
            if (iIntValue > 1) {
                CrimsonScrollsProvider$fetchChapters$fetchedPages$1 crimsonScrollsProvider$fetchChapters$fetchedPages$2 = new CrimsonScrollsProvider$fetchChapters$fetchedPages$1(CollectionsKt.toList(new IntRange(2, iIntValue)), crimsonScrollsProvider2, i, null);
                c00491.L$0 = crimsonScrollsProvider2;
                c00491.L$1 = mutableList;
                c00491.I$0 = i;
                c00491.label = 3;
                objFetchChapterPage = CoroutineScopeKt.coroutineScope(crimsonScrollsProvider$fetchChapters$fetchedPages$2, c00491);
                if (objFetchChapterPage == coroutine_suspended) {
                    return coroutine_suspended;
                }
                crimsonScrollsProvider3 = crimsonScrollsProvider2;
                list = mutableList;
                it = ((List) objFetchChapterPage).iterator();
                while (it.hasNext()) {
                    crimsonChapterPage2 = (CrimsonChapterPage) ((Pair) it.next()).component2();
                    if (crimsonChapterPage2 != null) {
                        items = crimsonChapterPage2.getItems();
                    } else {
                        items = null;
                    }
                    list.addAll(crimsonScrollsProvider3.parseChapterItems(items));
                }
                mutableList = list;
                crimsonScrollsProvider2 = crimsonScrollsProvider3;
            }
            list2 = CollectionsKt.toList(mutableList);
            mutex2 = crimsonScrollsProvider2.chapterCacheMutex;
            c00491.L$0 = crimsonScrollsProvider2;
            c00491.L$1 = list2;
            c00491.L$2 = mutex2;
            c00491.I$0 = i;
            c00491.label = 4;
            if (mutex2.lock(null, c00491) == coroutine_suspended) {
                return coroutine_suspended;
            }
            crimsonScrollsProvider4 = crimsonScrollsProvider2;
            mutex3 = mutex2;
            list3 = list2;
            crimsonScrollsProvider4.chapterCache.put(Boxing.boxInt(i), new CachedChapters(System.currentTimeMillis(), list3));
            Unit unit3 = Unit.INSTANCE;
            return list3;
        } catch (Throwable th) {
            mutex.unlock(null);
            throw th;
        }
    }

    /* JADX WARN: Code duplicated, block: B:100:0x027a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:39:0x0110  */
    /* JADX WARN: Code duplicated, block: B:41:0x0118  */
    /* JADX WARN: Code duplicated, block: B:42:0x011d  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C00501 c00501;
        String str2;
        Object obj;
        Object obj2;
        CrimsonScrollsProvider crimsonScrollsProvider;
        String strText;
        String string;
        Element elementSelectFirst;
        String strAttr;
        Element next;
        int iIntValue;
        String strAttr2;
        String str3;
        List list;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        CrimsonScrollsProvider crimsonScrollsProvider2;
        String strAttr3;
        Integer intOrNull;
        String strText2;
        Element elementSelectFirst2;
        String strText3;
        String strText4;
        String strText5;
        if (continuation instanceof C00501) {
            c00501 = (C00501) continuation;
            if ((c00501.label & Integer.MIN_VALUE) != 0) {
                c00501.label -= Integer.MIN_VALUE;
            } else {
                c00501 = new C00501(continuation);
            }
        } else {
            c00501 = new C00501(continuation);
        }
        Object objNewStreamResponse$default = c00501.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00501.label;
        if (i != 0) {
            if (i == 1) {
                String str9 = (String) c00501.L$1;
                CrimsonScrollsProvider crimsonScrollsProvider3 = (CrimsonScrollsProvider) c00501.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                crimsonScrollsProvider = crimsonScrollsProvider3;
                obj = objNewStreamResponse$default;
                str2 = str9;
            } else if (i == 2) {
                String str10 = (String) c00501.L$7;
                List list2 = (List) c00501.L$6;
                String str11 = (String) c00501.L$5;
                String str12 = (String) c00501.L$4;
                String str13 = (String) c00501.L$3;
                String str14 = (String) c00501.L$2;
                String str15 = (String) c00501.L$1;
                CrimsonScrollsProvider crimsonScrollsProvider4 = (CrimsonScrollsProvider) c00501.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                str7 = str15;
                crimsonScrollsProvider2 = crimsonScrollsProvider4;
                str8 = str14;
                str3 = str10;
                list = list2;
                str6 = str13;
                str4 = str11;
                str5 = str12;
                AnonymousClass2 anonymousClass2 = crimsonScrollsProvider2.new AnonymousClass2(str6, str5, str4, list, str3, null);
                c00501.L$0 = null;
                c00501.L$1 = null;
                c00501.L$2 = null;
                c00501.L$3 = null;
                c00501.L$4 = null;
                c00501.L$5 = null;
                c00501.L$6 = null;
                c00501.L$7 = null;
                c00501.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(crimsonScrollsProvider2, str8, str7, (List) objNewStreamResponse$default, false, anonymousClass2, c00501, 8, null);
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
        c00501.L$0 = this;
        str2 = str;
        c00501.L$1 = str2;
        c00501.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00501, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        crimsonScrollsProvider = this;
        Document document = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst3 = document.selectFirst("h1");
        if (elementSelectFirst3 == null || (strText = elementSelectFirst3.text()) == null || (string = StringsKt.trim((CharSequence) strText).toString()) == null) {
            return null;
        }
        Element elementSelectFirst4 = document.selectFirst(".cs-cover img");
        if (elementSelectFirst4 != null) {
            String strAttr4 = elementSelectFirst4.attr("data-src");
            if (strAttr4.length() == 0) {
                strAttr4 = elementSelectFirst4.attr("src");
            }
            String strAttr5 = strAttr4;
            if (strAttr5.length() == 0) {
                strAttr5 = elementSelectFirst4.attr("abs:data-src");
            }
            strAttr = strAttr5;
            if (strAttr == null) {
                elementSelectFirst = document.selectFirst("img.cover");
                if (elementSelectFirst != null) {
                    strAttr = elementSelectFirst.attr("src");
                } else {
                    strAttr = null;
                }
            }
        } else {
            elementSelectFirst = document.selectFirst("img.cover");
            if (elementSelectFirst != null) {
                strAttr = elementSelectFirst.attr("src");
            } else {
                strAttr = null;
            }
        }
        Element elementSelectFirst5 = document.selectFirst(".cs-about-synopsis .cs-prose, .cs-about-synopsis, #synopsis-full");
        String string2 = (elementSelectFirst5 == null || (strText5 = elementSelectFirst5.text()) == null) ? null : StringsKt.trim((CharSequence) strText5).toString();
        Elements elementsSelect = document.select(".cs-novel-details dl div, dl div");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Iterator<Element> it = elementsSelect.iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            Element elementSelectFirst6 = next.selectFirst("dt");
            if (elementSelectFirst6 != null && (strText4 = elementSelectFirst6.text()) != null) {
                if (StringsKt.equals(strText4, "Author", true)) {
                    break;
                }
            }
        }
        Element element = next;
        String string3 = (element == null || (elementSelectFirst2 = element.selectFirst("dd")) == null || (strText3 = elementSelectFirst2.text()) == null) ? null : StringsKt.trim((CharSequence) strText3).toString();
        Elements elementsSelect2 = document.select(".cs-detail-genres a, .cs-genre-chip");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        Elements elements = elementsSelect2;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
        Iterator<Element> it2 = elements.iterator();
        while (it2.hasNext()) {
            String strText6 = it2.next().text();
            Intrinsics.checkNotNullExpressionValue(strText6, "text(...)");
            arrayList.add(StringsKt.trim((CharSequence) strText6).toString());
        }
        ArrayList arrayList2 = arrayList;
        Element elementSelectFirst7 = document.selectFirst(".cs-cover-status, .cs-nsb-badge");
        String string4 = (elementSelectFirst7 == null || (strText2 = elementSelectFirst7.text()) == null) ? null : StringsKt.trim((CharSequence) strText2).toString();
        Element elementSelectFirst8 = document.selectFirst("[data-novel-chapters]");
        if (elementSelectFirst8 == null || (strAttr3 = elementSelectFirst8.attr("data-novel-chapters")) == null || (intOrNull = StringsKt.toIntOrNull(strAttr3)) == null) {
            Element elementSelectFirst9 = document.selectFirst("#chapter-list");
            Integer intOrNull2 = (elementSelectFirst9 == null || (strAttr2 = elementSelectFirst9.attr("data-novel")) == null) ? null : StringsKt.toIntOrNull(strAttr2);
            if (intOrNull2 == null) {
                return null;
            }
            iIntValue = intOrNull2.intValue();
        } else {
            iIntValue = intOrNull.intValue();
        }
        c00501.L$0 = crimsonScrollsProvider;
        c00501.L$1 = str2;
        c00501.L$2 = string;
        c00501.L$3 = strAttr;
        c00501.L$4 = string2;
        c00501.L$5 = string3;
        c00501.L$6 = arrayList2;
        c00501.L$7 = string4;
        c00501.label = 2;
        Object objFetchChapters = crimsonScrollsProvider.fetchChapters(iIntValue, c00501);
        if (objFetchChapters == obj2) {
            return obj2;
        }
        str3 = string4;
        list = arrayList2;
        str4 = string3;
        str5 = string2;
        str6 = strAttr;
        str7 = str2;
        objNewStreamResponse$default = objFetchChapters;
        CrimsonScrollsProvider crimsonScrollsProvider5 = crimsonScrollsProvider;
        str8 = string;
        crimsonScrollsProvider2 = crimsonScrollsProvider5;
        AnonymousClass2 anonymousClass3 = crimsonScrollsProvider2.new AnonymousClass2(str6, str5, str4, list, str3, null);
        c00501.L$0 = null;
        c00501.L$1 = null;
        c00501.L$2 = null;
        c00501.L$3 = null;
        c00501.L$4 = null;
        c00501.L$5 = null;
        c00501.L$6 = null;
        c00501.L$7 = null;
        c00501.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(crimsonScrollsProvider2, str8, str7, (List) objNewStreamResponse$default, false, anonymousClass3, c00501, 8, null);
        if (objNewStreamResponse$default == obj2) {
            return obj2;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider$load$2", f = "CrimsonScrollsProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $authorText;
        final /* synthetic */ String $cover;
        final /* synthetic */ List<String> $genresText;
        final /* synthetic */ String $rawStatus;
        final /* synthetic */ String $summaryText;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, String str3, List<String> list, String str4, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$summaryText = str2;
            this.$authorText = str3;
            this.$genresText = list;
            this.$rawStatus = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = CrimsonScrollsProvider.this.new AnonymousClass2(this.$cover, this.$summaryText, this.$authorText, this.$genresText, this.$rawStatus, continuation);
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
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(CrimsonScrollsProvider.this, this.$cover));
            streamResponse.setSynopsis(this.$summaryText);
            streamResponse.setAuthor(this.$authorText);
            streamResponse.setTags(this.$genresText);
            MainAPIKt.setStatus(streamResponse, this.$rawStatus);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00511 c00511;
        if (continuation instanceof C00511) {
            c00511 = (C00511) continuation;
            if ((c00511.label & Integer.MIN_VALUE) != 0) {
                c00511.label -= Integer.MIN_VALUE;
            } else {
                c00511 = new C00511(continuation);
            }
        } else {
            c00511 = new C00511(continuation);
        }
        Object obj = c00511.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00511.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c00511.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00511, 4094, null);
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
        Element elementSelectFirst = document.selectFirst("article.cs-reader");
        if (elementSelectFirst == null) {
            elementSelectFirst = document.selectFirst("#chapter-display");
        }
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select("header, nav, form, section, aside, figure, script, style, svg, ins, .cs-chapter-ad, .cs-home-ad, .cs-kofi-widget, .cs-copy-watermark, .cs-reader-bar, .cs-reader-tools, .cs-reader-nav-button, .cs-reader-toc, hr.cs-attrib-divider, div.cs-attrib, p.cs-chapter-attrib").remove();
        return elementSelectFirst.html();
    }
}
