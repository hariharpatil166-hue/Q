package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.JsonPointer;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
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
import com.lagradost.quicknovel.ReleaseStatus;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.time.Instant;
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
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlin.text.Typography;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.helper.HttpConnection;
import org.jsoup.nodes.Element;

/* JADX INFO: compiled from: FictionZoneProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0010\u0018\u00002\u00020\u0001:\u000e6789:;<=>?@ABCB\u0005¢\u0006\u0002\u0010\u0002J,\u0010\u001d\u001a\u00020\f2\u0006\u0010\u001e\u001a\u00020\f2\b\b\u0002\u0010\u001f\u001a\u00020\f2\n\b\u0002\u0010 \u001a\u0004\u0018\u00010!H\u0082@¢\u0006\u0002\u0010\"J\u0012\u0010#\u001a\u0004\u0018\u00010\f2\u0006\u0010$\u001a\u00020%H\u0002J\u0010\u0010&\u001a\u00020\f2\u0006\u0010$\u001a\u00020%H\u0002J\u0018\u0010'\u001a\u0004\u0018\u00010(2\u0006\u0010)\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010*J\u0018\u0010+\u001a\u0004\u0018\u00010\f2\u0006\u0010)\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010*J4\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020\b2\b\u0010/\u001a\u0004\u0018\u00010\f2\b\u00100\u001a\u0004\u0018\u00010\f2\b\u00101\u001a\u0004\u0018\u00010\fH\u0096@¢\u0006\u0002\u00102J\u001c\u00103\u001a\b\u0012\u0004\u0012\u0002040\u00192\u0006\u00105\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010*R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR#\u0010\u000f\u001a\n \u0011*\u0004\u0018\u00010\u00100\u00108BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0014\u0010\u0015\u001a\u0004\b\u0012\u0010\u0013R\u0014\u0010\u0016\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u000eR&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u001a0\u0019X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001c¨\u0006D"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "apiRequest", "pathWithQuery", "method", "bodyJson", "", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getCoverUrl", "novel", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;", "getNovelUrl", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "FZBrowseData", "FZBrowseResponse", "FZChapter", "FZChapterContent", "FZChapterContentResponse", "FZChapterListData", "FZChapterListResponse", "FZContributor", "FZNameItem", "FZNovel", "FZNovelDetails", "FZNovelDetailsResponse", "FZPagination", "PartyRequestBody", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class FictionZoneProvider extends MainAPI {
    private final String name = "Fiction Zone";
    private final String mainUrl = "https://fictionzone.net";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_fictionzone;
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Popular", "popular"), TuplesKt.to("Latest", "latest")});

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.FictionZoneProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FictionZoneProvider$apiRequest$1, reason: invalid class name */
    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FictionZoneProvider", f = "FictionZoneProvider.kt", i = {}, l = {146}, m = "apiRequest", n = {}, s = {})
    static final class AnonymousClass1 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FictionZoneProvider.this.apiRequest(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FictionZoneProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FictionZoneProvider", f = "FictionZoneProvider.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2}, l = {218, 234, 244, 282}, m = "load", n = {"this", "url", "isOmniportal", "this", "url", "details", "chaptersList", "novelId", "srcId", "srcKey", "isOmniportal", "page", "this", "url", "details", "chaptersList", "novelId", "isOmniportal"}, s = {"L$0", "L$1", "Z$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "Z$0", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "Z$0"})
    static final class C00641 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C00641(Continuation<? super C00641> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FictionZoneProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FictionZoneProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FictionZoneProvider", f = "FictionZoneProvider.kt", i = {0, 0}, l = {HttpStatusCodesKt.HTTP_TEMP_REDIRECT, 323}, m = "loadHtml", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00651 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00651(Continuation<? super C00651> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FictionZoneProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FictionZoneProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FictionZoneProvider", f = "FictionZoneProvider.kt", i = {0, 0}, l = {183}, m = "loadMainPage", n = {"this", "path"}, s = {"L$0", "L$1"})
    static final class C00661 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00661(Continuation<? super C00661> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FictionZoneProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FictionZoneProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FictionZoneProvider", f = "FictionZoneProvider.kt", i = {0}, l = {197}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00671 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00671(Continuation<? super C00671> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FictionZoneProvider.this.search(null, this);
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
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001BM\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0014\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0005\u0012\u0012\u0010\u0006\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00070\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0001¢\u0006\u0002\u0010\nJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\u0017\u0010\u0015\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0005HÆ\u0003J\u0015\u0010\u0016\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00070\u0007HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÆ\u0003JW\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0016\b\u0002\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u00052\u0014\b\u0002\u0010\u0006\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00070\u00072\b\b\u0002\u0010\b\u001a\u00020\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0001HÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u001eHÖ\u0001J\t\u0010\u001f\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0001¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u001d\u0010\u0006\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00070\u0007¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u001f\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006 "}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;", "", "path", "", "query", "", "headers", "", "method", "body", "(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;)V", "getBody", "()Ljava/lang/Object;", "getHeaders", "()Ljava/util/List;", "getMethod", "()Ljava/lang/String;", "getPath", "getQuery", "()Ljava/util/Map;", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class PartyRequestBody {
        private final Object body;
        private final List<List<String>> headers;
        private final String method;
        private final String path;
        private final Map<String, String> query;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ PartyRequestBody copy$default(PartyRequestBody partyRequestBody, String str, Map map, List list, String str2, Object obj, int i, Object obj2) {
            if ((i & 1) != 0) {
                str = partyRequestBody.path;
            }
            if ((i & 2) != 0) {
                map = partyRequestBody.query;
            }
            Map map2 = map;
            if ((i & 4) != 0) {
                list = partyRequestBody.headers;
            }
            List list2 = list;
            if ((i & 8) != 0) {
                str2 = partyRequestBody.method;
            }
            String str3 = str2;
            if ((i & 16) != 0) {
                obj = partyRequestBody.body;
            }
            return partyRequestBody.copy(str, map2, list2, str3, obj);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getPath() {
            return this.path;
        }

        public final Map<String, String> component2() {
            return this.query;
        }

        public final List<List<String>> component3() {
            return this.headers;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getMethod() {
            return this.method;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Object getBody() {
            return this.body;
        }

        public final PartyRequestBody copy(String path, Map<String, String> query, List<? extends List<String>> headers, String method, Object body) {
            Intrinsics.checkNotNullParameter(path, "path");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(method, "method");
            return new PartyRequestBody(path, query, headers, method, body);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PartyRequestBody)) {
                return false;
            }
            PartyRequestBody partyRequestBody = (PartyRequestBody) other;
            return Intrinsics.areEqual(this.path, partyRequestBody.path) && Intrinsics.areEqual(this.query, partyRequestBody.query) && Intrinsics.areEqual(this.headers, partyRequestBody.headers) && Intrinsics.areEqual(this.method, partyRequestBody.method) && Intrinsics.areEqual(this.body, partyRequestBody.body);
        }

        public int hashCode() {
            int iHashCode = this.path.hashCode() * 31;
            Map<String, String> map = this.query;
            int iHashCode2 = (((((iHashCode + (map == null ? 0 : map.hashCode())) * 31) + this.headers.hashCode()) * 31) + this.method.hashCode()) * 31;
            Object obj = this.body;
            return iHashCode2 + (obj != null ? obj.hashCode() : 0);
        }

        public String toString() {
            return "PartyRequestBody(path=" + this.path + ", query=" + this.query + ", headers=" + this.headers + ", method=" + this.method + ", body=" + this.body + ")";
        }

        /* JADX WARN: Multi-variable type inference failed */
        public PartyRequestBody(String path, Map<String, String> map, List<? extends List<String>> headers, String method, Object obj) {
            Intrinsics.checkNotNullParameter(path, "path");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(method, "method");
            this.path = path;
            this.query = map;
            this.headers = headers;
            this.method = method;
            this.body = obj;
        }

        public final String getPath() {
            return this.path;
        }

        public final Map<String, String> getQuery() {
            return this.query;
        }

        public final List<List<String>> getHeaders() {
            return this.headers;
        }

        public /* synthetic */ PartyRequestBody(String str, Map map, List list, String str2, Object obj, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, map, list, (i & 8) != 0 ? "GET" : str2, (i & 16) != 0 ? null : obj);
        }

        public final String getMethod() {
            return this.method;
        }

        public final Object getBody() {
            return this.body;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u001b\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B]\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u000bJ\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003HÆ\u0003Ji\u0010\u001d\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u001e\u001a\u00020\u001f2\b\u0010 \u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010!\u001a\u00020\"HÖ\u0001J\t\u0010#\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\rR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\rR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\rR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\rR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\r¨\u0006$"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;", "", "title", "", "slug", "sourceKey", "sourceId", "synopsis", "image", "coverImage", "coverImageUrl", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCoverImage", "()Ljava/lang/String;", "getCoverImageUrl", "getImage", "getSlug", "getSourceId", "getSourceKey", "getSynopsis", "getTitle", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class FZNovel {
        private final String coverImage;
        private final String coverImageUrl;
        private final String image;
        private final String slug;
        private final String sourceId;
        private final String sourceKey;
        private final String synopsis;
        private final String title;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSourceKey() {
            return this.sourceKey;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getSourceId() {
            return this.sourceId;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getSynopsis() {
            return this.synopsis;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getImage() {
            return this.image;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getCoverImage() {
            return this.coverImage;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getCoverImageUrl() {
            return this.coverImageUrl;
        }

        public final FZNovel copy(String title, String slug, @JsonProperty("source_key") String sourceKey, @JsonProperty("source_id") String sourceId, String synopsis, String image, @JsonProperty("cover_image") String coverImage, @JsonProperty("cover_image_url") String coverImageUrl) {
            return new FZNovel(title, slug, sourceKey, sourceId, synopsis, image, coverImage, coverImageUrl);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FZNovel)) {
                return false;
            }
            FZNovel fZNovel = (FZNovel) other;
            return Intrinsics.areEqual(this.title, fZNovel.title) && Intrinsics.areEqual(this.slug, fZNovel.slug) && Intrinsics.areEqual(this.sourceKey, fZNovel.sourceKey) && Intrinsics.areEqual(this.sourceId, fZNovel.sourceId) && Intrinsics.areEqual(this.synopsis, fZNovel.synopsis) && Intrinsics.areEqual(this.image, fZNovel.image) && Intrinsics.areEqual(this.coverImage, fZNovel.coverImage) && Intrinsics.areEqual(this.coverImageUrl, fZNovel.coverImageUrl);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.slug;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.sourceKey;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.sourceId;
            int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.synopsis;
            int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.image;
            int iHashCode6 = (iHashCode5 + (str6 == null ? 0 : str6.hashCode())) * 31;
            String str7 = this.coverImage;
            int iHashCode7 = (iHashCode6 + (str7 == null ? 0 : str7.hashCode())) * 31;
            String str8 = this.coverImageUrl;
            return iHashCode7 + (str8 != null ? str8.hashCode() : 0);
        }

        public String toString() {
            return "FZNovel(title=" + this.title + ", slug=" + this.slug + ", sourceKey=" + this.sourceKey + ", sourceId=" + this.sourceId + ", synopsis=" + this.synopsis + ", image=" + this.image + ", coverImage=" + this.coverImage + ", coverImageUrl=" + this.coverImageUrl + ")";
        }

        public FZNovel(String str, String str2, @JsonProperty("source_key") String str3, @JsonProperty("source_id") String str4, String str5, String str6, @JsonProperty("cover_image") String str7, @JsonProperty("cover_image_url") String str8) {
            this.title = str;
            this.slug = str2;
            this.sourceKey = str3;
            this.sourceId = str4;
            this.synopsis = str5;
            this.image = str6;
            this.coverImage = str7;
            this.coverImageUrl = str8;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getSourceKey() {
            return this.sourceKey;
        }

        public final String getSourceId() {
            return this.sourceId;
        }

        public final String getSynopsis() {
            return this.synopsis;
        }

        public final String getImage() {
            return this.image;
        }

        public final String getCoverImage() {
            return this.coverImage;
        }

        public final String getCoverImageUrl() {
            return this.coverImageUrl;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0011\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B'\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\u0002\u0010\u0007J\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\fJ\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\fJ\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\tJ2\u0010\u0012\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0006HÆ\u0001¢\u0006\u0002\u0010\u0013J\u0013\u0010\u0014\u001a\u00020\u00062\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\n\u001a\u0004\b\b\u0010\tR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\r\u001a\u0004\b\u000b\u0010\fR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\r\u001a\u0004\b\u000e\u0010\f¨\u0006\u0019"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;", "", "page", "", "totalPages", "hasNext", "", "(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)V", "getHasNext", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "getPage", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getTotalPages", "component1", "component2", "component3", "copy", "(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;", "equals", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZPagination {
        private final Boolean hasNext;
        private final Integer page;
        private final Integer totalPages;

        public static /* synthetic */ FZPagination copy$default(FZPagination fZPagination, Integer num, Integer num2, Boolean bool, int i, Object obj) {
            if ((i & 1) != 0) {
                num = fZPagination.page;
            }
            if ((i & 2) != 0) {
                num2 = fZPagination.totalPages;
            }
            if ((i & 4) != 0) {
                bool = fZPagination.hasNext;
            }
            return fZPagination.copy(num, num2, bool);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Integer getPage() {
            return this.page;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Integer getTotalPages() {
            return this.totalPages;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Boolean getHasNext() {
            return this.hasNext;
        }

        public final FZPagination copy(Integer page, @JsonProperty("total_pages") Integer totalPages, @JsonProperty("has_next") Boolean hasNext) {
            return new FZPagination(page, totalPages, hasNext);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FZPagination)) {
                return false;
            }
            FZPagination fZPagination = (FZPagination) other;
            return Intrinsics.areEqual(this.page, fZPagination.page) && Intrinsics.areEqual(this.totalPages, fZPagination.totalPages) && Intrinsics.areEqual(this.hasNext, fZPagination.hasNext);
        }

        public int hashCode() {
            Integer num = this.page;
            int iHashCode = (num == null ? 0 : num.hashCode()) * 31;
            Integer num2 = this.totalPages;
            int iHashCode2 = (iHashCode + (num2 == null ? 0 : num2.hashCode())) * 31;
            Boolean bool = this.hasNext;
            return iHashCode2 + (bool != null ? bool.hashCode() : 0);
        }

        public String toString() {
            return "FZPagination(page=" + this.page + ", totalPages=" + this.totalPages + ", hasNext=" + this.hasNext + ")";
        }

        public FZPagination(Integer num, @JsonProperty("total_pages") Integer num2, @JsonProperty("has_next") Boolean bool) {
            this.page = num;
            this.totalPages = num2;
            this.hasNext = bool;
        }

        public final Integer getPage() {
            return this.page;
        }

        public final Integer getTotalPages() {
            return this.totalPages;
        }

        public final Boolean getHasNext() {
            return this.hasNext;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B/\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\u000e\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0002\u0010\bJ\u0011\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0007HÆ\u0003J9\u0010\u0011\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0019\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0019"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;", "", "novels", "", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;", "results", "pagination", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;", "(Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)V", "getNovels", "()Ljava/util/List;", "getPagination", "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;", "getResults", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZBrowseData {
        private final List<FZNovel> novels;
        private final FZPagination pagination;
        private final List<FZNovel> results;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ FZBrowseData copy$default(FZBrowseData fZBrowseData, List list, List list2, FZPagination fZPagination, int i, Object obj) {
            if ((i & 1) != 0) {
                list = fZBrowseData.novels;
            }
            if ((i & 2) != 0) {
                list2 = fZBrowseData.results;
            }
            if ((i & 4) != 0) {
                fZPagination = fZBrowseData.pagination;
            }
            return fZBrowseData.copy(list, list2, fZPagination);
        }

        public final List<FZNovel> component1() {
            return this.novels;
        }

        public final List<FZNovel> component2() {
            return this.results;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final FZPagination getPagination() {
            return this.pagination;
        }

        public final FZBrowseData copy(List<FZNovel> novels, List<FZNovel> results, FZPagination pagination) {
            return new FZBrowseData(novels, results, pagination);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FZBrowseData)) {
                return false;
            }
            FZBrowseData fZBrowseData = (FZBrowseData) other;
            return Intrinsics.areEqual(this.novels, fZBrowseData.novels) && Intrinsics.areEqual(this.results, fZBrowseData.results) && Intrinsics.areEqual(this.pagination, fZBrowseData.pagination);
        }

        public int hashCode() {
            List<FZNovel> list = this.novels;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            List<FZNovel> list2 = this.results;
            int iHashCode2 = (iHashCode + (list2 == null ? 0 : list2.hashCode())) * 31;
            FZPagination fZPagination = this.pagination;
            return iHashCode2 + (fZPagination != null ? fZPagination.hashCode() : 0);
        }

        public String toString() {
            return "FZBrowseData(novels=" + this.novels + ", results=" + this.results + ", pagination=" + this.pagination + ")";
        }

        public FZBrowseData(List<FZNovel> list, List<FZNovel> list2, FZPagination fZPagination) {
            this.novels = list;
            this.results = list2;
            this.pagination = fZPagination;
        }

        public final List<FZNovel> getNovels() {
            return this.novels;
        }

        public final List<FZNovel> getResults() {
            return this.results;
        }

        public final FZPagination getPagination() {
            return this.pagination;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;", "", "data", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;", "(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;)V", "getData", "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZBrowseResponse {
        private final FZBrowseData data;

        public static /* synthetic */ FZBrowseResponse copy$default(FZBrowseResponse fZBrowseResponse, FZBrowseData fZBrowseData, int i, Object obj) {
            if ((i & 1) != 0) {
                fZBrowseData = fZBrowseResponse.data;
            }
            return fZBrowseResponse.copy(fZBrowseData);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final FZBrowseData getData() {
            return this.data;
        }

        public final FZBrowseResponse copy(FZBrowseData data) {
            return new FZBrowseResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof FZBrowseResponse) && Intrinsics.areEqual(this.data, ((FZBrowseResponse) other).data);
        }

        public int hashCode() {
            FZBrowseData fZBrowseData = this.data;
            if (fZBrowseData == null) {
                return 0;
            }
            return fZBrowseData.hashCode();
        }

        public String toString() {
            return "FZBrowseResponse(data=" + this.data + ")";
        }

        public FZBrowseResponse(FZBrowseData fZBrowseData) {
            this.data = fZBrowseData;
        }

        public final FZBrowseData getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;", "", "displayName", "", "(Ljava/lang/String;)V", "getDisplayName", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZContributor {
        private final String displayName;

        public static /* synthetic */ FZContributor copy$default(FZContributor fZContributor, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = fZContributor.displayName;
            }
            return fZContributor.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getDisplayName() {
            return this.displayName;
        }

        public final FZContributor copy(@JsonProperty("display_name") String displayName) {
            return new FZContributor(displayName);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof FZContributor) && Intrinsics.areEqual(this.displayName, ((FZContributor) other).displayName);
        }

        public int hashCode() {
            String str = this.displayName;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "FZContributor(displayName=" + this.displayName + ")";
        }

        public FZContributor(@JsonProperty("display_name") String str) {
            this.displayName = str;
        }

        public final String getDisplayName() {
            return this.displayName;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;", "", "name", "", "(Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZNameItem {
        private final String name;

        public static /* synthetic */ FZNameItem copy$default(FZNameItem fZNameItem, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = fZNameItem.name;
            }
            return fZNameItem.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        public final FZNameItem copy(String name) {
            return new FZNameItem(name);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof FZNameItem) && Intrinsics.areEqual(this.name, ((FZNameItem) other).name);
        }

        public int hashCode() {
            String str = this.name;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "FZNameItem(name=" + this.name + ")";
        }

        public FZNameItem(String str) {
            this.name = str;
        }

        public final String getName() {
            return this.name;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u001b\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B}\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0001\u0012\b\u0010\u0003\u001a\u0004\u0018\u00010\u0004\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0004\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0001\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0004\u0012\n\b\u0001\u0010\b\u001a\u0004\u0018\u00010\u0004\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0004\u0012\u000e\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000b\u0012\u000e\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b\u0012\u000e\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b¢\u0006\u0002\u0010\u0010J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0001HÆ\u0003J\u0011\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000bHÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0004HÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0004HÆ\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0001HÆ\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0004HÆ\u0003J\u000b\u0010$\u001a\u0004\u0018\u00010\u0004HÆ\u0003J\u000b\u0010%\u001a\u0004\u0018\u00010\u0004HÆ\u0003J\u0011\u0010&\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000bHÆ\u0003J\u0011\u0010'\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000bHÆ\u0003J\u0093\u0001\u0010(\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00012\n\b\u0002\u0010\u0003\u001a\u0004\u0018\u00010\u00042\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00042\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00042\n\b\u0003\u0010\b\u001a\u0004\u0018\u00010\u00042\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00042\u0010\b\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000b2\u0010\b\u0002\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b2\u0010\b\u0002\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000bHÆ\u0001J\u0013\u0010)\u001a\u00020*2\b\u0010+\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010,\u001a\u00020-HÖ\u0001J\t\u0010.\u001a\u00020\u0004HÖ\u0001R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0019\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0012R\u0019\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0014R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0001¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0012R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0001¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0018R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0012R\u0019\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0014R\u0013\u0010\u0003\u001a\u0004\u0018\u00010\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0012¨\u0006/"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;", "", "id", "title", "", "synopsis", NotificationCompat.CATEGORY_STATUS, "image", "coverImage", "author", "contributors", "", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;", "genres", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;", "tags", "(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V", "getAuthor", "()Ljava/lang/String;", "getContributors", "()Ljava/util/List;", "getCoverImage", "getGenres", "getId", "()Ljava/lang/Object;", "getImage", "getStatus", "getSynopsis", "getTags", "getTitle", "component1", "component10", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZNovelDetails {
        private final String author;
        private final List<FZContributor> contributors;
        private final String coverImage;
        private final List<FZNameItem> genres;
        private final Object id;
        private final String image;
        private final Object status;
        private final String synopsis;
        private final List<FZNameItem> tags;
        private final String title;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Object getId() {
            return this.id;
        }

        public final List<FZNameItem> component10() {
            return this.tags;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSynopsis() {
            return this.synopsis;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Object getStatus() {
            return this.status;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getImage() {
            return this.image;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getCoverImage() {
            return this.coverImage;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getAuthor() {
            return this.author;
        }

        public final List<FZContributor> component8() {
            return this.contributors;
        }

        public final List<FZNameItem> component9() {
            return this.genres;
        }

        public final FZNovelDetails copy(Object id, String title, String synopsis, Object status, String image, @JsonProperty("cover_image") String coverImage, String author, List<FZContributor> contributors, List<FZNameItem> genres, List<FZNameItem> tags) {
            return new FZNovelDetails(id, title, synopsis, status, image, coverImage, author, contributors, genres, tags);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FZNovelDetails)) {
                return false;
            }
            FZNovelDetails fZNovelDetails = (FZNovelDetails) other;
            return Intrinsics.areEqual(this.id, fZNovelDetails.id) && Intrinsics.areEqual(this.title, fZNovelDetails.title) && Intrinsics.areEqual(this.synopsis, fZNovelDetails.synopsis) && Intrinsics.areEqual(this.status, fZNovelDetails.status) && Intrinsics.areEqual(this.image, fZNovelDetails.image) && Intrinsics.areEqual(this.coverImage, fZNovelDetails.coverImage) && Intrinsics.areEqual(this.author, fZNovelDetails.author) && Intrinsics.areEqual(this.contributors, fZNovelDetails.contributors) && Intrinsics.areEqual(this.genres, fZNovelDetails.genres) && Intrinsics.areEqual(this.tags, fZNovelDetails.tags);
        }

        public int hashCode() {
            Object obj = this.id;
            int iHashCode = (obj == null ? 0 : obj.hashCode()) * 31;
            String str = this.title;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.synopsis;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            Object obj2 = this.status;
            int iHashCode4 = (iHashCode3 + (obj2 == null ? 0 : obj2.hashCode())) * 31;
            String str3 = this.image;
            int iHashCode5 = (iHashCode4 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.coverImage;
            int iHashCode6 = (iHashCode5 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.author;
            int iHashCode7 = (iHashCode6 + (str5 == null ? 0 : str5.hashCode())) * 31;
            List<FZContributor> list = this.contributors;
            int iHashCode8 = (iHashCode7 + (list == null ? 0 : list.hashCode())) * 31;
            List<FZNameItem> list2 = this.genres;
            int iHashCode9 = (iHashCode8 + (list2 == null ? 0 : list2.hashCode())) * 31;
            List<FZNameItem> list3 = this.tags;
            return iHashCode9 + (list3 != null ? list3.hashCode() : 0);
        }

        public String toString() {
            return "FZNovelDetails(id=" + this.id + ", title=" + this.title + ", synopsis=" + this.synopsis + ", status=" + this.status + ", image=" + this.image + ", coverImage=" + this.coverImage + ", author=" + this.author + ", contributors=" + this.contributors + ", genres=" + this.genres + ", tags=" + this.tags + ")";
        }

        public FZNovelDetails(Object obj, String str, String str2, Object obj2, String str3, @JsonProperty("cover_image") String str4, String str5, List<FZContributor> list, List<FZNameItem> list2, List<FZNameItem> list3) {
            this.id = obj;
            this.title = str;
            this.synopsis = str2;
            this.status = obj2;
            this.image = str3;
            this.coverImage = str4;
            this.author = str5;
            this.contributors = list;
            this.genres = list2;
            this.tags = list3;
        }

        public final Object getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSynopsis() {
            return this.synopsis;
        }

        public final Object getStatus() {
            return this.status;
        }

        public final String getImage() {
            return this.image;
        }

        public final String getCoverImage() {
            return this.coverImage;
        }

        public final String getAuthor() {
            return this.author;
        }

        public final List<FZContributor> getContributors() {
            return this.contributors;
        }

        public final List<FZNameItem> getGenres() {
            return this.genres;
        }

        public final List<FZNameItem> getTags() {
            return this.tags;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0001¢\u0006\u0002\u0010\u0003J\u000b\u0010\u0006\u001a\u0004\u0018\u00010\u0001HÆ\u0003J\u0015\u0010\u0007\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0001HÆ\u0001J\u0013\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000b\u001a\u00020\fHÖ\u0001J\t\u0010\r\u001a\u00020\u000eHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0001¢\u0006\b\n\u0000\u001a\u0004\b\u0004\u0010\u0005¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;", "", "data", "(Ljava/lang/Object;)V", "getData", "()Ljava/lang/Object;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZNovelDetailsResponse {
        private final Object data;

        public static /* synthetic */ FZNovelDetailsResponse copy$default(FZNovelDetailsResponse fZNovelDetailsResponse, Object obj, int i, Object obj2) {
            if ((i & 1) != 0) {
                obj = fZNovelDetailsResponse.data;
            }
            return fZNovelDetailsResponse.copy(obj);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Object getData() {
            return this.data;
        }

        public final FZNovelDetailsResponse copy(Object data) {
            return new FZNovelDetailsResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof FZNovelDetailsResponse) && Intrinsics.areEqual(this.data, ((FZNovelDetailsResponse) other).data);
        }

        public int hashCode() {
            Object obj = this.data;
            if (obj == null) {
                return 0;
            }
            return obj.hashCode();
        }

        public String toString() {
            return "FZNovelDetailsResponse(data=" + this.data + ")";
        }

        public FZNovelDetailsResponse(Object obj) {
            this.data = obj;
        }

        public final Object getData() {
            return this.data;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B3\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0001\u0012\n\b\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\bJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÆ\u0003J\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\fJ\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J>\u0010\u0015\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00012\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u0016J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0001¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\r\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000f¨\u0006\u001d"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;", "", "title", "", "chapterId", "chapterNumber", "", "publishedDate", "(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Double;Ljava/lang/String;)V", "getChapterId", "()Ljava/lang/Object;", "getChapterNumber", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getPublishedDate", "()Ljava/lang/String;", "getTitle", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Double;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class FZChapter {
        private final Object chapterId;
        private final Double chapterNumber;
        private final String publishedDate;
        private final String title;

        public static /* synthetic */ FZChapter copy$default(FZChapter fZChapter, String str, Object obj, Double d, String str2, int i, Object obj2) {
            if ((i & 1) != 0) {
                str = fZChapter.title;
            }
            if ((i & 2) != 0) {
                obj = fZChapter.chapterId;
            }
            if ((i & 4) != 0) {
                d = fZChapter.chapterNumber;
            }
            if ((i & 8) != 0) {
                str2 = fZChapter.publishedDate;
            }
            return fZChapter.copy(str, obj, d, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Object getChapterId() {
            return this.chapterId;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Double getChapterNumber() {
            return this.chapterNumber;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getPublishedDate() {
            return this.publishedDate;
        }

        public final FZChapter copy(String title, @JsonProperty("chapter_id") Object chapterId, @JsonProperty("chapter_number") Double chapterNumber, @JsonProperty("published_date") String publishedDate) {
            return new FZChapter(title, chapterId, chapterNumber, publishedDate);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FZChapter)) {
                return false;
            }
            FZChapter fZChapter = (FZChapter) other;
            return Intrinsics.areEqual(this.title, fZChapter.title) && Intrinsics.areEqual(this.chapterId, fZChapter.chapterId) && Intrinsics.areEqual((Object) this.chapterNumber, (Object) fZChapter.chapterNumber) && Intrinsics.areEqual(this.publishedDate, fZChapter.publishedDate);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            Object obj = this.chapterId;
            int iHashCode2 = (iHashCode + (obj == null ? 0 : obj.hashCode())) * 31;
            Double d = this.chapterNumber;
            int iHashCode3 = (iHashCode2 + (d == null ? 0 : d.hashCode())) * 31;
            String str2 = this.publishedDate;
            return iHashCode3 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "FZChapter(title=" + this.title + ", chapterId=" + this.chapterId + ", chapterNumber=" + this.chapterNumber + ", publishedDate=" + this.publishedDate + ")";
        }

        public FZChapter(String str, @JsonProperty("chapter_id") Object obj, @JsonProperty("chapter_number") Double d, @JsonProperty("published_date") String str2) {
            this.title = str;
            this.chapterId = obj;
            this.chapterNumber = d;
            this.publishedDate = str2;
        }

        public final String getTitle() {
            return this.title;
        }

        public final Object getChapterId() {
            return this.chapterId;
        }

        public final Double getChapterNumber() {
            return this.chapterNumber;
        }

        public final String getPublishedDate() {
            return this.publishedDate;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B7\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u0012\b\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\u0002\u0010\nJ\u0011\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\tHÆ\u0003J?\u0010\u0016\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\tHÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0006HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010¨\u0006\u001d"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;", "", "chapters", "", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;", "sourceId", "", "sourceKey", "pagination", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;", "(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)V", "getChapters", "()Ljava/util/List;", "getPagination", "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;", "getSourceId", "()Ljava/lang/String;", "getSourceKey", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZChapterListData {
        private final List<FZChapter> chapters;
        private final FZPagination pagination;
        private final String sourceId;
        private final String sourceKey;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ FZChapterListData copy$default(FZChapterListData fZChapterListData, List list, String str, String str2, FZPagination fZPagination, int i, Object obj) {
            if ((i & 1) != 0) {
                list = fZChapterListData.chapters;
            }
            if ((i & 2) != 0) {
                str = fZChapterListData.sourceId;
            }
            if ((i & 4) != 0) {
                str2 = fZChapterListData.sourceKey;
            }
            if ((i & 8) != 0) {
                fZPagination = fZChapterListData.pagination;
            }
            return fZChapterListData.copy(list, str, str2, fZPagination);
        }

        public final List<FZChapter> component1() {
            return this.chapters;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSourceId() {
            return this.sourceId;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSourceKey() {
            return this.sourceKey;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final FZPagination getPagination() {
            return this.pagination;
        }

        public final FZChapterListData copy(List<FZChapter> chapters, @JsonProperty("source_id") String sourceId, @JsonProperty("source_key") String sourceKey, FZPagination pagination) {
            return new FZChapterListData(chapters, sourceId, sourceKey, pagination);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FZChapterListData)) {
                return false;
            }
            FZChapterListData fZChapterListData = (FZChapterListData) other;
            return Intrinsics.areEqual(this.chapters, fZChapterListData.chapters) && Intrinsics.areEqual(this.sourceId, fZChapterListData.sourceId) && Intrinsics.areEqual(this.sourceKey, fZChapterListData.sourceKey) && Intrinsics.areEqual(this.pagination, fZChapterListData.pagination);
        }

        public int hashCode() {
            List<FZChapter> list = this.chapters;
            int iHashCode = (list == null ? 0 : list.hashCode()) * 31;
            String str = this.sourceId;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.sourceKey;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            FZPagination fZPagination = this.pagination;
            return iHashCode3 + (fZPagination != null ? fZPagination.hashCode() : 0);
        }

        public String toString() {
            return "FZChapterListData(chapters=" + this.chapters + ", sourceId=" + this.sourceId + ", sourceKey=" + this.sourceKey + ", pagination=" + this.pagination + ")";
        }

        public FZChapterListData(List<FZChapter> list, @JsonProperty("source_id") String str, @JsonProperty("source_key") String str2, FZPagination fZPagination) {
            this.chapters = list;
            this.sourceId = str;
            this.sourceKey = str2;
            this.pagination = fZPagination;
        }

        public final List<FZChapter> getChapters() {
            return this.chapters;
        }

        public final String getSourceId() {
            return this.sourceId;
        }

        public final String getSourceKey() {
            return this.sourceKey;
        }

        public final FZPagination getPagination() {
            return this.pagination;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;", "", "data", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;", "(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;)V", "getData", "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZChapterListResponse {
        private final FZChapterListData data;

        public static /* synthetic */ FZChapterListResponse copy$default(FZChapterListResponse fZChapterListResponse, FZChapterListData fZChapterListData, int i, Object obj) {
            if ((i & 1) != 0) {
                fZChapterListData = fZChapterListResponse.data;
            }
            return fZChapterListResponse.copy(fZChapterListData);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final FZChapterListData getData() {
            return this.data;
        }

        public final FZChapterListResponse copy(FZChapterListData data) {
            return new FZChapterListResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof FZChapterListResponse) && Intrinsics.areEqual(this.data, ((FZChapterListResponse) other).data);
        }

        public int hashCode() {
            FZChapterListData fZChapterListData = this.data;
            if (fZChapterListData == null) {
                return 0;
            }
            return fZChapterListData.hashCode();
        }

        public String toString() {
            return "FZChapterListResponse(data=" + this.data + ")";
        }

        public FZChapterListResponse(FZChapterListData fZChapterListData) {
            this.data = fZChapterListData;
        }

        public final FZChapterListData getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;", "", "content", "", "(Ljava/lang/String;)V", "getContent", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZChapterContent {
        private final String content;

        public static /* synthetic */ FZChapterContent copy$default(FZChapterContent fZChapterContent, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = fZChapterContent.content;
            }
            return fZChapterContent.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getContent() {
            return this.content;
        }

        public final FZChapterContent copy(String content) {
            return new FZChapterContent(content);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof FZChapterContent) && Intrinsics.areEqual(this.content, ((FZChapterContent) other).content);
        }

        public int hashCode() {
            String str = this.content;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "FZChapterContent(content=" + this.content + ")";
        }

        public FZChapterContent(String str) {
            this.content = str;
        }

        public final String getContent() {
            return this.content;
        }
    }

    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0019\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\u0006J\u0010\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\nJ\u000b\u0010\r\u001a\u0004\u0018\u00010\u0005HÆ\u0003J&\u0010\u000e\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\u000fJ\u0013\u0010\u0010\u001a\u00020\u00032\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\u000b\u001a\u0004\b\t\u0010\n¨\u0006\u0016"}, d2 = {"Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;", "", "success", "", "data", "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;", "(Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;)V", "getData", "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;", "getSuccess", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "component1", "component2", "copy", "(Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class FZChapterContentResponse {
        private final FZChapterContent data;
        private final Boolean success;

        public static /* synthetic */ FZChapterContentResponse copy$default(FZChapterContentResponse fZChapterContentResponse, Boolean bool, FZChapterContent fZChapterContent, int i, Object obj) {
            if ((i & 1) != 0) {
                bool = fZChapterContentResponse.success;
            }
            if ((i & 2) != 0) {
                fZChapterContent = fZChapterContentResponse.data;
            }
            return fZChapterContentResponse.copy(bool, fZChapterContent);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Boolean getSuccess() {
            return this.success;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final FZChapterContent getData() {
            return this.data;
        }

        public final FZChapterContentResponse copy(Boolean success, FZChapterContent data) {
            return new FZChapterContentResponse(success, data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FZChapterContentResponse)) {
                return false;
            }
            FZChapterContentResponse fZChapterContentResponse = (FZChapterContentResponse) other;
            return Intrinsics.areEqual(this.success, fZChapterContentResponse.success) && Intrinsics.areEqual(this.data, fZChapterContentResponse.data);
        }

        public int hashCode() {
            Boolean bool = this.success;
            int iHashCode = (bool == null ? 0 : bool.hashCode()) * 31;
            FZChapterContent fZChapterContent = this.data;
            return iHashCode + (fZChapterContent != null ? fZChapterContent.hashCode() : 0);
        }

        public String toString() {
            return "FZChapterContentResponse(success=" + this.success + ", data=" + this.data + ")";
        }

        public FZChapterContentResponse(Boolean bool, FZChapterContent fZChapterContent) {
            this.success = bool;
            this.data = fZChapterContent;
        }

        public final Boolean getSuccess() {
            return this.success;
        }

        public final FZChapterContent getData() {
            return this.data;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public final Object apiRequest(String str, String str2, Object obj, Continuation<? super String> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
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
        Object obj2 = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj2);
            String strSubstringBefore$default = StringsKt.substringBefore$default(str, '?', (String) null, 2, (Object) null);
            String strSubstringAfter = StringsKt.substringAfter(str, '?', "");
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            String str3 = strSubstringAfter;
            if (str3.length() > 0) {
                for (String str4 : StringsKt.split$default((CharSequence) str3, new char[]{Typography.amp}, false, 0, 6, (Object) null)) {
                    if (str4.length() > 0) {
                        String strSubstringBefore$default2 = StringsKt.substringBefore$default(str4, '=', (String) null, 2, (Object) null);
                        String strDecode = URLDecoder.decode(StringsKt.substringAfter(str4, '=', ""), "UTF-8");
                        Intrinsics.checkNotNull(strDecode);
                        linkedHashMap.put(strSubstringBefore$default2, strDecode);
                    }
                }
            }
            String string = Instant.now().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            PartyRequestBody partyRequestBody = new PartyRequestBody(strSubstringBefore$default, linkedHashMap.isEmpty() ^ true ? linkedHashMap : null, CollectionsKt.listOf((Object[]) new List[]{CollectionsKt.listOf((Object[]) new String[]{"content-type", "application/json"}), CollectionsKt.listOf((Object[]) new String[]{"x-request-time", string})}), str2, obj);
            Requests app = MainActivity.INSTANCE.getApp();
            String str5 = getMainUrl() + "/api/__api_party/fictionzone";
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to(HttpConnection.CONTENT_TYPE, "application/json"), TuplesKt.to("Accept", "application/json"));
            anonymousClass1.label = 1;
            Object objPost$default = Requests.post$default(app, str5, mapMapOf, null, null, null, null, null, partyRequestBody, null, false, 0, null, 0L, null, false, null, anonymousClass1, 65404, null);
            if (objPost$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj2 = objPost$default;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj2);
        }
        return ((NiceResponse) obj2).getText();
    }

    static /* synthetic */ Object apiRequest$default(FictionZoneProvider fictionZoneProvider, String str, String str2, Object obj, Continuation continuation, int i, Object obj2) {
        if ((i & 2) != 0) {
            str2 = "GET";
        }
        if ((i & 4) != 0) {
            obj = null;
        }
        return fictionZoneProvider.apiRequest(str, str2, obj, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:14:0x0028  */
    /* JADX WARN: Code duplicated, block: B:16:0x002b  */
    /* JADX WARN: Code duplicated, block: B:18:0x0031  */
    /* JADX WARN: Code duplicated, block: B:21:0x003d  */
    /* JADX WARN: Code duplicated, block: B:23:0x0040  */
    /* JADX WARN: Code duplicated, block: B:25:0x0043 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:9:0x0016  */
    public final String getCoverUrl(FZNovel novel) {
        String coverImageUrl;
        String image = novel.getImage();
        if (image == null) {
            image = novel.getCoverImage();
            if (image != null || !(!StringsKt.isBlank(image))) {
                image = null;
            }
            if (image == null) {
                coverImageUrl = novel.getCoverImageUrl();
                if (coverImageUrl != null) {
                    if (!(!StringsKt.isBlank(coverImageUrl))) {
                        coverImageUrl = null;
                    }
                    image = coverImageUrl;
                } else {
                    image = null;
                }
                if (image == null) {
                    return null;
                }
            }
        } else {
            if (!(!StringsKt.isBlank(image))) {
                image = null;
            }
            if (image == null) {
                image = novel.getCoverImage();
                if (image != null) {
                    image = null;
                } else {
                    image = null;
                }
                if (image == null) {
                    coverImageUrl = novel.getCoverImageUrl();
                    if (coverImageUrl != null) {
                        if (!(!StringsKt.isBlank(coverImageUrl))) {
                            coverImageUrl = null;
                        }
                        image = coverImageUrl;
                    } else {
                        image = null;
                    }
                    if (image == null) {
                        return null;
                    }
                }
            }
        }
        return StringsKt.startsWith$default(image, "http", false, 2, (Object) null) ? image : "https://cdn.fictionzone.net/insecure/rs:fill:165:250/" + image + ".webp";
    }

    private final String getNovelUrl(FZNovel novel) {
        String str;
        String slug = novel.getSlug();
        String sourceKey = novel.getSourceKey();
        String sourceId = novel.getSourceId();
        String str2 = slug;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            return getMainUrl() + "/novel/" + slug;
        }
        String str3 = sourceKey;
        return (str3 == null || StringsKt.isBlank(str3) || (str = sourceId) == null || StringsKt.isBlank(str)) ? getMainUrl() + "/novel/unknown" : getMainUrl() + "/omniportal/" + sourceId + "/" + sourceKey;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00661 c00661;
        String str4;
        final FictionZoneProvider fictionZoneProvider;
        if (continuation instanceof C00661) {
            c00661 = (C00661) continuation;
            if ((c00661.label & Integer.MIN_VALUE) != 0) {
                c00661.label -= Integer.MIN_VALUE;
            } else {
                c00661 = new C00661(continuation);
            }
        } else {
            c00661 = new C00661(continuation);
        }
        C00661 c00662 = c00661;
        Object objApiRequest$default = c00662.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00662.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(objApiRequest$default);
            str4 = "/platform/browse?page=" + i + "&page_size=20&sort_by=" + (Intrinsics.areEqual(str2, "latest") ? "created_at" : "bookmark_count") + "&sort_order=desc&include_genres=true";
            c00662.L$0 = this;
            c00662.L$1 = str4;
            c00662.label = 1;
            objApiRequest$default = apiRequest$default(this, str4, null, null, c00662, 6, null);
            if (objApiRequest$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            fictionZoneProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00662.L$1;
            fictionZoneProvider = (FictionZoneProvider) c00662.L$0;
            ResultKt.throwOnFailure(objApiRequest$default);
        }
        FZBrowseData data = ((FZBrowseResponse) fictionZoneProvider.getMapper().readValue((String) objApiRequest$default, FZBrowseResponse.class)).getData();
        List<FZNovel> novels = data != null ? data.getNovels() : null;
        if (novels == null) {
            novels = CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        for (final FZNovel fZNovel : novels) {
            String title = fZNovel.getTitle();
            SearchResponse searchResponseNewSearchResponse$default = title == null ? null : MainAPIKt.newSearchResponse$default(fictionZoneProvider, title, fictionZoneProvider.getNovelUrl(fZNovel), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FictionZoneProvider$loadMainPage$list$1$1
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
                    FictionZoneProvider fictionZoneProvider2 = this.this$0;
                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(fictionZoneProvider2, fictionZoneProvider2.getCoverUrl(fZNovel)));
                }
            }, 4, null);
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(fictionZoneProvider.getMainUrl() + str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x008f  */
    /* JADX WARN: Code duplicated, block: B:29:0x0095  */
    /* JADX WARN: Code duplicated, block: B:30:0x009b  */
    /* JADX WARN: Code duplicated, block: B:32:0x009e  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00671 c00671;
        final FictionZoneProvider fictionZoneProvider;
        FZBrowseData data;
        List<FZNovel> listEmptyList;
        if (continuation instanceof C00671) {
            c00671 = (C00671) continuation;
            if ((c00671.label & Integer.MIN_VALUE) != 0) {
                c00671.label -= Integer.MIN_VALUE;
            } else {
                c00671 = new C00671(continuation);
            }
        } else {
            c00671 = new C00671(continuation);
        }
        C00671 c00672 = c00671;
        Object objApiRequest$default = c00672.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00672.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objApiRequest$default);
            String str2 = "/platform/browse?search=" + URLEncoder.encode(str, "UTF-8") + "&page=1&page_size=20&search_in_synopsis=true&sort_by=bookmark_count&sort_order=desc&include_genres=true";
            c00672.L$0 = this;
            c00672.label = 1;
            objApiRequest$default = apiRequest$default(this, str2, null, null, c00672, 6, null);
            if (objApiRequest$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            fictionZoneProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            fictionZoneProvider = (FictionZoneProvider) c00672.L$0;
            ResultKt.throwOnFailure(objApiRequest$default);
        }
        FZBrowseResponse fZBrowseResponse = (FZBrowseResponse) fictionZoneProvider.getMapper().readValue((String) objApiRequest$default, FZBrowseResponse.class);
        FZBrowseData data2 = fZBrowseResponse.getData();
        if (data2 == null || (listEmptyList = data2.getResults()) == null) {
            data = fZBrowseResponse.getData();
            if (data != null) {
                listEmptyList = data.getNovels();
            } else {
                listEmptyList = null;
            }
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
        } else {
            if (!(!listEmptyList.isEmpty())) {
                listEmptyList = null;
            }
            if (listEmptyList == null) {
                data = fZBrowseResponse.getData();
                if (data != null) {
                    listEmptyList = data.getNovels();
                } else {
                    listEmptyList = null;
                }
                if (listEmptyList == null) {
                    listEmptyList = CollectionsKt.emptyList();
                }
            }
        }
        ArrayList arrayList = new ArrayList();
        for (final FZNovel fZNovel : listEmptyList) {
            String title = fZNovel.getTitle();
            SearchResponse searchResponseNewSearchResponse$default = title == null ? null : MainAPIKt.newSearchResponse$default(fictionZoneProvider, title, fictionZoneProvider.getNovelUrl(fZNovel), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.FictionZoneProvider$search$2$1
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
                    FictionZoneProvider fictionZoneProvider2 = this.this$0;
                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(fictionZoneProvider2, fictionZoneProvider2.getCoverUrl(fZNovel)));
                }
            }, 4, null);
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0405  */
    /* JADX WARN: Code duplicated, block: B:103:0x0410  */
    /* JADX WARN: Code duplicated, block: B:107:0x0429  */
    /* JADX WARN: Code duplicated, block: B:110:0x0431  */
    /* JADX WARN: Code duplicated, block: B:113:0x043c  */
    /* JADX WARN: Code duplicated, block: B:115:0x043f  */
    /* JADX WARN: Code duplicated, block: B:117:0x0445  */
    /* JADX WARN: Code duplicated, block: B:120:0x0451  */
    /* JADX WARN: Code duplicated, block: B:122:0x0454  */
    /* JADX WARN: Code duplicated, block: B:125:0x0461  */
    /* JADX WARN: Code duplicated, block: B:126:0x0464  */
    /* JADX WARN: Code duplicated, block: B:128:0x046e  */
    /* JADX WARN: Code duplicated, block: B:129:0x0486  */
    /* JADX WARN: Code duplicated, block: B:132:0x048e  */
    /* JADX WARN: Code duplicated, block: B:135:0x0499  */
    /* JADX WARN: Code duplicated, block: B:137:0x049c  */
    /* JADX WARN: Code duplicated, block: B:139:0x04a2  */
    /* JADX WARN: Code duplicated, block: B:142:0x04ae  */
    /* JADX WARN: Code duplicated, block: B:148:0x04c1  */
    /* JADX WARN: Code duplicated, block: B:149:0x04c6  */
    /* JADX WARN: Code duplicated, block: B:151:0x04c9  */
    /* JADX WARN: Code duplicated, block: B:152:0x04cc A[PHI: r12
      0x04cc: PHI (r12v28 java.lang.String) = (r12v14 java.lang.String), (r12v29 java.lang.String) binds: [B:150:0x04c7, B:136:0x049a] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:155:0x04d4  */
    /* JADX WARN: Code duplicated, block: B:159:0x04eb  */
    /* JADX WARN: Code duplicated, block: B:164:0x0505  */
    /* JADX WARN: Code duplicated, block: B:168:0x051c  */
    /* JADX WARN: Code duplicated, block: B:173:0x053a  */
    /* JADX WARN: Code duplicated, block: B:174:0x053f  */
    /* JADX WARN: Code duplicated, block: B:176:0x0542  */
    /* JADX WARN: Code duplicated, block: B:178:0x054b  */
    /* JADX WARN: Code duplicated, block: B:180:0x0550  */
    /* JADX WARN: Code duplicated, block: B:182:0x0554  */
    /* JADX WARN: Code duplicated, block: B:185:0x0559  */
    /* JADX WARN: Code duplicated, block: B:188:0x0562  */
    /* JADX WARN: Code duplicated, block: B:191:0x056b  */
    /* JADX WARN: Code duplicated, block: B:194:0x0574  */
    /* JADX WARN: Code duplicated, block: B:195:0x0577  */
    /* JADX WARN: Code duplicated, block: B:198:0x0580  */
    /* JADX WARN: Code duplicated, block: B:200:0x0585  */
    /* JADX WARN: Code duplicated, block: B:203:0x05b6 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:204:0x05b7  */
    /* JADX WARN: Code duplicated, block: B:208:0x0413 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:209:0x04f7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:212:0x04e5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:215:0x0528 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:217:0x0516 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:219:0x04bc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:50:0x0230 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:54:0x0248  */
    /* JADX WARN: Code duplicated, block: B:56:0x024e  */
    /* JADX WARN: Code duplicated, block: B:59:0x025d  */
    /* JADX WARN: Code duplicated, block: B:62:0x0268  */
    /* JADX WARN: Code duplicated, block: B:65:0x0271  */
    /* JADX WARN: Code duplicated, block: B:72:0x0295  */
    /* JADX WARN: Code duplicated, block: B:79:0x02f8  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:80:0x02fd  */
    /* JADX WARN: Code duplicated, block: B:82:0x0300  */
    /* JADX WARN: Code duplicated, block: B:87:0x033a  */
    /* JADX WARN: Code duplicated, block: B:89:0x0346  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:49:0x022e -> B:51:0x0231). Please report as a decompilation issue!!! */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C00641 c00641;
        boolean z;
        String str2;
        int i;
        int i2;
        FictionZoneProvider fictionZoneProvider;
        String str3;
        boolean z2;
        ArrayList arrayList;
        String str4;
        Object obj;
        Object objApiRequest$default;
        FZNovelDetails fZNovelDetails;
        String str5;
        FictionZoneProvider fictionZoneProvider2;
        List list;
        String str6;
        String str7;
        String str8;
        String str9;
        int i3;
        C00641 c00642;
        String str10;
        String str11;
        FZNovelDetails fZNovelDetails2;
        int i4;
        boolean z3;
        FictionZoneProvider fictionZoneProvider3;
        FZNovelDetails fZNovelDetails3;
        String str12;
        String str13;
        FictionZoneProvider fictionZoneProvider4;
        int i5;
        FZChapterListData data;
        List<FZChapter> chapters;
        FZPagination pagination;
        int iIntValue;
        List<FZChapter> chapters2;
        Integer totalPages;
        int i6;
        ArrayList arrayList2;
        Iterator it;
        String title;
        String image;
        String coverImage;
        String str14;
        String author;
        List<FZContributor> contributors;
        String str15;
        Iterator<T> it2;
        Object next;
        FZContributor fZContributor;
        List<FZNameItem> genres;
        ArrayList arrayList3;
        Iterator<T> it3;
        List<FZNameItem> tags;
        ArrayList arrayList4;
        Iterator<T> it4;
        Object status;
        String string;
        ReleaseStatus releaseStatus;
        Object objNewStreamResponse$default;
        int iHashCode;
        ReleaseStatus releaseStatus2;
        String name;
        String name2;
        String title2;
        String str16;
        String str17;
        ChapterData chapterDataNewChapterData$default;
        String string2;
        Object chapterId;
        String string3;
        String str18;
        FZChapterListData data2;
        List<FZChapter> listEmptyList;
        if (continuation instanceof C00641) {
            c00641 = (C00641) continuation;
            if ((c00641.label & Integer.MIN_VALUE) != 0) {
                c00641.label -= Integer.MIN_VALUE;
            } else {
                c00641 = new C00641(continuation);
            }
        } else {
            c00641 = new C00641(continuation);
        }
        C00641 c00643 = c00641;
        Object objApiRequest$default2 = c00643.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i7 = c00643.label;
        String str19 = "/novel/";
        String str20 = "/omniportal/";
        if (i7 == 0) {
            ResultKt.throwOnFailure(objApiRequest$default2);
            int i8 = 2;
            boolean zContains$default = StringsKt.contains$default((CharSequence) str, (CharSequence) "/omniportal/", false, 2, (Object) null);
            if (zContains$default) {
                List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.substringAfter$default(str, "/omniportal/", (String) null, 2, (Object) null), new String[]{"/"}, false, 0, 6, (Object) null);
                str2 = "/omniportal/novels/details?source_id=" + listSplit$default.get(0) + "&source_key=" + listSplit$default.get(1) + "&translate=en";
                i8 = 2;
                z = false;
            } else {
                z = false;
                str2 = "/platform/novel-details?slug=" + StringsKt.trim(StringsKt.substringAfter$default(str, "/novel/", (String) null, 2, (Object) null), JsonPointer.SEPARATOR);
            }
            c00643.L$0 = this;
            c00643.L$1 = str;
            c00643.Z$0 = zContains$default;
            c00643.label = 1;
            i = 1;
            i2 = i8;
            objApiRequest$default2 = apiRequest$default(this, str2, null, null, c00643, 6, null);
            if (objApiRequest$default2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            fictionZoneProvider = this;
            str3 = str;
            z2 = zContains$default;
        } else {
            if (i7 != 1) {
                if (i7 != 2) {
                    if (i7 != 3) {
                        if (i7 != 4) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        ResultKt.throwOnFailure(objApiRequest$default2);
                        return objApiRequest$default2;
                    }
                    z2 = c00643.Z$0;
                    str6 = (String) c00643.L$4;
                    list = (List) c00643.L$3;
                    fZNovelDetails = (FZNovelDetails) c00643.L$2;
                    str5 = (String) c00643.L$1;
                    fictionZoneProvider2 = (FictionZoneProvider) c00643.L$0;
                    ResultKt.throwOnFailure(objApiRequest$default2);
                    objApiRequest$default = objApiRequest$default2;
                    str4 = "/";
                    obj = coroutine_suspended;
                    data2 = ((FZChapterListResponse) fictionZoneProvider2.getMapper().readValue((String) objApiRequest$default, FZChapterListResponse.class)).getData();
                    if (data2 != null) {
                        listEmptyList = data2.getChapters();
                    } else {
                        listEmptyList = null;
                    }
                    if (listEmptyList == null) {
                        listEmptyList = CollectionsKt.emptyList();
                    }
                    list.addAll(listEmptyList);
                    z3 = z2;
                    fictionZoneProvider4 = fictionZoneProvider2;
                    arrayList = list;
                    fZNovelDetails3 = fZNovelDetails;
                    str12 = str5;
                    i5 = 2;
                    str13 = null;
                    str11 = str6;
                    i6 = 0;
                    String strTrim = StringsKt.trim(StringsKt.substringBefore$default(StringsKt.substringAfter$default(str12, str19, str13, i5, str13), JsonPointer.SEPARATOR, str13, i5, str13), JsonPointer.SEPARATOR);
                    arrayList2 = new ArrayList();
                    it = arrayList.iterator();
                    while (it.hasNext()) {
                        final FZChapter fZChapter = (FZChapter) it.next();
                        title2 = fZChapter.getTitle();
                        if (title2 != null || (string2 = StringsKt.trim((CharSequence) title2).toString()) == null || (chapterId = fZChapter.getChapterId()) == null || (string3 = chapterId.toString()) == null) {
                            z3 = z3;
                            it = it;
                            str16 = str20;
                            str17 = str4;
                            chapterDataNewChapterData$default = null;
                        } else {
                            if (z3) {
                                str16 = str20;
                                String strSubstringAfter$default = StringsKt.substringAfter$default(str12, str16, str13, i5, str13);
                                String[] strArr = new String[1];
                                str17 = str4;
                                strArr[i6] = str17;
                                List listSplit$default2 = StringsKt.split$default((CharSequence) strSubstringAfter$default, strArr, false, 0, 6, (Object) null);
                                str18 = fictionZoneProvider4.getMainUrl() + str16 + listSplit$default2.get(i6) + str17 + listSplit$default2.get(1) + str17 + string3;
                            } else {
                                str16 = str20;
                                str17 = str4;
                                str18 = fictionZoneProvider4.getMainUrl() + str19 + strTrim + str17 + string3 + "?novel_id=" + str11;
                            }
                            chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(fictionZoneProvider4, string2, str18, false, new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.providers.FictionZoneProvider$load$chapterDataList$1$1
                                {
                                    super(1);
                                }

                                @Override // kotlin.jvm.functions.Function1
                                public /* bridge */ /* synthetic */ Unit invoke(ChapterData chapterData) {
                                    invoke2(chapterData);
                                    return Unit.INSTANCE;
                                }

                                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                                public final void invoke2(ChapterData newChapterData) {
                                    Intrinsics.checkNotNullParameter(newChapterData, "$this$newChapterData");
                                    String publishedDate = fZChapter.getPublishedDate();
                                    newChapterData.setDateOfRelease(publishedDate != null ? StringsKt.substringBefore$default(publishedDate, "T", (String) null, 2, (Object) null) : null);
                                }
                            }, 4, null);
                        }
                        if (chapterDataNewChapterData$default != null) {
                            arrayList2.add(chapterDataNewChapterData$default);
                        }
                        z3 = z3;
                        it = it;
                        str4 = str17;
                        str20 = str16;
                        i5 = 2;
                        str13 = null;
                        i6 = 0;
                    }
                    ArrayList arrayList5 = arrayList2;
                    title = fZNovelDetails3.getTitle();
                    if (title == null) {
                        title = "Untitled";
                    }
                    image = fZNovelDetails3.getImage();
                    if (image == null) {
                        coverImage = fZNovelDetails3.getCoverImage();
                        if (coverImage == null && (!StringsKt.isBlank(coverImage))) {
                            image = coverImage;
                        } else {
                            image = null;
                        }
                        if (image == null) {
                            image = "";
                        }
                    } else {
                        if (!(!StringsKt.isBlank(image))) {
                            image = null;
                        }
                        if (image == null) {
                            coverImage = fZNovelDetails3.getCoverImage();
                            if (coverImage == null) {
                                image = null;
                            } else {
                                image = null;
                            }
                            if (image == null) {
                                image = "";
                            }
                        }
                    }
                    if (StringsKt.startsWith$default(image, "http", false, 2, (Object) null)) {
                        str14 = image;
                    } else if (!StringsKt.isBlank(image)) {
                        str14 = "https://cdn.fictionzone.net/insecure/rs:fill:165:250/" + image + ".webp";
                    } else {
                        str14 = "";
                    }
                    author = fZNovelDetails3.getAuthor();
                    if (author == null) {
                        contributors = fZNovelDetails3.getContributors();
                        if (contributors != null) {
                            it2 = contributors.iterator();
                            do {
                                if (it2.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it2.next();
                            } while (((FZContributor) next).getDisplayName() == null);
                            fZContributor = (FZContributor) next;
                            if (fZContributor != null) {
                                author = fZContributor.getDisplayName();
                            } else {
                                author = null;
                            }
                        } else {
                            author = null;
                        }
                        if (author == null) {
                            str15 = "";
                        } else {
                            str15 = author;
                        }
                    } else {
                        if (!(!StringsKt.isBlank(author))) {
                            author = null;
                        }
                        if (author == null) {
                            contributors = fZNovelDetails3.getContributors();
                            if (contributors != null) {
                                it2 = contributors.iterator();
                                do {
                                    if (it2.hasNext()) {
                                        next = null;
                                        break;
                                    }
                                    next = it2.next();
                                } while (((FZContributor) next).getDisplayName() == null);
                                fZContributor = (FZContributor) next;
                                if (fZContributor != null) {
                                    author = fZContributor.getDisplayName();
                                } else {
                                    author = null;
                                }
                            } else {
                                author = null;
                            }
                            if (author == null) {
                                str15 = "";
                            } else {
                                str15 = author;
                            }
                        } else {
                            str15 = author;
                        }
                    }
                    genres = fZNovelDetails3.getGenres();
                    if (genres == null) {
                        genres = CollectionsKt.emptyList();
                    }
                    arrayList3 = new ArrayList();
                    it3 = genres.iterator();
                    while (it3.hasNext()) {
                        name2 = ((FZNameItem) it3.next()).getName();
                        if (name2 != null) {
                            arrayList3.add(name2);
                        }
                    }
                    ArrayList arrayList6 = arrayList3;
                    tags = fZNovelDetails3.getTags();
                    if (tags == null) {
                        tags = CollectionsKt.emptyList();
                    }
                    arrayList4 = new ArrayList();
                    it4 = tags.iterator();
                    while (it4.hasNext()) {
                        name = ((FZNameItem) it4.next()).getName();
                        if (name != null) {
                            arrayList4.add(name);
                        }
                    }
                    List listPlus = CollectionsKt.plus((Collection) arrayList6, (Iterable) arrayList4);
                    status = fZNovelDetails3.getStatus();
                    if (status != null) {
                        string = status.toString();
                    } else {
                        string = null;
                    }
                    if (string == null) {
                        releaseStatus = null;
                    } else {
                        iHashCode = string.hashCode();
                        if (iHashCode != -1402931637) {
                            if (iHashCode != -1318566021) {
                                if (iHashCode != 49) {
                                    if (iHashCode == 50 && string.equals("2")) {
                                        releaseStatus2 = ReleaseStatus.Completed;
                                        releaseStatus = releaseStatus2;
                                    }
                                } else if (string.equals("1")) {
                                    releaseStatus2 = ReleaseStatus.Ongoing;
                                    releaseStatus = releaseStatus2;
                                }
                                releaseStatus = null;
                            } else if (string.equals("ongoing")) {
                                releaseStatus2 = ReleaseStatus.Ongoing;
                                releaseStatus = releaseStatus2;
                            } else {
                                releaseStatus = null;
                            }
                        } else if (string.equals("completed")) {
                            releaseStatus2 = ReleaseStatus.Completed;
                            releaseStatus = releaseStatus2;
                        } else {
                            releaseStatus = null;
                        }
                    }
                    AnonymousClass2 anonymousClass2 = fictionZoneProvider4.new AnonymousClass2(str14, fZNovelDetails3, str15, listPlus, releaseStatus, null);
                    c00643.L$0 = null;
                    c00643.L$1 = null;
                    c00643.L$2 = null;
                    c00643.L$3 = null;
                    c00643.L$4 = null;
                    c00643.L$5 = null;
                    c00643.L$6 = null;
                    c00643.label = 4;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(fictionZoneProvider4, title, str12, arrayList5, false, anonymousClass2, c00643, 8, null);
                    if (objNewStreamResponse$default == obj) {
                        return obj;
                    }
                    return objNewStreamResponse$default;
                }
                int i9 = c00643.I$0;
                boolean z4 = c00643.Z$0;
                str8 = (String) c00643.L$6;
                String str21 = (String) c00643.L$5;
                str11 = (String) c00643.L$4;
                List list2 = (List) c00643.L$3;
                FZNovelDetails fZNovelDetails4 = (FZNovelDetails) c00643.L$2;
                String str22 = (String) c00643.L$1;
                fictionZoneProvider3 = (FictionZoneProvider) c00643.L$0;
                ResultKt.throwOnFailure(objApiRequest$default2);
                str19 = "/novel/";
                c00642 = c00643;
                str10 = str21;
                str20 = "/omniportal/";
                str9 = str22;
                str7 = "/";
                fZNovelDetails2 = fZNovelDetails4;
                arrayList = list2;
                z3 = z4;
                i3 = i9;
                FictionZoneProvider fictionZoneProvider5 = fictionZoneProvider3;
                data = ((FZChapterListResponse) fictionZoneProvider3.getMapper().readValue((String) objApiRequest$default2, FZChapterListResponse.class)).getData();
                if (data != null) {
                    chapters = data.getChapters();
                    if (chapters == null) {
                        chapters = CollectionsKt.emptyList();
                    }
                    arrayList.addAll(chapters);
                    pagination = data.getPagination();
                    if (pagination != null || (totalPages = pagination.getTotalPages()) == null) {
                        iIntValue = 1;
                    } else {
                        iIntValue = totalPages.intValue();
                    }
                    chapters2 = data.getChapters();
                    if (chapters2 == null && !chapters2.isEmpty() && i3 < iIntValue) {
                        i3++;
                        i4 = iIntValue;
                        fictionZoneProvider3 = fictionZoneProvider5;
                        if (i3 <= i4) {
                            c00642.L$0 = fictionZoneProvider3;
                            c00642.L$1 = str9;
                            c00642.L$2 = fZNovelDetails2;
                            c00642.L$3 = arrayList;
                            c00642.L$4 = str11;
                            c00642.L$5 = str10;
                            c00642.L$6 = str8;
                            c00642.Z$0 = z3;
                            c00642.I$0 = i3;
                            c00642.label = 2;
                            objApiRequest$default2 = apiRequest$default(fictionZoneProvider3, "/omniportal/novels/chapters?source_id=" + str10 + "&source_key=" + str8 + "&translate=en&engine=google-trans&page=" + i3, null, null, c00642, 6, null);
                            if (objApiRequest$default2 == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            FictionZoneProvider fictionZoneProvider6 = fictionZoneProvider3;
                            data = ((FZChapterListResponse) fictionZoneProvider3.getMapper().readValue((String) objApiRequest$default2, FZChapterListResponse.class)).getData();
                            if (data != null) {
                                chapters = data.getChapters();
                                if (chapters == null) {
                                    chapters = CollectionsKt.emptyList();
                                }
                                arrayList.addAll(chapters);
                                pagination = data.getPagination();
                                if (pagination != null) {
                                    iIntValue = 1;
                                } else {
                                    iIntValue = 1;
                                }
                                chapters2 = data.getChapters();
                                if (chapters2 == null) {
                                }
                            }
                        } else {
                            fZNovelDetails3 = fZNovelDetails2;
                            str12 = str9;
                            str20 = str20;
                            c00643 = c00642;
                            str4 = str7;
                            obj = coroutine_suspended;
                            str19 = str19;
                            str13 = null;
                            fictionZoneProvider4 = fictionZoneProvider3;
                            i5 = 2;
                        }
                    }
                    i6 = 0;
                    String strTrim2 = StringsKt.trim(StringsKt.substringBefore$default(StringsKt.substringAfter$default(str12, str19, str13, i5, str13), JsonPointer.SEPARATOR, str13, i5, str13), JsonPointer.SEPARATOR);
                    arrayList2 = new ArrayList();
                    it = arrayList.iterator();
                    while (it.hasNext()) {
                        final FZChapter fZChapter2 = (FZChapter) it.next();
                        title2 = fZChapter2.getTitle();
                        if (title2 != null) {
                            z3 = z3;
                            it = it;
                            str16 = str20;
                            str17 = str4;
                            chapterDataNewChapterData$default = null;
                        } else {
                            z3 = z3;
                            it = it;
                            str16 = str20;
                            str17 = str4;
                            chapterDataNewChapterData$default = null;
                        }
                        if (chapterDataNewChapterData$default != null) {
                            arrayList2.add(chapterDataNewChapterData$default);
                        }
                        z3 = z3;
                        it = it;
                        str4 = str17;
                        str20 = str16;
                        i5 = 2;
                        str13 = null;
                        i6 = 0;
                    }
                    ArrayList arrayList7 = arrayList2;
                    title = fZNovelDetails3.getTitle();
                    if (title == null) {
                        title = "Untitled";
                    }
                    image = fZNovelDetails3.getImage();
                    if (image == null) {
                        coverImage = fZNovelDetails3.getCoverImage();
                        if (coverImage == null) {
                            image = null;
                        } else {
                            image = null;
                        }
                        if (image == null) {
                            image = "";
                        }
                    } else {
                        if (!(!StringsKt.isBlank(image))) {
                            image = null;
                        }
                        if (image == null) {
                            coverImage = fZNovelDetails3.getCoverImage();
                            if (coverImage == null) {
                                image = null;
                            } else {
                                image = null;
                            }
                            if (image == null) {
                                image = "";
                            }
                        }
                    }
                    if (StringsKt.startsWith$default(image, "http", false, 2, (Object) null)) {
                        str14 = image;
                    } else if (!StringsKt.isBlank(image)) {
                        str14 = "https://cdn.fictionzone.net/insecure/rs:fill:165:250/" + image + ".webp";
                    } else {
                        str14 = "";
                    }
                    author = fZNovelDetails3.getAuthor();
                    if (author == null) {
                        contributors = fZNovelDetails3.getContributors();
                        if (contributors != null) {
                            it2 = contributors.iterator();
                            do {
                                if (it2.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it2.next();
                            } while (((FZContributor) next).getDisplayName() == null);
                            fZContributor = (FZContributor) next;
                            if (fZContributor != null) {
                                author = fZContributor.getDisplayName();
                            } else {
                                author = null;
                            }
                        } else {
                            author = null;
                        }
                        if (author == null) {
                            str15 = "";
                        } else {
                            str15 = author;
                        }
                    } else {
                        if (!(!StringsKt.isBlank(author))) {
                            author = null;
                        }
                        if (author == null) {
                            contributors = fZNovelDetails3.getContributors();
                            if (contributors != null) {
                                it2 = contributors.iterator();
                                do {
                                    if (it2.hasNext()) {
                                        next = null;
                                        break;
                                    }
                                    next = it2.next();
                                } while (((FZContributor) next).getDisplayName() == null);
                                fZContributor = (FZContributor) next;
                                if (fZContributor != null) {
                                    author = fZContributor.getDisplayName();
                                } else {
                                    author = null;
                                }
                            } else {
                                author = null;
                            }
                            if (author == null) {
                                str15 = "";
                            } else {
                                str15 = author;
                            }
                        } else {
                            str15 = author;
                        }
                    }
                    genres = fZNovelDetails3.getGenres();
                    if (genres == null) {
                        genres = CollectionsKt.emptyList();
                    }
                    arrayList3 = new ArrayList();
                    it3 = genres.iterator();
                    while (it3.hasNext()) {
                        name2 = ((FZNameItem) it3.next()).getName();
                        if (name2 != null) {
                            arrayList3.add(name2);
                        }
                    }
                    ArrayList arrayList8 = arrayList3;
                    tags = fZNovelDetails3.getTags();
                    if (tags == null) {
                        tags = CollectionsKt.emptyList();
                    }
                    arrayList4 = new ArrayList();
                    it4 = tags.iterator();
                    while (it4.hasNext()) {
                        name = ((FZNameItem) it4.next()).getName();
                        if (name != null) {
                            arrayList4.add(name);
                        }
                    }
                    List listPlus2 = CollectionsKt.plus((Collection) arrayList8, (Iterable) arrayList4);
                    status = fZNovelDetails3.getStatus();
                    if (status != null) {
                        string = status.toString();
                    } else {
                        string = null;
                    }
                    if (string == null) {
                        releaseStatus = null;
                    } else {
                        iHashCode = string.hashCode();
                        if (iHashCode != -1402931637) {
                            if (iHashCode != -1318566021) {
                                if (iHashCode != 49) {
                                    if (iHashCode == 50) {
                                        releaseStatus2 = ReleaseStatus.Completed;
                                        releaseStatus = releaseStatus2;
                                    }
                                } else if (string.equals("1")) {
                                    releaseStatus2 = ReleaseStatus.Ongoing;
                                    releaseStatus = releaseStatus2;
                                }
                                releaseStatus = null;
                            } else if (string.equals("ongoing")) {
                                releaseStatus = null;
                            } else {
                                releaseStatus2 = ReleaseStatus.Ongoing;
                                releaseStatus = releaseStatus2;
                            }
                        } else if (string.equals("completed")) {
                            releaseStatus = null;
                        } else {
                            releaseStatus2 = ReleaseStatus.Completed;
                            releaseStatus = releaseStatus2;
                        }
                    }
                    AnonymousClass2 anonymousClass3 = fictionZoneProvider4.new AnonymousClass2(str14, fZNovelDetails3, str15, listPlus2, releaseStatus, null);
                    c00643.L$0 = null;
                    c00643.L$1 = null;
                    c00643.L$2 = null;
                    c00643.L$3 = null;
                    c00643.L$4 = null;
                    c00643.L$5 = null;
                    c00643.L$6 = null;
                    c00643.label = 4;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(fictionZoneProvider4, title, str12, arrayList7, false, anonymousClass3, c00643, 8, null);
                    if (objNewStreamResponse$default == obj) {
                        return obj;
                    }
                    return objNewStreamResponse$default;
                }
                fZNovelDetails3 = fZNovelDetails2;
                str12 = str9;
                str20 = str20;
                c00643 = c00642;
                str4 = str7;
                obj = coroutine_suspended;
                str19 = str19;
                i5 = 2;
                str13 = null;
                fictionZoneProvider4 = fictionZoneProvider6;
                i6 = 0;
                String strTrim3 = StringsKt.trim(StringsKt.substringBefore$default(StringsKt.substringAfter$default(str12, str19, str13, i5, str13), JsonPointer.SEPARATOR, str13, i5, str13), JsonPointer.SEPARATOR);
                arrayList2 = new ArrayList();
                it = arrayList.iterator();
                while (it.hasNext()) {
                    final FZChapter fZChapter3 = (FZChapter) it.next();
                    title2 = fZChapter3.getTitle();
                    if (title2 != null) {
                        z3 = z3;
                        it = it;
                        str16 = str20;
                        str17 = str4;
                        chapterDataNewChapterData$default = null;
                    } else {
                        z3 = z3;
                        it = it;
                        str16 = str20;
                        str17 = str4;
                        chapterDataNewChapterData$default = null;
                    }
                    if (chapterDataNewChapterData$default != null) {
                        arrayList2.add(chapterDataNewChapterData$default);
                    }
                    z3 = z3;
                    it = it;
                    str4 = str17;
                    str20 = str16;
                    i5 = 2;
                    str13 = null;
                    i6 = 0;
                }
                ArrayList arrayList9 = arrayList2;
                title = fZNovelDetails3.getTitle();
                if (title == null) {
                    title = "Untitled";
                }
                image = fZNovelDetails3.getImage();
                if (image == null) {
                    coverImage = fZNovelDetails3.getCoverImage();
                    if (coverImage == null) {
                        image = null;
                    } else {
                        image = null;
                    }
                    if (image == null) {
                        image = "";
                    }
                } else {
                    if (!(!StringsKt.isBlank(image))) {
                        image = null;
                    }
                    if (image == null) {
                        coverImage = fZNovelDetails3.getCoverImage();
                        if (coverImage == null) {
                            image = null;
                        } else {
                            image = null;
                        }
                        if (image == null) {
                            image = "";
                        }
                    }
                }
                if (StringsKt.startsWith$default(image, "http", false, 2, (Object) null)) {
                    str14 = image;
                } else if (!StringsKt.isBlank(image)) {
                    str14 = "https://cdn.fictionzone.net/insecure/rs:fill:165:250/" + image + ".webp";
                } else {
                    str14 = "";
                }
                author = fZNovelDetails3.getAuthor();
                if (author == null) {
                    contributors = fZNovelDetails3.getContributors();
                    if (contributors != null) {
                        it2 = contributors.iterator();
                        do {
                            if (it2.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it2.next();
                        } while (((FZContributor) next).getDisplayName() == null);
                        fZContributor = (FZContributor) next;
                        if (fZContributor != null) {
                            author = fZContributor.getDisplayName();
                        } else {
                            author = null;
                        }
                    } else {
                        author = null;
                    }
                    if (author == null) {
                        str15 = "";
                    } else {
                        str15 = author;
                    }
                } else {
                    if (!(!StringsKt.isBlank(author))) {
                        author = null;
                    }
                    if (author == null) {
                        contributors = fZNovelDetails3.getContributors();
                        if (contributors != null) {
                            it2 = contributors.iterator();
                            do {
                                if (it2.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it2.next();
                            } while (((FZContributor) next).getDisplayName() == null);
                            fZContributor = (FZContributor) next;
                            if (fZContributor != null) {
                                author = fZContributor.getDisplayName();
                            } else {
                                author = null;
                            }
                        } else {
                            author = null;
                        }
                        if (author == null) {
                            str15 = "";
                        } else {
                            str15 = author;
                        }
                    } else {
                        str15 = author;
                    }
                }
                genres = fZNovelDetails3.getGenres();
                if (genres == null) {
                    genres = CollectionsKt.emptyList();
                }
                arrayList3 = new ArrayList();
                it3 = genres.iterator();
                while (it3.hasNext()) {
                    name2 = ((FZNameItem) it3.next()).getName();
                    if (name2 != null) {
                        arrayList3.add(name2);
                    }
                }
                ArrayList arrayList10 = arrayList3;
                tags = fZNovelDetails3.getTags();
                if (tags == null) {
                    tags = CollectionsKt.emptyList();
                }
                arrayList4 = new ArrayList();
                it4 = tags.iterator();
                while (it4.hasNext()) {
                    name = ((FZNameItem) it4.next()).getName();
                    if (name != null) {
                        arrayList4.add(name);
                    }
                }
                List listPlus3 = CollectionsKt.plus((Collection) arrayList10, (Iterable) arrayList4);
                status = fZNovelDetails3.getStatus();
                if (status != null) {
                    string = status.toString();
                } else {
                    string = null;
                }
                if (string == null) {
                    releaseStatus = null;
                } else {
                    iHashCode = string.hashCode();
                    if (iHashCode != -1402931637) {
                        if (iHashCode != -1318566021) {
                            if (iHashCode != 49) {
                                if (iHashCode == 50) {
                                    releaseStatus2 = ReleaseStatus.Completed;
                                    releaseStatus = releaseStatus2;
                                }
                            } else if (string.equals("1")) {
                                releaseStatus2 = ReleaseStatus.Ongoing;
                                releaseStatus = releaseStatus2;
                            }
                            releaseStatus = null;
                        } else if (string.equals("ongoing")) {
                            releaseStatus = null;
                        } else {
                            releaseStatus2 = ReleaseStatus.Ongoing;
                            releaseStatus = releaseStatus2;
                        }
                    } else if (string.equals("completed")) {
                        releaseStatus = null;
                    } else {
                        releaseStatus2 = ReleaseStatus.Completed;
                        releaseStatus = releaseStatus2;
                    }
                }
                AnonymousClass2 anonymousClass4 = fictionZoneProvider4.new AnonymousClass2(str14, fZNovelDetails3, str15, listPlus3, releaseStatus, null);
                c00643.L$0 = null;
                c00643.L$1 = null;
                c00643.L$2 = null;
                c00643.L$3 = null;
                c00643.L$4 = null;
                c00643.L$5 = null;
                c00643.L$6 = null;
                c00643.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(fictionZoneProvider4, title, str12, arrayList9, false, anonymousClass4, c00643, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
                return objNewStreamResponse$default;
            }
            z2 = c00643.Z$0;
            str3 = (String) c00643.L$1;
            fictionZoneProvider = (FictionZoneProvider) c00643.L$0;
            ResultKt.throwOnFailure(objApiRequest$default2);
            i2 = 2;
            i = 1;
        }
        JsonNode jsonNode = fictionZoneProvider.getMapper().readTree((String) objApiRequest$default2).get("data");
        if (jsonNode == null) {
            return null;
        }
        if (jsonNode.has("novel")) {
            jsonNode = jsonNode.get("novel");
        }
        FZNovelDetails fZNovelDetails5 = (FZNovelDetails) fictionZoneProvider.getMapper().treeToValue(jsonNode, FZNovelDetails.class);
        if (fZNovelDetails5 == null) {
            return null;
        }
        arrayList = new ArrayList();
        Object id = fZNovelDetails5.getId();
        String string4 = id != null ? id.toString() : null;
        if (string4 == null) {
            string4 = "";
        }
        if (!z2) {
            c00643.L$0 = fictionZoneProvider;
            c00643.L$1 = str3;
            c00643.L$2 = fZNovelDetails5;
            c00643.L$3 = arrayList;
            c00643.L$4 = string4;
            c00643.Z$0 = z2;
            c00643.label = 3;
            str4 = "/";
            obj = coroutine_suspended;
            objApiRequest$default = apiRequest$default(fictionZoneProvider, "/platform/chapter-lists?novel_id=" + string4, null, null, c00643, 6, null);
            if (objApiRequest$default == obj) {
                return obj;
            }
            fZNovelDetails = fZNovelDetails5;
            str5 = str3;
            fictionZoneProvider2 = fictionZoneProvider;
            list = arrayList;
            str6 = string4;
            data2 = ((FZChapterListResponse) fictionZoneProvider2.getMapper().readValue((String) objApiRequest$default, FZChapterListResponse.class)).getData();
            if (data2 != null) {
                listEmptyList = data2.getChapters();
            } else {
                listEmptyList = null;
            }
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            list.addAll(listEmptyList);
            z3 = z2;
            fictionZoneProvider4 = fictionZoneProvider2;
            arrayList = list;
            fZNovelDetails3 = fZNovelDetails;
            str12 = str5;
            i5 = 2;
            str13 = null;
            str11 = str6;
            i6 = 0;
            String strTrim4 = StringsKt.trim(StringsKt.substringBefore$default(StringsKt.substringAfter$default(str12, str19, str13, i5, str13), JsonPointer.SEPARATOR, str13, i5, str13), JsonPointer.SEPARATOR);
            arrayList2 = new ArrayList();
            it = arrayList.iterator();
            while (it.hasNext()) {
                final FZChapter fZChapter4 = (FZChapter) it.next();
                title2 = fZChapter4.getTitle();
                if (title2 != null) {
                    z3 = z3;
                    it = it;
                    str16 = str20;
                    str17 = str4;
                    chapterDataNewChapterData$default = null;
                } else {
                    z3 = z3;
                    it = it;
                    str16 = str20;
                    str17 = str4;
                    chapterDataNewChapterData$default = null;
                }
                if (chapterDataNewChapterData$default != null) {
                    arrayList2.add(chapterDataNewChapterData$default);
                }
                z3 = z3;
                it = it;
                str4 = str17;
                str20 = str16;
                i5 = 2;
                str13 = null;
                i6 = 0;
            }
            ArrayList arrayList11 = arrayList2;
            title = fZNovelDetails3.getTitle();
            if (title == null) {
                title = "Untitled";
            }
            image = fZNovelDetails3.getImage();
            if (image == null) {
                coverImage = fZNovelDetails3.getCoverImage();
                if (coverImage == null) {
                    image = null;
                } else {
                    image = null;
                }
                if (image == null) {
                    image = "";
                }
            } else {
                if (!(!StringsKt.isBlank(image))) {
                    image = null;
                }
                if (image == null) {
                    coverImage = fZNovelDetails3.getCoverImage();
                    if (coverImage == null) {
                        image = null;
                    } else {
                        image = null;
                    }
                    if (image == null) {
                        image = "";
                    }
                }
            }
            if (StringsKt.startsWith$default(image, "http", false, 2, (Object) null)) {
                str14 = image;
            } else if (!StringsKt.isBlank(image)) {
                str14 = "https://cdn.fictionzone.net/insecure/rs:fill:165:250/" + image + ".webp";
            } else {
                str14 = "";
            }
            author = fZNovelDetails3.getAuthor();
            if (author == null) {
                contributors = fZNovelDetails3.getContributors();
                if (contributors != null) {
                    it2 = contributors.iterator();
                    do {
                        if (it2.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it2.next();
                    } while (((FZContributor) next).getDisplayName() == null);
                    fZContributor = (FZContributor) next;
                    if (fZContributor != null) {
                        author = fZContributor.getDisplayName();
                    } else {
                        author = null;
                    }
                } else {
                    author = null;
                }
                if (author == null) {
                    str15 = "";
                } else {
                    str15 = author;
                }
            } else {
                if (!(!StringsKt.isBlank(author))) {
                    author = null;
                }
                if (author == null) {
                    contributors = fZNovelDetails3.getContributors();
                    if (contributors != null) {
                        it2 = contributors.iterator();
                        do {
                            if (it2.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it2.next();
                        } while (((FZContributor) next).getDisplayName() == null);
                        fZContributor = (FZContributor) next;
                        if (fZContributor != null) {
                            author = fZContributor.getDisplayName();
                        } else {
                            author = null;
                        }
                    } else {
                        author = null;
                    }
                    if (author == null) {
                        str15 = "";
                    } else {
                        str15 = author;
                    }
                } else {
                    str15 = author;
                }
            }
            genres = fZNovelDetails3.getGenres();
            if (genres == null) {
                genres = CollectionsKt.emptyList();
            }
            arrayList3 = new ArrayList();
            it3 = genres.iterator();
            while (it3.hasNext()) {
                name2 = ((FZNameItem) it3.next()).getName();
                if (name2 != null) {
                    arrayList3.add(name2);
                }
            }
            ArrayList arrayList12 = arrayList3;
            tags = fZNovelDetails3.getTags();
            if (tags == null) {
                tags = CollectionsKt.emptyList();
            }
            arrayList4 = new ArrayList();
            it4 = tags.iterator();
            while (it4.hasNext()) {
                name = ((FZNameItem) it4.next()).getName();
                if (name != null) {
                    arrayList4.add(name);
                }
            }
            List listPlus4 = CollectionsKt.plus((Collection) arrayList12, (Iterable) arrayList4);
            status = fZNovelDetails3.getStatus();
            if (status != null) {
                string = status.toString();
            } else {
                string = null;
            }
            if (string == null) {
                releaseStatus = null;
            } else {
                iHashCode = string.hashCode();
                if (iHashCode != -1402931637) {
                    if (iHashCode != -1318566021) {
                        if (iHashCode != 49) {
                            if (iHashCode == 50) {
                                releaseStatus2 = ReleaseStatus.Completed;
                                releaseStatus = releaseStatus2;
                            }
                        } else if (string.equals("1")) {
                            releaseStatus2 = ReleaseStatus.Ongoing;
                            releaseStatus = releaseStatus2;
                        }
                        releaseStatus = null;
                    } else if (string.equals("ongoing")) {
                        releaseStatus = null;
                    } else {
                        releaseStatus2 = ReleaseStatus.Ongoing;
                        releaseStatus = releaseStatus2;
                    }
                } else if (string.equals("completed")) {
                    releaseStatus = null;
                } else {
                    releaseStatus2 = ReleaseStatus.Completed;
                    releaseStatus = releaseStatus2;
                }
            }
            AnonymousClass2 anonymousClass5 = fictionZoneProvider4.new AnonymousClass2(str14, fZNovelDetails3, str15, listPlus4, releaseStatus, null);
            c00643.L$0 = null;
            c00643.L$1 = null;
            c00643.L$2 = null;
            c00643.L$3 = null;
            c00643.L$4 = null;
            c00643.L$5 = null;
            c00643.L$6 = null;
            c00643.label = 4;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(fictionZoneProvider4, title, str12, arrayList11, false, anonymousClass5, c00643, 8, null);
            if (objNewStreamResponse$default == obj) {
                return obj;
            }
            return objNewStreamResponse$default;
        }
        String strSubstringAfter$default2 = StringsKt.substringAfter$default(str3, "/omniportal/", (String) null, i2, (Object) null);
        String[] strArr2 = new String[i];
        str7 = "/";
        strArr2[0] = str7;
        List listSplit$default3 = StringsKt.split$default((CharSequence) strSubstringAfter$default2, strArr2, false, 0, 6, (Object) null);
        String str23 = (String) listSplit$default3.get(0);
        str8 = (String) listSplit$default3.get(i);
        str9 = str3;
        i3 = i;
        c00642 = c00643;
        str10 = str23;
        str11 = string4;
        fZNovelDetails2 = fZNovelDetails5;
        i4 = i3;
        FictionZoneProvider fictionZoneProvider7 = fictionZoneProvider;
        z3 = z2;
        fictionZoneProvider3 = fictionZoneProvider7;
        if (i3 <= i4) {
            c00642.L$0 = fictionZoneProvider3;
            c00642.L$1 = str9;
            c00642.L$2 = fZNovelDetails2;
            c00642.L$3 = arrayList;
            c00642.L$4 = str11;
            c00642.L$5 = str10;
            c00642.L$6 = str8;
            c00642.Z$0 = z3;
            c00642.I$0 = i3;
            c00642.label = 2;
            objApiRequest$default2 = apiRequest$default(fictionZoneProvider3, "/omniportal/novels/chapters?source_id=" + str10 + "&source_key=" + str8 + "&translate=en&engine=google-trans&page=" + i3, null, null, c00642, 6, null);
            if (objApiRequest$default2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            FictionZoneProvider fictionZoneProvider8 = fictionZoneProvider3;
            data = ((FZChapterListResponse) fictionZoneProvider3.getMapper().readValue((String) objApiRequest$default2, FZChapterListResponse.class)).getData();
            if (data != null) {
                chapters = data.getChapters();
                if (chapters == null) {
                    chapters = CollectionsKt.emptyList();
                }
                arrayList.addAll(chapters);
                pagination = data.getPagination();
                if (pagination != null) {
                    iIntValue = 1;
                } else {
                    iIntValue = 1;
                }
                chapters2 = data.getChapters();
                if (chapters2 == null) {
                }
            }
            fZNovelDetails3 = fZNovelDetails2;
            str12 = str9;
            str20 = str20;
            c00643 = c00642;
            str4 = str7;
            obj = coroutine_suspended;
            str19 = str19;
            i5 = 2;
            str13 = null;
            fictionZoneProvider4 = fictionZoneProvider8;
        } else {
            fZNovelDetails3 = fZNovelDetails2;
            str12 = str9;
            str20 = str20;
            c00643 = c00642;
            str4 = str7;
            obj = coroutine_suspended;
            str19 = str19;
            str13 = null;
            fictionZoneProvider4 = fictionZoneProvider3;
            i5 = 2;
        }
        i6 = 0;
        String strTrim5 = StringsKt.trim(StringsKt.substringBefore$default(StringsKt.substringAfter$default(str12, str19, str13, i5, str13), JsonPointer.SEPARATOR, str13, i5, str13), JsonPointer.SEPARATOR);
        arrayList2 = new ArrayList();
        it = arrayList.iterator();
        while (it.hasNext()) {
            final FZChapter fZChapter5 = (FZChapter) it.next();
            title2 = fZChapter5.getTitle();
            if (title2 != null) {
                z3 = z3;
                it = it;
                str16 = str20;
                str17 = str4;
                chapterDataNewChapterData$default = null;
            } else {
                z3 = z3;
                it = it;
                str16 = str20;
                str17 = str4;
                chapterDataNewChapterData$default = null;
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList2.add(chapterDataNewChapterData$default);
            }
            z3 = z3;
            it = it;
            str4 = str17;
            str20 = str16;
            i5 = 2;
            str13 = null;
            i6 = 0;
        }
        ArrayList arrayList13 = arrayList2;
        title = fZNovelDetails3.getTitle();
        if (title == null) {
            title = "Untitled";
        }
        image = fZNovelDetails3.getImage();
        if (image == null) {
            coverImage = fZNovelDetails3.getCoverImage();
            if (coverImage == null) {
                image = null;
            } else {
                image = null;
            }
            if (image == null) {
                image = "";
            }
        } else {
            if (!(!StringsKt.isBlank(image))) {
                image = null;
            }
            if (image == null) {
                coverImage = fZNovelDetails3.getCoverImage();
                if (coverImage == null) {
                    image = null;
                } else {
                    image = null;
                }
                if (image == null) {
                    image = "";
                }
            }
        }
        if (StringsKt.startsWith$default(image, "http", false, 2, (Object) null)) {
            str14 = image;
        } else if (!StringsKt.isBlank(image)) {
            str14 = "https://cdn.fictionzone.net/insecure/rs:fill:165:250/" + image + ".webp";
        } else {
            str14 = "";
        }
        author = fZNovelDetails3.getAuthor();
        if (author == null) {
            contributors = fZNovelDetails3.getContributors();
            if (contributors != null) {
                it2 = contributors.iterator();
                do {
                    if (it2.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it2.next();
                } while (((FZContributor) next).getDisplayName() == null);
                fZContributor = (FZContributor) next;
                if (fZContributor != null) {
                    author = fZContributor.getDisplayName();
                } else {
                    author = null;
                }
            } else {
                author = null;
            }
            if (author == null) {
                str15 = "";
            } else {
                str15 = author;
            }
        } else {
            if (!(!StringsKt.isBlank(author))) {
                author = null;
            }
            if (author == null) {
                contributors = fZNovelDetails3.getContributors();
                if (contributors != null) {
                    it2 = contributors.iterator();
                    do {
                        if (it2.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it2.next();
                    } while (((FZContributor) next).getDisplayName() == null);
                    fZContributor = (FZContributor) next;
                    if (fZContributor != null) {
                        author = fZContributor.getDisplayName();
                    } else {
                        author = null;
                    }
                } else {
                    author = null;
                }
                if (author == null) {
                    str15 = "";
                } else {
                    str15 = author;
                }
            } else {
                str15 = author;
            }
        }
        genres = fZNovelDetails3.getGenres();
        if (genres == null) {
            genres = CollectionsKt.emptyList();
        }
        arrayList3 = new ArrayList();
        it3 = genres.iterator();
        while (it3.hasNext()) {
            name2 = ((FZNameItem) it3.next()).getName();
            if (name2 != null) {
                arrayList3.add(name2);
            }
        }
        ArrayList arrayList14 = arrayList3;
        tags = fZNovelDetails3.getTags();
        if (tags == null) {
            tags = CollectionsKt.emptyList();
        }
        arrayList4 = new ArrayList();
        it4 = tags.iterator();
        while (it4.hasNext()) {
            name = ((FZNameItem) it4.next()).getName();
            if (name != null) {
                arrayList4.add(name);
            }
        }
        List listPlus5 = CollectionsKt.plus((Collection) arrayList14, (Iterable) arrayList4);
        status = fZNovelDetails3.getStatus();
        if (status != null) {
            string = status.toString();
        } else {
            string = null;
        }
        if (string == null) {
            releaseStatus = null;
        } else {
            iHashCode = string.hashCode();
            if (iHashCode != -1402931637) {
                if (iHashCode != -1318566021) {
                    if (iHashCode != 49) {
                        if (iHashCode == 50) {
                            releaseStatus2 = ReleaseStatus.Completed;
                            releaseStatus = releaseStatus2;
                        }
                    } else if (string.equals("1")) {
                        releaseStatus2 = ReleaseStatus.Ongoing;
                        releaseStatus = releaseStatus2;
                    }
                    releaseStatus = null;
                } else if (string.equals("ongoing")) {
                    releaseStatus = null;
                } else {
                    releaseStatus2 = ReleaseStatus.Ongoing;
                    releaseStatus = releaseStatus2;
                }
            } else if (string.equals("completed")) {
                releaseStatus = null;
            } else {
                releaseStatus2 = ReleaseStatus.Completed;
                releaseStatus = releaseStatus2;
            }
        }
        AnonymousClass2 anonymousClass6 = fictionZoneProvider4.new AnonymousClass2(str14, fZNovelDetails3, str15, listPlus5, releaseStatus, null);
        c00643.L$0 = null;
        c00643.L$1 = null;
        c00643.L$2 = null;
        c00643.L$3 = null;
        c00643.L$4 = null;
        c00643.L$5 = null;
        c00643.L$6 = null;
        c00643.label = 4;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(fictionZoneProvider4, title, str12, arrayList13, false, anonymousClass6, c00643, 8, null);
        if (objNewStreamResponse$default == obj) {
            return obj;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.FictionZoneProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: FictionZoneProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.FictionZoneProvider$load$2", f = "FictionZoneProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $authorVal;
        final /* synthetic */ FZNovelDetails $details;
        final /* synthetic */ List<String> $genresList;
        final /* synthetic */ String $poster;
        final /* synthetic */ ReleaseStatus $statusVal;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, FZNovelDetails fZNovelDetails, String str2, List<String> list, ReleaseStatus releaseStatus, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$poster = str;
            this.$details = fZNovelDetails;
            this.$authorVal = str2;
            this.$genresList = list;
            this.$statusVal = releaseStatus;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = FictionZoneProvider.this.new AnonymousClass2(this.$poster, this.$details, this.$authorVal, this.$genresList, this.$statusVal, continuation);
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
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(FictionZoneProvider.this, this.$poster));
            streamResponse.setSynopsis(this.$details.getSynopsis());
            streamResponse.setAuthor(this.$authorVal);
            streamResponse.setTags(this.$genresList);
            streamResponse.setStatus(this.$statusVal);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0116 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:32:0x0117  */
    /* JADX WARN: Code duplicated, block: B:60:0x01e9 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:63:0x01f8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:64:0x01f9 A[Catch: Exception -> 0x0207, TRY_LEAVE, TryCatch #3 {Exception -> 0x0207, blocks: (B:61:0x01ea, B:64:0x01f9, B:58:0x01e3), top: B:77:0x01e3 }] */
    /* JADX WARN: Code duplicated, block: B:73:0x0103 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00651 c00651;
        Object obj;
        String str2;
        String str3;
        FictionZoneProvider fictionZoneProvider;
        String str4;
        Element elementSelectFirst;
        if (continuation instanceof C00651) {
            c00651 = (C00651) continuation;
            if ((c00651.label & Integer.MIN_VALUE) != 0) {
                c00651.label -= Integer.MIN_VALUE;
            } else {
                c00651 = new C00651(continuation);
            }
        } else {
            c00651 = new C00651(continuation);
        }
        C00651 c00652 = c00651;
        Object objApiRequest$default = c00652.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00652.label;
        Object obj2 = null;
        try {
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(objApiRequest$default);
                    String str5 = str;
                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "/omniportal/", false, 2, (Object) null)) {
                        List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.trim(StringsKt.substringAfter$default(str, "/omniportal/", (String) null, 2, (Object) null), JsonPointer.SEPARATOR), new String[]{"/"}, false, 0, 6, (Object) null);
                        str3 = "/omniportal/chapters/content?source_id=" + listSplit$default.get(0) + "&source_key=" + listSplit$default.get(1) + "&chapter_id=" + listSplit$default.get(2) + "&translate=en&engine=google-trans";
                    } else {
                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "/novel/", false, 2, (Object) null)) {
                            str3 = "/platform/chapter-content?novel_id=" + StringsKt.substringBefore$default(StringsKt.substringAfter(str, "novel_id=", ""), Typography.amp, (String) null, 2, (Object) null) + "&chapter_id=" + StringsKt.substringAfterLast$default(StringsKt.trimEnd(StringsKt.substringBefore$default(str, '?', (String) null, 2, (Object) null), JsonPointer.SEPARATOR), JsonPointer.SEPARATOR, (String) null, 2, (Object) null);
                        } else {
                            str2 = null;
                        }
                        if (str2 != null) {
                            try {
                                c00652.L$0 = this;
                                c00652.L$1 = str;
                                c00652.label = 1;
                                objApiRequest$default = apiRequest$default(this, str2, null, null, c00652, 6, null);
                                if (objApiRequest$default == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                fictionZoneProvider = this;
                                str4 = str;
                            } catch (Exception unused) {
                                str4 = str;
                            }
                        }
                        str4 = str;
                        Requests app = MainActivity.INSTANCE.getApp();
                        c00652.L$0 = null;
                        c00652.L$1 = null;
                        c00652.label = 2;
                        obj = null;
                        obj2 = null;
                        objApiRequest$default = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00652, 4094, null);
                        if (objApiRequest$default == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        elementSelectFirst = ((NiceResponse) objApiRequest$default).getDocument().selectFirst(".chapter-text, .chapter-article .chapter-text");
                        if (elementSelectFirst == null) {
                            return obj;
                        }
                        elementSelectFirst.select(".ad-slot, .advertisement, script, style").remove();
                        return elementSelectFirst.html();
                    }
                    str2 = str3;
                    if (str2 != null) {
                        c00652.L$0 = this;
                        c00652.L$1 = str;
                        c00652.label = 1;
                        objApiRequest$default = apiRequest$default(this, str2, null, null, c00652, 6, null);
                        if (objApiRequest$default == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        fictionZoneProvider = this;
                        str4 = str;
                    }
                    str4 = str;
                    Requests app2 = MainActivity.INSTANCE.getApp();
                    c00652.L$0 = null;
                    c00652.L$1 = null;
                    c00652.label = 2;
                    obj = null;
                    obj2 = null;
                    objApiRequest$default = Requests.get$default(app2, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00652, 4094, null);
                    if (objApiRequest$default == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    elementSelectFirst = ((NiceResponse) objApiRequest$default).getDocument().selectFirst(".chapter-text, .chapter-article .chapter-text");
                    if (elementSelectFirst == null) {
                        return obj;
                    }
                    elementSelectFirst.select(".ad-slot, .advertisement, script, style").remove();
                    return elementSelectFirst.html();
                }
                if (i == 1) {
                    str4 = (String) c00652.L$1;
                    fictionZoneProvider = (FictionZoneProvider) c00652.L$0;
                    try {
                        ResultKt.throwOnFailure(objApiRequest$default);
                    } catch (Exception unused2) {
                    }
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(objApiRequest$default);
                    obj = null;
                }
                elementSelectFirst = ((NiceResponse) objApiRequest$default).getDocument().selectFirst(".chapter-text, .chapter-article .chapter-text");
                if (elementSelectFirst == null) {
                    return obj;
                }
                elementSelectFirst.select(".ad-slot, .advertisement, script, style").remove();
                return elementSelectFirst.html();
                objApiRequest$default = Requests.get$default(app2, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c00652, 4094, null);
                if (objApiRequest$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
                elementSelectFirst = ((NiceResponse) objApiRequest$default).getDocument().selectFirst(".chapter-text, .chapter-article .chapter-text");
                if (elementSelectFirst == null) {
                    return obj;
                }
                elementSelectFirst.select(".ad-slot, .advertisement, script, style").remove();
                return elementSelectFirst.html();
            } catch (Exception unused3) {
                return obj;
            }
            FZChapterContent data = ((FZChapterContentResponse) fictionZoneProvider.getMapper().readValue((String) objApiRequest$default, FZChapterContentResponse.class)).getData();
            String content = data != null ? data.getContent() : null;
            String str6 = content;
            if (str6 != null && !StringsKt.isBlank(str6)) {
                if (!StringsKt.contains$default((CharSequence) content, (CharSequence) "<p>", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) content, (CharSequence) "<br>", false, 2, (Object) null)) {
                    List listSplit$default2 = StringsKt.split$default((CharSequence) content, new String[]{"\n"}, false, 0, 6, (Object) null);
                    ArrayList arrayList = new ArrayList();
                    for (Object obj3 : listSplit$default2) {
                        if (!StringsKt.isBlank((String) obj3)) {
                            arrayList.add(obj3);
                        }
                    }
                    return CollectionsKt.joinToString$default(arrayList, "", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.FictionZoneProvider.loadHtml.3
                        @Override // kotlin.jvm.functions.Function1
                        public final CharSequence invoke(String it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            return "<p>" + StringsKt.trim((CharSequence) it).toString() + "</p>";
                        }
                    }, 30, null);
                }
                return content;
            }
            Requests app3 = MainActivity.INSTANCE.getApp();
            c00652.L$0 = null;
            c00652.L$1 = null;
            c00652.label = 2;
            obj = null;
            obj2 = null;
        } catch (Exception unused4) {
            obj = obj2;
        }
    }
}
